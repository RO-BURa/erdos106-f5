# f(5) ≤ 2 reduced to one statement

Prepared by AI Assistant, 2026-12-24. **Working document.** It started as a conditional result with one open statement (Z). The route through the 67 classes (§6) no longer needs (Z). See `PROOF_ASSEMBLY.md` for the current state: a candidate proof without outside review.

Used: S3 of `LEMMAS_schedule.md`; the Corner Lemma of `CORNER.md`; N8 of `second_route/LEMMAS_push.md`; Lemma P.

## 1. The three closing lemmas

Let five interior-disjoint squares lie in [0,1]². Each of the following gives total ≤ 2, with a hand proof and with no condition on the smallest side or on the tilts.

- **(X) Double middle.** The other four squares split into two pairs {A, R}, {A′, R′}, such that P is scheduled between A and R on one axis and between A′ and R′ on one axis (the same or the
  other). Then total ≤ 2 − (3 − 2√2)p. [S3]
- **(F) Free.** The four squares other than P can be assigned to the four corners so that each axis square of the same side at its corner is disjoint from P. [Corner Lemma]
- **(W) Wedge.** After a symmetry, P lies below A and B, with D beyond A and E beyond B, and the condition of N8 holds. [N8]

There is also the trivial case:

- **(T) Triple.** Some three sides sum to at most 1. The other two sum to at most 1 by Lemma P.

## 2. The statement that is left

> **(Z)** In every layout of five interior-disjoint squares in [0,1]² where every three sides sum to more than 1, some square P satisfies (X), (F) or (W).

**Theorem (conditional).** (Z) implies f(5) ≤ 2.

*Proof.* If (T) holds, total ≤ 2. Otherwise (Z) gives (X), (F) or (W), and each gives total ≤ 2. ∎

(Z) is a statement about where the squares are. It does not mention the total. When at most one square is tilted, total ≤ 2 is already proved without (Z) (`ONE_TILT_hand_proof.md`).

## 3. Evidence for (Z) [numerical]

`trichotomy_check/trichotomy.py` builds layouts with all five tilts free by linear programs, forces every three sides to sum to more than 1, and climbs on the total. Two runs, smallest side at least
0.02 and at least 0.1:

| Layouts | Count |
|---|---|
| all | 126,024 |
| closed by (X), with four different partners | 91,633 |
| otherwise closed by (F) | 5,204 |
| otherwise closed by (W) | 29,187 |
| **not closed** | **0** |

In an earlier run without (X), the layouts closed by (W) almost all had one middle square or one on each axis. Types with three middle squares, or two on one axis, are hardly sampled.

- Largest total: 1.990. Smallest slack in the condition of N8 (best choice of P, assignment, lines and λ) among the layouts closed by (W): about 0.012. An earlier run had 0.011.
- The layouts are steps of hill climbs that start from at least 600 different layouts, so they are not independent. The climbs go towards large totals, and rare shapes may be missing.
- Comparisons use a tolerance of 1e-7.

## 4. Attempts to break (Z) [numerical]

`z_attack/` minimises the best margin among (T), (X), (F), (W) over all 20 parameters (centres, sides, tilts). A negative result would be a counterexample to (Z).

**First series (random starts): weak evidence.** 2,492 climbs, about 32 million valid layouts, no negative margin. But almost all climbs ended at (T) or (F). A related search, for layouts where (F) fails for every
P, found none, although the linear programs of §3 produce thousands of them. So this search does not reach the wedge region, and it says little about (Z) there.

**Second series (starts from real wedge layouts).** 80 wedge layouts with every triple above 1.001 or 1.01 were exported from the linear programs. 5,520 climbs, about 23 million valid layouts, no negative margin. Most climbs
ended in case (W) with margin 0. There the zero comes from contacts (two squares touching, or two axis-parallel squares side by side), and the climbs stop at such points. So the wedge region was
explored from many sides, but not exhaustively.

**How far the wedge region reaches.** The runs of §3 ask every triple to exceed 1 by only 2e-6. With a larger excess:

| Every triple at least | Layouts | (X) | (F) | (W) | not closed |
|---|---|---|---|---|---|
| 1.001 | 21,563 | 13,124 | 886 | 7,553 | 0 |
| 1.003 | 13,368 | 6,929 | 457 | 5,982 | 0 |
| 1.01 | 11,638 | 5,435 | 181 | 6,022 | 0 |
| 1.03 | 12,872 | 12,754 | 118 | 0 | 0 |

