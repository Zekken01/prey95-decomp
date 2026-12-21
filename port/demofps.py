"""demofps.py - measure the frame rate a .DMO demo was recorded at.

A demo is one camera_t (0x98 bytes) per rendered frame, while the game logic
runs once per 100 Hz timer tic. Keyboard turning rotates the camera by exactly
TURN radians per tic (twice that when running), so the turn between two
recorded frames, divided by TURN, is the number of tics that frame took.

    python -I port/demofps.py orig/MARK.DMO [...]
"""
import math, struct, sys, collections

CAMERA = 0x98
TURN = 0.0401425739           # input.c: turnspeed per tic (walking)
TICRATE = 100

def vec(rec, off):
    return struct.unpack_from('<3f', rec, off)

def angle(a, b):
    d = sum(x * y for x, y in zip(a, b))
    return math.acos(max(-1.0, min(1.0, d)))

for path in sys.argv[1:]:
    data = open(path, 'rb').read()
    frames = [data[i:i + CAMERA] for i in range(0, len(data) - CAMERA + 1, CAMERA)]
    hist = collections.Counter()
    for a, b in zip(frames, frames[1:]):
        # angle between consecutive "right" vectors (0x0C): a turn about the up axis
        t = angle(vec(a, 0x0C), vec(b, 0x0C)) / TURN
        n = round(t)
        if n >= 1 and abs(t - n) < 0.02:
            hist[n] += 1
    # A turn of n tics reads as n (walking) or 2n (running). Split into runs of
    # consecutive clean turning frames; a run with any odd value is walking.
    runs, cur = [], []
    for a, b in zip(frames, frames[1:]):
        t = angle(vec(a, 0x0C), vec(b, 0x0C)) / TURN
        n = round(t)
        if n >= 1 and abs(t - n) < 0.02:
            cur.append(n)
        elif cur:
            runs.append(cur); cur = []
    if cur:
        runs.append(cur)
    walk = [n for r in runs if any(n % 2 for n in r) for n in r]
    if walk:
        print('   walking runs only: %d frames, mean %.2f tics/frame -> %.1f fps (median %d tics = %.0f fps)'
              % (len(walk), sum(walk) / len(walk), TICRATE * len(walk) / sum(walk),
                 sorted(walk)[len(walk) // 2], TICRATE / sorted(walk)[len(walk) // 2]))
    total = sum(hist.values())
    tics = sum(n * c for n, c in hist.items())
    print('%s: %d frames, %d clean keyboard-turn frames' % (path, len(frames), total))
    for n in sorted(hist):
        print('   %2d tics/frame (walk) or %4.1f (run): %d' % (n, n / 2, hist[n]))
    if total:
        tpf = tics / total
        print('   mean %.2f tics/frame (if walking) -> %.1f fps; if running %.1f fps'
              % (tpf, TICRATE / tpf, 2 * TICRATE / tpf))
