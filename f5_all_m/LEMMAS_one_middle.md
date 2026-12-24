# Exactly one middle square: total ≤ 2

Prepared by AI Assistant, 2026-12-24. Hand proofs with computer-assisted steps (padded double precision, not exact). No outside review. **f(5) ≤ 2 is not proved here:** classes with two or three middle squares are still open.

Used: N6 (`LEMMAS_push.md`), N12–N14, N17, N18 (`F5_REDUCTION.md`), N19–N21 (`LEMMAS_order.md`), the wedge theorem (`LEMMAS_wedge.md`), the Corner Lemma.

## Theorem

**If a layout has exactly one middle square, then total ≤ 2.**

Assume total = 2 + ε, ε > 0. Then every three sides sum to more than 1. By N17, after a symmetry, A → P → B is the path on the x-axis, A, B, D, E have labels LB, RB, LT, RT, and A → D, B → E (y), D → E (x) are edges. N19 and N20 leave, in every open class, the four choices "A above or below P, B above or below P" and two kinds:

- **kind I:** P → D and P → E on the y-axis (classes 28, 30, 63);
- **kind II:** P → D on the y-axis, and E is a right neighbour of P and lies above it (classes 9, 12, 56; class 32 is the mirror image).

A and B above: wedge theorem. The other choices follow.

## 1. Notation

m = 1 is the side of P, and U is the side of the big square. X0, X1, Y, Y1 are P's gaps, q = u − 1, α = a − X0 and β = b − X1 are the overlaps, in (0, q], and L = U − d − e. As in the wedge, ε = α + β − q − L, so α, β > L and L < q. Also q = c − (1 − s) ≤ c and q ≤ s.

If B is below P, L1 gives b ≤ Y + s − βT, so

  X1 ≤ Y + s − β(1 + T). (1)

## 2. D and E are never pushed sideways

Suppose D is blocked. By N17 it lies to the right of P's upper left edge, δ = d − Y1 ∈ (0, q], and

  L ≥ X0 + c + δT − η, (2)

where η is the error of the pair D, E on the x-axis. If η ≤ 0, then L ≥ c ≥ q, a contradiction. So η > 0.

**(a) Line leaning to the wall, slope ≤ 1, B below P.** Here η ≤ (d − e + X_top)⁺, with X_top the gap above D's box. P → D gives U ≥ 1 + d + X_top + Y, so η ≤ d − 1 + L − Y.

- *Kind I.* From (1), X0 = U − u − X1 ≥ Y1 − s + β(1 + T) = d − δ − s + β(1 + T). With (2): L ≥ (1 − s) + c + βT + (β − L) + δ(T − 1). If T ≥ 1, the right side exceeds L, because βT ≥ β > L. If T < 1, use δ ≤ q ≤ c: the right side is at least (1 − s) + cT = 1. Both are impossible.
- *Kind II.* Let γ = e − X1 ∈ (0, q]. Then δ + γ = u + Y − L − X1 ≥ c + β(1 + T) − L, and X0 = d + L + γ − u. With (2): L ≥ (1 − s) + γ + δT. If T ≥ 1 this is at least c + βT > L. If T < 1 it is at least (1 − s) + cT = 1. Both are impossible.

The mirror image covers "E pushed to the left, A below P" in kind I.

**(b) All other cases** (lines leaning away from the wall; A below and B above; slopes ≥ 1). `pushcell.cpp` and `steepall.cpp` prove total < 2 for all tilts of P, the pushed square and its partner: 12 cases with 3,192 cells and 72 cases with 7,612 cells. For lines leaning away they use only the weak consequence dω ≤ X_E + κ_E of η > 0, which holds for every slope.

So D and E are free (in kind II, E is free by N14).

**Both A and B below P.** Then all four squares are free, and the Corner Lemma gives total ≤ 2.

## 3. Kind II, A above and B below

D is free, so d ≤ Y1, or d ≤ X0, or d(1 + T) ≤ U − Y − c + X0·T. Here e = X1 + γ with γ ≤ q.

