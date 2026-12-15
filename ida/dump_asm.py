# Dump disassembly of every game/MACT function to docs/asm/<module>.s
# idat -A -S"ida\dump_asm.py" -Lida\asm.log ida\PREY.EXE.i64
import os
import re
import ida_auto
import ida_bytes
import ida_lines
import idautils
import idc

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', 'docs', 'asm')
ida_auto.auto_wait()

g = {'__name__': 'syms'}
src = os.path.join(HERE, 'prey95_symbols.py')
code = open(src).read().split('\ndef ea_of')[0]   # data tables only
exec(code.replace('import idaapi, idc, ida_name, ida_funcs, ida_bytes', ''), g)
mods = g['MODULES']
funcs = sorted((g['LINKED'][o] + off, mod, name) for o, off, mod, kind, name in g['SYMS'] if kind & 4)

os.makedirs(OUT, exist_ok=True)
files = {}
for i, (ea, mod, name) in enumerate(funcs):
    path = mods[mod][0]
    if not re.search(r'\\(PREY|LIBMACT)\\', path):
        continue
    end = funcs[i + 1][0] if i + 1 < len(funcs) else ea + 0x100
    key = ('prey_' if '\\PREY\\' in path else 'mact_') + os.path.basename(path)[:-2] + '.s'
    f = files.get(key) or files.setdefault(key, open(os.path.join(OUT, key), 'w', newline='\n'))
    f.write('\n%s:  ; %X\n' % (name, ea))
    x = ea
    while x < end:
        n = idc.create_insn(x) or ida_bytes.get_item_size(x) or 1
        size = ida_bytes.get_item_size(x) or 1
        raw = ida_bytes.get_bytes(x, size) or b''
        text = ida_lines.tag_remove(idc.generate_disasm_line(x, 0) or '')
        f.write('  %06X  %-24s %s\n' % (x, raw.hex(' '), text))
        x += size
for f in files.values():
    f.close()
print('asm dumped: %d files' % len(files))
idc.qexit(0)
