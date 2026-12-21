"""Randomized source-mutation permuter for one function (in the spirit of decomp-permuter).

usage: python -I tools/mperm.py src/libmact/zone.c Z_FreeZone [--tag T] [--minutes M] [--seed S]
                                [--eq P] [--worse P] [--restart N] [--start FILE]

The function is parsed (pycparser) out of a working copy of the source; src/ is never edited.
Every iteration applies 1-3 random semantics-preserving mutations to the function, splices the
regenerated function back into the module text, compiles it with WCC386 (same toolchain/flags as
tools/wcc.ps1, objects in build/mperm/<tag>/) and scores it with try.py (func_bytes + the aligned
score, or whole instructions with --insn). Improvements are re-checked with compare.py's per-function byte count and written to
build/mperm/<tag>/best.c (whole module) and best_func.c (function only).
--start FILE starts from another full copy of the module (e.g. an earlier best.c).
"""
import argparse
import contextlib
import copy
import ctypes
import difflib
import hashlib
import io
import math
import os
import random
import re
import subprocess
import sys
import time

from pycparser import c_ast, c_generator, c_parser
from pycparser.c_parser import ParseError

TOOLS = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(TOOLS, '..'))
sys.path.insert(0, TOOLS)
import importlib.util                                        # noqa: E402
_s = importlib.util.spec_from_file_location('trymod', os.path.join(TOOLS, 'try.py'))
T = importlib.util.module_from_spec(_s)
_s.loader.exec_module(T)
import compare                                               # noqa: E402
import watcom_dbg                                            # noqa: E402

# try.func_bytes re-reads the exe and its debug block on every call: cache both
_exe = compare.exe_image()
compare.exe_image = lambda: _exe
T.compare.exe_image = compare.exe_image
_dbg = {}
_WD = watcom_dbg.WatcomDebug


def _cached_wd(b):
    if id(b) not in _dbg:
        _dbg[id(b)] = _WD(b)
    return _dbg[id(b)]


watcom_dbg.WatcomDebug = _cached_wd


def short(p):
    buf = ctypes.create_unicode_buffer(1024)
    ctypes.windll.kernel32.GetShortPathNameW(os.path.abspath(p), buf, 1024)
    return buf.value


# ---------------------------------------------------------------- source text helpers

def strip_comments(text):
    """Comments -> spaces (newlines kept). Returns (code, scan) where scan also blanks the
    contents of string/char literals, so braces inside strings don't confuse brace matching."""
    out, scan = list(text), list(text)
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c == '/' and i + 1 < n and text[i + 1] == '/':
            while i < n and text[i] != '\n':
                out[i] = scan[i] = ' '
                i += 1
        elif c == '/' and i + 1 < n and text[i + 1] == '*':
            j = text.find('*/', i + 2)
            j = n if j < 0 else j + 2
            for k in range(i, j):
                if text[k] != '\n':
                    out[k] = scan[k] = ' '
            i = j
        elif c in '"\'':
            j = i + 1
            while j < n and text[j] != c:
                j += 2 if text[j] == '\\' else 1
            for k in range(i + 1, min(j, n)):
                scan[k] = 'x'
            i = j + 1
        else:
            i += 1
    return ''.join(out), ''.join(scan)


def blank_pp(text):
    """Blank preprocessor lines (with continuations), keeping line count."""
    lines = text.split('\n')
    cont = False
    for k, l in enumerate(lines):
        if cont or l.lstrip().startswith('#'):
            cont = l.rstrip().endswith('\\')
            lines[k] = ' ' * len(l)
    return '\n'.join(lines)


def match_close(scan, i):
    """scan[i] is an opening bracket; return index of its partner."""
    pairs = {'(': ')', '{': '}', '[': ']'}
    stack = []
    for k in range(i, len(scan)):
        c = scan[k]
        if c in pairs:
            stack.append(pairs[c])
        elif c in ')}]':
            stack.pop()
            if not stack:
                return k
    raise ValueError('unbalanced')


def find_function(text, name):
    """(start, end) of the definition of name in text (end exclusive)."""
    code, scan = strip_comments(text)
    scan = blank_pp(scan)
    for m in re.finditer(r'\b%s\s*\(' % re.escape(name), scan):
        p = m.end() - 1
        q = match_close(scan, p)
        r = q + 1
        while r < len(scan) and scan[r].isspace():
            r += 1
        if r < len(scan) and scan[r] == '{':
            end = match_close(scan, r) + 1
            k = m.start() - 1
            while k >= 0 and scan[k] not in ';}':
                k -= 1
            start = k + 1
            while start < m.start() and scan[start].isspace():
                start += 1
            start = text.rfind('\n', 0, start) + 1
            return start, end
    raise SystemExit('definition of %s not found' % name)


def top_chunks(scan):
    """Top-level declaration/definition ranges (line numbers, 1-based inclusive)."""
    res = []
    i, n = 0, len(scan)
    start = None
    while i < n:
        c = scan[i]
        if start is None:
            if c.isspace() or c == ';':
                i += 1
                continue
            start = i
        if c in '([':
            i = match_close(scan, i) + 1
            continue
        if c == '{':
            j = match_close(scan, i)
            pre = scan[start:i].rstrip()
            if pre.endswith(')'):            # function definition
                res.append((start, j + 1))
                start = None
                i = j + 1
                continue
            i = j + 1
            continue
        if c == ';':
            res.append((start, i + 1))
            start = None
        i += 1
    if start is not None:
        res.append((start, n))
    out = []
    for a, b in res:
        out.append((scan.count('\n', 0, a) + 1, scan.count('\n', 0, b) + 1))
    return out


def header_typedefs(src, text, incdirs, seen=None):
    """Typedef names declared in the headers src includes (recursively), by regex."""
    seen = set() if seen is None else seen
    names = set()
    for m in re.finditer(r'^\s*#\s*include\s*([<"])([^>"]+)[>"]', text, re.M):
        dirs = ([os.path.dirname(src)] if m.group(1) == '"' else []) + incdirs
        for d in dirs:
            p = os.path.join(d, m.group(2))
            if os.path.exists(p):
                p = os.path.normcase(os.path.abspath(p))
                if p not in seen:
                    seen.add(p)
                    t = open(p, encoding='latin-1').read()
                    names |= typedef_names(t)
                    names |= header_typedefs(p, t, incdirs, seen)
                break
    return names


def typedef_names(text):
    code, scan = strip_comments(text)
    scan = blank_pp(scan)
    names = set()
    for m in re.finditer(r'\btypedef\b', scan):
        i = m.end()
        depth = 0
        while i < len(scan):
            c = scan[i]
            if c in '({[':
                depth += 1
            elif c in ')}]':
                depth -= 1
            elif c == ';' and depth == 0:
                break
            i += 1
        body = scan[m.end():i]
        fp = re.findall(r'\(\s*(?:__\w+\s+)?\*\s*(\w+)\s*\)', body)
        if fp:
            names.add(fp[0])
            continue
        if '}' in body:
            body = body[body.rfind('}') + 1:]
        else:
            body = re.sub(r'\([^()]*\)', '', body)
        for part in body.split(','):
            part = re.sub(r'\[[^\]]*\]', '', part)
            ids = re.findall(r'[A-Za-z_]\w*', part)
            if ids:
                names.add(ids[-1])
    return names


# ---------------------------------------------------------------- AST helpers

class MDecl(c_ast.Decl):
    """A Decl printed merged into the previous declaration ('int a, b;')."""
    pass


class Gen(c_generator.CGenerator):
    def visit_MDecl(self, n):
        return self.visit_Decl(n)

    def _spec(self, d):
        t = d.type
        while not isinstance(t, c_ast.TypeDecl):
            if not hasattr(t, 'type'):
                return None
            t = t.type
        b = t.type
        if isinstance(b, c_ast.IdentifierType):
            base = ' '.join(b.names)
        elif isinstance(b, (c_ast.Struct, c_ast.Union)) and b.decls is None:
            base = ('struct ' if isinstance(b, c_ast.Struct) else 'union ') + b.name
        else:
            return None
        return ' '.join(list(d.storage) + list(t.quals) + [base])

    def visit_Compound(self, n):
        s = self._make_indent() + '{\n'
        self.indent_level += 2
        items = n.block_items or []
        k = 0
        while k < len(items):
            it = items[k]
            if isinstance(it, c_ast.Decl) and not isinstance(it, MDecl) and it.init is None:
                spec = self._spec(it)
                group = [it]
                while (spec and k + len(group) < len(items) and isinstance(items[k + len(group)], MDecl)
                       and items[k + len(group)].init is None and self._spec(items[k + len(group)]) == spec):
                    group.append(items[k + len(group)])
                if len(group) > 1:
                    parts = []
                    for d in group:
                        full = self.visit_Decl(d)
                        if not full.startswith(spec + ' '):
                            parts = None
                            break
                        parts.append(full[len(spec) + 1:])
                    if parts:
                        s += self._make_indent() + spec + ' ' + ', '.join(parts) + ';\n'
                        k += len(group)
                        continue
            s += self._generate_stmt(it)
            k += 1
        self.indent_level -= 2
        s += self._make_indent() + '}\n'
        return s


GEN = Gen()


def gen(node):
    return GEN.visit(node)


def walk(node, parent=None, name=None):
    yield node, parent, name
    for n, ch in node.children():
        yield from walk(ch, node, n)


def set_child(parent, name, new):
    m = re.match(r'(\w+)\[(\d+)\]$', name)
    if m:
        getattr(parent, m.group(1))[int(m.group(2))] = new
    else:
        setattr(parent, name, new)


def get_child(parent, name):
    m = re.match(r'(\w+)\[(\d+)\]$', name)
    if m:
        return getattr(parent, m.group(1))[int(m.group(2))]
    return getattr(parent, name)


def same(a, b):
    return gen(a) == gen(b)


CTRL = (c_ast.Return, c_ast.Break, c_ast.Continue, c_ast.Goto, c_ast.Label, c_ast.Case, c_ast.Default)


def has(node, types):
    return any(isinstance(n, types) for n, _, _ in walk(node))


