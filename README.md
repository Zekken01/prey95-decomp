# prey95-decomp

Decompilation of the 3D Realms **Prey DOS prototype, PREY.EXE dated 1995-11-09**
(Watcom C/C++ 10.0a, DOS/4GW, LE executable, SHA-256 `5BBD71CC…7E45F77`).
Goal: a byte-matching decompilation that relinks to the identical PREY.EXE.

## Match status

Updated automatically by `tools/status.py` (also in `docs/STATUS.md`).

<!-- status:begin -->
Functions matching: 435 / 445. Modules fully matching (code + data): 23 / 30 (54.5% of code bytes).

| Module | Functions | Matching | Code bytes | Code | Data | State |
|---|---|---|---|---|---|---|
| prey/engine | 37 | 35 | 0x2860 | no | yes | started |
| prey/clip | 15 | 15 | 0xE80 | yes | yes | MATCH |
| prey/input | 2 | 2 | 0x750 | yes | yes | MATCH |
| prey/loader | 20 | 19 | 0x1C20 | no | yes | started |
| prey/surface | 12 | 9 | 0x860 | no | yes | started |
| prey/texture | 10 | 9 | 0xC10 | no | yes | started |
| prey/preymain | 6 | 6 | 0x3B0 | yes | yes | MATCH |
| prey/span | 6 | 6 | 0x320 | yes | yes | MATCH |
| prey/vector3 | 10 | 10 | 0x2C0 | yes | yes | MATCH |
| prey/cli | 7 | 7 | 0x280 | yes | yes | MATCH |
| prey/cli_util | 45 | 45 | 0x1D10 | yes | yes | MATCH |
| prey/actor | 30 | 29 | 0x17D0 | no | yes | started |
| asm/raster | 3 | 3 | 0x160 | yes | yes | MATCH |
| libmact/clrmap | 11 | 10 | 0x8D7 | no | yes | started |
| libmact/util_lib | 13 | 13 | 0x390 | yes | yes | MATCH |
| libmact/vidmsdos | 14 | 14 | 0x2D0 | yes | yes | MATCH |
| asm/precise | 2 | 2 | 0x3D | yes | yes | MATCH |
| libmact/wad | 26 | 26 | 0xCC2 | yes | yes | MATCH |
| libmact/keyboard | 14 | 14 | 0x4C0 | yes | yes | MATCH |
| libmact/file_lib | 23 | 23 | 0x7B0 | yes | yes | MATCH |
| libmact/control | 39 | 39 | 0x1378 | yes | yes | MATCH |
| libmact/lbmlib | 5 | 4 | 0x720 | no | yes | started |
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

Findings so far:
- `vector3.c` reads `errno` right after `sqrt()` (only module that does); VectorLength also has a
  frame that `if (...)` around it produces, not solved yet.
- Hard floats are passed on the stack, callee pops.

## Status

- [x] Symbols, line table, IDA database, raw pseudocode
- [x] Toolchain: Watcom 10.0a; build/compare scripts
- [ ] `vector3.c`: 6/10 functions match (VectorLength, Normalize, Decompose, RotateVAV left)
- [ ] Data structures (BSP/WAD formats from `loader.c` + `DEMO4.BSP`)
- [ ] Module-by-module source reconstruction

## Finishing: identical PREY.EXE

`python -I tools\link.py` relinks everything in the original module order; `python -I tools\exediff.py`
then reports per LE object and for the debug block. Once every function matches, objects 1-3 and the
fixup tables follow automatically. The trailing Watcom debug block (line numbers, `-d1`) also has to
match for a byte-identical file: every statement must sit on its original source line
(`docs/lines.txt` has the original line of each code address) and the module names must be the
original paths (`D:\SOURCE\PREY\*.c`, `P:\LIBMACT\*.c`), e.g. by compiling from a `subst`ed drive.

## Search tools

- `tools\mperm.py SRC FUNC --tag T --minutes M`: random semantics-preserving source mutations
  (decl order, temps, statement swaps, ...), scored per function; `--start best.c --simplify` walks a hit
  back towards the committed source. Most late matches came from it (local order + one temp).
- `tools\permute.py`: exhaustive/random local declaration orders.
- `tools\splicefn.py SRC FUNC NEW.c`: replace one function definition (keeps CRLF).
- Watcom stack slots (OW `bld/cg/c/temps.c`): sorted by size, FPU temps after others when esp is
  aligned, ties in reverse creation order; single-block temps can share slots.
- `python -I tools\tempdump.py SRC [FUNC ...] [--all] [--json F]`: runs a patched copy of the 10.0a
  compiler under a small ctypes debugger and prints, per function, the code generator's temp list:
  the register allocator's order (weighted use count per temp), the list before the stack-slot
  sort, and the sorted order with each temp's location. The first temp allocated gets the highest
  esp offset. Both sorts are Watcom's unstable ShellSort, so every temp in the list, including
  register-only and 1/2-byte ones, can change the final order. The slot sort is by size; the
  register-allocator sort is by weighted use count descending (loop depth scales the weight), then
  id descending. Declaration order only matters through ids.
