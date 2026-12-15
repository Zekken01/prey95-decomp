"""Read the Watcom v3 debug info at the end of PREY.EXE.

usage:
  python -I tools/watcom_dbg.py orig/PREY.EXE lines   > docs/lines.txt
  python -I tools/watcom_dbg.py orig/PREY.EXE funcs   > docs/functions.txt
"""
import struct
import sys


def pstr(b, p):
    n = b[p]
    return b[p + 1:p + 1 + n].decode('latin-1'), p + 1 + n


class WatcomDebug:
    def __init__(self, b):
        sig, _, _, _, _, lang_sz, seg_sz, dbg_sz = struct.unpack_from('<HBBBBHHI', b, len(b) - 14)
        assert sig == 0x8386, 'no Watcom debug info'
        start = len(b) - dbg_sz
        self.b = b
        self.h = h = start + lang_sz + seg_sz
        mod_off, gbl_off, addr_off, _, _ = struct.unpack_from('<4IH', b, h)
        # demand-load link table right after the section header: u32 offsets (from h)
        # of each demand block, in order; it ends where the first block starts
        self.links_end = h + struct.unpack_from('<I', b, h + 18)[0]

        self.mods = []
        p = h + mod_off
        while p < h + gbl_off:
            lang, lo, ln, to, tn, io, inn = struct.unpack_from('<HIHIHIH', b, p)
            name, p = pstr(b, p + 20)
            self.mods.append({'name': name, 'lines': (io, inn)})

        # address map: per segment, consecutive chunks (size, module). Line blocks
        # refer to a chunk by its byte offset inside this section.
        self.chunks = {}
        p, end = h + addr_off, h + struct.unpack_from('<I', b, h + 12)[0]
        while p < end:
            base, seg, num = struct.unpack_from('<IHH', b, p)
            p += 8
            for _ in range(num):
                size, mod = struct.unpack_from('<IH', b, p)
                self.chunks[p - h - addr_off] = (seg, base, size, mod)
                base += size
                p += 6

        self.gbls = []
        p = h + gbl_off
        while p < h + addr_off:
            off, seg, mod, kind = struct.unpack_from('<IHHB', b, p)
            name, p = pstr(b, p + 9)
            self.gbls.append({'seg': seg, 'off': off, 'mod': mod, 'kind': kind, 'name': name})

    def _block(self, link_off):
        b, h = self.b, self.h
        start = h + struct.unpack_from('<I', b, h + link_off)[0]
        nxt = h + link_off + 4
        end = h + struct.unpack_from('<I', b, nxt)[0] if nxt < self.links_end else self.links_end
        return start, end

    def lines(self, mod_index):
        """[(seg, offset, line)] for one module."""
        io, inn = self.mods[mod_index]['lines']
        out = []
        for i in range(inn):
            p, end = self._block(io + 4 * i)
            b = self.b
            # records of {u32 addr-map chunk; u16 count} + count * {u16 line; u32 offset}
            while p < end:
                chunk, num = struct.unpack_from('<IH', b, p)
                seg, base, _, _ = self.chunks[chunk]
                p += 6
                for _ in range(num):
                    line, off = struct.unpack_from('<HI', b, p)
                    p += 6
                    out.append((seg, base + off, line))
        return out


def main():
    b = open(sys.argv[1], 'rb').read()
    what = sys.argv[2]
    d = WatcomDebug(b)
    code = sorted((g for g in d.gbls if g['kind'] & 4), key=lambda g: (g['seg'], g['off']))
    if what == 'lines':
        for i, m in enumerate(d.mods):
            ls = d.lines(i)
            if not ls:
                continue
            print('# %s' % m['name'])
            for seg, off, line in ls:
                print('%d:%06X %d' % (seg, off, line))
    elif what == 'funcs':
        # function -> first source line, grouped by module, in source order
        bymod = {}
        for i, m in enumerate(d.mods):
            ls = sorted(d.lines(i), key=lambda t: (t[0], t[1]))
            for k, g in enumerate(code):
                if g['mod'] != i:
                    continue
                end = code[k + 1]['off'] if k + 1 < len(code) else 1 << 32
                fl = [ln for s, o, ln in ls if s == g['seg'] and g['off'] <= o < end]
                bymod.setdefault(m['name'], []).append(
                    (min(fl) if fl else 0, max(fl) if fl else 0, g['off'], end, g['name'], g['kind']))
        for name, fs in bymod.items():
            print('# %s' % name)
            for lo, hi, off, end, fname, kind in sorted(fs):
                size = end - off if end != 1 << 32 else 0
                print('  %5d-%-5d %08X %5X %s%s' % (lo, hi, 0x10000 + off, size, fname, ' static' if kind & 1 else ''))


if __name__ == '__main__':
    main()
