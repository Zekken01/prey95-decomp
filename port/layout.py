"""layout.py - find structs whose x64 layout breaks the 32-bit memory layout.

The decomp describes the same game objects (polygons, nodes, the world, the
camera, ...) in several headers, each naming only the fields its module uses
and filling the rest with int/byte padding. On x86 they all agree; on x64 a
pointer in one header grows to 8 bytes while another header still has a
4-byte int there, so the layouts drift apart.

Uses clang's record-layout dump on every compiled game/MACT source, for x86
and x64, keeps the structs defined under src/, groups them by x86 size and
typedef name family, and reports every 4-byte non-pointer slot that another
definition of the same object holds a pointer in. Usage:

    python -I port/layout.py [--all]
"""
import os, re, subprocess, sys, collections

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLANG = r'C:\Program Files\LLVM\bin\clang.exe'
SKIP = {'vidmsdos.c', 'keyboard.c', 'task_man.c'}
# objects known under several names (x86 size, name) -> family
ALIASES = {'level_t': 'world_t', 'viewer_t': 'camera_t', 'vertref_t': 'vertexref_t'}

def dump(src, target):
    args = [CLANG, '--target=' + target, '-fsyntax-only', '-funsigned-char', '-fpack-struct=1',
            '-Wno-everything', '-Xclang', '-fdump-record-layouts-complete',
            '-include', 'port/compat.h', '-Iport/include', '-Isrc/prey', '-Isrc/libmact', src]
    if os.path.basename(src) == 'control.c':
        args[args.index('-fpack-struct=1')] = '-fpack-struct=4'
    return subprocess.run(args, cwd=ROOT, capture_output=True, text=True).stdout + \
           subprocess.run(args, cwd=ROOT, capture_output=True, text=True).stderr

def parse(text, tu):
    """{ 'src/prey/engine.h:50': (size, [(offset, type, name), ...top level only]) }"""
    recs = {}
    lines = text.splitlines()
    i = 0
    while i < len(lines):
        m = re.match(r'\s*0 \| struct (?:\w+ )?\(unnamed at (src/[^:]+:\d+):\d+\)$', lines[i]) or \
            re.match(r'\s*0 \| struct (\w+)$', lines[i])
        if not m:
            i += 1
            continue
        key, fields, i = m.group(1), [], i + 1
        while i < len(lines) and '[sizeof=' not in lines[i]:
            f = re.match(r'\s*(\d+) \|( +)(.+?) (\w+)$', lines[i])
            if f and len(f.group(2)) == 3:              # direct members only
                fields.append((int(f.group(1)), f.group(3), f.group(4)))
            i += 1
        size = int(re.search(r'sizeof=(\d+)', lines[i]).group(1)) if i < len(lines) else 0
        if key.startswith('src/'):
            recs[key] = (size, fields)
        elif key.endswith('_s'):                     # typedef struct node_s { } node_t
            recs['%s:%s' % (tu, key)] = (size, fields)
        i += 1
    return recs

def typedef_name(key):
    if key.endswith('_s'):
        return key.rsplit(':', 1)[1][:-2] + '_t'
    path, line = key.rsplit(':', 1)
    with open(os.path.join(ROOT, path)) as fh:
        src = fh.read().splitlines()
    depth = 0
    for l in src[int(line) - 1:]:
        depth += l.count('{') - l.count('}')
        if depth == 0 and '}' in l:
            m = re.search(r'}\s*(\w+)\s*;', l)
            return m.group(1) if m else '?'
    return '?'

def main():
    srcs = []
    for d in ('src/prey', 'src/libmact'):
        srcs += [d + '/' + f for f in sorted(os.listdir(os.path.join(ROOT, d)))
                 if f.endswith('.c') and f not in SKIP]
    x86, x64 = {}, {}
    for s in srcs:
        x86.update(parse(dump(s, 'i686-pc-windows-msvc'), s))
        x64.update(parse(dump(s, 'x86_64-pc-windows-msvc'), s))
    fams = collections.defaultdict(list)
    for key, (size, fields) in x86.items():
        name = typedef_name(key)
        fams[ALIASES.get(name, name)].append(key)
    bad = 0
    for name, keys in sorted(fams.items()):
        size = max(x86[k][0] for k in keys)
        ptrs = {}                                   # x86 offset -> header that has a pointer there
        for k in keys:
            for off, typ, fname in x86[k][1]:
                if '*' in typ:
                    ptrs.setdefault(off, '%s %s' % (k, fname))
        sizes = sorted({x64[k][0] for k in keys if k in x64})
        problems = []
        for k in keys:
            fields = x86[k][1]
            for off in sorted(ptrs):
                cover = [f for f in fields if f[0] <= off < f[0] + max(1, fieldsize(f, fields, size))]
                if cover and '*' not in cover[0][1]:
                    problems.append('  %-28s 0x%02X held by %s %s (pointer in %s)'
                                    % (k, off, cover[0][1], cover[0][2], ptrs[off]))
        if problems or len(sizes) > 1 or '--all' in sys.argv:
            if len(keys) > 1 or problems:
                print('%s  x86 %s  x64 %s  (%d definitions)' % (name, ['0x%X' % s for s in sorted({x86[k][0] for k in keys})], ['0x%X' % s for s in sizes], len(keys)))
                for p in problems:
                    print(p)
                bad += len(problems)
        # every field that starts at the same x86 offset must start at the same x64 offset
        where = {}
        for k in keys:
            if k not in x64:
                continue
            for (o86, typ, fname), (o64, _, _) in zip(x86[k][1], x64[k][1]):
                if o86 in where and where[o86][0] != o64:
                    print('  %s: x86 0x%02X %s lands at x64 0x%02X, but at 0x%02X in %s'
                          % (k, o86, fname, o64, where[o86][0], where[o86][1]))
                    bad += 1
                where.setdefault(o86, (o64, k))
    print('\n%d mismatched slots' % bad)

def fieldsize(f, fields, size):
    i = fields.index(f)
    nxt = fields[i + 1][0] if i + 1 < len(fields) else size
    return nxt - f[0]

if __name__ == '__main__':
    main()
