"""Unpack WATCOM WPACK archives (the PACKnnnn files on Watcom 10.x install media).

Python port of Open Watcom bld/wpack/c/decode.c (LZSS + Shannon-Fano), including
its own qsort, whose tie order the code assignment depends on.

usage: wunpack.py OUTDIR PACKFILE [PACKFILE.2 ...]   (multi-part packs: give all parts in order)
"""
import struct, sys, os

STRBUF, LAHEAD, THRESHOLD = 4096, 60, 2
NUM_CHARS = 256 - THRESHOLD + LAHEAD
MAXBITS = 16

D_CODE = ([0] * 32 + [1] * 16 + [2] * 16 + [3] * 16 +
          sum(([i] * 8 for i in range(4, 12)), []) +
          sum(([i] * 4 for i in range(12, 24)), []) +
          sum(([i] * 2 for i in range(24, 48)), []) + list(range(48, 64)))
D_LEN = [3] * 32 + [4] * 48 + [5] * 64 + [6] * 48 + [7] * 48 + [8] * 16
assert len(D_CODE) == 256 and len(D_LEN) == 256
MASK = [0, 1, 3, 7, 0xF, 0x1F, 0x3F, 0x7F, 0xFF]


def med3(a, b, c, cmp):
    if cmp(a, b) > 0:
        if cmp(a, c) > 0:
            return b if cmp(b, c) > 0 else c
        return a
    if cmp(a, c) >= 0:
        return a
    return c if cmp(b, c) > 0 else b


def wqsort(arr, n, key):
    """Watcom CLIB qsort, word-size elements (swaptype 0), on index range of arr."""
    def cmp(i, j):
        a = key(arr[i]) if i >= 0 else key(pivot[0])
        b = key(arr[j]) if j >= 0 else key(pivot[0])
        return a - b

    def sw(i, j):
        arr[i], arr[j] = arr[j], arr[i]

    def blockswap(p, q, cnt):
        for k in range(cnt):
            sw(p + k, q + k)

    pivot = [0]
    base = 0
    stack = []
    while True:
        while n > 1:
            if n < 16:
                for shell in (3, 1):
                    p1 = base + shell
                    while p1 < base + n:
                        p2 = p1
                        while p2 > base and cmp(p2 - shell, p2) > 0:
                            sw(p2, p2 - shell)
                            p2 -= shell
                        p1 += shell
                break
            mid = base + (n >> 1)
            if n > 29:
                p1 = base
                p2 = base + n - 1
                if n > 42:
                    s = n >> 3
                    p1 = med3(p1, p1 + s, p1 + 2 * s, cmp)
                    mid = med3(mid - s, mid, mid + s, cmp)
                    p2 = med3(p2 - 2 * s, p2 - s, p2, cmp)
                mid = med3(p1, mid, p2, cmp)
            pivot[0] = arr[mid]
            pv = -1
            pa = pb = base
            pc = pd = base + n - 1
            while True:
                while pb <= pc:
                    c = cmp(pb, pv)
                    if c > 0:
                        break
                    if c == 0:
                        sw(pa, pb)
                        pa += 1
                    pb += 1
                while pc >= pb:
                    c = cmp(pc, pv)
                    if c < 0:
                        break
                    if c == 0:
                        sw(pc, pd)
                        pd -= 1
                    pc -= 1
                if pb > pc:
                    break
                sw(pb, pc)
                pb += 1
                pc -= 1
            pn = base + n
            s = min(pa - base, pb - pa)
            if s > 0:
                blockswap(base, pb - s, s)
            s = min(pd - pc, pn - pd - 1)
            if s > 0:
                blockswap(pb, pn - s, s)
            r = pb - pa
            s = pd - pc
            if s >= r:
                stack.append((pn - s, s))
                n = r
            else:
                if r <= 1:
                    break
                stack.append((base, r))
                base = pn - s
                n = s
        if not stack:
            break
        base, n = stack.pop()


def wqsort_1994(arr, n, key):
    """qsort_ from the 16-bit WPACK.EXE shipped with Watcom 10.0 (1994).

    Lomuto partition, middle element swapped to the front as pivot,
    explicit stack, smaller part processed first.  Ported from its disassembly.
    """
    def cmp(i, j):
        return key(arr[i]) - key(arr[j])

    def sw(i, j):
        arr[i], arr[j] = arr[j], arr[i]

    base = 0
    stack = []
    while True:
        while n > 1:
            if n == 2:
                if cmp(base, base + 1) > 0:
                    sw(base, base + 1)
                break
            sw(base, base + (n >> 1))
            pe = base
            lt = 0
            last_ne = 0
            for i in range(1, n):
                r = cmp(base + i, base)
                if r <= 0:
                    lt += 1
                    pe += 1
                    if i != lt:
                        sw(pe, base + i)
                if r != 0:
                    last_ne = lt
            if n - 1 == lt and last_ne == 0:
                break
            if lt != 0:
                sw(base, pe)
            right_n = n - lt - 1
            if lt != last_ne:
                lt = last_ne + 1
            right = pe + 1
            if lt < right_n:
                stack.append((right, right_n))
                n = lt
            else:
                stack.append((base, lt))
                base = right
                n = right_n
        if not stack:
            break
        base, n = stack.pop()


SORT = wqsort if os.environ.get('WPACK_SORT') == 'ow' else wqsort_1994