def has_own_continue(node):
    """continue statements in node that belong to node's enclosing loop (not nested loops)."""
    if isinstance(node, c_ast.Continue):
        return True
    if isinstance(node, (c_ast.For, c_ast.While, c_ast.DoWhile)):
        return False
    return any(has_own_continue(c) for _, c in node.children())


def has_own_break(node):
    if isinstance(node, c_ast.Break):
        return True
    if isinstance(node, (c_ast.For, c_ast.While, c_ast.DoWhile, c_ast.Switch)):
        return False
    return any(has_own_break(c) for _, c in node.children())


def one():
    return c_ast.Constant('int', '1')


INV = {'<': '>=', '>': '<=', '<=': '>', '>=': '<', '==': '!=', '!=': '=='}
MIRROR = {'<': '>', '>': '<', '<=': '>=', '>=': '<=', '==': '==', '!=': '!='}


def negate(e):
    if isinstance(e, c_ast.UnaryOp) and e.op == '!':
        return e.expr
    if isinstance(e, c_ast.BinaryOp) and e.op in INV:
        return c_ast.BinaryOp(INV[e.op], e.left, e.right)
    return c_ast.UnaryOp('!', e)


# ---------------------------------------------------------------- types

INTS = {'int', 'long', 'short', 'char', 'unsigned', 'signed'}


class Types:
    def __init__(self, ast, defines):
        self.typedefs, self.structs, self.globals = {}, {}, {}
        self.defines = defines
        for n, _, _ in walk(ast):
            if isinstance(n, (c_ast.Struct, c_ast.Union)) and n.name and n.decls is not None:
                self.structs[n.name] = n
        for ext in ast.ext:
            if isinstance(ext, c_ast.Typedef):
                self.typedefs[ext.name] = ext.type
            elif isinstance(ext, c_ast.Decl) and ext.name:
                self.globals[ext.name] = ext.type
            elif isinstance(ext, c_ast.FuncDef):
                self.globals[ext.decl.name] = ext.decl.type
        for ext in ast.ext:
            if isinstance(ext, c_ast.Decl) and isinstance(ext.type, c_ast.TypeDecl) and \
                    isinstance(ext.type.type, c_ast.Enum) and ext.type.type.values:
                for e in ext.type.type.values.enumerators:
                    self.defines[e.name] = 'int'

    def resolve(self, t):
        for _ in range(20):
            if isinstance(t, c_ast.TypeDecl) and isinstance(t.type, c_ast.IdentifierType) and \
                    len(t.type.names) == 1 and t.type.names[0] in self.typedefs:
                t = self.typedefs[t.type.names[0]]
            else:
                break
        return t

    def base_names(self, t):
        t = self.resolve(t)
        if isinstance(t, c_ast.TypeDecl) and isinstance(t.type, c_ast.IdentifierType):
            return t.type.names
        return None

    def is_ptr(self, t):
        return isinstance(self.resolve(t), (c_ast.PtrDecl, c_ast.ArrayDecl))

    def is_int(self, t):
        b = self.base_names(t)
        return b is not None and set(b) <= INTS

    def is_float(self, t):
        b = self.base_names(t)
        return b is not None and ('float' in b or 'double' in b)

    def is_scalar(self, t):
        return self.is_ptr(t) or self.is_int(t) or self.is_float(t)

    def deref(self, t):
        t = self.resolve(t)
        if isinstance(t, (c_ast.PtrDecl, c_ast.ArrayDecl)):
            return t.type
        return None

    def fields(self, t):
        t = self.resolve(t)
        if not isinstance(t, c_ast.TypeDecl) or not isinstance(t.type, (c_ast.Struct, c_ast.Union)):
            return None
        s = t.type
        if s.decls is None:
            s = self.structs.get(s.name)
        return s.decls if s is not None else None


def mk(names):
    return c_ast.TypeDecl(None, [], None, c_ast.IdentifierType(list(names)))


def strip_name(t):
    t = copy.deepcopy(t)
    n = t
    while not isinstance(n, c_ast.TypeDecl):
        n = n.type
    n.declname = None
    return t


def with_name(t, name):
    t = copy.deepcopy(t)
    n = t
    while not isinstance(n, c_ast.TypeDecl):
        n = n.type
    n.declname = name
    return t


def typestr(t):
    return gen(c_ast.Typename(None, [], None, strip_name(t)))


class Ctx:
    """Per-function analysis: scopes, address-taken locals."""

    def __init__(self, fdef, types):
        self.types = types
        self.locals = {}
        self.params = set()
        fd = fdef.decl.type
        if isinstance(fd, c_ast.FuncDecl) and fd.args:
            for p in fd.args.params:
                if isinstance(p, c_ast.Decl) and p.name:
                    self.locals[p.name] = p.type
                    self.params.add(p.name)
        for n, _, _ in walk(fdef.body):
            if isinstance(n, c_ast.Decl) and n.name and n.name not in self.locals:
                self.locals[n.name] = n.type
        self.addr = set()
        for n, _, _ in walk(fdef.body):
            if isinstance(n, c_ast.UnaryOp) and n.op == '&':
                b = n.expr
                while isinstance(b, (c_ast.StructRef, c_ast.ArrayRef)) and \
                        not (isinstance(b, c_ast.StructRef) and b.type == '->'):
                    b = b.name
                if isinstance(b, c_ast.ID):
                    self.addr.add(b.name)
        for name, t in self.locals.items():
            if isinstance(t, c_ast.ArrayDecl) or types.fields(t) is not None:
                self.addr.add(name)        # arrays / structs live in memory

    def typeof(self, e):
        ty = self.types
        if isinstance(e, c_ast.ID):
            if e.name in self.locals:
                return self.locals[e.name]
            if e.name in ty.globals:
                return ty.globals[e.name]
            if e.name in ty.defines:
                return mk([ty.defines[e.name]])
            return None
        if isinstance(e, c_ast.Constant):
            if e.type == 'string':
                return c_ast.PtrDecl([], mk(['char']))
            if e.type == 'char':
                return mk(['int'])
            v = e.value.lower()
            if e.type in ('float', 'double') or ('.' in v and not v.startswith('0x')):
                return mk(['float'] if v.endswith('f') else ['double'])
            if v.rstrip('l').endswith('u'):
                return mk(['unsigned', 'int'])
            return mk(['int'])
        if isinstance(e, c_ast.Cast):
            return e.to_type.type
        if isinstance(e, c_ast.StructRef):
            bt = self.typeof(e.name)
            if bt is None:
                return None
            if e.type == '->':
                bt = ty.deref(bt)
                if bt is None:
                    return None
            fs = ty.fields(bt)
            if not fs:
                return None
            for f in fs:
                if f.name == e.field.name:
                    return f.type
            return None
        if isinstance(e, c_ast.ArrayRef):
            bt = self.typeof(e.name)
            return ty.deref(bt) if bt is not None else None
        if isinstance(e, c_ast.UnaryOp):
            if e.op == '*':
                bt = self.typeof(e.expr)
                return ty.deref(bt) if bt is not None else None
            if e.op == '&':
                bt = self.typeof(e.expr)
                return c_ast.PtrDecl([], strip_name(bt)) if bt is not None else None
            if e.op in ('!',):
                return mk(['int'])
            if e.op == 'sizeof':
                return mk(['unsigned', 'int'])
            t = self.typeof(e.expr)
            if t is not None and e.op in ('-', '~', '+') and ty.is_int(t):
                b = ty.base_names(t)
                return mk(['unsigned', 'int'] if 'unsigned' in b and 'char' not in b and 'short' not in b
                          else ['int'])
            return t
        if isinstance(e, c_ast.BinaryOp):
            if e.op in INV or e.op in ('&&', '||'):
                return mk(['int'])
            lt, rt = self.typeof(e.left), self.typeof(e.right)
            if lt is None or rt is None:
                return None
            if e.op in ('+', '-'):
                if ty.is_ptr(lt) and ty.is_ptr(rt):
                    return mk(['int'])
                if ty.is_ptr(lt):
                    return c_ast.PtrDecl([], strip_name(ty.deref(lt)))
                if ty.is_ptr(rt):
                    return c_ast.PtrDecl([], strip_name(ty.deref(rt)))
            if e.op in ('<<', '>>'):
                lt2 = lt
                if ty.is_int(lt2):
                    b = ty.base_names(lt2)
                    return mk(['unsigned', 'int'] if 'unsigned' in b and 'char' not in b
                              and 'short' not in b else ['int'])
                return None
            if ty.is_float(lt) or ty.is_float(rt):
                if 'double' in (ty.base_names(lt) or []) + (ty.base_names(rt) or []):
                    return mk(['double'])
                return mk(['float'])
            if ty.is_int(lt) and ty.is_int(rt):
                def uns(t):
                    b = ty.base_names(t)
                    return 'unsigned' in b and 'char' not in b and 'short' not in b
                return mk(['unsigned', 'int'] if uns(lt) or uns(rt) else ['int'])
            return None
        if isinstance(e, c_ast.TernaryOp):
            return self.typeof(e.iftrue)
        if isinstance(e, c_ast.FuncCall):
            ft = self.typeof(e.name) if isinstance(e.name, c_ast.ID) else None
            if isinstance(ft, c_ast.FuncDecl):
                return ft.type
            return None
        if isinstance(e, c_ast.Assignment):
            return self.typeof(e.lvalue)
        return None


# ---------------------------------------------------------------- effects

class Eff:
    __slots__ = ('r', 'w', 'call', 'side')

    def __init__(self):
        self.r, self.w, self.call, self.side = set(), set(), False, False


