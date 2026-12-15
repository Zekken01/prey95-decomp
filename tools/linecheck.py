"""Compare an obj's line-number table with the original's (docs/lines.txt).

usage: python -I tools/linecheck.py [module ...]   (default: every obj in build/obj)
For each module prints how many (offset, line) entries agree, and the line offset (ours - orig)
seen most often, which is the shift needed when the code is otherwise placed identically. For a
module whose code differs, also how many entries agree inside the functions that match.
"""
import collections
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare                                  # noqa: E402
from watcom_dbg import WatcomDebug              # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))


def orig_lines():
    mods = {}
    cur = None
    for l in open(os.path.join(ROOT, 'docs', 'lines.txt')):
        l = l.strip()
        if l.startswith('#'):
            cur = mods.setdefault(l[2:].split('\\')[-1].lower().rsplit('.', 1)[0], [])
        elif l and cur is not None:
            a, ln = l.split()
            seg, off = a.split(':')
            cur.append((int(seg), int(off, 16), int(ln)))
    return mods


def obj_lines(path):
    data = open(path, 'rb').read()
    p, out = 0, []
    while p < len(data):
        typ, ln = data[p], struct.unpack_from('<H', data, p + 1)[0]
        d = data[p + 3:p + 3 + ln - 1]
        p += 3 + ln
        if typ & ~1 == 0x94:
            q = 1 if not d[0] & 0x80 else 2
            q += 1 if not d[q] & 0x80 else 2
            while q < len(d):
                line = struct.unpack_from('<H', d, q)[0]
                if typ & 1:
                    off = struct.unpack_from('<I', d, q + 2)[0]
                    q += 6
                else:
                    off = struct.unpack_from('<H', d, q + 2)[0]
                    q += 4
                out.append((off, line))
    return out


def main():
    b, _ = compare.exe_image()
    dbg = WatcomDebug(b)
    orig = orig_lines()
    objdir = os.path.join(ROOT, 'build', 'obj')
    mods = sys.argv[1:] or sorted(f[:-4] for f in os.listdir(objdir) if f.endswith('.obj'))
    tot = tot_ok = 0
    for m in mods:
        if m not in orig:
            continue
        _, start, _ = compare.module_chunk(dbg, m)
        want = {off - start: ln for seg, off, ln in orig[m] if seg == 1}
        have = dict(obj_lines(os.path.join(objdir, m + '.obj')))
        ok = sum(1 for o, ln in want.items() if have.get(o) == ln)
        deltas = collections.Counter(have[o] - ln for o, ln in want.items() if o in have)
        common = deltas.most_common(1)[0] if deltas else (0, 0)
        extra = ''
        r = compare.compare(os.path.join(objdir, m + '.obj'), m, quiet=True)
        if not r['ok']:
            # code differs: offsets only line up inside functions that match, relative to their start
            fok = fall = 0
            for name, off, oo, n, good in r['func_list']:
                if good:
                    for o, ln in want.items():
                        if off <= o < off + n:
                            fall += 1
                            fok += have.get(o - off + oo) == ln
            extra = '; in matching functions %d/%d' % (fok, fall)
        print('%-10s %4d/%-4d lines agree; most common shift %+d (%d entries); offsets missing %d%s' % (
            m, ok, len(want), common[0], common[1], sum(1 for o in want if o not in have), extra))
        tot += len(want)
        tot_ok += ok
    print('total %d/%d' % (tot_ok, tot))


if __name__ == '__main__':
    main()
