# prey95-decomp

Decompilation of the 3D Realms **Prey DOS prototype, PREY.EXE dated 1995-11-09**
(Watcom C/C++ 10.0a, DOS/4GW, LE executable, SHA-256 `5BBD71CC…7E45F77`).
Goal: a byte-matching decompilation that relinks to the identical PREY.EXE.

This branch, `port/sdl2`, adds a **native Windows and Linux port** of the decompiled game. The
matching decompilation itself lives on `main`.

## Windows and Linux port

Runs the prototype natively through SDL2, 32-bit or 64-bit, fullscreen or in a window. The game code
is the decompiled source; `port/` replaces the DOS parts (VGA, keyboard and timer interrupts, asm).
You need the original game files in `orig/`.

Windows (Visual Studio 2022, CMake, the SDL2 VC development package):

```
cmake -S port -B build-port\vs64 -A x64 -DSDL2_DIR=<SDL2-2.32.10>\cmake
port\run.ps1 -Arch x64 -GameArgs DEMO4
```

Linux (GCC or Clang, CMake, `libsdl2-dev`):

```
port/run.sh
```

Arrow keys move, the mouse turns, **W** switches between wireframe, solid and textured, **Tab** opens
the console (`play mark` plays a demo), **Alt+Enter** toggles fullscreen, **Esc** quits. 32-bit builds,
how the port works and what is missing: [port/README.md](port/README.md).

## Match status

Updated automatically by `tools/status.py` (also in `docs/STATUS.md`).

<!-- status:begin -->
Functions matching: 445 / 445. Modules fully matching (code + data): 30 / 30 (100.0% of code bytes).

| Module | Functions | Matching | Code bytes | Code | Data | State |
|---|---|---|---|---|---|---|
| prey/engine | 37 | 37 | 0x2860 | yes | yes | MATCH |
| prey/clip | 15 | 15 | 0xE80 | yes | yes | MATCH |
| prey/input | 2 | 2 | 0x750 | yes | yes | MATCH |
| prey/loader | 20 | 20 | 0x1C20 | yes | yes | MATCH |
| prey/surface | 12 | 12 | 0x860 | yes | yes | MATCH |
| prey/texture | 10 | 10 | 0xC10 | yes | yes | MATCH |
| prey/preymain | 6 | 6 | 0x3B0 | yes | yes | MATCH |
| prey/span | 6 | 6 | 0x320 | yes | yes | MATCH |
| prey/vector3 | 10 | 10 | 0x2C0 | yes | yes | MATCH |
| prey/cli | 7 | 7 | 0x280 | yes | yes | MATCH |
| prey/cli_util | 45 | 45 | 0x1D10 | yes | yes | MATCH |
| prey/actor | 30 | 30 | 0x17D0 | yes | yes | MATCH |
| asm/raster | 3 | 3 | 0x160 | yes | yes | MATCH |
| libmact/clrmap | 11 | 11 | 0x8D7 | yes | yes | MATCH |
| libmact/util_lib | 13 | 13 | 0x390 | yes | yes | MATCH |
| libmact/vidmsdos | 14 | 14 | 0x2D0 | yes | yes | MATCH |
| asm/precise | 2 | 2 | 0x3D | yes | yes | MATCH |
| libmact/wad | 26 | 26 | 0xCC2 | yes | yes | MATCH |
| libmact/keyboard | 14 | 14 | 0x4C0 | yes | yes | MATCH |
| libmact/file_lib | 23 | 23 | 0x7B0 | yes | yes | MATCH |
| libmact/control | 39 | 39 | 0x1378 | yes | yes | MATCH |
| libmact/lbmlib | 5 | 5 | 0x720 | yes | yes | MATCH |
| libmact/tokenlib | 20 | 20 | 0x84A | yes | yes | MATCH |
| libmact/zone | 21 | 21 | 0x7D0 | yes | yes | MATCH |
| libmact/timelib | 3 | 3 | 0x150 | yes | yes | MATCH |
| libmact/time_dos | 3 | 3 | 0xE4 | yes | yes | MATCH |
| libmact/scriplib | 33 | 33 | 0xED9 | yes | yes | MATCH |
| libmact/crc | 2 | 2 | 0x50 | yes | yes | MATCH |
| asm/joystick | 1 | 1 | 0x5F | yes | yes | MATCH |
| libmact/task_man | 12 | 12 | 0x493 | yes | yes | MATCH |
<!-- status:end -->

