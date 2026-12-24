Programs for the one-middle theorem, N31 and N32. Run them inside this folder. Compile the C++ files with `g++ -O3 -march=native -w`.

**Part of the proof**
- `pushexact.py`: N32, 112 cells, exact fractions (SciPy only proposes multipliers). The log is `results.txt`.

The box checks of §4 and of N31 are in `../box_check`.

**Tests only**
- `claims.py`, `step1.py`, `attack.cpp`: N31.
- `pushrows.py`, and `shape.cpp` with `rowtest.py` (`./shape 1 150 > s1.txt`, then `python3 rowtest.py s1.txt`): rows of N32.
- `one2.cpp` (arguments: seconds, 0, seed, part 0 or 1), `n28test.py`, `slope1test.py`: §4 and the reduced systems.
