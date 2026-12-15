# Headless IDA pass: apply Watcom symbols, then dump Hex-Rays pseudocode per source module.
# idat -A -c -S"ida\batch.py" -Lida\batch.log ida\PREY.EXE
import os
import re
import ida_auto
import ida_funcs
import ida_hexrays
import ida_pro
import ida_segment
import idautils
import idc

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', 'docs', 'pseudo')

ida_auto.auto_wait()
for s in idautils.Segments():
    seg = ida_segment.getseg(s)
    print('segment %s %X-%X' % (ida_segment.get_segm_name(seg), seg.start_ea, seg.end_ea))

g = {'__name__': 'prey95_symbols', '__file__': os.path.join(HERE, 'prey95_symbols.py')}
exec(compile(open(g['__file__']).read(), g['__file__'], 'exec'), g)
ida_auto.auto_wait()

os.makedirs(OUT, exist_ok=True)
mods = g['MODULES']
bymod = {}
for obj, off, mod, kind, name in g['SYMS']:
    if kind & 4:
        bymod.setdefault(mod, []).append(g['ea_of'](obj, off))

ok = fail = 0
have_hr = ida_hexrays.init_hexrays_plugin()
print('hexrays:', have_hr)
for mod, eas in bymod.items():
    path = mods[mod][0]
    if not re.search(r'\\(PREY|LIBMACT)\\', path):
        continue
    fname = os.path.join(OUT, ('prey_' if '\\PREY\\' in path else 'mact_') + os.path.basename(path) + '.txt')
    with open(fname, 'w', newline='\n') as f:
        f.write('// %s\n' % path)
        for ea in sorted(eas):
            f.write('\n// ---- %s @ %X\n' % (idc.get_name(ea), ea))
            if not have_hr:
                continue
            try:
                cf = ida_hexrays.decompile(ea)
                f.write(str(cf) + '\n')
                ok += 1
            except Exception as e:
                f.write('// decompile failed: %s\n' % e)
                fail += 1
print('pseudocode: %d ok, %d failed' % (ok, fail))
idc.qexit(0)
