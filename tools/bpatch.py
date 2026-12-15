"""Apply a WATCOM binary patch (PTCHnn.A/.B files from Watcom patch releases).

Port of Open Watcom bld/bdiff/c/dopatch.c (Execute).
usage: bpatch.py PATCHFILE OLDFILE NEWFILE
"""
import struct
import sys


def apply(patch, old):
    p = patch.index(b'\x1a') + 1
    end = patch.index(b'\0', p)
    target = patch[p:end].decode('latin-1')
    p = end + 1
    old_size, new_size, checksum = struct.unpack_from('<III', patch, p)
    p += 12
    if len(old) != old_size:
        raise SystemExit('%s: old file is %d bytes, patch wants %d' % (target, len(old), old_size))
    new = bytearray(new_size)

    def u8():
        nonlocal p
        p += 1
        return patch[p - 1]

    def u32():
        nonlocal p
        p += 4
        return struct.unpack_from('<I', patch, p - 4)[0]

    def hole(off, diff):
        v = struct.unpack_from('<I', new, off)[0]
        struct.pack_into('<I', new, off, (v + diff) & 0xFFFFFFFF)

    holes = []
    while True:
        cmd = u8()
        if cmd == 2:                    # CMD_DONE
            break
        if cmd == 0:                    # CMD_DIFFS
            off, size = u32(), u32()
            new[off:off + size] = patch[p:p + size]
            p += size
        elif cmd == 1:                  # CMD_SAMES
            off, ooff, size = u32(), u32(), u32()
            new[off:off + size] = old[ooff:ooff + size]
        elif cmd == 4:                  # CMD_ITER_HOLES
            off, diff, iters, incr = u32(), u32(), u32(), u32()
            u8()
            for _ in range(iters):
                holes.append((off, diff))
                off += incr
        elif cmd == 3:                  # CMD_HOLES
            off, diff = u32(), u32()
            while True:
                holes.append((off, diff))
                nxt = u8()
                if nxt == 0:
                    break
                if not nxt & 0x80:
                    off += nxt & 0x7F
                elif not nxt & 0x40:
                    off += ((nxt & 0x3F) << 8) + u8()
                else:
                    off += ((nxt & 0x3F) << 16) + (u8() << 8) + u8()
        else:
            raise SystemExit('bad patch command %d at %#x' % (cmd, p - 1))
    # holes are applied after all copies (the real-mode patcher sorts and applies them last)
    for off, diff in holes:
        hole(off, diff)
    s = sum(new) & 0xFFFFFFFF
    return target, bytes(new), s == checksum, s, checksum


if __name__ == '__main__':
    patch = open(sys.argv[1], 'rb').read()
    target, new, ok, s, want = apply(patch, open(sys.argv[2], 'rb').read())
    open(sys.argv[3], 'wb').write(new)
    print('%s -> %s (%d bytes) checksum %s (%#x vs %#x)' % (target, sys.argv[3], len(new),
                                                             'OK' if ok else 'MISMATCH', s, want))
