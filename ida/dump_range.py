# Dump disassembly for address ranges to docs/asm/asm_modules.s
# idat -A -S"ida\dump_range.py" -Lida\range.log ida\PREY.EXE.i64
import os
import ida_auto
import ida_bytes
import ida_lines
import ida_name
import idc

HERE = os.path.dirname(os.path.abspath(__file__))
RANGES = [('raster.asm + precise.asm (object 2)', 0x30000, 0x3019D),
          ('joystick.asm', 0x2328C, 0x2328C + 0x5F)]
ida_auto.auto_wait()
with open(os.path.join(HERE, '..', 'docs', 'asm', 'asm_modules.s'), 'w', newline='\n') as f:
    for title, start, end in RANGES:
        f.write('\n; ==== %s %X-%X\n' % (title, start, end))
        x = start
        while x < end:
            if not ida_bytes.is_code(ida_bytes.get_flags(x)):
                idc.create_insn(x)
            size = ida_bytes.get_item_size(x) or 1
            n = ida_name.get_name(x)
            if n:
                f.write('%s:\n' % n)
            raw = ida_bytes.get_bytes(x, size) or b''
            text = ida_lines.tag_remove(idc.generate_disasm_line(x, 0) or '')
            f.write('  %06X  %-24s %s\n' % (x, raw.hex(' '), text))
            x += size
print('range dump done')
idc.qexit(0)
