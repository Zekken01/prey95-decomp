"""Move statements to their original source lines by inserting/removing blank lines.

usage: python -I tools/linealign.py src/prey/vector3.c [--write]
Compiles the module (tools/wcc.ps1), pairs its LINNUM entries with the original line table
(docs/lines.txt) by code offset (only meaningful where the code already matches), and rewrites
the source so that every anchored line lands on its original line number: blank lines are inserted
before a statement that is too early, and blank (then comment-only) lines between the previous
anchor and a statement that is too late are removed. Lines that cannot be placed are reported.
Without --write it only reports.
"""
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
    return s == '' or (s.startswith('//') ) or (s.startswith('/*') and s.endswith('*/')) or s in ('*', '=')


def main():
    src = sys.argv[1]
    write = '--write' in sys.argv
    mod = os.path.splitext(os.path.basename(src))[0]
    build(src)
    b, _ = compare.exe_image()
    _, start, _ = compare.module_chunk(WatcomDebug(b), mod)
    want = {off - start: ln for seg, off, ln in orig_lines()[mod] if seg == 1}
    have = obj_lines(os.path.join(ROOT, 'build', 'obj', mod + '.obj'))
    target = {}
    conflicts = []
    for off, ln in have:
        if off in want:
            t = want[off]
            if ln in target and target[ln] != t:
                conflicts.append((ln, target[ln], t))
                target[ln] = min(target[ln], t)
            else:
                target.setdefault(ln, t)
    raw = open(src, 'rb').read().decode('latin-1')
    crlf = '\r\n' in raw
    lines = raw.replace('\r\n', '\n').split('\n')
    out = []
    late = []
    last_anchor_out = 0
    prev_t = 0
    for i, text in enumerate(lines, 1):
        t = target.get(i)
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
    placed = sum(1 for _ in target) - len(late)
    print('%s: %d anchored lines, %d placed, %d too late, %d conflicts' % (
        mod, len(target), placed, len(late), len(conflicts)))
    for i, t, got in late[:15]:
        print('  our line %d wants %d, lands on %d' % (i, t, got))
    for ln, a, c in conflicts[:10]:
        print('  conflict: our line %d maps to orig %d and %d' % (ln, a, c))
    if write:
        t = '\n'.join(out)
        open(src, 'wb').write((t.replace('\n', '\r\n') if crlf else t).encode('latin-1'))
        print('written')


if __name__ == '__main__':
    main()
