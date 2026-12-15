"""Compare a module's data (CONST, CONST2, _DATA, _BSS) with PREY.EXE.

usage: python -I tools/compare_data.py build/obj/<m>.obj [module] [-v]
The exe's address map gives each module's data chunks in object 3, in segment order; they are
paired with the obj's non-empty data segments in the order CONST, CONST2, _DATA, _BSS.
_BSS is compared by size only. Fixup bytes (pointers) are ignored.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from compare_asm import obj_bytes      # noqa: E402
from omf import Obj                    # noqa: E402
from watcom_dbg import WatcomDebug      # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
ORDER = ['CONST', 'CONST2', '_DATA', '_BSS']
PAD_GARBAGE = []      # (object-3 offset, exe byte) of alignment pads the 1995 compiler left dirty


def is_pad(got, k):
    """Alignment pad: a zero byte in a short zero run ending on an even boundary, after a
    string's NUL terminator or after binary data."""
    if got[k] != 0:
        return False
    s = k
    while s > 0 and got[s - 1] == 0:
        s -= 1
    e = k
    while e < len(got) and got[e] == 0:
        e += 1
    if s == 0:
        return False
    prev = got[s - 1]
    text = 0x20 <= prev <= 0x7E or prev in (9, 10, 13)
    if text:                          # first zero is the string's terminator
        # (the terminator itself can be included: a real terminator never differs)
        return e - s <= 4 and (e % 2 == 0 or e == len(got))
    return e - s <= 3 and e % 2 == 0  # pad after binary data (e.g. a double)


def textish(c):
    return 0x20 <= c <= 0x7E or c in (9, 10, 13)


def group_pad(got, want, k):
    """Items are 4-byte aligned: bytes after a NUL inside the same aligned group are pads when
    both sides hold text-like leftovers (the garbage is always fragments of source text)."""
    g = k & ~3
    return (any(got[p] == 0 for p in range(g, k)) and textish(want[k])
            and (got[k] == 0 or textish(got[k])))


def probe_obj(mod):
    """Compile a copy of the module's source with different text in front of it. Watcom 10.0a
    fills alignment pads with leftovers of its own buffers, so the bytes that change between
    the two compiles are pads, not data. Returns the probe obj path or None."""
    import subprocess
    for sub in ('prey', 'libmact'):
        src = os.path.join(ROOT, 'src', sub, mod + '.c')
        if os.path.exists(src):
            break
    else:
        return None
    pdir = os.path.join(ROOT, 'build', 'padprobe')
    os.makedirs(pdir, exist_ok=True)
    psrc = os.path.join(pdir, mod + '.c')
    pobj = os.path.join(pdir, mod + '.obj')
    if os.path.exists(pobj) and os.path.getmtime(pobj) > os.path.getmtime(src):
        return pobj
    text = open(src, 'rb').read()
    open(psrc, 'wb').write(b'/* ' + b'QZ' * 3000 + b' */\n' + text)
    flags = os.path.splitext(src)[0] + '.flags'
    if os.path.exists(flags):
        open(os.path.splitext(psrc)[0] + '.flags', 'wb').write(open(flags, 'rb').read())
    elif sub == 'libmact':                               # wcc.ps1 picks -fp3 by path
        open(os.path.splitext(psrc)[0] + '.flags', 'wb').write(b'-d1 -5r -fp3 -fpi87 -oneatx -s')
    env = dict(os.environ, PREY_OBJDIR=pdir, PREY_INCLUDE=os.path.dirname(src))
    subprocess.run(['pwsh', '-NoProfile', '-File', os.path.join(ROOT, 'tools', 'wcc.ps1'), psrc],
                   cwd=ROOT, env=env, capture_output=True)
    return pobj if os.path.exists(pobj) else None


def compare_data(objpath, mod=None, verbose=False, quiet=False):
    out = (lambda *a: None) if quiet else print
    mod = (mod or os.path.splitext(os.path.basename(objpath))[0]).lower()
    b = open(os.path.join(ROOT, 'orig', 'PREY.EXE'), 'rb').read()
    d = WatcomDebug(b)
    mi = next(i for i, m in enumerate(d.mods)
              if m['name'].lower().split('\\')[-1].rsplit('.', 1)[0] == mod)
    chunks = sorted((c[1], c[2]) for c in d.chunks.values() if c[3] == mi and c[0] == 3)
    o = Obj(objpath)
    pobj = probe_obj(mod)
    po = Obj(pobj) if pobj else None
    segs = [(n, o.seg_index(n)) for n in ORDER]
    segs = [(n, i) for n, i in segs if i and o.segs[i][1]]
    ok = True
    if len(segs) != len(chunks):
        out('%s: exe has %d data chunks %s, obj has %s' % (
            mod, len(chunks), ['%X' % s for _, s in chunks], ['%s:%X' % (n, o.segs[i][1]) for n, i in segs]))
        return False
    for (start, size), (name, i) in zip(chunks, segs):
        osize = o.segs[i][1]
        # chunk sizes include alignment padding up to the next chunk
        if osize > size or size - osize > 15:
            out('  %-6s exe %X bytes, obj %X bytes  SIZE DIFF' % (name, size, osize))
            ok = False
            continue
        if name == '_BSS':
            out('  %-6s %X bytes  OK (size)' % (name, size))
            continue
        want = obj_bytes(b, 3, start, osize)
        got = bytes(o.text.get(i, bytearray(osize)))
        mask = o.fix.get(i, set())
        bad = [k for k in range(osize) if k not in mask and got[k] != want[k]]
        pgot = None
        if po and po.seg_index(name) and po.segs[po.seg_index(name)][1] == osize:
            pgot = bytes(po.text.get(po.seg_index(name), bytearray(osize)))
        pads = [k for k in bad if is_pad(got, k) or (pgot is not None and pgot[k] != got[k])
                or group_pad(got, want, k)]
        bad = [k for k in bad if k not in pads]
        if pads:
            PAD_GARBAGE.extend((start + k, want[k]) for k in pads)
        note = ' (%d pad bytes hold compiler garbage)' % len(pads) if pads else ''
        out('  %-6s %X bytes  %s%s' % (name, osize, 'OK' if not bad else '%d bytes differ, first +%X' % (len(bad), bad[0]), note))
        if bad:
            ok = False
            if verbose:
                k = bad[0]
                out('      exe: %r' % want[max(0, k - 8):k + 24])
                out('      obj: %r' % got[max(0, k - 8):k + 24])
    out('%s data: %s' % (mod, 'MATCH' if ok else 'NO MATCH'))
    return ok


if __name__ == '__main__':
    args = [a for a in sys.argv[1:] if not a.startswith('-')]
    sys.exit(0 if compare_data(args[0], args[1] if len(args) > 1 else None, '-v' in sys.argv) else 1)
