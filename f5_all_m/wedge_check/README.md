Checks for LEMMAS_wedge.md. Compile the .cpp files with `g++ -O3`.

**Part of the proof** (padded double precision, not exact)
- `smallbox.py`: N25, T <= 1. 137 boxes.
- `mixT1.cpp`: N25, T >= 1. 1,873 boxes.
- `steepcell.cpp`: N26. 7,912 cells in eight cases.

**Tests only**
- `steps.py`: numerical claims in N23, and (G) on random points.
- `n24.py`: the two inequalities of N24 on a grid.
- `gmin.cpp`, `wedge3.cpp`, `wedge2.cpp`: searches; `wedge2` uses exact vertices and found maximum total 2.0000 in all line types.
