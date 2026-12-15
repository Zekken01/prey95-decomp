# prey95-decomp

Decompilation of the 3D Realms **Prey DOS prototype, PREY.EXE dated 1995-11-09**
(Watcom C/C++ 10.0a, DOS/4GW, LE executable, SHA-256 `5BBD71CC…7E45F77`).
Goal: a byte-matching decompilation that relinks to the identical PREY.EXE.

## Match status

Updated automatically by `tools/status.py` (also in `docs/STATUS.md`).

<!-- status:begin -->
Functions matching: 314 / 445. Modules fully matching (code + data): 5 / 30 (1.1% of code bytes).

| Module | Functions | Matching | Code bytes | Code | Data | State |
|---|---|---|---|---|---|---|
| prey/engine | 37 | 23 | 0x2860 | no | no | started |
| prey/clip | 15 | 13 | 0xE80 | no | no | started |
| prey/input | 2 | 1 | 0x750 | no | no | started |
| prey/loader | 20 | 11 | 0x1C20 | no | no | started |
| prey/surface | 12 | 7 | 0x860 | no | no | started |
| prey/texture | 10 | 6 | 0xC10 | no | no | started |
| prey/preymain | 6 | 5 | 0x3B0 | no | no | started |
| prey/span | 6 | 5 | 0x320 | no | no | started |
| prey/vector3 | 10 | 9 | 0x2C0 | no | yes | started |
| prey/cli | 7 | 6 | 0x280 | no | no | started |
| prey/cli_util | 45 | 41 | 0x1D10 | no | no | started |
| prey/actor | 30 | 0 | 0x17D0 | - | - | - |
| asm/raster | 3 | 3 | 0x160 | yes | yes | MATCH |
| libmact/clrmap | 11 | 0 | 0x8D7 | - | - | - |
| libmact/util_lib | 13 | 12 | 0x390 | no | no | started |
| libmact/vidmsdos | 14 | 13 | 0x2D0 | no | no | started |
| asm/precise | 2 | 2 | 0x3D | yes | yes | MATCH |
| libmact/wad | 26 | 18 | 0xCC2 | no | no | started |
| libmact/keyboard | 14 | 11 | 0x4C0 | no | no | started |
| libmact/file_lib | 23 | 18 | 0x7B0 | no | no | started |
| libmact/control | 39 | 31 | 0x1378 | no | no | started |
| libmact/lbmlib | 5 | 3 | 0x720 | no | no | started |
| libmact/tokenlib | 20 | 18 | 0x84A | no | no | started |
| libmact/zone | 21 | 15 | 0x7D0 | no | yes | started |
| libmact/timelib | 3 | 2 | 0x150 | no | no | started |
| libmact/time_dos | 3 | 3 | 0xE4 | yes | yes | MATCH |
| libmact/scriplib | 33 | 23 | 0xED9 | no | no | started |
| libmact/crc | 2 | 2 | 0x50 | yes | yes | MATCH |
| asm/joystick | 1 | 1 | 0x5F | yes | yes | MATCH |
| libmact/task_man | 12 | 12 | 0x493 | yes | no | started |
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
tools\wcc.ps1 src\prey\vector3.c ["-d1 -5r -fp5 -oneatx -s"]   # -> build\obj\vector3.obj
python -I tools\compare.py build\obj\vector3.obj -v             # per-function byte diff vs PREY.EXE
tools\dis.ps1 build\obj\vector3.obj                             # WDISASM listing
tools\sweep.ps1 src\prey\vector3.c                              # rank flag combinations
```

Current flags: `-d1 -5r -fp5 -oneatx -s`. Evidence: `-oe` inlining (CrossProduct inlines 2x2Det),
`-fp5` gives the `and esp,-8` frames, register calling convention (`-5r`).
`docs/asm/` has the IDA listing of every game/MACT function (`ida/dump_asm.py`).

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
