# Matching guide

How the modules of PREY.EXE were matched, and how to check a change to `src/`. Every function
matches now, so any edit there should leave `python -I tools/status.py` at 445 / 445 functions and
30 / 30 modules.

## Inputs per module

- `docs/functions.txt`: functions of each original `.c` in address order (= source order), with the
  original source line range of each one.
- `docs/lines.txt`: full line table (`object:offset line`), maps code to source lines.
- `docs/asm/<prey|mact>_<module>.s`: IDA disassembly of each function (the target bytes).
- `docs/pseudo/<prey|mact>_<module>.c.txt`: Hex-Rays output. A draft only; its types are guesses.
- `ida/prey95_symbols.py`: all globals with addresses. Data is in object 3 (`0x40000` and up).

## Loop

```
pwsh -NoProfile -File tools/wcc.ps1 src/prey/<m>.c            # -> build/obj/<m>.obj
python -I tools/compare.py build/obj/<m>.obj -v               # per-function code diff
python -I tools/compare_data.py build/obj/<m>.obj -v          # strings, initialised data, BSS size
pwsh -NoProfile -File tools/dis.ps1 build/obj/<m>.obj         # our listing, compare with docs/asm
python tools/lineasm.py FUNC                                  # original code with its line numbers
```

A module is done when `compare.py` and `compare_data.py` both print `MATCH`. `wcc.ps1` picks the
flags by path (see the README); a module that needs others has them in `src/<dir>/<m>.flags`
(only `control.c` does). Run the tools from the repo root with `pwsh`: Watcom 10.0a breaks on paths
with spaces, so the scripts pass 8.3 names, and Git Bash's path conversion breaks them again.

## Source rules

- Original function order, statics included, and original names. Guessed names are marked
  `// guess`; types and struct layouts are all reconstructed, since the debug info has none.
- Globals stand in the original order with the original initial values.
- 1995 3D Realms style: 3-space indent, indented braces, `return( x );`. No inline asm except the
  `#pragma aux` helpers the original used.
- Prototypes of functions in other modules need the right argument and return types, because they
  change the calling code.

## Compiler behaviour

- Register calling convention: arguments in eax, edx, ebx, ecx; floats and overflow arguments on the
  stack, callee pops; `float` returned in st0; structs returned through a hidden pointer in esi.
- `-oe` inlines small functions defined earlier in the same file (`CrossProduct` inlines `2x2Det`,
  copying float arguments through stack temps).
- `-fp5` gives functions with branches and FPU spills a `push ebp; mov ebp,esp; ...; and esp,-8` frame.
- `vector3.c` reads `errno` right after `sqrt()`; a bare `errno;` reproduces the call.
- Statement and operand order change the x87 scheduling. Useful changes: reorder operands, split or
  merge statements, add a temp, `1.0` / `1.0f` / `1`, `int` / `unsigned`, `char` / `int` locals,
  `for` / `while`, the order of `if` / `else` arms, and local declaration order.

Block splitting, register ties and stack slots: [compiler-notes.md](compiler-notes.md).
