"""List functions that match with objects from one build dir but not another.

usage: python -I tools/cmpdirs.py build/obj build/obj_105
"""
import io
import os
import re
import sys
from contextlib import redirect_stdout

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare                                  # noqa: E402


def results(obj):
    buf = io.StringIO()
    with redirect_stdout(buf):
        try:
            compare.compare(obj, None, True)
        except Exception as e:                  # noqa: BLE001
            print('ERR', e)
    out = {}
    for line in buf.getvalue().splitlines():
        m = re.match(r'\s+(\w+_?)\s+[0-9A-F]{8}\s+[0-9A-F]+\s+(OK|DIFF (\d+))', line)
        if m:
            out[m.group(1)] = 0 if m.group(2) == 'OK' else int(m.group(3))
    return out


def main():
    a_dir, b_dir = sys.argv[1], sys.argv[2]
    for name in sorted(os.listdir(b_dir)):
        if not name.endswith('.obj') or not os.path.exists(os.path.join(a_dir, name)):
            continue
        a = results(os.path.join(a_dir, name))
        b = results(os.path.join(b_dir, name))
        for f in a:
            if f in b and b[f] < a[f]:
                print('%-10s %-32s %s: %d  %s: %d' % (name[:-4], f, a_dir, a[f], b_dir, b[f]))


if __name__ == '__main__':
    main()
