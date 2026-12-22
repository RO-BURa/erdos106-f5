# Five squares in the unit square with exactly one tilted square

Made with AI assistance. Draft, 2026-12-21.

## 1. Problem and known results

Let f(n) be the largest total side length of n squares (any sizes, any rotations) with pairwise disjoint interiors inside the unit square. Erdős problem #106 asks whether f(k² + 1) = k.

- f(5) = 2 is attributed to D. J. Newman (personal communication to Erdős); no published proof is known to us.
- Axis-parallel squares: Baek, Koizumi and Ueoro (arXiv 2411.07274) prove g(k² + 1) = k when all squares are axis-parallel.
- Haobo Yang (arXiv 2608.13595, "Three Squares in a Rectangle") proves, with arbitrary rotations, that every five-square packing of the unit square that has an axis-parallel guillotine cut has total side length at most 2.
- For k ≥ 4 the conjecture is false (17 squares with total about 4.000124 exist).

This note treats five squares of which exactly one, T, is tilted.

## 2. Setting and notation

T has side s and angle t ∈ (0, π/2); c = cos t, σ = sin t, u = c + σ. By reflection we may assume t ≤ π/4.
The bounding box of T is [x0, x0 + B] × [y0, y0 + B] with B = s u.
The box minus T consists of four right triangles ("corner triangles"); in the bottom-left and top-right corners the horizontal leg is sσ and the vertical leg is sc, in the other two corners the legs are swapped.

Constants:
- φ(t) = (1 − c)(1 − σ)/(c + σ) = (u − 1)²/(2u),
- s′ = s(1 + φ),
- e′ = B − s′ = s cσ/u.

Identity: B − s − sφ = e′.

An axis-parallel square that meets the box but not T lies in one corner triangle region. Its part inside the box is contained in a rectangle anchored at that box corner, with far corner at offsets (p, r) ("piece"). The point (p, r) lies in the triangle, for example p/(sσ) + r/(sc) ≤ 1 at the bottom-left corner.

## 3. Main statements

**Theorem (conjectured sharp value; computational evidence).** With exactly one tilted square, total ≤ 2 − sφ(t), at least for s ≤ 0.45. Equality holds for: three large axis squares in three cells of a 2 × 2 arrangement, and T with one small axis square in the fourth cell.

**Theorem A (proved by hand).** Total ≤ 2 − sφ(t) whenever one of the following certificates applies:
- (a) the strip theorem (Theorem 1*, §4.3),
- (b) a balanced four-sides bound (§4.5),
- (c) the chain lemma (§4.4).

**Theorem B (computer-assisted, interval relaxation).** For every s ∈ [0.02, 1] and t ∈ [0.02, π/4], together with the mirror range t ∈ [π/4, π/2 − 0.02], every layout admits a certificate (a), (b) or (c) with margin 0.95·sφ(t). Hence total ≤ 2 − 0.05·sφ(t) < 2.
See §5 for exactly what was computed and what is not yet rigorous.

**Corollary.** In that parameter range, five squares with exactly one tilted square have total < 2.

## 4. Proved ingredients

### 4.1 Two squares (Erdős)

Two squares with disjoint interiors in the unit square have sides summing to at most 1.

### 4.2 Tilted pair lemma

A square of side a tilted by t and an axis-parallel square of side b with disjoint interiors in the unit square satisfy a + b ≤ 1 − aφ(t).

Proof. If the two are separated by a side line of T's box, then b ≤ 1 − a u, which is smaller. Otherwise the axis square lies beyond one edge line of T, say the bottom-left one. Its top-right corner is at offsets X, Y ≥ 0 from the box corner, with X/(aσ) + Y/(ac) ≤ 1, and it fits in the unit square only if b ≤ (1 − a u) + min(X, Y). The largest value of min(X, Y) on that segment is a cσ/u. The other edges are symmetric. The bound is attained.

### 4.3 Strip theorem (Theorem 1′ and Theorem 1*)

The proof modifies the line-counting proof of Koizumi–Ueoro.

Let the "free length" of a vertical line be 1 minus the length covered on it by the axis-parallel squares.

**Statement.** If some vertical strip J of width a ≥ s has free length ≥ a on every line through J (or the same holds for a horizontal strip), then total ≤ 2 + s − a. With a = s′ this gives 2 − sφ.

**Proof.** Use the lines x = α + j/2, j = 0, 1, with α uniform in [0, 1/2). For an axis square, m is the number of lines meeting its x-projection; for T, m is the number of lines meeting J. The expected total of m equals 2·(sum of axis sides + a).

If the total exceeded 2 + s − a, some α would give Σ m ≥ 5. On each line, give T the free part of the line. The free parts and the chords of the axis squares are disjoint, so all chords on a line sum to at most 1.

Per-square inequality d ≤ chords + (1 − m)/2:
- axis squares: as in Koizumi–Ueoro;
- T with m = 0: J contains no line point, so a ≤ 1/2;
- T with m ≥ 1: chords ≥ m·a, and m ≥ 2 forces a > (m − 1)/2.

So, with a in place of s, a ≤ chords + (1 − m)/2. Summing gives a contradiction.

### 4.4 Chain lemma

If three of the five squares have pairwise disjoint x-projections (or y-projections), those three sides sum to at most 1. The other two sides sum to at most 1 by §4.1.

With one tilted square the bound improves when T is not among the three: the remaining pair contains T, so §4.2 gives total ≤ 2 − sφ.

### 4.5 Four-sides bounds

Write L = x0, R = 1 − x0 − B, D = y0, U = 1 − y0 − B, so L + R = D + U = 1 − B.