def eff(node, ctx, e=None, skip=None, calls_ok=()):
    """Reads/writes of node. Memory (globals, derefs, address-taken locals) is 'MEM'.
    skip: a node not to descend into; calls_ok: FuncCall nodes whose call effect is ignored."""
    e = Eff() if e is None else e

    def key(name):
        if name in ctx.locals and name not in ctx.addr:
            return {name}
        if name in ctx.types.defines or name in ctx.types.typedefs:
            return set()
        return {name, 'MEM'}

    def rd(n):
        if n is None or n is skip:
            return
        if isinstance(n, c_ast.ID):
            e.r |= key(n.name)
        elif isinstance(n, c_ast.Assignment):
            lv(n.lvalue)
            if n.op != '=':
                rd(n.lvalue)
            rd(n.rvalue)
            e.side = True
        elif isinstance(n, c_ast.UnaryOp):
            if n.op in ('++', '--', 'p++', 'p--'):
                lv(n.expr)
                rd(n.expr)
                e.side = True
            elif n.op == 'sizeof':
                return
            elif n.op == '*':
                rd(n.expr)
                e.r.add('MEM')
            else:
                rd(n.expr)
        elif isinstance(n, c_ast.FuncCall):
            if not any(n is c for c in calls_ok):
                e.call = e.side = True
                e.r.add('MEM')
                e.w.add('MEM')
            if not isinstance(n.name, c_ast.ID):
                rd(n.name)
            if n.args:
                rd(n.args)
        elif isinstance(n, c_ast.StructRef):
            rd(n.name)
            if n.type == '->':
                e.r.add('MEM')
        elif isinstance(n, c_ast.ArrayRef):
            rd(n.name)
            rd(n.subscript)
            e.r.add('MEM')
        elif isinstance(n, (c_ast.Typename, c_ast.Constant)):
            return
        elif isinstance(n, c_ast.Decl):
            e.w |= key(n.name)
            if n.init is not None:
                rd(n.init)
        else:
            for _, c in n.children():
                rd(c)

    def lv(n):
        if n is skip:
            return
        if isinstance(n, c_ast.ID):
            e.w |= key(n.name)
        elif isinstance(n, c_ast.StructRef) and n.type == '.':
            lv(n.name)
        elif isinstance(n, c_ast.StructRef):
            rd(n.name)
            e.w.add('MEM')
        elif isinstance(n, c_ast.ArrayRef):
            rd(n.name)
            rd(n.subscript)
            e.w.add('MEM')
        elif isinstance(n, c_ast.UnaryOp) and n.op == '*':
            rd(n.expr)
            e.w.add('MEM')
        else:
            rd(n)
            e.w.add('MEM')

    rd(node)
    return e


def pure(n, ctx):
    return not eff(n, ctx).side


def independent(a, b, ctx):
    if has(a, CTRL) or has(b, CTRL):
        return False
    ea, eb = eff(a, ctx), eff(b, ctx)
    return not (ea.w & (eb.r | eb.w)) and not (eb.w & ea.r)


# ---------------------------------------------------------------- hoisting regions

def head_targets(stmt):
    """(node, parent, name, ancestors) of expressions evaluated unconditionally, once, at the
    start of stmt, which may be replaced by an rvalue."""
    out = []

    def rec(n, parent, name, anc, lvalue=False):
        if not lvalue:
            out.append((n, parent, name, anc))
        a2 = anc + [n]
        if isinstance(n, c_ast.BinaryOp):
            rec(n.left, n, 'left', a2)
            if n.op not in ('&&', '||'):
                rec(n.right, n, 'right', a2)
        elif isinstance(n, c_ast.TernaryOp):
            rec(n.cond, n, 'cond', a2)
        elif isinstance(n, c_ast.Assignment):
            rec(n.lvalue, n, 'lvalue', a2, True)
            rec(n.rvalue, n, 'rvalue', a2)
        elif isinstance(n, c_ast.UnaryOp):
            if n.op in ('&', '++', '--', 'p++', 'p--'):
                rec(n.expr, n, 'expr', a2, True)
            elif n.op != 'sizeof':
                rec(n.expr, n, 'expr', a2)
        elif isinstance(n, c_ast.FuncCall):
            if n.args:
                for k, x in enumerate(n.args.exprs):
                    rec(x, n.args, 'exprs[%d]' % k, a2 + [n.args])
        elif isinstance(n, c_ast.Cast):
            rec(n.expr, n, 'expr', a2)
        elif isinstance(n, c_ast.StructRef):
            if n.type == '->':
                rec(n.name, n, 'name', a2)
            else:
                rec(n.name, n, 'name', a2, True)
        elif isinstance(n, c_ast.ArrayRef):
            rec(n.name, n, 'name', a2, lvalue=True)
            rec(n.subscript, n, 'subscript', a2)
            # name of an ArrayRef may be a pointer rvalue; allow that if not an array var
            out.append((n.name, n, 'name', a2))
        elif isinstance(n, c_ast.ExprList):
            for k, x in enumerate(n.exprs):
                rec(x, n, 'exprs[%d]' % k, a2)

    if isinstance(stmt, (c_ast.If, c_ast.Switch)):
        rec(stmt.cond, stmt, 'cond', [stmt])
    elif isinstance(stmt, c_ast.Return):
        if stmt.expr is not None:
            rec(stmt.expr, stmt, 'expr', [stmt])
    elif isinstance(stmt, (c_ast.Assignment, c_ast.FuncCall, c_ast.UnaryOp, c_ast.ExprList)):
        rec(stmt, None, None, [], lvalue=True)
    return out


def hoist_ok(stmt, target, anc, ctx):
    """May target (in stmt's head region) be evaluated just before stmt?"""
    te = eff(target, ctx)
    if te.side:
        return False
    calls = [a for a in anc if isinstance(a, c_ast.FuncCall)]
    se = Eff()
    if isinstance(stmt, c_ast.Assignment):
        # the store itself happens after everything has been evaluated; only side effects
        # inside the address parts of the lvalue and inside the rvalue matter
        if not isinstance(stmt.lvalue, c_ast.ID):
            for _, c in stmt.lvalue.children():
                eff(c, ctx, se, skip=target, calls_ok=calls)
        eff(stmt.rvalue, ctx, se, skip=target, calls_ok=calls)
    else:
        eff(stmt.cond if isinstance(stmt, (c_ast.If, c_ast.Switch)) else
            (stmt.expr if isinstance(stmt, c_ast.Return) else stmt), ctx, se, skip=target, calls_ok=calls)
    return not (se.w & te.r)


def compounds(fdef):
    return [n for n, _, _ in walk(fdef.body) if isinstance(n, c_ast.Compound)]


def decl_prefix(c):
    k = 0
    items = c.block_items or []
    while k < len(items) and isinstance(items[k], c_ast.Decl):
        k += 1
    return k


def stmt_slots(fdef):
    """(compound, index) for every non-decl statement in a compound."""
    out = []
    for c in compounds(fdef):
        for k, it in enumerate(c.block_items or []):
            if not isinstance(it, c_ast.Decl):
                out.append((c, k))
    return out


def ensure_compound(parent, name, node):
    if isinstance(node, c_ast.Compound):
        return node
    c = c_ast.Compound([node])
    set_child(parent, name, c)
    return c


def fresh(ctx, base='t'):
    k = 0
    used = set(ctx.locals) | set(ctx.types.globals) | set(ctx.types.defines)
    while '%s%d' % (base, k) in used:
        k += 1
    return '%s%d' % (base, k)


# ---------------------------------------------------------------- mutations
# each returns a short description if it changed fdef, else None

def m_swap_stmts(f, ctx, rng):
    cands = []
    for c in compounds(f):
        items = c.block_items or []
        for k in range(decl_prefix(c), len(items) - 1):
            cands.append((c, k))
    rng.shuffle(cands)
    for c, k in cands[:12]:
        a, b = c.block_items[k], c.block_items[k + 1]
        if isinstance(b, c_ast.Decl):
            continue
        if independent(a, b, ctx):
            c.block_items[k], c.block_items[k + 1] = b, a
            return 'swap stmts'
    return None


def m_decl_order(f, ctx, rng):
    cs = [c for c in compounds(f) if decl_prefix(c) >= 2]
    if not cs:
        return None
    c = rng.choice(cs)
    n = decl_prefix(c)
    names = {d.name for d in c.block_items[:n]}
    for d in c.block_items[:n]:
        if d.init is not None and eff(d.init, ctx).r & names:
            return None
    i = rng.randrange(n)
    j = rng.randrange(n)
    if i == j:
        return None
    d = c.block_items.pop(i)
    c.block_items.insert(j, d)
    return 'move decl %s' % d.name


def m_decl_merge(f, ctx, rng):
    cs = [c for c in compounds(f) if decl_prefix(c) >= 2]
    if not cs:
        return None
    c = rng.choice(cs)
    k = rng.randrange(1, decl_prefix(c))
    d = c.block_items[k]
    if d.init is not None:
        return None
    if isinstance(d, MDecl):
        nd = c_ast.Decl(d.name, d.quals, d.align, d.storage, d.funcspec, d.type, d.init, d.bitsize)
        c.block_items[k] = nd
        return 'split decl %s' % d.name
    if GEN._spec(d) is None or GEN._spec(d) != GEN._spec(c.block_items[k - 1]):
        return None
    c.block_items[k] = MDecl(d.name, d.quals, d.align, d.storage, d.funcspec, d.type, d.init, d.bitsize)
    return 'merge decl %s' % d.name


def _exprs(f, cls):
    return [(n, p, nm) for n, p, nm in walk(f.body) if isinstance(n, cls) and p is not None]


def m_flip_cmp(f, ctx, rng):
    c = [(n, p, nm) for n, p, nm in _exprs(f, c_ast.BinaryOp) if n.op in MIRROR]
    if not c:
        return None
    n, p, nm = rng.choice(c)
    if not (pure(n.left, ctx) or pure(n.right, ctx)):
        return None
    set_child(p, nm, c_ast.BinaryOp(MIRROR[n.op], n.right, n.left))
    return 'flip %s' % n.op


def m_commute(f, ctx, rng):
    c = [(n, p, nm) for n, p, nm in _exprs(f, c_ast.BinaryOp) if n.op in ('+', '*', '&', '|', '^')]
    if not c:
        return None
    n, p, nm = rng.choice(c)
    if not (pure(n.left, ctx) or pure(n.right, ctx)):
        return None
    n.left, n.right = n.right, n.left
    return 'commute %s' % n.op


