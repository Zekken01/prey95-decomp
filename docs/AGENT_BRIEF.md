# Brief for module workers

Goal: byte-matching C source for modules of PREY.EXE (3D Realms Prey DOS prototype, 1995-11-09),
built with Watcom C/C++ 10.0a. A module is done when `python -I tools/compare.py build/obj/<m>.obj`
prints `MATCH` (every function OK and the same total size).

Repo: `F:\fuck around\prey95-decomp`. Everything stays on F:. Read `README.md` first.

## Inputs per module
- `docs/functions.txt` – functions of each original `.c` in address order = source order, with
  the original source line range of each function (line table from the debug info).
- `docs/lines.txt` – full line table (`seg:offset line`), maps every statement to its source line.
- `docs/asm/<prey|mact>_<module>.s` – IDA disassembly of each function (target bytes).
- `docs/pseudo/<prey|mact>_<module>.c.txt` – Hex-Rays output; a draft only, types are guesses.
- `ida/prey95_symbols.py` – all globals (data too) with addresses; data is in object 3 (0x40000+).
  `orig/PREY.EXE` can be read to get initialised data / strings (LE obj3 = data pages, see
  `tools/compare.py:exe_image` for the page base; obj1 code starts at file offset datapages).

## Loop
```
pwsh -NoProfile -File tools/wcc.ps1 src/prey/<m>.c            # -> build/obj/<m>.obj
python -I tools/compare.py build/obj/<m>.obj -v                 # per-function diff
pwsh -NoProfile -File tools/dis.ps1 build/obj/<m>.obj           # our listing, compare to docs/asm
```
Default flags: game `-d1 -5r -fp5 -fpi87 -oneatx -s`; MACT library `-d1 -5r -fp3 -fpi87 -oneatx -s` (wcc.ps1 picks by path). If a module truly needs other flags, put them on one
line in `src/<dir>/<m>.flags` (only after evidence; say why in your report).

## Rules
- Write only your own files: `src/prey/<m>.c` or `src/libmact/<m>.c` (+ optional `<m>.flags`),
  and scratch under `build/scratch/<your-modules>/`. Do not edit `tools/`, `docs/` (other than
  nothing), `README.md`, other modules, and do not run `tools/status.py` or any git command.
  If a tool is wrong, work around it in your scratch dir and report the bug.
- Keep the original function order (statics included; statics show as `static` in
  functions.txt). Use the original names. Put types/struct definitions/externs you need at the
  top of your .c for now (headers get unified later); mark guessed names with `// guess`.
- Prototypes of functions from other modules must have the right argument/return types: they
  change the calling code (Watcom register convention: args in eax, edx, ebx, ecx; floats and
  overflow args on the stack, callee pops; `float` return in st0; struct return via hidden ptr in esi).
- Write plausible 1995 C, in the style of the 3D Realms MACT code (3-space indent, braces indented,
  `return( x );`). No inline asm unless the original clearly used `#pragma aux` (then say so).
- Watcom 10.0a hates paths with spaces: tools pass 8.3 names. Use `pwsh -NoProfile -File` from
  the repo root; Git-Bash path mangling breaks the Watcom tools.

## Known compiler behaviour (vector3.c)
- `-oe` inlining is on: small functions defined earlier in the same file get inlined
  (CrossProduct inlines 2x2Det, copying float args through stack temps).
- `-fp5` makes functions with branches + FPU spills use `push ebp; mov ebp,esp; ...; and esp,-8`.
- `vector3.c` reads `errno` right after `sqrt()` (`errno;` reproduces the call to __get_errno_ptr).
- Statement order and expression operand order change the x87 scheduling; try reordering
  operands, splitting/merging statements, temp variables, `float` vs `double` constants
  (`1.0` vs `1.0f` vs `1`), `int` vs `unsigned`, `char` vs `int` locals, `for` vs `while`,
  `if/else` arm order, and `register`-free locals declared in different orders.

## Data must match too (after code)
`python -I tools/compare_data.py build/obj/<m>.obj -v` compares the module's CONST (strings),
CONST2, _DATA and _BSS against the exe. Define the module's globals (names from
`ida/prey95_symbols.py`, object 3; C data names carry a leading `_` there, e.g. `__IVEC` = C `_IVEC`)
in the original order with the original initial values, so data sizes and bytes match. A module is
finished only when both compare.py and compare_data.py print MATCH.

## Report back (short)
Per module: MATCH or functions left + what differs, flags used, compiler tricks learned,
guessed struct layouts worth sharing, any tool bugs.