- d ≤ Y1: U = d + e + L gives X1 ≥ u + Y − L − γ. With (1), γ ≥ c + β(1 + T) − L > c ≥ q.
- d ≤ X0: X0 = d + L + γ − u gives γ ≥ u − L > 1 > q.
- the third bound: with (1) it becomes (γ − β + L)(1 + T) ≥ c − s + uT = 1/c, so γ ≥ 1/u. But u(u − 1) ≤ √2(√2 − 1) < 1, so q < 1/u.

All three contradict γ ≤ q.

## 4. One neighbour above, one below: the pair error of the upper one

What is left is kind I with A above and B below, and kind II with A below and B above. The mirror image of the second has the same shape: A above, B below, P → E on the y-axis, only D is now a left neighbour of P above it and satisfies the third bound of §3. Let η be the error of the pair A, D.

If η ≤ 0, then A is pushed and B, D, E are free: total ≤ 2 by N6. So η > 0. P → E and L1 for B give

  W := U − b − e ≥ 1 − s + βT.

Adding the columns gives, with j = (1 − s)/c and α + β > q + L,

  η > Y + (c − s) + (α + β)T ≥ j + LT. (3)

**Line leaning to the wall, slope ≤ 1.** Here η ≤ a − d + X_A, with a − d ≤ L (from a + e ≤ U) and X_A ≤ q − α. So η < β ≤ q.

- *T ≤ 1.* (3) gives β > (c − s) + (α + β)T, so β(1 − T) > c − s. But q(1 − T) = (c − 1 + s)(1 − T) ≤ c(1 − T) = c − s, a contradiction.
- *T > 1.* E is free. Let γ = e − X1. The row equation gives e − b = (a − d) + 1 − (α + β − q) − L, and by (3) a − d ≥ η − X_A > j + LT − q + α. So γ = e − b + β > 1 + j + L(T − 1) > 1. In particular e > X1. If e ≤ Y1, then W ≥ c + βT. If e satisfies its edge bound
  e + γ/T ≤ U − Y − s, then W ≥ βT + γ/T ≥ βT + c/s. In both cases W ≥ βT + c. Since qT = j − c + s,

  η ≥ Y + αT + W − (1 − c) > qT + c − (1 − c) = j + s + c − 1 > q,

  a contradiction.

**Slope ≥ 1.** η > 0 means d(1 + φ_D) < a cos θ_A + X_A, and the line runs along an edge of A or of D, so one of the two tilts is at least 45°. `steepcol.cpp` and `steepcol2.cpp` prove total < 2 for the two shapes: 3,750 and 3,178 cells.

**Line leaning away from the wall.** Let p = dφ_D. As in N23, m + d(1 + φ_D) ≤ U gives a > W + p, and with N18 for A

  aΩ + R < τ(X_D + κ_D), R ≥ j + LT + p, a·f ≥ c − s + βT, κ_D ≤ d/(2√2), κ_D² ≤ K·p·d, d < a + 1.

It suffices to refute this in the form (S), (M) of N25. The three ways in which D is free give:

- *d ≤ Y1:* a > q + W + Y. E is free too. e ≤ X1 is impossible, as it gives c + β(1 + T) ≤ L. If e ≤ Y1, W ≥ c + βT. If e satisfies its edge bound, W ≥ β(1 + T) + c²/s.
- *d ≤ X0:* d < a and d ≥ 1 − L.
- *the edge bound:* d ≤ a(1 + 1/T) − j/T − L, and d ≥ 1 − L, so a ≥ 1/u.

With L ≤ q/u (from N21a) these are compact systems in at most five variables after dividing by a. `columnbox.cpp` closes the four cases with 5,127, 2,547, 23 and 109 boxes. ∎

## Checks

- `one2.cpp`: for fixed tilts, a linear program with all the facts above (free or pushed, every line type) had maximum total 2.00000 in every position.
- `n28test.py`: 1.9 million random points of the reduced system of §4; the smallest relative slack was 0.239.
- `slope1test.py`: the case T > 1, slope ≤ 1 of §4. The first version of that step was wrong (it did not use that E is free); 40 million random points test the corrected one.
- While writing this, an unproved bound a ≥ q was found in the first version of `columnbox.cpp`. It was removed, and the boxes still close.