def m_assoc(f, ctx, rng):
    """(a op b) op c <-> a op (b op c) for integer + * & | ^."""
    c = [(n, p, nm) for n, p, nm in _exprs(f, c_ast.BinaryOp) if n.op in ('+', '*', '&', '|', '^')]
    rng.shuffle(c)
    for n, p, nm in c:
        t = ctx.typeof(n)
        if t is None or not ctx.types.is_int(t):
            continue
        if isinstance(n.left, c_ast.BinaryOp) and n.left.op == n.op:
            set_child(p, nm, c_ast.BinaryOp(n.op, n.left.left, c_ast.BinaryOp(n.op, n.left.right, n.right)))
            return 'assoc right %s' % n.op
        if isinstance(n.right, c_ast.BinaryOp) and n.right.op == n.op:
            set_child(p, nm, c_ast.BinaryOp(n.op, c_ast.BinaryOp(n.op, n.left, n.right.left), n.right.right))
            return 'assoc left %s' % n.op
    return None


def m_temp_intro(f, ctx, rng):
    slots = stmt_slots(f)
    rng.shuffle(slots)
    for c, k in slots[:8]:
        s = c.block_items[k]
        tg = head_targets(s)
        rng.shuffle(tg)
        for e, p, nm, anc in tg:
            if p is None or isinstance(e, c_ast.Constant):
                continue
            if isinstance(e, c_ast.ID) and (e.name in ctx.locals and rng.random() < 0.7 or
                                            e.name not in ctx.locals and e.name not in ctx.types.globals):
                continue
            if isinstance(e, c_ast.ID) and isinstance(ctx.typeof(e), c_ast.ArrayDecl):
                continue
            t = ctx.typeof(e)
            if t is None or not ctx.types.is_scalar(t) or isinstance(ctx.types.resolve(t), c_ast.FuncDecl):
                continue
            if isinstance(ctx.types.resolve(t), c_ast.ArrayDecl):
                t = c_ast.PtrDecl([], strip_name(ctx.types.resolve(t).type))
            if not hoist_ok(s, e, anc, ctx):
                continue
            name = fresh(ctx)
            d = c_ast.Decl(name, [], None, [], [], with_name(strip_name(t), name), None, None)
            # const qualifiers on the temp itself would forbid the assignment
            n = d.type
            while not isinstance(n, c_ast.TypeDecl):
                n = n.type
            n.quals = [q for q in n.quals if q != 'const']
            set_child(p, nm, c_ast.ID(name))
            c.block_items.insert(k, c_ast.Assignment('=', c_ast.ID(name), e))
            # declare in the function's outer block (C89: at the start of a block)
            body = f.body
            body.block_items.insert(rng.randint(0, decl_prefix(body)), d)
            ctx.locals[name] = d.type
            return 'temp %s = %s' % (name, gen(e)[:40])
    return None


def refs(f, name):
    return [(n, p, nm) for n, p, nm in walk(f.body) if isinstance(n, c_ast.ID) and n.name == name]


def m_temp_inline(f, ctx, rng, only=None):
    names = [n for n in ctx.locals if n not in ctx.params and n not in ctx.addr]
    rng.shuffle(names)
    if only is not None:
        names = [n for n in names if n == only]
    for x in names:
        rs = refs(f, x)
        if len(rs) != 2:
            continue
        # find the assignment statement
        hit = None
        for c in compounds(f):
            for k, it in enumerate(c.block_items or []):
                if isinstance(it, c_ast.Assignment) and it.op == '=' and \
                        isinstance(it.lvalue, c_ast.ID) and it.lvalue.name == x:
                    hit = (c, k, it)
        if hit is None:
            continue
        c, k, a = hit
        if not pure(a.rvalue, ctx) or x in eff(a.rvalue, ctx).r:
            continue
        use = next(((n, p, nm) for n, p, nm in rs if n is not a.lvalue), None)
        if use is None:
            continue
        er = eff(a.rvalue, ctx).r
        ok = False
        for j in range(k + 1, len(c.block_items)):
            s = c.block_items[j]
            tg = [t for t in head_targets(s) if t[0] is use[0]]
            if tg:
                e, p, nm, anc = tg[0]
                ok = hoist_ok(s, e, anc, ctx)
                break
            if has(s, CTRL) or isinstance(s, c_ast.Decl):
                break
            se = eff(s, ctx)
            if se.w & (er | {x}) or x in se.r:
                break
        if not ok:
            continue
        xt, et = ctx.locals.get(x), ctx.typeof(a.rvalue)
        if xt is not None and et is not None and typestr(xt) != typestr(et):
            if rng.random() < 0.8:
                continue
            new = c_ast.Cast(c_ast.Typename(None, [], None, strip_name(xt)), a.rvalue)
        else:
            new = a.rvalue
        set_child(use[1], use[2], new)
        del c.block_items[k]
        for cc in compounds(f):
            cc.block_items = [d for d in (cc.block_items or [])
                              if not (isinstance(d, c_ast.Decl) and d.name == x)]
        del ctx.locals[x]
        return 'inline %s' % x
    return None


def _loops(f, cls):
    return [(n, p, nm) for n, p, nm in walk(f.body) if isinstance(n, cls)]


def _splice(p, nm, nodes):
    """Replace child p.nm by a sequence of statements."""
    m = re.match(r'(\w+)\[(\d+)\]$', nm)
    if m and isinstance(p, c_ast.Compound):
        i = int(m.group(2))
        p.block_items[i:i + 1] = nodes
    elif len(nodes) == 1:
        set_child(p, nm, nodes[0])
    else:
        set_child(p, nm, c_ast.Compound(nodes))


def _body_list(s):
    if isinstance(s, c_ast.Compound):
        return list(s.block_items or [])
    if s is None or isinstance(s, c_ast.EmptyStatement):
        return []
    return [s]


def m_loops(f, ctx, rng):
    opts = []
    for n, p, nm in _loops(f, c_ast.For):
        opts.append(('for', n, p, nm))
    for n, p, nm in _loops(f, c_ast.While):
        opts.append(('while', n, p, nm))
    for n, p, nm in _loops(f, c_ast.If):
        if n.iffalse is None:
            b = n.iftrue
            if isinstance(b, c_ast.Compound) and len(b.block_items or []) == 1:
                b = b.block_items[0]
            if isinstance(b, c_ast.DoWhile) and same(b.cond, n.cond):
                opts.append(('ifdo', n, p, nm))
    if not opts:
        return None
    kind, n, p, nm = rng.choice(opts)
    if kind == 'for':
        if isinstance(n.init, c_ast.DeclList):
            return None
        r = rng.random()
        cond = n.cond if n.cond is not None else one()
        if r < 0.25 and (n.init is not None):
            # move init out of the for
            _splice(p, nm, [n.init, c_ast.For(None, n.cond, n.next, n.stmt)])
            return 'for init out'
        if r < 0.4 and n.next is not None and not has_own_continue(n.stmt):
            body = _body_list(n.stmt) + [n.next]
            _splice(p, nm, [c_ast.For(n.init, n.cond, None, c_ast.Compound(body))])
            return 'for next into body'
        if has_own_continue(n.stmt):
            return None
        body = _body_list(n.stmt) + ([n.next] if n.next is not None else [])
        pre = [n.init] if n.init is not None else []
        if r < 0.75 or n.cond is None:
            _splice(p, nm, pre + [c_ast.While(cond, c_ast.Compound(body))])
            return 'for->while'
        if not pure(cond, ctx):
            return None
        _splice(p, nm, pre + [c_ast.If(copy.deepcopy(cond), c_ast.DoWhile(cond, c_ast.Compound(body)), None)])
        return 'for->if do-while'
    if kind == 'while':
        r = rng.random()
        if r < 0.5:
            # while -> for, pulling a preceding init and a trailing step when possible
            init = nxt = None
            body = _body_list(n.stmt)
            m = re.match(r'(\w+)\[(\d+)\]$', nm)
            if isinstance(p, c_ast.Compound) and m and rng.random() < 0.7:
                i = int(m.group(2))
                if i > 0 and isinstance(p.block_items[i - 1], (c_ast.Assignment, c_ast.UnaryOp)) and \
                        not isinstance(p.block_items[i - 1], c_ast.Decl):
                    pv = p.block_items[i - 1]
                    if eff(pv, ctx).w & eff(n.cond, ctx).r:
                        init = pv
            if body and isinstance(body[-1], (c_ast.Assignment, c_ast.UnaryOp)) and \
                    not has_own_continue(n.stmt) and rng.random() < 0.7:
                nxt = body.pop()
            new = c_ast.For(init, n.cond, nxt, c_ast.Compound(body) if nxt is not None else n.stmt)
            if init is not None:
                i = int(m.group(2))
                p.block_items[i - 1:i + 1] = [new]
            else:
                set_child(p, nm, new)
            return 'while->for'
        if not pure(n.cond, ctx):
            return None
        set_child(p, nm, c_ast.If(copy.deepcopy(n.cond), c_ast.DoWhile(n.cond, n.stmt), None))
        return 'while->if do-while'
    if kind == 'ifdo':
        b = n.iftrue
        if isinstance(b, c_ast.Compound):
            b = b.block_items[0]
        set_child(p, nm, c_ast.While(b.cond, b.stmt))
        return 'if do-while->while'
    return None


def _stmt_exprs(f):
    """Expression statements (in compounds or as for-next), with their parent slot."""
    out = []
    for n, p, nm in walk(f.body):
        if p is None:
            continue
        if isinstance(p, c_ast.Compound) or (isinstance(p, c_ast.For) and nm == 'next') or \
                (isinstance(p, (c_ast.If, c_ast.While, c_ast.DoWhile, c_ast.For)) and nm in ('iftrue', 'iffalse', 'stmt')):
            if isinstance(n, (c_ast.UnaryOp, c_ast.Assignment)):
                out.append((n, p, nm))
    return out


