"""Disassemble one function of PREY.EXE with the original source line numbers beside it.

usage: python tools/lineasm.py FUNC [FUNC ...]

The exe's debug info maps code offsets to source lines, so this shows which instructions came
from the same original line (several statements on one line = usually a macro), and in which
order the statements stood. The scheduler moves instructions, so a line's first instruction is
where its earliest scheduled instruction ended up.
Needs capstone: python -m pip install --target build/pylib capstone
"""
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
sys.path[:0] = [os.path.join(ROOT, 'tools'), os.path.join(ROOT, 'build', 'pylib')]
import capstone                                              # noqa: E402
import compare                                               # noqa: E402

BASE = 0x10000


def main():
    if len(sys.argv) < 2:
        raise SystemExit(__doc__)
    funcs = open(os.path.join(ROOT, 'docs', 'functions.txt')).read()
    lines = {}
    for l in open(os.path.join(ROOT, 'docs', 'lines.txt')):
        m = re.match(r'1:([0-9A-F]{6}) (\d+)$', l.strip())
        if m:
            lines[int(m.group(1), 16) + BASE] = int(m.group(2))
    exe, code = compare.exe_image()       # file bytes, file offset of linked address 0x10000
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for name in sys.argv[1:]:
        m = re.search(r'(\d+)-(\d+)\s+([0-9A-F]{8})\s+([0-9A-F]+) %s_\s' % re.escape(name), funcs)
        if not m:
            raise SystemExit('no such function: ' + name)
        start, size = int(m.group(3), 16), int(m.group(4), 16)
        print('%s  lines %s-%s' % (name, m.group(1), m.group(2)))
        for i in md.disasm(exe[code + start - BASE:code + start - BASE + size], start):
            print('%5s  +%03X  %-7s %s' % (lines.get(i.address, ''), i.address - start, i.mnemonic, i.op_str))


if __name__ == '__main__':
    main()
