"""Replace one function's definition in a source file with the text of another file (keeps CRLF).

usage: python -I tools/splicefn.py SRC FUNC NEWFUNC.c
The old definition runs from the line starting with its return type and name up to the next line
that is exactly '}' or '   }' at function level (the project's brace style).
"""
import re
import sys

src, func, newf = sys.argv[1], sys.argv[2], sys.argv[3]
raw = open(src, 'rb').read().decode('latin-1')
crlf = '\r\n' in raw
t = raw.replace('\r\n', '\n')
new = open(newf, 'rb').read().decode('latin-1').replace('\r\n', '\n').strip('\n') + '\n'
m = None
for c in re.finditer(r'^[A-Za-z_][\w \*]*\b%s\s*\(' % re.escape(func), t, re.M):
    b = t.find('{', c.end())
    if b >= 0 and ';' not in t[c.end():b]:      # a definition, not a prototype
        m = c
        break
if not m:
    sys.exit('function definition not found')
start = m.start()
# find the opening brace, then match braces
i = t.index('{', m.end())
depth = 0
j = i
while True:
    c = t[j]
    if c == '{':
        depth += 1
    elif c == '}':
        depth -= 1
        if depth == 0:
            break
    j += 1
end = t.index('\n', j) + 1
t = t[:start] + new + t[end:]
open(src, 'wb').write((t.replace('\n', '\r\n') if crlf else t).encode('latin-1'))
print('spliced %s (%d -> %d chars)' % (func, end - start, len(new)))