def m_incr(f, ctx, rng):
    c = []
    for n, p, nm in _stmt_exprs(f):
        if isinstance(n, c_ast.UnaryOp) and n.op in ('++', 'p++', '--', 'p--'):
            c.append((n, p, nm))
        elif isinstance(n, c_ast.Assignment) and n.op in ('+=', '-=') and \
                isinstance(n.rvalue, c_ast.Constant) and n.rvalue.value == '1':
            c.append((n, p, nm))
        elif isinstance(n, c_ast.Assignment) and n.op == '=' and isinstance(n.rvalue, c_ast.BinaryOp) and \
                n.rvalue.op in ('+', '-') and isinstance(n.rvalue.right, c_ast.Constant) and \
                n.rvalue.right.value == '1' and same(n.rvalue.left, n.lvalue):
            c.append((n, p, nm))
    if not c:
        return None
    n, p, nm = rng.choice(c)
    if isinstance(n, c_ast.UnaryOp):
        x, plus = n.expr, '+' in n.op
    elif n.op in ('+=', '-='):
        x, plus = n.lvalue, n.op == '+='
    else:
        x, plus = n.lvalue, n.rvalue.op == '+'
    if not pure(x, ctx):
        return None
    o = '+' if plus else '-'
    forms = [c_ast.UnaryOp(o * 2, x), c_ast.UnaryOp('p' + o * 2, x), c_ast.Assignment(o + '=', x, one())]
    if isinstance(x, c_ast.ID):
        forms.append(c_ast.Assignment('=', x, c_ast.BinaryOp(o, copy.deepcopy(x), one())))
    forms = [g for g in forms if gen(g) != gen(n)]
    new = rng.choice(forms)
    set_child(p, nm, new)
    return 'incr %s' % gen(new)


def m_cast(f, ctx, rng):
    casts = [(n, p, nm) for n, p, nm in walk(f.body) if isinstance(n, c_ast.Cast) and p is not None]
    if casts and rng.random() < 0.5:
        n, p, nm = rng.choice(casts)
        it = ctx.typeof(n.expr)
        if it is not None and typestr(it) == typestr(n.to_type.type):
            set_child(p, nm, n.expr)
            return 'remove cast'
        return None
    slots = stmt_slots(f)
    rng.shuffle(slots)
    for c, k in slots[:6]:
        tg = head_targets(c.block_items[k])
        rng.shuffle(tg)
        for e, p, nm, anc in tg:
            if p is None or isinstance(e, c_ast.Cast) or isinstance(p, c_ast.Cast):
                continue
            if isinstance(p, c_ast.ArrayRef) and nm == 'name':
                continue
            t = ctx.typeof(e)
            if t is None or not ctx.types.is_scalar(t) or isinstance(ctx.types.resolve(t), c_ast.ArrayDecl):
                continue
            set_child(p, nm, c_ast.Cast(c_ast.Typename(None, [], None, strip_name(t)), e))
            return 'add cast (%s)' % typestr(t)
    return None


def m_int_long(f, ctx, rng):
    ds = [n for n, _, _ in walk(f.body) if isinstance(n, c_ast.Decl) and isinstance(n.type, c_ast.TypeDecl)
          and isinstance(n.type.type, c_ast.IdentifierType)]

    swaps = {('int',): ['long'], ('long',): ['int'], ('unsigned',): ['unsigned', 'long'],
             ('unsigned', 'int'): ['unsigned', 'long'], ('unsigned', 'long'): ['unsigned', 'int'],
             ('signed', 'int'): ['long'], ('long', 'int'): ['int']}
    ds = [d for d in ds if tuple(d.type.type.names) in swaps]
    if not ds:
        return None
    d = rng.choice(ds)
    d.type.type.names = list(swaps[tuple(d.type.type.names)])
    return '%s -> %s' % (d.name, ' '.join(d.type.type.names))


def m_ptr_index(f, ctx, rng):
    opts = []
    for n, p, nm in walk(f.body):
        if p is None:
            continue
        if isinstance(n, c_ast.UnaryOp) and n.op == '*':
            if isinstance(n.expr, c_ast.BinaryOp) and n.expr.op == '+':
                opts.append(('deref+', n, p, nm))
            elif isinstance(n.expr, (c_ast.ID, c_ast.StructRef)):
                opts.append(('deref', n, p, nm))
        elif isinstance(n, c_ast.ArrayRef):
            t = ctx.typeof(n.name)
            if t is not None and ctx.types.is_ptr(t):
                opts.append(('index', n, p, nm))
    # *p++ = e;  <->  *p = e; p++;
    for c in compounds(f):
        for k, it in enumerate(c.block_items or []):
            if isinstance(it, c_ast.Assignment):
                for side in ('lvalue', 'rvalue'):
                    x = getattr(it, side)
                    if isinstance(x, c_ast.UnaryOp) and x.op == '*' and isinstance(x.expr, c_ast.UnaryOp) \
                            and x.expr.op in ('p++', 'p--') and isinstance(x.expr.expr, c_ast.ID):
                        opts.append(('postinc-split', it, c, k, side))
                if k + 1 < len(c.block_items):
                    nx = c.block_items[k + 1]
                    if isinstance(nx, c_ast.UnaryOp) and nx.op in ('++', 'p++', '--', 'p--') and \
                            isinstance(nx.expr, c_ast.ID):
                        opts.append(('postinc-merge', it, c, k, nx.expr.name))
    if not opts:
        return None
    o = rng.choice(opts)
    if o[0] == 'deref+':
        n, p, nm = o[1:]
        lt = ctx.typeof(n.expr.left)
        if lt is None or not ctx.types.is_ptr(lt):
            return None
        set_child(p, nm, c_ast.ArrayRef(n.expr.left, n.expr.right))
        return '*(p+i) -> p[i]'
    if o[0] == 'deref':
        n, p, nm = o[1:]
        t = ctx.typeof(n.expr)
        if t is None or not ctx.types.is_ptr(t):
            return None
        set_child(p, nm, c_ast.ArrayRef(n.expr, c_ast.Constant('int', '0')))
        return '*p -> p[0]'
    if o[0] == 'index':
        n, p, nm = o[1:]
        if isinstance(n.subscript, c_ast.Constant) and n.subscript.value == '0':
            set_child(p, nm, c_ast.UnaryOp('*', n.name))
            return 'p[0] -> *p'
        set_child(p, nm, c_ast.UnaryOp('*', c_ast.BinaryOp('+', n.name, n.subscript)))
        return 'p[i] -> *(p+i)'
    if o[0] == 'postinc-split':
        it, c, k, side = o[1:]
        x = getattr(it, side)
        pv = x.expr.expr.name
        other = it.rvalue if side == 'lvalue' else it.lvalue
        if any(r.name == pv for r, _, _ in walk(other) if isinstance(r, c_ast.ID)):
            return None
        op = '++' if x.expr.op == 'p++' else '--'
        setattr(it, side, c_ast.UnaryOp('*', x.expr.expr))
        c.block_items.insert(k + 1, c_ast.UnaryOp('p' + op, c_ast.ID(pv)))
        return 'split *%s%s' % (pv, op)
    if o[0] == 'postinc-merge':
        it, c, k, pv = o[1:]
        nx = c.block_items[k + 1]
        sides = [s for s in ('lvalue', 'rvalue') if isinstance(getattr(it, s), c_ast.UnaryOp)
                 and getattr(it, s).op == '*' and isinstance(getattr(it, s).expr, c_ast.ID)
                 and getattr(it, s).expr.name == pv]
        if len(sides) != 1:
            return None
        s = sides[0]
        other = it.rvalue if s == 'lvalue' else it.lvalue
        if any(r.name == pv for r, _, _ in walk(other) if isinstance(r, c_ast.ID)):
            return None
        op = 'p++' if '+' in nx.op else 'p--'
        setattr(it, s, c_ast.UnaryOp('*', c_ast.UnaryOp(op, c_ast.ID(pv))))
        del c.block_items[k + 1]
        return 'merge *%s++' % pv
    return None


def m_continue(f, ctx, rng):
    opts = []
    for loop, _, _ in walk(f.body):
        if not isinstance(loop, (c_ast.For, c_ast.While, c_ast.DoWhile)):
            continue
        b = loop.stmt
        if not isinstance(b, c_ast.Compound) or not b.block_items:
            continue
        items = b.block_items
        for k, it in enumerate(items):
            if isinstance(it, c_ast.If) and it.iffalse is None:
                t = it.iftrue
                if isinstance(t, c_ast.Compound) and len(t.block_items or []) == 1:
                    t = t.block_items[0]
                if isinstance(t, c_ast.Continue):
                    opts.append(('c2if', b, k))
        last = items[-1]
        if isinstance(last, c_ast.If) and last.iffalse is None and \
                not any(isinstance(x, c_ast.Decl) for x in _body_list(last.iftrue)) and \
                not isinstance(loop, c_ast.DoWhile):
            opts.append(('if2c', b, len(items) - 1))
    if not opts:
        return None
    kind, b, k = rng.choice(opts)
    if kind == 'c2if':
        rest = b.block_items[k + 1:]
        if not rest:
            return None
        b.block_items[k:] = [c_ast.If(negate(b.block_items[k].cond), c_ast.Compound(rest), None)]
        return 'continue -> if'
    it = b.block_items[k]
    b.block_items[k:] = [c_ast.If(negate(it.cond), c_ast.Continue(), None)] + _body_list(it.iftrue)
    return 'if -> continue'


