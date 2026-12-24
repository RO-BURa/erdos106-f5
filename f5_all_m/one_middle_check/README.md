Compile with `g++ -O3 -march=native -w`. Argument 1 = seconds of sampling factor (use 1).

**Part of the proof** (padded double precision, dual vectors re-checked): `pushcell.cpp`, `steepall.cpp`, `steepcol.cpp`, `steepcol2.cpp`, `columnbox.cpp` (no argument).
In `pushcell` six "type -" cases print max 2.0000 and are not certified by the program. They are exactly the cases proved by hand in LEMMAS_one_middle.md, section 2(a).

**Tests only:** `one2.cpp` (arguments: seconds, 0, seed, part 0 or 1), `n28test.py`, `slope1test.py`.

`steepall` also prints eight cases "pusher A" that it does not close. They are replaced by the sharper `steepcol` and `steepcol2`.
