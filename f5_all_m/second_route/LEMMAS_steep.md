# N31 and N32: steep separating lines and pushed squares

Prepared by AI Assistant, 2026-12-24. N31 is a hand proof; one inequality in two variables is checked by a program with exact fractions. N32 is certified with exact fractions. No outside review.

Used: S1, L1, L3, Lemma P (`LEMMAS_loss.md`, `LEMMAS_schedule.md`), N12, N14, N18 (`F5_REDUCTION.md`).

These two results replace 25,644 cells of the earlier version: 7,912 for N26, 6,928 for slope ≥ 1 in §4 and 10,804 for §2(b) of the one-middle theorem.

## N31 (no steep line that leans to the wall)

**N31.** Let A → P → B be a path on the x-axis with A above P, and let A → D be an edge of the y-graph. Suppose some line separates A from D, with D on its upper left side, and is vertical or has slope ≥ 1. Then total ≤ 2. The mirror image holds for B and E.

*Proof.* Assume total > 2.

**Notation.** The sides are a, b, d, e, p. P has tilt with cosine c, sine s, T = s/c, u = c + s, gaps x0 (left) and y0 (bottom), and q = p(u − 1), φ = φ(u), k = 2 − u + φ ≥ 0.6464. A has cosine C, sine S, t = S/C, m = max(C, S), and its box starts at (X, Y). φ_A is φ of A.

**Facts.**

- (F1) x0 < a ≤ x0 + q − X, by N12 and the edge A → P.
- (F2) b ≤ 1 − x0 − p, by the edge P → B.
- (F3) a + b + d, p + b + d and a + p + d are greater than 1.
- (F4) d > pk + X and d > a(1 + φ_A) + X − q. This follows from a + b + p ≤ 1 + q − X (F1, F2) and L3 for P, e and for A, e.

So d > X. Since X ≤ q ≤ 0.4143p, (F4) also gives d > √2·X.

### Step 1: one of two inequalities

- **(M)** 2d + ma + Y ≤ 1 + X.
- **(E)** (1 + t)d + aC + Y ≤ 1 + tX, and S ≥ C.

Turn the line until it runs along an edge of A or D, or is vertical. A vertical line gives d ≤ X, which is false. So take a line along an edge, with slope ≥ 1. Write c′, s′ for the cosine and sine of D. D's box starts at height at most 1 − d(c′ + s′) and at x ≥ 0.

*Along the upper left edge of A.* The slope is t ≥ 1. The right and the bottom vertex of D are above the line, so

  d(c′ + t(c′ + s′)) and d(c′ + s′ + ts′) are at most 1 − Y − aC + tX.

One of them is at least (1 + t)d. The first is if t(c′ + s′ − 1) ≥ 1 − c′, the second if c′ + s′ − 1 ≥ t(1 − s′), and one of these holds because (c′ + s′ − 1)² = 2(1 − c′)(1 − s′). This is (E).

*Along the lower right edge of D.* The slope is ρ = s′/c′ ≥ 1. Put R = 1/c′ + s′. Then R − (1 + ρ) = (1 − s′)(1/c′ − 1) ≥ 0. The bottom vertex of D has x ≥ ds′ ≥ d/√2 > X. The left and the top vertex of A are below the line:

- (L) d + ρ(d − X) + aC + Y ≤ 1,
- (T) d + ρ(d − X) + aC(1 + t − ρ) + Y ≤ 1.

Since d > X, ρ may be lowered in (L).

- If S ≤ C, lower ρ to 1. This is (M).
- If S > C and ρ ≥ t, lower ρ to t. This is (E).
- If S > C, ρ < t and d − X ≤ aC, then (t − ρ)(aC − (d − X)) ≥ 0 turns (T) into (E).
- If S > C, ρ < t and d − X ≥ aC, then (ρ − 1)(d − X − aC) ≥ 0 turns (T) into (M).

### Step 2: the position of A

By N14 a line of slope ≥ 0 has P below it and A above it. Let V_t = (x0 + pc, y0 + pu) be the top vertex of P.

- **(ii)** If A's box reaches V_t, then the right vertex of A is at least as high as V_t: Y + aS ≥ y0 + pu.
- **(i)** Otherwise X + a(C + S) < x0 + pc. Put z = x0 − X − aS, so z > aC − pc, and (F1) gives z < a(1 − S) and −z ≤ q − a(1 − S). The right vertex of A lies over P's upper left edge:

  Y + aS ≥ y0 + pc + T(aC − z). (1)

  - *z ≤ 0.* The bottom vertex lies over that edge too: Y ≥ y0 + pc + T|z|.
  - *z > 0.* P's left vertex lies under A's lower right edge: Y ≥ y0 + pc − zt.

### Step 3: (M) is impossible

*(ii).* (M) gives 2d + pu + y0 ≤ 1 + X. Add the last two inequalities of (F3) and use (F1), (F2):

  2 < a + b + 2p + 2d ≤ (1 + q − p − X) + 2p + (1 + X − pu − y0) = 2 − y0.

*(i), z ≤ 0.* The first and third part of (F3) with (F2) give 2d > 1 + x0 − 2a, so Y < a(2 − m − S) − z. But Y ≥ pc ≥ aC − z, and C + S + m ≥ 2.

*(i), z > 0.* Let μ = min(a, p). As before, and with the second part of (F3),

  Y < μ + a(1 − m − S) − z. (2)

The unit square no longer appears, so scale to p = 1. Compare with Y ≥ c − zt.

- S ≤ C: use z > aC − c. Then ct < μ + a(1 − 2C), so c ≤ κ·min(a, 1) with κ = 2(1 − C)C/S.
- S > C: use z < a(1 − S). Then in the same way c ≤ κ·min(a, 1) with κ = (1 − S)(1 + t).

