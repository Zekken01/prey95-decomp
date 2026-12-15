"""Compare the code segment of an assembled .asm module with PREY.EXE.

usage: python -I tools/compare_asm.py build/obj/raster.obj raster [-v]
Finds the module's code chunk (any LE object) in the debug address map and compares it with the
obj's first non-empty code segment; fixup bytes ignored.
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from omf import Obj                     # noqa: E402
from watcom_dbg import WatcomDebug       # noqa: E402

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')


def obj_bytes(b, objnum, off, size):
    lfanew = struct.unpack_from('<I', b, 0x3C)[0]
    objtab = struct.unpack_from('<I', b, lfanew + 0x40)[0]
    pagemap = struct.unpack_from('<I', b, lfanew + 0x48)[0]
    pagesize = struct.unpack_from('<I', b, lfanew + 0x28)[0]
    datapages = struct.unpack_from('<I', b, lfanew + 0x80)[0]
    first = struct.unpack_from('<I', b, lfanew + objtab + (objnum - 1) * 24 + 12)[0]
    out = bytearray()
    for i in range(off, off + size):
        page = first + i // pagesize          # 1-based logical page
        pe = lfanew + pagemap + (page - 1) * 4
        num = (b[pe + 1] << 8) | b[pe + 2]    # LE: 3-byte big-endian page number + flags
        out.append(b[datapages + (num - 1) * pagesize + i % pagesize])
    return bytes(out)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('-')]
    objpath, mod = args[0], args[1].lower()
    b = open(os.path.join(ROOT, 'orig', 'PREY.EXE'), 'rb').read()
    d = WatcomDebug(b)
    mi = next(i for i, m in enumerate(d.mods) if m['name'].lower().split('\\')[-1].rsplit('.', 1)[0] == mod)
    seg, start, size, _ = next(c for c in d.chunks.values() if c[3] == mi and c[0] in (1, 2))
    want = obj_bytes(b, seg, start, size)
    o = Obj(objpath)
    ti = next(i for i in range(1, len(o.segs)) if o.segs[i][1] and i in o.text
              and o.segs[i][0] not in ('_DATA', '_BSS', 'CONST', 'CONST2'))
    got = bytes(o.text[ti])
    mask = o.fix.get(ti, set())
    bad = [i for i in range(max(len(got), size))
           if i not in mask and (i >= len(got) or i >= size or got[i] != want[i])]
    print('%s: exe obj%d+%X size %X, asm %s size %X: %s' % (
        mod, seg, start, size, o.segs[ti][0], len(got), 'MATCH' if not bad else '%d bytes differ' % len(bad)))
    if bad and '-v' in sys.argv:
        for i in bad[:8]:
            print('  +%X exe %s obj %s' % (i, want[i:i + 1].hex() if i < size else '--',
                                            got[i:i + 1].hex() if i < len(got) else '--'))
    sys.exit(0 if not bad else 1)


if __name__ == '__main__':
    main()
