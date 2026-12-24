# f(5) = 2: literature check and attempt (2026-12-18)

Prepared by AI Assistant for ROBURa.

## Literature (searched again 2026-12-18)
- erdosproblems.com/106: f(5) = 2 attributed to Newman, personal communication to Erdős (Er94b). No proof given.
- Baek–Koizumi–Ueoro, arXiv 2411.07274: proves g(k²+1) = k for axis-parallel squares only; says the
  rotated case is open. Gives no proof of f(5) = 2.
- Dolan, Math. Gazette 101 (2017) 449–457: short proofs of known results (incl. two squares: s1+s2 ≤ 1);
  the abstract describes the general problem as unsolved; no proof of f(5) = 2 found there.
- Lean repository hsthanb4/jsp-000118-all-k (checked 2026-09-17 per its page): formal counterexamples for
  every k ≥ 4; states explicitly that k = 1, 2, 3 are not resolved by it.
- vibemathed.com/problem/erdos-106: lists only the k = 4 counterexample (first posted 2026-07-29).
Conclusion: no public proof of f(5) = 2 for rotated squares was found.

## What I can prove (rigorous, elementary)
Known inputs: (E) any two squares with disjoint interiors in the unit square have s_i + s_j ≤ 1
(Erdős; proof e.g. in Dolan 2017). (A) area: Σ s_i² ≤ 1. (G) Göbel 1979: five equal squares fit only
if side ≤ 1/(2 + 1/√2) ≈ 0.3694, so s5 ≤ 0.3694.

Lemma (shape of a hypothetical counterexample). If s1 ≥ … ≥ s5 and Σ s_i > 2, then
- s1 + s2 ∈ (0.8, 1], s3 + s4 + s5 > 1;
- s2, s3 ∈ (1/3, 1/2], s4 ∈ (1/4, 1/2], s1 ∈ [0.4, 2/3), s5 ≤ 0.3694.
Proof: by (E), A = s1+s2 ≤ 1, so B = s3+s4+s5 > 1 and s3 > 1/3. Since s2 ≤ s1, s2 ≤ A/2 ≤ 1/2, hence
s3, s4 ≤ 1/2 and s4 + s5 > 1 − s3 ≥ 1/2, so s4 > 1/4. Also B ≤ 3 s2 ≤ 3A/2 and B > 2 − A give A > 0.8,
so s1 ≥ A/2 > 0.4; s1 ≤ 1 − s2 < 2/3. (G) gives s5.

Bound from (E)+(A)+(G) alone: Σ s_i ≤ 2.2280 (numerical optimum at s1=…=s4≈0.4646, s5≈0.3694),
barely below Cauchy–Schwarz √5 ≈ 2.2361. So size inequalities alone cannot reach 2; a real geometric
argument is needed.

## Why the known proofs do not extend to tilted squares
- The axis-parallel proofs (Koizumi–Ueoro lines, Baek lattice count) use, for a square met by a
  vertical line, chord length = side. For a tilted square the chord near a corner can be arbitrarily
  short, so "s ≤ (total chords) − (lines − 1)/k" fails. Example: a square at 45° whose corner just
  touches the line.
- Lattice-point version fails too: a 45° square with half-diagonal 0.51 centred in a unit lattice cell
  meets two vertical and two horizontal lattice lines but contains no lattice point (P+Q−1 = 3 > 0).
- The k = 4 counterexample shows tilting can genuinely beat axis-parallel packings, so a proof for
  k = 2 must use that five squares leave too little room for the "notch" mechanism; it cannot be a
  general rotation-invariant inequality of the axis-parallel type.

## Status
f(5) ≤ 2 was not proved. A realistic route is computer-assisted: use the Lemma above to restrict sizes
(three squares > 1/3, four > 1/4), branch on which pairs are separated by which kind of line and on the
angles of the large squares, and close each branch with interval arithmetic plus an exact local
analysis near the continuous extremal family {1−p, p, p, (1−p)/2, (1−p)/2}, p ∈ [1/3, 1/2], where the
bound is tight. That tight family is the main obstacle for branch-and-bound.

## Second attempt (2026-12-18, 17:00 UTC)
Numerical (local, not proof): starting from the sum-2 packings {1/2,1/2,1/2,1/4,1/4} (two placements)
and the family {1−p, p, p, (1−p)/2, (1−p)/2}, p = 1/3, 0.37, 0.41, 0.45, 0.5, tilting each of the 5
squares in turn and re-optimising everything (`code/k2_check.py`): max total 2 + 1.2e-10 (solver
tolerance). So tilting does not help locally for five squares, consistent with f(5) = 2.

Ideas tried for a short proof, and why each stalls:
1. Pair + triple split. Every sum-2 packing found splits as a pair with sum 1 and a triple with sum 1
   ({1/2,1/2}+{1/2,1/4,1/4}; {2/3,1/3}+{1/3,1/3,1/3}; {1−p,p}+{p,(1−p)/2,(1−p)/2}). But "the three
   smallest of five squares sum to ≤ 1" is false (five equal squares of side 0.3694 give 1.108), so the
   triple bound must depend on the configuration, not on sizes alone.
2. Crofton formula. Total perimeter Σ4s_i equals the measure of lines counted with the number of
   squares they meet, and this is rotation-invariant. f(5) ≤ 2 is equivalent to: lines meeting U meet
   on average at most 2 squares. A per-line bound needs chord = side (true only for squares aligned
   with the line), which is exactly where the axis-parallel proof lives.
3. Weighted pigeonhole / lattice points. Needs a point set where every square of side s (any angle)
   carries weight ≥ s for one common placement; rotated squares can dodge lattice points (example
   above), and the k = 4 counterexample shows no rotation-blind inequality of this type can hold for
   all k. A proof for k = 2 has to use how little room five squares leave.
Result: no short proof found.

## Third attempt: hints from pre-2007 work (2026-12-18)

Prepared by AI Assistant. Labels: [proved], [numerical], [speculation].

### What the older papers contain
- Erdős–Graham 1975, "On packing squares with equal squares": tilting squares can lower the wasted area below what axis-parallel packings allow. This is a warning that tilting can help; it gives no upper-bound method.
- Halász 1984, "Packing a convex domain with similar convex domains" (JCTA 37): constructions only. For squares, parallelograms and triangles the first increase after k = l^2 happens by k = l^2 + 2. Lower bounds f(l^2 + j) >= l + (j-1)/(2l) (j odd) and l + j/(2(l+1)) (j even). For j = 1 his construction gives no gain. No upper-bound argument.
- Erdős 1994 (Math. Pannonica) and Erdős–Soifer 1995 (Geombinatorics 4): problem statements and the report that Newman proved f(5) = 2. Only metadata is online; no review text, no method.
- Dolan 2017 (Math. Gazette 101): short proofs of known results and an asymptotic result; f(5) is not mentioned in the abstract.
- arXiv 2506.23284: equivalence with convergence of the series sum of eps(k); no small-case proofs.
Conclusion: no pre-2007 source shows how an upper bound for tilted squares could be proved. The only published upper-bound tools are Cauchy-Schwarz, the pair lemma (f(2) = 1) and equal-square packing bounds (Göbel).

### Inferred method [speculation]
The pre-computer methods that work for the axis-parallel version (line counting, lattice points) all use "a line meets a square in a chord equal to its side". A short proof from that era most likely either
(a) reduced tilted squares to axis-parallel ones, or
(b) handled only axis-parallel squares.
Route (a) is tried below.

### Lemma B: bounding-box reduction [proved]
Let the squares have sides s_i and tilt angles t_i, and let B_i be the axis-parallel bounding box of square i. B_i is a square of side s_i (cos t_i + sin t_i) >= s_i, and it lies in the unit square.
If the boxes B_1, ..., B_5 have pairwise disjoint interiors, then
  sum s_i <= sum side(B_i) <= g(5) = 2,
where g(5) = 2 is the axis-parallel theorem (Baek–Koizumi–Ueoro, arXiv 2411.07274).
Consequence: any configuration with total > 2 has a tilted square T and another square Q such that Q enters one of the four corner triangles of the box of T. (Those triangles have legs s cos t and s sin t.) This is exactly the "notch" mechanism of the k = 4 counterexample.

### Where it stops
When a neighbour enters a corner triangle, the tilted square loses about s*t at first order and the neighbours gain about the same at first order. The sign is decided at second order. This happened for k = 4 (gain 1.24e-4). For k = 2 the numerical search found nothing above 2 [numerical: 35 SLSQP runs, max 2 + 1.2e-10]. Turning that into a proof needs a case analysis of which neighbours enter which corner triangles. That case analysis was not completed.

### Status
- f(5) <= 2 for tilted squares: not proved.
- Proved here: the necessary-condition lemma (earlier section) and Lemma B. Together, any counterexample must have s2, s3 in (1/3, 1/2], s4 in (1/4, 1/2], s1 + s2 > 0.8, s5 <= 0.3694, and at least one tilted square whose bounding box is entered by another square.

## Fourth attempt: case split by entered corners (2026-12-18)

Prepared by AI Assistant. Notation: T is a square of side s tilted by angle t, c = cos t, si = sin t, in its axis-parallel bounding box of side B = s(c + si). The box minus T is four right triangles BL, BR, TR, TL (legs s*si and s*c). A corner triangle is "entered" if some other square meets its interior.

### Lemma C (one entered corner is free) [proved; exact check code/lemmaC_check.py]
If at most one corner triangle X of the box of T is entered, replace T by the axis-parallel square S' of side s placed in the box corner opposite to X. Then S' lies in T plus the other three triangles, so the new configuration is still valid and the total is unchanged.
Proof for X = TR (other cases by symmetry): S' = [0,s]^2 in box coordinates. TR = {c x + si y >= s(1 + c si)} inside the box. On S' the maximum of c x + si y is s(c + si), and (1 + c si) - (c + si) = (1 - c)(1 - si) >= 0. So S' misses the interior of TR.
Check: 4000 random rational angles x 4 corners, 0 failures; negative control (S' at the same corner) overlaps 2000 of 2000.
Consequence: repeating this lowers the number of tilted squares each time. So any configuration with total > 2 can be turned, with the same total, into one where EVERY tilted square has at least two entered corners.

### Lemma D (two adjacent entered corners cost only second order) [proved; code/lemmaD_check.py]
If only two adjacent corners (say BL and TL) are entered, an axis-parallel square of side s * max(c, si) fits in T plus BR plus TR:
  side s*c: [s*si, B] x [0, s*c] (x >= s*si misses BL; its top-left corner lies below the TL edge y = s*c + x*si/c);
  side s*si: [s*c, B] x [s*c, B] (misses BL and TL entirely).
Other adjacent pairs follow from the 90-degree rotation of the box, which maps T to itself.
The loss s(1 - max(c, si)) is about s t^2 / 2, second order. Check: 3000 angles x 4 pairs, 0 failures.
If the two entered corners are opposite (BL and TR), every axis-parallel replacement loses at first order (the free middle strip has width s(c - si)).

### Lemma E (two adjacent corners need two different squares) [proved]
One convex square Q cannot enter both BL and TL. Interior points p in BL and q in TL have x > 0 and lie on opposite sides of the height y = s*c of the left vertex of T. The segment pq crosses that height at some x* in (0, max(s*si, s*c)], and that point is inside T (T's chord at that height runs from x = 0 to x = s*c + s*si^2/c). So Q would meet the interior of T.

### The k = 4 counterexample fits this exactly
Its tilted square has exactly two entered corners, BL (entered by square 6) and TL (entered by square 11): adjacent, by two different squares. Lemma D's loss there is 0.00135; the neighbours gain 0.00148, net +1.24e-4.

### What is left for f(5) <= 2
Every tilted square has >= 2 entered corners, and adjacent pairs need two different intruders. The open case is the second-order balance: show that for 5 squares the intruders' gain never beats the loss s(1 - max(c, si)). Not proved.

### More numerics [numerical]
L-shaped equality family (1-w, w, w, w, 1-2w), w = 0.36, 0.40, 0.44, 0.48, two placements of the last square, tilting each square in turn: 40 SLSQP runs, maximum 2 + 8.6e-11 (solver tolerance). Results in code/k2_lfamily_results.txt.

## Fifth attempt: line counting with ONE tilted square (2026-12-21)

Prepared by AI Assistant. Setting: k^2 + 1 squares, all axis-parallel except one tilted square T (side s, angle t, c = cos t, si = sin t). Box of T: [x0, x0+B] x [y0, y0+B], B = s(c + si), excess e = B - s = s(c + si - 1) > 0.
Let O be the union of the other squares. phi(x) = B - (length of {y in [y0, y0+B] : (x, y) in O}), the free vertical length of the box at x. psi(y) is the same for horizontal lines.

### Theorem 1 [proved]
If there is an interval J of length s inside [x0, x0 + B] with phi(x) >= s for every x in J (or the same for psi), then the total side length is at most k.
Proof (a modification of the Koizumi–Ueoro line-counting proof, arXiv 2411.07274):
Use lines x = a + j/k, j = 0..k-1, a uniform in [0, 1/k). For an axis square, m_i = number of lines meeting its x-projection; for T, m_T = number of lines meeting J (half-open intervals). E[sum m] = k(sum d_i + s). If the total exceeds k, pick a with sum m >= k^2 + 1.
On each line, give T the free chord phi (the box minus the other squares). These chords and the other squares' chords are disjoint, so all chords together are at most k.
Per-square inequality d <= chords + (1 - m)/k:
- axis squares: as in Koizumi–Ueoro;
- T, m_T = 0: if s > 1/k then J contains a line point, so s <= 1/k <= chords + 1/k;
- T, m_T = m >= 1: chords >= m s, and m s >= s + (m-1)/k because m >= 2 forces s = |J| > (m-1)/k.
Summing: total <= k + (k^2 + 1 - sum m)/k <= k. Contradiction.

### Which configurations escape Theorem 1
Each other square meets the box only inside one corner triangle, so its part in the box lies in a rectangle anchored at that box corner with far corner (p, r), where p/(leg along x) + r/(leg along y) <= 1.
- Single-piece lemma [proved]: a piece cannot have both p > e and r > e, because (c + si - 1)(1/si + 1/c) > 1 is equivalent to (1 - c)(1 - si) > 0.
- Hence, with one square per entered corner [proved by checking the cases]:
  - 0 or 1 entered corner: Theorem 1 applies (same conclusion as Lemma C).
  - two opposite corners: Theorem 1 applies (one of the two families always works).
  - two adjacent corners: Theorem 1 applies, EXCEPT the residual case R: both pieces reach deeper than e perpendicular to the shared side of the box, and their thicknesses along the shared side add to more than e.
- Not yet classified: three or four entered corners, several squares in one corner, and two or more tilted squares.

### The k = 4 counterexample is exactly case R [exact check: code/certificate.py]
Its tilted square has e = 0.020223. Square 6 has p = 0.020348 > e (by 0.6%), square 11 has p = 0.0875 > e, and r1 + r2 = 0.020347 > e (by 0.6%). Neither family gives a certificate, as Theorem 1 requires.
Soundness test (code/certificate_test.py): 421 valid configurations near the counterexample (4 angles, 169 parameter shifts). 420 have a certificate and all of those have total <= 4. The one without a certificate is the only one above 4.

### Status for f(5) <= 2
- Proved: f(5) <= 2 for configurations with exactly one tilted square whose box is entered at <= 2 corners by single squares, outside case R.
- Open: case R, the other cases listed above, and configurations with several tilted squares.

## Sixth attempt: case R (2026-12-21)

Prepared by AI Assistant.

### Theorem 1' (stronger form of Theorem 1) [proved; code/certificate2.py]
The proof of Theorem 1 never uses that the strip lies inside the box of T, nor that T's own chord is counted. Give T the whole free region (the unit square minus the other, axis-parallel squares). Then:
If some vertical strip J of width s anywhere in [0,1] has free length (1 minus the length covered by the other squares) >= s on every vertical line in J, or the same holds for a horizontal strip, then the total is at most k.
Proof: identical to Theorem 1; the free region is disjoint from the other squares, which is all the chord count needs.
Checks: the k = 4 counterexample still has no certificate in either direction (as it must). In the 421-configuration test, 420 have a certificate and all are <= 4; the one without is the counterexample.

### What case R needs, in these terms [proved restatement]
With one tilted square T (side s) and 4 axis-parallel squares, a configuration with total > 2 must block every strip in both directions:
- every vertical strip of width s contains a line on which the 4 axis squares cover more than 1 - s;
- the same for horizontal strips.
On the columns where T's own chord is >= s (an interval of length s(c + si - 2 c si)) the free length is automatically >= s. So the blocking must happen within s((1 - c)(1 - si) + c si) (about s t) of that interval, on both sides of it or on one side, in both directions at once.

### Where it stops
Turning that into a contradiction needs to know how the other 4 squares sit around T. Case R (two flat squares above and below T's corner) is exactly the shape in which they block both directions; for k = 4 that is how the counterexample works. The size conditions for f(5) (s2, s3 > 1/3, s4 > 1/4) did not give a contradiction by themselves, because the blocking is local to T's corner and does not fix the sizes of the two flat squares.
Not proved: case R for k = 2, 3+ entered corners, several squares in one corner, 2+ tilted squares.

## Seventh attempt: necessary conditions inside case R, k = 2 (2026-12-21)

Prepared by AI Assistant. Same setting: one tilted T, box [x0, x0+B] x [y0, y0+B], Q1 enters BL and Q2 enters TL (only these enter the box), pieces (p1, r1), (p2, r2) with p_i > e >= r_i and r1 + r2 > e. X, Y are the other two squares.
[proved]
- Q1 is not inside the box (its side d1 >= p1 > e >= r1), so Q1 crosses the bottom edge of the box with its top edge at y0 + r1; likewise Q2 crosses the top edge with its bottom edge at y0 + B - r2.
- With only Q1 and Q2 in the box, the only windows that can fail are: vertical [x0+e, x0+B] (fails only on columns where both Q1 and Q2 sit), horizontal [y0, y0+s] (fails only on rows of Q1), horizontal [y0+e, y0+B] (fails only on rows of Q2). So a configuration with no certificate has
  (V)  a column x* in [x0+e, x0+min(p1,p2)) where X, Y cover more than (1 - s) - d1 - d2 outside the box,
  (H1) a row y1 in [y0, y0+r1) where X, Y cover more than (1 - s) - d1,
  (H2) a row y2 in (y0+B-r2, y0+B] where X, Y cover more than (1 - s) - d2.
- Equivalently, the part of each of these lines left uncovered outside Q1, Q2 and the box is less than r1 + r2 - e (column) and p_i - e (rows), all at most about s t.
- Any three squares have total <= 3/2 (from the pair lemma: the smallest of three is <= 1/2). So in a counterexample every two squares sum to more than 1/2; in particular d1 + d2 > 1/2.
Not done: showing that two squares X, Y cannot fill those three lines almost completely while the total stays above 2. This is a finite case split on where X and Y sit (left of Q1, right of the box, below Q1, above Q2); it was not finished.

## Eighth attempt: computer-assisted search with exact fixed-angle models (2026-12-21)

Prepared by AI Assistant. Code in code/caseR/.

### The model [proved reformulation]
Fix the angle of every square. Two convex polygons have disjoint interiors iff they are separated along one of their edge normals. For fixed angles each such separation is ONE linear inequality in the positions and sides, and containment in the unit square is linear too. So "maximum total side length of 5 squares with these fixed angles" is a mixed-integer linear program (binaries choose the separating normal for each pair). For a fixed angle this model is exact, not a relaxation.
- code/caseR/lp_model.py: case R only (one tilted square, Q1/Q2 in the two left corners, X, Y outside the box), all 16384 separation patterns as LPs.
- code/caseR/milp_one_tilt.py: one tilted square, all positions (each axis square either outside the box or beyond one of T's four edge lines).
- code/caseR/milp_general.py: any fixed angles for all squares.
Validation: the exact k = 4 counterexample (17 squares) is feasible in milp_one_tilt.py and milp_general.py at its angle, and becomes infeasible when the tilted square is enlarged by 0.1%. Asking the MILP to rediscover a k = 4 total above 4 from scratch did not finish (best 3.52 after 50 minutes; 17 squares is too large for the solver), so that validation is inconclusive.

### Results [numerical; HiGHS, optimality gap 1e-9; NOT a proof]
- Case R model (lp_model.py), 12 angles from 0.001 to 0.785: maximum exactly 2 at every angle, reached only with the tilted square shrunk to size 0.
- One tilted square, full model, 16 angles x 6 lower bounds on its side (96 runs, all solved to optimality): every maximum is below 2. Largest 1.9999999939 (angle 0.002, side 0.005). The shortfall grows like 0.3 to 0.5 x s x t^2, i.e. close to the straightening loss s(1 - cos t) of Lemma D: neighbours can win back only part of it.
- Two tilted squares (each side >= 0.02), 21 angle pairs, all solved to optimality: every maximum below 2 (largest 1.99943).
- Three tilted squares: the solver did not finish. Best layouts found 1.963 to 1.978, but the proven upper bound after 15 minutes was only 2.057 for angles (0.1, 0.6, 0.2), so this says nothing either way. Four and five tilted squares were not run to completion.

### What a real proof along these lines would need
1. Cover ALL angles, not samples: split angle space into intervals and use interval-valid (relaxed) coefficients. Because the shortfall is only about 0.4 s t^2, intervals must shrink like t^2 near 0, and the range t -> 0 needs a separate asymptotic argument (second-order expansion, as in Lemma D).
2. Exact (rational) verification of every LP/MILP certificate, instead of floating-point solver output.
3. Faster handling of 3 to 5 tilted squares (symmetry reduction, the size lemma s2, s3 > 1/3, s4 > 1/4 as extra cuts).

## Ninth attempt: 3 to 5 tilted squares, feasibility form (2026-12-21)

Prepared by AI Assistant. Code: code/caseR/milp_feas.py, results code/caseR/feas_results.txt.
Question asked at fixed angles: is there ANY layout with total > 2? Extra cuts valid for every counterexample (proved earlier): pair lemma d_i + d_j <= 1, any two sides sum > 1/2 (any three sum <= 3/2), at least three sides > 1/3, every side < 2/3. With these cuts the solver usually decides in seconds to minutes.
[numerical, HiGHS; NOT a proof]
- 3 tilted: (0.1, 0.6, 0.2), (0.3, 1.1, 0.7), (0.2, 0.2, 0.2), (0.05, 0.05, 0.05), (0.785, 0.785, 0.785): no layout above 2. (0.6, 0.3, 1.3): undecided after 500 s.
- 4 tilted: (0.1 x4), (0.3 x4), (0.2, 0.5, 0.9, 1.3): no layout above 2.
- 5 tilted: (0.1 x5), (0.3 x5), (0.15, 0.4, 0.7, 1.0, 1.3): no layout above 2.
- Robustness: asking for total > 2.0001 instead of > 2 + 1e-6 gives the same answers; with all squares axis-parallel the "> 2.0001" question is infeasible, as it must be (g(5) = 2). With "> 2 + 1e-6" and all axis-parallel the solver reports a numerical error, so verdicts that close to 2 should be read with the 1e-4 margin. Asking for total > 1.95 at (0.1, 0.6, 0.2) finds a layout (1.965), so the model is not trivially infeasible.
Not done: the analytic "large tilt => empty space >= 0.2" argument, and all angles rather than samples.

## Tenth attempt: one tilted square, all angles in [0.02, pi/2 - 0.02] (2026-12-21)

Prepared by AI Assistant. Code: code/caseR/milp_interval.py, code/caseR/cover_one_tilt.py; intervals in code/caseR/cover_progress.txt.
### Interval relaxation [proved: it is a valid relaxation]
For t in [tl, th] (0 < tl <= th <= pi/4) the exact fixed-angle model is relaxed as follows; every layout with an angle in the interval satisfies the relaxed constraints:
- box side Bs is a variable with s(cos t + sin t)_min <= Bs <= s(cos t + sin t)_max;
- an axis square separated from T by an edge line has its relevant corner at offsets X, Y >= 0 from the box sides, and the edge condition reads X/sin t + Y/cos t <= s (or with sin and cos swapped). Since 1/sin t >= 1/sin(th) and 1/cos t >= 1/cos(tl), this implies X cos(tl) + Y sin(th) <= s sin(th) cos(tl) (multiplied out so that the big-M constant stays valid);
- (if X < 0 or Y < 0 the square is separated by a box side instead, which is another option of the model).
For tl = th the relaxed model gives the same values as the exact model (checked at t = 0.1, 0.4, 0.7).
### Result [numerical: HiGHS, floating point; NOT yet a proof]
- 142 consecutive intervals cover [0.02, pi/4] with no gaps. On each, the maximum total over all layouts with T's side s >= 0.01 is below 2 - 1e-7 (largest 1.99999986 on [0.020125, 0.0203125]). By reflection, angles in [pi/4, pi/2 - 0.02] are covered too.
- So, up to solver tolerance: with exactly one tilted square, angle in [0.02, pi/2 - 0.02] and side >= 0.01, the total is < 2.
### Still needed for a proof of the one-tilted case
1. Angles below 0.02 (shortfall only about 0.3 s t^2): needs an analytic second-order argument.
2. Tilted side below 0.01.
3. Exact verification instead of floating point (e.g. an exact MILP solver or rational re-checking of every leaf LP).

## Eleventh attempt: analytic routes for 3 to 5 tilted squares (2026-12-21)

Prepared by AI Assistant.
### Route 1: empty space [why it falls short]
Sum > 2 forces W = 1 - sum s_i^2 < 1/4 - sum (1/2 - s_i)^2, and for sizes allowed in a counterexample the right side can be about 0.23. Empty space that tilted squares are forced to leave is much smaller: the corner triangle a square of side s and tilt t leaves at a corner of the unit square has area s^2 sin(2t)/4, at most about 0.016 for s <= 1/2, and only about s^2 t/2 for small t. So empty space alone cannot reach the needed amount, even for large tilts.
### Route 2: Lemma C reduction [proved pieces, route blocked]
- Lemma C (straighten a tilted square whose box is entered at <= 1 corner, no loss) holds whatever the other squares' angles are. So a counterexample with the fewest tilted squares has every tilted square entered at >= 2 corners.
- [proved] One convex square cannot enter two OPPOSITE corner triangles of the same tilted square T either: both triangles lie in the slab between the lines through T's other two sides, and a segment inside that slab going from one triangle to the opposite one crosses T. Together with Lemma E: every entered corner of T is entered by a different square.
- Blocked: this gives no contradiction for 3 or more tilted squares. A rotated 2 x 2 grid (all squares at the same tilt) has every square entered at two corners by its neighbours. Such layouts are far below 2, but excluding them needs a quantitative argument, which is again the hard part.
### Status
3 to 5 tilted squares: only numerical evidence (11 of 12 sampled angle sets have no layout above 2). No analytic proof.

### Route 3: line counting with several tilted squares [proved tools; no full proof]
- Theorem 1'' [proved]: let T_1..T_m be the tilted squares. If there are pairwise disjoint regions E_1..E_m, each disjoint from every square other than T_j, and for each j a vertical (or each j a horizontal) strip J_j of width s_j such that E_j has length >= s_j on every line through J_j, then the total is at most k. (Same proof as Theorem 1: on each line the chords of the axis squares and of all E_j are disjoint.)
- Corner lemma [proved]: inside the box of a tilted T (side s, c = cos t, si = sin t, e = s(c + si - 1)), whatever squares (tilted or not) occupy ONE corner triangle, the columns where they cover more than e have total width at most s si (1 - si)/c or s c (1 - c)/si (depending on the corner), and both are <= e because e - s si(1 - si)/c = s(1 - c)(1 - si)/c >= 0 and e - s c(1 - c)/si = s(1 - c)(1 - si)/si >= 0. Same for rows. So a single entered corner never blocks a strip; blocking needs two corners on the same side of the box filled together.
- Blocked: with 3 or more tilted squares, neighbouring tilted squares can fill whole corner triangles (a square at the same tilt lying flush along T's side covers that triangle completely), and then both strip directions can fail for T. A proof would have to choose the regions E_j for several squares at once, and I did not find a way to do that in general.

### Tilted pair lemma (one tilted, one axis-parallel) [proved; matches the exact model]
If a square of side a tilted by t (c = cos t, si = sin t) and an axis-parallel square of side b have disjoint interiors in the unit square, then
  a + b <= 1 - a (1 - c)(1 - si)/(c + si).
Proof: if they are separated by a side of the tilted square's box, b <= 1 - a(c + si), which is smaller. Otherwise the axis square lies beyond one edge line of the tilted square, say the bottom-left one; its top-right corner is at offsets X, Y >= 0 from the box corner with X/(a si) + Y/(a c) <= 1, and it fits in the unit square only if b <= (1 - a(c + si)) + min(X, Y). The largest min(X, Y) on that segment is a c si/(c + si). The other edges are the same by symmetry. Equality is reached, so the bound is sharp.
Check: the fixed-angle MILP gives exactly this value at (t, a_min) = (0.3, 0.5), (0.1, 0.4), (0.6, 0.3) (differences about 4e-15).
The loss is about a t^2/2 for small t: second order, the same order as everywhere else in this problem.

### Why 3 to 5 tilted squares are not easier [assessment]
Every approach above is blocked by configurations that are close to an axis-parallel equality configuration with SMALL tilts. There the possible gain from tilting and every forced loss are both second order (about s t^2), whatever the number of tilted squares. So splitting by the NUMBER of tilted squares does not remove the hard part; splitting by tilt SIZE (small vs not small) is the natural line, and the small-tilt part is a second-order stability statement around the whole family of equality configurations of g(5) = 2.

## Twelfth attempt: order of the loss for several tilted squares, and the equality set (2026-12-21)

Prepared by AI Assistant. Code: code/caseR/order_test.py, code/caseR/equality_sample.py.
### Loss is second order for 1, 2 and 3 tilted squares [numerical, all solved to optimality]
Best total with m squares tilted by tau (each tilted side >= 0.05), shortfall 2 - max:
- m = 1: about 0.025 tau^2 (= s tau^2/2 at s = 0.05, i.e. exactly the straightening loss; neighbours win back nothing here).
- m = 2, equal tilts: about 0.24 tau^2; tilts (tau, 2 tau): about 0.75 tau^2.
- m = 3, equal tilts: about 0.54 tau^2.
(tau = 0.005, 0.01, 0.02, 0.05; the ratio shortfall/tau^2 is nearly constant, shortfall/tau goes to 0.) So more tilted squares give a bigger constant, but NOT a first-order loss. Any proof for small tilts, whatever the number of tilted squares, has to compare second-order terms.
### Answer to "how much area does a tiny rotation waste"
A square of side s turned by a small tau needs a bounding box of side s(cos tau + sin tau), about s(1 + tau), and its four corner triangles have total area s^2 sin(2 tau), about 2 s^2 tau: first order. But neighbours can partly fill those triangles, and near the configurations with total exactly 2 the total side length is stationary, so the loss in total side length is only second order (about s tau^2/2 per tilted square at best).
### The axis-parallel equality set of g(5) = 2 [numerical sampling]
Optimising 120 random linear objectives over axis-parallel layouts with total = 2 only ever hit three side multisets:
  (1/2, 1/2, 1/2, 1/2, 0), (2/3, 1/3, 1/3, 1/3, 1/3), (1/2, 1/2, 1/2, 1/4, 1/4).
The known one-parameter families join them: (1-w, w, w, w, 1-2w) for w in [1/3, 1/2] and (p, p, 1-p, (1-p)/2, (1-p)/2) for p in [1/3, 1/2].
### What a proof of the small-tilt case would need
1. Prove that these families are ALL axis-parallel layouts with total 2 (sampling is not a proof).
2. Near every point of these families, show that tilting squares by small angles (and moving everything slightly) changes the best total by -Q(tilts) + higher order, with Q positive definite; the numbers above suggest Q's coefficients are 0.02 to 0.8 per unit tau^2.
3. Combine with a uniform bound away from the families (compactness plus the interval computations) to cover all tilts.
None of these three steps is done.

## Thirteenth attempt: Step 1, all axis-parallel 5-square layouts with total exactly 2 (2026-12-21)

Prepared by AI Assistant. Code: code/caseR/eq_enum.py, eq_face_check.py, eq_vertices.py, eq_tetra_check.py.
### Method [computer-assisted, floating-point LP]
Every axis-parallel layout has, for each of the 10 pairs, a direction (left/right/below/above) in which the pair is separated. For each of the 4^10 = 1,048,576 direction patterns the maximum total is an LP (labels sorted so d1 >= ... >= d5). All were solved: 10,272 patterns reach total 2 (none exceed 2, as g(5) = 2 requires).
### Result
Sorted side vectors of total-2 layouts fill exactly the tetrahedron with vertices
  A = (1/2, 1/2, 1/2, 1/2, 0), B = (1/2, 1/2, 1/2, 1/4, 1/4), C = (1/2, 1/2, 1/3, 1/3, 1/3), D = (2/3, 1/3, 1/3, 1/3, 1/3).
- Inside: for all 10,272 patterns, the total-2 face satisfies the two affine equations of the tetrahedron's hull and all four barycentric coordinates are >= 0 (largest violation 7.8e-16).
- Whole tetrahedron reached: 152 patterns have a 3-dimensional total-2 face whose extreme points are A, B, C and D.
- This CORRECTS the earlier "two families" picture (Twelfth attempt): those were only the edges D-A, (1-w, w, w, w, 1-2w), and D-B, (1-p, p, p, (1-p)/2, (1-p)/2). Example of an interior point: (0.6, 0.4, 0.4, 0.3, 0.3) = 0.4 B + 0.6 D (left column 0.6 and 0.4 stacked, right column of width 0.4 holding 0.4, 0.3, 0.3).
### Meaning for the small-tilt step
The set where tilting has to be compared at second order is 3-dimensional in sizes (plus position freedom), not two curves. Step 2 (second-order loss near this set) is correspondingly larger.

## Fourteenth attempt: Step 2 numerics with 4 and 5 small mixed tilts (2026-12-21)

Prepared by AI Assistant. Code: code/caseR/order_test2.py, feas_small.py.
Two random tilt directions each for 4 and 5 tilted squares (mixed turning directions), tilt scale 0.01 to 0.05, tilted sides >= 0.05:
- best layouts found: 1.9935 to 1.9994, all below 2;
- but the solver could neither finish the maximisation (upper bound stuck near 2.6 after 250 s) nor decide "is there a layout above 2" within 250 s. Near-degenerate small mixed tilts are too hard for this MILP within the 10-minute limits here.
So Step 2 has numerical support only for 1 to 3 tilted squares (shortfall about 0.02 to 0.8 x tau^2), not yet for 4 or 5.

## Fifteenth attempt: the exact extremal value with ONE tilted square (2026-12-21)

Prepared by AI Assistant.
### Observation [numerical, 95 of 96 runs to 1e-8]
With one tilted square (side s, angle t, c = cos t, si = sin t) and four axis-parallel squares, the maximum total found by the exact fixed-angle MILP equals
  2 - s (1 - c)(1 - si)/(c + si)
for every run in code/caseR/milp_scan.txt (t from 0.002 to 0.785, s from 0.005 to 0.3; differences below 1e-13 except one). The single exception (t = 0.002, s = 0.4995) is a solver artefact: rechecking its layout exactly shows an overlap of 8e-7. Direct runs with s fixed: the formula holds at s = 0.3 and 0.45; at s = 0.49, 0.5, 0.55 the maximum is clearly LOWER (for t = 0.05, 0.1, 0.2).
### The extremal layout
Example t = 0.1, s = 0.3: squares 0.48639 (bottom-left), 0.51361 (top-left), 0.48639 (top-right) form three cells of a near 2 x 2 grid; the bottom-right cell is a square region of side W = 0.51361 holding the tilted square and a small axis square (0.212377) in its corner, poking into the tilted square's box corner. Inside that cell the pair is exactly extremal for the tilted pair lemma (scaled to side W): s + q = W - s (1 - c)(1 - si)/(c + si).
So the best one-tilted layouts are the equality layout B-type (three big squares plus a cell holding two squares) with the tilted square inside the two-square cell, and the shortfall is exactly the tilted pair lemma's.
### Gain fraction
Measured against the straightening loss s(1 - c): neighbours win back the fraction 1 - (1 - si)/(c + si) (about 2t for small t; 0.18 at t = 0.1, 0.79 at t = pi/4). In the k = 4 counterexample the neighbours win back 109% of the loss.
### Conjecture (sharp) and what it suggests
Conjecture: with exactly one tilted square, total <= 2 - s (1 - c)(1 - si)/(c + si), with equality only for the layout above (for s up to about 0.45).
Suggested proof route: reduce to the tilted pair lemma inside one cell of the line-counting structure. Not done.
With two tilted squares the shortfall is larger than the sum of the two pair-lemma terms (e.g. 5.7e-4 vs 1.1e-4 at t = 0.05, s = 0.05), so the formula is not additive.

## Sixteenth attempt: a sharp line-counting theorem for one tilted square (2026-12-21)

Prepared by AI Assistant. Notation: phi = (1 - c)(1 - si)/(c + si), s' = s(1 + phi), e' = B - s' where B = s(c + si).
### Identity [proved, algebra]
e' = s c si/(c + si). Indeed (c + si)(c + si - 1) - (1 - c)(1 - si) = c si. This is exactly the largest min(X, Y) in the tilted pair lemma.
### Theorem 1* [proved; same proof as Theorem 1']
With one tilted square T and the other squares axis-parallel: if some vertical (or horizontal) strip of width s' has, on every line through it, at least s' of length not covered by the other squares, then
  (sum of the other sides) + s <= k - s phi   (for k^2 + 1 squares; for 5 squares: total <= 2 - s phi).
Proof: run Theorem 1' with the number s' in place of s (the free region is disjoint from the other squares; m = 0 needs s' <= 1/k or J contains a line point; m >= 2 needs s' > (m-1)/k, both as before).
### Sharpness [checked]
In the extremal layout of the Fifteenth attempt the certificate holds with equality, so Theorem 1* gives exactly the conjectured maximum 2 - s phi. In 108 near-optimal layouts (total >= 2 - s phi - up to 0.02; t from 0.05 to 0.7, s from 0.05 to 0.45) a strong certificate always exists (code/caseR/strong_cert_test.py).
### Which layouts escape Theorem 1* [proved, same case analysis as before with e' instead of e]
- Single-piece lemma becomes TIGHT: a piece in one corner triangle has p/(s si) + r/(s c) <= 1, and p = r = e' lies exactly on that line. So every piece has p <= e' or r <= e'.
- Corner lemma still holds: one corner (any shapes) blocks columns of total width at most s si(1 - si)/c <= e', because (1 - si)(c + si) <= c^2 is equivalent to (1 - c)(1 - si) >= 0.
- Hence, with one square per entered corner and at most two entered corners, the only escaping case is R': two adjacent corners, both pieces deeper than e' perpendicular to the shared side, with thicknesses adding to more than e'.
### Status
Proved: one tilted square, total <= 2 - s phi(t), except case R', three or four entered corners, and several squares in one corner. The value 2 - s phi is attained, so the bound is sharp. Open: those cases (then also several tilted squares).

## Seventeenth attempt: case R' (one tilted square), reduced to one sub-case (2026-12-21)

Prepared by AI Assistant. Setting: one tilted T (side s, u = c + si, B = s u, s' = s(1 + phi), e' = B - s' = s c si/u), axis squares Q1, Q2, X, Y. Case R' (left pair, one piece each): Q1 enters BL with piece corner (p1, r1), Q2 enters TL with (p2, r2), p_i > e' >= r_i, r1 + r2 > e'; X, Y do not meet the box. Assume Theorem 1* gives no certificate; we show total <= 2 - s phi except in one sub-case.
### Two forced lines [proved]
- Column: the window [x0 + e', x0 + B] contains columns where both pieces sit (because min(p1, p2) > e'); a column with one piece keeps in-box free length >= B - e' = s'. So some column x* in the both-pieces zone has global free length < s'. On it, from bottom to top: (below Q1: length Dcol), Q1 (d1), the gap B - r1 - r2 inside the box, Q2 (d2), (above Q2: Ucol). Hence d1 + d2 = 1 - B + r1 + r2 - Dcol - Ucol.
- Row: the window [y0, y0 + s') avoids the rows of Q2 (since r2 <= e'), and rows without a piece keep free length B >= s'. So some row y* in [y0, y0 + r1) has global free length < s'. On it: (left of Q1: Lrow = x0 + p1 - d1), Q1 (d1), the box part B - p1, (right of box: R = 1 - x0 - B).
- Q1's bottom is below y0, so a square below Q1 on column x* is not on row y*; a square above Q2 is not on row y* either.
### Bound [proved]
total = s + d1 + d2 + dX + dY <= s + 1 - B + r1 + r2 + dX [X not on column x*] + dY [Y not on column x*], because a square on column x* covers its full side there.
Using r1 + r2 <= 2 e' and u - 1 + 1/u = phi + (u^2 + 1)/(2u):
- X and Y both on the column: total <= 1 + s - B + 2e' < 2 - s phi.
- Exactly one (Y) on the column, X on the row: dX <= Lrow + R, so total <= 2 + s - 2B + 2e' + (p1 - d1) <= 2 - s(u - 1 + 1/u) < 2 - s phi.
- Neither on the column, both on the row: dX + dY <= Lrow + R, same bound.
- Nothing on the row except Q1 (covers the cases "one on the column, the other off the row" and "neither anywhere"): the row's free length is 1 - d1 < s', so d1 > 1 - s - s phi, contradicting the tilted pair lemma for Q1 and T (d1 + s <= 1 - s phi).
### Remaining sub-case of R' [open]
Neither X nor Y on column x*, exactly one of them (X) on row y*, the other (Y) on neither line. Then Q1 and Q2 almost fill column x* (Dcol + Ucol < r1 + r2 - e' <= e') and X almost fills the rest of row y* on one side. Y must sit left of the box between Q1 and Q2, above the box, or below it; a size bound on Y in each region is needed.

## Eighteenth attempt: case R' closed by "four sides" balancing (2026-12-21)

Prepared by AI Assistant. Same setting as the seventeenth attempt. Write L = x0, R = 1 - x0 - B, D = y0, U = 1 - y0 - B, so L + R = D + U = 1 - B. Recall B - s - s phi = e' (identity).
### Tools [proved]
- Chain lemma: if three of the axis squares have pairwise disjoint x-projections (or y-projections), their sides sum to <= 1; the fourth axis square has side <= 1 - s - s phi (tilted pair lemma). So total <= s + 1 + 1 - s - s phi = 2 - s phi.
- Side bounds: Q1: d1 <= L + p1 (left edge >= 0) and d1 <= D + r1 (bottom >= 0). Q2: d2 <= L + p2 and d2 <= U + r2. A square avoiding the box lies in one of the half-planes left/right/below/above the box, so its side is <= L, R, D or U respectively.
- Balanced sum: choosing one bound per square with as many L as R and as many D as U gives d1+d2+dX+dY <= 2 - 2B + P, P one of p1+p2, r1+p2, p1+r2, r1+r2. Each P <= B + e' (pieces lie in the corner triangles: p1 + p2 <= s sin t + s cos t = B, r_i <= e'). Hence total <= s + 2 - 2B + B + e' = 2 - s phi.
### The sub-cases [proved]
X meets row y*, which lies inside the box rows, so X is left (then X is left of Q1 on that row: dX + d1 <= L + p1) or right of the box. Q1 is below Q2 (both on column x*).
- X right: Y right (Q1:L, Q2:L), Y above (Q1:D, Q2:L), Y below (Q1:L, Q2:U), Y left (X:R, Y:L, column d1 + d2 <= 1 - B + r1 + r2). All balanced.
- X left, Y right: dX + dY <= L + R, plus the column bound. Balanced.
- X left, Y below: Y below Q1 or Y right of Q1 gives a chain (Y<Q1<Q2, X<Q1<Y); Y above Q1 is impossible; so Y is left of Q1. Y and X x-disjoint: chain with Q1. Otherwise Y is below X; X below Q2 gives the chain Y<X<Q2; X left of Q2 gives dY <= D, d2 <= U + r2, dX + d1 <= L + p1: balanced with P = p1 + r2.
- X left, Y above: Q2 above-chain Q1<Q2<Y; Y left of Q2 gives dY + d2 <= L + p2 and dX + d1 <= L + p1, total <= s + 2L + B <= 2 + s - B <= 2 - s phi. Y right of Q2: Y right of Q1 gives the chain X<Q1<Y; otherwise Y is above Q1. Then X left of Q2 gives the chain X<Q2<Y; X below Q2 gives dX + d2 <= 1, d1 <= D + r1, dY <= U, so total <= 2 + s - B + r1 <= 2 - s phi since r1 <= e' = B - s - s phi.
- X left, Y left: Y above Q2 or between Q1 and Q2 or below Q1 gives a chain in y; Y left of Q2 gives dY + d2 <= L + p2 with dX + d1 <= L + p1; otherwise Y is left of Q1 and below Q2: x-disjoint from X gives a chain with Q1, stacked with X gives either a y-chain with Q2 or (X left of Q2) dX + d2 <= L + p2, dY + d1 <= L + p1.
Every arrangement is covered, so case R' satisfies total <= 2 - s phi. A small MILP relaxation of this sub-case (code/caseRp/milp_sub.py, with and without the chain cuts) agrees on a grid of (s, t).

## Nineteenth note: overlap with Haobo Yang, arXiv 2608.13595 (2026-12-21)

Prepared by AI Assistant. Yang ("Three Squares in a Rectangle", v2 2026-08-27) proves, with arbitrary rotations allowed, that every five-square packing of the unit square with an axis-parallel guillotine cut has total side length <= 2 (via the exact maximum G3(x) for three squares in a 1 x x rectangle). The general f(5) = 2 is not claimed there. The abstract page does not spell out the cut definition; read here as a full axis-parallel line meeting no square interior.
- Consequence: f(5) = 2 is reduced to layouts WITHOUT an axis-parallel guillotine cut. All remaining work (one, two, three to five tilted squares) can assume that.
- One tilted square: the extremal layouts found (three big squares in three cells of a 2 x 2 arrangement, T and a small square in the fourth cell) do have a guillotine cut (the line between the two columns or the two rows), so Yang already gives total <= 2 there; our extra content is the exact value 2 - s phi(t) and the non-guillotine layouts.
- Escapes from our simple certificates with one tilted square (code/foursides/cert_search.py, layouts where neither Theorem 1* strips, nor a balanced four-sides bound, nor the chain lemma applies): on a grid of (s, t) their totals stay below 2 - s phi by at least about 0.009 in the multi-piece case; a separate simple argument is still needed for them.

## Twentieth attempt: one tilted square covered by three proved certificates (2026-12-21)

Prepared by AI Assistant. Code: code/foursides/cert_search.py, grid_all.py; outputs multi_strips9.txt, all_strips9.txt, ga1-3.txt.
Certificates (each proved earlier): (a) Theorem 1* with a strip of width s' at one of 9 positions per axis (box-relative starts x0 + j e'/4, j = 0..4, and x0 - s', x0 + B; absolute starts 0 and 1 - s'); (b) a balanced four-sides bound (Eighteenth attempt); (c) the chain lemma with the tilted pair lemma.
Search: a MILP over all layouts of T plus four axis squares (each axis square typed as left/right/below/above the box or entering one corner with a piece in the corner triangle; types only restrict which bounds the certificates may use, so this is conservative) asking for a layout where ALL certificates fail by at least 1e-4.
Result: no such layout at 16 points (s in {0.05,0.15,0.3,0.45}, t in {0.1,0.4,0.785,1.2}) and at 98 of 99 further points (s from 0.02 to 0.9, t over 10 values in [0.02, pi/2 - 0.02]); the one exception, s = t = 0.02, hit the 60 s limit (undecided). With only the four original strip positions, layouts did escape, including tight ones, so the extra strip positions are what closes the gaps (case R' was closed by hand in the Eighteenth attempt).
Status: numerical (floating point, grid, 1e-4 margin). A rigorous version would run the same search with interval coefficients over boxes in (s, t), as in the earlier one-tilted cover.
Also tried: adding "no axis-parallel guillotine cut" (Yang) to the 3-tilted (0.6, 0.3, 1.3) and to small mixed 4 and 5 tilts: still undecided within 500 s (code/caseR/feas_ng.py). Near-guillotine layouts approach the extremal values, so the cut condition alone gives no margin.

## Twenty-first attempt: interval cover of the one-tilted certificates; repository draft (2026-12-21)

Prepared by AI Assistant. Code: code/interval1/cert_interval.py, driver.py, state in cover_state.json.
- Interval relaxation over boxes of (s, t): s is a variable, t-dependent coefficients replaced by box-wide bounds in the direction that enlarges the escape set; certificates are required to fail by more than eta = 0.95 s1 phi(t1) (so a closed box gives total <= 2 - s phi + eta < 2). Strip theorem with width a = s' - eta gives total <= 2 + s - a; valid for every a (m = 0 forces a <= 1/2; m >= 2 forces a > 1/2).
- Progress: boxes with t >= 0.07 close (t-width 0.02 to 0.0006 needed near s = 0.4 to 0.45). Near t = 0.05 and s = 0.41 to 0.45 the margin s phi ~ 5e-4 is comparable to the relaxation slack and boxes down to width 0.0006 still show escapes of the relaxation: deferred (small-angle corner).
- Repository draft: /mnt/project-files/erdos106-f5-one-tilted-square (README.md, PROOF.md, LICENSE with the owner's wording, code/, results/). Not published.
- Update (later the same day): faster relaxation code/interval1/cert_interval2.py (products s*f(t) coupled through w = s(t - t1) with McCormick bounds, chord and tangent bounds where f is concave or convex, margin 0.95 s phi as a variable expression). Final cover: 962 boxes tiling s in [0.02, 1], t in [0.02, pi/4], all closed; total <= 2 - 0.05 s phi there. 23 boxes have s phi < 1e-4 (numerically delicate). Repository draft updated accordingly.

## Twenty-second attempt: a two-line reduction valid for any tilts (2026-12-21)

Prepared by AI Assistant. Toward all five squares tilted, with methods that also serve two tilted squares.
### Chain lemma, general form [proved]
If three of the five squares have pairwise interior-disjoint x-projections (projections of the squares themselves, which are their bounding boxes' widths d u >= d), their sides sum to <= 1; the other two sum to <= 1 (Erdős, two squares). So total <= 2.
### Two-line structure of chain-free layouts [proved]
If no three x-projections are pairwise disjoint, the interval graph of the (open) x-projections has independence number <= 2; interval graphs are perfect, so the five projections split into two cliques, and each clique has a common point (Helly for intervals). Hence there are two vertical lines x = l1, x = l2 such that every square meets one of them in the interior of its x-projection. The same holds for two horizontal lines.
### Consequence: a three-line proof of g(5) = 2 (axis-parallel) [proved]
Axis squares crossing one vertical line have interior-disjoint y-extents on it, so their sides sum to <= 1. With two lines covering all five squares, total <= 2. Together with the chain lemma this proves g(5) <= 2 without line counting.
### What breaks for tilted squares, exactly [proved]
A square of side d at angle t (c >= si) has vertical chord >= d exactly on its "core" [p + d c si, p + d u - d c si] (length d(c + si - 2 c si) > 0), and shorter chords only in the two end zones of width d c si (<= d/2). So the two-line argument proves total <= 2 for any tilts UNLESS every split into two cliques forces some line into an end zone of some tilted square, i.e. some groups overlap only through a corner of a tilted square. The remaining work is to control these "shallow overlaps".
### Two-line certificate inside the fixed-angle model [numerical]
code/caseR/feas_core.py adds to the exact fixed-angle model: total > 2, chain-free in x and y, and "every split into two groups has a group whose cores (chord >= side) have no common point", in x and in y. Results (500 s): (0.3)^5 infeasible in 6 s; (0.15, 0.4, 0.7, 1.0, 1.3) infeasible in 438 s (plain model 475 s); (0.6, 0.3, 1.3, 0, 0) and small mixed tilts (0.03, 1.5408, 0.02, 1.55, 0.04) still undecided. So the certificate is valid and cheap to state but does not by itself make the hard angle tuples fast; the obstacle is layouts whose groups overlap only through corner end zones of tilted squares.
### Escapes of the two-line certificate: how far below 2 they stay [numerical, code/caseR/escape_max.py]
Maximum total over layouts that are chain-free and fail the two-line core certificate (fixed angles, 240 s):
- all five at 0.3: 1.8756 (solved; dual 1.8758). Layout: a tilted pinwheel, four squares 0.435 whose x- and y-projections overlap by 0.089 (inside the corner end zones, width 0.123, but beyond the "free" depth d(u - 1)/2 = 0.055), plus a 0.135 square in the middle.
- (0.6, 0.3, 1.3, 0, 0): best found 1.932, dual bound 2.54 (not solved); (0.15, 0.4, 0.7, 1.0, 1.3): best 1.807, dual 2.62.
- with one square forced to side 0 the escapes reach 2 (the axis 2 x 2 grid), so the difficulty is again the near-equality, small-tilt regime.
Diagnosis: the escapes found are far below 2, but the MILP's LP relaxation (big-M disjunctions for positions) is too weak to prove it. A useful analytic inequality would bound overlaps of depth between d(u - 1)/2 and d c si at a corner tip: shallower overlaps cost nothing in the chain argument, deeper ones are handled by the two-line argument.

## Twenty-third attempt: rays from a point (owner's idea) (2026-12-21)

Prepared by AI Assistant. Code: code/rays/ray_test.py.
Idea: from a point P draw rays outward; on each ray the squares' chords are disjoint, so their sum is at most L(theta), the distance from P to the unit-square boundary. Rays come in every direction, so tilted squares are not disadvantaged (unlike vertical/horizontal lines). With A_i = average over theta of chord_i/L, sum A_i <= 1; if d_i <= 2 A_i for all i then total <= 2.
- 2 x 2 grid of 1/2-squares, P at the centre: 2 A_i = 0.5000 = d_i exactly (tight, as it must be).
- Tilted pinwheel (all at 0.3, total 1.8754), P at the centre of the middle square: outer squares 2 A = 0.370 < d = 0.435, middle square 2 A = 0.271 > d = 0.135; 2 sum A = 1.752 < total. So the plain ray average does not bound the total by itself: far, large squares are under-weighted (the chord/L weight is about area/distance, quadratic in d) and the middle square is over-weighted.
- Next: a linear-in-d version, like the line-counting proof's "number of lines hit" term: count how many of N equally spaced rays hit each square (its angular width, about d/distance for any tilt), or let P move along a path / average over several P.
- Necessary condition for any sharp method: it must be tight on every equality layout of g(5) = 2 (the tetrahedron of Thirteenth attempt), including layouts with empty cells, e.g. 2/3 + four 1/3 squares with one 1/3 cell empty. A single-point ray average loses on every ray that passes through empty space, so it cannot be tight there; checked numerically below.
  Result: for the layout 2/3 + four 1/3 (total exactly 2), over a 19 x 19 grid of points P the best case still has a square with d_i - 2 A_i = 0.209 (P at the centre, 2 sum A = 1.79). So the plain single-point ray average cannot prove even the axis-parallel bound; a ray method has to discount empty regions or vary P.
### Rotated two-line certificate (owner's "rotate the lines" idea) [numerical, code/rays/dir_twoline.py]
For a direction phi, split the five squares into two groups, each crossing one line of direction phi inside every member's core; then total <= length(line 1) + length(line 2). Scanning 91 directions:
- 2 x 2 grid and 2/3 + four 1/3 (totals 2): best bound exactly 2, at phi = 0 (sharp).
- tilted pinwheel at 0.3 (total 1.875): no valid split in ANY direction (in the squares' own frame the five still overlap like a pinwheel, and the unit square's lines are longer than 1 there).
So a single best direction is not enough; the rotation idea would have to average over directions (Crofton formula: the measure of lines meeting a convex set equals its perimeter, 4d for a square at any tilt), which needs a new per-line budget because lines of the unit square have direction-dependent lengths.
### Rotated line counting: a universal certificate [proved inequality + numerical tests, code/rays/rot_ku.py]
For ANY direction phi, spacing h and offset alpha (lines {n.x = alpha + j h}, n = (cos phi, sin phi)), with S_i the chords of square i on these lines and m_i the number of lines meeting it:
  total <= sum over lines of (length of the line in the unit square) + h (5 - sum m_i) + sum_i max(0, d_i - S_i - (1 - m_i) h).
Proof: per square d_i <= S_i + (1 - m_i) h + delta_i by definition of delta_i; per line the chords are disjoint and fit in the line. (Lines must avoid exact edge alignments; a tiny offset is used.)
Tests (phi over 46 to 91 values, h in {0.35..0.55}, 150 to 200 offsets):
- totals exactly 2 (2 x 2 grid; 2/3 + four 1/3): best bound 2.0000 (sharp).
- tilted pinwheel, all five at 0.3 (total 1.875): bound 1.936 < 2 at phi ~ 0.31, h = 1/2 (lines turned with the squares). CERTIFIED.
- mixed tilts (0.6, 0.3, 1.3, 0, 0) layout (total 1.932): best 2.0003, just misses.
- mixed tilts (0.15, 0.4, 0.7, 1.0, 1.3) layout (total 1.807): best 2.117, misses.
So the owner's "rotate the lines" idea works when the squares share a tilt; mixed tilts need lines that turn differently in different places (curved lines = level curves of a potential; in divergence language a line is a field whose divergence sits on the line).
### Mixtures of rotated line families [proved inequality + tests, code/rays/mix_ku.py]
For weights w_k >= 0 summing to 1 over families k = (phi, h, alpha):
  total <= sum_k w_k C_k + sum_i max(0, d_i - sum_k w_k Y_ik),  C_k = (line lengths) + h(5 - sum_i m_ik),  Y_ik = S_ik + (1 - m_ik) h.
(Average the per-family inequalities d_i <= Y_ik + delta_ik and sum_i Y_ik <= C_k; max(0, .) is convex.) The best weights for a given layout come from a small LP. Dual form: the layout is certified iff for every u in [0,1]^5 some family k has C_k - sum u_i Y_ik <= 2 - sum u_i d_i.
Tests (phi over 61-91 directions in [0, pi), h from 0.4 to 0.8, 40 offsets):
- totals exactly 2: bound 2.0000 (sharp).
- pinwheel all 0.3 (1.875): 1.928. Mixed (0.6, 0.3, 1.3, 0, 0) layout (1.932): 1.989. Mixed (0.15, 0.4, 0.7, 1.0, 1.3) layout (1.807): 1.932 (needs spacings 0.55 to 0.8).
All three escape layouts of the earlier certificates are now certified by mixtures. Open: show every layout is certified (search for layouts that escape the mixture certificate; or find a fixed weighting that works universally).
### Hunting escapes of the mixture certificate [numerical, code/rays/hunt.py, refine_esc.py, guil_check.py]
64 near-optimal layouts (fixed random angles, 1 to 5 tilted, tilted sides >= 0.03, total 1.95 to 2.0000, fixed-angle MILP 40 s each).
- Coarse mixture (61 directions, 3 spacings, 24 offsets): 25 exceed 2. Fine mixture (121 directions, 7 spacings 0.4 to 0.8, 30 offsets): 6 of those drop below 2; 19 stay above 2 by 0.00001 to 0.0007.
- Of these 19: 15 have an axis-parallel guillotine cut (Yang 2608.13595 gives total <= 2); 3 have exactly one tilted square with side >= 0.03 and angle (or mirror) >= 0.066, inside the range covered by the one-tilted interval cover (Twenty-first attempt); 1 remains: three small tilts (0.017, pi/2 - 1.51 = 0.061, 0.083), total 1.99635, mixture 2.00023 (near the 2 x 2 grid).
So every hunted layout except one near-equality small-tilt layout is covered by one of: mixture of rotated line families, guillotine cut (Yang), one-tilted result, chain lemma.
- The last one (three small tilts, total 1.99635) is certified by a mixture with directions concentrated near the axes (103 directions within 0.12 of 0 or pi/2, spacings 0.46 to 0.54, 32 offsets): bound 1.99891 < 2. So all 64 hunted layouts are covered.
- Second hunt (code/rays/hunt2.py, 60 layouts, more small tilts): 15 above 2 with the coarse menu; after a finer menu (with directions concentrated near the axes) and the guillotine / one-tilted / chain checks, all are covered. The last one (three small tilts, sides 0.48, 0.03, 0.489, angles 0.022, 0.07, 0.031; total 1.99859) needed directions within 0.06 of the axes and spacings 0.47 to 0.53: bound 1.99978. So 124 of 124 hunted layouts are covered.
### Owner's idea: opposite circulation on shared edges [reformulation]
If every square's boundary is run counter-clockwise, two squares that share an edge run it in opposite directions, so the shared parts cancel (Green's theorem for a union). In perimeter bookkeeping: 4 * total = (exposed boundary) + 2 * (contact length), and exposed boundary = (part on the unit square's edge, <= 4) + G (part facing empty space). So total <= 2 is the same as G + 2 * contact <= 4 + (unused outer edge). In the 2 x 2 grid: G = 0, contact = 2, outer = 4, tight. Tilting a square reduces contacts and creates gaps; a bound of this kind would be linear in sides (unlike area), which is what is needed.
Numbers (code/rays/perim.py; O = on the unit square's edge, G = facing empty space, 2c = in contact with another square):
- 2 x 2 grid: 4*total 8.000 = O 4.000 + G 0 + 2c 4.000.
- 2/3 + four 1/3: 8.000 = O 3.667 + G 1.000 + 2c 3.333.
- tilted pinwheel at 0.3: 7.502 = O 0.006 + G 4.013 + 2c 3.483.
Reading: tilted squares touch the frame only at corners (O ~ 0), losing almost the whole frame budget of 4; the pinwheel recovers it only through large G (thin gaps) and contacts. A proof along these lines needs an independent upper bound on G + 2c in terms of the frame not used (4 - O); none found yet.
### Owner's idea: spread the boundary field (like an electric field) [assessment]
Charge on each square's boundary gives total flux proportional to the perimeter (Gauss), all of it leaving through the frame. A bound "flux through the frame <= 8 lambda" would give the result, but by flow / cut duality (bounded fields |F| <= 1, sources of strength 2 d_i in square i) the tightest cut is the whole unit square, whose condition is exactly total <= 2: a restatement, not a proof. The useful part of the idea, spreading lines instead of zero-width lines, is what the mixture of line families already does (averaging over offsets, directions and spacings).
### Fixed 8-direction menu (every 22.5 degrees) [numerical, code/rays/menu8.py]
Certifies the three hard layouts (1.949, 1.984, 1.960) but on all 124 hunted layouts 74 stay above 2 (by up to 0.04): near-axis directions and free choice of directions matter, mostly for small or mixed tilts. A fixed small direction menu is not enough on its own.
### Owner's earlier work (chromatic number of R^4 with the 24-cell norm = 16) [assessment]
Not applicable directly (different problem). Transferable: (1) the verification pipeline (instances generated from the definitions, two solvers, proofs checked by an independent checker, Lean formalisation) is the model for making the interval cover and the MILP steps rigorous (exact rational re-check of LP/MILP infeasibility certificates); (2) the local-obstruction logic (tight structure extends to radius 2 but not 3) matches the near-equality small-tilt corner: show that the 2 x 2 equality structure cannot be perturbed to second order with a gain.
### Automated hunts 3 to 5 (owner asleep) [numerical, code/rays/hunt3.py, hunt5.py]
Pipeline per layout: fixed random angles (2 to 5 tilted; half of them small mixed tilts 0.005 to 0.12), tilted sides >= 0.03 / 0.1 / 0.2, fixed-angle MILP 40 s -> mixture certificate (coarse, then near-axis dense) -> guillotine (Yang) -> chain -> one-tilted cover range.
- Hunt 3+4: 104 layouts, all covered (102 mixture, 2 guillotine). Hunt 5 (all small mixed tilts, sides >= 0.03, totals up to 1.99936): 52 layouts, all covered (50 mixture, 2 guillotine).
- Running total: 280 hunted layouts, 0 unresolved.
- Near equality the mixture keeps a fixed share of the true slack: (2 - bound)/(2 - total) between about 0.2 and 0.7 for maximal tilts 0.04 to 0.12 (e.g. tilt 0.054: 2 - total = 0.00109, 2 - bound = 0.00026). If that share stays bounded below as the tilt goes to 0, the small-tilt corner could be handled by a second-order analysis of the mixture certificate itself.
### Owner's reduction: proving the all-five-tilted case suffices [proved]
If some layout with fewer tilted squares had total 2 + eps, rotate each axis square by a tiny delta about its centre and shrink it by the factor 1/(cos delta + sin delta) ~ 1 - delta so that it stays inside its old footprint; disjointness is kept and the total drops by at most about delta * (sum of sides), so for small delta it is still > 2 with all five squares tilted. Hence "all five tilted (nonzero angles) => total <= 2" implies f(5) <= 2. The converse direction does not hold. The difficulty concentrates in small tilts: the right case split is by tilt size, not by the number of tilted squares.
### Small-tilt scaling of the mixture certificate [numerical, code/rays/small_tilt_ratio.py]
Alternating tilts (+tau, -tau, +tau, -tau, +tau), all sides >= 0.03, best layout found in 60 s (not proven optimal), mixture with directions at 0, +-tau, +-2 tau (and the same plus pi/2) and spacings 0.48 to 0.52:
- tau 0.08 / 0.04 / 0.02 / 0.01: 2 - bound = 5.49e-3 / 1.47e-3 / 3.83e-4 / 9.69e-5, a factor about 3.7 to 3.95 per halving, i.e. the certificate keeps a margin of about 0.97 tau^2 below 2.
- The found totals fall short of 2 by about 0.5 tau (first order), so these layouts are not the extremal ones; the true maximum loses at least second order. Margin of order tau^2 in the certificate is the right order for the small-tilt corner.
### True maxima at small tilts, all five tilted (sides >= 0.03) [numerical, solved to optimality, code/rays/small_tilt_one.py]
- alternating (+,-,+,-,+) tau = 0.04: max 1.97863 (slack 0.0214); mixture bound 1.99853 (margin 0.0015).
- all same tilt tau = 0.04: max 1.98585 (slack 0.0142; a tilted copy of the 2/3 + four 1/3 type); tau = 0.02: max 1.99312 (slack 0.0069). The true loss is FIRST order in tau when all five are forced to tilt.
- The same-tilt layouts at tau = 0.04 / 0.02 were NOT certified with spacings 0.48 to 0.52 only (bounds 2.0016 / 2.0004), but with spacings 0.25 to 0.8 (step 0.025) the tau = 0.04 one gives 1.99153: a menu of spacings near 1/3 is needed for layouts of the 1/3 type.
### One fixed wide menu on the 25 hardest hunted layouts [numerical, code/rays/widemenu.py]
Menu: 66 directions (24 uniform + 42 within 0.1 of the axes), spacings 0.25 to 0.8 plus 0.48, 0.52, 16 offsets (14,784 families). Result: 11 of 25 below 2, 14 still above (by 0.00005 to 0.0029). The ones left are almost all layouts with one tiny tilted square (side 0.03) in a cell of a 2 x 2 arrangement, total 1.998 to 2.000: a line mixture cannot see the s*phi gain of a tiny tilted square. These are covered by Yang (guillotine) or by the one-tilted result, so the working proof structure stays a combination: line mixtures for genuinely tilted layouts, guillotine cut, one-tilted theorem, chain lemma.
### Same-tilt small-tilt maxima with wide spacings [numerical, code/rays/small_tilt_wide.py]
All five tilted by the same tau, sides >= 0.03, maximum solved (milp upper bound = total), mixture with directions 0, +-tau, +-2tau, +-3tau (and +pi/2) plus 13 uniform, spacings 0.25 to 0.8 (step 0.025) plus 0.32 to 0.34, 0.48 to 0.52, 40 offsets:
- tau 0.02: max 1.99312 (sides 0.331, 0.331, 0.338, 0.338, 0.656), bound 1.99456: margin 5.4e-3, 79% of the slack 6.9e-3.
- tau 0.01: max 1.99661 (sides 0.336, 0.332, 0.332, 0.336, 0.661), bound 1.99742: margin 2.6e-3, 76% of the slack 3.4e-3.
So for this family (tilted copies of the 2/3 + four 1/3 layout) both the true slack and the certificate's margin are FIRST order in tau (about 0.34 tau and 0.26 tau): the certificate keeps a fixed share of the slack as tau -> 0. Compare alternating tilts, where the margin was about 0.97 tau^2.
### A fixed decision rule on all hunted layouts [numerical, code/rays/rule_check.py]
Rule, in order: (1) an axis-parallel guillotine cut (Yang) -> (2) three projections pairwise disjoint (chain lemma) -> (3) exactly one tilted square, side >= 0.02, tilt >= 0.02 (one-tilted cover) -> (4) ONE fixed line-family menu, the same for every layout.
On the 277 distinct hunted layouts with the menu of widemenu.py (66 directions, spacings 0.25 to 0.8 step 0.05 plus 0.48, 0.52, 16 offsets): Y 74, O 6, M 195, FAIL 2 (bounds 2.0017, 2.0013).
Both failures are certified by a larger fixed menu (code/rays/rule_menu_final.py: 151 directions with 0.005 steps within 0.12 of the axes, spacings 0.25 to 0.8 step 0.05 plus 0.33, 0.34, 0.46, 0.48, 0.49, 0.51, 0.52, 0.54, 24 offsets): 1.99906 and 1.99512. Spacings just off 1/2 (0.46, 0.54) and the offset count were what mattered. A full rerun of the rule with this menu is in progress (rulef_*.txt).
- Full rerun with the final menu (code/rays/rule_check_final.py, rulef_*.txt): all 277 distinct hunted layouts decided, Y 74, O 6, M 197, FAIL 0. So one fixed rule with one fixed menu (no per-layout tuning) covers every layout found so far. The mixture bounds are at most 1.99995 (thin margin on near-equality layouts), so a rigorous version needs exact arithmetic and an argument for the small-tilt corner.
### Frame-inclusive perimeter ledger vs line counting [assessment]
Averaging line crossings over all lines (Crofton) turns perimeter sums into area-type quantities, which cannot reach 2 (same reason a single fixed formula fails). The frame enters the mixture certificate only through C_k (lines clipped by the unit square), which is the usable form of the "frame budget" in the ledger.
### Tiny-tilt stress test of the fixed rule [numerical, code/rays/hunt6.py, hunt6_*.txt]
All five tilted, tilts drawn from [t, 2t] with mixed signs, t = 0.0005 / 0.002 / 0.005, sides >= 0.03, fixed-angle MILP 60 s, then the fixed rule (guillotine -> chain -> final fixed menu). First 28 layouts: 22 M, 6 FAIL; after 52 layouts: t = 0.005 17 M 0 FAIL, t = 0.002 16 M 3 FAIL, t = 0.0005 5 M 11 FAIL. The failures are at t = 0.0005 and 0.002 and exceed 2 by at most 3e-5: the fixed menu (direction step 0.005 near the axes) is too coarse for tilts below its resolution. So a fixed computational menu can only cover tilts >= some eps0; the tiny-tilt corner needs its own argument.
Key observation: the true slack is FIRST order and proportional to sum_i s_i |tilt_i|: (2 - total) / sum_i s_i |tilt_i| lies between 0.145 and 0.284 on all 28 layouts, at every tilt scale (also about 0.17 for the same-tilt maxima at tau = 0.02). 
Conjecture (small-tilt lemma): there are eps0 > 0 and kappa ~ 0.14 such that if every tilt is at most eps0 then total <= 2 - kappa * sum_i s_i |tilt_i|.
Plan for a proof: a tilted square of side s and tilt t has an axis-parallel bounding box of side s(1 + t) + O(t^2); boxes of disjoint squares overlap only in thin corner triangles (legs about s and s t). A stability version of the axis-parallel two-line proof (chord sums on two lines, allowing overlaps of depth delta_i) of the form sum of box sides <= 2 + C * sum delta_i with C < 1 would give the lemma with kappa = 1 - C. Combined with the fixed rule for tilts >= eps0 (finitely many certificates, checked in exact arithmetic), this would close the all-five-tilted case.
#### Groundwork for the small-tilt lemma [proved facts]
Square of side s, tilt t (c = cos t, sg = sin t), bounding box [x0, x0 + s(c+sg)] x [y0, y0 + s(c+sg)], vertices (x0+s sg, y0), (x0+s(c+sg), y0+s sg), (x0+s c, y0+s(c+sg)), (x0, y0+s c).
- Box minus square = four right triangles with legs s c and s sg, arranged as a pinwheel: thin in x along the left and right sides (width s sg), thin in y along the bottom and top sides (height s sg).
- Vertical chord at x: plateau s/c for x in [x0 + s sg, x0 + s c] (the two y-thin slivers have depths summing to s sg (c - sg)/c), linear ramps of width s sg at both ends; chord >= s except in end zones of width s c sg.
- Consequence: a straight square of side s fits in the box only by covering two of the four slivers; neighbours may sit in any sliver, so the box layout overlaps exactly in these slivers, of depth at most s sg ~ s t. The lemma needs: (axis-parallel boxes overlapping only in such pinwheel slivers) => sum of box sides <= 2 + C sum s_i t_i with C < 1 (numerically the true C is at most 0.86).
### Uneven small tilts: correcting the small-tilt conjecture [numerical, code/rays/hunt7.py, hunt7_*.txt]
One square tilted by T = 0.02 / 0.05 / 0.1 (side >= 0.03 / 0.15 / 0.3), the other four by tiny tilts 0.0005 to 0.001, 40 layouts (best found in 60 s, not proven optimal, so the slacks are upper bounds on the true slack).
- The ratio (2 - total) / sum_i s_i t_i drops to 0.038, so the conjecture "slack >= 0.145 sum_i s_i t_i" above is FALSE for uneven tilts (as expected from the one-tilted case, where the loss is only s phi = O(s t^2)).
- Refined fit: with j the square of largest s_j t_j, (2 - total - s_j phi(t_j)) / (sum_{i != j} s_i t_i) lies in 0.26 to 0.47 on all 40 layouts; for the same-tilt maximum at tau = 0.02 it is 0.25.
Refined conjecture (small-tilt lemma): for all tilts at most eps0, total <= 2 - s_j phi(t_j) - kappa * sum_{i != j} s_i t_i with kappa about 0.25, j the square with the largest s t. Reading: ONE square can sit in the free cell of an equality layout (the two-square cell of the B-type layout), where tilting costs only second order (tilted pair lemma); every other tilted square costs first order.
(Raw files hunt6_*.txt of the tiny-tilt stress test were lost from the shared folder; the summary above is from the run itself; hunt6.py can regenerate them.)
#### Route to a proof of the refined small-tilt lemma [plan]
For fixed angles the problem is a disjunctive LP: each pair of squares is separated along one of its (at most 4 distinct) edge normals, and for a fixed choice of normals (a branch) all constraints are linear in positions and sides, with coefficients cos t_i, sin t_i. Near tilt 0 only branches close to axis-parallel separations matter. Per branch, a dual solution y(t) of the LP gives total <= B(t) with B(0) = 2 on equality branches. The lemma is then: for every branch, B(t) <= 2 - s_j phi(t_j) - kappa sum_{i != j} s_i t_i for small t. First-order part: the derivative of the LP value in |t_i| is minus a dual price times s_i (the bounding width s(c + sg) grows like s(1 + t)); the conjecture says at most one square can have price 0 (the one in the free cell), and that square's loss is the second-order tilted pair term. This turns the small-tilt corner into a finite (but large) sensitivity analysis of the axis-parallel equality LPs.
#### Refined conjecture checked on proven maxima [numerical, code/rays/uneven_opt.py]
One square tilted by T, the other four by +-t alternating, fixed-angle MILP solved to optimality (gap 0):
- T 0.05, t 0.001, side0 >= 0.03: max 1.9993847, kappa estimate 0.295.
- T 0.05, t 0.001, side0 >= 0.3: max 1.9989757, kappa estimate 0.403.
- T 0.1, t 0.002, side0 >= 0.15: max 1.9980342, kappa estimate 0.365.
- T 0.02, t 0.002, side0 >= 0.03: max 1.9989131, kappa estimate 0.309.
(kappa estimate = (2 - max - s_j phi(t_j)) / sum_{i != j} s_i t_i.) In all four the strongly tilted square takes its minimum allowed side. Consistent with kappa >= 0.26.
#### Sensitivity: how many squares can tilt at second-order cost [numerical, code/rays/two_tilt_order.py, solved to optimality]
Exactly k squares tilted by t (sides >= 0.2), the rest axis-parallel, t = 0.004 / 0.002 / 0.001:
- k = 1: 2 - max = 0.10 t^2 (at t = 0.001 the solver returns 2 + 4e-7, within its tolerance). Second order.
- k = 2, same signs: 2 - max = 0.25 t^2 at t = 0.004 and 0.002 (sides 0.5, 0.5, 0.5 and the two tilted 0.3, 0.2 in the fourth cell). This is exactly 0.3 phi(t) + 0.2 phi(t) (phi ~ t^2/2): BOTH tilted squares sit in the free cell of the B-type layout and each loses exactly its tilted-pair term. Opposite signs: also second order (1.3 to 1.5 t^2 at t = 0.004, 0.002).
- k = 3: 2 - max = 0.20 t at t = 0.004: first order.
So the earlier refined conjecture (one free square) is wrong: TWO squares can tilt at second-order cost.
Second correction (small-tilt lemma): with j1, j2 the two squares of largest s t, total <= 2 - s_j1 phi(t_j1) - s_j2 phi(t_j2) - kappa sum_{i not in {j1, j2}} s_i t_i. On all 66 available layouts (hunt7, the four proven maxima uneven_opt_*, the same-tilt maxima stw_*) kappa >= 0.30.
#### Third correction: up to THREE squares can tilt at second-order cost [numerical, solved to optimality]
- k = 3, same signs, sides >= 0.05: 2 - max = 0.55 t^2 at t = 0.004, 0.002, 0.001 (tilted sides 0.05, 0.476, 0.474; axis 0.524, 0.476). Matches the Twelfth attempt (0.54 tau^2) and is close to the sum of the three tilted-pair terms (sum s phi ~ 0.50 t^2). So the "two free squares" conjecture just above is FALSE.
- k = 3, signs (+, -, +), sides >= 0.2: first order (0.20 t). The order depends on sign pattern and sizes, not only on the count.
- k = 4: first order in both tested patterns: same signs 0.333 t (four 1/3 squares tilted, 2/3 axis), alternating 0.50 t.
Third version (small-tilt lemma): with j1, j2, j3 the three squares of largest s t, total <= 2 - sum_{j in top 3} s_j phi(t_j) - kappa sum_{other two} s_i t_i. On the 66 all-five-tilted layouts kappa >= 0.49 (median 0.95); it is also consistent with all k = 1, 2, 3, 4 runs above (k = 1 and k = 2 meet the second-order part with equality). Since only the all-five-tilted case is needed (owner's reduction), this is the statement to prove.
### Owner's corner-point idea (A'B'C'D' moved along the sides of ABCD) [assessment + test, code/rays/mix_wall.py, wall_test.py]
Moving each vertex a distance x along the sides of a square of side L gives the tilted inscribed square, area L^2 - 2x(L - x); the four corner triangles are exactly the bounding-box picture (area about 2 s^2 t for small tilt t, first order).
- Area alone: on the 66 all-five-tilted layouts (2 - total) / (corner triangle area) ranges 0.04 to 0.46; counting only triangles at the frame, 0.09 to 1.07. No fixed ratio; also one tilted square loses only O(s t^2) while its triangles have area O(s^2 t), and total-2 layouts can have empty area (1/9 for 2/3 + four 1/3).
- Frame triangles as "certainly empty" in the line-counting certificate: tested on 5 tiny-tilt failures of the fixed menu (tilt 0.0005 / 0.002). The triangles at the frame are NOT empty in near-best layouts: 12 to 24% of sampled points lie inside neighbouring squares (neighbours slide into them through the short leg), so subtracting them gives invalid bounds (below the true total). The idea only works with the parts proven empty, which is layout-specific.
### Attack on conjecture v3 [numerical, code/rays/hunt8.py, hunt8_*.txt]
Three squares tilted by 0.01 to 0.05 (same sign), two by 0.0005 to 0.002, sides >= 0.03, 16 layouts (best found in 120 s; the MILP could not prove optimality, bounds stayed near 2.7): kappa from 0.52 to 1.25, no counterexample to v3 (kappa >= 0.49) among the layouts found.
### Line mixtures in the tiny-tilt corner capture only second order [numerical, code/rays/adaptive_tiny.py]
On 7 tiny-tilt layouts (tilts 0.0005 to 0.004) that the fixed menu missed, a mixture whose directions follow the squares' own tilts (plus midpoints and the axes, 14 spacings, 40 offsets): margins 7e-8 to 3.5e-6 (two still above 2 by 4.6e-4 to 4.8e-4), while the true slack is 1.9e-4 to 1.6e-3. So even with matched directions the line-counting certificate keeps a margin of order tilt^2, against a true slack of order tilt. Line counting is structurally the wrong tool for the tiny-tilt corner; the first-order loss (v3) must come from a different, analytic argument (sensitivity of the axis-parallel equality LPs), with line mixtures used only for tilts above a fixed eps0.
### Two tilted squares: sign decides the order of the loss [numerical, solved to optimality, fixed-angle MILP with 2 squares]
Max s1 + s2 for two squares tilted by (t1, t2) in the unit square:
- same sign (t, t), t = 0.01 / 0.02 / 0.04: 1 - max = 4.9e-5 / 1.9e-4 / 7.4e-4, about 0.49 t^2: second order, with or without a lower bound 0.3 on the sides (same-direction squares mesh along a common tilted edge).
- opposite signs (t, -t), sides >= 0.3: 1 - max = 0.0030 / 0.0060 / 0.0118, about s_small * t: FIRST order (opposite tilts cannot share an edge direction). Without a side bound the small square shrinks to about t and the loss is second order.
- (0.01, 0): sides >= 0.3 gives 1.47e-5 (second order).
Candidate sub-lemma for the small-tilt corner: two squares with tilts of opposite sign satisfy s1 + s2 <= 1 - c0 min(s1, s2) min(|t1|, |t2|) for small tilts (c0 about 1 here). Combined with the near-chain structure (cores not 2-stabbable in x nor in y), this is the kind of first-order term the v3 conjecture needs; sign patterns where many squares share a direction need a separate count.
### Near-chain structure for small tilts [proved reduction]
Let K_i be the x-core of square i (where its vertical chord is >= d_i; length d_i(c + sg - 2 c sg)). If two vertical lines meet all five cores, total <= sum of chords on the two lines <= 2. So a counterexample with small tilts has three pairwise disjoint x-cores (interval graphs are perfect), i.e. an x-near-chain whose full projections overlap only inside end zones (width d c sg each), and likewise a y-near-chain. Axis-parallel, both near-chains would be chains and the chain lemma closes the case; with tilts the chain bound degrades by at most the end-zone overlaps, which are first order, so a first-order gain (as in the two-square sub-lemma) is exactly what is missing.
#### Two squares with opposite tilts: the loss law [numerical, exact MILP, code/rays/two_opp_scan.txt]
Tilts +t and -t, both sides >= m, maximum of s1 + s2 (t = 0.01 to 0.2, m = 0.1 to 0.45): the smaller square takes side m, and the loss is EXACTLY linear in m:
  1 - max = B(t) + A(t) m,  A(t) = 0.009801, 0.019211, 0.045164, 0.081293, 0.129939 for t = 0.01, 0.02, 0.05, 0.1, 0.2 (same slope from m = 0.2..0.3 and 0.3..0.4).
- B(t) = phi(t) to 6 digits for t <= 0.05 (phi = (u - 1)^2/(2u), u = cos t + sin t), slightly below phi for larger t.
- A(t) = sin t (cos t - sin t)/(cos t + sin t) to 4 digits for t <= 0.02, 0.4% low at t = 0.1, 1.3% low at t = 0.2. So A(t) = t - 2t^2 + O(t^3): first order.
- Same signs (t, t): 1 - max = phi(t), independent of the sides (to 6 digits at t = 0.01, 0.02, 0.04).
So for two squares alone: opposite tilts cost about (smaller side) x t, same tilts only phi(t) ~ t^2/2. A proof of this two-square law (a pair version of the tilted pair lemma) is a natural next sub-lemma; the exact closed form of A is still to be found.
#### Closed form of the opposite-tilt two-square law [derived + matches exact MILP]
Extremal layout (t up to about 0.5): the smaller square Q (side q, tilt t) in the corner (0,0), the larger P (side p, tilt -t) with its box in the opposite corner, mirror images across the diagonal. The binding separation is along P's lower-left edge normal (sin t, cos t): Q's top vertex (q c, q u) must lie below that edge, and P's box ends at 1. This gives
  p <= (u - q c (c + 2 sg)) / (1 + c sg),   so   p + q <= u/(1 + c sg) - q sg (c - sg)/(1 + c sg),
  i.e.  1 - (p + q) >= (u - 1)^2/(u^2 + 1) + q sg (c - sg)/(1 + c sg)   (u = c + sg, 1 + c sg = (u^2 + 1)/2).
Check against the exact MILP slopes and intercepts: t = 0.1: A = 0.081294 (MILP 0.0812928), B = 0.004090 (0.0040907); t = 0.3: 0.152057 (0.1520594), 0.024538 (0.0245372); t = 0.5: 0.134357 (0.1343576), 0.044854 (0.0448552). At t = 0.7 another contact binds (MILP A = 0.0285).
So for small t: loss = (u-1)^2/(u^2+1) + q (t - 2 t^2 + ...), first order in the smaller side. This is the sharp value in this family; a proof that no other placement does better (all separating axes, the analogue of the tilted pair lemma's proof) is the next step.
#### PROOF of the two-square laws (tilts t and -t, or t and t), 0 < t <= pi/4 [proved]
Notation c = cos t, sg = sin t, u = c + sg, so u^2 = 1 + 2 c sg and 1 + c sg = (u^2 + 1)/2.
Square A: side a, tilt t (edges along n = (c, sg) and n_perp). Square B: side b, tilt -t (or +t).
Two disjoint convex polygons are separated along an edge normal of one of them. Rotating the unit square by 90 or 180 degrees keeps tilts mod pi/2, and reflecting in the diagonal swaps tilt t and -t (so swaps the roles of A and B). Hence it suffices to treat separation along n = (c, sg), A's normal, with A on the low side: A's n-projection is [alpha, alpha + a], B's is [beta, beta + b w], alpha + a <= beta.
(1) Low side. A's lowest edge (length a) lies on the line n.x = alpha inside the unit square. For 0 <= alpha <= sg that line's chord in [0,1]^2 has length alpha/(c sg), and for alpha >= sg it has length >= 1/c >= a. So alpha >= a c sg (using a c <= 1).
(2) High side, opposite tilt. B (tilt -t, box [x0, x0 + b u]^2 inside [0,1]^2) has vertices (x0 + b c, y0), (x0 + b u, y0 + b c), (x0 + b sg, y0 + b u), (x0, y0 + b sg). The largest n-level is at the right vertex, at most c + sg(1 - b sg) = u - b sg^2 (the top vertex gives at most u - b c^2 <= u - b sg^2). B's n-width is w = cos 2t + sin 2t = c^2 - sg^2 + 2 c sg.
Combining: a c sg + a + b w <= beta + b w <= u - b sg^2, i.e. a (1 + c sg) + b c (c + 2 sg) <= u, which gives
  a + b <= u/(1 + c sg) - b sg (c - sg)/(1 + c sg).
In the other cases the role of b is taken by a. Therefore, for tilts t and -t:
  THEOREM (opposite tilts). a + b <= 1 - (u - 1)^2/(u^2 + 1) - min(a, b) sg (c - sg)/(1 + c sg).
(2') High side, same tilt. B's top along n is an edge, so by (1) applied at the corner (1,1): beta + b <= u - b c sg. Then a(1 + c sg) + b(1 + c sg) <= u:
  THEOREM (same tilt). a + b <= u/(1 + c sg) = 1 - (u - 1)^2/(u^2 + 1).
Both bounds agree with the exact MILP maxima: the opposite-tilt bound is attained (t <= 0.5); the same-tilt bound is below the MILP loss by under 0.2% at t = 0.04 (MILP 7.384e-4 vs bound 7.381e-4). Note (u-1)^2/(u^2+1) ~ t^2/2 and sg(c - sg)/(1 + c sg) = t - 2t^2 + O(t^3).
Meaning for f(5): any two squares with opposite tilts lose (smaller side) x t to first order in the two-square bound "a + b <= 1" used by the chain lemma. This is the first proved first-order loss term for small tilts. Open: general tilts (t1, t2) (same argument with relative angle t2 - t1), and combining with the near-chain structure.
#### Relation to Yang (arXiv 2608.13595) [assessment]
CORRECTION to an earlier reading: Yang's strip theorem allows arbitrarily rotated squares (rho = |cos| + |sin|, support function psi(alpha) = |alpha cos + sin| + |-alpha sin + cos|). For three squares A, B, C met by one vertical line, separating lines of slopes alpha1, alpha2 give the master inequality (3.6): K_A s_A + K_B s_B + K_C s_C <= H + C_alpha, with K_A = (psi_A(alpha1) + rho_A(1 + |alpha1|))/2, K_B = (psi_B(alpha1) + psi_B(alpha2) + rho_B |alpha1 - alpha2|)/2, K_C = (psi_C(alpha2) + rho_C(1 + |alpha2|))/2, C_alpha = (|alpha1| + |alpha1 - alpha2| + |alpha2|)/2. Lemma 13: a square of side s in a quadrant contains a point with both coordinates >= s.
Our two-square theorem is the same mechanism (projection on a separating edge normal plus the two walls/corners), for two squares in the unit square instead of three in a strip. Yang's K_i - 1 is first order in the tilts (rho ~ 1 + |t|), while C_alpha is first order in the separator slopes. Plan: apply (3.6) (its derivation does not use H >= 2) to the x- and y-near-chains of a small-tilt counterexample, and the two-square theorem to the remaining pair; the small-tilt lemma would follow if C_alpha <= sum_T (K_i - 1) s_i + (pair loss) for the best separator slopes. To be tested numerically on the hunted tiny-tilt layouts.
### Physics analogues of "opposite tilts cost first order, same tilt second order" [search + test, code/rays/grain_test.py]
Analogues: (1) Read-Shockley low-angle grain boundaries: a uniform rotation is free, a misorientation theta between neighbouring grains costs energy proportional to theta per unit boundary length (dislocation density ~ theta). (2) Vicinal surfaces: surface energy has a linear cusp |theta| from counting steps. (3) Rotating-squares (auxetic) lattices: alternating rotations of corner-linked squares are zero-energy modes.
Test of the grain-boundary analogue on 94 small-tilt layouts (hunt6, hunt7, hunt8, proven maxima): "boundary energy" G = sum over touching pairs of min(s_i, s_j) |t_i - t_j| (relative angle mod pi/2) does NOT predict the slack (correlation 0.06, ratio 0.016 to inf). A frame term W = sum over squares touching the frame of s_i |t_i| correlates 0.58 (same as sum s t), ratio 0.04 to 0.50. So the loss is not a sum of per-contact misorientation costs; the frame (a fixed "grain" at tilt 0) matters, and opposite-tilt pairs cost first order only through the global geometry (as in the two-square theorem, where the cost comes from the corners of the container, not from the contact).
### Proved criteria on 94 small-tilt layouts: core two-line + Yang triple [numerical check of proved inequalities, code/rays/core_check.py, yang_pair_test.py, combo_yang.py]
Layouts: hunt6 (65-68), hunt7, hunt8, proven maxima uneven_opt, same-tilt stw (all five tilted, tilts 0.0005 to 0.1).
- CORE (proved criterion: two vertical or two horizontal lines meet every square's core): 49 of 94.
- YANG (Yang's master inequality (3.6) with H = 1 on an ordered triple, separators of slope alpha including the exact edge slopes, plus the actual sum of the other two): 17 more. Separation checked with tolerance 1e-5 (the MILP layouts overlap by up to about 1e-6).
- OPEN: 28. All of them have three pairwise disjoint cores in BOTH directions (as the theory predicts). For 25 of them Yang + pair exceeds 2 by 1.7e-5 to 0.03; for 3 (the tilted 2/3 + four 1/3 "D" layout and a 2 x 2 with a tiny tilted piece) by about 0.55 (no good triple).
Reading: the two proved criteria already cover 70% of the hard small-tilt layouts; the rest needs either a sharper triple inequality (Yang's C_alpha term costs |alpha| while the tilt gain is only (K - 1) s) or a five-square version of the same projection argument.
### Branch LP along tilt rays: first-order loss in every remaining layout [numerical, code/rays/branch_lp.py]
For each of the 28 OPEN layouts: fix for every pair the separating edge normal found in the layout (an edge normal of one of the two squares, so it rotates with that square), then maximise the total over positions and sides as an LP, with all angles scaled by s (theta_i -> s theta_i, tilts measured from the nearest axis).
- At s = 1 the branch LP value is between the layout's total and 2 (it equals the total for the stw layouts).
- Along the ray, 2 - V(s) is LINEAR in s in every case: e.g. hunt6_65: 3.2e-4, 1.6e-4, 8.0e-5, 3.2e-5, 3e-6 at s = 1, 0.5, 0.25, 0.1, 0.01; stw_0.02: 6.9e-3, 3.4e-3, 1.7e-3, 6.7e-4, 6.7e-5. All 28 stay below 2 at every s tested.
Consequence (route to the small-tilt lemma): near tilt 0 the problem is a FINITE family of parametric LPs (one per choice of separating normal for each pair: axis direction + which square's edge). At tilt 0 only the axis-parallel equality patterns (the 10,272 patterns of the Thirteenth attempt that reach total 2) matter. For each such pattern and each owner choice, the directional derivative of the LP value in the tilts is given by LP sensitivity (envelope theorem: derivative = max over optimal duals of minus y^T (dA/dtheta) x, minimised over optimal primals), a finite computation. The small-tilt lemma follows if this derivative is <= -kappa * (weighted tilts) except in the directions where at most three squares tilt "freely", which then need the second-order (tilted pair) term. This replaces the infinite small-tilt corner by a finite sensitivity computation.
- Slope check (code/rays/branch_kappa.py): at s = 0.01, (2 - V)/s divided by the sum of the two smallest s_i t_i is 0.473 to 1.4 (median 0.77) over the 28 branches, consistent with conjecture v3 (kappa about 0.49); divided by the sum over all five it is only 0.010 to 0.1, again showing that three squares can tilt almost freely.
Design notes for the finite computation: (a) per equality pattern the LP has constraints a_i >= 0, a_i + d_i u(t_i) <= 1 (u = cos + |sin|, nonsmooth at 0, so directional derivatives carry |t_i|), and for each pair a separation along the owner's rotated normal with widths d w(t_i - t_owner); (b) the value is a max over owner choices (2^10 per pattern) of LP values, with first-order part piecewise linear in the tilt direction; (c) the degenerate directions (at most three squares tilted) have zero first-order part, so the statement to verify is the mixed one: first-order part <= -kappa * (sum of the two smallest s_i |t_i|) and the second-order tilted-pair terms for the others. Cost estimate: 10,272 patterns x 1,024 owner choices is too many for brute force here; symmetry (label sorting, the 8 symmetries of the square) and dominance between owner choices must cut it down first.
- Size of the finite problem: the 10,272 equality patterns have only 1,459 distinct optimal layouts (positions and sides rounded to 1e-3); patterns differ mostly in separations between squares that are far apart, which are slack and do not affect first-order sensitivity. Next: reduce the 1,459 layouts by the 8 symmetries of the square and keep only tight contacts, then compute the first-order sensitivity per layout and tilt sign pattern.
### The 12 equality layouts and their first-order sensitivity [numerical, exact local MILP, code/caseR/eq_reduce.py, local_sens.py]
Up to the 8 symmetries of the square, the 10,272 equality patterns give only 12 vertex layouts (11 with five squares, plus the 2 x 2 grid with an empty fifth square): the 2 x 2 grid; 2/3 + four 1/3 (several arrangements); three halves + two quarters; halves + thirds; etc. (list in code/caseR/eq_classes.json).
Local maximum near each class (trust region radius 0.05 in positions and sides, exact fixed-angle MILP solved to optimality, gap 0), all five squares tilted by s * tau_i with random signs and |tau_i| in [0.2, 1], 25 directions per class:
- 2 - max is first order in every case: slope (2 - max)/s between 0.147 and 1.45, minimum per class 0.156, 0.420, 0.458, 0.147, 0.282, 0.334, 0.578, 0.334, 0.380, 0.507, 0.520, 0.341;
- the slopes at s = 1e-3 and s = 1e-4 agree to 3 or 4 digits (linear regime);
- divided by the sum of the two smallest s_i |t_i|, the loss is at least 0.52 (conjecture v3 kappa about 0.49).
So at every equality vertex, tilting all five squares in generic directions loses first order. Still to check: degenerate directions (some tilts much smaller than others), the interior of the equality faces (not only the 12 vertices), and a proof (rather than sampling) of the sign of the directional derivative.
- Uneven directions (three tilts |tau| in [0.2, 1], two in [0.001, 0.01], 25 per class, s = 1e-3, code/caseR/local_uneven.py): with the second-order terms of the three largest s t removed, the loss divided by the sum of the two smallest s_i |t_i| is >= 0.522 in class 0 (the 2 x 2 grid with an empty fifth cell, where a tiny fifth square can tilt cheaply) and >= 8 in all other classes (there even the strongly tilted squares lose first order: slope >= 0.058).
- Interior points of the equality faces (20 points, each the midpoint of two different total-2 optima of one pattern, code/caseR/face_points.py): generic directions (10 per point) slope >= 0.264, loss / (two smallest s t) >= 1.12; uneven directions slope >= 0.040, kappa2 >= 7.8. No direction with zero or positive first-order change was found away from the "free fifth square" class.
Summary of the evidence for the small-tilt lemma (v3): 12 vertex classes x 50 directions + 20 face points x 20 directions, all exact local optima: first-order loss everywhere, with the weakest case (class 0, a tiny fifth square in the 2 x 2 grid) still >= 0.52 x (sum of the two smallest s t).
### Dense direction scan at the 12 equality classes [numerical, exact local MILP, code/caseR/dense_dirs.py, dense_*.txt]
54,705 tilt directions (Gaussian directions, 40% with two components shrunk by 1e-1 to 1e-3), s = 1e-4, trust region 0.05, all five tilted.
- Loss 2 - max > 0 in every direction after re-solving the 2 flagged ones (class 0) with a tighter gap: both were solver noise at the 1e-7 level (re-solve: 2 - max = 4.0e-7 and 4.4e-8 at s = 1e-4, positive and growing at s = 1e-3, 1e-2, 3e-2), code/caseR/recheck_neg.py.
- Minimum of loss / (sum of the two smallest d_i |t_i|) per class: 0 (2 x 2 + empty cell): >= 0.79 on the clean samples; 1: 1.12; 2: 0.96; 3: 0.338; 4: 0.544; 5: 0.88; 6: 0.94; 7: 0.95; 8: 1.38; 9: 1.08; 10: 1.20; 11: 1.02. So the constant in conjecture v3 should be taken as kappa about 0.33 (class 3, a 2/3 + four 1/3 arrangement, same-sign tilts), not 0.49.
- In directions where two tilts are tiny, the loss is second order in s for the other three (e.g. 2 - max ~ 0.6 s^2 at class 0), exactly as v3 predicts.
Caveat: at s = 1e-4 the losses are 1e-6 to 1e-5 and the MILP feasibility tolerance is about 1e-7, so this is strong numerical evidence, not a proof.
#### Plan for turning the scan into a proof (next session)
1. For each of the 12 classes, list the tight contacts (pairs at distance 0, with the axis direction of contact) and the wall contacts.
2. Write the first-order constraint system: positions/sides x = x0 + s x1, tilts s tau; each tight constraint gives a linear inequality in x1 with right-hand side linear in tau (with |tau_i| from u = cos + |sin| at walls, and sign-dependent terms from which square's normal separates a contact).
3. The first-order change of the total is the LP max of sum(d1) over x1 under these constraints, maximised over the owner choices of each contact; show it is <= -kappa * (sum of the two smallest d_i |tau_i|) by exhibiting, for each sign pattern of tau (32) and owner choice, a dual certificate (nonnegative multipliers) - a finite list of LP certificates per class, checkable in exact arithmetic.
4. Directions where first-order terms vanish (two tiny tilts) then reduce to the second-order tilted-pair terms, handled by the two-square theorem.
### First-order model at the 12 vertices [code/caseR/first_order.py, fo_compare.py]
Model: tilts s*tau, positions/sides x0 + s*x1; walls linearised (a1 >= 0, a1 + d1 + d0|tau| <= 0); each touching pair gives a disjunction over the tight separating normals (axis direction e x owner), first-order row
  c_i1.e + tau_o c_i0.e_perp + d_i1/2 + (d_i0/2)|tau_o - tau_i| <= c_j1.e + tau_o c_j0.e_perp - d_j1/2 - (d_j0/2)|tau_o - tau_j|,  c_k1 = (a_k1, b_k1) + (d_k1/2 + d_k0|tau_k|/2)(1,1).
Coordinates must be exact (thirds, quarters): with 4-decimal coordinates the tight contacts are missed and the model is unbounded.
Result: at each VERTEX the model's first-order loss is LARGER than the slope found by the local MILP (e.g. class 1: model 0.34 vs MILP 0.30 per unit sum |tau|). Reason: the MILP may move (by up to the trust radius) along the 3-dimensional equality face to a point where the contact structure is the same but the tilt costs less; the first-order loss must therefore be minimised over the whole face, not taken at the vertex. Since x0 enters the first-order rows bilinearly with tau, the face-wise problem is a small nonconvex (bilinear) program per face: next step is to solve it by gridding / McCormick bounds over each face's x0 and the tilt directions.
### First-order inequality on the equality set [numerical, code/caseR/first_order.py, fo_faces.py, face_points2.py]
Statement checked: at an equality layout x0, for every tilt direction tau (all 32 sign patterns, sum |tau| = 1, components may be 0), the first-order change of the best total (the first-order model above, maximised over separations) satisfies
  first-order change + kappa * (sum of the two smallest d_i |tau_i|) <= 0,   kappa = 0.3.
- 12 vertex classes with exact coordinates: maximum 0 for classes 0, 3, 4 (attained in directions where at most three squares tilt) and between -0.108 and -0.056 for the other nine.
- 160 random points in the interior of equality faces (random convex combinations of three optima of one pattern): maximum 0 everywhere, except one point at +8.4e-5, which is a MILP tolerance artefact (fixing that direction gives -2e-14, and the local exact MILP shows a second-order loss 6.4e-5 s at s = 1e-3, 1e-2).
- With kappa = 0 the same holds (first-order change <= 0 everywhere, 0 only in "free" directions).
So, numerically, the first-order part of the small-tilt lemma (v3 with kappa = 0.3) holds on the whole equality set. Remaining for a proof: (1) replace sampling of face points by an exact argument per face (contact structure is constant on a face's relative interior; x0 enters bilinearly), (2) exact LP dual certificates for each sign pattern and separation choice, (3) the second-order part for the "free" directions (two-square theorem / tilted pair lemma), (4) a uniform neighbourhood size so that the first-order statement controls all tilts below eps0.
### All equality faces covered (one relative-interior point each) [numerical, code/caseR/face_relint.py, fo_relint.py]
For each of the 10,272 equality patterns, a relative-interior point of its total-2 face (LP maximising capped slacks). Up to the 8 symmetries of the square and relabelling (positions rounded to 1e-3): 166 distinct faces.
First-order model (kappa = 0.3, all 32 sign patterns, maximised over tilt directions and separation choices): maximum <= 0 at all 166 faces (largest value 0, attained only in "free" directions where at most three squares tilt). Zero-size squares (the 2 x 2 grid with an empty fifth cell) needed the ordinary wall rules (fixed in first_order.py); then that face gives 2e-14 (a first-order exchange of size between the zero square and a neighbour, net 0).
Status of the small-tilt lemma: numerically established to first order on every equality face (one point per face) and every vertex (exact coordinates). For a proof: per face, the first-order model's data depend bilinearly on the point x0 in the face; show the maximum stays <= 0 over the whole face (e.g. it is attained at face vertices, or by McCormick bounds), produce exact rational dual certificates, and add the second-order argument for free directions plus a uniform neighbourhood bound.
### Whole faces: 1,328 points [numerical, code/caseR/face_sample.py, recheck_pos.py]
For each of the 166 faces, 8 points spread over the face (convex combinations of the relative-interior point with random face vertices): first-order model with kappa = 0.3, all 32 sign patterns. 1,319 of 1,328 points give a maximum <= 0. The other 9 gave +3.7e-5 to +1.5e-4 in the big-M MILP; enumerating every separation branch as a plain LP (32 to 128 branches, no big-M) gives at most 7e-15 for all 9, so these were big-M tolerance artefacts.
So, numerically: on every equality face, at every sampled point, in every tilt direction, the first-order change is <= -0.3 x (sum of the two smallest d_i |t_i|). Next: exact rational certificates (branch enumeration + exact LP duals), and a face-wise argument replacing sampling.
### EXACT certificates at the 12 vertex classes [computer-assisted proof of the first-order model's claim, code/caseR/exact_cert.py]
For each of the 12 vertex classes (exact coordinates in thirds and quarters), each of the 32 tilt sign patterns, and EVERY separation branch (one tight separating normal, axis direction x owner, per touching pair): the LP
  maximise sum d1 + (3/10) G  over (x1, tau, G, |tau_i - tau_j| aux)  s.t. the homogeneous first-order rows, sum sig_i tau_i = 1
is certified <= 0 by exact rational multipliers (y >= 0 on the rows, mu on the normalisation, c = A^T y + mu n checked exactly with sympy rationals, mu <= 0). Total: 132,096 branch LPs, all certified (class 0: 32,768; 1: 4,096; 2: 32,768; 3: 8,192; 4: 2,048; 5: 4,096; 6: 4,096; 7: 4,096; 8: 2,048; 9: 32,768; 10: 4,096; 11: 1,024), no exceptions.
Meaning: at every axis-parallel equality VERTEX, the first-order model of the best total under tilts s*tau satisfies (first-order change) <= -(3/10)(sum of the two smallest d_i |tau_i|), proved in exact arithmetic. Remaining gaps for the small-tilt lemma: (1) the same over the interiors of the 166 faces (so far: numerically at 1,494 points), (2) justification that the first-order model is the true directional derivative (LP sensitivity with disjunctions; the model includes every separating edge normal near the axes), (3) free directions (second order), (4) uniform neighbourhood size.
#### Extending the exact certificates to face interiors: analysis [plan]
In the first-order rows the face point x0 appears only in the coefficients of the tilt variables (tau_o c_k0.e_perp, d_k0 |tau_k|, the G rows), never in the x1 columns. For a fixed tau and branch, the LP value W(x0, tau) is therefore concave in x0 on the face (x0 enters the right-hand side affinely). Options:
(a) interval relaxation on small pieces of each face: within a piece, replace each x0-dependent coefficient by its worst endpoint (the sign of each tau_i is fixed in an orthant, so this is a linear relaxation) and certify exactly as at the vertices; needs a subdivision fine enough, and the "free" directions (value exactly 0) leave no slack, so the relaxation must be exact in those directions (they involve only the squares that can tilt at second order);
(b) certificates y(x0) affine in x0 per face (bilinear identities, checkable symbolically);
(c) structural: show the free directions at interior face points are exactly the ones at the vertices of the face, and that elsewhere the value is <= -kappa' (two smallest) with a margin, then use (a) away from the free directions.
Cost estimate for (a): 166 faces x pieces x branches (32 to 1,024) x 32 signs; feasible only with pruning (most branches are dominated).
### Whole-face interval relaxation: too loose [numerical, code/caseR/face_interval.py]
Replacing every x0-dependent coefficient by its face-wide worst value (exact LP minima over the face) certifies only 6 of 166 faces; the other 160 exceed 0 by up to 0.54. Two reasons: the faces are large (sizes move between 1/4, 1/3, 1/2, 2/3), and in the "free" directions the true value is exactly 0, so ANY interval loss breaks the certificate there, however fine the subdivision. So route (a) alone cannot work; the face interiors need certificates that depend on the face point (route (b): multipliers affine in x0, verified symbolically), or a separate treatment of the free directions (route (c)).
#### Route (b) made precise: one certificate per face, checked at the face's vertices [plan, then code]
In the branch LP the face point x0 enters only the coefficients of tau, m (=|tau_i - tau_j|) and G. Fix the multipliers y of the separation, wall and G rows and mu (shared over the face). The x1 and G columns of "c = A^T y + mu n" do not involve x0. The m columns and tau columns do, affinely; they are balanced by the multipliers of the |.| rows and of the orthant rows (sig_k tau_k >= 0), which may vary with x0 and must stay >= 0. All these conditions are affine in (x0, varying multipliers) jointly, so if they hold at every VERTEX of the face (each with its own varying multipliers), they hold on the whole face by convex combination. So per face, sign pattern and branch: one LP over (shared y, mu <= 0, per-vertex |.|-row and orthant multipliers), exact over the rationals because the face vertices have coordinates in thirds and quarters. Code: code/caseR/face_cert.py.
### Face certificates: 124 of 166 faces done; diagnosis of the rest [numerical, code/caseR/face_vertices.py, face_cert.py, face_refine.py]
- face_vertices: vertices of each face (120 random objectives, all snapped exactly to multiples of 1/12; up to 21 vertices per face).
- face_cert (route (b), float LP): for 124 faces, every sign pattern and branch has one face-wide certificate. 42 faces have some branches without one; triangulating and bisecting (depth 4) resolves many but not all (unresolved: face 0 all 7,296, and 6 to 40 branches in about 25 faces).
- Diagnosis (face 0 = 2 x 2 grid with the zero square sliding along the right wall from (1,0) to (1,1)): the contact structure is NOT constant on a pattern's face. The zero square touches square 1 for y < 1/2 and square 2 for y > 1/2; the structure taken at the "relative interior" point (y = 0.001, because the slack cap 1e-3 was too small) misses the contact with square 2, so at the far vertex the model loses a constraint and its value becomes positive (0.5): a modelling artefact, not a counterexample.
Fix (next): split every face by the hyperplanes g_{pair,e}(x0) = 0 (the 40 contact functions, affine in x0) into cells of constant contact structure, including lower-dimensional cells (on them extra separation options appear, which can only enlarge the first-order feasible set, so they must be certified separately); certify each cell at its vertices with its own structure.
#### Cells of constant contact structure [code/caseR/face_cells.py, fc0.py]
- Crossing contact functions per face are few after dropping pairs that are always separated with slack (face 0: 2 crossing functions, 7 cells of all dimensions).
- Cell structure must be read EXACTLY from the cell's vertices (structure_cell): with a floating interior point a wall such as b + d = 1 can be missed (1e-9 tolerance), which makes some branch LPs unbounded (seen in face 0, cell at the zero square position (1, 1/2)).
- Cost problem: the cell at (1, 1/2) in face 0 has 4,096 separation branches (many pairs touch at corners there, 4 options each), i.e. 131,072 LPs for one cell; one-certificate-per-branch is too slow in this setting. Needed next: prune branches (an option whose first-order row is implied by another's on the whole cell can be dropped from the disjunction only if it is DOMINATED, i.e. its feasible set is contained in the other's) or certify the disjunction directly (e.g. a single MILP with exact re-check of the LP at the optimal leaf plus the branch-and-bound tree).
#### Cell certificates: progress and the next obstacle [code/caseR/fc_par.py, run_cells.sh]
- Face 0 (2 x 2 grid + zero square): 7 cells, all 688,128 (cell, sign, branch) certificates found (float LP). So the face-0 failure was entirely the modelling artefact.
- Face 7 (first of the other 41): in the full-dimensional cell, some (sign, branch) pairs have no single cell-wide certificate (best mu = +0.007), although the branch LP value is <= 0 at all 10 cell vertices and at the centroid (several vertices have value exactly 0, the "free" directions). So a cell needs triangulation and bisection as in face_refine.py.
- Cost: face 7 alone has hundreds of cells; at the current speed (about 1 cell per 45 s with 4 processes) the 41 faces would take days. Needed: (1) drop sign vectors / cells that are symmetric images of others, (2) prune dominated branches, (3) run the exact rational step only on the final certificates.
### Efficient reorganisation: the degenerate set is small [numerical, fo_relint with kappa = 0]
With kappa = 0 (plain first-order change, sum |tau| = 1, all directions including those with zero components), the maximum at the 166 face points is strictly negative for 150 faces and exactly 0 for 16. The 16 zero faces all lie at or next to three structures: the 2 x 2 grid with an empty fifth cell (class 0), the three halves + small square families next to it, and the 2/3 + four 1/3 arrangements (classes 3, 4). The margins of the 150 "negative" relint points are often tiny (1e-3) because those points sit near the same structures (the relint LP caps slacks at 1e-3).
Plan (replaces cell-by-cell enumeration):
1. Find the degenerate set D exactly: equality layouts where some direction has first-order change 0 (free squares). Expected: a few explicit low-dimensional families.
2. Away from D the first-order change is <= -m(x0) sum |tau| with m > 0 depending continuously on x0; cover E minus a neighbourhood of D with interval/LP boxes (relaxation works because there is slack), fine boxes only near D.
3. Near D: a separate analytic lemma for each explicit family (e.g. a small square inside one cell of the 2 x 2 grid: the two-square theorem / tilted pair lemma gives the second-order loss; the 2/3 + 1/3 family: same-sign tilts mesh, opposite signs cost first order).
This turns the remaining small-tilt work into a short list of explicit families plus a routine covering computation with slack.
#### Step 1: where the free directions are [numerical]
At the 16 faces with first-order maximum 0, a zero direction (kappa = 0) tilts:
- ONE square in 11 faces (a square that sits with room: the near-zero fifth square, a quarter square in the B-type cell, or one 1/3 square in the 2/3 + 1/3 layouts), consistent with the one-tilted law (loss s phi, second order);
- three squares with equal signs in 4 faces (e.g. the near-zero square plus two neighbours in the 2 x 2 grid, or three 1/3 squares in the 2/3 + 1/3 layout), consistent with "same-direction tilts mesh";
- two 1/3 squares in the exact 2/3 + four 1/3 layout.
So D consists of the near-2 x 2-with-small-fifth faces, the B-type faces and the 2/3 + 1/3 faces, and the free directions are exactly the "one loose square" and "same-sign meshing group" directions. The analytic lemmas needed near D are therefore: (i) the one-tilted law (Theorem B covers s, t >= 0.02 numerically; the exact sharp form is conjectured), (ii) a meshing lemma for a same-sign group of up to three squares, (iii) the two-square theorem for opposite signs (proved).
### Meshing data and the two-square theorem for ARBITRARY tilts
- Meshing test (code/rays/mesh_test.py, mesh_1*.txt; 22 layouts, only a same-sign group of 2 to 4 squares tilted, others axis-parallel, best found in 200 s): loss >= 1.11 x sum_group s_i phi(t_i) in every case; the tightest are two squares (0.3 and 0.2) sharing one cell of a 2 x 2 grid with nearly equal tilts.
- Two-square theorem, general tilts [proved by the same argument]: for squares A (side a, tilt t_A) and B (side b, tilt t_B) in the unit square, separated along an edge normal n (rotated into the first quadrant by the square's symmetries) with A on the low side,
    a * (low_A(n) + w_A(n)) + b * (w_B(n) + h_B(n)) <= cos(phi_n) + sin(phi_n),
  where for a unit square of tilt t: low(n) = min over vertices of n.v with its box at the origin (the lowest possible level), w(n) = its width along n, h(n) = (cos + sin of n's angle) - max over vertices with its box at the top-right corner. Every disjoint pair satisfies at least one of the 4 cases (normal of A or of B, A low or high). Equal tilts give back the earlier closed forms. Numerically (same signs, smaller side 0.2): tilts (0.01, 0.011): 1 - (a + b) >= 5.9e-5; (0.0069, 0.0117): 5.8e-5; (0.081, 0.1053): 4.4e-3; (0.01, 0.02): 1.6e-4 - second order in the tilts for same signs, first order in the smaller side times the tilt for opposite signs.
Use near D: the "loose square" and "two meshing squares in one cell" free directions are exactly two-square situations inside one cell, so this theorem (scaled to the cell) gives their second-order loss.
### Margins over the whole equality set (kappa = 0) [numerical, face_sample2.py, face_sample_k0.0_*.txt]
1,328 points spread over the 166 faces; m(x0) = -max over tilt directions (sum |tau| = 1) of the first-order change.
- m = 0 at 132 points, all in 19 faces: the 16 found before plus faces 3, 16, 97. Every point of the other 147 faces has m > 0.
- Distribution of m: 10% quantile 6e-5, 25% 1.3e-3, median 0.037. Small margins occur near the 19 degenerate faces.
Consequence for the covering step: on the 147 faces a relaxation (interval/McCormick boxes) works in principle, with boxes refined only near the degenerate faces; the 19 degenerate faces carry the free directions and need the analytic two-square (cell) argument.
The "cell" argument itself is not yet a proof: the two-square theorem scales to two squares inside an axis-parallel box, but near D the region left to the pair by its tilted neighbours is not a box, so the pair bound must be combined with the first-order bookkeeping of the neighbours (a second-order expansion of the local problem in the free directions).
## Analytic route for the small-tilt corner: two-line chord accounting + corner poking [plan, 2026-12-22]
Exact identity: for two vertical lines L1, L2 meeting every square, with each square assigned to one line,
  total = sum_lines (sum of chords on the line) + sum_i (d_i - chord_i) <= 2 - slack(L1) - slack(L2) + sum_i deficit_i,
where slack(L) = 1 - (chords on L) >= 0 and deficit_i = max(0, d_i - chord_i). Chords are >= d_i in a square's core, so deficits come only from tilted squares met in an end zone (width d c sg next to an extreme vertex). Proof of total <= 2 therefore reduces to: deficits are paid by slacks.
Key local mechanism (the one-tilted extremal layout shows it is the right one): on a line through tilted square T's end zone, the line crosses T's bounding box over length d u; the part not in T lies in T's corner triangles; a neighbour Q can fill part of it only by "poking" into a corner triangle, and the tilted pair lemma / two-square theorem bounds how deep. Two analytic statements are needed:
(P1) Poke lemma: if L meets T's end zone, then deficit_T <= (length of L inside T's box not covered by squares) + (a term paid by the poker's own constraints), with equality structure as in the tilted pair lemma.
(P2) Line choice: among valid stabbing pairs, one can choose lines avoiding end zones of all but "loose" squares (those with room), and loose squares are exactly the free directions found numerically (one loose square, or a same-sign meshing group in one cell).
Caveat: (P1) is false for a line taken arbitrarily close to T's extreme vertex (a neighbour can cover most of the box there), so the line position must be chosen using (P2); this is where the analysis has to be done carefully.

### Numerical test of the local ledger (code/analytic/poke_*.py) [2026-12-22]
Local ledger for a line L (vertical or horizontal) with squares assigned to the line where their chord is larger:
  sum over assigned squares with deficit D_T = d_T - chord_T > 0  <=  (length of L inside the union of those squares' bounding boxes not covered by squares assigned to L) + sum over assigned core-hit squares of (chord - d).
If this holds on both lines of a stabbing pair, total <= 2 follows from the exact identity (every term is local).
Test set: the 45 hunted near-extremal small-tilt layouts not settled by the core two-line criterion (hunt6/hunt7/uneven_opt/stw).
- Without the core-surplus credit and counting box parts once: closes on 41 of 45; the 4 failures are hunt6 layouts (all five tilted by 0.0005-0.009), excess up to 6e-4.
- With the core-surplus credit: closes on all 45 (hunt6 rechecked at grid 900). In the hunt6 cases the good pair is two lines close together near the middle (x ~ 0.485 and 0.515), or one line at a wall.
- Pokes: deficit squares hit deep in an end zone typically have no poke at all; where a neighbour pokes into the box, its length on L stayed below the cap d(u-1) at the chosen line (u = cos t + sin t).
Caveat: the per-square form "D_T <= in-box uncovered length" double counts when boxes on one line overlap (observed overlap up to 0.34), so the union form above is the right statement.
Next: adversarial search for a valid layout where no line pair closes the local ledger.

### Line choice (P2) data and stress tests [2026-12-22]
- Vertex lines suffice: restricting both lines to positions just inside a square's extreme vertex (walls included), the local ledger closes on all 94 small-tilt layouts and on all 280 larger-tilt hunted layouts (374/374). So the line choice can be a finite rule: lines through extreme vertices.
- Random MILP-optimal layouts with random all-tilted patterns: 72 tested, none open (64 core, 8 ledger).
- Random grown (non-optimal) layouts: the ledger fails on some, but every such layout has a guillotine cut (Yang), so it is settled anyway. Perturbing optimal layouts almost always creates a guillotine cut.
- Tight layouts maximizing a random weighted objective: 1 failure out of 22 unsettled ones, total 1.99830, a pinwheel of four big squares with a 0.02 square in a corner, all tilts tiny and of the same sign (file code/analytic/fail1.txt). Ledger excess 0.0198 (about the small square's side). It is settled by the Yang triple+pair bound (1.99846). So the local ledger is NOT universal on its own; the pinwheel-with-small-corner-square pattern needs the Yang inequality (or a different line direction).
Current decision menu, no counterexample so far: guillotine / chain / core two-line / Yang triple+pair / vertex-line local ledger.
- Second weighted-objective round (one small square allowed, side 0.005-0.05): 72 tight layouts, 51 settled by guillotine/chain/core, 21 closed by the vertex-line ledger, 0 needed Yang, 0 open.
Totals for tight weighted layouts: 43 unsettled by the three cheap criteria -> 42 ledger, 1 Yang, 0 open.
Status: the five-criterion menu has no counterexample in 374 hunted + 72 random-optimal + 94 weighted tight layouts. This is still numerical evidence. Turning it into a proof needs either (i) a proof of the local ledger inequality for lines through extreme vertices, with the pinwheel-plus-small-corner-square family handed to Yang, or (ii) a covering argument over configuration space as in the face certificates.

### Boundary (wall) ledger and the one-poke lemma [2026-12-22, proved]
Numerics: on every wall line (x = 0+, x = 1-, y = 0+, y = 1-) of 521 layouts (2084 wall lines: hunted, random-optimal, weighted tight), the local ledger of that single line, with all squares meeting it assigned to it, closes. 0 failures.
Setting. T has side d, tilt t in (0, pi/4], c = cos t, s = sin t, u = c + s, and touches the left wall with its left vertex v = (0, y_v). On the wall line, T's chord tends to 0, so its deficit is d, and its box occupies the wall interval [y_v - dc, y_v + ds] (lower part length dc, upper part length ds). The ledger for T alone needs: (length of the box interval covered by other wall squares) <= d(u - 1).
One-poke lemma. An axis-parallel square N of side e touching the wall and lying above v covers at most min(e, ds - min(e, dc) s/c) <= d c s/u of T's box; one lying below v covers at most min(e, dc - min(e, ds) c/s) <= d c s/u. It covers nothing above if e >= dc, nothing below if e >= ds.
Proof. Above: N = [0,e] x [y1, y1+e] must clear T's upper-left edge, which rises from v with slope s/c, over x in [0, min(e, dc)], so y1 >= y_v + min(e,dc) s/c, and the covered length is at most min(e, y_v + ds - y1). Maximize over e: for e <= dc the two terms cross at e(1 + s/c) = ds, giving e = dcs/u. Below: the same with the lower-left edge, slope -c/s, giving the same maximum dcs/u. Taking e >= dc (above) puts y1 >= y_v + ds, past the box.
Budget inequality. dcs/u <= d(u - 1) for all t. With p = cs, u^2 = 1 + 2p, the inequality reads p <= u^2 - u = 1 + 2p - u, i.e. u <= 1 + p, i.e. 1 + 2p <= 1 + 2p + p^2. True; equality only at t = 0, margin about d t^2/2 for small t.
Conclusion. A tilted square on a wall whose wall box is poked by at most ONE axis-parallel wall neighbour pays its whole deficit from that wall line. Checked numerically (20,000 random placements: coverage/(dcs/u) <= 0.99997, coverage - d(u-1) <= -3e-7).
Limits. (1) Two pokes, one above and one below, can reach 2dcs/u > d(u-1); this needs a neighbour below of side < ds, i.e. a square smaller than d sin t next to T. (2) On an interior vertex line (not a wall) a neighbour can extend to the left without limit, so its poke is bounded only by ds (above) or dc (below); there the ledger works only because such a neighbour is assigned to the other line. (3) Tilted neighbours add their own deficits. The next lemma to prove is the interior-vertex-line version, using the assignment.

### Line rule: one wall line + one vertex line [2026-12-22]
Test set: 520 layouts (hunted small and large tilt, random-optimal, weighted tight; the one Yang-only layout fail1 excluded).
- A closing pair with one WALL line and one vertex line exists for 507 of 520. So, given the wall-line ledger, only one interior line has to be handled.
- The 13 exceptions are all one family: a 2x2 grid of squares of side about 0.485/0.515 plus a small square (0.03-0.1) in the leftover strip. 10 of them are settled by Yang triple+pair; 3 (hunt6, all tilts below 0.001, Yang bound 2.00002) need the two seam lines x ~ 0.485 and x ~ 0.515.
- Interior line statistics (507 closing pairs): in 416 the interior line sits just inside a vertex of a square that has a deficit on it; deficit squares are mostly hit deep (535 of 696 with deficit > half the side); 135 interior lines need the core-surplus credit.
- Pokes on interior lines are NOT bounded by the one-poke bound d c s/u: 38% of deficit squares exceed it (ratio up to 56), and 119 of 696 have two or more pokers. The interior ledger closes through the union of boxes and the surplus, not square by square. So the interior-line lemma needs a different mechanism from the wall lemma.

### Interior line: payment is not square-by-square [2026-12-22]
- Pokes on the interior line measured against the budget d(u-1): 208 of 696 deficit squares are poked beyond it (up to 56x); in the worst cases a neighbour that extends past T's vertex covers almost all of T's long corner leg (length d cos t). These come from neighbours lying "beyond" the vertex (540 of 708 poker incidences), i.e. the interior analogue of the wall neighbour, which is no longer limited in width.
- Free assignment (each square to either line it meets), union-of-boxes ledger WITHOUT core surplus: some vertex pair closes for 473 of 520. With the surplus credit and larger-chord assignment: 520 of 520 (vertex pairs).
- So on interior lines the deficit of one square is paid by uncovered length or surplus elsewhere on the same line. A proof has to treat the line as a whole.
Reformulation (equivalent to the per-line ledger with the whole line as the box): the "carrying lemma" for a line L with assigned set A_L:
    sum_{i in A_L} d_i + sum_{j not in A_L} chord_j(L) <= 1.
If both lines of a stabbing pair carry their sets, total <= 2. For a wall line this is the boundary ledger (one-poke lemma covers the single-poke case). For an interior vertex line it is a one-dimensional packing statement along L that should be attacked with a Yang-type projection restricted to the strip around L (tilted squares measured by their widths in the direction of L), not with per-box accounting.

### Box scheduling: a fully local form of the carrying lemma [2026-12-22]
Criterion on a line L: each square assigned to L claims length d_i inside its own bounding-box range on L; each other square crossing L claims its chord; claims are disjoint (pieces allowed). By Hall's theorem this is feasible iff for every window W on L: sum of claims whose range lies inside W <= |W|. Feasibility on both lines gives total <= 2, and every Hall window only involves the few squares whose boxes sit inside it, so each window is a multi-square inequality along one line.
Result on the 520 layouts: some vertex pair is feasible for 507; with free assignment still 507; requiring one wall line still 507. The 13 failures are exactly the 2x2-grid-plus-small-square family found before (10 settled by Yang triple+pair; 3 with tilts < 0.001 need the global surplus credit on the seam lines).
Note: the naive projection lemma "disjoint squares meeting a common vertical line have |union of y-projections| >= sum of sides" is false (a neighbour beyond a tilted square's vertex can overlap the long corner leg); so the Hall windows must use the chosen lines and assignment, not hold for arbitrary lines.
Program for a proof of the small-tilt corner, as it now stands:
 (1) wall line: one-poke lemma (proved) + the two-poke case;
 (2) interior vertex line: Hall windows of 2-4 squares, i.e. a short list of multi-square inequalities along a line;
 (3) the 2x2-grid-plus-small-square family: Yang, plus a separate argument for tilts -> 0 (seam lines with surplus).

### Hall windows are not universal inequalities [2026-12-22]
Cluster types in feasible box-scheduling pairs (A = assigned, d = deficit, c = core, t = tilted, a = axis, N = other line): most common Adt-Adt (299, 114 near tight), Act-Act-Adt (258), Act-Adt-Adt (73), Aca-Adt (46).
The basic two-square window inequality "|proj_y S1 U proj_y S2| >= d1 + d2 for disjoint squares meeting a common vertical line" is false in general (random search: -0.31), and false even when L is just inside S1's extreme vertex (-0.24). The failure is the deep thin poke of the tilted pair lemma: the corner offsets (X, Y) satisfy only min(X, Y) <= a c s/(c+s), so the y-overlap Y can be large when the x-overlap X (where L must sit) is small.
So the windows that close in the near-extremal layouts close because of the rest of the layout (walls, the other squares), not by a short universal inequality. Mixed pairs (one vertical, one horizontal line; still total <= 2) do not close the 13 grid-plus-small-square exceptions either.
Conclusion: the line-ledger route gives a clean proved piece (wall one-poke lemma = the corner step of the tilted pair lemma) and a strong numerical rule, but not a short list of universal lemmas. The universal content is the tilted pair / two-square theorem inside a cell; the next attempt is a cell argument: near-extremal => near 2x2 cell structure => two-square theorem in the cell holding two squares.
Cell test (code/analytic/cell_bound.py): grid lines x = al, y = be with every bounding box inside one cell and at most two squares per cell exist for only 45 of 667 layouts (all 45 then give cell bound <= 2). In the rest, boxes of tilted squares straddle the grid lines, again through corner triangles. So an exact cell argument needs a rule for boxes that cross into a neighbouring cell's corner region: the same difficulty as the corner pokes.

### Further negative results and compute estimate [2026-12-22]
- Wall carrying "squares touching one wall have total side <= 1" is false: exact fixed-angle MILP with all squares touching the left wall gives 1.013 at max tilt 0.02, 1.039 at 0.05, 1.074 at 0.1, 1.20 at large tilts (three squares: a tilted one between two axis squares, i.e. the two-poke case). The excess is first order (about 0.7 t). So even the wall ledger needs the rest of the layout.
- Cell argument with crossings: only 169 of 667 layouts have every square crossing its cell by at most the one-poke size.
- Lazy branching for face certificates (code/caseR/fast_cert.py): a certificate that uses no row of a pair covers all its options, so pairs are branched only when needed. About 95 LPs per (cell, sign pattern) instead of 1024. Face 7 still has 645 cells; 21 cells took 9 minutes on 4 cores, with 15 (cell, sign) leaves failing (need subdivision). Estimated several hours per face for the 41 remaining faces. Resumable output: fast_<face>_<part>.txt.

### Pointer for the parallel face certification (step 1) [2026-12-22]
Remaining faces: code/caseR/bad_faces.txt (41 faces). Fast certifier: code/caseR/fast_cert.py (lazy pair branching, resumable; usage: python3 fast_cert.py <face> <part> <nparts>, output fast_<face>_<part>.txt). Cells: face_cells.cells(fi, maxk=8) and face_cells.structure_cell. Kept in place; the parallel run writes to erdos106/cert41/.

### Step 3 (degenerate faces): what the free directions are [2026-12-22]
The 19 degenerate faces come in three explicit families (see vertex lists): (a) 2x2 grid of near-halves with a fifth square of size -> 0 (faces 0, 3, 4, 8, 23, 33, 46, 92, 97 and neighbours), (b) the 2/3 + four 1/3 layout and its neighbours (5, 16, 17, 26, 27, 52), (c) B-type: three halves + two quarter squares in one cell (11, 14, 25, 36).
Mechanism of a free direction: a big square tilts (first-order loss d|tau| in its box) while a small square grows into the empty corner triangle of its box (first-order gain d|tau|). The two cancel at first order. At second order the balance is exactly the one-poke / tilted pair inequality: loss d(u-1) against gain at most d c s/u, margin d(1 + cs - u)/u = d((1+p) - sqrt(1+2p))/u ~ d t^2/2 > 0. A zero-size square's own tilt is irrelevant (it contributes 0).
So the second-order statement needed on the degenerate faces is the tilted pair lemma (proved, any tilt) applied to the poking pair, provided the pair can be isolated in a cell; the isolation is the open part (neighbours are tilted, so the cell is not an exact box).
Check on the 13 grid-plus-small layouts: 2 - total exceeds the sum of the big squares' one-poke margins by factors 6 to 580, i.e. those layouts also pay first-order losses elsewhere; the one-poke margin is the floor that remains in a pure free direction.

### Unified view of steps 3-5 and a size estimate [2026-12-22]
For fixed tilts t the problem is the fixed-angle MILP; its value V(t) is a max over disjunction branches of LPs whose coefficients are trig functions of t. A rigorous proof of "V(t) <= 2 for all t" splits as:
 - branches whose LP value at t = 0 is <= 2 - mu (margin leaves): keep the t = 0 dual certificate; for |t| <= delta the bound moves by at most C|t| with explicit C (|sin t| <= |t|, 1 - cos t <= t^2/2, variables in [0,1]); fine while C delta <= mu.
 - equality branches (value exactly 2 at t = 0): LP sensitivity gives V(t) <= 2 + r V1(theta) + C2 r^2 with V1 = the first-order model (face certificates), so the step-4 justification is standard parametric-LP duality with an explicit remainder; on free directions (V1 = 0) the r^2 term must be the tilted pair / one-poke margin (step 3).
 - everything with some tilt not small (step 5): here a direct cover of tilt space is too large. Rough count: if V(t) <= 1.99 away from t = 0 and V is 1-Lipschitz in each tilt, boxes of width 0.01 over [0.1, pi/4]^5 need about (70)^5 ~ 1.7e9 fixed-angle MILP certificates; near t = 0 the margin is only ~ t^2 so the boxes must shrink further. So step 5 needs an analytic reduction (for example a bound that separates the tilts, or the menu criteria with proofs), not brute force.

### Step 3 numerics: local second-order constants on the degenerate faces [code/caseR/local_probe.py, loc_probe_*.txt]
Exact fixed-angle MILP with positions and sizes restricted to within 0.05 of the face's relative-interior point, along every first-order-free tilt direction found (zero-size squares' tilts dropped), r = 0.01, 0.02, 0.04:
- (2 - V_loc)/r^2 converges as r -> 0 and lies between 0.139 and 0.94 for every non-trivial free direction on faces 4, 5, 8, 11, 14, 17, 23, 25, 26, 27, 33, 36, 46, 52, 92 (faces 0 and 3 have only zero-size-square directions; 16 and 97 not reached in the time limit).
- Smallest constant 0.1389 (about 5/36): one 1/3 square tilted in the 2/3 + four 1/3 family (faces 5, 17, 26, 27, 52). This is below the naive one-tilted value s/2 = 1/6 for s = 1/3, so the one-tilted law s*phi is not the exact second-order constant here; the neighbours re-arrange.
- Typical: 0.22-0.25 (one big + small poking pair, family (a)), 0.44 (B-type quarter square), 0.49-0.94 for groups of 2-3.
- Directions tilting only a zero-size square give V_loc = 2 exactly (allowed: we need <= 2).
So the second-order loss is strictly positive in every non-trivial free direction, with constant >= 0.138 r^2 (r = max |tilt|) locally. A proof still needs the second-order model in exact form (step 3-c) and the remainder bound (step 4).

### Why steps 4 and 5 cannot be closed by brute-force covering [2026-12-22]
For fixed tilts the positions are LP variables, so only the 5 tilts need boxing. An interval-LP certificate on a tilt box of width h loses about C h (C = sensitivity of the LP value to the trig coefficients, order 1-10), while the true margin is about c r^2 in free directions (c >= 0.138) and about m r elsewhere.
- Small tilts, shell r in [r0, delta]: boxes of width h ~ c r^2 / C; the count is dominated by r0, about (C/(c r0))^5. With C/c ~ 100 and r0 = 0.01 that is ~1e20 boxes. So the region r < delta needs an analytic second-order argument with an explicit remainder that is valid up to a fixed delta (not a shrinking cover).
- Tilts not small (step 5): even with a margin 0.02 and C ~ 2, boxes of width 0.01 over [0, pi/2)^5 give ~1e11 fixed-angle LP families (1e9 after symmetry), each a disjunctive problem. Infeasible here.
Conclusion: a computer-assisted proof of the all-tilted case needs analytic reductions of the tilt dimension (e.g. pair/triple bounds that involve only 2-3 tilts at a time, or a proof that the extremal tilts are small), not more computing. The face certificates (step 1) remain useful only as the first-order part near the equality set.

### Step 5 re-planned: regions by how many tilts are large [2026-12-22]
Data: exact fixed-angle optimum with every tilt in [0.1, pi/4] (mod pi/2, random signs): max 1.819 over 12 samples; every tilt in [0.3, pi/4]: max 1.795. So with all five tilts large the margin is about 0.18.
Robust box MILP (code/analytic/box_relax.py): for x >= 0, each constraint coefficient replaced by its minimum over a tilt box gives a relaxation valid for every tilt in the box. At tilts (1.206, 1.031, 0.543, 0.47, 1.162): box width h = 0, 0.01, 0.02, 0.05 gives 1.771, 1.786, 1.807, 1.849, i.e. an error of about 1.6 h, inherent (the separating normal is only known to within h, times a distance of order 1).
- R5 (all five tilts >= 0.1): boxes of width about 0.08 should certify. Squares are unlabeled, so sorted tilt boxes suffice: about C(22,5)/2 ~ 13,000 boxes of 1-2 min each; a long but finite background job.
- R1..R4 (some tilts large, some small): one big-tilt square (box [0.5, 0.6], side >= 0.3 or >= 0.1) with four axis-parallel squares already relaxes to 2.083 / 2.117 > 2, while the true loss there is only s*phi(t) ~ 0.015. The margin is too small for boxes; and when the big-tilt square shrinks to 0 the optimum tends to 2 (four halves). So R1..R4 need analytic treatment: the one-tilted proof (Theorems 1', 1*, tilted pair lemma, interval cover in (s, t)) extended to near-axis neighbours, and a "tiny square in a gap" lemma for small big-tilt squares.
- R0 (all tilts small): steps 3-4.
So the proof map is: R0 (corner analysis), R1..R4 (extend the one-tilted proof to perturbed neighbours), R5 (box cover).

### Correction: "Yang triple + pair" is not a proof criterion [2026-12-22]
code/rays/yang_pair_test.py bounds the triple by Yang's master inequality (3.6) but adds the ACTUAL side sum of the remaining pair. That is an optimistic diagnostic (it asks whether the inequality is tight enough on this layout), not a certificate: a proof would need a proved bound for the pair as well. So every statement above of the form "settled by Yang triple+pair" (the pinwheel-plus-small-square layout fail1, 10 of the 13 grid-plus-small exceptions, and the 17 layouts in the earlier menu count) means only "Yang's inequality is not the obstacle there", not "proved". The proved criteria in the menu are: guillotine cut (Yang's theorem), chain lemma, core two-line criterion. The local ledger is numerical.

### Why generic cover + local analysis regresses [2026-12-22]
The set where the optimum equals 2 is the axis-parallel equality set together with layouts where some squares have side 0 (those can have any tilt). Margins vanish to second order near it (constant >= 0.138 r^2 in free directions). A finite cover needs a local theorem with explicit constants on a FIXED neighbourhood of radius delta; outside it the margin is ~ c delta^2 and box relaxations lose ~1.6 h, so boxes of width ~ c delta^2 / 1.6 are needed over a 5-dimensional tilt space (for delta = 0.1 about 1e-3: far too many). R1..R4 inherit the same problem around the one-tilted extremal family. A proof therefore needs a new global inequality (in the spirit of Yang's master inequality but valid without a cut), not more covering.

### New idea: edge-parallel windows (no first-order loss) [2026-12-22]
Window lemma [proved]: a segment inside a square parallel to its near-vertical edges has length exactly d and vertical extent d cos t (t = tilt folded to [0, pi/4]). For a square with y-projection [y, y + d u], these "vertical windows" are the intervals [y + l d s, y + l d s + d c], l in [0, 1]. If several squares get windows with pairwise disjoint y-ranges, then sum d_i cos t_i <= 1 (the windows are disjoint subintervals of [0, 1]).
Hence, if the five squares split into two groups, each with disjoint windows (vertical or horizontal), then
  total = sum d_i <= 2 + sum d_i (1 - cos t_i) - (gap1 + gap2),   gap_g = 1 - sum_g d_i cos t_i >= 0.
Unlike chords on straight lines, windows never lose to first order (no end zones). The excess sum d (1 - cos t) ~ sum d t^2/2 is second order and must be paid by the gaps. Example: below a window placed at its highest position there is a corner leg of length d s; with one axis poker the uncovered part is >= d s - d c s/u = d s^2/u >= d (1 - cos t) (since (1 + c)/u >= 1). So the one-poke lemma pays exactly this excess.
Stackability of two squares in one group (vertical windows): lower's earliest window end <= upper's latest window start, i.e. (overlap of their y-projections) <= d_low s_low + d_up s_up.
Next: test whether every layout admits a 2-partition into stackable groups (each group vertical or horizontal).

### Scheduling reduction (half-angle windows) [2026-12-22]
Half-angle window lemma [proved, algebra]: for a square of side d and folded tilt t in [0, pi/4], segments in direction t/2 from vertical that cross the two near-horizontal edges exist exactly for start parameter l in [0, 1 - tan(t/2)], have length d/cos(t/2) and vertical extent exactly d, and their y-ranges are [y + s, y + s + d] for every s in [0, d(u - 1)] (end = y + d u exactly, since sin t tan(t/2) = 1 - cos t). So the square "contains a vertical window of length d anywhere inside its y-projection".
But the conclusion needs no geometry at all: if a group of squares admits pairwise disjoint sub-intervals of length d_i inside their y-projections (or x-projections), then sum_g d_i <= 1 trivially.
Scheduling lemma (conjecture S): every packing of five squares (any tilts) splits into two groups, each schedulable on the x- or y-axis in this sense. S implies f(5) <= 2 immediately.
- For axis-parallel squares S is exactly the classical argument (chain triple / two stabbing lines give groups with disjoint projections).
- Numerics (code/analytic/sched2.py, sched_stress.py): S holds on all 536 collected layouts (hunted near-extremal small and large tilts, random optimal, weighted tight, random grown, the pinwheel fail1, the 2x2-plus-small family) and on 106 new random tight layouts (all tilt magnitudes). No failure.
- S is a 1D combinatorial statement about the projections only: intervals of length d u (u = cos t + sin t) and demands d. It reduces f(5) to understanding how much two disjoint squares' projections can overlap relative to the slacks d(u - 1).
Caution: S is stronger than f(5) <= 2 and may fail somewhere; the next step is an adversarial search.

### Lemma P (pair scheduling) [numerical + partial proof, 2026-12-22]
Statement: any two disjoint squares (any tilts) can be scheduled together on the x-axis or on the y-axis (disjoint sub-intervals of lengths a, b inside their projections).
Numerics: 89,620 random disjoint pairs and 30,000 touching pairs (square 2 slid onto square 1 from a random direction, any tilts): always schedulable; worst slack exactly 0 (axis-parallel contact).
For crossing projections (neither contains the other) pair scheduling on an axis is equivalent to: the shrunken intervals [x + s, x + d] (s = d(u - 1), length d(2 - u) > 0) are interior-disjoint. So the "x-conflict" relation is an interval-intersection relation, as in the axis-parallel proof.
Proof sketch of the hardest sub-case (A tilted by alpha, B axis-parallel resting on A's rising top edge at horizontal distance X from its left end): x-overlap X, y-overlap a sin(alpha) - X tan(alpha), slack a(u - 1). Both conflicts would need a(u - 1) < X < a cos(alpha) tan(alpha/2); this interval is empty because sin(alpha)[(u - 1) - cos(alpha) tan(alpha/2)] = (1 - cos alpha)(1 - sin alpha) >= 0 - the same quantity as in the tilted pair lemma. The general proof (both tilted, other contact types) should follow the tilted pair lemma's case split along the separating edge.
Open for S: joint scheduling of 3+ squares is not implied by pairwise scheduling (a middle square poked from both sides on one axis, e.g. the wall-sum example). In a five-square layout such a triple must be split between the two groups; the combinatorial proof of S has to handle this.

### S is false in general; where it fails [2026-12-22]
Counterexamples (code/analytic/pinwheel_test.py, pinwheel_cap.py; s_fails.txt, pinc_*.txt): one big tilted square T (side 0.60-0.77, tilt 0.4-0.78, box side d u 0.85-1.0) with four small squares (0.19-0.28) in the four corners of the unit square, i.e. in T's box corner triangles. No triple is schedulable on either axis (two corner squares on each side use both ends of every projection), so S fails. Totals 1.69-1.75 only; hill-climbing on the total while keeping S false did not raise it above 1.698 from these starts.
Size threshold: with all sides capped at 0.55 (box side <= 0.78), 28 pinwheel-type tight layouts all satisfy S; with caps 0.60 / 0.63 / 0.66 failures appear (smallest failing box side 0.846).
Patch idea (big tilted square): if T has side d and the other four squares sit outside T's box except for pokes into its corner triangles, the symmetric bound is total <= d + 2(1 - d u) + 4 d c s/u = 2 - d(2 - u)/u (using u^2 = 1 + 2cs), which is < 2 for every tilt. The asymmetric case needs the balanced four-sides argument of the one-tilted proof, now with tilted corner squares.
So the candidate theorem is: S holds when every box side d u is below a threshold (about 0.8), and a big-square argument covers the rest.

### Reduction of f(5) <= 2 to Lemma P + Lemma NT [2026-12-22]
Given Lemma P (every disjoint pair is schedulable on x or y), S fails iff NO triple is schedulable on x or y (NT): a schedulable triple plus the complementary pair gives two groups, and any schedulable group of 4 contains a schedulable triple. Quantitatively, with Omega = min over triples and axes of the scheduling overflow, total <= 2 + max(Omega, 0) - ... more precisely total <= (1 + Omega) + 1 for the best triple, so total <= 2 whenever Omega <= 0.
So: f(5) <= 2  <=  Lemma P  +  Lemma NT: "if no triple is schedulable on x or y, then total <= 2".
Evidence for Lemma NT:
- local search for the largest total among NT layouts (code/analytic/notriple.py, from 75 S-failing starts): 1.785; S-failing (sfail_climb.py): 1.778. A large margin (about 0.2).
- Omega on all 536 collected layouts: never > 0; among the 287 near-extremal ones (2 - total < 0.01) Omega is in [-0.0059, 0], often exactly 0 (a triple fits exactly, e.g. a wall-to-wall column).
- Pushing Omega up by random valid moves while keeping total >= 1.98 (or >= 1.90): Omega never became positive (omega_push.py). So near the extremal layouts some triple stays schedulable.
Difficulty for a computer proof of Lemma NT: the exact NT MILP (nt_milp.py, 360 extra binaries) is slow (bound ~3.3 after 100 s) and, with non-strict inequalities, admits the axis-parallel equality layouts (value 2 at zero tilt, where a triple is schedulable with zero slack). A proof must either show Omega <= 0 robustly near the equality set (a local lemma) or find a structural argument for NT layouts.

### Lemma P (pair scheduling) - PROOF [2026-12-22]
Statement. For two disjoint squares A (side a) and B (side b), any tilts, there is an axis (x or y) and an order such that disjoint sub-intervals of lengths a and b can be chosen inside their projections on that axis.
Scheduling conditions used (projections X = [x, x + side*v], v = cos + sin of the folded tilt, slack s = side*(v - 1)):
- y, A first: a(1 - c) <= y_B + s_B in the coordinates below (Cond Y);
- x, B first: x_B + b <= s_A (Cond XL).
Normalisation. By the separating axis theorem some line l parallel to an edge of one square separates them; call that square A. Rotations by multiples of 90 degrees and reflections preserve the pair of coordinate axes, hence the statement; use them to make l's direction angle alpha lie in [0, pi/2) and A lie below l. Translate l to contain A's top edge (it still separates). Coordinates: P = (0,0) left end of A's top edge, c = cos alpha, s = sin alpha, m = tan alpha >= 0. A = conv{(0,0), (ac, as), (ac + as, as - ac), (as, -ac)}: x-projection [0, a u], y-projection [-ac, as], u = c + s, s_A = a(u - 1).
B has folded tilt beta in [0, pi/2), cb = cos beta, sb = sin beta, vb = cb + sb, projections [x_B, x_B + b vb], [y_B, y_B + b vb]; its bottom vertex is (x_B + b sb, y_B) and its right vertex is (x_B + b vb, y_B + b sb). B lies in {y >= m x}.
Suppose Cond Y and Cond XL both fail: y_B < a(1 - c) - s_B and x_B > s_A - b. Note the identity
   m s_A - a(1 - c) = a (1 - c)(1 - s)/c >= 0.                              (*)
Case beta <= alpha. Right vertex above l: y_B + b sb >= m(x_B + b vb) > m s_A + m s_B - b sb. With Cond Y failing:
   m s_A - a(1 - c) < b[(1 - cb) - m(vb - 1)] <= b[(1 - cb) - tan(beta)(vb - 1)] = -b(1 - sb)(1 - cb)/cb <= 0,
contradicting (*).
Case beta > alpha. Bottom vertex above l: y_B >= m(x_B + b sb) > m(s_A - b(1 - sb)). With Cond Y failing:
   m s_A - a(1 - c) < b[(1 - sb)(1 + m) - cb] <= 0, because (1 - sb)(1 + m) <= cb <=> 1 + tan(alpha) <= (1 + sb)/cb = sec(beta) + tan(beta), true as tan(beta) > tan(alpha).
Contradiction again. So Cond Y or Cond XL holds: the pair is schedulable. QED.
(The key quantities (1 - c)(1 - s) are the same as in the tilted pair lemma.)
Consequence: f(5) <= 2 now reduces to Lemma NT alone ("if no triple is schedulable on x or on y, then total <= 2").

### Lemma NT: structure and a failed attempt [2026-12-22]
NT layouts found (156, code/analytic/s_fail_all.txt filtered by notriple.no_triple): totals up to 1.785. The best ones are "a diamond plus four": one square tilted close to 45 degrees (folded tilt 0.72-0.79) with side 0.43-0.47, and four nearly axis-parallel squares of sides 0.25-0.42 around it. Earlier S-failures (one big tilted square with four corner squares) are another NT family with totals <= 1.75. Largest side in NT layouts ranges from 0.426 to 0.773.
Attempt (fails): use centered windows W = [x + s/2, x + s/2 + d]; if three are pairwise disjoint the triple is schedulable; otherwise two vertical lines meet all centered windows (interval-graph argument), and a line with >= 3 squares would give a y-schedulable triple IF two disjoint squares crossing a common vertical line inside their centered windows always had y-overlap <= (s1 + s2)/2 (Lemma H). Lemma H is false (random touching pairs: excess up to 0.63 for crossing projections, 0.40 for nested ones; big tilted squares side by side, or a square inside a tilted square's corner pocket). So NT needs a quantitative argument (NT forces a large tilted square or pockets, which cost total), not a pure combinatorial one.
Current state of the f(5) program: f(5) <= 2 follows from Lemma NT alone (Lemma P proved). NT: numerical evidence with margin about 0.2.

### Central-square lemma and the structure of NT layouts [2026-12-22]
Central-square lemma [proved, under the triangle condition below]. Let D have side d, folded tilt theta, u = cos theta + sin theta, and suppose the other four squares lie beyond four DISTINCT edge lines of D (each in the closed half-plane beyond one edge). Let n = (cos theta, sin theta) (one edge normal pair) and n' = (-sin theta, cos theta). n.x ranges over an interval of length u on the unit square, and D occupies a slab of width d along n. A square Q in the corner region {x in [0,1]^2 : n.x <= k} (a right triangle with legs k/cos, k/sin) has side <= k/u: the axis-aligned inscribed square has side k/u and the one on the hypotenuse k/(1 + cs) <= k/u since u = sqrt(1 + 2cs) <= 1 + cs. So the two squares beyond the two edges with normal +-n sum to at most (u - d)/u = 1 - d/u; same for n'. Hence
   total <= d + 2(1 - d/u) = 2 - d (2 - u)/u  < 2.
(Condition used: each region beyond an edge, inside the unit square, is the corner triangle; to be checked in general.)
Numerics: all 156 NT layouts found have this central structure, and their totals EQUAL the bound 2 - d(2 - u)/u (difference < 4e-13). So these NT layouts are exactly extremal for the central-square lemma.
Important consequence: NT has NO uniform margin. A 2 x 2 grid of four squares of side 1/2 - d/(2u) with a tiny tilted square D (side d) in the middle is NT (every triple needs more than 1 on both axes: e.g. BL + BR + d = 1 - d/u + d > 1) and has total 2 - d(2 - u)/u -> 2 as d -> 0. So Lemma NT is sharp near the equality set; it cannot be proved by a cover with margin, but the central-square lemma handles it exactly.
Program for f(5) <= 2 now:
 (1) Lemma P [proved];
 (2) Lemma C: NT implies the central structure (one square D with the other four beyond four distinct edge lines of D, each in a corner triangle) [numerical: 156/156];
 (3) central-square lemma [proved under the triangle condition].

### Lemma C stress test and a relaxed central lemma [2026-12-22]
Generator (code/analytic/nt_center_gen.py): a random square D near the middle and four squares grown from the four quadrants (random tilts, jiggles). About 49,000 layouts, 347 NT. 338 have the exact central structure; 9 do not (totals 1.22-1.45).
In each of the 9, one assignment of the four others to the four edges of D works with ONE square crossing its edge line by an intrusion delta (0.005 to 0.112), all other squares beyond their edges. Relaxed central bound: a square crossing the edge line by delta lies in {n.x <= k + delta}, so
   total <= 2 - [d (2 - u) - sum delta]/u,
which is 1.71-1.94 < 2 for all 9.
So the working form of Lemma C is: NT implies a square D and an assignment of the others to distinct edges of D with total intrusion sum delta < d(2 - u) (intrusions only near D's vertices, where the intruder is separated from D by its own edge). Proving this needs (a) a geometric bound on the intrusion depth (the intruder pokes past D's edge line only within D's corner, like the tilted pair lemma), and (b) the combinatorial step NT => pinwheel around some D. Also still to check: the corner-triangle condition used in the central lemma.

### Attempts at (b) "NT => pinwheel" [2026-12-22]
- S* (two groups, each scheduled along a chosen direction, weights min(1, u_i(phi)/U(phi))) is NOT a unifier: it holds for only 159 of 347 NT layouts. The central lemma really uses both walls of the corner (largest square in a corner triangle is the axis-aligned one), not just a projection.
- Structure: in all 347 NT layouts some square M is the middle of a non-schedulable triple on a vertical line AND of one on a horizontal line; in 339 of them all four others lie beyond edge lines of M.
- "Squeeze lemma" (A, M, C on a common vertical line, not y-schedulable => A + C + m/u_M <= 1) is FALSE in general (excess 0.499): the common line can pass through slivers where squares only touch (near-axis 2 x 2 grid, line x ~ 0.5 meets four squares at their edges), so "on a common line" does not mean stacked. This is the same end-zone problem as in the line ledger, now in the combinatorial step.
So (b) needs a notion of "genuinely stacked" (e.g. crossing in the core, or separated by a line parallel to an edge of the middle square) before a squeeze inequality can hold. Not done.
Attack on the relaxed central bound (code/analytic/relaxC_attack.py): hill-climbing among NT layouts from the 9 non-central ones raised the relaxed bound 2 - [d(2-u) - sum delta]/u to 1.982 (still < 2) while the actual totals stay near 1.39. So the relaxed bound is weak for intrusions and may exceed 2 for some NT layouts with low totals; Lemma C should be stated with a sharper intrusion term or with a different choice of D. Status: (a) and (b) open.

## Central bound B(D) and Lemma T (proved)

**Lemma T.** Let n=(cos psi, sin psi), hi(psi)=max over [0,1]^2 of n.x, u(psi)=|cos psi|+|sin psi|. A square (any tilt) inside {x in [0,1]^2 : n.x >= h} has side q <= (hi(psi)-h)/u(psi).

Proof. By the symmetries of the unit square take c=cos psi>=0, s=sin psi>=0, so hi=u=c+s. Let the square have tilt theta in [0,pi/2), v=cos theta+sin theta, bounding box [x0,x0+qv]x[y0,y0+qv] inside [0,1]^2, so x0,y0 <= 1-qv. Its bottom vertex is (x0+q sin theta, y0) and its left vertex is (x0, y0+q cos theta). Let f=cx+sy. With weights cos theta/v and sin theta/v,
min f over the square <= (cos theta f(bottom) + sin theta f(left))/v = c x0 + s y0 + (c+s) q sin theta cos theta / v
                      <= (c+s)(1-qv) + (c+s) q (v^2-1)/(2v).
Since (v^2-1)/(2v) <= v-1 for v>=1 (equivalent to v+1 <= 2v), this is <= (c+s)(1-q). The square lies in {f>=h}, so h <= (c+s)(1-q), i.e. q <= (c+s-h)/(c+s). QED.
Numerical check: 600 random (psi,h), LP over 46 tilts, worst excess 4e-16 (lemmaT_test.py).

**Central bound.** For squares D,Q let Psi_D(Q) = directions psi with min_Q n.x >= max_D n.x (Q beyond D). By Lemma T,
q <= b_D(Q) := min over psi in Psi_D(Q) of (hi(psi)-h_D(psi))/u(psi), so total <= B(D) := d + sum_{Q != D} b_D(Q).
With o=(1/2,1/2): (hi-h_D)/u = 1/2 - rho_D(psi), rho_D(psi) := (h_D(psi)-n.o)/u(psi). Hence
  B(D) <= 2  <=>  sum_{Q != D} rho*_D(Q) >= d,  rho*_D(Q) := max over Psi_D(Q) of rho_D.
Also rho_D(psi)+rho_D(psi+pi) = d u(psi-t_D)/u(psi) =: d r(psi), with r in [1/sqrt2, sqrt2]; rho_D >= 0 everywhere iff o in D.
Consequences:
- Double sandwich: if the four others split into two pairs each having antipodal separating directions, B(D) <= 2 + d - d(r1+r2) < 2.
- Triple form (T): d + b_D(Q1) + b_D(Q3) <= 1 <=> rho*(Q1)+rho*(Q3) >= d; then total <= 2 by the two-square theorem on the other two.
- An antipodal pair alone gives T when u(psi - t_D) >= u(psi) (e.g. psi axis-parallel, or D axis-parallel).

**Numerics (central3.py, exact edge normals added to the direction grid).** On all 1060 collected layouts: either a schedulable triple (S, 536) or B(D) <= 2 for some D. Every S-failing layout (524) has some D with B(D) <= 2; the largest best-B among them is 1.966. Choosing D as the square whose centre is nearest (1/2,1/2) already works for 523 of 524. Double sandwich holds for 495 of 524; T for 523 of 524.
Open: the combinatorial step "no schedulable triple => some D with sum rho* >= d".

## Framed D (numerics)
Call D framed if the four others can be matched to D's four edges, each beyond the line of its edge. Then the central lemma gives total <= 2 - d(2-u)/u.
- 495 of the 524 S-failing layouts have a framed D (framed.py); the other 29 have totals 1.22-1.47.
- Hill-climbing on total while keeping "S fails and no framed D" (unframed_climb.py, 4 x 500 s) reaches only 1.667.
So the open combinatorial step can be stated with room to spare: if no triple is schedulable and no square is framed, then total <= 1.7 (numerically). This is independent of the face-certificate gaps reported in cert41/SUMMARY.md (those concern the small-tilt region, not this lemma).

## Chain inequalities and the chain LP
**Chain lemma (from Lemma T).** If S1,...,Sk (k>=2) are ordered along a direction psi (each beyond the previous along n_psi), then
  s1 + sk + sum_{1<i<k} s_i u(psi - t_i)/u(psi) <= 1.
Proof: Lemma T for S1 in {n.x <= min_{S2} n.x} and for Sk in {n.x >= max_{S_{k-1}} n.x}; each middle square takes width s_i u(psi-t_i) along n_psi; the unit square has width u(psi). For psi axis-parallel the middle coefficients u(t_i) are >= 1, so three squares in an axis chain sum to <= 1, and total <= 2 by the two-square theorem.
The framed case is two chains (Q1,D,Q3) and (Q2,D,Q4) along D's edge normals: total + d(2/u - 1) <= 2.

**Chain LP (chain_lp.py).** Columns: all chains (lengths 2-5, directions on a grid plus exact edge normals, Pareto-maximal coefficient vectors) and schedulable triples, each with right side 1. LP min sum(lambda) subject to coverage >= 1 bounds the total. Result on the collected layouts: LP <= 2 for all valid layouts except 11 with totals 1.34-1.44 (one more failure is an invalid, overlapping data entry). Adding the position bounds s_Q <= b_D(Q) closes those 11 (LP 1.87-1.90, chain_lp2.py).

## Structural route: piercing lines (no 3-chain on an axis)
If no three squares are stacked along x (pairwise separated by vertical lines), then by Mirsky's theorem the x-order splits into two antichains; an antichain of intervals with pairwise overlapping interiors has a common interior point (1-D Helly). So two vertical lines x=a, x=b meet every square's x-projection in its interior; likewise two horizontal lines y=c, y=e. An axis chain of three is schedulable, so "no schedulable triple" implies this.
- Axis-parallel squares: each square contains one of the four points (a or b, c or e) in its interior; five squares and four points force two to overlap. So for axis-parallel squares a schedulable triple always exists and total <= 2 follows from the pair lemma. (Classical case, but it is the mechanism.)
- Tilted squares: the pigeonhole gives two squares X, Y with a common cell: the rectangle (intersection of the group's x-projections) x (same for y) lies in bbox(X) and bbox(Y) but each of its points is outside X or outside Y, i.e. in a corner triangle of X or of Y. Corner triangles are thin for small tilt, so the shared rectangle is small: the layout is close to having a 3-chain. Next: turn this into a quantitative bound (to be tested).
Numerics (pierce.py, 524 S-failing layouts): no axis 3-chain in any (as proved). The minimal/rest split always has sizes 3+2 on each axis. In 484 layouts exactly one square meets both common x-intervals and both common y-intervals ("central square"), and it is exactly the framed square. The other 40 have totals <= 1.47 (unframed or framed by a non-central square).
Target statement now: no schedulable triple => (3+2 piercing on both axes) => the central square exists and is framed, unless the total is below 2 by the chain/T bounds. The extremal picture (four corner squares + one centre square) is exactly this pigeonhole: 5 squares, 4 piercing points.

## Balanced-directions form of B(D)
Write m_D for D's centre, w = m_D - o. For directions phi_Q in Psi_D(Q):
  sum_Q rho_D(phi_Q) = (d/2) sum_Q r(phi_Q) + w . N,  N := sum_Q n(phi_Q)/u(phi_Q),  r(phi)=u(phi-t_D)/u(phi) >= 1/sqrt2.
So B(D) <= 2 as soon as w . N >= d - (d/2) sum r, and in particular when w . N >= -(sqrt2 - 1) d.
- Double sandwich (two antipodal pairs): N = 0. Any two chains (Q1,D,Q3), (Q2,D,Q4), in any directions, give total <= 2 - d(r1 + r2 - 1) <= 2 - (sqrt2 - 1) d.
- So a centred D (w small) or four separating directions that nearly cancel already suffice; the extremal picture (corners around a small centre square) uses the two diagonal chains.
Note: in the extremal picture the piercing-line stacks are {BL, C, TL} (vertical) and {BL, C, BR} (horizontal); they share BL, so the double sandwich must come from the diagonal chains, not from the piercing stacks directly.

## Cells of the piercing grid (cells.py)
Cell of a square = (its x-group, its y-group). In all 524 S-failing layouts the occupancy is exactly 2,1,1,1: all four cells used, one shared by two squares. Call the other four "corners" K00, K01, K10, K11.
For one of the two squares in the shared cell (call it C), C is double-sandwiched by the opposite-cell pairs {K00,K11} and {K01,K10} (antipodal separating directions): 495 of 524, including every layout with total > 1.5. The 29 exceptions have totals <= 1.5.
Equivalent form of "C sandwiched between K and K'": the direction cones cone(C - K) and cone(C - K') meet only at 0 (separation of 0 from (C-K) u (K'-C)).
Proof targets, in order:
 (i) no schedulable triple => occupancy 2,1,1,1 (groups 3+2 on both axes);
 (ii) the shared cell holds a square C sandwiched between both opposite-cell pairs, or the chain/T bounds give total <= 2 directly.
Then the double-sandwich bound gives total <= 2 - (sqrt2 - 1) c.

## Where the analytic route stands (end of this pass)
If (i) and (ii) above are proved, the chain of results P (pairs schedulable) + scheduled triple + double-sandwich bound + Lemma T covers every layout with no box cover: it would replace R0-R5 by one global argument. Remaining for (i): a vertical line meeting 4 squares, or a cell shared by 3, must produce a schedulable triple; the naive window choice (chords on the piercing line, greedy bottom-up windows) does not work when a large tilted square carries a small one on its sloping edge, so the argument has to use the pair lemma's choice of axis per pair. Remaining for (ii): show that the shared-cell square that meets both piercing lines on each axis is sandwiched between both opposite-cell pairs once the total exceeds 1.5 (all counterexamples found are below 1.5).

## Own-quadrant form (quad_test.py, quad_test2.py)
Setting: S fails, occupancy 2,1,1,1, C = the shared-cell square meeting all four piercing intervals, corners K_ij in cell (i,j). Quadrants: Q11=[0,pi/2], Q01=[pi/2,pi], Q00=[pi,3pi/2], Q10=[3pi/2,2pi].
Numerics, all 490 layouts with a unique central C:
 (A) every corner's separating arc (seen from C) meets its own quadrant;
 (B) using only own-quadrant directions, sum rho* - c >= 0.117 (so B(C) <= 2 with room).
Useful facts for a proof:
- Minimax form of (A) for K11: a direction n >= 0 (componentwise) with K11 beyond C exists iff no point of K11 lies strictly below-left of a point of C (min over v in K11 - C of max(v_x, v_y) >= 0). Same for the other corners with the quadrant flipped.
- For phi in Q11 with x-share a = cos/(cos+sin): rho_C(phi) = max over C of [a(x-1/2) + (1-a)(y-1/2)], a convex piecewise-linear function of a; so the best own-quadrant direction is an endpoint of the allowed a-interval (an edge normal of C or of the corner).
- Crude bound: each max >= value at C's centre m + c/(2 sqrt2), so
  sum rho - c >= (sqrt2-1)c + (a-b)(m_x-m_y) + (beta-alpha)(m_x+m_y-1)
  (a, b, alpha, beta = x-shares for corners 11, 00, 01, 10). Maximised over the arcs this is >= 0 in 489 of 490 cases (one -0.061, total 1.35). So the proof of (B) reduces to choosing the corner directions with the right signs relative to C's offset from the centre.
Grid relations (grid_rel.py, 490 layouts with unique central C): the corners are in grid order on both axes: K00 <x K10 (489/490), K01 <x K11, K00 <y K01, K10 <y K11, and diagonally K00 is entirely left of and below K11, K01 entirely left of and above K10 (all 490). So the corners form a genuine 2x2 grid and C is the square whose projections overlap all four. Next: derive (A) (no point of K11 strictly below-left of a point of C, etc.) from these relations plus no schedulable triple; a point of C up-right of a point of K11 lies in {x > K01.xmax, y > K10.ymax}.

## Stress tests of the own-quadrant route (crit.py, crit_climb.py, gridA_random.py)
- (A) is not a purely geometric fact: random layouts with C overlapping every corner's projections and corners in grid order violate (A) in about 20% of cases (gridA_random.py). The no-schedulable-triple hypothesis has to be used.
- Climbing toward high totals from the extremal family (extremal_starts.txt: four axis corners grown around a small tilted centre square) produced S-failing layouts with totals 1.96-1.985 where my "central square" rule fails at touching boundaries (C's x-projection stops 3e-4 short of a corner's, or an axis chain closes up to 1e-8). In all of them min_D B(D) <= 2 still holds (1.960-1.994). So the B certificate survives; the definition of C must be relaxed at contact boundaries (e.g. C = square minimising B, or the square sharing a cell, with closed rather than open overlaps).
- b_climb.py: direct search for S-failing layouts with min_D B(D) > 2 (running).

## Lemma O (proved): centre square with one neighbour per quadrant
**Lemma O.** Let o=(1/2,1/2) lie in D (side d, any tilt). Suppose the other four squares can be labelled Q11,Q01,Q00,Q10 so that Q_ij is beyond D along some direction phi_ij in the closed quadrant Q_ij (Q11=[0,pi/2], Q01=[pi/2,pi], Q00=[pi,3pi/2], Q10=[3pi/2,2pi]). Then the total is <= 2.
Proof. By Lemma T, total <= B = d + sum (1/2 - rho_D(phi_ij)), so it suffices that sum rho_D(phi_ij) >= d, rho_D(phi) = (h_D(phi) - n.o)/u(phi).
(1) For fixed directions each rho_D(phi) is affine in a translation of D, so the sum is affine; over the convex set of translations keeping o in D its minimum is at a translation putting o at a vertex of D.
(2) o in D gives rho_D(phi) >= 0 for every phi.
(3) o at the bottom vertex of D (tilt t, c=cos t, s=sin t): relative to o the right and top vertices are d(c,s) and d(c-s, c+s). For phi in Q11 with x-share a, rho >= d max(s + a(c-s), s + c - 2as); for phi in Q01 with x-share alpha (n/u = (-alpha, 1-alpha)), the left vertex d(-s,c) and the top vertex give rho >= d max(c + alpha(s-c), s + c - 2 alpha c). Minimising over a: the two lines cross at a = c/(c+s) with value 1/u when c >= s, and the minimum is c (at a=1) when c < s; symmetrically for alpha (1/u when s >= c, s when s < c). So rho11 + rho01 >= d(1/u + s) when c >= s, and >= d(c + 1/u) when c < s. And 1/u + s >= 1 because u(1/u + s - 1) = 1 + sc + s^2 - c - s = (1-c) + s(c+s-1) >= 0; the other case is symmetric. The other two terms are >= 0 by (2).
(4) The other three vertices are the same computation after a quarter turn (which permutes the quadrants). QED
Numerical check: 200,000 random (tilt, o in D, quadrant directions): min (sum rho - d)/d = 0.129 (the vertex cases are not all tight at once).
Consequence: the remaining combinatorial step can be aimed at "no schedulable triple => some square D contains o (or a suitable reference point) and the others sit one per quadrant around it".
Coverage (union_test.py, collected + climbed S-failing layouts, 577): Lemma O applies to 529, double sandwich to 534, at least one of them to 541; 36 are covered by neither, some with totals up to 1.991. In those the tiny centre square sits in the gap just off o (e.g. C = [0.466,0.501]x[0.459,0.494], corners of sides 0.471-0.501 in a near-pinwheel) and min_D B(D) is still <= 2 (1.9957 at total 1.9909): the bounds b_C(Q) are then attained by axis-parallel separating directions (a corner flush against C's side). Lemma O's vertex argument does not reach them because o is outside C; the translation term N.delta (N = sum of n/u over the chosen directions, delta = shift taking C onto o) exceeds Lemma O's margin 0.129 d when d is tiny. Needed: a version of Lemma O with o replaced by the gap point, or an axis-flush case handled by chains.

## B alone is not enough (b_climb.py)
Found a valid S-failing layout with min_D B(D) = 2.00012 (total 1.98733): tiny nearly axis-parallel C (side 0.0253) flush between BL and BR along x, with TL, TR above (bfail.txt). It sits at the boundary of an x-chain BL < C < BR (projections touch); the floating-point scheduling test reports S false by rounding. Perturbing it into true S-failure keeps B > 2 nearby, so "no schedulable triple => some D with B(D) <= 2" is FALSE as stated. The chain certificate closes it: chain (BL, C, BR) along x plus pair (TL, TR) gives LP value 2.0 (with position bounds 1.99995). So the certificate family must include chains in all directions; a robust target is: every layout has a combined certificate (chains + schedulable triples + pairs + Lemma T position bounds) with value <= 2. lp2_climb.py stress-tests this.

## Combined certificate stress test (lp2_climb.py, cert_kinds*.py)
- 6 adversarial climbs x 25 min maximising the combined LP value (chains in all directions + schedulable triples + pairs + Lemma T position bounds) over S-failing layouts: the value never exceeded 2.000000 (best layouts total 1.958-1.998).
- Without position bounds (pure chains + pairs + schedulable triples), the LP is <= 2 on every collected/climbed S-failing layout except 14 with totals 1.39-1.44. At totals > 1.8 the certificates used are: a 3-chain (oblique 13, axis 9) plus the complementary pair, or a schedulable triple plus pair at contact boundaries (28, rounding artefacts of the climb).
- So the target theorem can be phrased combinatorially: every 5-packing has a 3-chain (any direction) whose middle coefficient covers it, two 3-chains through a common middle (double sandwich), or a schedulable triple; low-total exceptions need Lemma T position bounds.

## Why the chain certificate suits a computer-assisted cover (proposal)
A chain-plus-pair certificate has value exactly 2 (or less) whatever the total, so unlike the MILP box relaxation (loss about 1.6 x box width) it needs no margin in the total: it only needs its separation relations (closed conditions) and the middle-coefficient condition u(psi - t_mid) >= u(psi) to hold on the box. Near the extremal set the obstruction is different: contacts pin the separating direction, so the certificate must allow psi to vary inside an interval over the box (interval arithmetic on the arcs). Under total > 2 every 3-chain must have middle coefficient < 1, i.e. its direction psi is closer to an edge normal of the middle square than to a diagonal of the unit square; this is the constraint a case analysis would exploit. Pointer for the R5 cover task: chain certificates may replace MILP relaxations on boxes where the separation pattern is stable.
o-containment split (o_cases.py, 616 S-failing layouts incl. climbs): some square contains o in 606; Lemma O applies in 539 of those. The 67 where o lies in a square but Lemma O fails include totals up to 1.9991: o sits in the big top-left square, and the tiny square lies in the x-gap between the two bottom squares (closed by the axis chain bottom-left < tiny < bottom-right plus the top pair). So no single rule covers everything; the working rule order is: (1) 3-chain with middle coefficient >= 1 (+ complementary pair), (2) double sandwich, (3) Lemma O, (4) Lemma T position bounds (low totals only).

## Proof map after the exact face certification (2026-12-22)
The parallel face-certification task reports all 166 faces of the small-tilt first-order model proved with exact rational certificates (cert41/SUMMARY.md). Still open there: (a) that the first-order model controls the real geometry, (b) completeness of the equality cases, (c) the second-order argument where the linear term vanishes.
Where the chain/sandwich results fit:
- Near the extremal set, the configurations NOT in the small-tilt neighbourhood are those with a tiny square of large tilt in a gap of a near-2x2 arrangement (R1..R4 near equality). For these the certificates found are: double sandwich (tiny square between both diagonal pairs; total <= 2 - (sqrt2-1)c), or an axis 3-chain through the tiny square plus the complementary pair (total <= 2 exactly, as in bfail.txt). A point-limit criterion: for a point p, the pair {K, K'} sandwiches p iff the angular spans of K and K' seen from p are disjoint; a square of side c needs a strip of its width, which is where the axis-chain alternative takes over.
- Away from the extremal set, the combined certificate (chains + pairs + schedulable triples + Lemma T bounds) never exceeded 2 in the stress tests and needs no margin, so it is the candidate certificate for a box cover of R1..R5.
Next proof target ("tiny square in a gap"): four squares within distance eta of an axis-parallel 2x2 extremal arrangement and a fifth square C of side c <= eta: show double sandwich or an axis 3-chain through C.

## Non-parallel corridor test (wedge_test.py)
Tiny square (side 0.01-0.05, tilt 0.2-1.37) wedged between two bottom corners with different small tilts (0-0.08), all squares grown to maximal: in 24 layouts the pure chain LP is exactly 2.0000 and the combined LP <= 2 every time, while min_D B(D) exceeds 2 in several (up to 2.0078). A 3-chain with middle coefficient >= 1 exists in only one of the S-failing ones; the certificates used are e.g. a triple column (1,1,1) on {tiny, BL, BR} plus the top pair, or 0.929 x chain (BL, tiny, TR) with middle coefficient 1.077 + pair (BR, TL) + 0.071 x pair (BL, TR). So the case analysis must allow fractional combinations of chains and pairs, not only single chains.

## The Chain Theorem (conjecture; the remaining core)
Shapes of the optimal chain-LP certificates at totals >= 1.8 (support_shapes.py) reduce to three kinds:
 (T1) a schedulable triple (closed version: touching allowed) + the complementary pair;
 (T2) a 3-chain S1 < M < S3 along some psi with middle coefficient u(psi - t_M)/u(psi) >= 1 + the complementary pair (pairs can also be spread fractionally, same value 2);
 (T3) a doubly sandwiched square (two 3-chains through the same middle with disjoint end pairs; middle coefficient sum >= sqrt2 > 1).
Each gives total <= 2 with the results already proved (pair lemma P, chain lemma, Lemma T).
**Chain Theorem (conjecture).** If five squares are packed in the unit square with total > 2 - epsilon0 (numerically: > 1.45 suffices), then (T1), (T2) or (T3) holds.
Since f(5) <= 2 is proved by contradiction, it is enough to prove: total > 2 implies (T1) or (T2) or (T3); the hypothesis total > 2 may be used (every triple > 1, every pair <= 1, etc.).
Evidence (chain_theorem_test.py, with T1 closed at contacts): all S-failing layouts collected, climbed and wedge-generated satisfy (T1) or (T2) or (T3) except 14 with totals 1.39-1.44.
Under the contradiction hypothesis, every 3-chain has middle coefficient < 1, i.e. its direction psi is closer (mod pi/2) to the middle square's edge normals than to the unit square's diagonals: |sin 2(psi - t_M)| < |sin 2 psi|.
Stress test of the Chain Theorem (ct_climb.py, 6 x 27 min): maximising the total over layouts where (T1 closed), (T2), (T3) all fail reaches only 1.551 (loose packings with lots of empty space). ct_random.py: diverse random grown layouts hill-climbed on total, every visited layout with total > 1.6 checked (running).

## Wall envelopes (envelopes.py)
For each wall, the envelope is the left-to-right (or bottom-to-top) sequence of squares first hit by lines perpendicular to that wall. On 716 layouts with total > 1.6, some envelope always has >= 3 squares; no square is hidden from all four walls. In the extremal picture the small centre square is visible from all four walls through the cross-shaped corridors and is the middle of all four envelopes (bottom BL,C,BR; top TL,C,TR; left BL,C,TL; right BR,C,TR). Consecutive envelope squares are NOT in general separated by a line perpendicular to the wall (there the separation is diagonal), so an envelope triple is not itself a chain; the double sandwich comes from combining two envelopes (BL with TR, TL with BR). A case analysis on "the middle square of an envelope triple" is the next thing to try.

## Adding Yang's guillotine theorem (T0) closes every collected case (t0.py)
T0 := some full axis-parallel line meets no square interior (equivalently the open x-projections, or the open y-projections, fail to cover (0,1)); Yang (arXiv 2608.13595) then gives total <= 2. On all collected/climbed/wedge layouts (1,247): 709 have T0; every non-guillotine layout has (T1 closed) or (T2) or (T3); the low-total Chain-Theorem exceptions (totals <= 1.55) all have guillotine cuts.
**Target (Key Lemma).** A non-guillotine 5-packing with no schedulable triple has a square C that is doubly sandwiched (T3) or the middle of a 3-chain with u(psi - t_C) >= u(psi) (T2).
Then f(5) <= 2 = Yang (T0) + Lemma P (pairs) + scheduling (T1) + chain lemma (T2) + double-sandwich bound (T3) + Key Lemma.
Data (ng_which.py, 82 non-guillotine, no-schedulable-triple layouts): the smallest square is always such a C (also the square whose centre is nearest o).
Reformulation: for convex C, K, K' (pairwise disjoint), C is sandwiched between K and K' by parallel lines iff the arcs E_K, E_K' are disjoint, where E_K = set of directions of k - c (k in K, c in C), an arc shorter than pi. So T3 fails for C iff the overlap graph of the four arcs contains a triangle or a vertex adjacent to the other three (these are exactly the edge sets meeting all three pairings).
Pinwheel remark: for axis-parallel squares a pinwheel around C gives axis chains (BL < C < TR along x, BR < C < TL along y), hence a schedulable triple; with tilts the same picture gives T3 with no condition on the tilts (double sandwich needs only r1 + r2 >= 1, always true).

## Key Lemma as stated is false; Lemma O rescues the counterexamples
Random walks inside {non-guillotine, no schedulable triple} (ngnt_walk.py, about 92,000 visited layouts) found 28 layouts with neither T2 nor T3 (ngw_bad_*.txt); climbing inside that failure set reaches total about 1.919 (kl_climb.py, klc_*.txt). Shape: four nearly axis-parallel corner squares (0.43-0.47) with small gaps and a central square (side about 0.125, tilt about 1.2) overlapping all projections but sandwiched in neither diagonal.
- Position-free certificates (pairs, gap-aware chains, schedulable triples, Yang's (3.6) in four orientations) give LP 2.11 on the worst one; even adding Lemma T position bounds and two-cut bounds gives 2.0068 (chain_lp3.py, chain_lp4.py, twocut.py). So no LP combination of those inequalities proves these cases.
- But all 83 of them satisfy Lemma O (the central square contains o and the corners sit one per quadrant), so they ARE proved (total <= 2) by Lemma O.
Revised target (Key Lemma'): non-guillotine and no schedulable triple => T2 or T3 or Lemma O's hypothesis. Stress test klo_walk.py running.

## Complete certificate family (numerically universal)
(T0) axis-parallel guillotine cut -> Yang; (T1) schedulable triple (closed) + pair lemma P; (T2) fat 3-chain + pair; (T3) double sandwich; (O) Lemma O (a square contains o, others one per closed quadrant). More generally (B) min_D B(D) <= 2 (Lemma T), of which (O) is a sufficient condition.
- allfail_walk.py: 6 x 15 min walks inside {non-guillotine, no T1, no T2, no T3}, pushing min_D B(D) upward: max min_D B(D) = 1.932; no layout without a proved certificate.
- klo_walk.py found 38 layouts there where my Lemma O checker said no; in all of them a square contains o and the fourth corner is separated from it by the exact vertical line through its rightmost point (direction 0, the boundary of the closed quadrant Q11), which the checker missed by floating point (2 pi - eps). So Lemma O applies to them too.
Final Lemma (to prove): non-guillotine, no schedulable triple, no fat 3-chain, no double sandwich => some square contains o and the other four can be matched to the four closed quadrants by separating directions.
With the Final Lemma, f(5) <= 2 follows from: Yang's theorem, Lemma P, scheduling, chain lemma, double-sandwich bound, Lemma T, Lemma O. No local small-tilt analysis is needed.

## Lemma O* (generalised Lemma O, proved by the same argument)
If o lies in D and one can choose phi_Q in Psi_D(Q) for the other four squares so that for every vertex P of D
  sum_Q ext_P(phi_Q)/u(phi_Q) >= d,  ext_P(phi) = max over D of n_phi.(v - P),
then B(D) <= 2 and the total is <= 2. (sum rho is affine in the position of o inside D, so it is minimised at a vertex, where sum rho = sum ext_P/u.) Lemma O is the special case of one direction per closed quadrant. lemmaOstar.py: covers 73 of the 74 layouts where all of T0-T3 and Lemma O fail (the last one by min_D B(D) = 1.92).

## STATUS: blocked at the Final Lemma (2026-12-22, about 12:30 UTC)
Proved (this thread): Lemma P (pairs schedulable), Lemma T, chain lemma (with gaps), double-sandwich bound, Lemma O, Lemma O*, central-square lemma; cited: Yang's guillotine theorem.
Reduction: f(5) <= 2 follows from the Final Lemma: every 5-packing has an axis-parallel guillotine cut (T0), a schedulable triple (T1), a fat 3-chain (T2), a doubly sandwiched square (T3), or a square D with B(D) <= 2 (e.g. via Lemma O / O*).
Evidence: no layout without one of these was found in any search (about 1,300 collected layouts, 119,000 non-guillotine random layouts, 92,000 walk steps inside the non-guillotine/no-schedulable-triple set, climbs of min_D B(D) inside the set where T0-T3 fail: max 1.932).
What is missing: a proof that one of the certificates always exists. Every simpler version tried is false: "no schedulable triple => some D with B(D) <= 2" (counterexample bfail.txt, min B = 2.0001), "non-guillotine and no schedulable triple => T2 or T3" (ngw_bad_*.txt), "... => T2 or T3 or Lemma O" (klo_*.txt). Moreover, position-free inequalities alone cannot do it: on the ngw_bad layouts, all pairs, gap-aware chains, schedulable triples and Yang's (3.6) in four orientations combine to no better than 2.11 (2.0068 with position bounds), so any proof must use position-dependent bounds such as B(D), whose sign terms depend on where the central square sits.
Two ways forward: (1) a structural argument for the Final Lemma (the hard region is "four near-axis corner squares around a tilted central square containing o"; B there is <= 1.932, so the argument has room); (2) a computer-assisted cover of configuration space certifying each box by T0-T3 (combinatorial, robust away from contacts) or by an interval upper bound of B(D) (margin about 0.07 in the hard region).

## Final split (FL1, FL2) and where the proof stops
Over every collected non-guillotine layout with no schedulable triple (270) and a 2,400-layout sample of the 92,000 walk layouts, some square contains o, and Lemma O* holds for it in all but one (total 1.863, covered by B(D) <= 2 or T2/T3).
- FL1 (conjecture): non-guillotine + no schedulable triple => some square contains o = (1/2,1/2). Stress test fl1_search.py (6 x 15 min, pushing squares away from o inside that set): o always stays at least about 0.010 inside a square (depth plateaus at -0.0102 to -0.0119).
- FL2 (conjecture): under the same hypotheses, with D the square containing o, Lemma O* holds for D, or T2 or T3 holds.
FL1 + FL2 + the proved lemmas give f(5) <= 2. Neither FL1 nor FL2 has a proof. FL1 is a statement without side lengths except through schedulability, so it should be attackable by a finite case analysis on the 3x3 position classes (left/crossing/right of x=1/2 times below/crossing/above y=1/2) together with the quadrant lemma for squares whose bounding box contains o; I did not find the argument.

## Second pass on FL1 and the computer cover (coordinator request, 2026-12-22 ~12:00-13:20 UTC)
FL1 from the other side (fl1_classes.py): 16,000 random maximal layouts built with o kept uncovered: every one has an axis-parallel guillotine cut (T0). Consistent with FL1 but random layouts are not adversarial.
What happens at the FL1 boundary (fl1_search.py best layouts, depth plateau about 0.010): four corner squares of side 0.48-0.49 leave a cross-shaped corridor (widths about 0.029 and 0.023) and a tiny tilted square C (side 0.036) at the crossing blocks every vertical and horizontal cut through the corridor. Moving C off o makes a guillotine cut appear (T0) before o becomes uncovered. So in this family FL1 is the statement "a square blocking both corridor gaps must contain the crossing point", which is quantitative: C's corner triangles (legs d sin t, d cos t) would have to reach across both gaps while staying clear of the four corners. Arms analysis tried: classify each square by whether it meets the up/down/left/right arms of the cross through o (a square meeting both a vertical and a horizontal arm has o in a corner triangle of its bounding box). NG forces a vertical arm and a horizontal arm to be hit; I could not close the cases where an arm is free, nor turn the corridor picture into a general argument.
Computer cover: the hard region (T0-T3 fail) needs B(D) <= 2 with margin about 0.07; B is a coupled function of all 20 parameters (dropping the corner-corner coupling makes B exceed 2, as the counterexamples to "NT => B <= 2" show), and B's Lipschitz constant is O(1). A uniform box cover would need roughly (2/0.07)^k boxes with k the effective dimension (k >= 10 even after symmetry and using the corner structure): more than 1e14. Not feasible here; an adaptive cover would need a reduction of dimension that I do not have.
Conclusion of this pass: both paths are stuck for now. FL1 and FL2 remain conjectures with strong numerical support.

## Size route (assume total > 2 for contradiction) [2026-12-22, 15:10 UTC]
Let m be the smallest side. Every pair is <= 1, so every pair among the other four is > 1 - m; with three such pairs through one square, each of the other four lies in (1/2 - m, 1/2 + m). (The sub-cell equality layout 1/2,1/2,1/2,1/4,1/4 shows m can be 1/4 at total 2.)
- m small: four squares of side close to 1/2 nearly fill the quadrants, leaving a cross of width O(m); the fifth square sits in it and, without a guillotine cut, must block both arms of the cross. The "tip" argument (a right-angled vertex of the fifth square inside a corridor of height h with o at distance r from the corridor end cannot avoid both o and the corner squares when r and h are small compared with the tip's cross-section, since the vertical cross-section at distance x from the tip has length x/(sin t cos t) >= 2x) shows o must then be inside the fifth square. Worked out only for axis-parallel corners; for tilted corners the corridor walls are not parallel.
- Data (high-total collected layouts, total >= 1.97): max tilt of the big four is at most about 4.2 m. So in the near-extremal regime the big four are near axis-parallel, which is the perturbed one-tilted setting (R1..R4) identified earlier as the core difficulty: the margin vanishes to second order there.
Conclusion: the size route reduces the problem to the near-extremal regime but does not close it; the remaining analytic step is the same "perturbed one-tilted" statement as before (the one-tilted theorem with the four big squares allowed small tilts of order m).

## Proof by contradiction: what the collected theorems give and what is missing [15:15 UTC]
Assume total > 2. Then: (1) no axis guillotine cut (Yang); (2) every pair <= 1 (pair lemma), hence every triple > 1; (3) no schedulable triple, no fat 3-chain, no double sandwich (each would give <= 2); (4) for every D, B(D) > 2, in particular Lemma O and O* fail for every square containing o; (5) the four largest sides lie in (1/2 - m, 1/2 + m), m = smallest side; (6) not all but one square axis-parallel (one-tilted theorem).
These local consequences are NOT contradictory on their own: the layout in ngw_bad_* (corners 0.433-0.470 axis-parallel, centre 0.125 at tilt 1.2, total 1.914) satisfies (1)-(6) except the total itself (all pairs <= 1, all ten triples > 1). So any contradiction must use the size of the total quantitatively.
Missing link ("room lemma"): with no guillotine cut and no schedulable triple, the four largest squares lose at least m: (sum of the four largest) <= 2 - m. Numerically, over 205 layouts where every certificate fails, the loss is at least 1.6 m (ratio min 1.606), i.e. total <= 2 - 0.6 m there.

## External check: claimed counterexample to Erdős #106 at k = 4 (independently verified here)
Source: github.com/Sprite143/erdos-106-counterexample (candidate, "not yet checked by a human referee"); erdosproblems.com/106 still lists the problem as open (f(5) = 2 attributed to Newman, personal communication; Baek-Koizumi-Ueoro 2024 proved the axis-parallel version for all k; Singh 2026: k(f(k^2+1) - k) is non-decreasing in k).
Rebuilt from the README's group description (k4check/check17.py, exact rationals): 17 squares, one tilted with cos t = 255/257, sin t = 32/257, a = 96363407/219038480, u = 211886647/1095192400, b = a - u, s = u/q (q = 287/257). All inside [0,1]^2, all pairs separated (closed separating-axis test, contact allowed), total 2190452873/547596200 = 4.000124312 > 4. The tilted square is inscribed in a u x u cell whose two left corners are blocked by protrusions (a corner of the second column and a corner of the top-left square); both protrusions touch its edges exactly (margin 0 in exact arithmetic), so an axis-parallel square would have to be smaller there.
If correct, f(17) > 4 and the general conjecture f(k^2+1) = k is false for every k >= 4 (Singh's monotonicity). It does not touch k = 2: our one-tilted theorem rules out this single-tilt mechanism for five squares. For k = 3 (f(10), the original question of this thread) the same mechanism is worth testing.

## k = 3 first attempts with the k = 4 mechanism (k3search/)
- Fixed-angle MILP, 10 squares, one tilted (angles 0.06, 0.1244, 0.2, 0.35; tilted side >= 0.05), 20 min each: time limit reached, best found 2.9984-2.9999 (all below 3), no useful bound. Inconclusive.
- Hand-built axis family with total exactly 3 for all admissible (a, b): left column 3 x 1/3, second column 2 x (a - 1/3), bottom-right square 1 - a, top-left 2/3 - b, top-right b, band of height u = a - b with one square u and a special cell [1-2u, 1-u] whose two left corners are blocked (protrusions dx1 = 3a-2b-1, dy1 = 3a-5/3; dx2 = 2a-3b, dy2 = 2/3-2b). Tilted square of side u/q in the cell: the tangency conditions are dy1 <= cot t (s sin t - dx1) and dy2 <= tan t (s cos t - dx2), and the gain is dy1 + dy2 - u(q-1)/q. Writing a = 5/9 + e, b = 1/3 - h gives gain <= t(2h - u t) with 2h <= t/9 + O(t^2) and u >= 2/9, so the gain is negative for small t; random search over (a, b, t) found no gain either. The k = 4 construction relies on a different ratio (wide bottom protrusion with small height and a two-square band); a k = 3 analogue needs a different equality family.

## Newman / Baek-Koizumi-Ueoro line argument for tilted squares (bku_tilt.py) [16:30 UTC]
For lines x = a and x = a + 1/2 (or the same in y): exact identity total = sum_A d + LS(a) - sum_C d, where A = squares meeting neither line, C = squares meeting both, LS(a) = sum over the two lines of the sides of the squares whose open projection contains the line. For axis squares LS(a) <= 2 (one line carries at most 1) and some a has #A <= #C with A-sides <= 1/2 <= C-sides, which is BKU's proof.
Tilted squares: the one-line bound fails (extremal: the line through the small centre and two corners carries 1 + r(sqrt2 - 1)), and LS(a) can reach 2.93 for bad a. But on all 1,285 collected layouts, some a (x or y lines) has LS(a) <= 2 and sum_A d <= sum_C d, except 5 layouts that all have guillotine cuts (Yang). In the extremal family the good a puts the small square and two corners on one line (excess r(sqrt2 - 1)) and the two other corners on the other line (deficit r), net 2 - r(2 - sqrt2).
Target "two-line lemma": for a suitable a (e.g. one maximising the BKU count), the squares met by the two lines x = a, a + 1/2 satisfy LS(a) <= 2 + sum_C d - sum_A d. A joint two-line argument is needed; the one-line version is false.
CORRECTION (16:45 UTC): the "two-line lemma" as stated above is equivalent to total <= 2 for that a (it is the identity rearranged), so it is not a reduction. The genuine content would be to prove LS(a) <= 2 and sum_A <= sum_C separately for a canonical a. Test: with a chosen to maximise the BKU count (ties: smallest LS), LS(a) <= 2 holds for only 504 of 700 non-guillotine layouts (max 2.93) and both conditions for 468; so no canonical choice found, and the hindsight choice of a carries the whole difficulty.
Also considered: KKT/virial view of a maximiser (growth pressure balanced by contact forces). Scaling about a corner gives total = (right-wall force) + (top-wall force) = d f/dW + d f/dH with f(W,H) the maximum in a W x H box (Euler's identity for a degree-1 homogeneous function); by symmetry both partials equal f/2 at W = H = 1, so this gives no bound by itself.

## Plan: jammed-configuration (KKT) classification [user's "grow from five points" idea, made precise]
A global maximiser exists (compactness). At it, no first-order motion (translation, rotation, growth of each square) increases the total; by LP duality there are non-negative contact forces at the active contacts (vertex-on-edge between squares, or square-on-wall) with, for each square: forces balance, torques balance, and the growth multiplier equals 1. Consequences to exploit:
- Each square is jammed in its free cell; a tilted square needs at least three contacts whose normals positively span the plane and whose torques cancel.
- The contact graph is a finite combinatorial object; for each graph the configuration solves polynomial equations in at most 20 unknowns, so maximisers come in finitely many algebraic families. A complete enumeration (with interval or exact algebra per contact graph) would decide f(5) without any margin problem, because it computes the maximisers exactly instead of bounding the total. This is the alternative to the box cover; its size depends on how many contact graphs survive the force-balance pruning.
Not started; recorded as the next concrete route.

## Reduction Lemma R: a boxed square can be straightened (2026-12-22, ~19:30 UTC) [proved]
Prepared by AI Assistant.
**Lemma R.** Let B be an axis-parallel rectangle, C a convex set, and K a square (any tilt) with K inside B and K, C interior-disjoint. Then some axis-parallel square S inside B, with a corner at a corner of B, has side(S) >= side(K) and is interior-disjoint from C.
Proof. Take a separating line: unit m, h with K in {m.x >= h}, C in {m.x <= h}. Let c be the corner of B maximising m.x, and use inward coordinates x = c + (s1 xi, s2 eta), xi in [0,w], eta in [0,h_B], signs s_i = -sign(m_i). Then m.x = m.c - (|m1| xi + |m2| eta), so K lies in the right triangle {xi, eta >= 0, |m1| xi + |m2| eta <= e}, e = m.c - h, and inside B. Lemma T (largest square in a right triangle with legs on the axes is the axis square at the right angle) gives side(K) <= s* := min(w, h_B, e/(|m1| + |m2|)). The axis square S = {0 <= xi, eta <= s*} lies in B and satisfies |m1| xi + |m2| eta <= e, i.e. m.x >= h, so it is interior-disjoint from C. QED
**Corollary (straightening).** If four of the five squares have pairwise interior-disjoint bounding boxes (every pair separable by an axis-parallel line), replace each of them by the square S of Lemma R inside its own bounding box, with obstacle C = the fifth square. The new squares lie in disjoint boxes, avoid C, and are not smaller. So the total is at most the maximum for ONE tilted square.
Numerics that led here: corridor_bound.py (grid structure in all 3202 sampled NG and not-T1 layouts), corridor2.py (box-minus-C fit closes the 41 cases where the plain corridor bound fails), corridor_lemma.py and corridor_lp.py / corridor_lp_climb.py (the Lemma-T form of the corridor bound is an LP for fixed angles; adversarial climbs over the five angles never exceed 2, equality only at degenerate limits).

## Star lemma G* (numerics, gstar.py)
G = graph on the five squares, edge = bounding boxes overlap (pair not separable by an axis-parallel line). "Star" = some square touches every edge (then the Corollary applies with that square as C).
Over 245,202 collected layouts with no guillotine cut and no axis 3-chain: every layout without a schedulable triple (T1) is a star (244,955 of them, 0 exceptions). The 145 non-star layouts all have T1.
**Proof map now:** guillotine cut -> Yang; axis 3-chain -> chain lemma + Erdős pair; schedulable triple -> T1 + Lemma P; otherwise (G*, still to prove) a star -> Lemma R -> one-tilted case (hand certificates + interval cover; open there: s < 0.02 or t < 0.02, and floating-point solver).
Open: (1) prove G*; (2) close the one-tilted small corner rigorously.

## G* is false; corner assignment (CA) as a second reduction (2026-12-22, ~21:00 UTC)
Prepared by AI Assistant.
- gstar_hunt.py: walks inside {no guillotine, no axis 3-chain, no T1} find layouts that are NOT stars (two corner squares' bounding boxes overlap slightly; totals 1.71 to 1.85). So G* as stated is false.
**Lemma R (corner form) [proved].** If a square K lies in the unit square and is separated from a convex set C by a line whose normal (pointing from C to K) lies in the closed quadrant toward a corner q of the unit square, then the axis square of side side(K) at corner q is interior-disjoint from C. (Same proof as Lemma R with B = unit square: K lies in the corner triangle, Lemma T bounds its side, and the axis square at q lies in the same half-plane.)
**Corollary (corner assignment, CA).** If for some square C the other four can be matched one-to-one to the four corners with such separating normals, replace each by the axis square of the same side at its corner. The four new squares are pairwise disjoint because any two of the original sides sum to <= 1 (Lemma P), and each avoids C. Result: C plus four corner squares (a one-tilted configuration).
**Corner Lemma** (C plus four axis squares at the corners, pairwise disjoint, all avoiding C): total <= 2. For each corner the separating normal can be taken horizontal (H), vertical (V) or the normal of C's edge facing that corner (D); corner_types.py solves the LP for all 81 type patterns on a 180-point tilt grid: maximum exactly 2 (attained at d = 0 and at axis-parallel guillotine limits). Proved by hand so far: any pattern with a left-H and a right-H corner (pair <= 1 - d u), a bottom-V and a top-V corner, or both diagonal D pairs (each <= 1 - d/u, and 2/u >= 1). It is also a special case of the one-tilted theorem (interval cover for s, t >= 0.02).
Numerics: corner assignment holds in all 3542 sampled layouts of the remaining class (cornerA.py), always with C = the square closest to the centre o (cornerA2.py). But ca_hunt.py finds exact CA failures (1309, totals up to 1.917); every one of them is a star. So far: every layout in the remaining class is a star or has CA. both_hunt.py searches for a layout that is neither.
- both_hunt.py (4 walks x 30 min, about 2,800 restarts, objective max(CA score, -non-star score), exact edge normals): no layout that is neither a star nor has CA. The objective reaches 0 (to 1e-7) but never goes below, i.e. the two properties fail only at a shared boundary.
**Proof map now (2026-12-22, ~21:45 UTC):** guillotine -> Yang; axis 3-chain -> chain lemma; schedulable triple -> T1; otherwise (G**, numerical) star or CA -> Lemma R (box form or corner form) -> one tilted square -> one-tilted theorem (hand certificates + interval cover; open: s or t < 0.02, floating-point solver). Two open items: a proof of G**, and the small corner of the one-tilted case.

## Star branch also ends in the corner configuration; Corner Lemma reduced to one sub-case (2026-12-22, ~23:00 UTC)
Prepared by AI Assistant.
- star_then_ca.py: in 1,500 star layouts (including the CA failures), box-straighten the four non-centre squares (Lemma R, box form, anchored at the bounding-box corner farthest from C along a separating normal); the straightened layout always has a corner assignment with the same C. So numerically every remaining layout reaches the corner configuration (C + four axis squares at the unit-square corners).
**Corner Lemma, reduction to C alone [proved].** For corner square A = [0,a]^2 avoiding C, a <= delta_A := min over p in C of max(p_x, p_y) (L-infinity distance from the corner). If p lies in the closed bottom sector S_B = {y <= x, y <= 1 - x}, then delta_A <= p_x and delta_B <= 1 - p_x; hence a + b <= 1 - w_x(C cap S_B). Likewise c + e <= 1 - w_x(C cap S_T), a + c <= 1 - w_y(C cap S_L), b + e <= 1 - w_y(C cap S_R). So total <= 2 + d - max(rows, cols), rows = w_x(C cap S_B) + w_x(C cap S_T), cols = w_y(C cap S_L) + w_y(C cap S_R).
**Claim S:** max(rows, cols) >= d. Numerics (claimS.py, claimS_climb.py): 400,000 random squares, min ratio 1.00001; adversarial minimum 1.0 only at tilt 0, 1.0011 for tilt >= 0.05, 1.0136 for tilt >= 0.2. (Diagonal pairs (A,E),(B,C) are dominated and not needed.)
**Half-plane lemma [proved].** For a square C (side d, c = cos t, s = sin t, u = c + s) whose centre is on the line y = x, the x-width of C cap {y <= x} equals d(1 + sc)/u = d(1 + phi) >= d (direct vertex computation, checked numerically to 6 digits; phi = (1-c)(1-s)/u, the straightening loss). If the centre is below the line, C cap {y <= x} contains a translate of the centred piece, so the width is still >= d. Symmetric statements for y-widths above the line and for the other diagonal.
Proved cases of Claim S / the Corner Lemma:
- o in C: Lemma O (the corner squares are automatically one per quadrant).
- C meets at most one diagonal: one half-plane lemma.
- C meets both diagonals, o not in C, centre in one of the two "side" sectors next to the sector that C spans: half-plane lemma for the diagonal between them.
Open sub-case: C meets both diagonals, o not in C, and the centre lies in the middle sector (the one bounded by the two rays that C crosses). Example (claimSc.py): the single-sector width can drop to 0.993 d, but then the other family (rows instead of cols) exceeds d; adversarial minimum of max(rows, cols)/d is 1.0, at tilt 0 only.

## Corner Lemma PROVED (2026-12-22, ~23:50 UTC)
Prepared by AI Assistant. Code checks: claimSc_formula.py (formulas vs geometry), claimSc_curve.py.
**Corner Lemma.** C a square of side d in the unit square; four axis squares at the four corners (sides a: bottom-left, b: bottom-right, p: top-left, q: top-right), pairwise interior-disjoint and interior-disjoint from C. Then d + a + b + p + q <= 2.
Proof. If o = (1/2,1/2) lies in C, Lemma O applies (a corner square is always separated from C by a line whose normal toward it lies in its own closed quadrant). Otherwise, by the sector bounds (previous section), total <= 2 + d - max(rows, cols), and it suffices to show Claim S: max(rows, cols) >= d. Write t for the tilt, s = sin t, c = cos t, u = s + c.
(i) C meets no diagonal: C lies in one open sector, whose across-width of C is d u >= d.
(ii) C meets exactly one diagonal: C lies in two sectors separated by that diagonal; the half-plane lemma on the side of the centre gives width >= d (1 + sc)/u >= d (both x- and y-widths, the second by reflecting in the line perpendicular to the diagonal).
(iii) C meets both diagonals, o not in C: C lies in an open half-plane through o, so it spans one "middle" sector M, meets its two neighbours, and misses the opposite sector. If the centre is in a neighbour, (ii)'s argument applies. If the centre is in M (take M = bottom sector, t <= pi/4 by the reflection x -> 1 - x): with o as origin, left points of C lie below y = -x and right points below y = x (because C misses the top sector), so
  rows = lambda(E1) + lambda'(E2),  cols = kappa(E1) + kappa'(E2),
where E_i = sqrt2 e_i / d and e_1, e_2 are the distances of the centre below the two diagonals, and (all in units of d)
  lambda(E) = (c - s)/2 + s(E + s)/u for E <= c, u/2 after;  lambda'(E) = (s - c)/2 + c(E + c)/u for E <= s, u/2 after;
  kappa(E) = (1 + cs - cE)/u for E <= s; u - c(E + s)/u - s(E - s)/(c - s) for s <= E <= c; 0 after;
  kappa'(E) = (1 + cs - sE)/u for E <= s; c(c - E)/(c - s) for s <= E <= c; 0 after.
(These are direct vertex computations; they match the clipped geometry to 5 digits.) Regions:
 R1 (E1, E2 <= s): cols >= (2 + cs - s^2)/u >= 1 since cs >= s^2 and u <= sqrt2 < 2.
 R2 (E2 >= s): rows >= lambda(0) + u/2 = 1/(2u) + u/2 >= 1.
 R3 (E1 >= c): rows >= u/2 + lambda'(0) = u/2 + 1/(2u) >= 1.
 R4 (s <= E1 <= c, E2 <= s): rows < 1 means s E1 + c E2 < delta := c + s - 1. cols is linear and decreasing in both E's, and along s E1 + c E2 = delta it decreases as E1 grows, so its minimum over {rows < 1} is at E2 = 0, E1 = delta/s (<= c because (1-c)(1-s) >= 0). There
   cols - 1 = c (1 - c)(1 - s) / (s (c - s)) >= 0   (sympy-simplified identity).
 So max(rows, cols) >= 1 everywhere. QED
**Consequence.** The corner configuration needs neither the one-tilted interval cover nor its small-corner analysis. The proof of f(5) <= 2 now rests on: Yang (guillotine), chain lemma, T1 + Lemma P, Lemma R (box and corner forms), Lemma O, Corner Lemma, and ONE remaining numerical statement:
 (G***) In a layout with no guillotine cut, no axis 3-chain and no schedulable triple, some square C has either a corner assignment for the other four, or the other four have pairwise disjoint bounding boxes and, after box-straightening, a corner assignment.

## The last open statement, in its weakest form: G4 (2026-12-23, ~00:50 UTC)
Prepared by AI Assistant. Code: g4.py, g4_hunt.py, g4b.py.
The Corner Lemma proof only uses, for the square sent to corner q, the bound side <= delta_q(C) (L-infinity distance from corner q to C; equivalently, the axis square of that side at corner q avoids C), plus Lemma P for pairs; Lemma O likewise only needs these bounds. So it suffices:
**G4.** In every layout with no guillotine cut, no axis 3-chain and no schedulable triple, some square C satisfies: the other four sides sorted decreasingly are <= the four corner distances delta_q(C) sorted decreasingly (Hall's condition for side(K) <= delta_q(C) reduces to this sorted comparison).
Given G4: total <= 2 by the Corner Lemma (applied to C and four axis corner squares of the same sides).
Numerics: G4 holds in all 3,000 sampled layouts of the class, always with C = the square closest to o (g4b.py); adversarial hunt 4 x 25 min (about 450 restarts) found no failure (score max_C min_i (delta_i - k_i) reaches 0 at flush contacts, never below -1e-7). Outside the class G4 can fail: 12 failures found among layouts with total > 1.85, all with a schedulable triple (a small square in a side gap between two big ones). So the proof of G4 must use "no T1".
Mechanism: each other square K has at least one admissible corner (the quadrant of a separating normal from C; Lemma R corner form gives side(K) <= delta_q). A failure of G4 needs two squares whose only admissible corner is the same one; the conjecture is that this forces a schedulable triple, an axis 3-chain or a guillotine cut.
- g4c.py: with C = the square closest to o, the NATURAL bijection works in all 3,000 sampled layouts of the class: the other four squares have centres in four different quadrants around o, and each one's side is <= delta_q(C) for the corner q of its own quadrant. So a concrete target is
**G5.** In the class (no guillotine, no axis 3-chain, no T1), with C the square closest to o: (a) the other four centres lie in four different quadrants; (b) each of them is no larger than the room delta_q(C) at the corner of its quadrant.
- lemmaW.py: the naive local lemma "two squares strictly in the same quadrant direction of C force a schedulable triple" is false in general (1,117 counterexamples among all collected layouts), so G5 needs C = closest to o and the global class assumptions.
- corner_direct.py: direct adversarial check of the Corner Lemma statement (C anywhere, corner sides maximised by LP under delta bounds and pair caps): maximum 1.9999999, attained only at tilt 0. Consistent with the proof.
- g5_cert.py over ALL 12,000 collected layouts (any class), C = closest to o: G5(b) holds in every one; G5(a) fails in 27, and each failure has a guillotine cut or a schedulable triple. So the open part splits as: (b) appears to be a general fact about 5-square packings (but its two-square version is false: pairB.py finds pairs with C closer to o than K and side(K) > delta_q(C) by up to 0.24, so (b) uses the other squares), and (a) is where "no guillotine, no T1" enter.
- CORRECTION (g5b_random.py): G5(b) is NOT a general fact. On 30,000 random valid layouts it fails in 32 (all with total <= 1.44). It holds in all collected high-total layouts. So both (a) and (b) must use the assumption total > 2 (proof by contradiction), together with the class assumptions for (a).

## Plan for G5 under the contradiction hypothesis total > 2 (2026-12-23, ~02:30 UTC)
Prepared by AI Assistant.
Size facts under total > 2 (from Lemma P only): with sides s1 >= ... >= s4 >= s5 = m, every two of the four largest sum to more than 1 - m and at most 1; hence s2, s3, s4 <= 1/2, all four lie in (1/2 - m, 1/2 + m), and m > total - 2 > 0.
(a), big squares: two big squares with centres in the same closed quadrant would carry disjoint inscribed disks of radius > 1/4 - m/2 with centres in [r, 1/2]^2; the diagonal of that square is about 0.354 + 0.71 m, which is smaller than the needed distance 1/2 - m when m < 0.085. So for m < 0.085 the four big squares occupy four different quadrants. Still to do: m >= 0.085 (a sharper argument), and the position of the small square when C (closest to o) is a big square: the data says the small square then sits in C's quadrant, and otherwise a schedulable triple appears (small square in a side gap next to a big one).
(b): each big square is close to its corner (pair sums within m of 1 and the tilted pair lemma force small tilts and small displacements); C must poke into the part of the corner square [0,k]^2 that the displaced K leaves free. Needs a quantitative displacement bound.

## Under total > 2: labels of the big squares (2026-12-23, ~03:30 UTC)
Prepared by AI Assistant. [HAND PROOF unless marked numerical]
(1) If total > 2, every triple sums to > 1 (the complementary pair is <= 1 by Lemma P), so no triple is schedulable, no axis 3-chain exists, and (Yang) no guillotine cut exists: the class assumptions are automatic.
(2) Label lemma. Suppose total > 2 and m < 0.0858 (m = smallest side). For two big squares P, Q scheduled on an axis (Lemma P) with P first, the window of P starts before 1 - (p + q) < m and that of Q ends after p + q > 1 - m. A big square cannot do both on one axis, since its window has length k u < (1/2 + m) sqrt2 <= 1 - 2m. Give each big square an x-label (L if its x-window starts before m, R if it ends after 1 - m, none otherwise) and a y-label (B/T/none). Every pair needs opposite labels on some axis. A square without an x-label would force the other three to have the same y-label and then be pairwise x-opposite, impossible; so all labels exist, and two squares with equal label pairs would fail. Hence the four big squares carry the four label pairs LB, RB, LT, RT exactly once: each has its bounding box within m of the two walls of its own corner.
(3) Warning [hand computation]: near the axis-parallel equality family (2/3, 1/3, 1/3, 1/3, 1/3) (big square in a corner, four 1/3 squares along the other two sides), the square closest to o is the big one, and G4 FAILS for it (its corner distances are 1/3, 1/3, 1/3, 0 against sides 1/3 x 4), while G4 holds with C = one of the 1/3 squares. So G5's choice of C cannot be right in general; the target must stay G4 (some C). Here m = 1/3, outside the label lemma's range.
(4) Where this stands: for small m the big squares are corner-anchored, but G4 also needs each big square's side <= the room at its corner left by C, i.e. control of tilts and displacements of the big squares themselves. That is the same small-tilt stability question as in the earlier attempts (Twelfth attempt), now in a cleaner form. Not solved.
(5) fam23.py [numerical]: about 10,800 random walks started at the (2/3, 1/3 x 4) family never entered the class (no guillotine, no 3-chain, no T1). So the warning in (3) concerns a region that the class does not seem to reach, but this is not a proof.
Self-check against loops: G4/G5 under total > 2 is NOT a new difficulty. Once the big squares are corner-anchored (label lemma), G4 needs each big square to leave its corner room free for C, i.e. quantitative control of the big squares' own tilts and displacements. That is the second-order small-tilt stability question of the Twelfth attempt, in a cleaner form (only one square, C, may be large-tilted; the other four are near a 2 x 2 corner arrangement).

## Notch lemma (model case) — where G4 with C = smallest square can fail, and why it still gives total ≤ 2

Setting: total > 2, m < 0.0858, labels LB, RB, LT, RT on the big four (label lemma). Take C = the smallest square (side m).
With the natural labels, G4 reduces to Lemma R corner-form separations: for each big square K at corner q we need a line separating C and K whose normal (from C to K) lies in q's closed quadrant.

**When does that fail?** Only when C sits in a "notch" of K: next to a wall, between K's tilted edge and the wall.
Example: K = LB with tilt t, left vertex on x = x0, bottom vertex on y = 0. C = [0, m] × [yc, yc + m] sits above K's top-left edge, so yc ≥ k c + (m − x0) tan t.
In that case δ_LB(C) can be slightly below k. Moreover δ_LB + δ_LT ≤ 1 − m while k3 + k4 > 1 − m, so G4 with this C really fails (hand argument). So G4 for this C is equivalent to excluding the notch.

**Two bounds (hand proof in the model: LT, RB, RT axis squares at their corners, RB taller than K's right vertex):**
- Left chain: k + m + kL ≤ k + m + (1 − yc − m) ≤ 1 + D, with D = k(1 − c) − (m − x0) tan t.
  With kL + q ≤ 1 and b + q ≤ 1 this gives total ≤ 2 + D.
- Bottom pair: RB must clear K's bounding box, so b ≤ 1 − x0 − k u. With kL + q ≤ 1 this gives total ≤ 2 + (m − x0 − k s).
- If m − x0 ≥ k s, then D ≤ k(1 − c) − k s·tan t = −k(1 − c)/c < 0. Otherwise the second bound is < 2.
- So total < 2 for t > 0, and = 2 only at t = 0. The notch gains O(t²) on one chain and loses O(t) on the other.

Numerical check: `code/analytic/notch.py` (Nelder–Mead, 60 starts). The maximum is 1.99999999995, reached only as t → 0. [numerical]

**What is still needed for the general case:** the same two-chain argument when RB, LT and RT may also be tilted.
- Replace the bounding-box bound with a chord bound on the horizontal line through K's right vertex (height k s above K's bottom). There K's chord is k/c, and it starts at x0 + k s(1 − s/c).
  So k + (chord of RB there) ≤ 1 − x0 − k s(c − s)/c − k(1 − c)/c.
- Then we need a lower bound on RB's chord at that height in terms of b and RB's tilt. That is the same type of estimate again, one level down.
- Loop check: this is still the small-tilt stability core, but now with a concrete mechanism (O(t²) gain against O(t) loss). It is not a restatement of the previous attempts.

### Notch with RB tilted too [numerical]
`code/analytic/notch2.py`: LB and RB both tilted, C in LB's notch, LT/RT axis. 80 Nelder–Mead starts give a maximum of 1.99726. No value at or above 2 was found (8-dimensional search, so coarse).

### General two-chain plan (sketch; the steps marked [proved] are hand computations)
- **Chord band [proved].** Take a square of side k, tilt t ≤ π/4 (s = sin t, c = cos t), lowest point at height y0. Every horizontal chord at heights h ∈ [y0 + ks, y0 + kc] has length k/c. Its left end is x_left(h) = x0 + (y0 + kc − h) tan t, where x0 is the bounding box's left edge.
- **Bottom pair loss [proved, given a common band height].** Take h = max(y0 + ks, y1 + bs') inside both bands. Then
  k + b ≤ 1 − L, with L = x0 + x1 + k(1/c − 1) + b(1/c' − 1) + (left gap of LB at h) + (right gap of RB at h).
  If h = y0 + ks, LB's gap is k(c − s) tan t, and RB's gap is ≥ b(c' − s') tan τ − (y0 − y1) tan τ.
- **Left chain gain [proved].** If C lies above LB's top-left edge and below LT's bottom-left edge in its strip, then k + m + kL ≤ 1 + k(1 − c) + kL(1 − c''). The gain is O(t²).
- **Comparison [proved].** The O(t²) gain is at most the O(t) gap k(c − s) tan t exactly when c(1 − c) ≤ s(c − s). This holds for t ≤ t* = 0.6032 rad. The same expression appears in the Corner Lemma's R4 identity.
- **Large tilt t ≥ t* [sketch].** Area: the bounding-box corner triangle of LB at the wall corner has area k² sc/2 and only C (area m²) can use it. Together with Σk_i² ≥ (2 − m)²/4 this gives k² sc/2 < m − 5m²/4. That excludes t ≥ t* when m < 0.0504. Still to make rigorous: no other big square reaches that triangle.

**Open steps:**
- (a) Existence of a common band height when y0, y1 ≤ m. Easy for small m.
- (b) The case where RB's band starts higher, h = y1 + bs'.
- (c) Rigorous area claim for t ≥ t*, and the range 0.0504 ≤ m < 0.0858.
- (d) The other notch positions (C at the bottom wall, or in a notch of RB, LT or RT) by symmetry.
- (e) C tilted. The chains then use C's projection, which is ≥ m, so this only helps.

Loop check: new. This turns the stability core into explicit O(t) vs O(t²) bounds. It is not a restatement.

### Refinements for open steps (a), (b)
- **Exact notch gain.** Use the exact gain D = k(1 − c) − (m − x0) tan t, not k(1 − c). If ks ≤ m − x0, then D ≤ k(1 − c) − ks·tan t = −k(1 − c)/c < 0 [proved]. So the bottom pair is only needed when ks > m − x0, i.e. when the tilt is not tiny compared to the gap C fills.
- **(a) Common band.** A common band height exists when (1/2 + m) sin(max tilt) + m ≤ (1/2 − m) cos(max tilt) [proved]. This covers all small tilts. Larger tilts must come from the area bound.
- **(b) RB's band starts higher, h = y1 + bs' > y0 + ks.**
  - LB's gap at h is (k(c − s) − (h − y0 − ks)) tan t, and RB's gap is b(c' − s') tan τ.
  - The loss of LB's gap is (h − y0 − ks) tan t ≤ (bs' + m − ks) tan t.
  - RB's own gap gives back about b s'.
  - [numerical] `code/analytic/checkb.py`: 2,000,000 random samples with m < 0.0858, sides in (1/2 − m, 1/2 + m), tilts ≤ t*, and ks > m − x0. In every sample the bottom-pair loss L is larger than the notch gain D; the smallest L − D was 0.0047. A hand proof is still needed.

## CORRECTION and proof of the notch step (2026-12-23)

**Correction.** The test in `checkb.py` (L ≥ D) was the wrong inequality. The two bounds are:
- total ≤ 2 + D_LB + D_LT (left chain, plus the pair RB + RT ≤ 1);
- total ≤ 2 + m − L_b − L_t (bottom pair, top pair, plus C).

So what is needed is: **L_b < m ⇒ D_LB ≤ 0** (and the same for the top). `code/analytic/checkc.py` tests exactly this on 4,000,000 samples. The minimum of max(L − m, −D) was 2.7e-7 ≥ 0, with the band present in 99.2% of samples. [numerical]

**Hand proof of L_b < m ⇒ D_LB ≤ 0, given a common chord band** [proved]
- Notation: T = tan t, D = k(1 − c) − (m − x0)T.
- D > 0 ⇔ m − x0 < k(1 − c)/T = kcs/(1 + c). So it suffices to show L_b − x0 ≥ kcs/(1 + c).
- **Case A (h = y0 + ks ≥ y1 + bs').** L_b − x0 ≥ k(1 − c)/c + k(c − s)T. This is ≥ kcs/(1 + c) because, using s² = 1 − c²,
  s(1 − c + cs − s²) − (1 − c)c² = (1 − c)c(1 − s) ≥ 0.
  SymPy residue 0 in `caseB_interval.py`.
- **Case B (h = y1 + bs' > y0 + ks).**
  - RB's terms add up exactly: b(1/c' − 1) + b(c' − s')tan τ = b(c' + s' − 1).
  - LB's gap: (y0 + kc − h)T ≥ (kc − m − bs')T.
  - So L_b − x0 ≥ k(1 − c)/c + ks − mT + b(u' − 1 − s'T).
  - u' − 1 − s'T is concave in τ, so on [0, π/4] it is ≥ min(0, √2 − 1 − T/√2).
  - It remains to show F(t) = ks/(1 + c) + k(1 − c)/c − mT + b·min(0, √2 − 1 − T/√2) ≥ 0. F is decreasing in m, so take m = 0.0858, k = 1/2 − m, b = 1/2 + m.
  - For T ≤ 2 − √2: F ≥ T(kc/(1 + c) − m) ≥ 0.0858·T.
  - For T ∈ [2 − √2, 1]: 2,000 subintervals with monotone endpoint bounds give F ≥ 0.0857. This is a finite floating-point check with a large margin (`code/analytic/caseB_interval.py`).
- **Combination.** If L_b + L_t < m, then both L < m, so both D ≤ 0 and total ≤ 2. Otherwise m − L_b − L_t ≤ 0 and total ≤ 2.

**Tilted C in the notch** [partial]
- If C has the same tilt t and sits flush on LB's edge (shifted so it stays at x ≥ 0), its top is higher than the axis C's top by m(1 − s)(1 − c)/c ≥ 0. So this C does no better.
- A general tilt of C is not yet handled.

**Where the chain line goes** [sketch]
- Use the vertical line x = ξ = min(a + m, x0 + kc), where C = [a, a + m] × ...
- If LT does not reach this line, LT's gap x0'' is large and the top pair loses it instead. Still to write out.

**Status of the notch route.** The notch step is proved when a common chord band exists. Still open:
- (a') the no-band case, which needs large tilts;
- the area argument for large tilts;
- m ∈ [0.0504, 0.0858);
- m ≥ 0.0858 (no label lemma);
- the general tilt of C;
- the case where LT does not cross C's strip.

## The notch route closes the case m < 0.0651 (outline with status marks)

**Claim.** If the smallest side m is < 0.0651, then total ≤ 2.

Assume total > 2 and m < 0.0651. Then:

1. **Sizes and labels [proved earlier].** The big four have sides in (1/2 − m, 1/2 + m) and carry the labels LB, RB, LT, RT. Each bounding box is within m of its two walls.
2. **G4 or a notch [sketch].**
   - Take C = the smallest square. If, for every big square K, some line separating C and K has its normal (from C to K) in K's corner quadrant, then Lemma R gives axis corner squares of the same sides. They are pairwise disjoint by Lemma P, so the Corner Lemma gives total ≤ 2.
   - Otherwise, for some K (say LB), every separating normal has a positive x- or y-component. Then C lies left of K's top vertex and below K's top, i.e. between K's top-left edge and the left wall (or the mirror case at the bottom wall).
   - Still to write: the exact "otherwise" geometry.
3. **Area [sketch → mostly proved].**
   - W < m − 5m²/4 [proved].
   - Take the triangle between K's bounding-box corner and K. Another square can enter it only through a gate of length ≤ m: the segment under K's bottom vertex, or left of its left vertex. What passes through such a gate is a corner triangle of area ≤ m²/4. Still to make fully rigorous: a big square cannot wrap around K.
   - So the two bottom triangles of LB and RB give k²sc/2 + b²s'c'/2 < m + 3m²/4.
4. **A common chord band exists [numerical, grid-exact].** If the band fails, then b s' + m > k c (or the mirror inequality) with tilts ≤ π/4. Minimising the triangle area under this condition gives a value ≥ m + 3m²/4 for all m ≤ 0.0651. The threshold is 0.06516, from a grid in (k, b, τ) with exact t. A certified version is still needed.
5. **Two-chain argument [proved given 2–4].**
   - Left chain on x = ξ, where ξ is the right end of C's full-chord band:
     k + m + kL ≤ 1 + D_LB + D_LT.
     A tilted C only lowers this, because m(1/c_C − 1) ≥ m(1 − c_C)·tan t when tan t ≤ 1.
   - If LT does not reach x = ξ, then its gap x0'' > m and the top pair alone gives total ≤ 2.
   - Bottom pair: k + b ≤ 1 − L_b. Top pair: kL + q ≤ 1 − L_t. Right pair: b + q ≤ 1.
   - Then L < m ⇒ D ≤ 0, by Case A (an identity) and Case B (an interval check) above. Hence total ≤ 2.

**Still open:**
- The certified versions of steps 2, 3 and 4 above.
- 0.0651 ≤ m < 0.0858: the band can fail; needs a partial-chord version.
- m ≥ 0.0858: no label lemma.

### Step 2 made concrete: where can C be when Lemma R fails for K = LB? [proved for C axis-parallel; sketch for C tilted]
Apply the separating-axis theorem with K's edge normals and C's axis normals. A separating direction from C toward K that lies in the down-left quadrant fails to exist only in these cases:
- **(o) C entirely left of K** (or entirely below K). Then x0 ≥ m (or y0 ≥ m). The bottom pair (or left pair) loses its gap, so L ≥ m and total ≤ 2. [proved, given the band]
- **(ii) / (iii) Notches.** C lies above K's top-left edge and left of K's top vertex (or the mirror case at the bottom wall). This is the two-chain argument above.
- **(i) Corner triangle.** C lies below/left of K's lower-left edge, i.e. inside the bounding-box corner triangle Δ plus the wall strips.
  - Then m ≤ k·sc/u.
  - Case A gives L_b − x0 ≥ k(u − 1), and u(u − 1) − sc = (1 − s)(1 − c) ≥ 0, so L_b ≥ m. [proved]
  - In Case B it suffices that k(1 − c)/c + b·min(0, √2 − 1 − T/√2) ≥ 0. An interval check shows this is ≥ 0.0146 for m ≤ 0.0651. [finite check]
  - It is tight exactly at m = 0.0858, where √2·k = b.
  - So total ≤ (1 − L_b) + m + 1 ≤ 2.
  - `code/analytic/checkDelta.py`: 3.47 million samples with min(L − m) = 0.0025 > 0. [numerical]

### Step 4 certified (band threshold) [finite interval check]
`code/analytic/band_cert.py`. Fix m = 0.065 and k = 1/2 − m (the worst k). Use 400 × 4000 cells in (b, τ). On each cell, bound t from below by the failure condition, and bound the area terms using that sc and s'c' are monotone on [0, π/4].
- If the band fails, then k²sc/2 + b²s'c'/2 ≥ 0.06840 > m + 3m²/4 = 0.06817.
- Smaller m only makes failure harder and the requirement smaller. So this holds for **all m ≤ 0.065**.
- The working threshold is therefore 0.065, not 0.0651.

### Step 3 (gates): what is proved and what is not
- **Proved:** RB's chord on the vertical line x = ξ = x0 + ks (K's bottom vertex) is one interval avoiding K's chord [y0, y0 + k/c]. If it lies below y0, the part of RB left of ξ is a corner triangle with hypotenuse ≤ y0 ≤ m, so its area is ≤ m²/4.
- **Not yet proved:** the "over the top" case, where RB's chord on x = ξ lies above K. Then RB would reach Δ only via the strip x < x0 around K's left vertex. A convexity argument (the chord on y = y0 + kc lies inside [0, x0]) points to a cut piece of diameter ≤ m, but which side is small still has to be settled. It should also be excluded because RB would have to span from x ≤ x0 + ks to x ≥ 1 − m while staying above K at x = ξ; this needs writing out.
- The same applies to LT entering Δ from above (gate on the line y = y0 + kc, left of x0).

### Step 3 completed (gates), given the common band [proved]
1. **RB lies to the right of K on the band line y = h.** RB's chord there has length b/c' ≥ 0.435. Left of K's chord there is only room for x_L(h) ≤ m + k(c − s)T ≤ 0.065 + 0.565·0.17 < 0.2. So RB's chord is to the right.
2. **No "over the top" route.** Let Q ∈ RB ∩ Δ and let Z ∈ RB lie on y = h to the right of K's chord.
   - If Q.y ≤ h, the segment QZ has to pass under K's bottom vertex. So RB's chord on x = ξ lies below y0.
   - If Q.y > h, then for heights in [h, Q.y], which lie in K's band, the point of the segment at that height starts left of K's chord and ends right of it. By continuity it passes through K's interior, which is impossible.
   - So RB enters Δ only through the bottom gate {ξ} × [0, y0].
3. **Same for the other squares.** Any square entering Δ from above crosses y = y0 + kc inside [0, x0], since K's chord on that line is [x0, x0 + k/c].
4. **Gate sizes.**
   - Several squares sharing one gate have disjoint chords on it, so their cut-off corner triangles have total area ≤ (gate)²/4.
   - The cut-off part is the corner triangle because the chord is ≤ m < side, and each big square's home side lies on the other side of the gate line.
   - So the intrusion into Δ is ≤ (x0² + y0²)/4 ≤ m²/2. For two triangles this is ≤ m², plus C's m². This matches the allowance m + 3m²/4 used in band_cert.
5. **Circularity check.** The band used in 1–2 comes from step 4. Step 4 uses the area bound, which needs the gate bound, which uses the band.
   - Fix: step 4's cert only uses the bottom-left triangles of LB and RB (their own corners at the walls).
   - Each triangle's intrusion argument needs only that the other bottom square crosses some common horizontal line at full chord. For the gate argument alone, a weaker fact suffices: RB's chord on any line y = h' with h' ∈ [y0 + ks, y0 + kc] that RB crosses at all is not left of K's chord. RB's chord on such a line is ≥ ... (TODO: RB may cross it only partially).
   - **Open item:** remove this circularity.

### Circularity removed: a gate argument without the band [proved]
Let R be any other big square, with a "home" point far from Δ (for RB, a point with x ≥ 1 − m; for LT/RT, a point near the top wall).
- **R's chord on x = ξ lies below y0.** The part of R left of ξ is cut off by a chord of length ≤ y0 ≤ m. The home side is the large side, so the cut-off part is a corner triangle of area ≤ y0²/4.
- **R's chord on x = ξ lies above K (it contains P).**
  - In the slab x0 ≤ x ≤ ξ, K separates "above" from Δ. So a segment from P to a point Q ∈ R ∩ Δ leaves the slab on the left and crosses y = y0 + kc inside [0, x0].
  - R's chord on that line is therefore inside [0, x0], with length ≤ m.
  - If the home point is above the line, the part of R below the line is a corner triangle of area ≤ x0²/4.
  - If the home point is below the line, the segment from Q to the home point must pass under K's bottom vertex. Then R's chord on x = ξ contains a point below y0 and the point P above K, so it contains K's chord. Contradiction.
- **Result.** Every intrusion into Δ goes through one of the two gates, and the total intrusion is ≤ (x0² + y0²)/4 ≤ m²/2. No band is used, so steps 3 → 4 → (band) are no longer circular.

**Status of the case m ≤ 0.065 (assuming total > 2):**
- Size and label facts: proved earlier.
- Notch or corner-triangle classification (C axis-parallel): proved.
- Area with gates: proved.
- Band existence: interval certificate.
- Two-chain argument: Case A identity, Case B interval certificate.
- Corner triangle: identity plus interval certificate.
- **Remaining:** C tilted, both in the classification and in the corner-triangle case. The notch chain with tilted C is done above.

## CORRECTION (orientations and wall strips)

Two gaps in the "m ≤ 0.065" outline above.

1. **Orientation.** A square with tilt t ∈ (0, π/4] can sit in two mirror orientations:
   - type '+': bottom vertex at x0 + ks;
   - type '−': bottom vertex at x0 + kc.
   Case A/B above treated only LB '+' with RB '+' (as seen from the right). For type '−' the left gap is smallest at the start of the band and largest at its end. So the bottom-pair loss must use the better endpoint of the common band: L is linear in h, so the maximum is at an endpoint.
2. **Corner region with wall strips.** The region below LB's lower-left edge includes the wall strips. It is a right triangle with legs:
   - type '+': P = x0 + ks + y0·T, Q = y0 + kc + x0/T;
   - type '−': P = x0 + kc + y0/T, Q = y0 + ks + x0·T.
   A square of any tilt fits only if m ≤ PQ/(P + Q). The bound m ≤ ksc/u used earlier ignored the strips, and the bottom pair alone can then fail. For example, m = 0.065, t = 0.154, x0 = 0, y0 = 0.055, RB lifted: max over grid of L_b − m = −0.0036.
   Fix: also use the left pair, total ≤ (LB + LT) + m + (RB + RT) ≤ 2 + m − L_l. So it suffices that max(L_b, L_l) ≥ m.

**Formula-level check over all orientation types [numerical]** (`code/analytic/orient_check.py`, 3,000,000 samples, m ≤ 0.065):
- (1) Notch, L_b < m ⇒ D_LB ≤ 0: 0 violations in 951 relevant samples. The largest D was −9e-5. The sample count is small, so an adversarial search is still needed.
- (2) Corner region, max(L_b, L_l) ≥ m: smallest margin 0.0032.

**Hand proofs still needed:** the type combinations other than (+, +) in (1), and statement (2) with the strips. The (+, +) notch case and the corner case without strips remain proved as written above.

### Orientation follow-up
- **Adversarial check [numerical].** `code/analytic/orient_adv.py`: Nelder–Mead over all four type pairs (LB, RB), 150 starts each, maximising D_LB with a penalty when L_b ≥ m. The best value was −1.7e-7, reached as t → 0. No violation of (1) was found.
- **LB type '−', notch, when the common band ends at LB's own band end (hi = y0 + kc) [proved].**
  - If m ≥ x0 + ks, then D ≤ k(1 − u) − y0 ≤ 0.
  - Otherwise, D > 0 forces m − x0 < (k(1 − s) − y0)T.
  - With h = hi, L_b − x0 ≥ k(1/c − 1) + k(c − s)T = k(u − 1).
  - Also k(u − 1) ≥ k(1 − s)T, because c(c + s − 1) − s(1 − s) = (1 − c)(1 − s) ≥ 0. The same identity as the Corner Lemma's.
- **Still by hand:** the sub-case hi = y1 + bc' < y0 + kc, where RB's band ends first. Here the plain shortfall estimate −3mT + k(1 − c)/c is not enough at small t, so use the endpoint lo as well, or use that D > 0 and RB's band ending first together force b < k·c + O(m).

### WARNING: statement (1) alone is false for LB of type '−' [checked by hand at a point]
- Point: m = 0.06, k = 0.56, T = 0.05 (type '−'), x0 = 0.035, y0 = 0, RB axis with b = 0.44 at y1 = 0.
- Then L_b = 0.0563 < m but D_LB = +0.032. The adversarial run in orient_adv.py missed it, because Nelder–Mead started too far away.
- Geometrically, C sits high up in a tall thin wedge beside LB, at y ≈ 0.53–0.59.
- The point does NOT give a real layout. LT would need kL ≤ 0.41 < 1/2 − m, or else LT must avoid C's column (then L_t ≥ x0'' ≥ m), or LT must be tilted with its own notch gain.
- **Lesson:** test the combined system instead of (1) alone:
  - total ≤ min(2 + D_LB + D_LT, 2 + m − L_b − L_t);
  - plus the size facts (all big sides in (1/2 − m, 1/2 + m), pair sums > 1 − m);
  - plus the column rule (if LT misses C's column, its gap counts in L_t).
- **Next:** build that combined formula model, search it adversarially (with smarter starts near such wedge points), then prove it.

### Combined bound model for the left-notch case [numerical]
Files: `code/analytic/combined.py`, `combined2.py`, `combined3.py`. Each is a penalty-method maximisation over all 16 orientation types, m ≤ 0.065.

The bounds in the full model:
- left chain: k + m + kL ≤ 1 + D_LB + D_LT, or the column rule;
- four pair losses: bottom L_b, top L_t, left L_l, right L_r;
- size facts;
- area: the sum of the four wall-corner triangles ≤ m + 1.75 m².

Runs:
- `combined.py`, without area: max 2.063. Fake: the tilts are about 0.72, and area forbids that.
- `combined2.py`, with area but without L_l and L_r: max 2.0027. Fake: RB is lifted by y1 = 0.05 and RT overlaps it; the right pair's gap loss was missing.
- `combined3.py`, full model: **max 1.999994 < 2**. 16 types × 12 starts (Nelder–Mead + Powell). The best point is at types (+, +, −, −) with m = 0.0498.

So, numerically, the full set of formula bounds is enough for the notch case. The task now is a hand proof of the combined system. Plan:
- case split by which of D_LB, D_LT is positive;
- use that L < m ⇒ D ≤ 0 holds for type '+' (proved), and for type '−' when the band ends at the square's own band end (proved);
- in the remaining type '−' sub-case, use the left/right pair losses or area.

### Type '−' notch: what remains (2026-12-23 morning)
- **New tool: triple through C [proved when it applies].** Take the horizontal line at a height y in C's range that lies in LB's full band and in RB's or RT's full band. It gives m + k + (b or q) ≤ 1, hence total ≤ 2.
- **Targeted sampling (`triple_check.py` variants) [numerical].** Every "bad" sample (D_LB > 0 and L_b < m) has C entirely above LB's band (yc ≥ y0 + kc), so the triple never applies there. 792 of 792 bad samples are of this kind.
- **Sub-case (α): C above LB's band.**
  - D ≤ k(1 − c) − y0 − η, where η = yc − y0 − kc. So the gain is O(t²).
  - If RB's band ends at or above LB's, L_b ≥ x0 + k(u − 1) and D ≤ 0 by the same identity [proved].
  - If RB's band ends first, the following bounds alone leave an O(t²) excess:
    - the triple through C with LB's partial chord above its band (chord k/c − η/(sc)), using RT;
    - the chain bound total ≤ 2 + D − L_r.
    The worst balance is at η* = k s³/(1 + sc), with excess ≈ k(1 − c) − k s³/(1 + sc).
  - So another constraint must pay. Candidates: LT must clear LB's top vertex (height y0 + ku) as well as C, the left pair, or the area.
  - Ablation runs (dropping area / dropping the left pair) are under way to find which one.

### CORRECTION: the combined-model maximum 1.999994 was a search failure
- **Hand construction [checked].** m = 0.065, LB type '−' with t = 0.12, k = 0.5, x0 = 0.0121, y0 = 0; RB axis b = 0.4386; LT axis kL = 0.4365; RT q = 0.5614. This satisfies every bound in combined3 and gives total 2.0015. The window in x0 is only about 4e-4 wide, so Nelder–Mead never found it.
- **It is not a real layout.** RT = [0.4386, 1]² overlaps LB, whose chord at y = 0.4386 is [0.058, 0.561]. Here k + q = 1.06, which breaks Lemma P for the diagonal pair LB–RT. The model lacked the diagonal pairs k + q ≤ 1 and b + kL ≤ 1.
- **LP check with diagonals [numerical].** `lp_alpha.py`: sampled geometry with D_LB > 0 and L_b < m. The LP in the four big sides with chain, bottom, top, right, diagonals and boxes still reached 2.00015.
  - At that point C overlaps both LB's band and RT's band, so the triple through C (k + m + q ≤ 1) applies.
- **LP with the triple-through-C disjunction (`lp_alpha2.py`) [numerical].** Four sub-LPs: RB's and RT's bands either meet C's range inside LB's band (then the triple holds) or miss it (then a linear bound on b or q holds). Max 1.992 over 148 bad samples. A larger targeted run is in progress (`lp_alpha3.py`).
- **So the needed bound list grows:** chain, four pair losses, two diagonal pairs (Lemma P), the triple through C, and sizes. Area may not be needed.
- **Large targeted LP run (`lp_alpha3.py`) [numerical].** 2,441 bad samples, all with t ≤ 0.18. With the triple disjunction the maximum LP total is exactly 2.0; no sample went above 2.

### Sub-case α by hand (C above LB's band; LB type '−') [proof sketch, most steps proved]
Notation: η = yc − y0 − kc ≥ 0 and Y = y0 + kc (LB's right-vertex height = end of its band).
- **Facts [proved].**
  - D ≤ k(1 − c) − y0 − η.
  - The notch condition gives m − x0 ≤ (η + k(c − s))T.
- **(i) RB's band or RT's band contains Y [proved].** Pair LB with that square on the line y = Y.
  - LB's gap there is x0 + k(c − s)T, so L ≥ x0 + k(1/c − 1) + k(c − s)T = x0 + k(u − 1).
  - Also k(1/c − 1) ≥ ηT, because η < k(1 − c) ≤ k(1 − c)/s. So L ≥ m.
  - With RB: total ≤ (k + b) + m + (kL + q) ≤ 2. With RT: total ≤ (k + q) + m + (b + kL) ≤ 2, using Lemma P for the diagonal b + kL.
- **(ii) Y lies strictly between RB's band end and RT's band start.**
  - Write g for the vertical gap between them.
  - Chain: total ≤ 2 + D − L_r, with L_r ≥ y1 + y3 + g + (RB/RT tilt terms).
  - Bottom pair at h = RB's band end: total ≤ 2 + m − L_b, with L_b ≥ x0 + k(u − 1) − (Y − h)T.
  - Weight the two bounds (T, 1). For axis RB and RT the combination gives total − 2 ≤ [T·k(1 − c) − k(1 − c)/c]/(1 + T) < 0, since T ≤ 1 < 1/c. [proved for axis RB/RT]
  - For tilted RB/RT, the extra terms (b s' + q s_q)T must be covered by the tilt parts of L_r (≈ bτ + qτ_q) [sketch].
- **α(ii) with tilted RB and RT [numerical].** `code/analytic/alpha2_check.py`: 238,742 samples in α(ii), RB and RT tilts up to 0.4, all types. The largest value of T(D − L_r) + (m − L_b) was −0.0016 < 0. So the (T, 1) combination works numerically for tilted right squares too. Hand proof still to write.

### Corner region with wall strips (statement (2)) [mostly proved]
- **Fit bound [proved].** The largest square of any tilt in the corner region (a right triangle with legs on the walls) is the axis square at the right angle. With N = x0·c + y0·s + kcs (type '+'), the legs are P = N/c and Q = N/s, so **m ≤ N/u**.
- **Case A for both pairs [proved].**
  - If x0 ≥ y0 and RB's band starts at or below y0 + ks: L_b ≥ x0 + k(u − 1) ≥ N/u. Indeed x0·u + k(u − 1)u − N = x0·s + k(1 − s)(1 − c) − y0·s ≥ 0.
  - If y0 ≥ x0 and LT's vertical band ends at or after x0 + kc: L_l ≥ y0 + k(u − 1) ≥ N/u. Indeed y0·c + k(1 − s)(1 − c) ≥ x0·c.
  - Type '−' follows by the diagonal reflection.
- **Still to do:** the case-B analogues (partner band starting later or ending earlier). Use the partner's own gap as in the notch Case B, or the triple through C. The formula-level check (orient_check (2)) passed.
- **Adversarial check of statement (2) [numerical].** `code/analytic/corner_adv.py`: all 8 type triples, 40 Nelder–Mead starts each, with C pushed to its fit limit N/u. min(max(L_b, L_l) − m) = +1.4e-6. It approaches 0 only at t → 0 with x0 = m, where L_b ≥ x0 = m holds trivially. Robust.
- **Note for the hand proof.** The target is max(L_b, L_l) ≥ m (with m ≤ N/u available), not ≥ N/u. Whenever x0 ≥ m or y0 ≥ m it is immediate.

### Where the m ≤ 0.065 proof stands (2026-12-23 07:30 KST)
Proved by hand:
- notch type '+' (all partner types);
- notch type '−' when the band ends at LB's own end;
- α(i);
- α(ii) with axis RB/RT;
- corner case A/A';
- gates, band certificate, fit bound N/u.

Numerical only (formula level, adversarially checked):
- notch type '−' sub-cases where C overlaps LB's band but misses the partner bands (LP max 2.0 with the triple disjunction);
- α(ii) with tilted RB/RT;
- corner case B/B'.

Proposal: since computer assistance is accepted, finish the remaining formula-level statements with interval branch-and-bound. Each is low-dimensional (4–7 parameters after monotone reductions: x1, x3, y2, ... only help). This needs a list of the statements with their parameter boxes.

### Statement list for computer-assisted certification (draft)
Every statement is at formula level, with m ≤ 0.065, sides in [1/2 − m, 1/2 + m], offsets in [0, m] and tilts in [0, π/4].
- **S1 (notch, LB type '−', C meets LB's band, the RB/RT bands miss C's range).** The LP with chain, bottom/top/right pairs, both diagonals and boxes has max ≤ 2. Parameters: m, k, t, x0, y0, y1, b, τ (RB type ±); RT is axis (worst?). Needs a justification that axis RT is the worst case.
- **S2 (α(ii), tilted right squares).** T(D − L_r) + (m − L_b) ≤ 0. Parameters: m, k, t, y0, η, x0 (in the α window), b, τ, y1, q, τ_q, y3, types. Monotone reductions: x1 = x3 = 0.
- **S3 (corner, case B/B').** max(L_b, L_l) ≥ m whenever m ≤ N/u. Parameters: LB's (m, k, t, x0, y0) plus RB's and LT's (side, tilt, offset along the band) plus types.
Each statement needs its own monotonicity reductions before interval branch-and-bound is feasible.

### S3 reduced to 4–5 parameters
- **Axis partners look worst [numerical].** `code/analytic/s3_partner.py`, 3 million samples each: the minimal margin is 1e-8 with axis partners and 1e-4 with tilted partners. Conjecture: partner tilt adds b(1/c' − 1) plus its own gap, which beats the delay of its band. Still to prove, as a lemma in the style of Case B.
- **With axis partners the worst choices are monotone [proved].**
  - y1 = m: L_b decreases as RB's band start rises.
  - x2 = 0 and kL = 1/2 − m: LT's x-band end x2 + kL is smallest.
  - Then, for type '+':
    L_b ≥ x0 + k(1/c − 1) + (y0 + kc − max(y0 + ks, m))T,
    L_l ≥ y0 + k(1/c − 1) + (min(x0 + kc, 1/2 − m) − x0 − ks)T.
- **Grid check [numerical].** Over m (61 values), t (1500 values), x0, y0 (41 each), with k = 1/2 + m: max of m − max(L_b, L_l) subject to m ≤ N/u is −4e-7 ≤ 0. The margin → 0 only as t → 0, where L_b ≥ x0 ≥ m.
- **For a certificate:** handle t → 0 analytically (expand in t), then use interval boxes for t ≥ t_0. Check both k extremes, or keep k as a variable.

### S3 with axis partners: PROOF [hand + a 1-D interval check]
Type '+' LB. Write x0 = m − a and y0 = m − β with a, β ≥ 0.
- **Fit.** m ≤ N/u is equivalent to a·c + β·s ≤ kcs, i.e. **a + βT ≤ ks**.
- **Worst partners [proved].** y1 = m, x2 = 0, kL = 1/2 − m. Also m is taken at its fit limit, because L − m decreases in m.
- **Case β > ks.**
  L_b − m = −a + k(1/c − 1) + (kc − β)T ≥ −ks + βT + k(1/c − 1) + ks − βT = k(1/c − 1) ≥ 0.
- **Case β ≤ ks and β ≥ k(1 − c)c/s.**
  L_b − m = −a + k(u − 1) ≥ βT − k(1 − c) ≥ 0.
- **Case β < k(1 − c)c/s.** Use L_l − m = −β + k(1/c − 1) + (min(x0 + kc, kL) − x0 − ks)T.
  - If the minimum is x0 + kc:
    L_l − m ≥ k(u − 1) − k(1 − c)c/s = k(1 − s)(1 − c)/s ≥ 0.
  - Otherwise, since kL − x0 ≥ 1/2 − 2m, it suffices that
    Q(t) = (1/2 − 2m − ks)T − k(1 − c)(c² − s)/(sc) ≥ 0.
    Q decreases in k and in m, so take m = 0.065 and k = 0.565.
    - Interval check on [0.001, π/4] with 200,000 pieces: Q/t ≥ 0.0127.
    - Near 0: Q/t ≥ (1/2 − 2m − kt) − k/((1 + c)c) ≥ 0.087.
    - File: `code/analytic/s3_Q_interval.py`.
- Type '−' follows by the diagonal reflection.

**So S3 is proved for axis partners.** Still open: the lemma that tilting a partner cannot lower the bound (numerically the margin grows from 1e-8 to 1e-4). The planned proof is the Case-B pattern: b(1/c' − 1) + gap = b(u' − 1) ≥ (delay of the band start)·T.
- **The partner-tilt lemma in its direct form is FALSE [numerical].** `partner_lemma.py`: in 0.03% of samples L_b with a tilted RB is below the axis-partner value used in the S3 proof, by up to 0.0044. Example: m = 0.063, t = 0.237, RB type '−' with τ = 0.21 and y1 = m. RB's band starts late, so K's gap at the common start shrinks.
  - S3 itself still holds in those samples (the margin there is large).
  - So the tilted-partner case needs its own argument: redo the three-case analysis with the partner terms b(1/c' − 1) and the partner gap, or certify the 7-parameter statement (t, a, β, k, τ, y1, b, type) by interval branch-and-bound away from t = 0 and τ = 0. The axis proof covers the τ → 0 edge.
- **S3 with adversarial tilted partners, pair losses only (`s3_inner2.py`) [numerical]: FAILS.** Taking C at its fit limit and the worst RB and LT chosen independently on grids, max(L_b, L_l) − m reached −0.005·t. Example: m = 0.0614, t = 0.124, x0 = 0.0097, y0 = 0.0040.
- **Correct statement S3' [numerical].** A tilted partner also raises the other pair's loss:
  - RB lifted or tilted adds y1 + b(1/c' − 1) to L_r;
  - LT adds x2 + kL(1/c_L − 1) to L_t.
  So the right statement is **max(L_b + L_t, L_l + L_r) ≥ m**. `code/analytic/s3_joint.py` takes the joint minimum over grids of both partners (Pareto pairing), 4,000 LB samples with C at its fit limit. It gives min (… − m)/t = +0.0023 > 0, tight only as t → 0.
- **Proof plan for S3'.** τ = 0 is the axis proof above, where the partners' own terms reduce to the offsets. For τ > 0, whenever RB's tilt delays the band start by d, L_r gains b(1/c' − 1) + y1, where y1 ≥ (band start) − bs'. Switch to the (L_l, L_r) combination in exactly the sub-cases where L_b was used and the delay matters.
- **Axis partners are not exactly worst for S3' either [numerical].** `s3_axis_vs_tilt.py`: in 9 of 2,500 LB samples a tilted partner gives a slightly smaller joint value, by at most 0.00057. S3' itself still holds. So the tilted-partner case needs a direct argument.
- **Decoupling for a certificate.** Since max(x, y) ≥ λx + (1 − λ)y for any λ ∈ [0, 1]:
  min over (RB, LT) of max(L_b + L_t, L_l + L_r) ≥ max over λ of [ min over RB of (λ·L_b + (1 − λ)·L_r^RB) + min over LT of (λ·L_t^LT + (1 − λ)·L_l) ].
  The two inner minimisations are separate 3-parameter problems (side, tilt, offset; type ±). The outer problem is 5-dimensional (m, k, t, a, β). This makes interval branch-and-bound plausible.
- **Hand route for tilted RB (sketch).**
  - RB type '+' (mirror): at its band start, b(1/c' − 1) + gap = b(u' − 1), which must beat the delay δ ≤ b·s' times T. This works when T ≤ (u' − 1)/s'.
  - RB type '−': use the band end instead.
  - Large T together with large τ: switch to L_l + L_r, where L_r ≥ y1 + b(1/c' − 1).
  - To be completed.
- **Interval branch-and-bound for S3' (`code/cert/s3_bnb*.py`).**
  - **Certified for t ≥ 0.3:** 213 boxes, with the partner grid 16 tilts × 4 offsets × 2 sides × 2 types and λ ∈ {0, 0.1, …, 1}. Plain floating point; no directed rounding yet.
  - **t ≥ 0.1 does not finish:** 200k–1.5M splits, and the queue keeps growing. At a sample point the bound has a margin of 0.004 even with coarse partner boxes, so the problem is LB-box overestimation near the tight set, where the true margin is about 0.0023·t.
  - Eliminating m (worst m = min(0.065, N/u)) did not fix it.
  - Next: either sharpen the bounds (monotonicity in x0, y0; centred forms) or extend the axis-partner hand proof to tilted partners in the small-t range.

### S3' with a tilted RB: partial hand proof
The axis-partner proof uses L_b only through the value x0 + k(1/c − 1) + (y0 + kc − max(y0 + ks, m))T.
- **RB type '+' (its gap is largest at its band start) [proved for t ≤ arctan(2 − √2) ≈ 0.53].**
  - At h = lo' = max(y0 + ks, y1 + bs'): the loss of K's gap versus the axis value is at most b·s'·T, and RB contributes b(1/c' − 1) + b(c' − s')tan τ = b(u' − 1).
  - b(u' − 1) ≥ b·s'·T is equivalent to tan t ≤ (c' + s' − 1)/s'. The right side decreases in τ from 1 to √2 − 1/√2·… = 0.586 at π/4.
  - So for t ≤ 0.53 the axis proof goes through unchanged. Together with the interval certificate for t ≥ 0.3, **RB type '+' is covered for all t.** (The certificate covers both types for t ≥ 0.3.)
- **RB type '−' (its gap is smallest at its band start): open for t < 0.3 when τ < t.**
  - E(h) is linear with slope tan τ − T. For τ ≥ t use hi', and the bound becomes b(u' − 1) against the shortfall of K's gap.
  - For τ < t use lo'. The loss is ≤ b·s'·T = O(bτt), and the axis proof has slack ≈ kt²/2 at the worst β (the crossover of cases II and III at β = ks/(1 + T)). That is enough when τ ≤ t/2·(k/b)-ish.
  - For t/2 ≲ τ < t, the plan is to also use L_r ≥ y1 + b(1/c' − 1) with y1 ≥ m − b·s' (needed for any loss). Not done.
- **LT tilted (affects L_l).** Same pattern by the diagonal reflection.
- **RB type '−', τ ≤ t ≤ 0.3 [numerical].** `s3_minus.py`, 3.56 million samples, LT axis (worst), C at its fit limit. max(L_b, L_l + y1 + b(1/c' − 1)) − m ≥ 0.0018·t. So the two-combination argument suffices here; hand proof pending.

**S3' overall status:**
- Axis partners: proved.
- RB type '+': proved, using the t ≥ 0.3 certificate.
- RB type '−', τ ≥ t: proved by the same b(u' − 1) argument at hi' — check whether the shortfall is covered (to verify).
- RB type '−', τ < t, t < 0.3: numerical, margin 0.0018·t.
- LT tilted: by reflection, same status.

### S3' with one tilted partner (RB of either type, LT axis): PROOF
- If y1 + bs' ≤ max(y0 + ks, m), L_b is at least the axis value, and the axis proof applies.
- Otherwise put D' = y1 + bs' − m > 0 and evaluate at RB's band start, where RB's gap is ≥ 0 for both types.
  - **(A)** L_b − m ≥ k(1/c − 1) + b(1/c' − 1) − D'T. This uses the fit a + βT ≤ ks.
  - **(B)** L_l + L_r − m ≥ y0 + D' − bs' + k(1/c − 1) + Vgap + b(1/c' − 1), with L_r ≥ y1 + b(1/c' − 1) and Vgap = (min(kc, kL − x0) − ks)T ≥ (min(kc, 1/2 − 2m) − ks)T.
  - Weighting (A) by 1/(1 + T) and (B) by T/(1 + T) cancels D'. The result is ≥ 0 iff
    **G = (min(kc, 1/2 − 2m) − ks)T + (k(1/c − 1) + b(1/c' − 1))(1 + 1/T) − bs' ≥ 0**.
  - **G check.** On a grid over all t, τ ∈ (0, π/4], m ≤ 0.065 and the k endpoints: G/t ≥ 0.302. G is decreasing in b and in m and concave in k, so the endpoints are the worst. The minimum sits at t = π/4, τ = 0.40; as t → 0, G/t → 1/2 − 3m.
  - Still to do: an interval version of this 2-D (t, τ) check. Easy.
- **So one tilted partner is closed, at either side by reflection (pending the 2-D cert).**
- **Both partners tilted: OPEN.** The RB argument wants weights (1/(1 + T), T/(1 + T)) on (A, B); the LT argument, by reflection, wants (T/(1 + T), 1/(1 + T)). These differ unless T = 1.
  - Numerically S3' still holds: `s3_joint.py`, min (… − m)/t = +0.0023.
  - Proof idea: use the axis slacks (the case-II/III crossover slack ≈ kt²/2) together with the 0.30t margin of G to absorb the mismatch, or show that one of D'_R, D'_L must be 0.

## S3' CLOSED (corner case, m ≤ 0.065) — summary of the proof
Statement: in the corner case (C in LB's corner region, at most its fit limit N/u), max(L_b + L_t, L_l + L_r) ≥ m. Hence total ≤ 2.

Write the proof for LB type '+'; type '−' follows by the diagonal reflection.
1. **LT's tilt never lowers the L_l bound [proved].** L_l uses the END of the common vertical band, where LB's vertical gap is largest for type '+'. A tilted LT ends its band earlier by kL(1 − c_L), which costs ≤ kL(1 − c_L)T. Its own term kL(1/c_L − 1) ≥ kL(1 − c_L)T covers that, and LT's gap is ≥ 0. So take LT axis with x2 = 0 and kL = 1/2 − m.
2. **Axis RB: three cases [proved].** β > ks; ks ≥ β ≥ k(1 − c)c/s; β small. These close through the identities and the 1-D interval check Q/t ≥ 0.0127 (`code/analytic/s3_Q_interval.py`).
3. **Tilted RB, either type [proved].** If RB's band starts after max(y0 + ks, m) by D' > 0, combine (A) L_b − m and (B) L_l + L_r − m with weights 1/(1 + T) and T/(1 + T). D' cancels, and the claim reduces to G(t, τ) ≥ 0. Certification:
   - 2-D interval check on t ∈ [0.01, π/4], τ ∈ [0, π/4] at the four (k, b) corners, m = 0.065: 892 boxes in total (`code/cert/G_cert.py`).
   - For t ≤ 0.01: G/t ≥ A + k(0.495 − s) − 0.50005·b ≥ 0.298, using (1 − c)/s ≥ s/2 and τ²/(2T) − τ ≥ −T/2.
4. **Dependencies:** the pair-loss formula (chord band lemma), band existence (band_cert), the size facts and the gate lemma; all recorded above.

**Caveats:**
- The interval checks use ordinary floating point without directed rounding. The margins are ≥ 0.01 relative, so outward rounding should be added before calling this fully rigorous.
- The earlier branch-and-bound for t ≥ 0.3 (`s3_bnb.py`) is no longer needed.

### Key reusable lemma (from S3'): partner tilt is harmless at the "end" side [proved]
- **Setting.** A pair bound for LB evaluated at the end of the common band where LB's gap is largest at that end. For type '+' this is the vertical pair; for type '−' the horizontal pair.
- **Lemma.** Tilting the partner by τ moves its band end inward by side·(1 − cos τ). The cost is ≤ side·(1 − cos τ)·T. The partner's own term side·(1/cos τ − 1) covers it, and the partner's own gap is ≥ 0. So the partner can be taken axis-parallel, keeping its offset.
- Only the partner whose band START matters (horizontal for type '+', vertical for type '−') needs the weighted (1/(1 + T), T/(1 + T)) argument and the G-type inequality.

### Plan for S1 / S2 (type '−' notch)
- For type '−' the horizontal pair uses the band end, so RB's tilt is harmless and RB can be taken axis-parallel.
- LT (chain partner) and RT enter through the chain, the triples, L_t and L_r. RT's tilt is the remaining issue in α(ii): it raises RT's band start by q·s_q above RT's bottom, and RT's own losses in L_r are ≈ q·s_q.
- Next: write α(ii) with RT tilted using a weighted combination and a G-type inequality. Then S1 (C overlapping LB's band, partner bands missing C's range).

### S2 (α(ii) with RT tilted) — proof [proved, modulo the double-notch case]
- **RB can be taken axis-parallel** by the end-side lemma: for type '−' the bottom pair uses the band end.
- **Right-pair loss with a tilted RT [proved].** Along RT's vertical band, its bottom rises by q(c_q − s_q)tan τ_q. RT's horizontal band start lies q·s_q above its lowest point. With g = (RT band start) − (RB band end), this gives
  L_r ≥ y1 + y3 + g + q[(c_q − s_q)T_q + 1/c_q − 1 − s_q] = y1 + y3 + g − q(1 − c_q).
- **Weighted combination.** Use T·(chain with L_r) + 1·(bottom + top), with L_t ≥ q(1/c_q − 1) ≥ T·q(1 − c_q):
  T(D − L_r) + (m − L_b − L_t) ≤ T·k(1 − c) − k(1 − c)/c − y0·T ≤ 0.
  Here g ≥ Y − RB end; that shortfall cancels against L_b's loss at h = RB's band end, and m − x0 ≤ (η + k(c − s))T.
  **So α(ii) holds for any RT tilt** (previously only axis RB/RT).
- **Still open: double notch.** C is notched by both LB and LT (both D > 0). Then L_r would be claimed twice, but L_t ≥ x2 + … must then be ≈ m and should pay. To write out.

### S1 (type '−' notch, C overlapping LB's band): clean proof for axis RB [proved]
Let J = [yc, min(yc + m, Y)]. J lies inside LB's band, since yc ≥ Y_s + (m − x0)/T ≥ Y_s.
- **If RB's band meets J:** take the horizontal line at such a height. It crosses C, LB's full chord and RB's full chord, so k + m + b ≤ 1. Then total ≤ 1 + (kL + q) ≤ 2.
- **Otherwise RB's band ends below yc** (its band starts at y1 ≤ m, below yc). For axis RB that means y1 + b < yc. Then:
  - chain: kL ≤ 1 − yc − m (LT above C in C's column; if LT misses the column, the column rule gives L_t ≥ m);
  - diagonal (Lemma P): q ≤ 1 − k;
  - so total = k + b + kL + q + m < k + yc + (1 − yc − m) + (1 − k) + m = 2.
  RT's position is never used.
- **Tilted RB: still open.** The band end is y1 + bc' < yc, so b < yc/c' and the plain estimate leaves an excess b(1 − c') − δ, with δ = yc − RB band end. The partial-chord triple through C gives total ≤ 2 + δ/(s'c') − b(1/c' − 1) − k(1/c − 1). Weighting does not close it alone (the residual is b(1 − c')(1/s' − 1)/c'). Next: add the bottom-pair or right-pair loss, which both contain b(1/c' − 1).
- **The double-notch remark for S2 still to write.**

### S1 with tilted RB: PROOF [proved]
Let δ = yc − (RB band end) > 0 with δ ≤ b·s'. (If δ > b·s', RB lies entirely below yc, so b < yc and the axis argument gives total < 2.)
- **(P)** chain + diagonal: total − 2 ≤ b − yc = b(1 − c') − y1 − δ.
- **(B)** bottom pair at h = RB's band end, which lies in LB's band. LB's gap there is x0 + (h − Ys)T ≥ x0 + ((m − x0)/T − δ)T. So L_b ≥ m + k(1/c − 1) + b(1/c' − 1) − δT, and total − 2 ≤ m − L_b ≤ δT − k(1/c − 1) − b(1/c' − 1).
- **Weights** T/(1 + T) on (P) and 1/(1 + T) on (B): δ cancels, and
  total − 2 ≤ [b(1 − c')(T − 1/c') − k(1/c − 1)]/(1 + T) < 0, since T ≤ 1 < 1/c'.
- `code/analytic/s1_tilted.py`: max of min(P, Tr, B) = −0.00097 over 479k samples; consistent.
**So S1 is closed, apart from the double notch.**

### Double notch (C notched by both LB and LT): numerical only
- If either square is type '+', its D > 0 forces its L ≥ m, so total ≤ 2 + m − L_b − L_t ≤ 2. Only (−, −) matters.
- In that case the chain is exactly k + kL + m − 1 = D_LB + D_LT, so it carries no information. Disjointness of LB and LT is the real constraint: the two steep edges near the wall close the channel above and below C.
- `code/analytic/double_notch.py`: 400,000 random (−, −) configurations with C at its lowest notch position, LB, LT and C pairwise disjoint. **No configuration had D_LB > 0 and D_LT > 0.** A proof is still needed (channel-closing argument).

### Status of the m ≤ 0.065 case
- S3' (corner): CLOSED.
- S1 (notch overlapping the band): CLOSED except the double notch.
- S2 (α): CLOSED except the double notch.
- Type '+' notch: closed earlier.
- **Remaining:** the double-notch impossibility, the C-tilted classification, and outward rounding in the interval checks. Then m ∈ (0.065, 0.0858) and m ≥ 0.0858.
- **CORRECTION: the double notch IS geometrically possible.** `double_notch_adv.py` (Nelder–Mead with an overlap penalty) found m = 0.0486, k = 0.455, kL = 0.507, t = 0.057, tL = 0.020, x0 = 0.024, x2 = 0.039 with min(D_LB, D_LT) = 0.0049 > 0. The earlier random search simply missed it.
- **But it closes through the bottom + top pairs [numerical].** `double_notch_L.py`, seeded local searches: max of m − [x0 + k(1/c − 1) + x2 + kL(1/c_L − 1)] = −0.005 < 0 under the double-notch constraints. That is a partner-free lower bound for L_b + L_t, so total ≤ 2 + m − L_b − L_t < 2.
  - Hand proof idea: D > 0 forces m − x0 < (k(1 − s) − y0)T and m − x2 < (kL(1 − s_L) − y2)T_L. The channel between the two steep edges, with LB and LT disjoint, should force kT + kL·T_L to be small compared with m. To write.

### Double notch (−, −): how it closes (outline; most steps proved)
- **(a) Chain [proved].** The chain bound is total ≤ 2 + (k + kL + m − 1) − L_r. So only k + kL + m > 1 matters.
- **Numerical check.** `double_notch_sample2.py`, a constructive sampler with 64 valid samples satisfying k + kL + m > 1: max of m − (x0 + x2 + k(1/c − 1) + kL(1/c_L − 1)) = −0.0107 < 0.
  Without the k + kL + m > 1 filter there are samples at +0.008, but the chain closes those.
- **(b) Channel lemma [proved].** Let B and B' be LB's top vertex and LT's bottom vertex.
  - If B is not above B': k(u − 1) + kL(u_L − 1) < m.
  - If B is above B': B_y − B'_y ≤ |B'_x − B_x|·tan(the other square's tilt), because the descending top-right edge of one square must clear the other's steep edge.
  So the tilts are small: k·t + kL·t_L ≲ m.
- **(c) A band reaching C's heights gives L ≥ m [proved].**
  - If the bottom common band contains a height ≥ yc, LB's left boundary there is ≥ m (C lies left of LB's top-left edge), so L_b ≥ m.
  - Likewise L_t ≥ m if the top band contains a height ≤ yc + m.
- **(d) Both bands miss, partners' band ends beyond C [proved].** If RB's band ends below yc and RT's band starts above yc + m:
  - (P) total ≤ 2 + b(1 − c') + q(1 − c_q) − δ_b − δ_q, using k + kL ≤ 1 (Lemma P).
  - (B) total ≤ 2 + δ_b·T − k(1/c − 1) − b(1/c' − 1) − q(1/c_q − 1).
  - With weights T and 1: b(1 − c')(T − 1/c') + q(1 − c_q)(T − 1/c_q) − Tδ_q − k(1/c − 1) < 0.
- **(e) Still open:** LB's own band ends below C (α inside the double notch) while RB's band reaches yc. The B-bound then needs η·T ≤ k(1/c − 1), which needs η small. In the single notch D_LB > 0 gave η < k(1 − c), but in the double notch only η < k·s is known. Plan: use the channel lemma (b) to bound the tilts, plus LB's gap at the band end (≈ k·t), which together with x2's bound should give L_b + L_t ≥ m.
- **(e) α inside the double notch [sketch plus numerical check].**
  - Use the B-bound: total ≤ 2 + ηT − k(1/c − 1) − L_t, with L_t ≥ x2 + kL(1/c_L − 1).
  - Facts: η < ks (LB's top is above yc); x2 ≥ m − kL·s_L (C lies left of B'); and the channel lemma bounds kL·s_L ≲ m − k(u − 1) + small terms. Together these give x2 ≳ k(u − 1), and ηT − k(1/c − 1) < k(1 − c) ≤ k(u − 1) when the channel's cross term is ≤ k(2c + s − 2).
  - Numerical: 29 α-in-double-notch configurations from the constructive sampler (6M trials). The max of ηT − k(1/c − 1) − [x2 + kL(1/c_L − 1)] was −0.0069 < 0.
  - Still to do: exact constant tracking for the cross term.

## Status after this round (m ≤ 0.065 case)
- **S3' (corner): CLOSED.** Hand proof plus 1-D/2-D interval checks.
- **S2 (α): CLOSED for the single notch.**
- **S1 (notch overlapping the band): CLOSED for the single notch,** with tilted RB too.
- **Double notch:** cases (a)–(d) proved; (e) is a sketch plus numerical check (29 samples).
- **Not yet done:**
  - C-tilted classification;
  - outward rounding in the interval checks;
  - constants in (e) and in the channel lemma;
  - m ∈ (0.065, 0.0858);
  - m ≥ 0.0858.

### Outward rounding done (mpmath.iv, 80-bit intervals) [rigorous computer checks]
- `code/cert/G_cert_iv.py`: G(t, τ) > 0 on [0.01, π/4] × [0, π/4], all four (k, b) corners. 892 boxes, every box re-checked in interval arithmetic. The float π/4 lies below the true π/4, so the sliver between them is checked separately.
- `code/cert/Q_cert_iv.py`: Q(t) > 0 on [0.001, π/4]. 219 boxes. The small-t expansion bound is 0.0869 > 0.
- `code/cert/band_cert_iv.py`: band-failure area ≥ m + 3m²/4 for m = 0.065, on a 200 × 2000 grid of cells. Margin +1.2e-4 (rigorous lower bound; arccos lowered by a relative 1e-12 for safety).
- `code/cert/notch_iv.py`:
  - notch Case B, F(t) > 0: 3 boxes, plus the exact small-T bound 0.115 > 0;
  - corner Case B, H(t) ≥ 0: 13 boxes.
So every interval check used in the m ≤ 0.065 argument is now outward-rounded.

### (e) reduced to a 4-variable linear statement per (t, t_L)
- **Reduction [proved].** In the B-bound, L_t ≥ x2 + kL(1/c_L − 1), x2 ≥ m − kL·s_L (LT's notch fit) and η < ks, so ηT < k·s²/c. The case is then closed by
  **(★) kL·s_L − kL(1/c_L − 1) + k(1 − c) ≤ m.**
- **Channel lemma, sharp form [proved].** Let B and B' be LB's top vertex and LT's bottom vertex. With y0, y2 ≥ 0 dropped:
  - if B_y ≤ B'_y: k(u − 1) + kL(u_L − 1) < m;
  - if B_x ≤ B'_x: B_y − B'_y ≤ (B'_x − B_x)T;
  - if B'_x < B_x: B_y − B'_y ≤ (B_x − B'_x)T_L.
  The last two hold because LB's top-right edge (slope −T), or LT's bottom-right edge (slope +T_L), must clear the other vertex.
- **(★) when B_y ≤ B'_y [proved].** (★)LHS ≤ kL(u_L − 1) + k(1 − c) < m − k(s − 2(1 − c)) ≤ m, since s ≥ 2(1 − c) on [0, π/4].
- **(★) in the other two sub-cases [numerical].** `e_case.py` (1,611 samples): max −0.00088. `e_case2.py` (1,584 samples): max −0.00135.
  - For fixed (t, t_L) the statement is linear in (k, kL, m, d = x2 − x0), with box constraints. A rigorous proof could use a Farkas certificate per (t, t_L) box, with interval coefficients.
  - The plain chain of inequalities loses too much at large t_L, so the channel constraint must be kept in the LP.

## (★) closed in all three sub-cases (double notch, case (e))

- Sub-case B_y ≤ B'_y: hand proof (earlier section).
- Sub-case 1 (B_x ≤ B'_x): code/cert/star_farkas.py. The (t, tL) square [0, π/4]² is split into 77 boxes.
  7 boxes near the origin use the explicit bound m + kl·sL ≤ k·c(1 − T) (interval checked);
  the other 32 leaf boxes each carry a Farkas certificate (LP multipliers at the box centre),
  verified over the whole box with mpmath.iv (80-bit, outward rounding), z = (k, kl, m, d) ranging over its box.
  Result: 0 boxes left open.
- Sub-case 2 (B'_x < B_x): analytic, no computer needed.
  Add the channel inequality
    k(c + s − 1 − s·TL) + kl(cL + sL − 1 + sL·TL) − m + d·TL ≤ 0
  to the negation of (★)
    −k(1 − c) − kl(sL − 1/cL + 1) + m < 0
  and to TL times (−d − kl·sL ≤ 0) (the partner's band starts inside the channel).
  Everything in m and d cancels and what is left is
    k[s(1 − TL) − 2(1 − c)] + kl(1 − cL)²/cL < 0
  [CORRECTED in review, 2026-12-23: the earlier text dropped −2k(1 − c) and wrote k·s(1 − TL); the corrected leftover
  is not sign-definite (−0.0051 at k = 0.5858, kl = 0.4142, t = 0.4, tL = 0.6)]. It is impossible only when
  TL ≤ 1 − 2 tan(t/2); the rest of sub-case 2 is certified by star_farkas_sub2.py (99 boxes, 0 open). (At t = tL = 0, (★) reads −m ≤ 0 directly.)
  The box search had stalled on this sub-case near t = 0; the LP multipliers there
  (≈ 1/2, 1/2, tL/2 on channel, negation, band start) pointed to this exact combination.

So case (e) is closed, and with (a)–(d) the double notch (−,−) is closed for m ≤ 0.065,
with C axis-parallel. Still open: C tilted, 0.065 ≤ m < 0.0858, m ≥ 0.0858.

## C tilted: a cleaner failure criterion and the classification (2026-12-23)

**Criterion G4' (replaces the separating-normal form of Lemma R) [proved].**
The Corner Lemma only needs: for each big square K with corner q, the axis square S_q of side side(K) at q is
interior-disjoint from C (the four S_q are pairwise disjoint by Lemma P). Lemma R's separating normal is one way
to get this, but not the only one. So G4 fails for K = LB only if C meets the open square (0, k)².

**Where (0, k)² \ K lies [proved].** The point (k, k) is in K for both orientation types
(check: the four edge inequalities reduce to c(1 − c) ≤ s, s − c(1 − c) ≥ 0.586 s, and x0, y0 ≤ m ≤ 0.255 s-type
bounds; `code/tiltC/gq_check.py` confirms on 200,000 samples). Since (0, k)² is the convex hull of (0,0), (k,0),
(0,k), (k,k), it lies inside K's top-right half-plane, and every point of (0, k)² \ K is beyond the lower-left,
top-left or lower-right edge line of K.

**Classification by the separating-axis theorem (C of any tilt φ).** C and K are separated by an edge normal of K or of C.
1. **C beyond K's lower-left edge.** C lies in the corner triangle with legs P, Q, so m ≤ PQ/(P + Q) = N/u
   (the largest square of any tilt in a right triangle sits on the legs). S3' uses only this fit bound,
   so S3' applies unchanged. [proved]
2. **C beyond K's top-right edge.** Then C misses (0, k)². G4' holds. [proved]
3. **C beyond the top-left or lower-right edge (notch).** The axis-C arguments S1, S2, (★) and the double notch
   use C's row and column (chords of length m over a width m). For tilted C the full-chord band is only m|c_φ − s_φ|
   wide, with chord m/max(c_φ, s_φ). **These arguments must be re-checked for tilted C.** [open]
4. **Only an edge normal of C separates: C faces a vertex V of K** (C crosses both edge lines at V).
   - **V = top vertex (type '+').** C would need a point beyond the top-left line below height k and a point
     right of Tp. Their horizontal distance is ≥ (Tp_y − k)/T ≥ k(c + s − 1)/T ≥ 0.414k ≥ 0.18 > m√2.
     Impossible. [proved]
   - **V = left vertex Lf, separating normal at angle α ∈ [0, t].** C lies in the right triangle cut off by the
     line through Lf with that normal. Its fit bound F(α) = (x0 cos α + Lf_y sin α)/(cos α + sin α) is increasing
     in α (derivative ∝ Lf_y − x0 > 0), so m ≤ F(α) ≤ F(t) = N/u. S3' applies. [proved]
   - **V = Lf, α ∈ (t − π/2, 0): C sits in the notch and dips its bottom vertex into the left wall strip below Lf.**
     Open. Findings so far:
     - x0 ≥ m·cos φ + δ·tan φ, where δ is the dip below Lf_y.
     - Using C's bottom vertex for the bottom pair and C's TOP vertex for the chain (a "split chain" with C's full
       height m(c_φ + s_φ)), the C-side terms combine exactly:
       c²(1 − c) − s(1 − c) − s²(c − s) = −c(1 − c)(1 − s) ≤ 0 (φ-terms), and T_φ(1 − c_t) ≤ c_t s_t/(1 + c_t) (t-terms).
     - What is missing is the LT side: the chain line at C's top vertex can be as close as m·sin φ to the wall,
       where LT's chord may be partial. This is the same kind of trade-off as in S1/S2.
   - **V = bottom vertex B, V = right vertex R.** Mirror images (diagonal reflection, which swaps the types)
     of the Lf and Tp cases. The Tp-width bound must be re-checked for type '−'.

**Consequence.** Tilted C reduces to: (i) re-checking S1, S2, (★), the double notch with C's narrow bands, and
(ii) the straddle case V = Lf, α < 0 (and its mirror). Both are of the same chain-versus-pair-loss type as before.

### Vertex Lemma and the (+, +) notch with C of any tilt [proved, modulo one pair-loss lemma below]

**Vertex Lemma [proved].** Let C be a square of side m, any tilt, inside x ≥ 0. For all slopes σ, σ' ≥ 0,
  max over C of (y + σ'x) − min over C of (y − σx) ≥ m(1 + max(σ, σ')).
Proof (σ ≥ σ'; the other case is the reflection y ↦ −y). Put C's bottom vertex P0, rightmost P1, top P2,
leftmost P3 at x = C_l ≥ 0; with c, s = cos φ, sin φ: x(P0) = C_l + ms, x(P1) = C_l + m(c + s), y(P2) − y(P0) = m(c + s),
y(P1) − y(P0) = ms. Drop σ'x ≥ 0.
- Top P2 with bottom P0 gives ≥ m(s + c) + σms, enough if s + c − 1 ≥ σ(1 − s).
- Top P2 with bottom P1 gives ≥ mc + σm(s + c), enough if σ(s + c − 1) ≥ 1 − c.
- If the first fails, σ > (s + c − 1)/(1 − s), and then σ(s + c − 1) > (s + c − 1)²/(1 − s) = 2(1 − c) ≥ 1 − c,
  using the identity **(s + c − 1)² = 2(1 − c)(1 − s)** (from a² + b² = 2a + 2b − 1 for a = 1 − c, b = 1 − s).
Equality only for axis C with C_l = 0. `code/tiltC/pp_vertex2.py` confirms on a grid (min margin 0).

**Line form of the notch bounds [proved].** Let ℓ_b be any line separating C from LB with C above it, slope σ ≥ T,
passing above or through LB's left vertex Lf (this covers C beyond the top-left edge, σ = T, and C straddling Lf
with C's own edge as separator, σ = cot φ > T). Write D'(ξ) = y0 + k − ℓ_b(ξ). If LB is type '+' and
  (P+)  L_b − x0 ≥ k(1 − c)/T,
then D'(ξ) ≤ k(1 − c) − (ξ − x0)σ ≤ (L_b − ξ)σ for every ξ. The same holds for LT (mirror) with a line ℓ_t above C.

**Two bounds and their combination.**
- (I) Bottom and top pairs plus C: total − 2 ≤ m − L_b − L_t.
- (II) Split chain (C's bottom at ξ_b, C's top at ξ_t, any ξ_b, ξ_t) plus the right pair:
  k + kL + H ≤ 1 + D'_LB(ξ_b) + D'_LT(ξ_t), with H = C_top(ξ_t) − C_bot(ξ_b), so total − 2 ≤ m − H + D'_LB + D'_LT.
- Weights M/(1 + M) on (I) and 1/(1 + M) on (II), M = max(σ, σ'), remove L_b and L_t and leave
  total − 2 ≤ [m(1 + M) − (C_top(ξ_t) + σ'ξ_t) + (C_bot(ξ_b) − σξ_b)]/(1 + M) ≤ 0 by the Vertex Lemma.
- C's separation from LT by LT's other edge (C in LT's top-left corner triangle) is S3' for LT. Separation at LT's
  bottom vertex with a line of slope between −T_L and 0 also satisfies D'_LT ≤ (L_t − ξ)σ'
  (this reduces to σ'·c(s + c − 1)/s ≤ s + c − 1, i.e. σ' ≤ T_L).

**So the notch with LB and LT both type '+' is closed for C of any tilt**, single or double notch, straddles at
the left vertices included, given (P+) for both squares. This also re-proves the axis (+, +) case.

**(P+) for every partner type [numerical, hand proof pending].** Case A (identity) covers a band starting at
LB's own start. With a delayed start by a partner of type '−': `code/tiltC/plus_lemma_check.py` (4 million samples)
and `plus_lemma_adv.py` (Nelder–Mead, 400 starts per type) give min of (L_b − x0) − k(1 − c)/T ≥ +2e-5, tending to 0
only as t → 0. To finish: the max of the two band endpoints, with d ≤ m + bs' − ks for the delay; a 2-D interval
check in (t, τ) with monotone worst cases for k, b, m.

**(P+) CERTIFIED [interval, outward rounding] (`code/cert/plus_cert_iv.py`).** For LB type '+', any partner RB,
m ≤ 0.065: L_b − x0 ≥ k(1 − c)/T.
- No delay (band starts at LB's own start): Case A identity, slack k(1 − c)(1 − s)/s.
- Delayed start: with e_min = max(0, kc − m − bs') (from y1 ≤ m, y0 ≥ 0),
  RB '+': L_b − x0 ≥ k(1/c − 1) + b(u' − 1) + e_min·T;
  RB '−': L_b − x0 ≥ k(1/c − 1) + b(1/c' − 1) + e_min·T (value at the band start; for τ > t also the band-end forms).
  m only enters through e_min, so m = 0.065 is the worst case. Boxes in (t, τ, k, b) with t ∈ [0.01, π/4]:
  RB '−' 204,788 leaves, RB '+' 47,439 leaves, none left open.
- t < 0.01 by hand: k(1 − c)/T = kcs/(1 + c) ≤ kt/2 ≤ 0.2825t. If kc − m − bs' ≥ 0.2825 the e_min·T term suffices.
  Otherwise s' ≥ 0.155, so b(1/c' − 1) ≥ 0.435·0.0121 = 0.0053 ≥ 0.2825·0.01. (For RB '+', u' − 1 ≥ 1/c' − 1.)
**So the (+, +) notch with C of any tilt is closed** (subject only to the separation sub-cases listed above,
which reduce to S3' or to the same line bounds).

### Type '−' LB with C of any tilt: the same two-bound scheme, with the band-end shortfall [proof outline]
Notation: Y = y0 + kc (LB's horizontal band end), Δ_b = Y − hi ≥ 0 where hi = common band end with RB,
σ ≥ cot t the slope of the line ℓ_b separating C from LB (σ = cot t when C is beyond LB's steep top-left edge).
- **(P−') [proved].** At hi, L_b − x0 ≥ k(u − 1) − Δ_b·T + E_R with E_R = b(1/c' − 1) + (RB's gap at hi) ≥ 0.
  With the identity k(u − 1) ≥ k(1 − s)T this gives, for every ξ,
  D'_LB(ξ) ≤ k(1 − s) − (ξ − x0)σ ≤ (L_b − ξ)σ + (Δ_b T − E_R)σ.
- **(a) Δ_b = 0 (RB's band reaches Y).** Exactly as in (+, +): (I) and (II) with weights σ/(1 + σ), 1/(1 + σ),
  then the Vertex Lemma. No triple through C is needed.
- **(b) RT's horizontal band contains Y.** Pair LB with RT on y = Y: L_{LB,RT} − x0 ≥ k(u − 1), and Lemma P for the
  other diagonal gives (I_RT) total − 2 ≤ m − L_{LB,RT}. With LT not gaining (D'_LT ≤ 0 at the chosen ξ_t),
  (I_RT) and (II) with the same weights and the Vertex Lemma (σ' = 0) close it.
- **(c) Y strictly between RB's band end and RT's band start (old α(ii)).** The gap g between the two bands is > Δ_b,
  and (from S2) L_r ≥ y1 + y3 + g − q(1 − c_q), L_t ≥ q(1/c_q − 1). In (II) the term −L_r cancels Δ_b when σ = cot t:
  (II') total − 2 ≤ m − H + (L_b − ξ_b)σ + q(1 − c_q) − E_R·σ.
  Weights σ/(1 + σ) on (I), 1/(1 + σ) on (II'): L_b cancels, the q-terms give q[(1 − c_q) − σ(1/c_q − 1)] ≤ 0
  (σ ≥ 1), and the rest is ≤ 0 by the Vertex Lemma.
  Caveat: this needs σ = cot t at the bottom vertex used by the Vertex Lemma; with a steeper straddle line the excess
  Δ_b·Tσ is larger than what −L_r pays. For a straddle at Lf, the rightmost vertex of C lies at x ≥ x0, where LB's own
  edge line (σ = cot t) bounds C from below, so the Vertex Lemma option using that vertex is fine; the other option
  (bottom vertex, needed for chiralities near φ = π/2) must be checked.
  Second caveat: S2's L_r formula was derived with RB axis-parallel; tilted RB in L_r needs a line of proof.
- **Still open in this scheme:** case (e), Y above the bands of both right squares; LT gaining (double notch with
  LT of type '−'); the straddle details above.
- Remark: for axis C the scheme gives total − 2 ≤ −aσ/(1 + σ), so it also replaces the axis proofs of S1, α(i), α(ii)
  without the triple through C.

### Straightening C in a wall triangle, and the (−, −) double notch with C of any tilt (2026-12-23)
**Wall-triangle lemma [proved, given one classical fact].** Let Δ be a triangle with a side on the wall x = 0 and
wall angles θ_b, θ_t (the angles between the wall and the two other sides). If θ_b + θ_t ≤ arctan 2 ≈ 1.107,
the largest square of any rotation in Δ is the axis square on the wall side, of side a/(1 + cot θ_b + cot θ_t).
- Classical fact used: a largest square in a triangle has a side on a side of the triangle.
- A square on the side b next to the wall angle θ_b has side ≤ b/(1 + cot θ_b) (its far edge, at height x above b,
  must stay right of the wall). With b = a sin θ_t / sin(θ_b + θ_t), comparing with the axis square reduces to
  cos(θ_b + θ_t) + cos θ_t ≥ sin(θ_b + θ_t), which holds since cos θ_t ≥ cos(θ_b + θ_t) and tan(θ_b + θ_t) ≤ 2.
  Same for the other side.
- Checks: `code/tiltC/tri_formula.py` (formula, grid), `tri_region.py` (LP over 91 rotations, 30 × 30 angles):
  the axis square is optimal roughly for θ_b + θ_t ≤ 1.27 and loses beyond, e.g. by 6% at θ_b = θ_t = π/4.

**Use.** If C lies between the wall and two separating lines (from LB below, LT above) forming such a triangle,
an axis square C' of side m fits in the same triangle at the wall. C' avoids LB and LT (other side of their lines)
and RB, RT (x ≤ m). So the configuration with C' is a valid packing with the same total, and the axis-C proof applies.

**(−, −) double notch, C of any tilt [proved].** The separating lines are LB's and LT's steep left sides, or steeper
lines through their left vertices (straddles), so θ_b ≤ t and θ_t ≤ t_L.
- If k + kL + m ≤ 1, total ≤ 2 + (k + kL + m − 1) − L_r ≤ 2 (no geometry of C needed).
- Otherwise the channel lemma (which uses only LB, LT and k + kL + m > 1) forces t + t_L < 1:
  `code/cert/dn_tilt_cert.py`, interval boxes over (t, t_L, k, kL) with t + t_L ≥ 1, k + kL ≥ 0.935, m = 0.065:
  all three channel cases are impossible; 51 boxes, none open.
- So θ_b + θ_t < 1 < arctan 2, and the wall-triangle lemma straightens C.
- Detail to write out: the triangle may stick out below y = 0 or above y = 1; the axis square is placed at the apex
  height, which lies between LB's top and LT's bottom, so it stays inside the unit square.

**Where the C-tilted case stands.**
- G4' holds: Corner Lemma. Corner side of any square: fit bound, S3'. Top-vertex facing: impossible.
- (+, +) notches: Vertex Lemma with (P+) (certified). (−, −) double notch: straightening.
- Open: mixed types (one '+' line, one '−' line), and LB '−' single notch in cases (b) with LT gaining, (e), and the
  two caveats of case (c) (straddle slope, tilted RB in L_r). For many of these the straightening lemma may also apply
  when the angles allow; otherwise the Vertex-Lemma scheme.

### Mixed types (LB '−', LT '+') with C tilted: where the schemes stop [analysis]
- Straightening works when θ_b + θ_t ≤ arctan 2, i.e. roughly t_L ≥ t + 0.46 (θ_b ≤ t, θ_t ≤ π/2 − t_L).
- Vertex scheme works in case (a) (RB's band reaches Y), using (P−') for LB and (P+) for LT.
- **Case (b) with LT gaining is not covered**: (I_RT) pairs RT with LB, so no bound carries L_t except (I), and the
  three-bound combination needs H + σξ_b + σ'ξ_t ≥ m(1 + σ + σ'), which the Vertex Lemma does not give (the diamond at
  σ = σ' = 1 has 2.83m < 3m).
- In this double notch, disjointness of LB's top vertex and LT's bottom-left edge gives
  k(u − 1) < m(1 + T_L) + kL(1 − c_L) + x2·T_L, so t is small unless t_L is large.
- Next: an adversarial numerical model with exact geometry (all five squares, SAT disjointness) and the bound list
  (I), (I_RT), (II) at C's vertices, (III) left + right, Lemma P, triples through C, to find which bounds close it.

### Mixed (LB '−', LT '+'), case (b): CLOSED [hand reduction + analytic + interval check]
Setting: RT's horizontal band contains Y = y0 + kc, RB's band ends below Y, LT of type '+' may gain.
- Bounds: (I) total − 2 ≤ m − L_t (L_b ≥ 0 dropped); (I_RT)+(II) with weights σ/(1 + σ), 1/(1 + σ), σ = cot t.
  The true pair loss L_{LB,RT} ≥ x0 + k(u − 1) leaves an extra k[(u − 1)σ − (1 − s)] = k(1 − c)(1 − s)/s
  (identity c(c + s − 1) − s(1 − s) = (1 − c)(1 − s)).
- On LT's side choose ξ_t = max(L_t, x of C's top vertex) on C's top boundary; there D'_LT ≤ (L_t − ξ_t)σ' ≤ 0 by (P+)
  for LT. If L_t ≥ C's rightmost x, (I) alone gives total − 2 < m − m(c_φ + s_φ) ≤ 0.
- In units m = 1 with C at the wall (worst), vertices (s, 0), (c + s, s), (c, c + s), (0, c) for tilt φ, the statement
  becomes min(W, B_max) < 0 with E = κ(1 − cos t)(1 − sin t)/sin t, κ = k/m ≥ 0.435/0.065:
  - case tan φ < σ: (1 + σ)B_top = σ(1 − c − s) + (1 − c) − E, (1 + σ)B_max = σ(1 − c − s) + 1 − E;
  - case tan φ ≥ σ: (1 + σ)B_top = σ(1 − s) + 1 − c − s − E, (1 + σ)B_max = σ(1 − s) + 1 − s − E;
  - sign(W) = sign(c·tan(φ/2) + (1 + σ)B_top) (the two bounds are weighted to cancel L_t along C's top edge).
- **t ≤ 0.5, analytic.** Case tan φ < σ with φ ≤ π/4: W-numerator ≤ τ(1 + 2τ − σ) < 0 (τ = tan(φ/2) ≤ 0.414, σ > 1.83).
  Case tan φ < σ with φ > π/4 (ψ = π/2 − φ > t): B_max ≤ tan(t/2)[sin t + 1 − κ(1 − sin t)] < 0.
  Case tan φ ≥ σ (ψ ≤ t): B_max ≤ tan(t/2)[sin t + cos t − κ(1 − sin t)] < 0.
- **t ∈ [0.01, π/4], interval check** `code/cert/caseb_cert_iv.py`: 757 boxes, none open (also run down to t = 1e-4:
  55,923 boxes, none open).
- Mirror (LB '+', LT '−') follows by y ↦ 1 − y.

### Case (e) for LB '−' (Y above RB's band, RT's band entirely below Y): CLOSED [hand]
RT's band end 1 − y3 − q·s_q < Y ≤ m + (1/2 + m)c forces s_q > 0.54, i.e. τ_q > 0.57. The bands of LB and RT overlap
(RT's band end ≥ 0.535 − m > 0.464 ≥ LB's band start), so (I_RT) applies with L_{LB,RT} ≥ q(1/c_q − 1) ≥ 0.435·0.188 > m.

### Cases (a), (c) for LB '−' with LT '+' gaining
Weights M/(1 + M) on (I), 1/(1 + M) on (II'), M = max(σ, σ'): L_b and L_t cancel, the q-terms are ≤ 0 since
M ≥ 1, and the Vertex Lemma with (σ, σ') finishes. So the LT side is harmless in (a) and (c).

**Remaining details for the LB '−' notch with C tilted:** (c1) straddle lines through Lf steeper than LB's side in
case (c) (and in (b): the certificate fixes σ = cot t); (c2) tilted RB in S2's L_r formula; LT separated from C by a
line through LT's bottom vertex (D'_LT ≤ 0 check).

### Last details of the tilted-C case (m ≤ 0.065)
- **(c1) straddle lines through Lf for LB '−' [proved].** For a line of slope σ_s ≥ cot t through Lf,
  D'(ξ) ≤ k(1 − s) + (x0 − ξ)σ_s ≤ (L_b − ξ)σ_s + Δ_b − E_R·cot t (using (L_b − x0)cot t ≤ (L_b − x0)σ_s).
  The shortfall keeps coefficient 1, so −L_r still pays it in case (c). In case (b) the reduced inequality is
  decreasing in σ (both branches: derivative −(c_φ + s_φ − 1) − κ(u_t − 1) ≤ 0, resp. (1 − s_φ) − κ(u_t − 1) ≤ 0
  since 1 − cos t ≤ sin t + cos t − 1 ≤ κ(u_t − 1) on [0, π/4]), so σ = cot t is the worst case.
- **(c2) tilted RB in L_r [proved].** On a common vertical line, L_r = RT_bot(line) − b + q(1/c_q − 1) + (1 − RT_top(line))
  exactly (RB's own chord b/c' and bottom gap cancel against its top). With S2's RT bookkeeping this gives
  L_r ≥ Δ_b + y1 − b(1 − c') − q(1 − c_q). The extra b(1 − c') is paid by the term −E_R·cot t ≤ −b(1/c' − 1) in (II').
- **Straightening without the classical fact [numerical].** The direct form needed is
  max_v(y + σ_t x) − min_v(y − σ_b x) ≥ 1 + σ_b + σ_t (unit square, any tilt, x ≥ 0) for wall angles with
  θ_b + θ_t < 1. `code/tiltC/strong_vertex.py`: it holds for every angle sum below 1.1376 (grid). Hand proof for
  σ_b, σ_t ≥ 5; the interval version (`code/cert/strong_vertex_iv.py`) is slow near θ → 0 and is not finished.
  The classical fact (a largest square in a triangle has a side on a side of the triangle) gives it anyway.
- **Minor, to write out:** LT separated from C by a line through LT's bottom vertex (D'_LT ≤ 0 at the chosen ξ_t);
  the triangle sticking out of the unit square in the straightening step.

**Status: the tilted-C case for m ≤ 0.065 is closed up to these minor write-ups.** Together with the axis-C cases
(S3', S1, S2, double notch, (★)), the Corner Lemma and the reductions, this settles total ≤ 2 whenever the smallest
side m ≤ 0.065. Open: 0.065 < m < 0.0858 (band can fail), and m ≥ 0.0858 (no label lemma).

## Extending the argument to 0.065 < m < 0.0858 (2026-12-23)
Re-runs of every interval check with m = 0.0858, sides in [0.4142, 0.5858] (files `code/cert/*_m0858.py`):
- G (S3' tilted RB): ALL OK, 1,078 boxes. Small-t hand bound at m = 0.0858: 0.3284 + 0.4142·0.485 − 0.50005·0.5858 ≈ 0.236 > 0.
- Case (b) reduced inequality: 1,067 boxes for t ≥ 0.01; the analytic part for t ≤ 0.5 needs κ(1 − sin t) > 1 + sin t,
  true with κ = 0.4142/0.0858 = 4.83.
- Double-notch tilt bound t + t_L < 1: 373 boxes.
- (★) sub-case 1: 133 boxes (sub-case 2 is analytic and does not depend on m).
- **Q (S3' axis-partner case) FAILS at m = 0.0858 for t > 0.136.** Fix: in that case also L_b − m = k(u − 1) − a
  (since β < k(1 − c)c/s ≤ ks, the band starts at LB's own start), and L_l − m ≥ Q + aT. Weights T and 1 remove a:
  **Q2(t) = Q(t) + T·k(u − 1) > 0** suffices. Q2 is linear in k and decreasing in m; `code/cert/Q2_cert_iv.py`
  certifies it at m = 0.0858 for k = 0.4142 (77 boxes) and k = 0.5858 (245 boxes), small-t bound 0.0349 > 0.
- (P+) at m = 0.0858: adversarial search min +1.8e-5 (→ 0 only as t → 0); interval run started from t = 0.002
  (small-t hand bound then needs t < 0.002: 0.2929·0.002 < 0.4142·(1/cos 0.0606 − 1)). Result pending.
- notch_iv's H (old corner Case B) fails near t = π/4 at m = 0.0858, but it is superseded by S3'. F (old notch Case B)
  is superseded by (P+).
- **Case (e) needs a sharper count for larger m [proved]:** Lemma P for LB–RT gives k + q ≤ 1, and Y > RT's band end
  gives kc + q·s_q > 1 − 2m, so q(1 − s_q) < 2m, s_q > 1 − 2m/(1/2 − m) ≥ 0.5857, τ_q > 0.6258, and
  q(1/c_q − 1) ≥ 0.4142·0.2338 = 0.0968 > m.
- **Band failure (new for m > 0.0652).** If the bottom band fails (b s' + m > kc or the mirror), the other pairings
  still close: `code/midm/fail_pairs.py`, 3 million formula-level samples (64 with a failing bottom band, under the
  size and corner-area constraints): max of m − (best available loss among left+right, both diagonals, single pairs
  with Lemma P for the rest) = −0.197. Under failure, k(1/c − 1) + b(1/c' − 1) ≥ m + 0.036 (grid over m, k, b, t).
  Hand proof still to write: which pairing has its bands.

### Wall-pair lemma: the common chord band always exists for m < m* = 3/2 − √2 ≈ 0.08579 [proved]
The "band failure" found above came from formula-level samples (no exact non-overlap). It cannot happen geometrically.

**Lemma.** Let m < m* = 3/2 − √2 (the label-lemma threshold: (1/2 + m)√2 < 1 − 2m). Let X (side k, tilt t) and Y (side k_l,
tilt t_l), tilts in [0, π/4], be disjoint squares in [0,1]², sides in [1/2 − m, 1/2 + m], with X's bounding box within m of
the bottom-left corner (offsets x0, y0 ≤ m) and Y's within m of the top-left corner (x2, y2 ≤ m). Then their vertical
full-chord ranges I_X = [x0 + ks, x0 + kc] and I_Y = [x2 + k_l s_l, x2 + k_l c_l] intersect.
By rotation and reflection the same holds for every wall pair (bottom, top, left, right), so all four pair bands exist.

*Proof.* By the reflection y ↦ 1 − y (which swaps the roles of X and Y) it suffices to exclude
(V1) x0 + ks > ξ := x2 + k_l c_l, the right end of I_Y. Put d = ξ − x0 ≥ k_l c_l − m =: A > 0, so ks > d ≥ A.
1. *X is present on the column x = ξ, and its part there is left of its band.* ξ ≥ k_l c_l ≥ (1/2 − m)/√2 > m ≥ x0, and
   ξ < x0 + ks ≤ both the bottom- and the top-vertex abscissae of X. So on this column X's lower boundary is on its
   lower-left edge (height ≤ the left vertex's, ≤ y0 + kc ≤ m + kc), and its upper boundary is on its upper-left edge.
2. *Y's chord on this column is full (length k_l/c_l) and lies above X's.* If it were below, its top would be at least
   (1 − y2 − k_l u_l) + k_l/c_l = 1 − y2 − k_l s_l(c_l − s_l)/c_l ≥ 1 − m − 0.2258 k_l, and it would have to be at most
   X's lower boundary ≤ m + kc. That needs 1 − 2m ≤ 0.5858·(1 + 0.2258) = 0.718, false since 1 − 2m > 0.828.
   (max of s(c − s)/c on [0, π/4] is 0.22571 at t = 0.4257.)
3. Hence 1 ≥ X_top(ξ) + k_l/c_l. Type '+': X_top(ξ) = y0 + kc + d·tan t > d cot t + d tan t = d/(sc) ≥ 2d
   (using kc = ks·cot t > d cot t). Type '−': X_top(ξ) = y0 + ks + d·cot t > d + d = 2d (cot t ≥ 1).
   So 1 > 2A + k_l/c_l = k_l(2c_l + 1/c_l) − 2m ≥ 2√2·k_l − 2m ≥ √2 − (2√2 + 2)m (AM-GM, k_l ≥ 1/2 − m),
   i.e. m > (√2 − 1)²/2 = 3/2 − √2 = m*. Contradiction. ∎
Consequences:
- The band-failure branch for 0.065 < m < m* is empty; no alternative pairing is needed (fail_pairs.py, fail_targeted*.py
  are superseded).
- For m ≤ 0.065 this also replaces Step 4 (area bound + band_cert.py) and the gate/circularity discussion: the common
  band now comes from pure geometry.
- Exact-geometry check `code/midm/wall_pair.py` (separating-axis non-overlap, 4M samples, m ≤ 0.0858): no failure,
  minimum overlap 0.196; heavy-tilt variant `wall_pair_heavy.py`: no failure.

### Hand constants re-checked for m < m* = 3/2 − √2 (sides in [1/2 − m, 1/2 + m] ⊂ [√2 − 1, 2 − √2] ≈ [0.4142, 0.5858])
- **Gate step 1** (RB's chord right of K's on a band line): x_L(h) ≤ m + k·max(c − s)tan t = 0.0858 + 0.5858·0.2257
  = 0.218 < 0.4142 ≤ b/c'. (The old note's constant 0.17 was too small; the true max of (c − s)tan t on [0, π/4] is
  0.2257 at t = 0.426. With it the m ≤ 0.065 line reads 0.065 + 0.565·0.2257 = 0.193 < 0.435, still fine.)
- **(k, k) ∈ K** (classification, G4'): type '+' frame coordinates a1 = k(c + s − sc) − x0c − y0s ∈ [0, k] and
  a2 = k(c − s + s²) + x0s − y0c ∈ [0, k] need only m ≤ k·min{0.6464, 0.7071, 0.6997} (minima of (c + s − sc)/(c + s),
  (s − c(1 − c))/s, (c − s + s²)/c), i.e. m ≤ 0.268; the upper bounds use (1 − c)(1 − s) ≥ 0 and c(1 − c) ≤ s.
  Type '−' by the diagonal reflection.
- **Top-vertex width** (classification item 4): 0.414k ≥ 0.4142·0.4142 = 0.1716 > m√2 = 0.1213.
- **S3' small t** (G/t for t ≤ 0.01): 0.236 > 0. As t → 0, G/t → 1/2 − 3m = 0.243 > 0.
- **(P+) small t** (t < 0.002 at m = 0.0858): k(1 − c)/T ≤ 0.2929t. If kc − m − bs' ≥ 0.2929 the e_min·T term pays;
  otherwise bs' > 0.4142·cos 0.002 − 0.0858 − 0.2929 = 0.0355, s' > 0.0606, b(1/c' − 1) ≥ 0.4142·0.00184 = 0.00076
  ≥ 0.2929·0.002.
- **Case (b) analytic part** (t ≤ 0.5): κ = k/m ≥ 4.83, and κ(u_t − 1) ≥ 1 − cos t still holds.
- **Superseded checks:** notch_iv's F (old notch Case B) by (P+); notch_iv's H (old corner Case B, tight exactly at
  m*) by S3'. band_cert_iv by the wall-pair lemma.
- **(P+) at m = 0.0858, sharper small-t bound [proved] (t < 0.04).** Put ρ = k c²/(1 + c) (so that R = k(1 − c)/T = ρT)
  and e = kc − m − bs'. If e ≥ ρ, the e_min·T term alone pays R. Otherwise bs' > kc − m − ρ = kc/(1 + c) − m =: g,
  and since 1/c' − 1 ≥ 1 − c' ≥ s'²/2, the partner term b(1/c' − 1) ≥ (bs')²/(2b) ≥ g²/(2b) (for RB '+' use
  b(u' − 1) ≥ b(1/c' − 1)). For t ≤ 0.04: g ≥ 0.4142·0.4998 − 0.0858 = 0.12123, g²/(2·0.5858) = 0.01254, while
  R = kcs/(1 + c) ≤ 0.5858·0.04/2 = 0.01172. So (P+) holds for t ≤ 0.04; the interval run
  `code/cert/plus_cert_iv_m0858b.py` (depth-first) covers t ∈ [0.04, π/4].
- **(P+) CERTIFIED at m = 0.0858** (`plus_cert_iv_m0858b.py`, outward rounding, t ∈ [0.04, π/4]): RB '−' 230,153 boxes
  (115,077 certified leaves), RB '+' 38,125 boxes (19,063 leaves), none stuck. With the small-t bound above, (P+) holds
  for all m ≤ 0.0858.

## STATUS: the case m < m* = 3/2 − √2 is closed (2026-12-23)
For 0.065 < m < m* every ingredient of the m ≤ 0.065 proof has been re-checked or replaced:
- interval checks re-run at m = 0.0858 (each is monotone in m, so this covers all m < m*): G (S3' tilted partner),
  Q2 (S3' axis partner, strengthened), case (b), double-notch tilt bound, (★) sub-case 1, (P+);
- hand steps re-checked: case (e) (sharper count), gate step, (k, k) ∈ K, top-vertex width, small-t bounds, case (b)'s κ;
- the common chord band now comes from the wall-pair lemma (valid exactly up to m*), which removes the area certificate.
Together with the label lemma (valid for m < m*), this gives: **if the smallest of the five squares has side m < 3/2 − √2,
then the total is ≤ 2.** Minor write-ups still listed above (LT bottom-vertex separation, triangle clipping).
Open: m ≥ m* (no label lemma; equality families (1/2, 1/2, 1/2, a, 1/2 − a) and (2/3, 1/3 × 4) live there).
Numerics for that range: hill-climb over layouts with all sides ≥ m* and no schedulable triple (`code/bigm/nt_bigm.py`,
4 × 20 min): best total 1.7196, far below 2. Under total > 2 no triple is schedulable, so a proof only needs
"no schedulable triple and all sides ≥ m* ⇒ total ≤ 2", which numerically holds with margin ≈ 0.28.

## GAP found while writing F5_PROOF.md: straddle at the top vertex of a type '−' square (2026-12-23)
The classification (item 4) left "V = top vertex for type '−'" unchecked (equivalently, by the diagonal reflection,
V = right vertex for type '+'). The width argument of type '+' does not carry over: for '−' the needed width is only
(Tp_y − k)·T ≥ k(u − 1)T = O(t²).
Setting: LB type '−', Tp = (x0 + ks, y0 + ku), C above a supporting line ℓ of LB at Tp, slope σ_ℓ ∈ [−T, cot t].
- For x ≤ Tp_x, ℓ ≥ the top-left edge line TL; for x ≥ Tp_x, ℓ ≥ the top-right edge line. So C lies above LB's roof.
- **σ_ℓ ∈ [0, cot t]: the line form (P−') still holds [proved].** D′(ξ) = −k(u − 1) + σ(Tp_x − ξ) and (P−′) give
  D′(ξ) ≤ (L_b − ξ)σ + (Δ_b T − E_R)σ as soon as σ(1 − c) ≤ u − 1, and cot t ≤ (u − 1)/(1 − c) ⇔ (1 − c)(1 − s) ≥ 0.
  So cases (a), (c), (e) of the '−' scheme apply unchanged (in (c) the shortfall term is Δ_b·Tσ ≤ Δ_b, still paid by −L_r).
- **σ_ℓ < 0 [proved].** At C's lowest vertex v: D′(v_x) ≤ −k(u − 1) + T·(v_x − Tp_x)⁺ ≤ −k(u − 1) + T·m√2 ≤ 0, because
  (u − 1)/T = c(c + s − 1)/s ≥ 0.414 on [0, π/4] and 0.414k ≥ 0.1715 > m√2. With D′_LB ≤ 0 at C's lowest vertex, (I) and
  (II) with weights σ′/(1 + σ′), 1/(1 + σ′) and the Vertex Lemma with σ = 0 close it (LT side as before).
- **Case (b) with σ_ℓ ∈ [0, cot t): OPEN.** The reduced case-(b) inequality with E(σ) = κ[(u − 1) − σ(1 − c)] fails for
  small t, σ ≈ 1 (grid max +0.148 at t = 0.005), because that model lets C sit anywhere above the line, which is too
  pessimistic. Facts available: if D′(v) > 0 at C's lowest vertex then C is nearly upright (its lower-right edge is
  steeper than TL, tilt ψ ≤ t the other way), g := D′(v) ≤ m cos ψ − k(u − 1), so k(u − 1) < m (t small), and C's
  column through Tp_x is above Tp_y. A row through C, LB and RT gives the triple bound when g ≥ k(1 − c) + m sin ψ.
- **Refinement [proved].** Let v be C's lowest vertex and e1 = m(cos φ, sin φ) the edge from v to the right.
  * If D′_LB(v) ≤ 0, LB gains nothing at C's lowest vertex: use σ = 0 for LB (Vertex Lemma with (0, σ′)); what is left
    is the mirror image of a single notch at LT, already closed.
  * If D′_LB(v) > 0: then v_x < Tp_x, v_y < Tp_y and v is above the top-left edge line (C's points with x ≤ Tp_x are
    above ℓ ≥ TL). The edge v → v + e1 crosses the column x = Tp_x at a height ≥ Tp_y (above K's bottom there, so it
    must clear K). If φ ≥ π/2 − t, the minimiser of y − cot t·x over C is v itself, which satisfies the top-left-edge
    line form, so the whole type '−' scheme with σ = cot t applies (cases (a), (b), (c), (e) as certified).
    If φ < π/2 − t, the line through v and v + e1 separates C from LB, has slope tan φ ∈ [0, cot t) and lies above the
    parallel line through Tp, so the line form holds with σ = tan φ: cases (a), (c), (e) close; **case (b) with
    σ = tan φ < cot t is the only open piece.** In it D′_LB(v) ≤ −k(u − 1) + m sin φ, so k(u − 1) < m sin φ < m.
- **LP model of the open piece (`code/tiltC/tp_straddle_lp2.py`) [numerical].** Variables D = total − 2, x0, v_x, g, L_t.
  Constraints: v_x ≥ m sin φ (C's left vertex at x ≥ 0); Tp_x − m cos φ ≤ v_x ≤ Tp_x; g ≤ −k(u − 1) + tan φ(x0 + ks − v_x)
  (C's right edge clears Tp); g ≥ 0; (I_RT) D ≤ m − x0 − k(u − 1); (I) D ≤ m − L_b − L_t with
  L_b ≥ x0 + k(u − 1) − max(0, k − 1/2 + 2m)T (from (P−′): Δ_b ≤ m + kc − bc′ and E_R ≥ b(1/c′ − 1), worst at c′ = 1,
  b = 1/2 − m); (II) at each vertex w of C: D ≤ m + g − Δy_w + (L_t − v_x − Δx_w)σ′ (LT of type '+', line form).
  Grid over k ∈ {0.4142, 0.5858}, t, φ < π/2 − t, σ′ ∈ [0, 1000], m = 0.0858: max D = −8e-7 (tight only as t → 0,
  φ → π/2, σ′ = 0). Without the (I) bound it fails (+0.0046), so the bottom pair is essential here.
  Dual weights at sample points: σ′/(1 + σ′) on (I), 1/(1 + σ′) on (II) at C's right vertex, plus the g-bound.
  Still to do: (1) LT of type '−' (its own shortfall, paid by −L_r or by pairing LT with RB, which uses the same
  diagonal pairing as (I_RT)); (2) a rigorous version (hand weights or interval Farkas certificates).
- **All LT types [numerical] (`code/tiltC/tp_straddle_lp3.py`).** V3: LT '+' (any line slope σ′) or LT '−' in its own
  cases (a)/(c): its shortfall Δ_t is paid by −L_r up to b(1 − cos τ) (RB's tilt), which (I) pays back through
  L_b ∋ b(1/cos τ − 1); only lines with σ′ ≥ 1 can come from an LT of type '−'. V2: LT '−' in its case (b), paired
  with RB: both diagonal losses enter one bound, D ≤ m − L_{LB,RT} − L_{LT,RB}. Grid over k, b ∈ {0.4142, 0.5858},
  τ ∈ {0, 0.3, 0.6, π/4}, t ∈ [0.001, 0.25] (D′(v) > 0 forces k(u − 1) < m sin φ, so t < 0.215), φ, σ′: max D = −8e-7 in
  both variants. Decoupling RB's two roles (worst L_b and worst extra separately) fails (+0.074), so the proof must keep
  the single parameter e = b(1 − cos τ): L_b − x0 ≥ k(u − 1) − β T + e(1 − T), extra in (II) ≤ e.
- Tightness is only at the t → 0 edge (an equality family: LB, C, LT stacked in the left column), so a rigorous version
  needs a hand argument there; elsewhere interval Farkas boxes should work.

### The top-vertex straddle (case (b), σ = tan φ < cot t) is CLOSED by hand (2026-12-23)
Notation: a = m; φ-quantities c = cos φ, s = sin φ, U = c + s, τ = tan φ; t-quantities s_t, c_t, u = s_t + c_t, T = tan t;
X = k(u − 1); K = k[(u − 1) − τ(1 − c_t)] ≥ 0; β = max(0, k − 1/2 + 2m); e = b(1 − cos τ_RB) ≤ e_max = (1/2 + m)(1 − 1/√2);
γ = β + e_max; G = γT. Region of the case: X < a·s (from D′(v) > 0: the edge from v must clear Tp), hence
u − 1 < m\*/k ≤ 0.2071 and t ≤ 0.2375.
Bounds: (A) D ≤ a − x0 − X [diagonal LB–RT]; (B) D ≤ a − L_b − L_t with L_b ≥ x0 + X − βT + e(1 − T)
[(P−′), Δ_b ≤ m + kc_t − bc′]; (C_w) D ≤ a + g − Δy_w + (L_t − v_x − Δx_w)σ′ + e·[σ′ ≥ 1] [chain at C's vertex w,
LT line form; the e-term is LT '−' in its case (c′), its shortfall paid by −L_r up to b(1 − cos τ_RB)];
g ≤ −X + τ(x0 + ks_t − v_x); v_x ≥ a s. Since e(1[σ′ ≥ 1] − σ′(1 − T)) ≤ σ′eT, the e-terms are ≤ σ′ e_max T.
- σ′ ≤ τ: (C_w) + σ′(B) + (τ − σ′)(A) eliminates L_t and x0:
  (1 + τ)D ≤ F_top := −aQ − K + σ′(G − ac) with Q = (1 − c)(1 − s)/c, or ≤ F_r := aP − K − σ′(aU − G), P = (1 − s)U/c.
- σ′ = τ + ω ≥ τ: (C_w) + σ′(B): numerators F_top + ω[a(1 − c) − (X − G)], F_r − ω[a(U − 1) + (X − G)].
Facts [proved]: (u − 1)/T is decreasing, ≥ 0.856 on t ≤ 0.2375; γ/k ≤ 0.732 (endpoints of k); so G ≤ 0.855X ≤ X
(fact 3) and G < 0.855·a·s < aU (fact 1). Y/X ≤ 0.5597 with Y = k c_t s_t/(1 + c_t) ≥ kτ(1 − c_t), so K ≥ 0.44X.
- Covering [0, τ]: F_top(0) ≤ 0. If G ≤ ac, F_top ≤ 0 throughout. Otherwise the two lines' zero sets cover [0, τ] iff
  (−A1)(aU − G) − A2(G − ac) ≥ 0, which simplifies exactly to (a/c)·(aP + Ks − Gc) ≥ 0. Dividing by c:
  aU/(1 + s) + τK − G ≥ X·[U/(s(1 + s)) + 0.44τ − 0.855] > 0 (using a > X/s; the bracket is ≥ 0.70 on (0, π/2)).
- Covering ω ≥ 0: the r-line decreases (fact 3). If F_r(τ) > 0 then F_top(τ) ≤ 0, and the crossing condition
  A3·B4 − A4·B3 ≥ 0 simplifies exactly to −(a/c)·[−Zc² − Ksc + s²(X − a) + a(1 − c)(1 − s)] ≥ 0 with Z = X − G ≥ 0;
  since X < as, s²(a − X) > a s²(1 − s) ≥ a(1 − c)(1 − s) (as s² ≥ 1 − c). (SymPy for both simplifications.)
- LT of type '−' in its case (b′) (paired with RB): use only (A′) D ≤ a − x0 − X − L_{LT,RB} (both diagonals) with
  weight σ′ + max(0, τ − σ′); no β or e terms; the m-terms close by s² ≥ (1 − c)(1 − s) (exact factorisation
  (1 − c + sc)(U − 1) − (c − sU)(1 − c) = s² − (1 − c)(1 − s)).
- The mirror image (C straddling LT's bottom vertex) is the same computation; this also settles write-up (ii).
Checks: `code/tiltC/tp_families.py` (6.8 million grid points, max −2.5e-9), `tp_claims.py` (4 million random samples
of the four facts), `tp_straddle_lp4.py` (LP with every bound).
**So the case m < m\* is closed.**

## The range m ≥ m* = 3/2 − √2: first look (2026-12-23)
- What breaks: the label lemma (a big square's window can exceed 1 − 2m), and the wall-pair lemma (exact-geometry
  test `code/midm/wall_pair_bigm.py`, m ∈ [0.0858, 0.25]: 14,223 band failures among 172,568 feasible pairs, overlap
  down to −0.36). So the small-m machinery does not extend directly; the notch analysis also used m ≤ 0.0858
  throughout (certificates at m = 0.0858).
- Equality layouts live here: (1/2, 1/2, 1/2, a, 1/2 − a) for min(a, 1/2 − a) ≤ 1/4, and (2/3, 1/3 × 4). In each of
  them some triple is schedulable on an axis, which total > 2 forbids.
- NT layouts (no schedulable triple) with all sides ≥ m*: best total 1.7196 (`code/bigm/nt_bigm.py`). In the ten best,
  o = (1/2, 1/2) lies in a big tilted square (tilt 0.5–0.87) with four smaller squares around it.
- Double labels (`code/bigm/double_label.py`, sampling): if a big square P had both x-labels, the three other big
  squares would each need an edge region of P (beyond one of P's edge lines) of capacity ≥ 1/2 − m (Lemma T). For
  m ≤ 0.16 no sampled P has three such regions; for m ≥ 0.18 it can, but then p + m + (three capacities) ≤ 1.86 < 2.
  Gaps in this argument: two big squares sharing one region, and squares separated from P only by their own edge
  normal (facing a vertex of P). So an extended label lemma is plausible, but the corner analysis after it would have
  to be redone for a fat C.
- Göbel (1979): five equal squares fit in the unit square only up to side 1/(2 + 1/√2) ≈ 0.3694, so m < 0.3694
  in any case (all five sides are ≥ m).

### Extended label lemma: no double labels for m ≤ 1/10 [proved]
Assume total > 2 and m ≤ 1/10. Suppose a big square P (side p, tilt t) had both x-labels: its x-window [xs, xs + w],
w = p·u(t), starts before m and ends after 1 − m, so w > 1 − 2m and p > (1 − 2m)/u(t). Its centre c_P satisfies
|c_x − 1/2| < m (from 0 ≤ xs, xs + w ≤ 1) and |c_y − 1/2| < m (its y-window has the same length w).
Let Q be another big square (q > 1/2 − m) and n = (cos ψ, sin ψ) the normal of a line separating P from Q, pointing
to Q. By Lemma T, q ≤ (hi(ψ) − h_P(ψ))/u(ψ), with hi(ψ) = n·o + u(ψ)/2 and h_P(ψ) = n·c_P + (p/2)·u(ψ − t). Since
n·(o − c_P) < m·u(ψ) and u(ψ) ≤ u(t)·u(ψ − t) (the ℓ1→ℓ1 norm of a rotation by t is u(t)),
  q < 1/2 + m − p/(2u(t)) < 1/2 + m − (1 − 2m)/(2u(t)²) ≤ 1/4 + 3m/2.
With q > 1/2 − m this needs m > 1/10. So for m ≤ 1/10 no big square is double-labelled, and the label lemma's
conclusion (labels LB, RB, LT, RT, each bounding box within m of its two walls) holds for all m ≤ 1/10.
What else would have to be extended to push Theorem A from m* to 1/10 (checked quickly):
- fine: (k, k) ∈ K (m ≤ 0.268), top-vertex width (0.414k > m√2 for m < 0.113), gate step (0.235 < 0.4);
- must be redone: wall-pair lemma (true threshold ≈ 0.0937, see below; the hand proof
  needs X's size k ≥ 1/2 − m, which it currently drops), "a big square's window starts after m on the far side"
  (fails at m = 0.1), case (e)'s count (0.0619 < 0.1), and every certificate re-run at m = 0.1.
- exact-geometry wall-pair tests by random sampling missed the failures; see the threshold entry below.
- **Wall-pair lemma: true threshold ≈ 0.0937** (`code/ext01/wp_fam.py`). Extreme family k = k_l = 1/2 − m, both tilts
  ≈ 0.73, X's box at x0 = m, y0 = 0, Y's at the top-left corner, the two touching: min band overlap +0.012 at m = 0.092,
  −0.0027 at m = 0.094, −0.047 at m = 0.1. Keeping X's size in step 3 of the hand proof gives the lemma up to m ≈ 0.0925
  (`code/ext01/wallpair_ext.py`), so the hand proof is close to sharp. Random/DE searches (wall_pair.py, wp_thresh.py)
  missed this family; the earlier remark "no band failure up to 0.12" is wrong.
  Consequence: the corner/notch route of Theorem A can be pushed only to m ≈ 0.093 without a band-failure branch.
  The fat range needs its own argument.

## Referee-style re-check of version 3.0 (2026-12-23)
Separate pass over F5_PROOF.md, certificates and numerics (files in /mnt/project-files/erdos106/review/).
- Error found: (★) sub-case 2 hand argument (see the corrected text above). Fixed by certification
  (`code/g4/cert/star_farkas_sub2.py`: analytic test rewritten as T_L ≤ 1 − 2 tan(t/2), 99 boxes, 11 analytic, 39 Farkas).
- Gap filled: channel lemma (ii)/(iii). Proof: no vertical separator; LB below LT on the column x = m
  (1 − 2m − 1/√2 > 0); separator through an upper edge of LB or a lower edge of LT; LT's lower-left and LB's top-left
  lines cannot separate (largest square in the right triangle, (s(1 − k_L s) + m c)/u < max(1/2 − m, 1 − m − k_L),
  certified in channel_tri_cert.py at m = 0.1); the two remaining lines give the claims. Exact search found no
  configuration with LT's bottom vertex right of LB's right vertex at all.
- Small fixes: (e) uses q s_q + k s ≤ (q + k)/√2; §9.6 constants 0.8559, 0.7323, 0.8556; §7 step 1 is a lower bound,
  not an assumption; counts in F5 text matched to logs; §11 notes that the (1/2)^3, a, 1/2 − a family shows sharpness.
- Falsification: SLSQP multi-start with exact repair, about 1,220 climbs + 19,432 stacked-column climbs, smallest side
  ≤ 0.0858: best total 1.9999999999999973 (axis equality layouts). With a big square forced to tilt 0.01–0.45:
  ≤ 1.99998. Lemma searches (wall-pair, (P+), Vertex Lemma, triangle lemma, Lemma P, (k,k) ∈ K): no failure.
- Not done: F5_PROOF.md still points to NOTES_full.md for S1, S2, double notch (a)–(d), mixed types.

## Extending Theorem A to m ≤ 1/10 (2026-12-23, in progress)
Setting: total > 2, smallest side m ≤ 0.1, big sides in [0.4, 0.6], any two big sides sum to more than 1 − m.
- Label lemma: holds (no double label for m ≤ 1/10, proved above). "Window starts after m on the far side" is then
  immediate: a square without the L label has its x-window starting at ≥ m.
- Wall-pair lemma for m ≤ 1/10 [certified]: in step 3 keep X's size and use k + k_l ≥ 1 − m:
  type '+': 1 ≥ kc + A tan t + k_l/c_l, type '−': 1 ≥ ks + A cot t + k_l/c_l, with A = k_l c_l − m < ks.
  `code/ext01/cert01/wall_pair01_cert.py`: both right sides > 1.00004 on all boxes (597 + 165 boxes). Step 2 at 0.1:
  1 − 2m = 0.8 > 0.6·1.2258 = 0.7355. True threshold of this lemma ≈ 0.112 (family in wp_fam2.py).
- **Q2 in closed form [proved]:** Q2(t) = T·[1/2 − 2m − k(1 − s)/(1 + c)] (algebra: (1 − c)/(sT) = c/(1 + c)).
  (1 − s)/(1 + c) decreases from 1/2 at t = 0, so Q2 > 0 for t > 0 iff k ≤ 1 − 4m; since k ≤ 1/2 + m this is
  exactly m ≤ 1/10. This replaces the Q2 interval certificate for all m ≤ 1/10.
- G at m = 0.1: ALL OK (1,274 boxes, `cert01/G_cert.py`); small t: G/t ≥ 0.3 + 0.4·0.485 − 0.50005·0.6 = 0.194 > 0.
- caseb at κ = 4 (m = 0.1, k ≥ 0.4): 10,651 boxes, 0 stuck. dn_tilt: 863 boxes, 0 stuck. (★) sub-case 1: 251 boxes,
  0 stuck; sub-case 2: 163 boxes, 0 stuck. Channel triangle exclusion: certified at m = 0.1 already.
- Still to check at m = 0.1: (P+) certificate (running) and its small-t bound; S1, S2; double notch (a)–(d) and the
  channel lemma's first case; §9.3 (e) count (0.0619 < 0.1 with the old count); §9.6 constants; (P−′); gate step.
- **Size facts sharpened [proved]:** under total > 2 every big side p < (1 + m)/2 (the other three big sides are each
  ≤ 1 − p by Lemma P and sum to more than 2 − m − p), and any two big sides differ by less than m (q > 2 − m − p −
  2(1 − p) = p − m). At m = 0.1: big sides in (0.4, 0.55).
- **Case (e) at m ≤ 0.1 [certified]:** the old count q(1/c_q − 1) ≥ m fails (min ≈ 0.094 at m = 0.1). New split, with
  A = q(1/c_q − 1) and the row inside both bands: either A ≥ k s(c − s)/c, and then L_{LB,RT} − x0 ≥ k(1/c − 1) + A
  ≥ k(u − 1) (since u − 1 = (1/c − 1) + s(c − s)/c), which is exactly the input of case (b), so case (b)'s argument
  (and its certificate) applies; or k(1/c − 1) + A ≥ m and (I_RT) closes directly. `cert01/case_e01_cert.py`:
  555 boxes over (t, t_q, k, q) with k, q ∈ [0.4, 0.55], k + q ≤ 1, |k − q| < m, kc + q s_q > 1 − 2m; 0 open.
  Worst margin about 0.017 (at t ≈ 0.2); the split fails from m ≈ 0.105.
- **Theorem A extended to m ≤ 1/10 (version 3.2, 2026-12-23).** All certificates re-run at m = 0.1 (big sides
  [0.4, 0.6]): wall_pair01 (597 + 165), G (1,274), caseb κ = 4 (10,651), case_e01 (555), dn_tilt (863), (★) sub 1 (251)
  and sub 2 (163), channel triangle, (P+) on [0.04, π/4] (324,889 + 50,643) and [0.025, 0.04] (517,801 + 96,511); all
  pass. (P+) small t < 0.025 by hand (0.007498 < 0.008328). §9.6 constants at m = 0.1: t ≤ 0.2988, (u − 1)/T ≥ 0.8119,
  G ≤ 0.8503X, K ≥ 0.4247X, bracket ≥ 0.688; tp_families (9.5M points, max −2.5e-9) and tp_claims re-run.
  Counterexample search with smallest side ≤ 0.1 (review/search5_m01.py, 902 climbs): best 2 (axis equality).
  The next bottlenecks: no-double-label (exactly 1/10), case (e) split (≈ 0.105), wall-pair (≈ 0.112).
- Second referee-style pass on the 3.2 extension (review2/): no error in the mathematics. Closed the "still to check"
  item above: S1, S2, double notch (a)–(d), channel lemma first case, (P−′) have no m-dependent constants except the
  channel step (0.8 − 0.7071 > 0) and the gate fact (0.225 < 0.4). Fixes in version 3.3: §9.6 sentence that the new
  case (e) option 1 feeds §9.6's own case (b) computation through bound (A); simpler second no-double-label proof
  pu < (1 + m)/√2 < 1 − 2m for m < (√2 − 1)/(1 + 2√2) ≈ 0.108; t < 0.2987; G/X max 0.85027 (needs k < (1 + m)/2);
  certificate range statements; CORNER.md; gq_check re-run at m = 0.1. Its search: 131 + 69 climbs, nothing above 2.

## Fat range m > 1/10: landscape (2026-12-23)
`code/fat/fatmap.py` (SLSQP, exact SAT check; smallest side in [MU, MU + 0.05]; square WHO forced to tilt ≥ TAU):
- MU = 0.1: a big-ish square tilted 0.03 → 1.99985; tilted 0.15 → 1.99709 (sides 0.347, 1/2 × 3, 0.15: the
  (1/2)^3, a, 1/2 − a family with the a-square tilted; 2 − 1.99709 = 0.0029 = s·φ(t), φ = (1 − c)(1 − s)/(c + s)).
  C itself tilted 0.03 → 1.99705, 0.15 → 1.98618.
- MU = 0.2: tilt 0.03 → 1.99979, 0.15 → 1.99791; C tilted 0.03 → 1.99992, 0.15 → 1.97236.
So in the fat range the extremal tilted layouts are exactly the one-tilted-square family of PROOF.md (loss s·φ(t),
second order in t); the range is tight and a proof must show that several tilted squares lose at least as much.
This is the small-tilt stability question around the equality families (1/2)^3, a, 1/2 − a and (2/3, (1/3)^4),
(1/2, 1/2, (1/3)^3). Theorem A's corner machinery handles it for m ≤ 1/10; beyond, the label structure itself changes
(e.g. in (1/2)^3, a, 1/2 − a with 1/2 − a > 1/10 the smallest square is a wall square next to a corner square).
- **Beyond 1/10, groundwork (2026-12-23):**
  - Case (e) with LB's left gap at the top of RT's band added to A (A' = q(1/c_q − 1) + T·max(0, 1 − 2m − q s_q − ks)):
    the two-way split holds up to m ≈ 0.18 (grid: margin 0.056 at 0.12, 0.007 at 0.17, fails at 0.2).
  - No double label up to m ≈ 0.1168: combine q < 1/2 + m − p/(2u) with q > p − m and p > (1 − 2m)/u:
    (1 − 2m)(1/u + 1/(2u²)) ≥ 0.9571(1 − 2m) ≥ 1/2 + 2m iff m ≤ 0.1168.
  - Q2 closed form holds while (1 + m)/2 ≤ 1 − 4m, i.e. m ≤ 1/9.
  - Wall-pair: hand step 3 with all size facts reaches m ≈ 0.109 (type '+': 0.99703 at m = 0.111; worst X tilted 0.60,
    Y nearly axis, k_l at its minimum); the true lemma fails at ≈ 0.112, so beyond ≈ 0.11 a band-failure branch is needed.
  - Certificates at m = 0.11 (k ∈ [0.39, 0.6]): G (1,398), caseb κ = 3.55 (12,579), dn_tilt (1,311), (★) 375 + 247,
    (P+) t ≥ 0.04: all pass (`code/ext01/cert011/`).
  So the corner route reaches about m = 0.108 without new ideas. Past ≈ 0.112 the wall-pair band can fail and past
  ≈ 0.117 a big square can span a whole axis; both need their own branch, and the fat-range map shows the problem stays
  tight (second-order tilt losses) there.
- **No double label up to m ≈ 0.1329 [proved]:** if P spans more than 1 − 2m, each of the other three big squares has
  q_i < 1/2 + m − p/(2u) (same argument as before), while q1 + q2 + q3 > 2 − m − p (total > 2, C = m). Hence
  p(1 − 3/(2u)) > 1/2 − 4m. The factor 1 − 3/(2u) is negative (u ≤ √2), so this is impossible for m ≤ 1/8; using
  p > (1 − 2m)/u and that 1/u − 3/(2u²) increases on [1, √2]: impossible while −0.0429(1 − 2m) ≤ 1/2 − 4m, i.e.
  m ≤ 0.1329.
- **Q2 up to m = 1/8 [proved]:** in S3′ the partner bound k_L − x0 ≥ 1/2 − 2m can be replaced by max(1/2, k) − 2m
  (two big sides differ by less than m). Then Q2/T > max(1/2 − 2m, k − 2m) − k/2 ≥ 1/4 − 2m ≥ 0.
- **Obstacles found on the way to m = 1/8:**
  - §6 top vertex of a type '+' square: the impossibility needs k(u − 1)/T > m√2 with k ≥ 1/2 − m, i.e.
    0.414(1/2 − m) > m√2, m < 0.1132. Beyond that C can straddle the top vertex of a strongly tilted type '+' square;
    a new case like §9.6 is needed.
  - §9.6: at m = 1/8, G/X reaches 1.107 (claim X ≥ G fails by −0.022m), bracket still ≥ 0.38, and the numerical
    seg2 coverage is still 100% (`code/ext01/cert0125/tp_claims.py`), so only the hand write-up needs a change.
  - (P+): at m = 0.15 the certificate gets stuck even with exact size ranges (k ≈ 0.369, b ≈ 0.519, t ≈ 0.47,
    τ ≈ 0.35); at m = 1/8 running.
  - G and case (b): pass at m = 0.15.
  - Update: (P+) at m = 1/8 with exact size ranges PASSES on t ∈ [0.04, π/4] (556,437 + 72,407 boxes, 0 stuck).
    tp_families up to m = 1/8: 14.1M points, max −2.5e-9. dn_tilt / (★) at m = 0.15: still running (slow).
  - Summary of what m = 1/8 would still need: top-vertex straddle for type '+' (new case, m > 0.1132), wall-pair
    beyond ≈ 0.109 (band-failure branch, numerically closed by L_b + L_t ≥ m up to ≈ 0.16, not yet certified),
    the §9.6 write-up without X ≥ G, case (e) certificate with A′, (P+) small-t bound, channel triangle at 1/8,
    and the remaining certificates at 1/8.
  - Top vertex of a type '+' square: closed either by the width bound or by (I) with L_b ≥ k(1/c − 1) ≥ m, up to
    m ≈ 0.12 (k = 1/2 − m is the worst; at 1/8 a sliver t ∈ [0.717, 0.723] is left).
  - **Binding step for any extension past ≈ 0.109: the wall-pair lemma** (hand step 3 stops at ≈ 0.109, the lemma
    itself at ≈ 0.112). Next piece of work: a certified band-failure branch (when a wall pair has no common band,
    L_b + L_t ≥ m or L_l + L_r ≥ m from the corner losses alone; numerically true to ≈ 0.16), including the case where
    two wall pairs at the same corner fail together.
- **Band-failure branch, first look (2026-12-23, refresh run):**
  - A corner square can fail the band test with BOTH wall partners (`code/ext01/double_fail.py`: at m = 0.12 and
    0.15 such layouts exist geometrically). In the double failures found, the corner square can even be axis-parallel:
    the partners are tilted near 45°, so the losses sit on the partners (k_l(1/c_l − 1) ≈ 0.25), not on the corner
    square (`double_fail2.py`: min of k(1/c − 1) + min(x0, y0) − m is −m).
  - Consequence: the branch cannot be closed by "the other pairing has both bands". When a row pair and a column pair
    fail at the same corner, neither (I) nor (III) is available, and a pair bound without a common band is needed:
    for two squares on one wall with no common full-chord band, k + k_l ≤ 1 − (offsets + tilt terms). That is the next
    lemma to find; the failure layouts all have a partner tilted near 45°, whose own k(1/c − 1) is large.
  - Column bound without a common band (column at X's band end, Y's chord partial): loss ≥ k(1/c − 1) +
    k_l(1/c_l − 1) − gap/(s_l c_l) + y0 + y2. Alone it can be below m (min −0.072 at m = 0.115, −0.26 at 0.14,
    `fail_column.py`), so it must be combined with the opposite pair's loss or with another column/row. Open.
  - A left-pair band failure needs a tilt of at least 0.594 (m = 0.11), 0.427 (0.13), 0.329 (0.16) on one of the
    two squares (`fail_tilt.py`, DE).
  - Double failure at one corner (no vertical band with the wall partner above, no horizontal band with the partner
    to the right), full five-square search with corner offsets ≤ m (`code/fat/dblfail.py`, SLSQP + exact check,
    CCW tilts only): best totals 1.72–1.82 at m ∈ [0.11, 0.16], 1.73–1.82 at m ∈ [0.15, 0.2]. In every best layout one
    square sits at 45°. So the double failure has a margin of about 0.18; a crude argument should do (for a corner
    square at 45°, y-windows of the wall pair disjoint gives k√2 + k_l u_l ≤ 1, i.e. a loss 0.414k > m; otherwise
    the partner must dip into the 45° square's notch). Single failures close through the other pairing (above).
  - Partial-chord pair loss (any row h: k + b ≤ 1 − L(h), L(h) = gaps + (chord_X(h) − k) + (chord_Z(h) − b)) is
    the natural replacement for band losses in failure cases. Test `code/fail/genloss.py` (random four-corner layouts
    with a double failure at LB): rejection sampling is too slow (no double failure found in 10 minutes even with tilts
    biased to 0.35–π/4). Next: make it adversarial (optimise inside the dblfail.py model with the row maximum as an
    inner grid), or derive the 45°-square argument by hand.
  - **Double failure closes numerically with partial-chord losses.** 31 valid double-failure layouts from
    `code/fat/dblfail_dump.py` (m ∈ [0.11, 0.19]); `code/fail/eval_dump.py`: max(Lb* + Lt*, Ll* + Lr*) − m ≥ 0.034 in
    all of them (typical 0.18–0.29), so (I) or (III) with best-row partial-chord losses gives total ≤ 2 there.
    Status of the band-failure branch: single failure → other pairing with band losses (numerical to ≈ 0.16);
    double failure → partial-chord losses (numerical, small sample). Needed for a proof: a hand or certified version of
    both. The adversarial DE (`genloss_de.py`) could not find feasible double failures on its own (feasible set thin).
- **Single band failure, certified up to m = 0.14.** If one wall pair (say LB–LT) has no common band, steps 1–2 of the
  wall-pair proof still give, on the column ξ at the end of the partner's band, 1 ≥ X_top(ξ) + k_l/c_l with
  d = ξ − x0 ∈ [A, ks), hence x0 ≥ k_l c_l − d. Then
  F = k_l c_l − d + k(1/c − 1) + k_l(1/c_l − 1) − m ≥ 0 for every admissible d
  [`code/fail/single_fail_cert.py 0.14`: 853 + 447 boxes, none open; F decreases in d, d ≤ min(ks, slack/T) (type '+')
  or min(ks, slack·T) (type '−'); sizes k, k_l ∈ [1/2 − m, (1 + m)/2], |k − k_l| < m, 1 − m ≤ k + k_l ≤ 1; monotone in m].
  So x0 + k(1/c − 1) + x2 + k_l(1/c_l − 1) ≥ m, and if the bottom and top bands exist, (I) closes the layout. Opposite
  failures (left and right) close the same way. Step 2 of the wall-pair proof needs 1 − 2m > 1.2258(1 + m)/2, i.e.
  m < 0.148.
  Remaining for the band-failure branch: adjacent double failure (a corner square with no band with either wall
  partner); numerically closed by partial-chord losses (31 layouts, margin ≥ 0.034).
  - Adjacent double failure, thoughts: every two-pair partition then pairs the corner square X either with a failing
    partner or with its diagonal partner, so the proof must use partial-chord losses (rows or columns outside a full
    band) or a diagonal argument. For X at 45° the diagonal direction ψ = π/4 gives useful widths (X spans k along ψ,
    an axis-parallel RT spans q√2, so separation along ψ costs about k(1 − 1/√2)), but X and RT need not be separated
    along ψ. Not finished.
  - Double failure, reduction attempt: for a failing pair, the column at the end of the partner's band gives a
    partial-column loss L'_L = X_top(ξ) − k + y2 + k_l(1/c_l − 1) (type '+': X_top = y0 + kc + dT). With the opposite
    pair's band loss, (III') total ≤ 2 + m − L'_L − L_r and (I') total ≤ 2 + m − L'_B − L_t; the claim
    max(L'_L + τ_Z, L'_B + τ_Y + x2) ≥ m involves three squares and two gaps (about 12 variables), too many for the
    box certificates used so far. STOPPED HERE (2026-12-23 08:00). Options: a hand split by which square carries the
    large tilt (X near 45°, or both partners near 45°), or a smarter certificate that eliminates offsets and gaps by
    monotonicity first.
- **Adjacent double failure, certified up to m = 0.13 (2026-12-23 08:xx).** Reduction: for a failing wall pair with X's
  band beyond the end of P's band, the column at the end of P's band gives k + p ≤ 1 − L′ with
  L′ = X_top(ξ) − k + p(1/c_p − 1) + (offset) ≥ LA(X, P) := kc − k + (p c_p − m)T + p(1/c_p − 1) (X type '+';
  ks − k + (p c_p − m)cot t + ... for '−'), because d = ξ − x0 ≥ p c_p − m; the orientation is possible only if
  p c_p − m < ks and p c_p − m ≤ dmax (column inequality). Offsets only help and are dropped. With the opposite pairs'
  band losses ≥ τ: (III′) total ≤ 2 + m − L′_left − τ_Z, (I′) total ≤ 2 + m − L′_bottom − τ_Y.
  `code/fail/dbl_reduced_cert.py 0.13`: max(L′_left + τ_Z, L′_bottom + τ_Y) ≥ m on all boxes, 8 type combinations
  (the bottom pair is read after the diagonal reflection, which flips X's type), none open. Sampling margin ≈ 0.03 at 0.13.
- Three or more failing wall pairs: none in 3M reduced samples at m = 0.12–0.14 (`tri_reduced.py`); certificate
  `no_triple_fail_cert.py 0.13` (8 variables, types free per pair) running in four parts.
- **At most two wall pairs can fail, certified up to m = 0.13:** `no_triple_fail_cert.py 0.13`, four parts
  (165,869 + 315,371 + 553,311 + 798,351 boxes), none open.
- **So the band-failure branch is closed for m ≤ 0.13:** if no wall pair fails, the wall-pair lemma's bands exist;
  if exactly one pair or two opposite pairs fail, (I) or (III) closes the layout (single-failure certificate);
  if two adjacent pairs fail, (I′) or (III′) closes it (double-failure certificate); three or more cannot fail.
  This removes the wall-pair bottleneck for an extension of Theorem A up to m = 1/8.
  Still needed for m ≤ 1/8: top vertex of a type '+' square (sliver t ∈ [0.717, 0.723] at k ≈ 1/2 − m), §9.6 write-up
  without X ≥ G, case (e) certificate with A′, (P+) for t < 0.04 at 1/8, channel triangle at 1/8, dn_tilt and (★)
  at 1/8, and re-checks of the remaining hand constants.
- **Toward Theorem A for m ≤ 1/9 (2026-12-23 09:xx).**
  - Channel lemma triangle exclusion: with k ≥ max(1/2 − m, 1 − m − k_L, k_L − m) it holds up to m ≈ 0.117;
    certified at 1/9 (`code/ext01/cert0111/channel_tri_cert.py 0.1112`, 75 boxes, margin 0.0014). Fails at 0.12.
  - At m = 0.12 (covers 1/9): dn_tilt (3,013 boxes), (★) sub 1 (801), sub 2 (435), case (e) with LB's left gap
    (587 boxes) all pass (`code/ext01/cert012/`).
  - Covered by earlier runs: G and case (b) at 0.15, (P+) t ≥ 0.04 at 1/8, band-failure branch at 0.13,
    no double label to 0.1329, Q2 to 1/8, top vertex of '+' to ≈ 0.1225.
  - §9.6 at 1/9: t ≤ 0.3563, (u − 1)/T ≥ 0.7684, G ≤ 0.9197X, K ≥ 0.4099X, bracket ≥ 0.599.
  - Hand constants at 1/9: top-vertex width 0.414·0.3889 = 0.1611 > 0.1573 = m√2; gate 0.2366 < 0.3888; G small-t
    0.1884; case (b) analytic κ = 3.5; (P+) small t < 0.02: 0.005555 < 0.006227.
  - Running: (P+) on t ∈ [0.02, 0.04] at 1/9; counterexample search with smallest side ≤ 0.1112.

## Version 3.4 assembled (2026-12-23)
- (P+) on t in [0.02, 0.04] at m = 0.1112 passed (671,097 + 119,357 boxes). Hand bound below t = 0.02 at 1/9:
  0.006226 > 0.005556.
- Counterexample search with smallest side <= 0.1112 (seeds 41, 42; 374 + 431 climbs): best 1.99999999999999 after
  repair, no layout above 2.
- New top_vertex_cert.py: width bound or (I) at m = 0.1112, 20,000 t-pieces, all OK.
- dbl_reduced_cert.py re-run at 0.13 for the package log: ALL OK.
- Package: code/g4/cert_m0111/ (index README_cert_m0111.md), results/g4_m0111/, run_all_m0111.sh; F5_PROOF.md and
  README at version 3.4 (Theorem A for m <= 1/9). Separate check of 3.4 still to do.
- Next bottlenecks above 1/9: channel triangle (~0.118), top vertex of '+' (~0.1225), (P+) at larger m.

## Version 3.5 (2026-12-23): separate check of 3.4
- Referee pass (files in review3/): no mathematical error. Gaps fixed in text: §7 step 1 keeps k_L (needed for
  k_L > k − m) and states the capped branch L_l − m ≥ k(1 − s)(1 − c)/s; §5 band-failure bullets reordered, with
  orientation/type handling stated. Constants: (P+) small t 0.00624, §9.6 bracket ≥ 0.598, t < 0.3559; top-vertex
  width alone only to ≈ 0.113 (rest via (I)). Script headers fixed; "unprocessed" count added to final lines.
- Referee's recomputed §9.6 constants at 1/9: (u − 1)/T ≥ 0.7688, G/X ≤ 0.9191, K/X ≥ 0.4101.

## Beyond 1/9 (started 2026-12-23, after v3.5)
- **Top vertex of a type '+' square, hand proof to m < (2 − √2)/4 ≈ 0.1464.** Let ℓ (normal n at angle θ ∈ [t, π/2 + t])
  be C's separating edge line; n·(p − V) ≥ 0 on C. Since K's top-left normal does not separate, some P2 ∈ C has
  n_TL·(P2 − V) ≤ 0; with n·(P2 − V) ≥ 0 this gives dx2 = x2 − V_x ≥ 0 and dy2 ≥ −dx2·cot θ ≥ −dx2/T.
  C meets S_q at P1 (y1 < k). If n_TL·(P1 − V) < 0, P1 is in the same wedge, so x1 ≥ kc + H·T with H = V_y − y1 ≥ k(u − 1),
  and kc + k(u − 1)T ≥ k because (c + s − 1)s − c(1 − c) = (1 − c)(1 − s) ≥ 0: P1 ∉ S_q. So P1 is beyond the top-left
  line: x1 − V_x ≤ −D/T with D = V_y − y1 ≥ H. Then (1, T)·(P2 − P1) ≥ D/T + DT = D/(sc), while for C this is
  ≤ |(1, T)|·m√2 = m√2/c. So k(u − 1) ≤ D ≤ m√2 s, i.e. k(1 − tan(t/2)) ≤ m√2 (since (u − 1)/s = 1 − tan(t/2)).
  With k ≥ 1/2 − m and 1 − tan(π/8) = 2 − √2: impossible for m < (2 − √2)/4. (Old width bound: only to 0.1132.)
  Grid scan `code/ext0125/topvertex_scan.py` at m = 0.125: no feasible C (consistent).
- **Channel triangle with the top-pair loss:** in the double notch, total ≤ 2 + m − L_b − L_t with
  L_t ≥ k_L(1/c_L − 1), so we may assume k_L(1/c_L − 1) < m. Then the triangle step holds to m ≈ 0.127 (grid).
- Still to check for 1/8: §9.6 σ_ℓ < 0 and D′(v) ≤ 0 use the old width k(u − 1)/T ≥ m√2 (fails at 1/8);
  (P+) for t < 0.04 at 1/8; dn_tilt, (★) at 0.125; §9.6 constants (G/X > 1 at 1/8); band failure at 0.13 ✓.
- **§9.6 σ_ℓ < 0 to 0.1464:** v is C's lowest vertex and C has a point with x ≤ Tp_x (else C is beyond the top-right
  edge line), so v_x − Tp_x ≤ v_x − min_C x = m sin φ ≤ m (not m√2). D′(v_x) ≤ −k(u − 1) + mT ≤ 0 when
  (√2 − 1)k ≥ m, i.e. m ≤ (√2 − 1)/(2√2) ≈ 0.1464.
- **Runs at m = 1/8 (code/ext0125/), all pass:** channel_tri_cert.py with k_L(1/c_L − 1) < m (125 boxes);
  star_farkas.py (1,317), star_farkas_sub2.py (693); case_e_cert.py (765); dn_tilt_cert.py with |k − k_L| < m
  (3,247; without that prune it fails at k = 0.37, k_L = 0.57); plus_lowt.py on t ∈ [0.01, 0.04] (1,870,755 + 401,377);
  s96_cert.py: §9.6 case (b) without X ≥ G (3,183 boxes at m = 1/8; with m as a box variable on [1/9, 1/8]: 8,171 boxes): when Z = X − G < 0 it checks a(U − 1) + Z > 0 and the
  crossing condition directly; Z ≥ 0 near t = 0 via c_t(1 − tan(t/2)) ≥ γ/k; K ≥ 0 used as a lower bound.
  (P+) t < 0.01 by hand at 1/8: g ≥ 0.0625, g²/(2b) ≥ 0.00347 > 0.0028 ≥ k(1 − c)/T.
- Other hand constants at 1/8: gate 0.252 < 0.375; G small-t 0.1506; caseb κ = 3 ≥ 2.33; channel step (2) 0.043;
  Q2 ≥ 1/4 − 2m = 0 with strict inequality; label lemma strict at 1/8. S1, S2 proofs are m-free.
- Counterexample search, smallest side ≤ 1/8 (code/ext0125/search5_m0125.py, seeds 51–53, 3,194 climbs, 40 min each):
  best 1.99999999999999 after repair; raw 2.0000000000000004 with violation 7.8e-16 (rounding). No counterexample.
- Referee pass on 3.6 (review4/): no mathematical error. Added: channel lemma holds "unless total ≤ 2 via the bottom
  or top pair's own loss" (mirror step needs k(1/c − 1) < m); §9.6 bracket marked as the m ≤ 1/9 fact; κ = 3 in §9.3 (b);
  t = 0 line in §6; no-double-label stops exactly at 1/8 as written. Channel certificate margin is thin (−6.6e-5,
  worst on the pruning boundary k_L(1/c_L − 1) = m).
- **Version 3.6 released: Theorem A for m ≤ 1/8.** Next bottleneck above 1/8: Q2 (§7) at exactly 1/8, then channel
  triangle ≈ 0.127, band failure 0.13 (certified), (P+) below 0.15.

## Beyond 1/8 (after v3.6)
- **Q2 / S3′ (axis RB, uncapped branch) to m ≤ 1/6 [proved].** Besides E1 = m − L_b ≤ a − k(u − 1) and
  E2 = m − L_l ≤ β − k(1/c − 1) − (k_L − x0 − ks)T, use E4 = total − 2 ≤ k_L + m − k − L_b ≤ k_L − k + a − k(u − 1)
  (from q ≤ 1 − k, Lemma P on LB–RT, and b ≤ 1 − k − L_b). With the fit β ≤ (ks − a)/T, the combination
  E2 + T·E4 + E1/T eliminates a and k_L and equals k·br + mT with −br/T = g(t) and
  g − 1/2 = (1 − c)(s − (1 − c)/2)/s² ≥ 0. So the sum is ≤ T(m − k/2) ≤ 0 when k ≥ 2m, true for m ≤ 1/6.
  Weights 1, T, 1/T are positive, so min(E1, E2, E4) ≤ 0. The case condition β < k(1 − c)c/s is not even used.
  (LP check code/ext0125/q2_lp.py: without E4 the LP max is +1.6e-6 at m = 0.13; with E4 it is < 0 up to 0.18.)
- **Channel triangle to ≈ 0.168 [certified at 0.13 and 0.16, code/ext013/channel_tri_cert.py].** Total > 2 and the top
  pair's loss give x2 < m − k_L(1/c_L − 1), so B′_x ≤ max(0, m − k_L(1/c_L − 1)) + k_L s_L (was m + k_L s_L). The mirror
  step uses x0 < m − k(1/c − 1) in the same way.
- Label lemma to 0.1329 with p > (1 − 2m)/u: (1 − 2m)(1/u − 3/(2u²)) ≤ −0.04289(1 − 2m) ≤ 1/2 − 4m for m ≤ 0.13288
  (1/u − 3/(2u²) increases on [1, √2]).
- Target m ≤ 0.13: band failure certified at 0.13 exactly; hand constants at 0.13: gate 0.2575 < 0.37, (k, k) ∈ K
  0.239, channel step (2) 0.0329, G small t 0.137, caseb κ ≥ 2.846 (analytic t ≤ 0.5: 1.4817 > 1.4794, tight),
  §9.3 (e) 0.7072 < 0.74, (P+) t < 0.008 by hand (0.00268 > 0.00226). Runs started in code/ext013/.
- **Runs at m = 0.13 (code/ext013/), all pass:** plus_cert.py t ≥ 0.04 (708,723 + 79,775 boxes), plus_lowt.py
  t ∈ [0.008, 0.04] (4,820,861 + 964,051), dn_tilt_cert.py (6,131), case_e_cert.py (959), s96_cert.py with m on
  [1/8, 0.13] (6,213), channel_tri_cert.py (35). (★): with only the old rows it fails at 0.13 (62,842 stuck boxes);
  adding |k − k_L| ≤ m, k, k_L ≤ (1 + m)/2 and k + k_L ≤ 1 as linear rows makes both sub-cases pass (1,541 and 663).
- Referee pass on 3.7 (review5/): no mathematical error. Fixed: the mirror step of the channel lemma now states
  x0 < m − k(1/c − 1) and that the certificate applies with roles swapped; case (b)'s analytic part is only for
  t < 0.001 (the 1.4817 > 1.4794 check was unnecessary, and "0.13" is not a limit for it); label lemma to 0.13288.
- Counterexample search, smallest side ≤ 0.13 (code/ext013/search5_m013.py, seeds 61–63, 3,555 climbs): best
  1.99999999999999 after repair; raw 2.0000000000000013 with violation 6.9e-16 (rounding). No counterexample.
- **Version 3.7 released: Theorem A for m ≤ 0.13.** Above ≈ 0.133 the corner labelling of §4 is no longer proved, so a
  new starting point is needed for the rest of the range (up to 1/3).

## Beyond 0.13: a big square spanning an axis (started after v3.7)
- Numerical search (code/span/spanmap.py, 15 min per range, ~50 climbs each): with big square 0 spanning the x-axis,
  best total 1.750 for smallest side in [0.13, 0.18] and 1.877 in [0.16, 0.21]; from 0.2 on the condition is weak
  and equality layouts (total 2) appear. So spanning is far from extremal below about 0.18.
- Capacity beyond a supporting line of a spanning P (Lemma T, maximised over directions and positions;
  code/span/maxcap.py): about 0.395 at m = 0.14, 0.406 at 0.15, 0.416 at 0.16 — above 1/2 − m, so one big square
  may fit next to P.
- Directions with capacity > 1/2 − m (code/span/arcs.py, sampling): at most 2 separate arcs for m ≤ 0.16; up to 4 arcs
  for m ≥ 0.18, but then the three best arc maxima sum to at least 0.23 less than 2 − m − p.
- Plan for a proof of "no spanning big square" to about 0.16: (i) each other big square lies beyond a supporting line
  of P whose direction is in one of at most two arcs; (ii) show two big squares cannot use the same arc (both would
  sit in the same corner region of [0,1]² \ P); then three big squares need three arcs, a contradiction. Step (ii)
  is the missing piece; step (i) needs an interval check over (p, t, position).
- Feasibility (code/span/span4big_n.py, smallest side in [m, m + 0.005], all of squares 0–3 ≥ 1/2 − m, square 0
  spanning the x-axis): no valid layout found for m = 0.14, 0.15, 0.16 (97, 75, 64 climbs); valid layouts exist at
  m = 0.17 (best total 1.721: P side 0.546, tilt 0.278, others 0.325, 0.35, 0.325). With the wider range [m, m + 0.05]
  the (2/3, 1/3, 1/3, 1/3) layout appears from smallest side 0.18. So "a spanning big square leaves room for at most
  two more big squares" is plausible up to about 0.165, and total ≤ 2 holds with a large margin beyond that.
- Structure for a proof (m < 1/6): (a) a big Q cannot pass the left or right vertex of P (slab argument: on columns in
  [x_lo, x_hi] Q is entirely above or entirely below P); (b) Q cannot straddle P's top (or bottom) vertex, because the
  gap to the wall is < 2m < 1/2 − m and a square sitting in the 90° cone above the apex needs height q·u ≥ q;
  so every big Q lies in one of the four corner regions cut off by P's edge lines; (c) a corner region holds at most
  one big square (needs a two-square bound in a right triangle; legs are not balanced, so 3/2·cap is not enough in
  general — use the actual legs); (d) at most two corner regions have room for a big square (sampled for m ≤ 0.16;
  needs an interval check over p, t and P's position). (c) and (d) are the open pieces.
- For (c): Lemma P gives, for two big squares Q1, Q2 in the same corner region, disjoint sub-intervals of lengths q1, q2
  inside their projections on x or on y, so q1 + q2 ≤ the region's extent on that axis. For the top-left region of a
  '+' tilted P: x-extent ≤ T_x = x_lo + pc, y-extent ≤ 1 − ℓ(0) with ℓ the top-left edge line. Plain extents are
  borderline (x_lo + pc can exceed 1 − 2m), so the scheduled pair must also be fitted under the sloped edge (the
  square on the right sits higher). Open: the part of a big square that dips into the wall strip x < x_lo below L.
- (c) via plain projections fails (code/span/region_ext.py): edge regions of a spanning P with capacity > 1/2 − m can
  reach the full side length on one axis and exceed 1 − 2m by up to 0.05–0.12 on the other, so Lemma P's extent bound
  does not exclude two big squares in one region. Next idea: a two-square bound inside the region that uses the slope
  of P's edge (the second square must sit higher), or a box-by-box certificate in (p, t, x_lo, y_lo) that two squares
  of side 1/2 − m cannot be placed (e.g. via separating-direction LP relaxations as in the (★) certificates).
- **No spanning big square up to m = 0.16 [certified, code/span/span_cert.py, 64 t-parts each for m ∈ [0.13288, MT],
  MT = 0.14, 0.15, 0.16, all ALL OK; the p box was fixed to the m = 0.14 range in that run, so the final run at 0.16 with p ∈ [0.34, 0.58]: 2,015,064 boxes, ALL OK].** Argument (total > 2, P big, x-window [x_lo, x_lo + w] with x_lo < m and
  x_lo + w > 1 − m, type '+' by mirror): (1) each other big square Q meets the slab of columns [x_lo, x_hi] (its window
  is longer than m) and lies entirely above or entirely below P there (a segment in the slab from above to below P
  crosses P). (2) In the wall strips Q dips at most dip = m²/√((1/2 − m)² − m²) below the end vertex (lowest vertex
  v in the strip: Q's lower-right edge at angle φ must reach column x_lo above L, and sin φ ≤ v_x/q < m/(1/2 − m)).
  (3) Squares on one side have total area at most that side's area (closed form via trapezoids). (4) A square below P
  is separated by a line with n_y ≤ 0, so its side is at most max over those directions of the Lemma-T capacity, which
  has the closed form max of (c x_lo + s y_lo + pcs)/u and (s(1 − x_lo − ps) + c y_lo)/u (and mirror forms above).
  Cases 2 + 1 and 3 + 0 then contradict q1² + q2² ≥ (q1 + q2)²/2, q1 + q2 > 2 − m − p − q3, q > 1/2 − m.
  So the label lemma holds to m ≤ 0.16 (was 0.13288).
- Plan v3.8 (m ≤ 0.14): rerun at 0.14 the band-failure certificates (dbl, no-triple), (P+) (t ≥ 0.04 and
  t ∈ [0.004, 0.04]; hand bound below 0.004), (★), dn_tilt, case_e, s96 up to 0.14; hand constants at 0.14 are fine
  (channel step (2) margin 0.013).
- Adjacent double failure at 0.14: the reduced certificate gets stuck (t ≈ 0.49, t_l ≈ 0.39, k ≈ 0.38, k_l ≈ 0.52,
  k_r ≈ 0.48). Fix: total = m + (k + k_l) + (k_r + q) ≤ m + (k + k_l) + 1 − L_r, so a failing pair's loss may be taken
  as max(L′, 1 − sum of its two sides). With that, dbl_reduced_cert.py passes at 0.14 (code/ext014/).
- (★) at 0.14: with the old rows it fails (t, t_L ≈ 0.75). Added row k(1/c − 1) + k_L(1/c_L − 1) ≤ m (else the bottom and
  top pairs' own losses give total ≤ 2); then sub 1 passes (2,013 boxes) and sub 2 passes (411).
- dn_tilt at 0.14: false without the same condition (cases (ii)/(iii) at t = t_L = π/4, k ≈ 0.365, k_L = 0.5);
  with the prune k(1/c − 1) + k_L(1/c_L − 1) ≥ m ⇒ closed, it passes (2,905 boxes).
- no_triple part 0 at 0.14: 4,393,915 boxes, all OK. (P+) t ∈ [0.004, 0.04], type '+': 7,109,079 boxes OK; type '−'
  exceeded 8M boxes in one run, rerun in three t pieces (plus_lowt_part.py).
- Counterexample search, smallest side ≤ 0.14 (code/ext014/search5_m014.py, seed 71, 1,187 climbs): best 1.99999999999999; raw 2.0 with violation 4.7e-16. No counterexample.
- no_triple at 0.14 with the sum prune (k1 + k2 + k3 + k4 ≤ 2 − m closes the box): 132,593 + 205,085 + 402,379 +
  458,161 boxes, all OK (without the prune part 0 alone took 4.4M boxes and parts 1–2 ran for hours).
- (P+) small t at 0.14: the hand bound with k-dependent g = kc/(1 + c) − m and b ≤ min((1 + m)/2, k + m) covers
  t < 0.0081 (grid check small_t_hand.py; RHS written kc·tan(t/2)); certificates cover the rest ('+' [0.004, 0.04]:
  7.1M boxes; '−' [0.0081, 0.04] in pieces: 277 + 329 + 1,288,715 + 7,652,601 + 2,001,719). A single run on
  [0.004, 0.01] or [0.008, 0.009] ran for hours, while the pieces [0.0081, 0.0085] and [0.0085, 0.009] took seconds
  (depth-first order).
- Referee pass on 3.8 (review6/): no error for m ≤ 0.14. The 0.16 claim for no-spanning needed the p box widened
  (rerun: 2,015,064 boxes OK). Text fixes: end directions and n_y ≤ 0 reason in §4 (4); (★) now proves "(★) or total ≤ 2".
- **Version 3.8 released: Theorem A for m ≤ 0.14.** Next limits: channel step (2) and both top-vertex steps at
  ≈ 0.146, (P+) below 0.15, no-spanning certified to 0.16.

## Version 3.9 notes (2026-12-23)
- (P+) at m = 0.145 without new rows fails near k = 1/2 − m, b = 1/2, t ≈ 0.46, τ ≈ 0.35 (margin crosses 0 at m ≈ 0.1445).
  Fixed by k + b > 1 − m and b − k < m − b(1/c′ − 1) (right pair's own loss with q ≤ 1 − b). Numerical margin with
  the rows: 0.0012 at m = 0.145, 0.0009 at m = 0.15 (t ≥ 0.04). The same rows make the low-tilt pieces far smaller
  ([0.007, 0.008]: 826 boxes instead of hours).
- Hand steps widened: §5 step 2 to 0.1621 (k + k_l ≤ 1); §6 top vertex and §9.6 σ_ℓ < 0 to (2 − √2)/(6 − 2√2) ≈ 0.1847
  (projection on the direction of C's separating edge gives D ≤ m sin β; for §9.6 a separating line through C's lowest
  vertex with slope max(−T, −cot φ)); channel step (2) to 1/4 and §9.3 (e) to 1/5 (ks ≤ (k/c)/2 with own losses).
- At m = 0.15 the double band-failure check (§5) gets stuck near t = 0.54, t_l = 0.40, t_r = 0.39, k = 0.396,
  k_l = k_r = 0.498: there m + k + k_r + 1 − τ_Y is exactly 2, so a further loss is needed (next step).
- The small-t (P+) hand bound at t = 0.0055 fails at m = 0.15; the low-tilt certificate must start lower there.
