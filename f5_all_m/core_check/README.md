Programs for N28 and N29 (`LEMMAS_core.md`). Run them inside this folder.

- `python3 k_exact.py`: the constants in the proof of N28, with exact fractions.
- `python3 run.py`: N29. Cells of tilts for the bare skeleton, 16 above/below choices, about half a minute. Every line must show "cells=2 0" and "open cells 0". The log is `results.txt`. The arithmetic is padded double precision, not exact.
- `python3 shapes.py`: which of the 67 classes contain the two shapes.
- `python3 laygen.py`, then `g++ -O2 -w -o laycheck laycheck.cpp` and `cd run/0 && ../../laycheck ../../skellay.txt`: compares the rows of N29 with real layouts (run `run.py` first).
