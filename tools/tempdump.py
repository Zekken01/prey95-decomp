"""Dump Watcom 10.0a's code-generator temp list (stack slot assignment) per function.

usage: python -I tools/tempdump.py src/prey/surface.c [FUNC ...] [--flags "..."] [--all]

Runs a patched copy of the compiler under a tiny Win32 debugger (ctypes) and stops in the
code generator's register-allocator name sort, AssignOtherLocals (temps.c in Open Watcom)
and FiniStackMap. For each function it prints the N_TEMP list:
  ra    -- input of the register allocator's SortList: key = loop-weighted reference count
           (conflict.key), sorted descending, ties/no-conflict by id descending (unstable)
  pre   -- list order before the sort (head first; newest compiler temps come first)
  post  -- order after SortList(TempAllocBefore) (unstable ShellSort on size), with the
           location given to each temp; the first temp allocated gets location -size,
           i.e. the HIGHEST esp offset. 'addr' temps get theirs later in FiniStackMap.
  SetTempLocation calls -- every new stack slot in allocation order (first = highest offset).
Columns: id (creation number), sym (front-end symbol handle, 0 = compiler temp),
size, usage flags (N=NEEDS_MEMORY H=HAS_MEMORY A=USE_ADDRESS B=USE_IN_ANOTHER_BLOCK),
alias flag, location (frame-relative; esp offset = location + frame size).
User symbols are named by matching handles in declaration order (params, then autos);
names are best-effort (a wrong guess shifts them). x87 float temps that FPRegAlloc spills,
and some param spills, get their slots elsewhere and are not shown with a location.

Addresses are for watcom10a BINB\\WCC386.EXE (image base 0x100000, file offset = ea - 0xFDE00);
the script checks the bytes before patching.
"""
import ctypes as C
import ctypes.wintypes as W
import os
import re
import shutil
import struct
import subprocess
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
WATCOM = os.path.join(ROOT, '..', 'toolchains', 'watcom10a', 'WATCOM')
FILE_DELTA = 0xFDE00
EA_ASSIGN = 0x155472      # AssignOtherLocals entry (push ebx)
EA_ASSIGN_END = 0x155579  # its epilogue (pop edx)
EA_FINI_LOOP = 0x155A80   # FiniStackMap after the USE_ADDRESS loop
EA_SETLOC = 0x14E6BB     # SetTempLocation(temp, size): every new stack slot
EA_RA_SORT = 0x15912B     # register allocator: SortList(Names[N_TEMP], weighted-refcount order)
EA_SIG = {EA_ASSIGN: '535152833d', 0x155503: '53f6402b02740af6422b0275'}
NAMES_TEMP = 0x17F8C4     # Names[N_TEMP]
LAST_TEMP = 0x17F8E4

k32 = C.WinDLL('kernel32', use_last_error=True)


class STARTUPINFO(C.Structure):
    _fields_ = [('cb', W.DWORD), ('lpReserved', W.LPWSTR), ('lpDesktop', W.LPWSTR),
                ('lpTitle', W.LPWSTR), ('dwX', W.DWORD), ('dwY', W.DWORD), ('dwXSize', W.DWORD),
                ('dwYSize', W.DWORD), ('dwXCountChars', W.DWORD), ('dwYCountChars', W.DWORD),
                ('dwFillAttribute', W.DWORD), ('dwFlags', W.DWORD), ('wShowWindow', W.WORD),
                ('cbReserved2', W.WORD), ('lpReserved2', C.c_void_p), ('hStdInput', W.HANDLE),
                ('hStdOutput', W.HANDLE), ('hStdError', W.HANDLE)]


class PROCESS_INFORMATION(C.Structure):
    _fields_ = [('hProcess', W.HANDLE), ('hThread', W.HANDLE),
                ('dwProcessId', W.DWORD), ('dwThreadId', W.DWORD)]


class DEBUG_EVENT(C.Structure):
    _fields_ = [('code', W.DWORD), ('pid', W.DWORD), ('tid', W.DWORD),
                ('pad', W.DWORD), ('u', C.c_byte * 160)]