Each axis square Q gets bounds from where it sits:
- If Q avoids the box, it lies left of, right of, below or above it, so d ≤ L, R, D or U.
- If Q enters the bottom-left corner with piece (p, r), then d ≤ L + p and d ≤ D + r. The other corners are similar.

Choose one bound per square so that L and R are used equally often, and D and U are used equally often. Then the four axis sides sum to at most 2 − 2B + P, where P is the sum of the pieces used. When P ≤ B + e′, the total is at most 2 − sφ.

### 4.6 Corner and single-piece lemmas, and case R′

**Single-piece lemma.** Every piece has p ≤ e′ or r ≤ e′, because (e′, e′) lies on the hypotenuse.

**Corner lemma.** The squares in one corner triangle (any number, any shapes) block columns of total width at most e′, and rows likewise. In more detail: on a blocked column the free length is below s′.

**Consequence.** With one square per entered corner and at most two entered corners, Theorem 1* applies, except in case R′: two adjacent corners, both pieces deeper than e′ perpendicular to the shared side, with thicknesses adding to more than e′.

**Case R′ is closed by hand.** Take Q1 in the bottom-left corner and Q2 in the top-left corner; the forced column passes through both, and X, Y are the other two squares.
- A forced row and a forced column exist.
- X lies on the forced row, hence left or right of the box.
- In every arrangement of Y, either a balanced four-sides bound applies, or three squares form a chain.
- One extra arrangement (X below Q2, Y above Q1 and right of Q2) uses dX + d2 ≤ 1, d1 ≤ D + r1 and dY ≤ U. This gives total ≤ 2 + s − B + r1 ≤ 2 − sφ, since r1 ≤ e′.

The full case list is in the working notes, Eighteenth attempt.

## 5. The computer-assisted covering (Theorem B)

Scripts:
- `code/cert_interval2.py` (current version), `code/cert_interval.py` (first version, used for 598 boxes);
- drivers `code/driver.py`, `code/driver2.py`, `code/driver3.py`.

Results: `results/cover_main_s005_045_t005_pi4.json` (712 boxes), `results/cover_ext.json` (190 boxes), `results/cover_smallt.json` (60 boxes).

The 962 boxes tile [0.02, 1] × [0.02, π/4] without gaps or overlaps. This was checked by summing box areas and by testing 300,000 random points.

For a box s ∈ [s1, s2], t ∈ [t1, t2] the script builds a mixed-integer linear relaxation of the event:

> "a layout of T and four axis squares in which every certificate fails by more than the margin".

Concretely:
- each of 18 strips (9 positions per axis) contains a line with free length below the strip width;
- every balanced four-sides bound exceeds its target;
- no three axis squares form a chain.

How the relaxation is built:
- s is a variable.
- Each product s·f(t) (for f = cos t + sin t, sin t, cos t, φ, cos t·sin t) becomes a variable. Its bounds are linear in s and w = s·(t − t1); w is bounded by the four McCormick inequalities on [s1, s2] × [t1, t2].
- The bounds on s·f(t) use the range of f′ on [t1, t2], and, when f is concave or convex there, its chord and three tangent lines.
- The first version used plain box-wide bounds on every coefficient and a constant margin η = 0.95·s1·φ(t1) per box. That proves total ≤ 2 − sφ + η ≤ 2 − 0.05·sφ, the same conclusion.
- The current version uses the margin 0.95·s·φ(t) as a variable expression.
- Each axis square gets one of eight types (left, right, below, above the box, or one of the four corners). The type only limits which bounds the certificates may use, so the relaxation is conservative.

If the relaxation is infeasible, every layout in the box has a certificate, and the total is at most 2 − 0.05·sφ.

Status of rigour:
- The relaxation is sound by construction. The derivative ranges and concavity on each interval are read from a grid of 4001 points; the functions involved are smooth and simple, but this step is also not formally certified.
- Infeasibility is decided by the floating-point MILP solver HiGHS (default tolerances, about 1e-6 to 1e-7). It is not an exact rational certificate.
- The margin s·φ(t) is at least 1e-4 in 939 of the 962 boxes. In the 23 boxes where it is smaller (all with t < 0.05 or s < 0.05; smallest value 3.8e-6) the solver tolerance is not far below the margin, so those boxes are numerically delicate.
- Not covered: s < 0.02 or t < 0.02 (and the mirror range). There the margin sφ tends to 0; a separate second-order argument is needed.

Grid evidence at fixed (s, t) (floating point, margin 1e-4; `code/cert_search.py`): no escaping layout at 113 of 114 grid points with s from 0.02 to 0.9.

## 6. Relation to Yang's guillotine result

The extremal layouts in §3 have a guillotine cut, so Yang already gives total ≤ 2 for them. The contribution here is twofold:
- the sharp value 2 − sφ(t) with one tilted square;
- a treatment that does not need a guillotine cut.

For f(5) = 2 in general, it would suffice to handle layouts without an axis-parallel guillotine cut. Even then, layouts close to guillotine layouts come arbitrarily close to the extremal values.

## 7. What remains for f(5) = 2

Open items:
- One tilted square: the ranges listed in §5, and an exact-arithmetic version of the covering.
- Two tilted squares.
- Three to five tilted squares. Fixed-angle exact models were checked at sample angles; one sample, (0.6, 0.3, 1.3), and small mixed tilts are undecided.

Update in version 2: `CORNER.md` proves the Corner Lemma by hand, for one square of any size and tilt with four axis-parallel corner squares. That configuration no longer needs the covering of §5, including its small ranges. `CORNER.md` §3 also reduces f(5) ≤ 2, for any number of tilted squares, to one statement (G4) that is checked numerically only.