In both cases κ ≤ 2 − √2, so T > 1. Now compare (2) with (1), using z < a(1 − S):

  c + aT(C + S − 1) < μ + a(S − m).

For a ≤ 1 divide by a; for a ≥ 1 the worst case is a = 1. So T(C + S − 1) + c < 1 + S − m. The left side decreases in c on (0, κ], because κ² < C + S − 1. At c = κ it exceeds the right side by at least 0.158, for every tilt of A. Contradiction.

### Step 4: (E) is impossible

*(ii).* (E) gives (1 + t)d + pu ≤ 1 + a(S − C) + tX.

- Use X < d − a(1 + φ_A) + q and a + p + d > 1, and multiply by C:
  a[(S − C)(1 − C) + Sφ_A] < p(u − 1)(S − C) ≤ 0.4143·p(S − C).
  The bracket is at least 0.606(S − C). So S > C and a < 0.7p.
- Then d > 1 − 1.7p. With X ≤ q this gives
  p > S/[S(0.7 + u) + C(1.7 − u) + 0.7C(S − C)] ≥ 0.4107.
- Use X < d − pk and d > pk instead: p[(1 + t)k + u − 0.7(S − C)] < 1. Here (1 + t)k − 0.7(S − C) ≥ 2k, and 2k + u = 4 − u + 2φ ≥ 2.707. So p < 0.3695. Contradiction.

*(i).* Let μ = min(a, p). From (F2) and (F3), 2d > 1 + x0 − a − μ. Insert this and X = x0 − z − aS in (E), and use 1 − x0 ≥ b + p ≥ p:

  2Y < (1 + t)(a + μ) − 2a/C − 2tz − (t − 1)p. (3)

Again scale to p = 1.

*(i), z > 0.* Since μ ≤ 1, (3) gives Y < μ − aδ − tz with δ = (2 − C − S)/(2C). With Y ≥ c − zt: c ≤ κ′·min(a, 1), κ′ = 1 − δ ≤ 2 − √2. So κ′ > 0, and then T > t. With (1) and z < a(1 − S), for a ≤ 1

  T(C + S − 1) + c < 3/2 + S − C − t/2.

For a ≥ 1 the worst case is again a = 1. The left side decreases in c as in step 3, and at c = κ′ it is larger by at least 0.149. Contradiction.

*(i), z ≤ 0.* Put w = −z. Then 0 ≤ w ≤ c − aC and w ≤ q − a(1 − S). With Y ≥ c + Tw, (3) says G < 0 for

  G = 2c + t − 1 − (1 + t)μ + a(2/C − 1 − t) − 2(t − T)w.

Put g = 2C² + 2 − 3C − S ≥ 0.118.

- *T ≥ t.* Then w = 0 is the worst case, and a ≤ c/C ≤ 1. C·G is at least S − C + (2c/C)(C² + 1 − C − S), which is linear in c. At c = 0 it is S − C ≥ 0, at c = C it is g > 0. So G ≥ 0.
- *T < t.* Then c > C. G is linear in w. At w = 0 the smallest value is at a = 1, where C·G ≥ g > 0. At w = q − a(1 − S) ≥ 0, G decreases in a up to 1 and increases afterwards. If q < 1 − S, the smallest value is at w = 0. If q ≥ 1 − S, it is at a = 1, where
  C·G = 2cC + 2 − 3C − S − 2(S − CT)(q − 1 + S).
  This is positive for all tilts with T < t, S ≥ C, q ≥ 1 − S: `box_check/boxes_exact.py`, 333 boxes, exact fractions. ∎

**Checks.** `box_check/constants_exact.py` proves the one-variable claims of steps 3 and 4 with exact fractions. `claims.py` evaluates every constant on fine grids. `step1.py`: step 1 on 2.0 million random pairs of real squares, no violation. `attack.cpp`: 5,513 searches for a counterexample with real squares A, P, D; the best stayed below the bound.

**Remark.** The first version of step 1 missed the case ρ < t. It was found while writing this file.

## N32 (pushed squares)

**N32.** In kinds I and II of the one-middle theorem let D be blocked by P (`LEMMAS_one_middle.md` §2), and let the error η of the pair D, E be positive. Then total ≤ 2, except possibly if B is below P and the line between D and E leans to the wall with slope ≤ 1. That case is §2(a). The mirror image covers a blocked E in kind I.

*Proof, computer-assisted with exact arithmetic.* Not both A and B are above P; that is the wedge. The variables of a linear program are the sides, the box positions, the widths of the four outer boxes, pc and ps. The rows are:

- the edges, the unit square, L3, and "every three sides sum to more than 1";
- N12, L1 and N18 for A and B (and for E in kind II);
- the same three facts for D, which lies to the right of P with d greater than the gap above P;
- one of the following for the line between D and E, with g_D, g_E the gaps above their boxes:
  - *away from the wall:* η > 0 gives d/2 ≤ g_E + κ_E;
  - *to the wall, slope ≤ 1:* η > 0 gives η ≤ d − e + g_D;
  - *to the wall, slope ≥ 1 or horizontal:* step 1 of N31 with the axes exchanged: e ≤ √2·g_D, or (M), or (E).

The tilts of the outer squares enter only through the widths, and all these rows are linear. So only the tilt of P is divided into cells. With x = tan(t/2) all bounds are rational. `one_middle_check/pushexact.py` checks the multipliers with Python fractions: 14 cases, 112 cells, none open, about three seconds. ∎

**Checks.** `rowtest.py`: the rows for A and B on 170 real layouts with these edges (made by `shape.cpp`), no violation. `pushrows.py`: the rows for D on 196,532 random real pairs, no violation.
