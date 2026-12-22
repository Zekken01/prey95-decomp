# slotsim: solve stack-slot layouts offline

Watcom 10.0a orders temps with two register-allocator sorts and one stack-slot sort. All three are
the same unstable shell sort, so equal keys end up in an order that depends on the declaration
order and on how many temps the function has. `slotsearch.c` replays the three sorts and searches
declaration orders for a wanted slot order, several hundred thousand per second.
It found the declaration order that made `InitPolygon` match.

    clang -O2 -o slotsearch slotsearch.c
    slotsearch INPUT SECONDS SEED        # SECONDS 0: just replay the input

1. Dump the real sort inputs: `python -I tools/tempdump.py FILE.c FUNC --json out.json`
   (`ra_all` = input of each register-allocator sort, `pre` = input of the slot sort).
2. Write INPUT: the counts `n_first n_extra_second n_extra_slot n_target n_user`, one row per temp
   (`id f1 key size off fd class key2 gone`), the wanted sequence of classes, then the row numbers
   of the variables that may trade places. `f1` is flag 0x100, `fd` flag 0x200, `key`/`key2` the
   conflict weights in the first and second sort (-1 = none), `gone` = absent from the second.
3. If no order reaches 0, the source has the wrong number of temps: change a form (an extra local,
   `1.0f` for `1.0`, a cast) and dump again.

Reordering can change which temps the allocator creates before the second sort, so check the
result by compiling and repeat from the new dump if it moved.
