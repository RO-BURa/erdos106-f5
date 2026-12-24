Earlier and longer routes, kept as a cross-check. The main proof does not use them. The documents refer to files by name; files that are not here are in the folder above.

**N30 with cells and boxes** (replaced by `LEMMAS_column.md`):

- `LEMMAS_order.md`, `LEMMAS_push.md`, `LEMMAS_wedge.md`, `LEMMAS_steep.md`, `LEMMAS_one_middle.md`: the lemmas N19–N26, N31, N32 and the theorem for exactly one middle square. The one-middle theorem gives N30, because its proof uses only the edges of N30.
- `box_check`, `one_middle_check`, `wedge_check`: programs and logs, exact fractions. Run `python3 pushexact.py` in `one_middle_check`, and `python3 boxes_exact.py` and `python3 constants_exact.py` in `box_check`.

**The route through 67 classes:**

- `size_certificates`: exact certificates for 27 classes, now N28.
- `order_check`: which above/below choices N19–N21 close; also the real layouts `lay0.txt`, `lay1.txt`, read by some tests.
- `skeleton_check`: 30,091 cells for 18 classes, now N29.
- `double_precision`: earlier double-precision versions of the programs in `../core_check` and `box_check`, written separately.
- `steep_programs`: 25,644 cells for steep lines and pushed squares, now N31 and N32.
- `skeleton_exact`, `LEMMAS_skeleton.md`: N29 with 1,091 cells and exact fractions, and N27 for tilts near the axes. Now a hand proof.
