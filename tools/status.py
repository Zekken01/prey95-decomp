"""Progress over every module of PREY.EXE written by 3D Realms (game, MACT, asm).

usage: python -I tools/status.py [--no-build]
Builds each src/{prey,libmact}/<m>.c and src/asm/<m>.asm that exists, compares code and data,
writes docs/STATUS.md.
"""
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from compare import compare, exe_image          # noqa: E402
from compare_data import compare_data           # noqa: E402
from watcom_dbg import WatcomDebug              # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))


def run(script, src):
    subprocess.run(['pwsh', '-NoProfile', '-File', os.path.join(ROOT, 'tools', script),
                    os.path.relpath(src, ROOT)], cwd=ROOT, capture_output=True)


def main():
    build = '--no-build' not in sys.argv
    b, _ = exe_image()
    d = WatcomDebug(b)
    rows = []
    tot = {'funcs': 0, 'funcs_ok': 0, 'size': 0, 'size_ok': 0}
    for i, m in enumerate(d.mods):
        path = m['name']
        if '\\PREY\\' in path:
            sub, ext = 'prey', '.c'
        elif '\\LIBMACT\\' in path:
            sub, ext = 'libmact', '.c'
        elif path.endswith('.asm'):
            sub, ext = 'asm', '.asm'
        else:
            continue
        name = path.split('\\')[-1].rsplit('.', 1)[0]
        size = sum(c[2] for c in d.chunks.values() if c[3] == i and c[0] in (1, 2))
        nfun = sum(1 for g in d.gbls if g['mod'] == i and (g['kind'] & 4 or g['seg'] == 2))
        src = os.path.join(ROOT, 'src', sub, name + ext)
        obj = os.path.join(ROOT, 'build', 'obj', name + '.obj')
        code = data = None
        ok = 0
        if os.path.exists(src):
            if build:
                run('wasm.ps1' if ext == '.asm' else 'wcc.ps1', src)
            if os.path.exists(obj):
                try:
                    if ext == '.asm':
                        r = subprocess.run([sys.executable, '-I', os.path.join(ROOT, 'tools', 'compare_asm.py'),
                                            obj, name], capture_output=True)
                        code = r.returncode == 0
                        ok = nfun if code else 0
                    else:
                        r = compare(obj, name, quiet=True)
                        code, ok = r['ok'], r['funcs_ok']
                    data = compare_data(obj, name, quiet=True)
                except Exception:               # noqa: BLE001
                    code = False
        done = bool(code and data)
        tot['funcs'] += nfun
        tot['funcs_ok'] += ok
        tot['size'] += size
        tot['size_ok'] += size if done else 0
        state = 'MATCH' if done else ('-' if code is None else 'started')
        rows.append((sub + '/' + name, nfun, ok, size,
                     '-' if code is None else ('yes' if code else 'no'),
                     '-' if data is None else ('yes' if data else 'no'), state))
    lines = ['# Match status', '',
             'Functions matching: %d / %d. Modules fully matching (code + data): %d / %d (%.1f%% of code bytes).' % (
                 tot['funcs_ok'], tot['funcs'], sum(r[6] == 'MATCH' for r in rows), len(rows),
                 100.0 * tot['size_ok'] / tot['size']), '',
             '| Module | Functions | Matching | Code bytes | Code | Data | State |',
             '|---|---|---|---|---|---|---|']
    lines += ['| %s | %d | %d | 0x%X | %s | %s | %s |' % r for r in rows]
    text = '\n'.join(lines) + '\n'
    open(os.path.join(ROOT, 'docs', 'STATUS.md'), 'w', newline='\n').write(text)

    # mirror into README between the status markers
    readme = os.path.join(ROOT, 'README.md')
    r = open(readme, encoding='utf-8').read()
    a, z = '<!-- status:begin -->', '<!-- status:end -->'
    if a in r and z in r:
        body = '\n'.join(lines[2:])          # drop the "# Match status" heading
        r = r[:r.index(a) + len(a)] + '\n' + body + '\n' + r[r.index(z):]
        open(readme, 'w', encoding='utf-8', newline='\n').write(r)
    print(text)


if __name__ == '__main__':
    main()
