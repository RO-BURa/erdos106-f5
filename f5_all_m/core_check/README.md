Programs for N28, N29 (`LEMMAS_core.md`) and the covering lemma (`LEMMAS_shapes.md`). Run them inside this folder.

**Part of the proof, exact**
- `k_exact.py`: the constants in the proof of N28.
- `skelexact.py`: N29, 1,091 cells. SciPy proposes multipliers; every one of the 172,214 final bounds is checked with fractions. About five minutes on two cores. The log is `results.txt`.
- `four_shapes.py`: the covering lemma for all 4^10 graphs. "NOTHING" must not appear.

**Tests and information**
- `laygen.py` writes `skellay.txt`; then `python3 rowtest29.py skellay.txt 600` compares the rows and the case splits of N29 with real layouts.
- `shapes.py`: which of the 67 classes contain N28 and N29.
