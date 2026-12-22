# Work in progress: natural forms of the last large functions

These are closer to the original source than what `src/` holds, but compile a few bytes too long,
which would shift every function after them. `src/` keeps size-exact versions until these match.
Splice one in with `tools/splicefn.py`.

| Function | `src/` version | Natural form here |
|---|---|---|
| `TexturePrep` | 258 bytes, 47 instructions off | 22 instructions off, 8 bytes too long |
| `BlockTextureSky` | 226 bytes, 62 instructions off | 27 instructions off, 4 bytes too long |

"Instructions off" ignores stack slots and linked addresses.

## What the exe's line table shows (`tools/lineasm.py`)

**TexturePrep** (lines 75-156): line 105 subtracts the origins, 106-108 transform one vector each
(so a macro), 110 is the cross product, 125-133 the cross terms, 136/137 copy `dwdx`/`dwdy`, 139
is `_fixed_dwdx`, 141-147 scale, 149-151 apply the offsets, 153-155 are the steps.
- Everything up to the third transform and everything after `VECTOR3_CrossProduct` already matches,
  except 4 instructions: the exe copies `normal.x`/`normal.y` through `eax`, ours through `ebp`.
  That choice is a register-allocator tie; adding a temp flips it.
- Open: 18 instructions of x87 scheduling around the `v` transform. A call ends a scheduling
  block, so only lines 101-110 affect them.

**BlockTextureSky** (lines 333-466): 374-378 deltas, 394/395 copy the corners, 397 `x = 0`,
399-403 start the edges, 406 `row = 0`, 408-419 the row loop, 429/434/451/456 step the corners.
- `row` is a `while` loop with `row++` as its last statement (a `for` increments too early).
- The exe has no back edge for the `x` and `y` loops, yet `x = 0` ends one scheduling block and
  `ul = u1` starts the next, and `x` stays in memory. A multi-pass `x` loop gives exactly that
  order, so the loop was probably cut short in a way that only folds late. Not found yet.