def m_chain(f, ctx, rng):
    opts = []
    for c in compounds(f):
        items = c.block_items or []
        for k, it in enumerate(items):
            if isinstance(it, c_ast.Assignment) and it.op == '=' and isinstance(it.rvalue, c_ast.Assignment) \
                    and it.rvalue.op == '=':
                opts.append(('split', c, k))
            if k + 1 < len(items) and isinstance(it, c_ast.Assignment) and it.op == '=' and \
                    isinstance(items[k + 1], c_ast.Assignment) and items[k + 1].op == '=':
                opts.append(('merge', c, k))
    if not opts:
        return None
    kind, c, k = rng.choice(opts)
    it = c.block_items[k]
    if kind == 'split':
        b = it.rvalue
        if rng.random() < 0.5 and pure(b.rvalue, ctx) and pure(b.lvalue, ctx) and \
                not (eff(b.lvalue, ctx).w & eff(b.rvalue, ctx).r):
            # a = b = e;  ->  b = e; a = e;
            c.block_items[k:k + 1] = [b, c_ast.Assignment('=', it.lvalue, copy.deepcopy(b.rvalue))]
            return 'chain split (dup)'
        if not pure(b.lvalue, ctx):
            return None
        c.block_items[k:k + 1] = [b, c_ast.Assignment('=', it.lvalue, copy.deepcopy(b.lvalue))]
        return 'chain split'
    nx = c.block_items[k + 1]
    # b = e; a = b;  or  b = e; a = e;   ->  a = b = e;
    if not pure(nx.lvalue, ctx) or not pure(it.lvalue, ctx):
        return None
    if same(nx.rvalue, it.lvalue) or (same(nx.rvalue, it.rvalue) and pure(it.rvalue, ctx) and
                                      not (eff(it.lvalue, ctx).w & eff(it.rvalue, ctx).r)):
        if eff(nx.lvalue, ctx).r & eff(it, ctx).w:
            return None
        c.block_items[k:k + 2] = [c_ast.Assignment('=', nx.lvalue, it)]
        return 'chain merge'
    return None


def m_if_swap(f, ctx, rng):
    c = [n for n, _, _ in walk(f.body) if isinstance(n, c_ast.If) and n.iffalse is not None]
    if not c:
        return None
    n = rng.choice(c)
    n.cond = negate(n.cond)
    n.iftrue, n.iffalse = n.iffalse, n.iftrue
    return 'swap if arms'


def m_cond_zero(f, ctx, rng):
    """x != 0 <-> x and x == 0 <-> !x in condition contexts."""
    conds = []
    for n, _, _ in walk(f.body):
        if isinstance(n, (c_ast.If, c_ast.While, c_ast.DoWhile, c_ast.For)) and n.cond is not None:
            conds.append((n, 'cond'))
    for n, _, _ in walk(f.body):
        if isinstance(n, c_ast.BinaryOp) and n.op in ('&&', '||'):
            conds += [(n, 'left'), (n, 'right')]
        if isinstance(n, c_ast.UnaryOp) and n.op == '!':
            conds.append((n, 'expr'))
    if not conds:
        return None
    p, nm = rng.choice(conds)
    e = getattr(p, nm)
    zero = lambda x: isinstance(x, c_ast.Constant) and x.value == '0' or \
        isinstance(x, c_ast.ID) and x.name == 'NULL'
    if isinstance(e, c_ast.BinaryOp) and e.op in ('==', '!=') and zero(e.right):
        setattr(p, nm, e.left if e.op == '!=' else c_ast.UnaryOp('!', e.left))
        return 'cmp0 -> bool'
    if isinstance(e, c_ast.UnaryOp) and e.op == '!' and not isinstance(e.expr, c_ast.UnaryOp):
        setattr(p, nm, c_ast.BinaryOp('==', e.expr, c_ast.Constant('int', '0')))
        return '!x -> x == 0'
    if not isinstance(e, (c_ast.BinaryOp, c_ast.UnaryOp)) or (isinstance(e, c_ast.BinaryOp) and e.op not in INV
                                                            and e.op not in ('&&', '||')):
        setattr(p, nm, c_ast.BinaryOp('!=', e, c_ast.Constant('int', '0')))
        return 'x -> x != 0'
    return None


MACROS = {}      # name -> (params, expression template AST); filled by parse_module


def m_macro(f, ctx, rng):
    """Expand a function-like macro call in place (MIN(a, b) -> ((a) < (b) ? (a) : (b)))."""
    calls = [(n, p, nm) for n, p, nm in walk(f.body) if isinstance(n, c_ast.FuncCall) and p is not None
             and isinstance(n.name, c_ast.ID) and n.name.name in MACROS]
    if not calls:
        return None
    n, p, nm = rng.choice(calls)
    params, tmpl = MACROS[n.name.name]
    args = n.args.exprs if n.args else []
    if len(args) != len(params):
        return None
    e = copy.deepcopy(tmpl)
    sub = dict(zip(params, args))
    if isinstance(e, c_ast.ID) and e.name in sub:
        set_child(p, nm, copy.deepcopy(sub[e.name]))
        return 'expand %s' % n.name.name
    for x, xp, xnm in list(walk(e)):
        if isinstance(x, c_ast.ID) and x.name in sub and xp is not None:
            set_child(xp, xnm, copy.deepcopy(sub[x.name]))
    set_child(p, nm, e)
    return 'expand %s' % n.name.name


def m_ternary(f, ctx, rng):
    """x = c ? a : b;  <->  if (c) x = a; else x = b;"""
    opts = []
    for c in compounds(f):
        for k, it in enumerate(c.block_items or []):
            if isinstance(it, c_ast.Assignment) and it.op == '=' and isinstance(it.rvalue, c_ast.TernaryOp):
                opts.append(('t2if', c, k))
            if isinstance(it, c_ast.If) and it.iffalse is not None:
                a, b = _body_list(it.iftrue), _body_list(it.iffalse)
                if len(a) == 1 and len(b) == 1 and isinstance(a[0], c_ast.Assignment) and \
                        isinstance(b[0], c_ast.Assignment) and a[0].op == b[0].op == '=' and \
                        same(a[0].lvalue, b[0].lvalue) and pure(a[0].lvalue, ctx):
                    opts.append(('if2t', c, k))
    if not opts:
        return None
    kind, c, k = rng.choice(opts)
    it = c.block_items[k]
    if kind == 't2if':
        if not pure(it.lvalue, ctx):
            return None
        t = it.rvalue
        c.block_items[k] = c_ast.If(t.cond, c_ast.Assignment('=', it.lvalue, t.iftrue),
                                    c_ast.Assignment('=', copy.deepcopy(it.lvalue), t.iffalse))
        return 'ternary -> if'
    a, b = _body_list(it.iftrue)[0], _body_list(it.iffalse)[0]
    c.block_items[k] = c_ast.Assignment('=', a.lvalue, c_ast.TernaryOp(it.cond, a.rvalue, b.rvalue))
    return 'if -> ternary'


def m_register(f, ctx, rng):
    """Toggle the register storage class on a local."""
    ds = [n for n, _, _ in walk(f.body) if isinstance(n, c_ast.Decl) and n.name not in ctx.addr
          and not isinstance(n.type, (c_ast.ArrayDecl, c_ast.FuncDecl)) and 'static' not in n.storage]
    if not ds:
        return None
    d = rng.choice(ds)
    if 'register' in d.storage:
        d.storage = [x for x in d.storage if x != 'register']
        return 'unregister %s' % d.name
    d.storage = ['register'] + list(d.storage)
    return 'register %s' % d.name


def m_assign_temp(f, ctx, rng):
    """Wrap a sub-expression in an assignment to a scalar local: `x = e` -> `x = t = e`.
    The code is often unchanged, but the extra (byte-sized) temp shifts the compiler's unstable
    register and stack-slot sorts. The original source does this (`*dest++ = texel = ...`)."""
    slots = stmt_slots(f)
    rng.shuffle(slots)
    for c, k in slots[:8]:
        s = c.block_items[k]
        if isinstance(s, c_ast.Decl):
            continue
        cands = [(n, p, nm) for n, p, nm in walk(s) if p is not None and isinstance(
            n, (c_ast.ArrayRef, c_ast.BinaryOp)) and not (isinstance(p, c_ast.Assignment) and nm == 'lvalue')
            and not (isinstance(p, c_ast.UnaryOp) and p.op in ('&', '++', '--', 'p++', 'p--', 'sizeof'))]
        rng.shuffle(cands)
        for e, p, nm in cands:
            t = ctx.typeof(e)
            if t is None or not ctx.types.is_scalar(t) or isinstance(ctx.types.resolve(t), (c_ast.FuncDecl, c_ast.ArrayDecl)):
                continue
            name = fresh(ctx)
            d = c_ast.Decl(name, [], None, [], [], with_name(strip_name(t), name), None, None)
            n = d.type
            while not isinstance(n, c_ast.TypeDecl):
                n = n.type
            n.quals = [q for q in n.quals if q != 'const']
            f.body.block_items.insert(rng.randint(0, decl_prefix(f.body)), d)
            ctx.locals[name] = d.type
            set_child(p, nm, c_ast.Assignment('=', c_ast.ID(name), e))
            return 'wrap %s = %s' % (name, gen(e)[:40])
    return None


MUTATIONS = [
    (m_swap_stmts, 3), (m_decl_order, 3), (m_decl_merge, 1), (m_flip_cmp, 2), (m_commute, 2),
    (m_assoc, 1), (m_temp_intro, 3), (m_temp_inline, 2), (m_loops, 2), (m_incr, 1), (m_cast, 2),
    (m_int_long, 1), (m_ptr_index, 1), (m_continue, 1), (m_chain, 1), (m_if_swap, 1), (m_cond_zero, 1),
    (m_register, 1), (m_macro, 2), (m_ternary, 2), (m_assign_temp, 3),
]


def mutate(f, ctx, rng):
    fs = [m for m, w in MUTATIONS for _ in range(w)]
    for _ in range(30):
        m = rng.choice(fs)
        try:
            r = m(f, ctx, rng)
        except (AttributeError, TypeError, IndexError, ValueError, KeyError, RecursionError):
            r = None
        if r:
            return m.__name__[2:] + ': ' + r
    return None


# ---------------------------------------------------------------- parsing the module

