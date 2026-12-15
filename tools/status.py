"""Progress over every C module of PREY.EXE (game + MACT).

usage: python -I tools/status.py [--no-build]
Builds each src/{prey,libmact}/<module>.c that exists (via tools/wcc.ps1) and compares it.
Writes docs/STATUS.md.
"""
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from compare import compare, exe_image          # noqa: E402
from watcom_dbg import WatcomDebug              # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))


def main():
    build = '--no-build' not in sys.argv
    b, _ = exe_image()
    d = WatcomDebug(b)
    rows = []
    tot = {'funcs': 0, 'funcs_ok': 0, 'size': 0, 'size_ok': 0}
    for i, m in enumerate(d.mods):
        path = m['name']
        if '\\PREY\\' in path:
            sub = 'prey'
        elif '\\LIBMACT\\' in path:
            sub = 'libmact'
        else:
            continue
        name = path.split('\\')[-1][:-2]
        size = sum(c[2] for c in d.chunks.values() if c[3] == i and c[0] == 1)
        nfun = sum(1 for g in d.gbls if g['mod'] == i and g['kind'] & 4)
        src = os.path.join(ROOT, 'src', sub, name + '.c')
        obj = os.path.join(ROOT, 'build', 'obj', name + '.obj')
        r = None
        if os.path.exists(src):
            if build:
                subprocess.run(['pwsh', '-NoProfile', '-File', os.path.join(ROOT, 'tools', 'wcc.ps1'),
                                os.path.relpath(src, ROOT)], cwd=ROOT, capture_output=True)
            if os.path.exists(obj):
                try:
                    r = compare(obj, name, quiet=True)
                except Exception as e:      # noqa: BLE001
                    r = {'ok': False, 'funcs_ok': 0, 'err': str(e)}
        ok = r['funcs_ok'] if r else 0
        done = bool(r and r['ok'])
        tot['funcs'] += nfun
        tot['funcs_ok'] += ok
        tot['size'] += size
        tot['size_ok'] += size if done else 0
        rows.append((sub + '/' + name, nfun, ok, size, 'MATCH' if done else ('started' if r else '-')))
    lines = ['# Match status', '',
             'Functions matching: %d / %d. Modules fully matching: %d / %d (%.1f%% of C code bytes).' % (
                 tot['funcs_ok'], tot['funcs'], sum(r[4] == 'MATCH' for r in rows), len(rows),
                 100.0 * tot['size_ok'] / tot['size']), '',
             '| Module | Functions | Matching | Code bytes | State |', '|---|---|---|---|---|']
    lines += ['| %s | %d | %d | 0x%X | %s |' % r for r in rows]
    text = '\n'.join(lines) + '\n'
    open(os.path.join(ROOT, 'docs', 'STATUS.md'), 'w', newline='\n').write(text)
    print(text)


if __name__ == '__main__':
    main()
