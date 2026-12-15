"""Compare a compiled module's _TEXT against its code chunk in PREY.EXE.

usage: python -I tools/compare.py build/obj/vector3.obj [module-name] [-v]
module-name defaults to the obj's base name (e.g. vector3 -> ...\\vector3.c).
Bytes covered by fixups in the obj are ignored (relocated addresses).
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from omf import Obj                     # noqa: E402
from watcom_dbg import WatcomDebug       # noqa: E402

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')


def exe_image():
    b = open(os.path.join(ROOT, 'orig', 'PREY.EXE'), 'rb').read()
    lfanew = struct.unpack_from('<I', b, 0x3C)[0]
    datapages = struct.unpack_from('<I', b, lfanew + 0x80)[0]
    return b, datapages      # obj1 starts at page 1 = datapages


def module_chunk(dbg, modname):
    for i, m in enumerate(dbg.mods):
        base = m['name'].replace('/', '\\').split('\\')[-1].lower()
        if base.rsplit('.', 1)[0] == modname.lower():
            for seg, start, size, mod in dbg.chunks.values():
                if mod == i and seg == 1:
                    return i, start, size
    sys.exit('module %s not found in debug info' % modname)


def compare(objpath, modname=None, verbose=False, quiet=False):
    out = (lambda *a: None) if quiet else print
    modname = modname or os.path.splitext(os.path.basename(objpath))[0]
    b, dp = exe_image()
    dbg = WatcomDebug(b)
    mod, start, size = module_chunk(dbg, modname)
    want = b[dp + start:dp + start + size]

    o = Obj(objpath)
    ti = o.seg_index('_TEXT')
    got = bytes(o.text.get(ti, b''))
    mask = o.fix.get(ti, set())

    funcs = sorted((g['off'] - start, g['name']) for g in dbg.gbls
                   if g['mod'] == mod and g['kind'] & 4 and g['seg'] == 1)
    # obj function starts, by name (statics have no PUBDEF: fall back to exe offset)
    opub = sorted((off, name) for name, seg, off in o.publics if seg == ti)
    ostart = {name: off for off, name in opub}
    ostarts = sorted(set(ostart.values()) | {len(got)})

    # the linker pads each module to 16 bytes with zeros; the obj can't contain that tail
    tail = want[len(got):] if len(got) < size else b''
    padded = 0 < len(tail) < 16 and not tail.strip(b'\0')
    if padded:
        want, size = want[:len(got)], len(got)

    total_bad = 0
    nok = 0
    flist = []          # (name, exe offset in module, obj offset, size, ok)
    out('%s: exe %X bytes @ %X, obj %X bytes' % (modname, size, 0x10000 + start, len(got)))
    for k, (off, name) in enumerate(funcs):
        end = funcs[k + 1][0] if k + 1 < len(funcs) else size
        n = end - off
        if n == 0:                     # inlined static: debug info keeps a 0-byte symbol
            nok += 1
            out('  %-32s %08X    0  OK (inlined away)' % (name, 0x10000 + start + off))
            continue
        oo = ostart.get(name, off)
        oend = next((s for s in ostarts if s > oo), len(got))
        n = min(n, size - off)
        if k + 1 == len(funcs) and oend - oo < n:
            # last function: the exe chunk ends in the linker's zero padding
            extra = want[off + (oend - oo):off + n]
            if len(extra) < 16 and not extra.strip(b'\0'):
                n = oend - oo
        bad = [i for i in range(n)
               if (oo + i) not in mask and (oo + i >= oend or got[oo + i] != want[off + i])]
        if oend - oo > n:
            bad += list(range(n, oend - oo))
        total_bad += len(bad)
        tag = '' if name in ostart else ' (static?)'
        status = 'OK' if not bad else 'DIFF %d bytes, first at +%X (obj size %X)' % (len(bad), bad[0], oend - oo)
        nok += not bad
        flist.append((name, off, oo, n, not bad))
        out('  %-32s %08X %4X  %s%s' % (name, 0x10000 + start + off, n, status, tag))
        if bad and verbose:
            i = bad[0]
            lo = max(0, i - 8)
            out('      exe: %s' % want[off + lo:off + i + 16].hex(' '))
            out('      obj: %s' % got[oo + lo:oo + i + 16].hex(' '))
    if len(got) != size:
        out('  size mismatch: obj %X vs exe %X' % (len(got), size))
    ok = total_bad == 0 and len(got) == size
    out('MATCH' if ok else 'NO MATCH (%d bytes differ)' % total_bad)
    return {'ok': ok, 'funcs': len(funcs), 'funcs_ok': nok, 'bad': total_bad, 'size': size,
            'func_list': flist}


if __name__ == '__main__':
    args = [a for a in sys.argv[1:] if not a.startswith('-')]
    r = compare(args[0], args[1] if len(args) > 1 else None, '-v' in sys.argv)
    sys.exit(0 if r['ok'] else 1)
