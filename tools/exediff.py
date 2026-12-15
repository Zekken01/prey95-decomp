"""Region-level diff of two LE executables (built vs original).

usage: python -I tools/exediff.py [build/PREY.EXE] [orig/PREY.EXE]
Reports, per LE object, the first differing offset and count of differing bytes (objects are
compared over their file pages), then the MZ stub / LE header area and the trailing debug block.
"""
import os
import struct
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))


def le_info(b):
    lf = struct.unpack_from('<I', b, 0x3C)[0]
    pagesize = struct.unpack_from('<I', b, lf + 0x28)[0]
    objtab = struct.unpack_from('<I', b, lf + 0x40)[0] + lf
    nobj = struct.unpack_from('<I', b, lf + 0x44)[0]
    datapages = struct.unpack_from('<I', b, lf + 0x80)[0]
    objs = []
    for i in range(nobj):
        vsize, base, flags, pidx, pcnt, _ = struct.unpack_from('<6I', b, objtab + 24 * i)
        start = datapages + (pidx - 1) * pagesize
        objs.append((i + 1, base, vsize, start, min(pcnt * pagesize, vsize)))
    return lf, datapages, objs


def count(a, b):
    n = sum(1 for x, y in zip(a, b) if x != y) + abs(len(a) - len(b))
    first = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), None)
    if first is None and len(a) != len(b):
        first = min(len(a), len(b))
    return n, first


def main():
    nb = open(sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'build', 'PREY.EXE'), 'rb').read()
    ob = open(sys.argv[2] if len(sys.argv) > 2 else os.path.join(ROOT, 'orig', 'PREY.EXE'), 'rb').read()
    _, ndp, nobjs = le_info(nb)
    _, odp, oobjs = le_info(ob)
    n, f = count(nb[:ndp], ob[:odp])
    print('headers (0..datapages): %d bytes differ%s' % (n, '' if f is None else ', first at %#x' % f))
    end_n = end_o = 0
    for (i, base, vs, st, ln), (_, obase, ovs, ost, oln) in zip(nobjs, oobjs):
        a, c = nb[st:st + ln], ob[ost:ost + oln]
        n, f = count(a, c)
        print('object %d @%#x vsize %#x/%#x file %#x/%#x: %s' % (
            i, base, vs, ovs, ln, oln,
            'IDENTICAL' if n == 0 else '%d bytes differ, first at +%#x (va %#x)' % (n, f, base + f)))
        end_n, end_o = max(end_n, st + ln), max(end_o, ost + oln)
    n, f = count(nb[end_n:], ob[end_o:])
    print('after objects (debug info): %d/%d bytes, %d differ' % (len(nb) - end_n, len(ob) - end_o, n))


if __name__ == '__main__':
    main()
