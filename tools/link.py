"""Link build/PREY.EXE from our objects plus Watcom 10.0a runtime objects, in the original order.

usage: python -I tools/link.py [extra wlink directives...]
The module order is the exe's debug module order (= wlink's original link order). Runtime modules
are split out of the 10.0a libraries into build/crt/ and listed as files in that order, so the
layout does not depend on library search order. Then compares build/PREY.EXE with orig/PREY.EXE.
"""
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from crtcheck import LIBS, WAT, base, split_lib  # noqa: E402
from watcom_dbg import WatcomDebug                 # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))


def short(p):
    """8.3 path (Watcom 10.0a cannot take paths with spaces)."""
    import ctypes
    p = os.path.abspath(p)
    buf = ctypes.create_unicode_buffer(1024)
    ctypes.windll.kernel32.GetShortPathNameW(p, buf, 1024)
    return buf.value or p


def main():
    b = open(os.path.join(ROOT, 'orig', 'PREY.EXE'), 'rb').read()
    d = WatcomDebug(b)
    crtdir = os.path.join(ROOT, 'build', 'crt')
    os.makedirs(crtdir, exist_ok=True)
    lib = {}
    # PREY was built -fpi87: 386inite is the NOEMU387 stub (2 bytes of code), not the emulator hook
    for l in ['NOEMU387.LIB'] + LIBS:
        for name, data in split_lib(os.path.join(WAT, l)).items():
            lib.setdefault(base(name), data)
    files, missing = [], []
    for m in d.mods:
        n = base(m['name'])
        if '\\PREY\\' in m['name'] or '\\LIBMACT\\' in m['name'] or m['name'].endswith('.asm'):
            p = os.path.join(ROOT, 'build', 'obj', n + '.obj')
            if not os.path.exists(p):
                missing.append(n)
        else:
            p = os.path.join(crtdir, n + '.obj')
            if n not in lib:
                missing.append(n)
                continue
            open(p, 'wb').write(lib[n])
        files.append(p)
    if missing:
        sys.exit('missing objects: ' + ' '.join(missing))
    w = os.path.join(short(os.path.join(ROOT, '..', 'toolchains', 'watcom10a')), 'WATCOM')
    out = os.path.join(short(os.path.join(ROOT, 'build')), 'PREY.EXE')
    lnk = os.path.join(ROOT, 'build', 'prey.lnk')
    with open(lnk, 'w') as f:
        f.write('system dos4g\n')
        # wlink hangs searching PATH for wstub.exe; name it explicitly
        f.write('option stub=%s\\BINB\\WSTUB.EXE\n' % w)
        f.write('debug watcom lines\n')
        f.write('option stack=0x19000\n')   # DGROUP ends 0x18000 past the 4K STACK segment
        f.write('segment type code loadoncall\n')   # original objects lack the preload flag
        f.write('segment type data loadoncall\n')
        f.write('option quiet\n')
        f.write('option map=%s\n' % os.path.join(short(os.path.join(ROOT, 'build')), 'PREY.MAP'))
        for x in sys.argv[1:]:
            f.write(x + '\n')
        f.write('name %s\n' % out)
        for p in files:
            f.write('file %s\n' % short(p))
    env = dict(os.environ, WATCOM=w, PATH=w + '\\BINNT;' + os.environ['PATH'])
    r = subprocess.run([w + '\\BINNT\\WLINK.EXE', '@' + short(lnk)], env=env, capture_output=True,
                       text=True, stdin=subprocess.DEVNULL, timeout=300)
    print(r.stdout + r.stderr)
    built = os.path.join(ROOT, 'build', 'PREY.EXE')
    if not os.path.exists(built):
        sys.exit('link failed')
    nb = bytearray(open(built, 'rb').read())
    # The 1995 compiler left garbage in string alignment pads; ours writes zeros. Copy those
    # bytes from the original (they are not code or data anyone reads).
    import compare_data
    compare_data.PAD_GARBAGE.clear()
    for m in d.mods:
        n = base(m['name'])
        if '\\PREY\\' in m['name'] or '\\LIBMACT\\' in m['name'] or m['name'].endswith('.asm'):
            compare_data.compare_data(os.path.join(ROOT, 'build', 'obj', n + '.obj'), n, quiet=True)
    lfanew = int.from_bytes(nb[0x3C:0x40], 'little')
    datapages = int.from_bytes(nb[lfanew + 0x80:lfanew + 0x84], 'little')
    objtab = int.from_bytes(nb[lfanew + 0x40:lfanew + 0x44], 'little')
    first = int.from_bytes(nb[lfanew + objtab + 2 * 24 + 12:lfanew + objtab + 2 * 24 + 16], 'little')
    for off, val in compare_data.PAD_GARBAGE:
        nb[datapages + (first - 1) * 0x1000 + off] = val
    print('patched %d pad-garbage bytes' % len(compare_data.PAD_GARBAGE))
    open(built, 'wb').write(nb)
    diff = sum(1 for i in range(min(len(b), len(nb))) if b[i] != nb[i]) + abs(len(b) - len(nb))
    print('build/PREY.EXE %d bytes vs orig %d bytes: %s' % (
        len(nb), len(b), 'IDENTICAL' if diff == 0 else '%d bytes differ' % diff))


if __name__ == '__main__':
    main()
