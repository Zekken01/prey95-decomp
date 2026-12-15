"""Compare the C runtime modules inside PREY.EXE with Watcom 10.0a library objects.

usage: python -I tools/crtcheck.py [-v]
Splits the 10.0a libraries (DOS CLIB3R, MATH387R, MATH3R, DOS EMU387) into modules, matches them
to the exe's non-game modules by name, and compares code bytes (fixups ignored).
"""
import os
import struct
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from compare_asm import obj_bytes      # noqa: E402
from omf import Obj                    # noqa: E402
from watcom_dbg import WatcomDebug      # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
WAT = os.path.join(ROOT, '..', 'toolchains', 'watcom10a', 'WATCOM', 'LIB386')
LIBS = ['DOS/CLIB3R.LIB', 'MATH387R.LIB', 'MATH3R.LIB', 'DOS/EMU387.LIB']


def split_lib(path):
    d = open(path, 'rb').read()
    assert d[0] == 0xF0
    page = struct.unpack_from('<H', d, 1)[0] + 3
    p = page
    mods = {}
    while p < len(d) and d[p] != 0xF1:
        start = p
        name = None
        while True:
            typ, ln = d[p], struct.unpack_from('<H', d, p + 1)[0]
            if typ == 0x80:
                n = d[p + 3]
                name = d[p + 4:p + 4 + n].decode('latin-1')
            p += 3 + ln
            if typ in (0x8A, 0x8B):
                break
        mods.setdefault(name, d[start:p])
        p = (p + page - 1) // page * page
    return mods


def base(n):
    n = n.replace('/', '\\').split('\\')[-1].lower()
    return n.rsplit('.', 1)[0]


def main():
    verbose = '-v' in sys.argv
    lib = {}
    for l in LIBS:
        for name, data in split_lib(os.path.join(WAT, l)).items():
            lib.setdefault(base(name), (l, data))
    b = open(os.path.join(ROOT, 'orig', 'PREY.EXE'), 'rb').read()
    dbg = WatcomDebug(b)
    tmp = tempfile.mkdtemp(dir=os.path.join(ROOT, 'build'))
    same = diff = missing = 0
    for i, m in enumerate(dbg.mods):
        if '\\PREY\\' in m['name'] or '\\LIBMACT\\' in m['name'] or m['name'].endswith('.asm'):
            continue
        chunks = [c for c in dbg.chunks.values() if c[3] == i and c[0] == 1]
        if not chunks:
            continue
        seg, start, size, _ = chunks[0]
        key = base(m['name'])
        if key not in lib:
            missing += 1
            if verbose:
                print('  %-12s %4X  not in 10.0a libs' % (key, size))
            continue
        lname, data = lib[key]
        op = os.path.join(tmp, key + '.obj')
        open(op, 'wb').write(data)
        try:
            o = Obj(op)
        except struct.error:
            print('  %-12s parse error' % key)
            continue
        ti = o.seg_index('_TEXT')
        got = bytes(o.text.get(ti, b''))
        mask = o.fix.get(ti, set())
        want = obj_bytes(b, 1, start, size)
        n = min(len(got), size)
        bad = sum(1 for k in range(n) if k not in mask and got[k] != want[k])
        pad = want[len(got):]
        if len(got) > size or (pad and len(pad) > 15):
            bad += abs(len(got) - size)
        if bad == 0:
            same += 1
        else:
            diff += 1
        if verbose or bad:
            print('  %-12s %4X  %-14s %s' % (key, size, lname, 'same' if not bad else
                                              '%d bytes differ (lib size %X)' % (bad, len(got))))
    print('CRT modules: %d identical, %d different, %d not found' % (same, diff, missing))


if __name__ == '__main__':
    main()