- The wedge case is real: layouts from the 2e-6 runs were checked and have no overlap beyond 1e-15.
- The smallest slack of N8 in these runs grows with the excess: about 0.05 at 1.001, 0.08 at 1.003 and 0.15 at 1.01.
- The push theorem alone is not enough here. In 2,025 of the first 46,569 layouts of this table no P had all four others free or pushed. (X) or N8 closes them.

### Status of the wedge case

For wedges the condition of N8 follows from simple size and slope conditions (N9–N11 in `second_route/LEMMAS_push.md` §7.2, hand proofs). They covered 26,309 of 26,310 sampled wedges. So in (Z) the case (W) can be read as follows:

> **(W′)** After a symmetry, P lies below A and B; D is beyond A, E is beyond B; A → P → B and D → E are scheduled on the x-axis; a ≥ x0 and b ≥ x1. For each side the line is of type + with (upper side) ≤ 2√2·(lower side), or of
> type − with a·cos θ ≤ d(1 + φ_D). The slopes allow a λ with g(λ) ≥ 0.

(W′) implies (W), so it implies total ≤ 2. The remaining question in (Z) is whether a layout outside (T), (X) and (F) is in such a wedge position at all. §6 proves this for the main type and settles the one-middle case up to size and slope conditions.

## 5. How (F) can fail

**F1 [proved].** Fix P. Let δ_1 ≥ δ_2 ≥ δ_3 ≥ δ_4 be the L∞ distances from the four corners of the unit square to P, and q_1 ≥ q_2 ≥ q_3 ≥ q_4 the other four sides. Then (F) holds for P iff q_k ≤ δ_k for every k.
Moreover q_1 ≤ δ_1 always. So (F) can fail only at k = 2, 3 or 4.

*Proof.* The axis square of side q at a corner is disjoint from P iff q ≤ the distance δ of that corner. So the corners allowed for a square are nested by size, and Hall's condition is the sorted condition. For the
largest square, take a separating normal pointing from P to it. It lies in the closed quadrant of some corner, and Lemma R gives q_1 ≤ δ of that corner ≤ δ_1. ∎

**Observed [numerical].** Two more runs, 78,744 layouts, of which 23,079 were closed only by (W). In **all** 23,079:

- the wedge square P fails exactly at k = 3 and k = 4, never at k = 2, and it touches a wall;
- some other choice of P fails only at k = 4.

(The layouts come from linear programs, which favour contacts, so "touches a wall" may be partly an effect of the method.)

These two runs also used the excess 2e-6.

**Direct search for the patterns [numerical, weak].** For a single P with all triples above 1, random climbs found no layout failing only at k = 2 or only at k = 3 (best value 0, a contact). They did find failure at k = 4 alone
(P sits in a corner) and at k = 3 and 4 together. This search has the weakness described in §4.

**Next step for a proof.** Show that (T) false excludes k = 2, for a suitable P. A first test says the pair inequality of N1 is not enough: with p ≤ 1/2, q_2 > 1/3 and p + q_1 + q_2 > 1 there are still parameters with slack
about 0.014 (t ≈ 1.31, x0 ≈ 1/3, y0 ≈ 0.11, q_1 = q_2 ≈ 0.347). In that example the two squares are stacked at the left wall. The third square has to be used too.

## 6. The two neighbours of a middle square

**N12 [proved].** Suppose every three sides sum to more than 1, and A → P → R is a path in the x-scheduling graph. Let P have side p, tilt t, u = |cos t| + |sin t|, and let its box have side gaps x0, x1. Then

- **(a)** 0 < a − x0 ≤ p(u − 1) and 0 < r − x1 ≤ p(u − 1). In particular P is tilted.
- **(b)** No vertical line separates P from A or from R. So every line separating P from A leaves A strictly above or strictly below P, and the same holds for R.

*Proof.* (a) Put α = a − x0, β = r − x1 and q = p(u − 1). The edges A → P and P → R give α ≤ q and β ≤ q. Since x0 + x1 = 1 − pu, α + β = a + r − 1 + pu > (1 − p) − 1 + pu = q. So α > q − β ≥ 0, and β > 0 in the same
way. (b) If A lies to the left of a vertical line and P to the right, then a ≤ x0, against (a). If A lies to the right of P, its left end is at least x0 + pu, but the edge A → P puts it at most at x0 + pu − a − p. R is the mirror image. ∎

