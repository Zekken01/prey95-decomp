# Watcom 10.0a code generator notes

Found while matching the last functions. They hold for the flags this project uses.

- **Block split.** The instruction scheduler works on one block at a time, from the bottom up, and
  long blocks are split at a fixed count of internal instructions. That count is taken before dead
  code is removed, so deleted statements still move the split. One instruction too many or too few
  reorders everything around it.
  - `TexturePrep` needed a local copy, `poly = _currpoly;`, which removes some internal loads.
  - `BlockTextureSky` needed 13 to 17 more internal instructions than its visible code has.
    What the original had there (lines 379-393) is not known; `src/` uses dead assignments.
- **Registers.** Equal-priority temps are ordered by an unstable sort, so register choice inside
  loops depends on how many temps the function has, not on declaration order. One extra local
  variable can flip a swapped pair (`SkyTextureSpan`, `BlockTextureSky`).
- **Stack slots.** These depend on both the temp count and the declaration order. Settle the
  instructions first, then search declaration orders.