class Dec:
    def __init__(self, data, pos):
        self.d = data
        self.p = pos

    def rb(self):
        if self.p < len(self.d):
            v = self.d[self.p]
        else:
            v = 0
        self.p += 1
        return v

    def get_byte(self):
        i = self.getbuf >> 8
        if self.getlen >= 8:
            self.getbuf = (self.getbuf << 8) & 0xFFFF
            self.getlen -= 8
        else:
            self.getbuf = self.secondbuf
            i |= self.getbuf >> self.getlen
            self.getbuf = (self.getbuf << (16 - self.getlen)) & 0xFFFF
            self.secondbuf = self.rb()
        return i & 0xFFFF

    def decode_position(self):
        i = self.get_byte()
        c = D_CODE[i] << 6
        j = D_LEN[i] - 2
        if j > self.getlen:
            self.getbuf = (self.getbuf | (self.secondbuf << (8 - self.getlen))) & 0xFFFF
            self.getlen += 8
            self.secondbuf = self.rb()
        i = ((i << j) | (self.getbuf >> (16 - j))) & 0xFFFF
        self.getbuf = (self.getbuf << j) & 0xFFFF
        self.getlen -= j
        return c | (i & 0x3F)

    def trie(self):
        lens = [0] * (NUM_CHARS + 1)
        ind = []
        curr = 0
        for _ in range(self.rb() + 1):
            e = self.rb()
            if e & 0x80:
                curr += (e & 0x7F) + 1
            else:
                for _ in range((e >> 4) + 1):
                    ind.append(curr)
                    lens[curr] = (e & 0xF) + 1
                    curr += 1
        SORT(ind, len(ind), lambda x: lens[x])
        self.minval = [0xFFFF] * (MAXBITS + 1)
        self.mapoff = [0] * (MAXBITS + 1)
        self.charmap = [0] * (NUM_CHARS + 1)
        codeval = codeinc = lastlen = off = 0
        self.mincodelen = lens[ind[0]]
        for idx in range(len(ind) - 1, -1, -1):
            codeval = (codeval + codeinc) & 0xFFFF
            if lens[ind[idx]] != lastlen:
                lastlen = lens[ind[idx]]
                codeinc = 1 << (16 - lastlen)
                self.minval[lastlen] = codeval
                self.mapoff[lastlen] = off
            self.charmap[off] = ind[idx]
            off += 1

    def decode(self, size, shannon):
        out = bytearray()
        if size == 0:
            return out
        if shannon:
            self.trie()
        self.getlen = 0
        self.getbuf = 0
        self.secondbuf = self.rb()
        text = bytearray(b' ' * STRBUF)
        r = STRBUF - LAHEAD
        while len(out) < size:
            if shannon:
                if self.getlen < 8:
                    self.getbuf = (self.getbuf | (self.secondbuf << (8 - self.getlen))) & 0xFFFF
                    self.getlen += 8
                    self.secondbuf = self.rb()
                spare = self.getlen - 8
                self.getlen = 16
                self.getbuf = (self.getbuf | (self.secondbuf >> spare)) & 0xFFFF
                cl = self.mincodelen
                while self.getbuf < self.minval[cl]:
                    cl += 1
                c = self.charmap[self.mapoff[cl] + ((self.getbuf - self.minval[cl]) >> (16 - cl))]
                self.getbuf = (self.getbuf << cl) & 0xFFFF
                self.getlen -= cl
                if spare > cl:
                    self.getlen -= 8 - spare
                else:
                    self.getbuf = (self.getbuf | ((self.secondbuf & MASK[spare]) << (cl - spare))) & 0xFFFF
                    self.getlen += spare
                    self.secondbuf = self.rb()
                if c < 256:
                    lit, j = c, 0
                else:
                    lit, j = None, c - 255 + THRESHOLD
            else:
                if self.getlen == 0:
                    self.getbuf = ((self.secondbuf << 8) | self.rb()) & 0xFFFF
                    self.getlen = 16
                    self.secondbuf = self.rb()
                elif self.getlen <= 8:
                    self.getbuf = (self.getbuf | (self.secondbuf << (8 - self.getlen))) & 0xFFFF
                    self.getlen += 8
                    self.secondbuf = self.rb()
                if self.getbuf & 0x8000:
                    j = (self.getbuf >> 9) & 0x3F
                    self.getlen -= 7
                    self.getbuf = (self.getbuf << 7) & 0xFFFF
                    lit = None
                else:
                    lit = self.getbuf >> 7
                    self.getbuf = (self.getbuf << 9) & 0xFFFF
                    self.getlen -= 9
            if lit is not None:
                out.append(lit & 0xFF)
                text[r] = lit & 0xFF
                r = (r + 1) & (STRBUF - 1)
            else:
                i = (r - self.decode_position() - 1) & (STRBUF - 1)
                for k in range(j):
                    ch = text[(i + k) & (STRBUF - 1)]
                    text[r] = ch
                    r = (r + 1) & (STRBUF - 1)
                    out.append(ch)
        return out[:size]


def unpack(outdir, parts):
    data = b''.join(open(p, 'rb').read() for p in parts)
    sig, maj, mnr, nfiles, ilen, ioff, internal = struct.unpack_from('<HBBHHII', data, 0)
    if sig != 0x2403:
        raise SystemExit('%s: not a WPACK archive' % parts[0])
    p = ioff
    names = []
    for _ in range(nfiles):
        length, addr, stamp, crc, nl = struct.unpack_from('<IIIIB', data, p)
        name = data[p + 17:p + 17 + (nl & 0x7F)].decode('latin-1')
        p += 17 + (nl & 0x7F)
        out = Dec(data, addr).decode(length, not (nl & 0x80))
        dst = os.path.join(outdir, name.replace('\\', os.sep))
        os.makedirs(os.path.dirname(dst) or '.', exist_ok=True)
        open(dst, 'wb').write(out)
        names.append((name, length))
    return names


if __name__ == '__main__':
    for n, l in unpack(sys.argv[1], sys.argv[2:]):
        print(n, l)
