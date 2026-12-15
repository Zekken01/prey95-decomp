"""Minimal 32-bit OMF reader for Watcom .obj files: segments, code bytes, fixup spans, publics."""
import struct


def _index(d, p):
    if d[p] & 0x80:
        return ((d[p] & 0x7F) << 8) | d[p + 1], p + 2
    return d[p], p + 1


class Obj:
    def __init__(self, path):
        data = open(path, 'rb').read()
        self.lnames = ['']
        self.segs = [None]           # (name, length)
        self.text = {}               # seg index -> bytearray
        self.fix = {}                # seg index -> set of byte offsets covered by fixups
        self.publics = []            # (name, seg index, offset)
        self.externs = ['']
        p = 0
        last = None                  # (seg, offset) of last LEDATA
        while p < len(data):
            typ, ln = data[p], struct.unpack_from('<H', data, p + 1)[0]
            d = data[p + 3:p + 3 + ln - 1]
            p += 3 + ln
            is32 = typ & 1
            t = typ & ~1
            if t == 0x96:            # LNAMES
                q = 0
                while q < len(d):
                    n = d[q]
                    self.lnames.append(d[q + 1:q + 1 + n].decode('latin-1'))
                    q += 1 + n
            elif t == 0x98:          # SEGDEF
                attr = d[0]
                q = 1
                if (attr >> 5) == 0:
                    q += 3
                length = struct.unpack_from('<I' if is32 else '<H', d, q)[0]
                q += 4 if is32 else 2
                name, q = _index(d, q)
                self.segs.append((self.lnames[name], length))
            elif t == 0x8C:          # EXTDEF
                q = 0
                while q < len(d):
                    n = d[q]
                    self.externs.append(d[q + 1:q + 1 + n].decode('latin-1'))
                    q += 1 + n
                    _, q = _index(d, q)
            elif t in (0x90, 0xB6):  # PUBDEF / LPUBDEF
                q = 0
                _, q = _index(d, q)
                seg, q = _index(d, q)
                if seg == 0:
                    q += 2
                while q < len(d):
                    n = d[q]
                    name = d[q + 1:q + 1 + n].decode('latin-1')
                    q += 1 + n
                    off = struct.unpack_from('<I' if is32 else '<H', d, q)[0]
                    q += 4 if is32 else 2
                    _, q = _index(d, q)
                    self.publics.append((name, seg, off))
            elif t == 0xA0:          # LEDATA
                seg, q = _index(d, 0)
                off = struct.unpack_from('<I' if is32 else '<H', d, q)[0]
                q += 4 if is32 else 2
                buf = self.text.setdefault(seg, bytearray(self.segs[seg][1]))
                chunk = d[q:]
                buf[off:off + len(chunk)] = chunk
                last = (seg, off)
            elif t == 0x9C:          # FIXUPP
                q = 0
                while q < len(d):
                    b0 = d[q]
                    if not b0 & 0x80:    # THREAD
                        method = (b0 >> 2) & 7
                        q += 1
                        if not b0 & 0x40 or method < 3:
                            _, q = _index(d, q)
                        continue
                    loc = (b0 >> 2) & 0xF
                    off = ((b0 & 3) << 8) | d[q + 1]
                    fixdat = d[q + 2]
                    q += 3
                    if not fixdat & 0x80 and ((fixdat >> 4) & 7) < 3:
                        _, q = _index(d, q)
                    if not fixdat & 0x08:
                        _, q = _index(d, q)
                    if not fixdat & 0x04:
                        q += 4 if is32 else 2
                    size = {0: 1, 4: 1, 1: 2, 2: 2, 5: 2, 3: 4, 9: 4, 13: 4, 11: 6}.get(loc, 4)
                    seg, base = last
                    s = self.fix.setdefault(seg, set())
                    s.update(range(base + off, base + off + size))

    def seg_index(self, name):
        for i, s in enumerate(self.segs):
            if s and s[0] == name:
                return i
        return None
