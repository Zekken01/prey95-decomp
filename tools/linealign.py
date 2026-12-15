"""Move statements to their original source lines by inserting/removing blank lines.

usage: python -I tools/linealign.py src/prey/vector3.c [--write]
Compiles the module (tools/wcc.ps1), pairs its LINNUM entries with the original line table
(docs/lines.txt) by code offset (only meaningful where the code already matches), and rewrites
the source so that every anchored line lands on its original line number: blank lines are inserted
before a statement that is too early, and blank (then comment-only) lines between the previous
anchor and a statement that is too late are removed. A line whose code the original attributes to
the same line as the previous anchor (no original entry at its offset) is joined onto that line
(--nojoin disables this). Lines that cannot be placed are reported. Without --write it only reports.
"""
import bisect
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare                                  # noqa: E402
from linecheck import obj_lines, orig_lines     # noqa: E402
from watcom_dbg import WatcomDebug              # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))


def build(src):
    r = subprocess.run(['pwsh', '-NoProfile', '-File', os.path.join(ROOT, 'tools', 'wcc.ps1'), src],
                       cwd=ROOT, capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stdout + r.stderr)


def removable(line):
    s = line.strip()
    return s == '' or (s.startswith('//')) or (s.startswith('/*') and s.endswith('*/')) or s in ('*', '=')


def comment_free(text):
    """text with a trailing // comment turned into /* */ (so more code can follow it)."""
    i = text.find('//')
    if i >= 0 and text.count('"', 0, i) % 2 == 0:
        c = text[i + 2:].strip()
        text = text[:i].rstrip() + ((' /* ' + c + ' */') if c else '')
    return text


def targets(mod):
    """our line -> original line, from the line in effect at each of our LINNUM offsets."""
    b, _ = compare.exe_image()
    _, start, _ = compare.module_chunk(WatcomDebug(b), mod)
    orig = sorted((off - start, ln) for seg, off, ln in orig_lines()[mod] if seg == 1)
    want = dict(orig)
    offs = [o for o, _ in orig]
    have = obj_lines(os.path.join(ROOT, 'build', 'obj', mod + '.obj'))
    exact, effect = {}, {}
    for off, ln in have:
        if off in want:
            exact.setdefault(ln, []).append(want[off])
        else:
            k = bisect.bisect_right(offs, off) - 1
            if k >= 0:
                effect.setdefault(ln, []).append(orig[k][1])
    target, conflicts = {}, []
    for ln in set(exact) | set(effect):
        ts = exact.get(ln) or effect[ln]
        if len(set(ts)) > 1:
            conflicts.append((ln, sorted(set(ts))))
        target[ln] = ts[0]
    return target, conflicts


def main():
    src = sys.argv[1]
    write = '--write' in sys.argv
    join = '--nojoin' not in sys.argv
    mod = os.path.splitext(os.path.basename(src))[0]
    build(src)
    target, conflicts = targets(mod)
    raw = open(src, 'rb').read().decode('latin-1')
    crlf = '\r\n' in raw
    lines = raw.replace('\r\n', '\n').split('\n')
    out = []
    late = []
    joined = 0
    last_anchor_out = 0     # output index (1-based) of the previous anchored line
    prev_t = 0
    pending = []            # unanchored lines since the previous anchor (indices into out)
    for i, text in enumerate(lines, 1):
        t = target.get(i)
        pre = text.lstrip().startswith('#')
        if t is not None and t == prev_t and join and not pre and last_anchor_out:
            # same original line as the previous anchor: join everything since it onto it
            tail = [x for x in out[last_anchor_out:] if x.strip()]
            if all(removable(x) for x in tail) and out[last_anchor_out - 1].rstrip().endswith(';'):
                del out[last_anchor_out:]
                parts = [comment_free(out[last_anchor_out - 1])] + [comment_free(x).strip() for x in tail]
                parts.append(text.strip())
                out[last_anchor_out - 1] = ' '.join(parts)
                joined += 1
                continue
        if t is not None and t > prev_t:
            cur = len(out) + 1
            if cur < t:
                out.extend([''] * (t - cur))
            elif cur > t:
                # remove blank, then comment-only, lines emitted since the previous anchor
                for pred in (lambda s: s.strip() == '', removable):
                    k = len(out) - 1
                    while len(out) + 1 > t and k >= last_anchor_out:
                        if pred(out[k]):
                            del out[k]
                        k -= 1
                    if len(out) + 1 <= t:
                        break
                if len(out) + 1 < t:
                    out.extend([''] * (t - len(out) - 1))
                if len(out) + 1 != t:
                    late.append((i, t, len(out) + 1))
            last_anchor_out = len(out) + 1
            prev_t = t
        out.append(text)
    while len(out) > 1 and out[-1].strip() == '' and out[-2].strip() == '':
        out.pop()
    placed = len(target) - len(late)
    print('%s: %d anchored lines, %d placed, %d joined, %d too late, %d conflicts' % (
        mod, len(target), placed, joined, len(late), len(conflicts)))
    for i, t, got in late[:25]:
        print('  our line %d wants %d, lands on %d' % (i, t, got))
    for ln, ts in sorted(conflicts)[:15]:
        print('  conflict: our line %d maps to orig %s' % (ln, ts))
    if write:
        t = '\n'.join(out)
        open(src, 'wb').write((t.replace('\n', '\r\n') if crlf else t).encode('latin-1'))
        print('written')


if __name__ == '__main__':
    main()
