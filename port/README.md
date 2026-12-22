# SDL2 port for Windows and Linux (branch `port/sdl2`)

A native build (32-bit or 64-bit) of the decompiled Prey 1995-11-09 prototype for Windows and Linux,
running fullscreen (or in a window) through SDL2. The decompiled sources in `src/` are compiled
unchanged apart from a few `#ifdef PREY_PORT` blocks (pointer sizes for 64-bit, below, and two
`#include` paths in `file_lib.c`); everything DOS-specific is replaced by the files in this folder.
The matching Watcom build on `main` is not affected.

## Build on Windows

Needs Visual Studio 2022 (MSVC x86 and/or x64), CMake and the SDL2 VC development package
(`SDL2-devel-2.32.10-VC.zip` from github.com/libsdl-org/SDL), unpacked somewhere.

```
cmake -S port -B build-port\vs -G "Visual Studio 17 2022" -A Win32 -DSDL2_DIR=<SDL2-2.32.10>\cmake
cmake --build build-port\vs --config RelWithDebInfo
```

For 64-bit, configure another folder with `-A x64` (e.g. `build-port\vs64`). `run.ps1 -Arch x64`
builds and runs that one.

The exe and `SDL2.dll` land in `build-port\vs\RelWithDebInfo\`.

## Build on Linux

Needs GCC or Clang, CMake and the SDL2 development package (`libsdl2-dev` on Debian and Ubuntu,
`SDL2-devel` on Fedora, `sdl2` on Arch).

```
cmake -S port -B build-port/linux
cmake --build build-port/linux
```

`port/run.sh [game arguments]` builds, copies the game data from `orig/` next to the binary in
`build-port/run-linux` (`/tmp/prey95-run` when the checkout is on a Windows drive under WSL, where
loading is very slow) and starts it (`DEMO4` if no argument is given). `port/run.sh -32` makes a
32-bit x86 build, which needs `gcc-multilib` and a 32-bit SDL2. `SDL2_DIR` selects an SDL2 that is
not installed system-wide.

## Run

Put `prey95.exe` and `SDL2.dll` (on Linux just `prey95`) in a folder with the original game data (`MACT.WAD`,
`DEMO4.BSP`, `DEMO4.BIN`, `*.DMO`, `PREY.CFG`, `CLIP.DAT`) and run `prey95 DEMO4`
(the game adds `.bsp`). `port\run.ps1` does the build, copies everything into `build-port\run`
next to the data from `orig\`, and starts it.

It starts fullscreen at desktop resolution (the 320x200 picture kept at 4:3) with the mouse
captured; `-window` starts it in a 960x720 window, and **Alt+Enter** switches between the two.
The mouse turns the view; it is released when the window loses focus (Alt+Tab).

Controls are the prototype's own: arrow keys move/turn, **W** cycles wireframe / solid / textured,
**Tab** opens the console (`play mark`, `play mark2`, `play test` play the demos; `help` lists
commands), **Esc** or closing the window quits.

## What replaces what

| Original | Port |
|---|---|
| `vidmsdos.c` (VGA mode 13h, int 33h mouse) | `sdl_vid.c`: 320x200 8-bit buffer shown at 4:3, fullscreen or windowed; relative (captured) SDL mouse |
| `keyboard.c` (int 9 handler) | `sdl_kb.c`: the original key queue and ASCII tables, fed from SDL key events mapped to PC set-1 scan codes |
| `task_man.c` (PIT interrupt scheduler) | `sdl_timer.c`: one thread servicing tasks from the performance counter; `time_dos.c` runs unchanged on top |
| `raster.asm` (self-modifying span loops) | `raster_c.c` |
| `precise.asm`, `joystick.asm`, `#pragma aux` helpers | `watcom_aux.c` (x87 precision control, no joystick, exact `FixedMul`/`FixedDiv` rounding) |
| `dos.h`, `i86.h`, `conio.h`, `int386`, DPMI | `include/` stand-ins + `compat.c` |
| Clock, drives, crash report | `sys_win32.c`, `sys_posix.c` |

`compat.h` is force-included into every file: it renames MSVC's intrinsic `inp`/`outp`
(engine.c's `FILE *outp` keeps working), renames the game's `main` (the real one is in `compat.c`),
adds `F_OK`, and declares the two functions the sources call before defining them. Build flags mirror
Watcom: unsigned `char`, 1-byte packing (4-byte for `control.c`), x87 floating point on 32-bit x86.

On Linux it also covers what differs from DOS and Windows:

- `long` is 64 bits on 64-bit Linux but 32 in the game's structs and files, so it becomes `int` in the
  game sources, and `printf`/`scanf` calls go through wrappers that drop the `l` from `%ld` and `%lx`.
- File names are looked up ignoring case (the game opens `mact.wad`, the file is `MACT.WAD`), and `\`
  is accepted as a separator.
- Packing is set with a `#pragma` after the system headers, so those keep their own layout.

## 64-bit

The headers describe the same game objects (polygons, BSP nodes, the world) several times, each
naming only what its module uses and padding the rest with ints. On 64-bit a pointer grows to 8
bytes, so padding that stood in for a pointer is given as a pointer under `#ifdef PREY_PORT`
(`actor.h`, `engine.h`, `input.h`, `loader.h`, `preymain.h`); the colormap alignment in
`surface.c` uses `uintptr_t`. `python -I port\layout.py` dumps every struct with clang for x86
and x64 and reports any slot where two definitions disagree; it should print `0 mismatched slots`.
x86 code uses x87 (`/arch:IA32`, `-mfpmath=387`) so the precision switches work; x64 uses SSE, where they do nothing.

## Demo speed

A `.DMO` is one camera per rendered frame, and playback copies one per frame drawn with no
timing, so it runs as fast as the machine draws. `sdl_vid.c` measures each demo's recording
rate when it starts and paces playback to it. Keyboard turning is exactly 0.0401425739 rad per
100 Hz tic (twice that running), so turn angle per frame gives the tics per frame.
`python -I port\demofps.py orig\*.DMO` prints the same measurement: about 29 fps for `MARK`,
27 for `TEST` and 71 for `MARK2`.

## Debugging

- Crashes print a stack walk to stderr: with function names and lines on Windows (needs the `.pdb`),
  as `prey95(+offset)` on Linux, which `addr2line -fe prey95 <offset>` resolves.
- `PREY_SHOT=n` writes frame *n* to `shot.bmp`; with `PREY_SHOT_EXIT=1` the game then quits.
  On Windows `port\shot.ps1 -Frame n -Keys W,W` runs it, sends key presses and saves a 3x PNG.
- `PREY_FPS=1` prints the frame rate once a second.

## Not done yet

- Linux was tested on Ubuntu 24.04 under WSL (X11 window, 64-bit; the 32-bit build only headless),
  not on a Linux desktop or with SDL's Wayland driver.
- Joystick; mouse sensitivity is the DOS driver's 1 mickey per raw mouse count.
- Pixel comparison against the original under DOSBox.
- The original prints `goddamnit!` on stdout when its matrix round-trip check fails; that is the
  game's own debug output, not a port error.
