"""Move statements to their original source lines by inserting/removing blank lines.

usage: python -I tools/linealign.py src/prey/vector3.c [--write]
Compiles the module (tools/wcc.ps1), pairs its LINNUM entries with the original line table
(docs/lines.txt) by code offset (only meaningful where the code already matches), and rewrites
the source so that every anchored line lands on its original line number: blank lines are inserted
before a statement that is too early, and blank (then comment-only) lines between the previous
anchor and a statement that is too late are removed. A line whose code the original attributes to
the same line as the previous anchor (no original entry at its offset) is joined onto that line
(--nojoin disables this). If that is not enough, unanchored lines (continuations, braces,
declarations) are joined onto the line before them (--nosqueeze disables this). Lines that cannot be placed are reported. Without --write it only reports.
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


def depth(text):
    """paren depth at the end of a line (ignoring strings and comments roughly)."""
    d, q = 0, None
    for i, c in enumerate(text):
        if q:
            if c == q and text[i - 1] != '\\':
                q = None
        elif c in '"\'':
            q = c
        elif text.startswith('//', i) or text.startswith('/*', i):
            break
        elif c == '(':
            d += 1
        elif c == ')':
            d -= 1
    return d


CTRL = ('if ', 'if(', 'else', 'while', 'for ', 'for(')


def unbrace(out, first, text, nxt):
    """out ends with a lone '{' after a control line, text is a single statement and nxt the
    closing '}': drop the braces (the caller skips nxt). Returns True if done."""
    if len(out) <= first or out[-1].strip() != '{' or len(out) < 2:
        return False
    hdr = out[-2].strip()
    body = text.strip()
    if not hdr.startswith(CTRL) or hdr.startswith('#') or not body.endswith(';') or \
            body.startswith(('if', 'for', 'while', 'do', 'switch', 'case', 'default', '#', '{')):
        return False
    if nxt is None or nxt.strip() != '}':
        return False
    del out[-1]
    return True


def comment_state(out):
    """for each line: True if it starts inside a block comment or leaves one open."""
    res, inside = [], False
    for text in out:
        start = inside
        i = 0
        while i < len(text):
            if inside:
                j = text.find('*/', i)
                if j < 0:
                    break
                inside, i = False, j + 2
            else:
                j = text.find('/*', i)
                k = text.find('//', i)
                if j < 0 or 0 <= k < j:
                    break
                inside, i = True, j + 2
        res.append(start or inside)
    return res


def shrink_comments(out, first, t):
    """Collapse multi-line block comments in out[first:] to one line, then drop them, until the
    next line lands on t. Returns the number of lines saved."""
    saved = 0
    for drop in (False, True):
        k = len(out) - 1
        while len(out) + 1 > t and k >= first:
            s = out[k].strip()
            if s.endswith('*/') and ('/*' not in s or drop):
                j = k
                while j >= first and '/*' not in out[j]:
                    j -= 1
                if j >= first and out[j].strip().startswith('/*') and (j < k or drop):
                    if drop:
                        del out[j:k + 1]
                        saved += k + 1 - j
                    else:
                        words = ' '.join(x.strip().strip('/*=-').strip() for x in out[j:k + 1])
                        words = ' '.join(w for w in words.split() if w.strip('=-*'))
                        out[j:k + 1] = ['/* ' + words + ' */' if words else '/* */']
                        saved += k - j
                    k = j
            k -= 1
    return saved


def squeeze_lines(out, first, t):
    """Join unanchored lines out[first:] (0-based; out[first-1] is the previous anchor) onto the
    line before them until the next line lands on t. Continuations of an unfinished expression go
    first, then lone braces, then anything else (declarations). Returns the number of joins."""
    cs = comment_state(out)

    def ok(k):
        a, b = out[k - 1].lstrip(), out[k].lstrip()
        return not a.startswith('#') and not b.startswith('#') and b != '' and \
            not a.rstrip().endswith('\\') and not cs[k - 1] and not cs[k]

    def join(k):
        out[k - 1] = comment_free(out[k - 1]).rstrip() + ' ' + out[k].strip()
        del out[k]
        del cs[k]

    n = 0
    # 1. a parameter list on its own lines goes onto the function name, 2. unfinished expressions
    for pref in (lambda k: out[k].strip().startswith('(') and not out[k - 1][:1].isspace() and
                 not out[k - 1].rstrip().endswith((';', '{', '}')),
                 lambda k: depth(out[k - 1]) > 0):
        k = max(first, 1)
        while k < len(out) and (len(out) + 1 > t or depth(out[k - 1]) > 0):
            if ok(k) and pref(k):
                join(k)
                n += 1
            else:
                k += 1
    prefs = (lambda k: out[k].strip() == '{',
             lambda k: out[k].strip() in ('}', 'else', '{', '};'),
             lambda k: True)
    for pref in prefs:
        k = len(out) - 1
        while len(out) + 1 > t and k >= first:
            if ok(k) and pref(k):
                join(k)
                n += 1
            k -= 1
    return n


def func_map(mod):
    """[(obj start, obj end, exe start, exe end)] of the functions whose code matches, or None
    when the whole module matches (then obj and exe offsets agree)."""
    r = compare.compare(os.path.join(ROOT, 'build', 'obj', mod + '.obj'), mod, quiet=True)
    if r['ok']:
        return None
    return [(oo, oo + n, off, off + n) for name, off, oo, n, ok in r['func_list'] if ok and n]


def targets(mod):
    """our line -> (original line, function index), from the line in effect at each of our LINNUM
    offsets. In a module that only partly matches, only functions whose code matches count."""
    b, _ = compare.exe_image()
    _, start, _ = compare.module_chunk(WatcomDebug(b), mod)
    orig = sorted((off - start, ln) for seg, off, ln in orig_lines()[mod] if seg == 1)
    want = dict(orig)
    offs = [o for o, _ in orig]
    have = obj_lines(os.path.join(ROOT, 'build', 'obj', mod + '.obj'))
    fm = func_map(mod)
    exact, effect = {}, {}
    for off, ln in have:
        fid, lo = 0, 0
        if fm is not None:
            hit = [(k, f) for k, f in enumerate(fm) if f[0] <= off < f[1]]
            if not hit:
                continue
            fid, (o0, o1, e0, e1) = hit[0]
            off, lo = off - o0 + e0, e0
        if off in want:
            exact.setdefault(ln, []).append((want[off], fid))
        else:
            k = bisect.bisect_right(offs, off) - 1
            if k >= 0 and offs[k] >= lo:
                effect.setdefault(ln, []).append((orig[k][1], fid))
    target, conflicts = {}, []
    for ln in set(exact) | set(effect):
        ts = exact.get(ln) or effect[ln]
        if len(set(t for t, _ in ts)) > 1:
            conflicts.append((ln, sorted(set(t for t, _ in ts))))
        target[ln] = ts[0]
    return target, conflicts, fm is not None


def main():
    src = sys.argv[1]
    write = '--write' in sys.argv
    join = '--nojoin' not in sys.argv
    squeeze = '--nosqueeze' not in sys.argv
    mod = os.path.splitext(os.path.basename(src))[0]
    build(src)
    target, conflicts, partial = targets(mod)
    fids = {ln: f for ln, (t, f) in target.items()}
    target = {ln: t for ln, (t, f) in target.items()}
    if partial:
        print('%s: code differs; using only functions that match' % mod)
    raw = open(src, 'rb').read().decode('latin-1')
    crlf = '\r\n' in raw
    lines = raw.replace('\r\n', '\n').split('\n')
    out = []
    late = []
    joined = squeezed = 0
    last_anchor_out = 0     # output index (1-based) of the previous anchored line
    prev_t = 0
    prev_f = None
    unbraced = False        # the previous anchor lost its braces: nothing may join it
    pending = []            # unanchored lines since the previous anchor (indices into out)
    skip = set()
    for i, text in enumerate(lines, 1):
        if i in skip:
            continue
        t = target.get(i)
        # in a partly matching module, only squeeze within one matching function
        local = not partial or (t is not None and fids.get(i) == prev_f)
        pre = text.lstrip().startswith('#')
        if t is not None and t == prev_t and join and not pre and last_anchor_out and not unbraced:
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
            unbraced = False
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
                if squeeze and local and last_anchor_out and len(out) + 1 > t and \
                        unbrace(out, last_anchor_out, text, lines[i] if i < len(lines) else None):
                    skip.add(i + 1)
                    unbraced = True
                    squeezed += 1
                if squeeze and local and last_anchor_out and len(out) + 1 > t:
                    squeezed += shrink_comments(out, last_anchor_out, t)
                if squeeze and local and last_anchor_out:
                    squeezed += squeeze_lines(out, last_anchor_out, t)
                if len(out) + 1 < t:
                    out.extend([''] * (t - len(out) - 1))
                if len(out) + 1 != t:
                    late.append((i, t, len(out) + 1))
            last_anchor_out = len(out) + 1
            prev_t = t
            prev_f = fids.get(i)
        out.append(text)
    while len(out) > 1 and out[-1].strip() == '' and out[-2].strip() == '':
        out.pop()
    placed = len(target) - len(late)
    print('%s: %d anchored lines, %d placed, %d joined, %d squeezed, %d too late, %d conflicts' % (
        mod, len(target), placed, joined, squeezed, len(late), len(conflicts)))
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