The same holds on the y-axis with left and right. **In (W) and (W′) the conditions a ≥ x0 and b ≥ x1 are therefore automatic.**

So every path is of one of two kinds:

- **same side:** A and R are both above P, or both below P. This is the wedge position, seen from P.
- **opposite sides:** one is above P and the other below.

**N13 (the partner is beyond) [proved].** Suppose every three sides sum to more than 1. Let A → D be an edge of the y-graph and let D → E and A → R be edges of the x-graph (E ≠ A, R ≠ D). Then every line separating A from D leaves D strictly
above A: its normal, pointing from A to D, has a positive y-component.

*Proof.* Let D have tilt t ∈ [0, π/2), s = sin t, u = cos t + sin t, and let its box start at (X_D, Y_D); use the same letters with index A for A.
- *Normal (1, −η), η ≥ 0.* D's left vertex is (X_D, Y_D + d·cos t) and A's right vertex is (X_A + a·u_A, Y_A + a·s_A). Comparing x − ηy at these two points gives
  X_D ≥ X_A + a·u_A + η(Y_D + d·cos t − Y_A − a·s_A). The edge A → D says Y_D + d·u ≥ Y_A + a + d, so the bracket is at least a(1 − s_A) + d(1 − s) ≥ 0. Hence X_D ≥ X_A + a·u_A ≥ a. The edge D → E gives d + e ≤ 1 − X_D ≤ 1 − a, so
  a + d + e ≤ 1. Contradiction.
- *Normal (−1, −η), η ≥ 0.* In the mirror image the same comparison gives X_D + d·u ≤ X_A. So X_A ≥ d, and A → R gives a + r ≤ 1 − X_A ≤ 1 − d. Contradiction.
- *Normal (0, −1)* puts D below A, against the direction of the edge. ∎

**N14 (the line can be chosen with the right slope) [proved].** Let A → P be an edge of the x-graph and let A be above P. Then some line of slope ≥ 0 has P below it and A above it.

*Proof.* Otherwise the separating normal is (σ, 1) with σ > 0. With P's box starting at (x0, y0) and P's tilt t, P's top vertex is (x0 + p·cos t, y0 + pu), and A's bottom vertex is (X_A + a·s_A, Y_A). So
Y_A ≥ y0 + pu + σ(x0 + p·cos t − X_A − a·s_A). The edge gives X_A + a ≤ x0 + p(u − 1) ≤ x0 + p·cos t, so the bracket is at least a(1 − s_A) ≥ 0 and Y_A ≥ y0 + pu. Then the horizontal line at height y0 + pu separates them, and
it has slope 0. ∎

**Consequence for (Z1).** Suppose every three sides sum to more than 1, A → P → R is a path on the x-axis, A and R are both above P, and the two other squares D, E satisfy A → D and R → E on the y-axis and D → E on the x-axis. Then the
wedge **position** of (W′) holds automatically: the lines under A and R by N14, the gaps by N12, D beyond A and E beyond R by N13 (A → R holds because a + r ≤ 1 − X_A − X_R by N12). Only the size and slope conditions of (W′) are left.
With one middle square and total > 2 these edges are given by S6 when both bottom squares lie above P.

*Checks.* N13: hill climbs on three squares gave max a + d + e = 1.0000000 for all types of lines. Without the edge D → E it can be larger than 1 (about 1.098), so that hypothesis is needed. N14: no violation among 2380048 random pairs with such a normal.

### 6.1 The main type is always in wedge position [proved]

The main type (84% of the layouts not closed by (X)) has squares A, B, D at the corners LT, RB, LB and two squares M1, M2 sharing the corner RT. The proof uses only these edges:

- x-graph: A → M1 → M2 and D → B;
- y-graph: B → M2 → M1 and D → A.

Sides: a, b, d, m1, m2. Tilts of M1, M2: t1, t2 ∈ [0, π/2), with c_i, s_i, T_i = tan t_i, u_i = c_i + s_i. Assume that every three sides sum to more than 1.

**N15.** Every line separating M1 from M2 has a normal from M1 to M2 with positive x- and negative y-component. So M2 is strictly below M1, and M1 is strictly to the left of M2.

*Proof.* N12 for the x-path A → M1 → M2: no vertical line separates M1 and M2. N12 for the y-path B → M2 → M1: no horizontal line does. So both components are nonzero. If the x-component were negative, the proof of N14 (for the edge M1 → M2)
would give a horizontal separating line. If the y-component were positive, the same proof on the y-axis (for the edge M2 → M1) would give a vertical one. ∎

