Run every script inside this folder.

**Part of the argument**
- `lem.py`, `lem2.py`: which above/below choices are closed by N19–N21 and by the one-middle theorem. Run `python3 lem2.py`.
- `embed.py`: finds the skeleton of N27 in each of the 246 remaining choices and writes `zones.txt`.
- `y5.cpp`, `y7.cpp`: cells of tilts. `g++ -O3 -march=native -w -o y5 y5.cpp`. Arguments: part, maximal depth, seconds per choice, smallest tilt (0), classes; only every second listed class is used by a part.
  - `./y7 0 18 30 0 CLASS` for 2, 5, 23, 25, 27, 43, 47; `./y7 0 30 400 0 65`; `./y5 0 27 60 0 CLASS` for the other ten.
  - They read `reps.txt`, `uncovered.txt`, `zones.txt`. "cells=2" must be 0 and "open cells" must be 0. A time limit can only leave cells open.
- `results.txt`: the logs of the 18 classes.

**Checks**
- `audit.py`: independent recount of the 57,600 patterns and 67 classes, and of the coverage.
- `skel.py`: the estimate and the constants of N27.
