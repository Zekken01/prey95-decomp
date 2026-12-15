# prey95-decomp

Decompilation of the 3D Realms **Prey DOS prototype, PREY.EXE dated 1995-11-09**
(Watcom C/C++32 10.0, DOS/4GW, LE executable, SHA-256 `5BBD71CC…7E45F77`).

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

## Status

- [x] Symbols, line table, IDA database, raw pseudocode
- [ ] Toolchain (Watcom 10.0 for matching, or Open Watcom 2.0 for functional)
- [ ] Data structures (BSP/WAD formats from `loader.c` + `DEMO4.BSP`)
- [ ] Module-by-module source reconstruction