def parse_module(text, src, func):
    code, scan = strip_comments(text)
    code = blank_pp(code)
    scan = blank_pp(scan)
    fs, fe = find_function(text, func)
    fline = (text.count('\n', 0, fs) + 1, text.count('\n', 0, fe) + 1)
    w = os.path.join(ROOT, '..', 'toolchains', 'watcom10a', 'WATCOM', 'H')
    own = typedef_names(text)
    stubs = sorted(header_typedefs(src, text, [w]) - own)
    defines = {}
    for m in re.finditer(r'^\s*#\s*define\s+(\w+)\s+(\(?\s*-?\s*(?:0x[0-9a-fA-F]+|\d+)[uUlL]*\s*\)?)\s*$',
                         text, re.M):
        defines[m.group(1)] = 'int'
    chunks = top_chunks(scan)
    lines = code.split('\n')
    parser = c_parser.CParser()
    for _ in range(200):
        pre = ' '.join('typedef int %s;' % s for s in stubs)
        try:
            ast = parser.parse(pre + '\n#line 1\n' + '\n'.join(lines), filename='<m>')
            break
        except ParseError as ex:
            m = re.match(r'[^:]*:(\d+):(\d+)', str(ex))
            if not m:
                # no position: parse chunk by chunk and drop every chunk that fails on its own
                allstub = ' '.join('typedef int %s;' % s for s in sorted(set(stubs) | own))
                for a_, b_ in chunks:
                    if a_ <= fline[1] and fline[0] <= b_:
                        continue
                    try:
                        c_parser.CParser().parse(allstub + '\n' + '\n'.join(lines[a_ - 1:b_]))
                    except ParseError:
                        for k in range(a_ - 1, b_):
                            lines[k] = ''
                continue
            ln = int(m.group(1))
            ch = next(((a, b) for a, b in chunks if a <= ln <= b), None)
            if ch is None or (ch[0] <= fline[1] and fline[0] <= ch[1]):
                raise SystemExit('cannot parse %s: %s' % (func, ex))
            for k in range(ch[0] - 1, ch[1]):
                lines[k] = ''
    fdef = next((e for e in ast.ext if isinstance(e, c_ast.FuncDef) and e.decl.name == func), None)
    if fdef is None:
        raise SystemExit('function %s not in parsed AST' % func)
    # function-like macros, for m_macro
    MACROS.clear()
    pre = ' '.join('typedef int %s;' % s_ for s_ in stubs)
    for m in re.finditer(r'^[ \t]*#[ \t]*define[ \t]+(\w+)\(([\w\s,]*)\)[ \t]+(.+?)[ \t]*$', text, re.M):
        params = [x.strip() for x in m.group(2).split(',') if x.strip()]
        try:
            t = c_parser.CParser().parse(pre + '\nvoid __m(void) { __x = %s; }' % m.group(3))
            body = [e for e in t.ext if isinstance(e, c_ast.FuncDef)][0].body.block_items[0].rvalue
        except Exception:
            continue
        MACROS[m.group(1)] = (params, body)
    return ast, fdef, (fs, fe), defines


# ---------------------------------------------------------------- compile + score

class Builder:
    def __init__(self, src, tag):
        self.src = src
        self.mod = os.path.splitext(os.path.basename(src))[0]
        self.dir = os.path.join(ROOT, 'build', 'mperm', tag)
        os.makedirs(self.dir, exist_ok=True)
        self.sdir = short(self.dir)
        w = os.path.join(short(os.path.join(ROOT, '..', 'toolchains', 'watcom10a')), 'WATCOM')
        self.wcc = os.path.join(w, 'BINNT', 'WCC386.EXE')
        fl = os.path.splitext(src)[0] + '.flags'
        if os.path.exists(fl):
            flags = open(fl).read().strip()
        elif 'libmact' in os.path.abspath(src).lower():
            flags = '-d1 -5r -fp3 -fpi87 -oneatx -s'
        else:
            flags = '-d1 -5r -fp5 -fpi87 -oneatx -s'
        self.flags = flags.split()
        self.env = dict(os.environ, WATCOM=w,
                        INCLUDE=os.path.join(w, 'H') + ';' + short(os.path.dirname(os.path.abspath(src))),
                        PATH=os.path.join(w, 'BINNT') + ';' + os.environ.get('PATH', ''))
        self.obj = os.path.join(self.dir, self.mod + '.obj')

    def build(self, text):
        p = os.path.join(self.dir, self.mod + '.c')
        open(p, 'w', newline='\n', encoding='latin-1').write(text)
        if os.path.exists(self.obj):
            os.remove(self.obj)
        r = subprocess.run([self.wcc, '-zq'] + self.flags + ['-fo=%s\\%s.obj' % (self.sdir, self.mod),
                                                            self.mod + '.c'],
                           cwd=self.sdir, env=self.env, capture_output=True, text=True, timeout=60)
        if r.returncode or not os.path.exists(self.obj):
            return None, (r.stdout + r.stderr)[:400]
        return self.obj, ''