CTX_SIZE = 716
CTX_FLAGS = 0x10007       # WOW64_CONTEXT_CONTROL | INTEGER | SEGMENTS
OFF_EAX, OFF_EBX, OFF_ECX, OFF_EDX, OFF_EIP, OFF_EFL = 0xB0, 0xA4, 0xAC, 0xA8, 0xB8, 0xC0
EXC_BP = (0x80000003, 0x4000001F)
EXC_SS = (0x80000004, 0x4000001E)


def short(p):
    buf = C.create_unicode_buffer(1024)
    k32.GetShortPathNameW(os.path.abspath(p), buf, 1024)
    return buf.value


class Dbg:
    def __init__(self, cmd, cwd, env):
        si = STARTUPINFO(); si.cb = C.sizeof(si)
        self.pi = PROCESS_INFORMATION()
        envs = ''.join('%s=%s\0' % kv for kv in env.items()) + '\0'
        ok = k32.CreateProcessW(None, C.create_unicode_buffer(cmd), None, None, False,
                                0x2 | 0x400, C.create_unicode_buffer(envs), cwd,
                                C.byref(si), C.byref(self.pi))   # DEBUG_ONLY_THIS_PROCESS|UNICODE_ENV
        if not ok:
            raise OSError(C.get_last_error())
        self.h = self.pi.hProcess

    def read(self, addr, n):
        b = C.create_string_buffer(n); got = C.c_size_t()
        if not k32.ReadProcessMemory(self.h, C.c_void_p(addr), b, n, C.byref(got)):
            raise OSError('read %x' % addr)
        return b.raw

    def write(self, addr, data):
        got = C.c_size_t()
        k32.WriteProcessMemory(self.h, C.c_void_p(addr), data, len(data), C.byref(got))
        k32.FlushInstructionCache(self.h, C.c_void_p(addr), len(data))

    def u32(self, addr):
        return struct.unpack('<I', self.read(addr, 4))[0]

    def ctx(self, tid):
        th = k32.OpenThread(0x1FFFFF, False, tid)
        buf = (C.c_ubyte * CTX_SIZE)()
        struct.pack_into('<I', buf, 0, CTX_FLAGS)
        if not k32.Wow64GetThreadContext(th, buf):
            raise OSError(C.get_last_error())
        return th, buf

    def setctx(self, th, buf):
        k32.Wow64SetThreadContext(th, buf)
        k32.CloseHandle(th)