**N16.** A lies below M1, or B lies to the left of M2.

*Proof.* Suppose A is above M1 and B is to the right of M2. Let X_i, Y_i be the left and bottom ends of the box of M_i, and put α = a − X_1, β = b − Y_2. By N12, 0 < α ≤ m1(u1 − 1) and 0 < β ≤ m2(u2 − 1). So t1, t2 > 0.

*Two inequalities.* By N14 a line ℓ of slope ≥ 0 has M1 below it and A above it. L1 gives a + ℓ(a) ≤ 1. As in §3 of `second_route/LEMMAS_push.md`, ℓ(a) ≥ Y_1 + m1c1 + αT1. The edges give Y_1 ≥ Y_2 + m2 + m1(1 − u1) and Y_2 = b − β. Hence

  (I) a + b + m2 + m1(1 − s1) + αT1 − β ≤ 1.

The same argument with the axes exchanged (B to the right of M2, M2's lower right edge starting at x = X_2 + m2s2, and X_2 ≥ X_1 + m1 + m2(1 − u2)) gives

  (II) a + b + m1 + m2(1 − c2) − α + β/T2 ≤ 1.

Since a + b + m2 > 1 and a + b + m1 > 1:

  β > m1(1 − s1) + αT1, α > m2(1 − c2) + β/T2.

*Case T1 ≥ T2.* Then β > αT1 > βT1/T2 ≥ β, a contradiction.

*Case T1 < T2.* Put K = 1 − T1/T2 ∈ (0, 1). Insert each inequality in the other and use the upper bounds for β and α:

  m1(1 − s1) < m2·J1, J1 = (u2 − 1)K − T1(1 − c2);  m2(1 − c2) < m1·J2, J2 = (u1 − 1)K − (1 − s1)/T2.

So J1 > 0, J2 > 0, and (1 − s1)(1 − c2) < J1·J2 < (u1 − 1)(u2 − 1) ≤ (√2 − 1)² < 0.172.

- *J1 > 0 gives T1 < 0.64.* With y = tan(t2/2), J1 > 0 is T1 < 4y²(1 − y)/(4y³ + (1 − y)²(1 + y²)). This is below 0.64, because 0.64(4y³ + (1 − y)²(1 + y²)) − 4y²(1 − y) = 0.64y⁴ + 5.28y³ − 2.72y² − 1.28y + 0.64 has no zero on [0, 1]
  (exact root count) and is positive at 0.
- *Then J2 > 0 gives T2 > 1.71.* With x = tan(t1/2), J2 > 0 is T2 > (1 − x + 3x² + x³)/(2x(1 − x²)). T1 < 0.64 means x < 0.293, so the denominator is below 0.536. The numerator is above 0.92 on [0, 1] (exact root count again).
- So s1 < 0.54 and c2 < 0.51, and (1 − s1)(1 − c2) > 0.46 · 0.49 > 0.22. This contradicts the bound 0.172. ∎

**Corollary (main type).** In the main type one of M1, M2 is in the wedge position of (W′).

*Proof.* If A is below M1, then A and M2 are both below M1 (N15). Turn the picture upside down. The path is A → M1 → M2, the partner of A is D (edge D → A), the partner of M2 is B (edge B → M2), and D → B holds. The consequence of N13 and N14 above applies. If B is
to the left of M2, then B and M1 are both to the left of M2, and the same holds after exchanging the axes, with partners D of B and A of M1 (edges D → B, A → M1, D → A). ∎

So for the main type only the size and slope conditions of (W′) are left.

*Checks.* A hill climb over four squares with the edges above, A above M1 and B to the right of M2 gave at most 0.99970 for the smallest triple sum (1,658 starts). (I) and (II) held in all 127,257 layouts met on the way. A above M1 alone is possible, but
then B is to the left of M2.

### 6.2 One middle square: all position questions are settled [proved]

**N17.** Suppose total > 2 and exactly one square P is middle. By S6, after a symmetry: A, B, D, E have labels LB, RB, LT, RT; A → P → B and A → B, D → E are edges of the x-graph; A → D, B → E of the y-graph; and P → D or P → E is an edge of the
y-graph. (Every three sides sum to more than 1, because total > 2.) Then one of these holds:

1. **A, B, D, E are all free.** Total ≤ 2 by the Corner Lemma.
2. **A and B are both above P.** This is the wedge position.
3. **D is blocked and lies to the right of P** (or E is blocked and lies to the left). Then d + e is reduced by P, and total ≤ 2 − x0 − p(1 − s) + δ (mirror image: total ≤ 2 − x1 − p(1 − c) + δ).
4. **D is below P** (or E is). Then a + d is reduced by P, and total ≤ 2 − p(1 − c) + δ (mirror image: total ≤ 2 − p(1 − s) + δ).
5. **Exactly one of A, B is above P and the other three squares are free.** This is N6 with an error δ.

Here δ is the error of the pair inequality used (§7 of `second_route/LEMMAS_push.md`): δ = 0 whenever one of the conditions of N1 holds. So for one middle square only size and slope conditions are left, for any tilts of all five squares.

*Proof.* Write c, s, u, T for P's tilt and x0, y0, y1 for its gaps, as in `second_route/LEMMAS_push.md` §0.

*A and B.* By N12 each is above or below P. If A is below P, the mirrored N14 gives a normal pointing to LB, so A is free by Lemma R. The same holds for B.

*D, if P → D is a y-edge.* By N14 on the y-axis the normal from P to D can be chosen with y-component ≥ 0. If its x-component is ≤ 0, D is free. Otherwise D lies to the right of a line x = m(·) with P on its left. If D is blocked, then d > y1. By N13 with the axes
exchanged (edges D → E, B → E, A → D) E is beyond D. So d + e ≤ 1 − (x0 + pc) + δ. S1 gives a + b ≤ 1 − p(2 − u). Add p: case 3, since u − 1 − c = −(1 − s).

*D, if D → P is an x-edge.* Then D → P → B is a path, so D is above or below P by N12. If it is above, N14 gives a normal pointing to LT, and D is free. If it is below, then P lies above D, and A is beyond D in the downward direction by N13. P's lower left edge gives
a + d ≤ y0 + pc + δ. In this case P → E is a y-edge, so e ≤ 1 − y0 − p, and b ≤ 1 − p by Lemma P. The sum is case 4.

*E* is the mirror image of D. If neither case 3 nor case 4 occurs, D and E are free, and the positions of A and B give cases 1, 2 and 5. ∎

### 6.3 Which scheduling classes can occur? [numerical]

`class_check/` takes the 67 classes of `LEMMAS_schedule.md` §11 one by one. The scheduling edges of the class are constraints, the angles are searched, and for fixed angles and separating normals a linear program maximises the smallest triple sum.

| Middle squares | Classes | maximum above 1.004 | maximum between 0.9997 and 1.0000001 |
|---|---|---|---|
| 1 | 10 | 10 (about 1.108) | 0 |
| 2 | 36 | 15 (1.006 to 1.011) | 21 |
| 3 | 21 | 3 (about 1.004) | 18 |

So 39 classes seem to be impossible when every three sides sum to more than 1, and the others show a clear gap to them. (A plain random climb gave values below 1 for all classes with two or more middles, which is wrong: explicit layouts reach 1.01. Only the linear programs are used here.)

**A type missing in 6.5.** The classes with two x-middle squares (labels LB, RB, RT, MB, MT) reach 1.011. The total-climbing samples almost never produced them.

**(Z) inside the feasible classes.** For 22 of the 28 feasible classes, including all 18 with two or three middle squares, 164,139 layouts with every triple above 1.00001 were generated directly: 100,255 are closed by (X), 13,212 by (F), 50,672 by (W), **none is open**. The
smallest slack of N8 was 0.032.

**Correction (value 1).** The value 1.000 found for the 39 classes is the trivial one: in every case the extremal layout has five sides near 1/3 (once near 1/2 with one tiny square). Such layouts exist in each class, so the value says only that nothing better was
found. No single triple is forced to be at most 1 in any of the 39 classes.

### 6.4 Twenty-seven classes closed by exact certificates [certified]

**Theorem (computer-assisted).** For 27 of the 67 scheduling classes, total ≤ 2 for all sides, tilts and positions. The classes are 0, 1, 3, 4, 6, 7, 8, 10, 11, 13, 14, 16, 17, 20, 24, 26, 29, 31, 33, 35, 44, 48, 49, 50, 59, 60, 61 (numbering of `second_route/size_certificates/reps.json`).

- **Inequalities used:** S1 for the paths, L3 for all pairs, S7 for the middle squares. All have hand proofs. Each S7 loss is min(pσ, left gap, right gap), and the three cases are treated separately.
- **Method:** the only parameters are u_P ∈ [1, √2] for the two or three middle squares. On a box of these values every coefficient is replaced by a rational lower bound, which is valid because sides are ≥ 0. A dual vector is found in floating point, rounded, and checked
  in exact rational arithmetic: y ≥ 0, Aᵀy ≥ 1, Σy ≤ 2. Boxes are split until this works.
- **Size:** 725 boxes in total, at most 113 per class.

Classes 15, 18 and 57 are closed by S3 by hand (P is the middle of two disjoint pairs on the same axis).

**So if total > 2, the layout is in one of the remaining 37 classes:**

| Family | Classes | Status |
|---|---|---|
| one middle square | 7 | position settled (N17), size and slope conditions left |
| two middles on different axes | 12 | main type and its mirror images have a position proof if the needed edges are present (N15, N16) |
| two middles on the same axis | 7 | closed later by N29 (`LEMMAS_core.md`) |
| three middles | 11 | closed later by N29 (`LEMMAS_core.md`) |

Of the 30 classes with two or three middles, 18 can occur with every triple above 1 and 12 seem impossible (6.3).

### 6.5 Statistics

**Which kind closes how [numerical].** 56,230 layouts with every triple above 1 by 2e-6, 0.001 or 0.01. For each layout all paths on both axes were classified.

| Closed by | Layouts | with a path of opposite kind | only same-side paths |
|---|---|---|---|
| (X) | 31,966 | 31,832 | 134 |
| (F), not (X) | 916 | 916 | 0 |
| (W), neither (X) nor (F) | 23,348 | 6 | 23,342 |

No path was ambiguous, and (a) was never violated. So (Z) splits into two statements that look much more uniform:

> **(Z1)** If all paths are same-side, then (X) or (W′) holds.
> **(Z2)** If some path has its neighbours on opposite sides, then (X) or (F) holds.

(Z2) as stated fails for 6 of the 31,832 + 916 + 6 layouts with an opposite path; these need (W). It has to be weakened to "(X), (F) or (W′)".

**Types [numerical].** Layouts not closed by (X) were sorted by their scheduling graph (all possible edges on both axes, up to symmetry). 42,321 layouts gave only **9 types**. Three of them make up 99.9%:

| Corner labels (M = middle) | Pairs possible on both axes | Layouts | (F) | (W) |
|---|---|---|---|---|
| LB, RB, LT, MT, RM | 4 | 35,431 | 0 | 35,431 |
| LB, RB, LT, RT, MT | 3 | 4,900 | 387 | 4,513 |
| LB, RB, LT, RT, MM | 4 | 1,934 | 1,934 | 0 |

In the first type two squares share the RT corner: MT is the middle on x, RM the middle on y. The scheduling inequalities with the tilt losses (S1, L3) alone do not give total ≤ 2 for any of the 9 types.

### 6.6 Positions added: 20 of the 30 classes with two or three middle squares, away from the axes [certified in floating-point intervals]

**N18 (box bound) [proved].** Let q → M be an edge of the path through a middle square M on the x-axis, let every three sides sum to more than 1, and let q be above M. Write (X_q, Y_q) for the lower left corner of q's box, W_q for its width, θ for its tilt, and V for the left vertex of M. Then

  Y_q ≥ y(V) − q·sin θ(1 − sin θ)/cos θ ≥ y(V) − (W_q − q).

The middle term is at most 0.3003·q. The mirror images hold for q below M, for the other neighbour, and on the y-axis.

*Proof.* By N14 a line of slope ≥ 0 has M below it and q above it. So q is above V on the vertical line x = x(V), or lies to the right of it. By N12, x(V) < q ≤ X_q + q. The bottom vertex of q has x = X_q + q·sin θ. If x(V) is at most this value, the slope of the line gives Y_q ≥ y(V). Otherwise x(V) meets q's lower right edge, at height Y_q + (x(V) − X_q − q·sin θ)·tan θ ≤ Y_q + q(1 − sin θ)tan θ, and this height is at least y(V). The second inequality is (1 − cos θ)(1 − sin θ) ≥ 0. The maximum of sin θ(1 − sin θ)/cos θ is 0.30029. ∎

N18 combines with a scheduling edge q → D on the other axis: Y_q + q + d ≤ 1. This gives a column bound for tilted q and D without the error δ of N1.

**Linear programs.** `cell_certificates/` uses as variables the five sides, the box positions and widths of all five squares, m·sin t and m·cos t for the middle squares, and the overlaps of N12. The rows are the box windows, L3, the ten scheduling edges, L1, N12, N18, and the separation of pairs of squares. Every choice of "above" or "below" for the path neighbours is treated. The middle tilts are divided into cells, and each cell has a checked dual bound below 2.

**Result.** Total ≤ 2 in these 20 classes when every middle tilt lies in [0.02, π/2 − 0.02]; the other tilts are free:

- three middles, all 11 classes: 34, 36, 45, 46, 51, 52, 53, 54, 62, 64, 65;
- two middles, 9 classes: 2, 5, 22, 23, 25, 27, 41, 43, 47.

So a counterexample in one of these classes needs a middle square within 0.02 of an axis (about 1.15°).

**Limits.** The arithmetic is double precision with padding, not exact. The rows were tested on 6,652 real layouts from 18 classes without a violation; no layouts were found for the other 12 classes. Ten two-middle classes stay open: 19, 21, 37, 38, 39, 40, 42, 55, 58, 66. Cells near θ₁ ≈ θ₂ ≈ 0.02 to 0.1 are the hard ones.

**Why the axis is different.** There the bound approaches 2 at layouts with one small middle square and four sides near 1/2. First-order terms cancel, and the sign is decided by terms of order t². Smaller cells do not help; a second-order argument is needed.

**A false step, recorded.** An earlier version used q + d ≤ 1 − (height of M's edge under q) with no error term. Real layouts violate it by up to 0.031, and it was replaced by N18.

### 6.7 Order lemmas: 2,386 of 2,720 position choices closed by hand [proved]

`second_route/LEMMAS_order.md` proves N19 (heights cannot run in a cycle), N20 (two neighbours on the same side) and N21 (neighbours on opposite sides: b + r ≤ 1 − m/u). They hold for all tilts. In the 30 classes with two or three middle squares they close 2,386 of the 2,720 choices of above/below, and 334 are left. In the seven open one-middle classes four choices each are left.

### 6.8 The wedge is closed [proved, computer-assisted]

`second_route/LEMMAS_wedge.md` proves: **if P is in wedge position (A → P → B on the x-axis, A and B above P, A → D, B → E, D → E), then total ≤ 2 for all sizes and all tilts.** N22–N24 are hand proofs. N25 and N26 use small interval checks (137 and 1,873 boxes, and 7,912 cells) in padded double precision.

In each of the seven classes with one middle square this closes one of the four position types of 6.7.

### 6.9 Exactly one middle square: closed [proved, computer-assisted]

`second_route/LEMMAS_one_middle.md` proves: **if exactly one square is middle, then total ≤ 2.** D and E are never pushed sideways, so they are free. The Corner Lemma, N6 and the wedge theorem then cover everything except one pair error, which is excluded by hand and by small cell and box checks.

### 6.10 Several middle squares: closed [proof candidate, computer-assisted]

- The proof of 6.9 uses only the edges around one middle square P, so it also applies in classes with several middle squares. This closes the 12 classes 19, 21, 22, 37–42, 55, 58, 66 at all tilts, together with 6.7.
- In the other 18 classes 246 choices are left. All of them contain the 2 × 2 skeleton of `LEMMAS_skeleton.md` (N27), which closes the corner where both tilts are within π/128 of an axis. Cells close everything else.

**With this every one of the 67 classes is closed.** `PROOF_ASSEMBLY.md` gives the whole chain, what each part rests on, and the known weak points. It is a candidate proof without outside review.

## 7. What was missing before 6.10 (kept for the record)

Assume total > 2 and argue by contradiction. Then every three sides sum to more than 1, and S5 allows only the classes with 1, 2 or 3 middle squares.

1. ~~One middle square~~ closed (6.9).
2. ~~Middle tilts below 0.02~~ closed (6.10).
3. ~~Ten classes with two middle squares~~ closed (6.10).

Everything else in the reduction has a hand proof, but no outside review. It relies on Lemma P, Lemma O and the Corner Lemma of this repository.

---

## 한국어 요약

- **지금 상태:** 67가지 유형이 전부 닫혔어요. 외부 검토 전의 증명 후보예요. 전체 흐름은 `PROOF_ASSEMBLY.md`에 있어요. 아래는 처음에 쓰던 (Z) 방식의 기록이에요.
- **(Z):** 어느 세 변의 합도 1을 넘으면, 두 번 가운데인 정사각형(X), 넷이 모두 비는 정사각형(F), 쐐기(W) 중 하나가 있어요.
- **세 경우 모두 합 ≤ 2가 손으로 증명돼 있어요.**
- **일부러 깨려는 탐색:** 첫 탐색(2,492번 출발)은 쐐기 영역에 거의 못 들어가서 근거가 약해요. 실제 쐐기 배치에서 5,520번 다시 출발한 탐색에서도 반례는 없었어요.
- **N12 (손 증명):** 세 변의 합이 모두 1을 넘으면, 가운데 P의 양옆 A와 R은 P와 세로선으로 분리될 수 없어요. 각각 P의 위나 아래에 있어요.
- **N13, N14 (손 증명):** 화살표 조건만 맞으면 D는 저절로 A의 너머에 있고, P와 A를 가르는 선의 기울기도 저절로 맞아요. 그래서 쐐기의 "자리" 조건은 따로 확인할 필요가 없어요.
- **N15, N16 (손 증명):** 표본의 84%를 차지하는 주된 유형은 항상 쐐기 자리에 있어요. 작은 둘 M1, M2 중 하나가 쐐기의 P가 돼요. 이제 크기와 기울기 조건만 남았어요.
- **N17 (손 증명):** 가운데가 하나인 유형은 다섯 개가 다 기울어도 자리 문제가 모두 풀려요. 크기와 기울기 조건만 남아요.
- **27가지 유형은 합 ≤ 2가 증명됐어요(컴퓨터 보조, 유리수로 정확히 검증).** S3으로 닫히는 3가지를 빼면 37가지가 남아요.
- **새 결과 (6.6절, 컴퓨터 보조):** 가운데가 둘 또는 셋인 30가지 중 20가지는, 가운데 정사각형들의 기울기가 모두 축에서 0.02(약 1.15°) 이상 떨어져 있으면 합 ≤ 2예요. 가운데가 셋인 11가지는 전부 여기에 들어가요. 유리수 정확 검증이 아니라 여유를 둔 배정밀도 계산이에요.
- **가운데가 정확히 하나인 유형은 전부 닫혔어요 (`second_route/LEMMAS_one_middle.md`, 컴퓨터 보조).** 남은 건 가운데가 둘·셋인 유형뿐이에요.
- **쐐기 정리 (N22~N26, `second_route/LEMMAS_wedge.md`):** 쐐기 자리에 있으면 크기와 기울기에 상관없이 합 ≤ 2예요. 손 증명에 작은 구간 계산이 두 군데 들어가요. 가운데가 하나인 7가지 유형의 네 위치 중 하나가 닫혔어요.
- **N19~N21 (손 증명, `second_route/LEMMAS_order.md`):** 가운데가 둘·셋인 30가지 유형의 위·아래 선택 2,720개 중 2,386개를 기울기와 상관없이 닫아요. 334개가 남아요.
- **N18 (손 증명):** 이웃 정사각형이 기울어 있어도 쓸 수 있는 높이 부등식이에요.
- **67가지 중 가능한 것(수치):** 39가지는 세 변의 합이 모두 1을 넘는 배치를 못 찾았어요. 가능한 28가지 중 22가지를 따로 뒤졌고, (Z)의 예외는 없었어요.
- **두 갈래:** A와 R이 같은 쪽이면 쐐기, 반대쪽이면 "두 번 가운데"나 "비어 있음"이에요. 표본에서 거의 예외 없이 갈렸어요.
- **유형:** 화살표 그래프로 나누면 9가지뿐이고, 세 가지가 99.9%예요.
- **쐐기 조건:** 크기와 기울기 조건만으로 N8이 나와요(손 증명). 표본 26,310개 중 26,309개를 덮어요. 남은 큰 빈틈은 "나머지는 모두 쐐기 자리에 있다"예요.
- **쐐기의 범위:** 세 변의 합이 모두 1.01 이상이어도 쐐기가 나와요. 1.03 이상에서는 한 번도 안 나왔어요.
- **F1 (손 증명):** "비어 있음"은 k = 2, 3, 4번째 크기에서만 깨질 수 있어요. 실제 쐐기 배치 23,079개에서는 모두 3, 4번째에서 깨졌어요.
- **수치:** 배치 126,024개에서 예외가 없었어요. 서로 독립인 표본은 아니고, 가운데가 셋인 유형은 거의 안 나왔어요.
