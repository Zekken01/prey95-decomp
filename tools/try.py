"""Try source variants of one function without touching the real file.

usage: python -I tools/try.py src/libmact/tokenlib.c FUNC variants.txt
variants.txt: blocks separated by a line '%%'. Each block is 'old text' / '@@' / 'new text';
several old/new pairs may be chained with '&&' lines. Each variant is applied to a copy of the
source, compiled into build/try/, and the named function's diff count is printed (0 = match).
"""
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare                               # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))


def build(text, src, tag):
    d = os.path.join(ROOT, 'build', 'try', tag)
    os.makedirs(d, exist_ok=True)
    name = os.path.basename(src)
    p = os.path.join(d, name)
    open(p, 'w', newline='\n').write(text)
    fl = os.path.splitext(src)[0] + '.flags'
    if os.path.exists(fl):
        open(os.path.splitext(p)[0] + '.flags', 'w').write(open(fl).read())
    env = dict(os.environ, PREY_OBJDIR=d, PREY_INCLUDE=os.path.dirname(os.path.abspath(src)))
    r = subprocess.run(['pwsh', '-NoProfile', '-File', os.path.join(ROOT, 'tools', 'wcc.ps1'), p],
                       cwd=ROOT, env=env, capture_output=True, text=True)
    obj = os.path.join(d, os.path.splitext(name)[0] + '.obj')
    if r.returncode or not os.path.exists(obj):
        return None, (r.stdout + r.stderr).strip()[:300]
    return obj, ''


def score(obj, mod, func):
    import io
    import contextlib
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        compare.compare(obj, mod)
    for line in buf.getvalue().splitlines():
        if re.search(r'\b%s_?\s' % re.escape(func), line):
            m = re.search(r'DIFF (\d+)', line)
            return 0 if 'OK' in line.split()[-1:] or ' OK' in line else int(m.group(1)) if m else -1
    return -1


def main():
    src, func, vfile = sys.argv[1:4]
    mod = os.path.splitext(os.path.basename(src))[0]
    base = open(src).read()
    blocks = open(vfile).read().split('\n%%\n')
    obj, err = build(base, src, 'base')
    print('base: %s' % (score(obj, mod, func) if obj else err))
    for n, blk in enumerate(blocks):
        text = base
        okay = True
        for pair in blk.split('\n&&\n'):
            if '\n@@\n' not in pair:
                continue
            old, new = pair.split('\n@@\n', 1)
            if old not in text:
                print('v%d: old text not found: %r' % (n, old[:60]))
                okay = False
                break
            text = text.replace(old, new, 1)
        if not okay:
            continue
        obj, err = build(text, src, 'v%d' % n)
        print('v%d: %s' % (n, score(obj, mod, func) if obj else err))


if __name__ == '__main__':
    main()