def prepare():
    d = os.path.join(ROOT, 'build', 'tempdump', 'W')
    os.makedirs(os.path.join(d, 'BINNT'), exist_ok=True)
    os.makedirs(os.path.join(d, 'BINB'), exist_ok=True)
    front = os.path.join(d, 'BINNT', 'WCC386.EXE')
    if not os.path.exists(front):
        shutil.copy(os.path.join(WATCOM, 'BINNT', 'WCC386.EXE'), front)
    img = bytearray(open(os.path.join(WATCOM, 'BINB', 'WCC386.EXE'), 'rb').read())
    for ea, sig in EA_SIG.items():
        o = ea - FILE_DELTA
        if img[o:o + len(sig) // 2].hex() != sig:
            sys.exit('BINB\\WCC386.EXE does not look like watcom10a (signature mismatch at %x)' % ea)
    img[EA_ASSIGN - FILE_DELTA] = 0xCC
    back = os.path.join(d, 'BINB', 'WCC386.EXE')
    if not os.path.exists(back) or open(back, 'rb').read() != bytes(img):   # may be running already
        open(back, 'wb').write(img)
    return d


def flags_for(src):
    fl = os.path.splitext(src)[0] + '.flags'
    if os.path.exists(fl):
        return open(fl).read().strip()
    if 'libmact' in os.path.abspath(src).lower():
        return '-d1 -5r -fp3 -fpi87 -oneatx -s'
    return os.environ.get('PREY_CFLAGS', '-d1 -5r -fp5 -fpi87 -oneatx -s')


def func_order(obj):
    """Function names in code order, from the object's _TEXT publics."""
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    from omf import Obj
    o = Obj(obj)
    ti = o.seg_index('_TEXT')
    return [n for n, sg, off in sorted((p for p in o.publics if p[1] == ti), key=lambda p: p[2])]


def sym_names(src):
    """Best-effort: parameter and local names of each function, in declaration order."""
    text = open(src, errors='replace').read()
    text = re.sub(r'/\*.*?\*/', ' ', text, flags=re.S)
    text = re.sub(r'//[^\n]*', '', text)
    res = {}
    for m in re.finditer(r'\b(\w+)\s*\(([^;{}()]*)\)\s*\{', text):
        fname, params = m.group(1), m.group(2)
        if fname in ('if', 'while', 'for', 'switch', 'return'):
            continue
        ps = []
        for p in params.split(','):
            mm = re.search(r'(\w+)\s*(\[[^\]]*\])?\s*$', p.strip())
            if mm and mm.group(1) != 'void':
                ps.append(mm.group(1))
        body = text[m.end():]
        loc = []
        for line in re.split(r';', body):
            s = line.strip()
            if not re.match(r'^(?:const\s+|unsigned\s+|signed\s+|struct\s+|register\s+|static\s+)*[A-Za-z_]\w*[\s\*]+[\w\s\*,\[\]]+$', s):
                break
            decl = re.sub(r'^(?:const\s+|unsigned\s+|signed\s+|struct\s+|register\s+)*[A-Za-z_]\w*', '', s)
            for v in decl.split(','):
                vv = re.search(r'(\w+)\s*(\[[^\]]*\])*\s*$', v)
                if vv:
                    loc.append(vv.group(1))
        res[fname] = ps + loc
    return res


def usage_str(u):
    return ''.join(c for c, b in (('N', 0x80), ('H', 0x40), ('A', 0x08), ('B', 0x01)) if u & b)


def walk(dbg, delta):
    out = []
    p = dbg.u32(NAMES_TEMP + delta)
    last = dbg.u32(LAST_TEMP + delta)
    n = 0
    while p and n < 2000:
        b = dbg.read(p, 0x30)
        nxt, cls, size, sym, off, usage, alias_, loc, tid, flags = (
            struct.unpack_from('<I', b, 0)[0], b[4], struct.unpack_from('<I', b, 8)[0],
            struct.unpack_from('<I', b, 0x14)[0], struct.unpack_from('<i', b, 0x10)[0],
            struct.unpack_from('<H', b, 0x18)[0], struct.unpack_from('<I', b, 0x1C)[0],
            struct.unpack_from('<i', b, 0x20)[0], struct.unpack_from('<I', b, 0x24)[0],
            struct.unpack_from('<H', b, 0x2A)[0])
        cfp = struct.unpack_from('<I', b, 0xC)[0]
        cf = None
        if cfp:
            try:
                cf = struct.unpack_from('<i', dbg.read(cfp, 0x18), 0x14)[0]
            except OSError:
                cf = None
        out.append(dict(cf=cf, raw=b.hex(), addr=p, size=size, sym=sym, off=off, usage=usage, alias=alias_,
                        loc=loc, id=tid, flags=flags, last=(p == last)))
        p = nxt; n += 1
    return out


def fmt(t, names):
    nm = names.get(t['sym'], '') if t['sym'] else '<tmp>'
    loc = '' if t['loc'] == 0x7FFFFFFF else '%5d' % t['loc']
    al = ' fd' if t['flags'] & 0x200 else ''
    r = ('  ' + t['raw']) if os.environ.get('TEMPDUMP_RAW') else ''
    cf = '' if t.get('cf') is None else ' conflict.key %d' % t['cf']
    return '  id%-4d %-12s size%-3d %-4s loc %-6s%s%s%s%s' % (
        t['id'], nm, t['size'], usage_str(t['usage']), loc, al, cf, '  <LastTemp' if t['last'] else '', r)


def main():
    args = sys.argv[1:]
    flags = None
    if '--flags' in args:
        i = args.index('--flags'); flags = args[i + 1]; del args[i:i + 2]
    jsonf = None
    if '--json' in args:
        i = args.index('--json'); jsonf = args[i + 1]; del args[i:i + 2]
    show_all = '--all' in args
    args = [a for a in args if a != '--all']
    src = os.path.abspath(os.path.join(ROOT, args[0]) if not os.path.isabs(args[0]) else args[0])
    want = set(a.rstrip('_') for a in args[1:])
    wd = prepare()
    obj = os.path.join(ROOT, 'build', 'tempdump', os.environ.get('TEMPDUMP_DIR', ''), os.path.splitext(os.path.basename(src))[0] + '.obj')
    w = short(WATCOM)
    env = dict(os.environ)
    env['WATCOM'] = w
    env['INCLUDE'] = w + '\\H' + (';' + os.environ['PREY_INCLUDE'] if os.environ.get('PREY_INCLUDE') else '')
    env['PATH'] = short(os.path.join(wd, 'BINNT')) + ';' + env.get('PATH', '')
    cmd = '%s\\BINNT\\WCC386.EXE -zq %s -fo=%s %s' % (short(wd), flags or flags_for(src),
                                                    short(os.path.dirname(obj)) + '\\' + os.path.basename(obj),
                                                    os.path.basename(src))
    dbg = Dbg(cmd, short(os.path.dirname(src)), env)
    ev = DEBUG_EVENT()
    delta = None
    bps = {}            # addr -> original byte (runtime int3s)
    rearm = None
    fn = -1
    dumps = []          # per function: dict(pre, post, fini)
    stage = None
    pending_ra = []
    events = []
    while True:
        if not k32.WaitForDebugEvent(C.byref(ev), 60000):
            break
        status = 0x00010002     # DBG_CONTINUE
        if ev.code == 1:        # exception
            code = struct.unpack_from('<I', bytes(ev.u), 0)[0]
            addr = struct.unpack_from('<Q', bytes(ev.u), 16)[0]
            if code in EXC_BP and delta is None and addr != 0 and \
                    dbg.read(addr, 1) == b'\xcc' and dbg.read(addr + 1, 4).hex() == '5152833d':
                delta = addr - EA_ASSIGN
                bps[addr] = 0x53
                for ea in (EA_ASSIGN_END, EA_FINI_LOOP, EA_RA_SORT, EA_SETLOC):
                    a = ea + delta
                    bps[a] = dbg.read(a, 1)[0]
                    dbg.write(a, b'\xcc')
            if code in EXC_BP and delta is not None and addr in bps:
                th, ctx = dbg.ctx(ev.tid)
                ea = addr - delta
                if ea == EA_SETLOC:
                    tp = struct.unpack_from('<I', ctx, OFF_EAX)[0]
                    sz = struct.unpack_from('<I', ctx, OFF_EDX)[0]
                    esp = struct.unpack_from('<I', ctx, 0xC4)[0]
                    ret = dbg.u32(esp) - delta
                    tb = dbg.read(tp, 0x30)
                    events.append(dict(id=struct.unpack_from('<I', tb, 0x24)[0], size=struct.unpack_from('<I', tb, 8)[0],
                                       sym=struct.unpack_from('<I', tb, 0x14)[0], slot=sz, ret=ret, phase=stage or 'other'))
                elif ea == EA_RA_SORT:
                    pending_ra.append(walk(dbg, delta))
                elif ea == EA_ASSIGN:
                    fn += 1
                    cp = dbg.u32(0x17F8B0 + delta)
                    dumps.append({'proc': cp, 'procraw': dbg.read(cp, 0x40).hex(), 'bbb': dbg.read(0x17F914 + delta, 1)[0], 'pre': walk(dbg, delta), 'ra': pending_ra[0] if pending_ra else [], 'ra_calls': len(pending_ra), 'ra_all': pending_ra})
                    pending_ra = []
                    stage = 'assign'
                elif ea == EA_ASSIGN_END:
                    dumps[-1]['post'] = walk(dbg, delta)
                    stage = 'fini'
                elif ea == EA_FINI_LOOP and stage == 'fini' and dumps:
                    dumps[-1]['fini'] = walk(dbg, delta)
                    stage = None
                    dumps[-1]['events'] = events
                    events = []
                dbg.write(addr, bytes([bps[addr]]))
                struct.pack_into('<I', ctx, OFF_EIP, addr)
                fl = struct.unpack_from('<I', ctx, OFF_EFL)[0]
                struct.pack_into('<I', ctx, OFF_EFL, fl | 0x100)
                dbg.setctx(th, ctx)
                rearm = addr
            elif code in EXC_SS and rearm is not None:
                dbg.write(rearm, b'\xcc'); rearm = None
            elif code in EXC_BP:
                pass                # loader breakpoints
            else:
                status = 0x80010001  # DBG_EXCEPTION_NOT_HANDLED
        elif ev.code == 5:      # exit process
            k32.ContinueDebugEvent(ev.pid, ev.tid, status)
            break
        k32.ContinueDebugEvent(ev.pid, ev.tid, status)
    names = func_order(obj) if os.path.exists(obj) else []
    syms = sym_names(src)
    if len(names) != len(dumps):
        print('note: %d functions in obj, %d code-generator passes' % (len(names), len(dumps)))
    if jsonf:
        import json
        json.dump([dict(d, name=(names[i] if i < len(names) else 'func%d' % i)) for i, d in enumerate(dumps)],
                  open(jsonf, 'w'))
    for i, d in enumerate(dumps):
        fname = names[i] if i < len(names) else 'func%d' % i
        if want and fname.rstrip('_') not in want:
            continue
        # name user symbols: handles ascending = declaration order (params first)
        handles = sorted(set(t['sym'] for t in d['pre'] if t['sym']))
        decl = syms.get(fname.rstrip('_'), [])
        hn = {}
        if len(decl) >= len(handles):
            # unreferenced locals have no temp; best effort: assume all referenced
            pass
        for h, n in zip(handles, decl):
            hn[h] = n
        print('=== %s  (%d temps)' % (fname, len(d['pre'])))
        if d.get('ra'):
            print(' register-allocator sort input, first of %d calls (sorted by weight desc, then id desc; unstable):' % d['ra_calls'])
            for t in d['ra']:
                if show_all or t.get('cf') is not None:
                    print(fmt(t, hn))
        print(' pre-sort list (head first):')
        for t in d['pre']:
            if show_all or t['usage'] & 0xC8 or t['sym']:
                print(fmt(t, hn))
        if d.get('events'):
            print(' SetTempLocation calls in order (first = highest esp offset; phase: other = outside AssignOtherLocals/FiniStackMap, e.g. x87 spills):')
            for e in d['events']:
                print('  id%-4d %-12s size%-3d slot%-3d phase %s caller %x' % (e['id'], hn.get(e['sym'], '<tmp>') if e['sym'] else '<tmp>',
                                                                     e['size'], e['slot'], e['phase'], e['ret'] + 0))
        final = {t['addr']: t for t in d.get('fini') or d.get('post') or []}
        print(' sorted + final locations (allocation order = sorted order):')
        for t in d.get('post', []):
            t2 = final.get(t['addr'], t)
            if show_all or t2['loc'] != 0x7FFFFFFF:
                print(fmt(t2, hn) + ('' if t2['size'] == 4 else ''))
        if not show_all:
            print('  (%d other temps without memory hidden; --all shows them; sizes: %s)' % (
                sum(1 for t in d.get('post', []) if final.get(t['addr'], t)['loc'] == 0x7FFFFFFF),
                ' '.join(str(t['size']) for t in d.get('post', []))))


if __name__ == '__main__':
    main()