## Layout

| Path | What |
|---|---|
| `orig/` | Original release: `PREY.EXE`, `DOS4GW.EXE`, `DEMO4.BSP/.BIN`, `MACT.WAD`, `*.DMO`, `PREY.CFG`, `CLIP.DAT` (not committed) |
| `tools/watcom_dbg.py` | Parser for the Watcom v3 debug block (modules, globals, address map, line numbers) |
| `tools/gen_ida_script.py` | Writes `ida/prey95_symbols.py` from the debug block |
| `ida/batch.py` | Headless IDA pass: applies symbols, dumps Hex-Rays pseudocode to `docs/pseudo/` |
| `docs/functions.txt` | Every function: source line range, address, size, per original `.c` file |
| `docs/lines.txt` | Full line-number table (`object:offset line`) |
| `docs/pseudo/` | Raw Hex-Rays output per original module (starting point, not source) |
| `src/prey/`, `src/libmact/` | Reconstructed source, one file per original module |
| `port/` | SDL2 port for Windows and Linux (this branch only) |

## What the binary gives us

- Debug info is `-d1`: names of all 1045 globals (688 functions), the module each came from,
  and line numbers. No types, no locals.
- Game code: `D:\SOURCE\PREY\` 12 modules, 200 functions, ~45 KB.
- MACT library: `P:\LIBMACT\` 16 modules, 239 functions, ~27 KB.
- Hand-written asm: `raster.asm`, `precise.asm`, `joystick.asm`.
- Rest is the Watcom C runtime (not decompiled).
- LE objects: code `0x10000`, obj2 `0x30000`, data `0x40000` (IDA loads at these bases).

## Regenerate

```
python -I tools/gen_ida_script.py orig/PREY.EXE ida/prey95_symbols.py
python -I tools/watcom_dbg.py orig/PREY.EXE funcs > docs/functions.txt
python -I tools/watcom_dbg.py orig/PREY.EXE lines > docs/lines.txt
copy orig\PREY.EXE ida\PREY.EXE
"C:\Program Files\IDA Professional 9.3\idat.exe" -A -c -S"ida\batch.py" -Lida\batch.log ida\PREY.EXE
```

## Matching toolchain

Watcom C/C++ 10.0a, extracted from the CD ISO to `..\toolchains\watcom10a\WATCOM` (runs natively on
Windows via `BINNT`). It mangles paths with spaces, so the scripts pass 8.3 short names.

```
tools\wcc.ps1 src\prey\vector3.c ["-d1 -5r -fp5 -fpi87 -oneatx -s"]   # -> build\obj\vector3.obj
python -I tools\compare.py build\obj\vector3.obj -v             # per-function byte diff vs PREY.EXE
tools\dis.ps1 build\obj\vector3.obj                             # WDISASM listing
tools\sweep.ps1 src\prey\vector3.c                              # rank flag combinations
```

Flags: game modules `-d1 -5r -fp5 -fpi87 -oneatx -s`; the MACT library was built separately with `-fp3` (`-d1 -5r -fp3 -fpi87 -oneatx -s`; control.c also `-zp4`). Evidence: `-oe` inlining (CrossProduct inlines 2x2Det),
`-fp5` gives the `and esp,-8` frames, register calling convention (`-5r`).
`docs/asm/` has the IDA listing of every game/MACT function (`ida/dump_asm.py`).

The Watcom 10.0 "Limited Availability" beta (1994-03-16) was also tried (`$env:PREY_WATCOM='watcom10beta'`
makes `wcc.ps1` use `..\toolchains\watcom10beta`): it is worse on every module, so the original is 10.0a.
Also ruled out the same way (`tools\cmpdirs.py build\obj build\obj_<tc>` lists functions another build gets closer):
9.5b (+ patches A/B), 10.0b (10.0a + `c_b.zip` via `tools\bpatch.py`; worse on `KB_Isr`/`TS_ServiceSchedule`), 10.5, 10.6.
None matches any of the remaining functions.
Its install packs are WPACK archives; `tools\wunpack.py OUTDIR PACK [PACK.2]` unpacks them (port of
Open Watcom's decoder plus the 1994 `qsort` from `WPACK.EXE`, whose tie order the code tables depend on).

Findings:
- `vector3.c` reads `errno` right after `sqrt()` (the only module that does).
- Hard floats are passed on the stack, callee pops.
- `raster.asm`, `precise.asm` and `joystick.asm` assemble with WASM to the original bytes.
- 121 of the 122 C runtime modules in PREY.EXE are identical to the 10.0a library; `cstrt386` is
  split across two code segments and only partly checked.

## Status

- [x] Symbols, line table, IDA database, raw pseudocode
- [x] Toolchain: Watcom 10.0a; build/compare scripts
- [x] Every module reconstructed as C (or asm); every module's data matches
- [x] All 445 functions byte-identical
- [x] Full relink in the original module order (`tools\link.py`, `tools\exediff.py`)
- [ ] Line numbers: 5416 of 5561 statements sit on their original source line (`tools\linecheck.py`)
- [ ] Build from the original source paths, then a byte-identical PREY.EXE

What worked for the last ten matches:
- `tools\lineasm.py FUNC` prints the original line numbers beside the code. They show which
  statements stood on their own line, what was a macro, and even statements the compiler dropped.
- `tools\slotsim` replays the compiler's temp sorts to solve stack-slot swaps without compiling.
- Counting internal instructions: see [docs/compiler-notes.md](docs/compiler-notes.md).

`BlockTextureSky` matches with 13 dead assignments that stand in for unknown original statements
(lines 379-393). The compiler deletes them, but the count decides where it splits the block.

## Finishing: identical PREY.EXE

`python -I tools\link.py` relinks everything in the original module order; `python -I tools\exediff.py`
then reports per LE object and for the debug block. With all 445 functions matching, object 1 (code)
links at the original size, but 68,214 bytes of the file still differ: 1,527 in object 1, 22 in
object 2, 1,179 in object 3 (data, 0x50 bytes smaller in memory than the original; cause not traced
yet), 21,060 in the headers and 44,426 in the debug block. The trailing Watcom debug block (line numbers, `-d1`) also has to
match for a byte-identical file: every statement must sit on its original source line
(`docs/lines.txt` has the original line of each code address) and the module names must be the
original paths (`D:\SOURCE\PREY\*.c`, `P:\LIBMACT\*.c`), e.g. by compiling from a `subst`ed drive.

## Search tools

- `tools\mperm.py SRC FUNC --tag T --minutes M`: random semantics-preserving source mutations
  (decl order, temps, statement swaps, ...), scored per function; `--start best.c --simplify` walks a hit
  back towards the committed source. Most late matches came from it (local order + one temp).
- `tools\permute.py`: exhaustive/random local declaration orders.
- `tools\splicefn.py SRC FUNC NEW.c`: replace one function definition (keeps CRLF).
- `tools\try.py SRC FUNC VARIANTS.txt`: compile source variants (`old` / `@@` / `new`, blocks split
  by `%%`, pairs chained with `&&`) and print each one's byte diff. Each run builds in its own folder.
- Watcom stack slots (OW `bld/cg/c/temps.c`, matches 10.0a): single-block temps can share slots;
  the order is set by the two sorts described under `tempdump.py` below.
- `python -I tools\tempdump.py SRC [FUNC ...] [--all] [--json F]`: runs a patched copy of the 10.0a
  compiler under a small ctypes debugger and prints, per function, the code generator's temp list:
  the register allocator's order (weighted use count per temp), the list before the stack-slot
  sort, and the sorted order with each temp's location. The first temp allocated gets the highest
  esp offset. Both sorts are Watcom's unstable ShellSort, so every temp in the list, including
  register-only and 1/2-byte ones, can change the final order. The slot sort is by size; the
  register-allocator sort is by weighted use count descending (loop depth scales the weight), then
  id descending. Declaration order only matters through ids.
