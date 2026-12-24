# Five shapes are enough: N30 and the covering lemma

Prepared by AI Assistant, 2026-12-24. The covering lemma is a hand proof, also checked by a program. N30 collects results of other files. No outside review.

Used: S3–S6 (`LEMMAS_schedule.md`), N12–N14 and N18 (`F5_REDUCTION.md`), N20 (`LEMMAS_order.md`), the wedge theorem and the one-middle theorem.

With this file the list of 67 classes is no longer needed.

## N30

**N30.** Let A → P → B and D → E be edges on one axis, and A → D, B → E, P → D edges on the other axis. Then total ≤ 2. The same holds for all images under the symmetries of the square, in particular with P → E instead of P → D.

*Proof.* Let the first axis be x. Assume total > 2, so S3 and S4 exclude their graphs. The pair P, E also has an edge:

- *E → P on x:* D → E → P → B is a path of four squares, against S4.
- *E → P on y:* E → P → D and A → P → B use disjoint pairs, against S3.
- *P → E on y:* this is **kind I** of `LEMMAS_one_middle.md`.
- *P → E on x, E above P:* this is **kind II**.
- *P → E on x, E below P, B below P:* total ≤ 2 by N20 with the right neighbours B, E and the y-edge P → D.
- *P → E on x, E below P, B above P:* impossible. Let v be the height of the right vertex of P, and for a square q let Y_q, W_q be the bottom and the width of its box. N18 gives Y_E + e ≤ v ≤ Y_B + W_B − b, and B → E gives Y_B + b ≤ Y_E + W_E − e. Since W_q − q < q, this is a contradiction.

In kinds I and II the one-middle theorem applies. Its proof uses these edges only. Two points of N17, which it quotes, were stated with more:

- The edge A → B is not needed. The path gives a + X_A ≤ x0 + p(u − 1) and b + X_B ≤ x1 + p(u − 1), so a + b + X_A + X_B ≤ 1 − p(2 − u) < 1.
- "P is the only middle square" is used only to get the edges from S6. ∎

## The covering lemma

**Covering lemma.** Give every pair of five squares one axis and one direction, so that both graphs are acyclic. Then the graphs contain the shape of S3, S4, N28, N29 or N30.

*Proof.* Assume there is no shape of S3 or S4. Then S5 holds; its proof uses only these two facts. Labels are as there. L and R mean "no incoming x-edge" and "no outgoing x-edge", B and T the same on y, and M means middle. We use three rules.

- Two squares that share the label L, or R, are joined on y. Two that share B, or T, are joined on x.
- An x-edge goes from L to M or R, and from M to R. The same holds on y.
- Squares that are not middle on any axis have different corner labels.

By S2 there is a middle square. By S5 there are, up to exchanging the axes, four cases.

**1. One middle square.** S6 gives the edges of N30: LB → P → RB, LT → RT, LB → LT, RB → RT, and P → LT or P → RT.

**2. Two middle squares on the same axis,** P = MB and Q = MT with P → Q on y. The other three have different corner labels. By reflections let LB be the missing one. LT is the only L, so LT → P and LT → Q. The rules give P → RB, Q → RT on x and RB → RT on y. This is N29.

**3. One middle square on each axis,** P = MB and Q = LM. One corner label is missing. The exchange of the axes swaps P with Q and LT with RB.

- *RT missing.* By the exchange let P → Q on y. Then LT ← Q ← P and LT ← Q ← LB on y, and LB → P → RB on x: N28.
- *LT missing (RB missing is the exchange).* Here LB → P → RB on x and LB → Q → RT on y. If P → Q on y: RT ← Q ← P, RT ← Q ← LB, with the path LB → P → RB: N28. If Q → P on x: RB ← P ← Q, RB ← P ← LB, with the path LB → Q → RT: N28.
- *LB missing.* By the exchange let P → Q on y. Then LT is the only possible predecessor of P, so LT → P → RB on x. Also Q → LT on y, LT → RT on x and RB → RT on y.
  - If Q → RT or Q → RB on x: N30 with the axes exchanged. The path is P → Q → LT, the partners are P → RB and LT → RT, and RB → RT.
  - If not, then Q → RT and RB → Q on y. So P → Q → RT and RB → Q → LT, which is S3.

**4. Three middle squares.** Let P = MB, P′ = MT with P → P′ on y, and Q = LM. The other two squares have corner labels, and one of them is an R. By the reflection of y three label sets are left.

- *RB, RT.* Q is the only L, so Q → P → RB, Q → P′ → RT and RB → RT: N29.
- *LT, RT.* P is the only other B, so P → Q → LT on y. RT is the only R and LT → P, LT → P′ on x. If Q → P′ on x: RT ← P′ ← LT and RT ← P′ ← Q on x, and P → Q → LT on y: N28. If Q → P′ on y: P → Q → LT and P → Q → P′ on y, and LT → P′ → RT on x: N28.
- *LT, RB.* Here P → RB, P′ → RB and LT → P′ on x, and Q → LT on y. If Q → P on x: RB ← P ← Q, RB ← P′ ← LT on x, and P → P′, Q → LT on y: N29. If P → Q on y, the two arguments of the last item apply with RB in place of RT: N28. ∎

**Check.** `core_check/four_shapes.py` goes through all 4¹⁰ graphs without using any list. Of the 553,968 acyclic ones, 484,608 contain S4, 17,520 of the others contain S3, and the remaining 51,840 split into 19,200 with N28, 15,360 with N29 and 17,280 with N30. None is left over.
