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


def compare_data(objpath, mod=None, verbose=False, quiet=False):
    out = (lambda *a: None) if quiet else print
    mod = (mod or os.path.splitext(os.path.basename(objpath))[0]).lower()
    b = open(os.path.join(ROOT, 'orig', 'PREY.EXE'), 'rb').read()
    d = WatcomDebug(b)
    mi = next(i for i, m in enumerate(d.mods)
              if m['name'].lower().split('\\')[-1].rsplit('.', 1)[0] == mod)
    chunks = sorted((c[1], c[2]) for c in d.chunks.values() if c[3] == mi and c[0] == 3)
    o = Obj(objpath)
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
        if osize > size or size - osize > 3:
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
        out('  %-6s %X bytes  %s' % (name, osize, 'OK' if not bad else '%d bytes differ, first +%X' % (len(bad), bad[0])))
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
