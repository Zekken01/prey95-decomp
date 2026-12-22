# Work in progress: natural form of the last function

This is closer to the original source than what `src/` holds, but compiles a few bytes too long,
which would shift every function after it. `src/` keeps a size-exact version until it matches.
Splice it in with `tools/splicefn.py`.

| Function | `src/` version | Natural form here |
|---|---|---|
| `BlockTextureSky` | 226 bytes, 62 instructions off | 27 instructions off, 4 bytes too long |

"Instructions off" ignores stack slots and linked addresses.

## What the exe's line table shows (`tools/lineasm.py`)

**BlockTextureSky** (lines 333-466): 374-378 deltas, 394/395 copy the corners, 397 `x = 0`,
399-403 start the edges, 406 `row = 0`, 408-419 the row loop, 429/434/451/456 step the corners.
- `row` is a `while` loop with `row++` as its last statement (a `for` increments too early).
- The exe has no back edge for the `x` and `y` loops, yet `x = 0` ends one scheduling block and
  `ul = u1` starts the next, and `x` stays in memory. A multi-pass `x` loop gives exactly that
  order, so the loop was probably cut short in a way that only folds late. Not found yet.

## Scheduler facts that helped elsewhere

- The instruction scheduler works on one block at a time, from the bottom up, and Watcom splits long
  blocks at a fixed instruction count. One internal instruction too many moves the split and
  reorders everything before the next call (`TexturePrep` needed `poly = _currpoly;`).
- Register choice inside loops depends on the number of temps in the function, not on the
  declaration order; stack slots depend on both (`SkyTextureSpan`).
