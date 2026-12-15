"""Search orderings of a function's local declarations for the best match.

usage: python -I tools/permute.py src/libmact/clrmap.c FUNC "decl block" [max]
"decl block" is the exact text of the declaration lines (one variable per line, as in the
source). Every permutation (up to max, default 2000) is compiled; best scores are printed and
the best variant is left in build/try/best/.
"""
import itertools
import os
import random
import shutil
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib.util                                        # noqa: E402
_s = importlib.util.spec_from_file_location('trymod', os.path.join(os.path.dirname(__file__), 'try.py'))
T = importlib.util.module_from_spec(_s)
_s.loader.exec_module(T)


def main():
    src, func, block = sys.argv[1], sys.argv[2], sys.argv[3].replace('\\n', '\n')
    mx = int(sys.argv[4]) if len(sys.argv) > 4 else 2000
    mod = os.path.splitext(os.path.basename(src))[0]
    base = open(src).read()
    if block not in base:
        sys.exit('decl block not found')
    lines = [l for l in block.split('\n') if l.strip()]
    perms = list(itertools.permutations(lines)) if len(lines) <= 7 else None
    if perms is None or len(perms) > mx:
        random.seed(1)
        perms = [tuple(lines)] + [tuple(random.sample(lines, len(lines))) for _ in range(mx)]
    best = None
    for n, p in enumerate(perms):
        text = base.replace(block, '\n'.join(p) + ('\n' if block.endswith('\n') else ''), 1)
        obj, err = T.build(text, src, 'perm')
        s = T.score(obj, mod, func) if obj else 9999
        if best is None or s < best[0]:
            best = (s, p)
            os.makedirs(os.path.join(T.ROOT, 'build', 'try', 'best'), exist_ok=True)
            shutil.copy(os.path.join(T.ROOT, 'build', 'try', 'perm', os.path.basename(src)),
                        os.path.join(T.ROOT, 'build', 'try', 'best', os.path.basename(src)))
            print('%d: score %d  %s' % (n, s, ' | '.join(x.strip() for x in p)), flush=True)
            if s == 0:
                break
    print('best', best[0])


if __name__ == '__main__':
    main()