def scores(obj, mod, func):
    """(aligned score from try.py, compare.py-style byte count) for func."""
    want, got, mask = T.func_bytes(obj, mod, func)
    if len(want) > len(got) and len(want) - len(got) < 16 and not want[len(got):].strip(b'\0'):
        want = want[:len(got)]           # linker padding after the module's last function
    n = len(want)
    bad = sum(1 for i in range(n) if i not in mask and (i >= len(got) or got[i] != want[i]))
    bad += max(0, len(got) - n)
    if INSN:
        g = bytes(0x11 if k in mask else got[k] for k in range(len(got)))
        a, b = insns(want), insns(g)
        same = sum(x.size for x in difflib.SequenceMatcher(None, a, b, autojunk=False).get_matching_blocks())
        return 8 * (max(len(a), len(b)) - same) + min(bad, 7 + T.score(obj, mod, func) // 4), bad
    return T.score(obj, mod, func), bad


INSN = False


def insns(code):
    """Instruction list with stack displacements, branch targets and linked addresses masked (--insn)."""
    return [i.mnemonic if i.mnemonic[0] == 'j' or i.mnemonic == 'call' else
            i.mnemonic + ' ' + re.sub(r'(?<![\w])0x[0-9a-f]{5,8}\b|(?<=\[)0x[0-9a-f]+(?=\])', 'G',
                                      re.sub(r'\[esp[^\]]*\]', '[S]', i.op_str)) for i in CS.disasm(code, 0)]


def compare_counts(obj, mod):
    """Per-function byte counts as printed by compare.py."""
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        r = compare.compare(obj, mod)
    out = {}
    for l in buf.getvalue().splitlines():
        m = re.match(r'\s+(\w+)\s+[0-9A-F]{8}\s+[0-9A-F]+\s+(OK|DIFF (\d+) bytes)', l)
        if m:
            out[m.group(1).rstrip('_')] = int(m.group(3) or 0)
    return out, r['bad']


class _Det:
    """Deterministic stand-in for random.Random used by --simplify."""
    def shuffle(self, x):
        pass

    def random(self):
        return 0.9


def simplify(fdef, types, B, mod, func, splice, log, ref, iters=1500, seed=0):
    """Walk the candidate back towards the reference (original) function: an edit is kept
    when compare's byte count does not grow and the token distance to the reference
    shrinks. Deterministic clean-ups first (inline temps, drop dead temps and same-type
    casts, long -> int, split merged decls, p[i] for i[p]), then random mutations."""
    import difflib
    rtok = re.findall(r'\w+|\S', gen(ref))

    def dist(fd):
        t = re.findall(r'\w+|\S', gen(fd))
        sm = difflib.SequenceMatcher(None, rtok, t, autojunk=False)
        return len(rtok) + len(t) - 2 * sum(b.size for b in sm.get_matching_blocks())

    cache = {}

    def sc(fd):
        body = gen(fd)
        if body not in cache:
            obj, err = B.build(splice(fd))
            cache[body] = scores(obj, mod, func) if obj else None
        return cache[body]

    def dead_temps(f, c, only=None):
        reads = {}
        for n, p, nm in walk(f.body):
            if isinstance(n, c_ast.ID) and not (isinstance(p, c_ast.Assignment) and nm == 'lvalue'):
                reads[n.name] = reads.get(n.name, 0) + 1
        dead = [x for x in c.locals if x not in c.params and x not in c.addr and not reads.get(x)
                and x not in ref_locals and (only is None or x == only)]
        for x in dead:
            # a = (x = e)  ->  a = e ;  x = (a = e) / x = e;  ->  a = e / e (if pure: dropped)
            for n, p, nm in list(walk(f.body)):
                if isinstance(n, c_ast.Assignment) and n.op == '=' and isinstance(n.lvalue, c_ast.ID) \
                        and n.lvalue.name == x and p is not None:
                    if isinstance(p, c_ast.Compound):
                        if pure(n.rvalue, c):
                            p.block_items.remove(n)
                        else:
                            set_child(p, nm, n.rvalue)
                    else:
                        set_child(p, nm, n.rvalue)
                    return 'dead ' + x
            for cc in compounds(f):
                for d in list(cc.block_items or []):
                    if isinstance(d, c_ast.Decl) and d.name == x and d.init is None:
                        cc.block_items.remove(d)
                        return 'drop decl ' + x
        return None

    def fix_index(f, c):
        for n, p, nm in walk(f.body):
            if isinstance(n, c_ast.ArrayRef):
                t = c.typeof(n.name)
                if t is not None and c.types.is_int(t):
                    n.name, n.subscript = n.subscript, n.name
                    return 'i[p] -> p[i]'
        return None

    ref_locals = set(Ctx(ref, types).locals)
    cur = fdef
    cs, cd = sc(cur), dist(cur)
    log('simplify start: %s distance %d' % (cs, cd))

    def accept(cand, desc):
        nonlocal cur, cs, cd
        s = sc(cand)
        if s is None:
            return False
        d = dist(cand)
        if (s[1], s[0]) <= (cs[1], cs[0]) and d < cd:
            cur, cs, cd = cand, s, d
            log('  %s -> %s distance %d' % (desc, s, d))
            return True
        return False

    changed = True
    while changed:
        changed = False
        ctx = Ctx(cur, types)
        edits = [('index order', fix_index)]
        for name in ctx.locals:
            edits.append(('dead ' + name, lambda f, c, n=name: dead_temps(f, c, n)))
        for name in ctx.locals:
            edits.append(('inline ' + name, lambda f, c, n=name: m_temp_inline(f, c, _Det(), only=n)))
        ncast = sum(1 for n, _, _ in walk(cur.body) if isinstance(n, c_ast.Cast))
        for k in range(ncast):
            def uncast(f, c, k=k):
                n, p, nm = [x for x in walk(f.body) if isinstance(x[0], c_ast.Cast)][k]
                it = c.typeof(n.expr)
                if it is not None and typestr(it) == typestr(n.to_type.type):
                    set_child(p, nm, n.expr)
                    return 'uncast'
                return None
            edits.append(('uncast %d' % k, uncast))
        for name in ctx.locals:
            def unlong(f, c, n=name):
                for d, _, _ in walk(f.body):
                    if isinstance(d, c_ast.Decl) and d.name == n and isinstance(d.type, c_ast.TypeDecl) and \
                            isinstance(d.type.type, c_ast.IdentifierType) and 'long' in d.type.type.names:
                        d.type.type.names = ['int' if x == 'long' else x for x in d.type.type.names]
                        return 'unlong'
                return None
            edits.append(('int ' + name, unlong))

        def unmerge(f, c):
            done = False
            for cc in compounds(f):
                for k, d in enumerate(cc.block_items or []):
                    if isinstance(d, MDecl):
                        cc.block_items[k] = c_ast.Decl(d.name, d.quals, d.align, d.storage, d.funcspec,
                                                       d.type, d.init, d.bitsize)
                        done = True
            return 'unmerge' if done else None
        edits.append(('split decls', unmerge))
        for desc, fn in edits:
            cand = copy.deepcopy(cur)
            try:
                r = fn(cand, Ctx(cand, types))
            except (AttributeError, TypeError, IndexError, ValueError, KeyError):
                r = None
            if r and accept(cand, desc):
                changed = True
                break
    rng = random.Random(seed)
    for it in range(iters):
        cand = copy.deepcopy(cur)
        r = mutate(cand, Ctx(cand, types), rng)
        if r:
            accept(cand, r)
    obj, err = B.build(splice(cur))
    counts, total = compare_counts(obj, mod)
    open(os.path.join(B.dir, 'simple.c'), 'w', newline='\n', encoding='latin-1').write(splice(cur))
    open(os.path.join(B.dir, 'simple_func.c'), 'w', newline='\n').write(gen(cur))
    log('simplified: %s compare.py %s (module %d) distance %d\n%s' % (
        cs, counts.get(func), total, cd, gen(cur)))


# ---------------------------------------------------------------- main loop

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('src')
    ap.add_argument('func')
    ap.add_argument('--tag')
    ap.add_argument('--minutes', type=float, default=30)
    ap.add_argument('--seed', type=int)
    ap.add_argument('--eq', type=float, default=0.3, help='chance to accept an equal score')
    ap.add_argument('--worse', type=float, default=0.05, help='chance to accept a worse score')
    ap.add_argument('--slack', type=int, default=3, help='largest score increase a worse step may take')
    ap.add_argument('--restart', type=int, default=1000, help='iterations without progress before restart')
    ap.add_argument('--start', help='start from this full module text instead of src')
    ap.add_argument('--check', action='store_true', help='only check the round trip and exit')
    ap.add_argument('--simplify', action='store_true',
                    help='greedily undo temps/casts/long/merged decls while the byte count does not grow')
    ap.add_argument('--simplify-iters', type=int, default=1500)
    ap.add_argument('--sample', type=int, default=0, help='print every Nth candidate function')
    ap.add_argument('--insn', action='store_true',
                    help='score whole instructions with stack slots masked, so register/shape progress shows '
                         'even while the frame layout is off; needs capstone: '
                         'python -m pip install --target build/pylib capstone')
    ap.add_argument('--temp', type=float, default=0, help='accept worse steps with exp(-delta/TEMP) (annealing)')
    a = ap.parse_args()
    if a.insn:
        global INSN, CS
        sys.path.insert(0, os.path.join(ROOT, 'build', 'pylib'))
        import capstone
        INSN, CS = True, capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    src = a.src
    mod = os.path.splitext(os.path.basename(src))[0]
    tag = a.tag or '%s_%s' % (mod, a.func)
    seed = a.seed if a.seed is not None else int(time.time()) & 0xFFFF
    rng = random.Random(seed)
    text = open(a.start or src, 'rb').read().decode('latin-1').replace('\r\n', '\n')
    ast, fdef, (fs, fe), defines = parse_module(text, src, a.func)
    types = Types(ast, defines)
    B = Builder(src, tag)
    logf = open(os.path.join(B.dir, 'log.txt'), 'a')

    def log(s):
        print(s, flush=True)
        logf.write(s + '\n')
        logf.flush()

    def splice(fd):
        return text[:fs] + gen(fd) + text[fe:]

    obj, err = B.build(text)
    if not obj:
        raise SystemExit('original does not compile: ' + err)
    orig_s = scores(obj, mod, a.func)
    orig_counts, orig_total = compare_counts(obj, mod)
    obj, err = B.build(splice(fdef))
    if not obj:
        raise SystemExit('round trip does not compile: ' + err)
    base_s = scores(obj, mod, a.func)
    log('[%s] seed %d  original %s  round trip %s  (aligned, compare)' % (tag, seed, orig_s, base_s))
    if base_s != orig_s:
        log('WARNING: regenerated function scores differently from the original')
    if a.check:
        print(gen(fdef))
        return
    if a.simplify:
        rtext = open(src, 'rb').read().decode('latin-1').replace('\r\n', '\n')
        ref = parse_module(rtext, src, a.func)[1]
        simplify(fdef, types, B, mod, a.func, splice, log, ref, a.simplify_iters, seed)
        return
    base = fdef
    cur, cur_s = copy.deepcopy(base), base_s
    best_s = min(orig_s, base_s, key=lambda s: (s[1], s[0]))
    best_al = base_s[0]
    seen = {}
    t0 = time.time()
    it = stale = 0
    nfail = 0
    stats = {}
    while time.time() - t0 < a.minutes * 60:
        it += 1
        stale += 1
        if stale > a.restart:
            stale = 0
            cur, cur_s = copy.deepcopy(base), base_s
            if os.path.exists(os.path.join(B.dir, 'best_walk.pkl')) and rng.random() < 0.5:
                import pickle
                cur, cur_s = pickle.load(open(os.path.join(B.dir, 'best_walk.pkl'), 'rb'))
        cand = copy.deepcopy(cur)
        ctx = Ctx(cand, types)
        done = []
        for _ in range(rng.choice((1, 1, 1, 2, 2, 3))):
            r = mutate(cand, ctx, rng)
            if r:
                done.append(r)
                ctx = Ctx(cand, types)
        if not done:
            continue
        used = {n.name for n, _, _ in walk(cand.body) if isinstance(n, c_ast.ID)}
        for cc in compounds(cand):
            cc.block_items = [d for d in (cc.block_items or []) if not (
                isinstance(d, c_ast.Decl) and re.match(r't\d+$', d.name) and d.name not in used)]
        body = gen(cand)
        if a.sample and it % a.sample == 0:
            log('--- sample after %s\n%s' % (done, body))
        h = hashlib.md5(body.encode()).hexdigest()
        if h in seen:
            s = seen[h]
        else:
            obj, err = B.build(text[:fs] + body + text[fe:])
            if not obj:
                nfail += 1
                seen[h] = None
                if nfail <= 5:
                    log('compile error after %s: %s' % (done, err.strip()[:200]))
                continue
            s = seen[h] = scores(obj, mod, a.func)
        if s is None:
            continue
        for d in done:
            stats.setdefault(d.split(':')[0], [0, 0])[0] += 1
        if s[0] < cur_s[0] or (s[0] == cur_s[0] and rng.random() < a.eq) or \
                (cur_s[0] < s[0] <= cur_s[0] + a.slack and rng.random() < a.worse) or \
                (a.temp and rng.random() < math.exp(-max(0, s[0] - cur_s[0]) / a.temp)):
            if s[0] < cur_s[0]:
                stale = 0
            cur, cur_s = cand, s
        if s[0] < best_al:
            best_al = s[0]
            import pickle
            pickle.dump((cand, s), open(os.path.join(B.dir, 'best_walk.pkl'), 'wb'))
            if a.insn:
                open(os.path.join(B.dir, 'best_insn.c'), 'w', newline='\n', encoding='latin-1').write(
                    text[:fs] + body + text[fe:])
                log('[%s] it %d %.1fmin: insn score %d (compare %d) via %s' % (
                    tag, it, (time.time() - t0) / 60, s[0], s[1], ', '.join(done)))
        if (s[1], s[0]) < (best_s[1], best_s[0]):
            # re-check with compare.py proper
            obj, err = B.build(text[:fs] + body + text[fe:])
            counts, total = compare_counts(obj, mod)
            fc = counts.get(a.func)
            worse = [k for k in counts if k != a.func and counts[k] > orig_counts.get(k, 0)]
            if fc is not None and fc < best_s[1] and not worse:
                best_s = (s[0], fc)
                for d in done:
                    stats.setdefault(d.split(':')[0], [0, 0])[1] += 1
                open(os.path.join(B.dir, 'best.c'), 'w', newline='\n', encoding='latin-1').write(
                    text[:fs] + body + text[fe:])
                open(os.path.join(B.dir, 'best_func.c'), 'w', newline='\n').write(body)
                log('[%s] it %d %.1fmin: compare %d aligned %d (module %d) via %s' % (
                    tag, it, (time.time() - t0) / 60, fc, s[0], total, ', '.join(done)))
                if fc == 0:
                    log('[%s] MATCH' % tag)
                    break
            else:
                log('[%s] it %d: try.py says %s but compare.py says %s%s' % (
                    tag, it, s, fc, ' (regresses %s)' % worse if worse else ''))
        if it % 200 == 0:
            log('[%s] it %d %.1fmin cur %s best %s fails %d' % (
                tag, it, (time.time() - t0) / 60, cur_s, best_s, nfail))
    log('[%s] done: %d iterations, best compare %d; mutation stats (tried, improved): %s' % (
        tag, it, best_s[1], sorted(stats.items())))


if __name__ == '__main__':
    main()
