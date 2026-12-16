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
    # per-process folder so parallel try.py runs don't overwrite each other's objects
    d = os.path.join(ROOT, 'build', 'try', '%d_%s' % (os.getpid(), tag))
    os.makedirs(d, exist_ok=True)
    name = os.path.basename(src)
    p = os.path.join(d, name)
    open(p, 'w', newline='\n').write(text)
    fl = os.path.splitext(src)[0] + '.flags'
    if os.path.exists(fl):
        open(os.path.splitext(p)[0] + '.flags', 'w').write(open(fl).read())
    elif 'libmact' in os.path.abspath(src).lower():     # wcc.ps1 picks -fp3 by path
        open(os.path.splitext(p)[0] + '.flags', 'w').write('-d1 -5r -fp3 -fpi87 -oneatx -s')
    env = dict(os.environ, PREY_OBJDIR=d, PREY_INCLUDE=os.path.dirname(os.path.abspath(src)))
    r = subprocess.run(['pwsh', '-NoProfile', '-File', os.path.join(ROOT, 'tools', 'wcc.ps1'), p],
                       cwd=ROOT, env=env, capture_output=True, text=True)
    obj = os.path.join(d, os.path.splitext(name)[0] + '.obj')
    if r.returncode or not os.path.exists(obj):
        return None, (r.stdout + r.stderr).strip()[:300]
    return obj, ''


def func_bytes(obj, mod, func):
    """(exe bytes, obj bytes, obj fixup mask relative to function) for one function."""
    from omf import Obj
    from watcom_dbg import WatcomDebug
    b, dp = compare.exe_image()
    d = WatcomDebug(b)
    _, start, size = compare.module_chunk(d, mod)
    mi = compare.module_chunk(d, mod)[0]
    funcs = sorted(g['off'] - start for g in d.gbls if g['mod'] == mi and g['kind'] & 4 and g['seg'] == 1)
    fo = next(g['off'] - start for g in d.gbls if g['mod'] == mi and g['name'] in (func, func + '_'))
    fe = next((x for x in funcs if x > fo), size)
    want = b[dp + start + fo:dp + start + fe]
    o = Obj(obj)
    ti = o.seg_index('_TEXT')
    got = bytes(o.text[ti])
    pubs = sorted(off for n, s, off in o.publics if s == ti)
    oo = next(off for n, s, off in o.publics if s == ti and n in (func, func + '_'))
    oe = next((x for x in pubs if x > oo), len(got))
    mask = {k - oo for k in o.fix.get(ti, ()) if oo <= k < oe}
    return want, got[oo:oe], mask


def score(obj, mod, func):
    """Bytes of the exe function not reproduced, after aligning (so one early insertion does
    not count every following byte). 0 = identical."""
    import difflib
    try:
        want, got, mask = func_bytes(obj, mod, func)
    except StopIteration:
        return -1
    g = bytes(want[k] if k in mask and k < len(want) else got[k] for k in range(len(got)))
    if g == want:
        return 0
    sm = difflib.SequenceMatcher(None, want, g, autojunk=False)
    same = sum(bl.size for bl in sm.get_matching_blocks())
    return max(len(want), len(g)) - same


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
