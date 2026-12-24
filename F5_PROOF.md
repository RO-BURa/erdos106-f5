# f(5) ≤ 2 for five squares in the unit square: proof draft

Prepared by AI Assistant (calculations, computer checks and writing). Version 3.9, 2026-12-23. Not yet reviewed by anyone outside this project.

Erdős problem #106 asks for f(n), the largest total side length of n interior-disjoint squares (any rotations) in the
unit square. The value f(5) = 2 is attributed to D. J. Newman (personal communication to P. Erdős, see
erdosproblems.com/106); no published proof is known to us. This file assembles a proof of f(5) ≤ 2 **for every layout
whose smallest square has side m ≤ 0.1449**, and records exactly what is still open for m > 0.1449. (Versions 3.0/3.1 had
the threshold m\* = 3/2 − √2 ≈ 0.0858, versions 3.2/3.3 had 1/10, versions 3.4/3.5 had 1/9, version 3.6 had 1/8, version 3.7 had 0.13, version 3.8 had 0.14. Version 3.4 added a
branch for wall pairs without a common band (§5); version 3.6 replaces two width bounds by sharper hand arguments
(§6, §9.6), uses the top pair's loss in the channel lemma, and certifies §9.6 case (b) without the claim X ≥ G. Version 3.7 adds a
diagonal-pair bound to §7 (valid to m ≤ 1/6), sharpens the channel lemma, writes out the no-double-label step to
m ≈ 0.1329, and re-runs the certificates at m = 0.13. Version 3.8 proves that no big square spans an axis up to m = 0.16
(§4, a new area argument), adds the sum of a failing pair's sides to §5, adds the bottom and top pairs' own losses to
the double-notch checks, and re-runs the certificates at m = 0.14. Version 3.9 extends the §9.6 certificate to all
tilts, adds the right pair's own loss to (P+) (§8), widens five hand steps that stopped at 0.146–0.148 (§5 step 2,
§6 top vertex, the channel step (2), §9.3 (e), §9.6 σ_ℓ < 0), and re-runs the certificates at m = 0.145. A few box ends in the scripts are
floats that fall about 1e-16 below 0.145, so the theorem is stated for m ≤ 0.1449, which the runs cover with room
(every check is monotone in m in the favourable direction). The certificates for this version are in
`code/g4/cert_m0145/`, see its README.)

Status marks used below:
- **[proved]**: hand proof written here (or in `CORNER.md` / `PROOF.md`);
- **[certified]**: finite interval-arithmetic check with outward rounding (mpmath `iv`, 80 bits; 60 bits in
  `dbl_reduced_cert.py` and `no_triple_fail_cert.py`), script named;
- **[numerical]**: computer evidence only, not part of the proof.

---

## 0. Overview and status

| Step | Content | Status |
|---|---|---|
| §2 | Lemma P (any two disjoint squares can be scheduled on the x- or y-axis) | proved |
| §3 | Lemma R, Corner Lemma, reduction to G4 | proved (`CORNER.md`) |
| §4 | Size facts and label lemma under total > 2, m ≤ 0.1449 | proved |
| §5 | Chord bands, pair losses, wall-pair lemma or band-failure branch | proved + certified |
| §6 | Where the smallest square C can block a corner (G4′ classification) | proved |
| §7 | Corner case S3′ | proved + certified (G, Q2) |
| §8 | Notches with C axis-parallel: (P+), S1, S2, double notch, (★) | proved + certified ((P+), dn_tilt, (★)) |
| §9 | Notches with C tilted: Vertex Lemma, type '−' scheme, straightening | proved + certified (case (b)) |
| §10 | Range m ≤ 0.1449 closed | proved, given §2–§9 |
| §11 | Smallest side m > 0.1449 | **open** (numerical evidence only) |

**Theorem A (this draft).** Let five interior-disjoint squares (any rotations) lie in [0,1]², with smallest side
m ≤ 0.1449. Then the sum of their sides is at most 2.

Everything for m ≤ 0.1449 is closed, including the straddle at the top vertex of a type '−' square (§9.6), which was
found missing while this file was being written and is now proved.

---

## 1. Notation

- A square K of side k has *tilt* t ∈ [0, π/4] after a symmetry of the unit square; s = sin t, c = cos t, T = tan t,
  u = c + s. Its axis projections (windows) have length ku.
- *Orientation type*: '+' if the bottom vertex is at x0 + ks (x0 = left edge of the bounding box), '−' if it is at
  x0 + kc. A diagonal reflection exchanges the two types.
- *Full-chord band* of K: heights h ∈ [y0 + ks, y0 + kc] (y0 = bottom of the bounding box). Every horizontal chord
  there has length k/c. Vertical bands are defined the same way.
- C is the smallest square, side m. The four others are the *big* squares.

---

## 2. Lemma P (pair scheduling) [proved]

**Lemma P.** For two disjoint squares A, B (any tilts) there is an axis (x or y) and an order such that disjoint
sub-intervals of lengths a and b can be chosen inside their projections on that axis. In particular a + b ≤ 1.

The proof (separating-axis normalisation and two cases β ≤ α, β > α, using the identity
tan α·s_A − a(1 − c) = a(1 − c)(1 − s)/c ≥ 0, with s_A = a(u − 1)) is written out in `NOTES_full.md`, section "Lemma P (pair scheduling) — PROOF".

Consequences under **total > 2**: every three squares sum to more than 1 (the other two sum to ≤ 1), so no triple can
be scheduled on one axis, there is no axis 3-chain, and, by Yang (arXiv 2608.13595, Corollary 11, §5: an axis-parallel
line that avoids the interiors of all five squares and separates them into two nonempty subfamilies), no guillotine
cut. (Yang's corollary is not needed for Theorem A; it is quoted only for context.)

---

## 3. Lemma R, the Corner Lemma and the reduction to G4 [proved]

See `CORNER.md` §1–§3. In short:

- **Corner Lemma.** C of any size and tilt, plus four pairwise disjoint axis squares at the four corners, each disjoint
  from C, have total ≤ 2.
- **G4′ criterion.** Suppose the big squares carry the four corner labels (§4), with sides k_q at corners q. If for
  every q the axis square S_q = side k_q at corner q is interior-disjoint from C, then total ≤ 2. (The S_q are pairwise
  disjoint because any two big sides sum to ≤ 1 by Lemma P.)

So under total > 2, C must meet some S_q. Sections 5–9 show that this is impossible when m ≤ 0.1449.

---

## 4. Size facts and the label lemma [proved]

Assume total > 2 and let s1 ≥ s2 ≥ s3 ≥ s4 ≥ m be the sides.
- **Size facts.** Any two big sides sum to at most 1 (Lemma P), so any three big sides sum to at most 3/2, and each
  big side p exceeds 2 − m − 3/2 = 1/2 − m. The other three big sides are each at most 1 − p and sum to more than
  2 − m − p, so p < (1 + m)/2, every other big side exceeds p − m (two big sides differ by less than m), and any two
  big sides sum to more than 1 − m. At m = 0.145 the big sides lie in (0.355, 0.5725).
- **No double label [proved for m ≤ 0.13288, proved + certified for m ≤ 0.16].** Let m ≤ 0.16. No big square P (side p, tilt t) has an x-window that starts before m
  and ends after 1 − m. Otherwise pu(t) > 1 − 2m, and since its x- and y-windows both have length pu(t) and lie in
  [0, 1], its centre c_P is within m of o = (1/2, 1/2) in both coordinates. Take another big square Q and a line
  separating P from Q, with unit normal n (angle ψ) pointing to Q. By Lemma T (`NOTES_full.md`, "Central bound B(D)
  and Lemma T"), q ≤ (hi(ψ) − h_P(ψ))/u(ψ) with hi(ψ) = n·o + u(ψ)/2 and h_P(ψ) = n·c_P + (p/2)u(ψ − t). Since
  n·(o − c_P) < m·u(ψ) and u(ψ) ≤ u(t)·u(ψ − t) (a rotation by t multiplies the ℓ1 norm by at most u(t)),
  q < 1/2 + m − p/(2u(t)) for each of the other three big squares. Their sum exceeds 2 − m − p (total > 2), so
  3/2 + 3m − 3p/(2u) > 2 − m − p, i.e. p(1 − 3/(2u)) > 1/2 − 4m. The left side is negative because u ≤ √2 < 3/2,
  and the right side is ≥ 0 for m ≤ 1/8, a contradiction. For 1/8 < m ≤ 0.13288 use also p > (1 − 2m)/u (the window
  pu exceeds 1 − 2m): since 1/u − 3/(2u²) increases on [1, √2] (derivative (3 − u)/u³ > 0), the left side is at most
  (1 − 2m)(1/√2 − 3/4) ≤ −0.04289(1 − 2m), which is ≤ 1/2 − 4m for m ≤ 0.13288. (Version 3.2 used q > 1/2 − m
  instead and stopped at 1/10.)
  For 0.13288 < m ≤ 0.16 [proved + certified]: let P be of type '+' (mirror x ↦ 1 − x otherwise), with x-window
  [x_lo, x_hi], x_lo < m, x_hi = x_lo + w > 1 − m, w = pu, and y-window [y_lo, y_lo + w]; its vertices are
  B = (x_lo + ps, y_lo), R = (x_hi, y_lo + ps), T = (x_lo + pc, y_lo + w), L = (x_lo, y_lo + pc).
  (1) Every other big square Q has an x-window longer than m, so it meets the columns [x_lo, x_hi]; on those columns
  it lies entirely above P or entirely below P (a segment in that slab from a point above P to a point below P meets P).
  (2) Q above P can dip into the wall strip x < x_lo at most dip = m²/√((1/2 − m)² − m²) below L: if Q's lowest vertex v
  lies in the strip, Q's lower-right edge (angle φ) must reach the column x_lo above L, and Q's leftmost point
  v_x − q sin φ ≥ 0 gives sin φ < m/(1/2 − m). The same at R and, for Q below P, upward.
  (3) So the big squares above P have total area at most A_up = x_lo(1 − max(0, L_y − dip)) + (1 − x_hi)(1 − max(0,
  R_y − dip)) + w − [pc(L_y + T_y) + ps(T_y + R_y)]/2, and similarly A_dn below P.
  (4) A big square below P is separated from P by a line whose normal n (pointing to Q) has n_y ≤ 0 (with n_y > 0 the
  line would put Q above P on an interior column of the slab, where P's chord has positive length), so by Lemma T its
  side is at most cap_dn = max((c x_lo + s y_lo + pcs)/u, (s(1 − x_lo − ps) + c y_lo)/u). These are the Lemma-T
  capacities maximised over the down-left and down-right directions: writing n ∝ −(λ, 1 − λ), resp. (λ, −(1 − λ)),
  the capacity is the minimum over P's vertices of a linear function of λ, attained at B or L (resp. B or R), and its
  maximum is at the crossing λ = c/u (resp. s/u). The end directions give y_lo, x_lo and 1 − x_hi, which are at most
  these values (cap_DL ≥ x_lo, cap_DR ≥ y_lo since 1 − x_lo − ps − y_lo ≥ pc − x_lo > 0). Similarly
  cap_up = max((s x_lo + c(1 − y_lo − pc))/u, (c(1 − x_lo − pc) + s(1 − y_lo − w))/u).
  (5) If two of the three other big squares are above P and one below: q1² + q2² ≤ A_up with
  q1 + q2 > max(1 − 2m, 2 − m − p − min((1 + m)/2, cap_dn)); if all three are above: q1² + q2² + q3² ≤ A_up with
  q1 + q2 + q3 > max(3(1/2 − m), 2 − m − p); likewise below. Each case contradicts
  A_up < (q1 + q2)²/2, A_up < (q1 + q2 + q3)²/3 [certified: `code/g4/cert_m0145/span_cert.py`, boxes in
  (p, t, x_lo, y_lo, m) with m ∈ [0.13288, 0.16] and p ∈ [1/2 − 0.16, (1 + 0.16)/2], 64 parts, 2,015,064 boxes, none open].
  The same holds for y-windows.
- **Label lemma.** Let m ≤ 0.16. For two big squares P, Q scheduled on an axis with P first, P's window starts before
  1 − (p + q) < m and Q's window ends after p + q > 1 − m. By the previous item a big square cannot do both on one
  axis. Labelling each big square L/R on x and B/T on y and checking all six pairs, the four big squares carry the
  labels LB, RB, LT, RT exactly once, and each bounding box lies within m of the two walls of its own corner (offsets
  x_i, y_i ∈ [0, m]). (Versions 3.0/3.1 used instead pu ≤ (1/2 + m)√2 < 1 − 2m, which is exactly m < m\*. With the
  sharper size fact the same one-line argument gives pu < (1 + m)/√2 < 1 − 2m for m < (√2 − 1)/(1 + 2√2) ≈ 0.108,
  an independent second proof; at m = 0.1 the window is shorter than 0.778 < 0.8.)
- A big square's window starts at or after m at the far side: a square without the L label has an x-window starting
  at ≥ m, by the definition of the labels.

From now on sides of big squares lie in (1/2 − m, (1 + m)/2) ⊂ (0.355, 0.5725), and two of them differ by less
than m. Each certificate states the size range it uses; all are supersets of these ranges.

---

## 5. Chord bands and pair losses [proved]

**Chord band.** For a square of side k, tilt t, every horizontal chord at height h ∈ [y0 + ks, y0 + kc] has length
k/c, with left end x0 + (y0 + kc − h)·T (type '+'; type '−' is the mirror).

**Pair loss.** If LB and RB have a common band height h, the row y = h gives k/c + b/c′ + (gaps) ≤ 1, i.e.
k + b ≤ 1 − L_b with

  L_b = x0 + x1 + k(1/c − 1) + b(1/c′ − 1) + (LB's left gap at h) + (RB's right gap at h).

The same for the top pair (L_t), left pair (L_l), right pair (L_r) and the diagonals. With the other pairs ≤ 1
(Lemma P): **total ≤ 2 + m − L_b − L_t** and **total ≤ 2 + m − L_l − L_r**.

**Wall-pair lemma (m ≤ 1/10) [proved + certified].** *Let X (side k, tilt t) and Y (side k_l, tilt t_l) be
disjoint big squares, X within m of the bottom-left corner and Y within m of the top-left corner. Their vertical
full-chord ranges I_X = [x0 + ks, x0 + kc] and I_Y = [x2 + k_l s_l, x2 + k_l c_l] intersect.* (By rotation and
reflection the same for every wall pair.)

*Proof.* By y ↦ 1 − y it suffices to exclude x0 + ks > ξ := x2 + k_l c_l. Put d = ξ − x0 ≥ k_l c_l − m =: A > 0.
1. ξ ≥ (1/2 − m)/√2 > m ≥ x0 and ξ < x0 + ks, so on the column x = ξ the lower boundary of X lies on its lower-left
   edge (height ≤ m + kc) and its upper boundary on its upper-left edge.
2. Y's chord on this column is full (length k_l/c_l). It cannot lie below X's chord: its top would be at least
   1 − m − k_l·s_l(c_l − s_l)/c_l ≥ 1 − m − 0.2258·k_l (max of s(c − s)/c on [0, π/4] is 0.22571), and this would
   have to be ≤ m + kc, i.e. 1 − 2m ≤ kc + 0.2258·k_l ≤ (1 + m)/2 + 0.2258·(1 − m)/2 (k ≤ (1 + m)/2 and k + k_l ≤ 1
   by Lemma P), false for m < 0.1621. (Versions up to 3.8 bounded both sides by (1 + m)/2, valid to 0.148.)
3. So 1 ≥ X_top(ξ) + k_l/c_l with X_top(ξ) ≥ kc + dT (type '+') or ks + d·cot t (type '−'), and A ≤ d < ks.
   For m ≤ 0.1 both right sides, with d replaced by A, exceed 1 [certified: `code/g4/cert/wall_pair01_cert.py`,
   597 + 165 boxes]. Contradiction. ∎
The lemma itself is false from m ≈ 0.112 (exact-geometry family in `NOTES_full.md`), so for 1/10 < m ≤ 0.1449 the
following branch replaces it.

**Band-failure branch (m ≤ 0.1449) [proved + certified].** Call a wall pair *failing* if its full-chord ranges are
disjoint. Steps 1–2 above do not use the conclusion and hold for m < 0.1621.
- *Three or more failing pairs* are impossible [certified: `code/g4/cert_m0145/no_triple_fail_cert.py`, m = 0.145,
  eight variables, 2,605,562 boxes in four parts, none open; since 3.8 boxes with k1 + k2 + k3 + k4 ≤ 2 − m are
  closed at once, since then total ≤ 2]. So at most two pairs fail, and the remaining
  cases are: one failing pair, two opposite failing pairs, two adjacent failing pairs. In each, the pairs that do not
  fail have common bands.
- *One failing pair, or two opposite ones.* Say LB–LT fails with LB's range beyond LT's. With d as above,
  x0 ≥ k_l c_l − d, and d is bounded by d < ks and step 3's column inequality. Then
  F = k_l c_l − d + k(1/c − 1) + k_l(1/c_l − 1) − m ≥ 0 for every admissible d [certified:
  `code/g4/cert_m0145/single_fail_cert.py`, m = 0.145, 1,251 + 649 boxes; the other orientation is the mirror y ↦ 1 − y].
  So x0 + k(1/c − 1) + x2 + k_l(1/c_l − 1) ≥ m, and since the bottom and top pairs have bands, the bound
  total ≤ 2 + m − L_b − L_t with L_b ≥ x0 + k(1/c − 1), L_t ≥ x2 + k_l(1/c_l − 1) gives total ≤ 2. (If the
  right pair fails too, this needs no band on it: the left pair alone forces L_b + L_t ≥ m.)
- *Two adjacent failing pairs* (LB–LT and LB–RB). On the column at the end of the partner's band the partner's chord
  is full and LB's is partial, which gives k + k_l ≤ 1 − L′ with L′ ≥ LA := kc − k + (k_l c_l − m)T + k_l(1/c_l − 1)
  (LB type '+'; with ks and cot t for type '−'; the orientation is possible only if k_l c_l − m < ks and step 3's
  column inequality allows d = k_l c_l − m). With the band losses of the other two pairs (≥ τ_RB = b(1/c′ − 1) and
  ≥ τ_LT respectively): total ≤ 2 + m − L′_left − τ_RB and total ≤ 2 + m − L′_bottom − τ_LT, and
  max(L′_left + τ_RB, L′_bottom + τ_LT) ≥ m. Here L′_left may be replaced by max(L′_left, 1 − k − k_l), because
  total = m + (k + k_l) + (k_r + q) ≤ m + (k + k_l) + 1 − τ_RB, and likewise for the bottom pair; without this the
  check fails at m = 0.14. Each failing pair is taken at the smaller of its two orientations
  that are not excluded, the partners' types are free, and the bottom pair is read after the diagonal reflection,
  which swaps the roles of the two pairs and flips LB's type [certified: `code/g4/cert_m0145/dbl_reduced_cert.py`, m = 0.145, 448,406 boxes, sizes and
  tilts only (offsets only help and are dropped), all type combinations, none open].
So for m ≤ 0.1449 either all four wall pairs have common bands, or total ≤ 2 already. From here on the bands exist.

**Gate fact [proved].** On a common band line, RB's chord lies to the right of LB's: LB's chord starts at
x ≤ m + k·max(c − s)T ≤ 0.145 + 0.5725·0.2257 = 0.275 < 0.355 ≤ b/c′.

---

## 6. Where C can block a corner (criterion G4′) [proved]

The Corner Lemma needs only that S_q is disjoint from C. For K = LB:
- **(k, k) ∈ K.** In type '+' frame coordinates a1 = k(c + s − sc) − x0c − y0s and a2 = k(c − s + s²) + x0s − y0c both
  lie in [0, k] as soon as m ≤ k·min{0.6464, 0.7071, 0.6997}, i.e. m ≤ 0.355·0.6464 = 0.229 (upper bounds use (1 − c)(1 − s) ≥ 0 and
  c(1 − c) ≤ s). Type '−' by the diagonal reflection. So (0, k)² \ K lies beyond K's lower-left, top-left or lower-right
  edge line.
- **Classification of C (any tilt φ) by the separating-axis theorem:**
  1. C beyond K's lower-left edge: C lies in the corner triangle with legs P, Q, so m ≤ PQ/(P + Q) = N/u. This is the
     *corner case* (§7).
  2. C beyond the top-right edge: C misses (0, k)², fine.
  3. C beyond the top-left (or lower-right) edge: a *notch* (§8, §9).
  4. Only an edge normal of C separates, C facing a vertex V of K:
     - V = top vertex (type '+'): impossible for m < (2 − √2)/(6 − 2√2) ≈ 0.1847. (For t = 0, V = (x0 + k, y0 + k) and the
       half-plane beyond C's separating line, which contains C, misses (0, k)²; so let t > 0.) Let ℓ be C's separating edge line, with
       normal n at angle θ ∈ [t, π/2 + t] (between K's top-right and top-left normals), so n·(p − V) ≥ 0 on C.
       K's top-left normal does not separate, so some P2 ∈ C has n_TL·(P2 − V) ≤ 0; with n·(P2 − V) ≥ 0 this gives
       x2 ≥ V_x and y2 − V_y ≥ −(x2 − V_x)cot θ ≥ −(x2 − V_x)/T. C meets (0, k)² at some P1 with y1 < k. If P1 were
       on K's side of the top-left line too, the same wedge would give x1 ≥ V_x + (V_y − y1)T ≥ kc + k(u − 1)T ≥ k
       (because (c + s − 1)s − c(1 − c) = (1 − c)(1 − s) ≥ 0), so P1 ∉ (0, k)²; hence x1 ≤ V_x − (V_y − y1)/T.
       Put D = V_y − y1 ≥ y0 + ku − k ≥ k(u − 1) > 0 and P1 − V = (−a, −D) with a ≥ D/T > 0. Write θ = π/2 + β. If
       θ ≤ π/2, then n·(P1 − V) = −a cos θ − D sin θ < 0, impossible; and β = t would make n K's top-left normal, which is case 3; so β ∈ (0, t). Then n·(P1 − V) ≥ 0 reads
       a sin β ≥ D cos β. Let τ = (cos β, sin β), the direction of ℓ; C is a square with an edge on ℓ, so any two points
       of C satisfy τ·(P − P′) ≤ m. For P2, the direction ψ of P2 − V satisfies sin(ψ − β) ≥ 0 (n·(P2 − V) ≥ 0) and
       sin(ψ − t) ≤ 0 (n_TL·(P2 − V) ≤ 0, n_TL at angle π/2 + t), so ψ ∈ [β, t] and τ·(P2 − V) ≥ 0. Hence
       m ≥ τ·(P2 − P1) ≥ τ·(V − P1) = a cos β + D sin β ≥ D(cos²β/sin β + sin β) = D/sin β ≥ D/s.
       So k(u − 1) ≤ m·s, i.e. k(1 − tan(t/2)) ≤ m, which is false since k(1 − tan(t/2)) ≥ (2 − √2)k ≥
       (2 − √2)(1/2 − m) > m for m < (2 − √2)/(6 − 2√2). (Versions up to 3.5 used the horizontal width alone, valid
       to m ≈ 0.113; versions 3.6–3.8 used the diameter m√2 of C in place of the edge projection, valid to 0.1464.)
     - V = top vertex (type '−'), equivalently right vertex for type '+': possible; see §9.6.
     - V = left vertex Lf with separating normal at angle α ∈ [0, t]: the fit bound F(α) = (x0 cos α + Lf_y sin α)/(cos α
       + sin α) increases in α, so m ≤ N/u and §7 applies.
     - V = Lf with α ∈ (t − π/2, 0): a *straddle*, handled with the notches by the line form of the bounds (§9).
     - V = bottom or right vertex: mirror images.

---

## 7. Corner case: S3′ [proved + certified]

**Statement.** If C is in LB's corner region with m ≤ N/u (the fit bound), then max(L_b + L_t, L_l + L_r) ≥ m, hence
total ≤ 2.

Write LB type '+' (type '−' by reflection), x0 = m − a, y0 = m − β with a, β ≥ 0; the fit is a + βT ≤ ks.
1. **LT's tilt is harmless** (end-side lemma): a tilted partner moves its band end inward by side·(1 − cos τ), costing at
   most side·(1 − cos τ)T, while its own term side·(1/cos τ − 1) ≥ that. So the bound on L_l is at least its value for an axis-parallel LT with x2 = 0 and the same side k_L, and we use that
   lower bound (this is not an assumption on the layout). On LB's band the row then gives
   L_l − m ≥ −β + k(1/c − 1) + (min(x0 + kc, k_L) − x0 − ks)T, where only a lower bound on k_L − x0 is used.
2. **Axis RB.** Three cases:
   - β > ks: L_b − m ≥ k(1/c − 1) ≥ 0.
   - k(1 − c)c/s ≤ β ≤ ks: L_b − m = k(u − 1) − a ≥ βT − k(1 − c) ≥ 0.
   - β < k(1 − c)c/s and the minimum above is x0 + kc: then L_l − m ≥ k(u − 1) − k(1 − c)c/s = k(1 − s)(1 − c)/s ≥ 0.
   - β < k(1 − c)c/s and the minimum is k_L [proved for m ≤ 1/6]. Put
     E1 = a − k(u − 1) ≥ m − L_b (bottom pair), E2 = β − k(1/c − 1) − (k_L − x0 − ks)T ≥ m − L_l (left pair) and
     E4 = k_L − k + a − k(u − 1) ≥ total − 2; the last holds because q ≤ 1 − k (Lemma P for LB–RT) and
     b ≤ 1 − k − L_b give total ≤ k + k_L + m + (1 − k − L_b) + (1 − k). Since total ≤ 2 + E1 and total ≤ 2 + E2,
     it suffices that min(E1, E2, E4) ≤ 0. Use the fit β ≤ (ks − a)/T in E2 and x0 = m − a. The combination
     E2 + T·E4 + E1/T (positive weights) contains neither a nor k_L and equals
     k[c − 1/c + 1 + sT − T − T(u − 1) − (u − 1)/T] + mT = −kT·g(t) + mT, where
     g(t) − 1/2 = (1 − c)(s − (1 − c)/2)/s² ≥ 0 (as 1 − c ≤ s on [0, π/4]). So the combination is ≤ T(m − k/2) ≤ 0
     because k ≥ 1/2 − m ≥ 2m for m ≤ 1/6. (Versions 3.0/3.1 certified the older bound Q2 at m = 0.0858; versions
     3.2–3.6 proved Q2(t) = T·[1/2 − 2m − k(1 − s)/(1 + c)] > 0, which stops at m = 1/8; checked numerically by a
     linear program in `NOTES_full.md`, "Beyond 1/8".)
3. **Tilted RB.** If RB's band starts later by D′ > 0, combine (A) L_b − m and (B) L_l + L_r − m with weights
   1/(1 + T), T/(1 + T); D′ cancels and the claim reduces to
   **G(t, τ) = (min(kc, 1/2 − 2m) − ks)T + (k(1/c − 1) + b(1/c′ − 1))(1 + 1/T) − bs′ ≥ 0**
   [certified: `code/g4/cert_m0145/G_cert_m015.py`, all four (k, b) corners of [0.35, 0.6]², m = 0.15, 2,860 boxes
   on t ∈ [0.01, π/4]; for t ≤ 0.01 the hand bound G/t ≥ A + k(0.495 − s) − 0.50005·b ≥ 0.21 + 0.355·0.485
   − 0.50005·0.5725 = 0.0959, with A = 1/2 − 2m].

---

## 8. Notches with C axis-parallel [proved + certified]

Bounds used (for C in LB's notch; LT symmetric):
- **(I)** total − 2 ≤ m − L_b − L_t.
- **(II) chain** on a vertical line through C: k + m + k_L ≤ 1 + D_LB + D_LT, where D is the notch gain
  (D = k(1 − c) − (m − x0)T for LB of type '+'). With the right pair b + q ≤ 1 − L_r:
  total − 2 ≤ D_LB + D_LT − L_r.

**(P+) [certified].** For LB of type '+', any partner: L_b − x0 ≥ k(1 − c)/T. With e_min = max(0, kc − m − bs′):
RB '+': L_b − x0 ≥ k(1/c − 1) + b(u′ − 1) + e_min·T; RB '−': L_b − x0 ≥ k(1/c − 1) + b(1/c′ − 1) + e_min·T (plus the
band-end forms for τ > t). Since 3.9 the check for t ≥ 0.04 also uses k + b > 1 − m (§4) and the right pair's own
loss: the right pair has a common band (§5), so b + r ≤ 1 − b(1/c′ − 1), and with q ≤ 1 − b (Lemma P for LT and RB)
total ≤ 2 + m − (b − k) − b(1/c′ − 1); so boxes with b − k ≥ m − b(1/c′ − 1) give total ≤ 2, and what is certified
there is "(P+) or total ≤ 2". Without this row the check fails near k = 1/2 − m, b = 1/2, t ≈ 0.46, τ ≈ 0.35 from
m ≈ 0.1445 on; with it a numerical search finds a margin of about 0.0012 at m = 0.145 and 0.0009 at m = 0.15.
[certified: `code/g4/cert_m0145/plus_cert_m0145.py` (t ∈ [0.04, π/4], m = 0.145, k, b ∈ [0.3549, 0.5726],
|k − b| < m: 1,000,227 + 84,259 boxes) and, for t ∈ [0.0055, 0.04] at m = 0.145, `plus_cert_lowt_part_m0145.py`
(without the new rows; RB type '+': 4,327,311 boxes; type '−' on [0.0055, 0.0063], [0.01, 0.02], [0.02, 0.04]:
9,853,425 + 11,420,279 + 2,994,701 boxes) and `plus_cert_lowt_part_v2_m0145.py` (with the new rows; type '−' on
[0.0063, 0.01] in five pieces: 1,110,931 + 441 + 385 + 1,832,321 + 820,339 boxes), none
open (m enters only through e_min, the size rows and the right-pair row, all in the favourable direction).] For t < 0.0055 (both types)
[proved]: with ρ = kc²/(1 + c) (so k(1 − c)/T = ρT), either e ≥ ρ and the e_min·T term pays, or
bs′ > kc/(1 + c) − m =: g = kc/(1 + c) − m > 0 and b(1/c′ − 1) ≥ g²/(2b) > k(1 − c)/T = kc·tan(t/2), with b ≤ min((1 + m)/2, k + m); this
is checked in interval arithmetic on 400 × 400 interval boxes covering k ∈ [0.3549, 0.5726], t ∈ [0, 0.0055]
[`code/g4/cert_m0145/small_t_hand.py`] (for the
smallest k it reads 0.00105 > 0.00098).
Hence for type '+': L_b < m ⇒ D_LB ≤ 0, which closes the '+' notch through (I) and (II).

**S1** (type '−' notch, C overlapping LB's band) and **S2** (C above LB's band, α-cases), with RB and RT of any tilt:
proved by weighted combinations of (I), (II) and the triple through C; see `NOTES_full.md`, sections "S1 with tilted
RB: PROOF" and "S2 (α(ii) with RT tilted)".

**Double notch (C notched by LB and LT, both type '−')** [proved + certified]:
- (a) chain: only k + k_L + m > 1 matters.
- (b) channel lemma (unless total ≤ 2 already, through the bottom or top pair's own loss as in step (4) below):
  B (LB's top vertex) and B′ (LT's bottom vertex) satisfy: if B_y ≤ B′_y then
  k(u − 1) + k_L(u_L − 1) < m; if B_x ≤ B′_x then B_y − B′_y ≤ (B′_x − B_x)T; if B′_x < B_x then
  B_y − B′_y ≤ (B_x − B′_x)T_L.
  *Proof of the last two.* (1) No vertical line separates LB and LT: both windows start before m, and each window is
  longer than m. (2) On the column x = m, which meets both squares, LB's lower boundary is at most m + ks and LT's upper
  boundary is at least 1 − m − k_L s_L. The left pair has a common band (§5), on which the full chords k/c and k_L/c_L
  are disjoint, so k/c + k_L/c_L ≤ 1, and ks + k_L s_L = (k/c)·sc + (k_L/c_L)·s_L c_L ≤ (k/c + k_L/c_L)/2 ≤ 1/2;
  hence 1 − 2m − ks − k_L s_L ≥ 1/2 − 2m > 0. (Versions up to 3.8 used s, s_L ≤ 1/√2 and k + k_L ≤ 1, which needs
  m < (2 − √2)/4.) So LB's chord there is below LT's, and every separating line has LB below and LT above. (3) By the
  separating-axis theorem a separating line can be taken through an edge of LB or of LT; by (2) it is the line of an
  upper edge of LB or of a lower edge of LT. (4) Two of these four lines cannot separate. If LT's lower-left edge line
  ℓ did, LB would lie in the right triangle {x, y ≥ 0, y ≤ ℓ(x)}, whose largest square (§9.4; for a right triangle with
  legs a, b it is ab/(a + b)) has side (B′_y s_L + B′_x c_L)/u_L ≤ (s_L(1 − k_L s_L) + m c_L)/u_L, using
  B′_y ≤ 1 − k_L u_L and B′_x = x2 + k_L s_L. The top pair has a common band (§5) and its loss is at least
  x2 + k_L(1/c_L − 1), so total ≤ 2 + m − L_b − L_t gives total ≤ 2 unless x2 < m′ := m − k_L(1/c_L − 1); in
  particular k_L(1/c_L − 1) < m and B′_x < m′ + k_L s_L. Then the side above is at most
  (s_L(1 − k_L s_L) + m′c_L)/u_L, which is below max(1/2 − m, 1 − m − k_L, k_L − m) ≤ k (§4) [certified:
  `code/g4/cert_m0145/channel_tri_cert.py`, m = 0.145, 71 boxes, margin 0.00029; at m = 0.14 the margin is 0.0036. Versions up
  to 3.5 used B′_x ≤ m + k_L s_L, which fails near m ≈ 0.118]. LB's top-left
  edge line is excluded by the same computation with the roles of LB and LT exchanged: the bottom pair's loss is at
  least x0 + k(1/c − 1), so total ≤ 2 unless x0 < m − k(1/c − 1); then B = (x0 + ks, y0 + ku) with B_y ≥ ku, and LT's
  largest square in the triangle is at most (s(1 − ks) + (m − k(1/c − 1))c)/u. This is the inequality of
  `channel_tri_cert.py` with (k, t) and (k_L, t_L) exchanged, and the certificate's domain and lower bound are
  symmetric under that exchange. (5) So the separating line is
  LB's top-right edge line, which gives B′_y ≥ B_y − (B′_x − B_x)T, or LT's lower-right edge line, which gives
  B_y ≤ B′_y + (B_x − B′_x)T_L. In each sub-case one of the two is the claim and the other gives B_y ≤ B′_y. ∎
- (c) a band reaching C's heights gives L ≥ m; (d) both bands miss: weights T and 1 close it.
- (e) α inside the double notch reduces to **(★) k_L s_L − k_L(1/c_L − 1) + k(1 − c) ≤ m**:
  sub-case B_y ≤ B′_y by hand; sub-case B_x ≤ B′_x [certified: Farkas certificates
  verified in interval arithmetic, 2,697 boxes at m = 0.145, `code/g4/cert_m0145/star_farkas_m0145.py`; since 3.7 the linear
  program also contains the size facts |k − k_L| ≤ m, k, k_L ≤ (1 + m)/2 and k + k_L ≤ 1, without which it fails at
  m = 0.13, and since 3.8 the row k(1/c − 1) + k_L(1/c_L − 1) ≤ m (otherwise the bottom and top pairs' own losses give
  total ≤ 2), without which it fails at m = 0.14; the linear programs treat m as a variable on [0, 0.145], so no monotonicity in m is needed; both sub-case
  certificates contain this row, so what they prove is "(★) or total ≤ 2"]; sub-case B′_x < B_x [certified:
  `code/g4/cert_m0145/star_farkas_sub2_m0145.py`, 555 boxes at m = 0.145, 0 open]. In the analytic region
  adding the channel inequality, the negation of (★) and T_L·(band start) leaves
  k[s(1 − T_L) − 2(1 − c)] + k_L(1 − c_L)²/c_L < 0, impossible when T_L ≤ 1 − 2 tan(t/2). (Version 3.0 dropped the
  term −2k(1 − c) here and claimed the whole sub-case by hand; that was an algebra slip, found in review.)

---

## 9. Notches with C tilted [proved + certified]

### 9.1 Vertex Lemma [proved]
For a square C of side m, any tilt, in x ≥ 0, and slopes σ, σ′ ≥ 0:
max_C (y + σ′x) − min_C (y − σx) ≥ m(1 + max(σ, σ′)).
Proof by the vertices of C and the identity (s + c − 1)² = 2(1 − c)(1 − s).

### 9.2 Line form and the (+, +) notch [proved, using (P+)]
For a line ℓ_b separating C from LB (slope σ ≥ T, through or above Lf) put D′(ξ) = y0 + k − ℓ_b(ξ). (P+) gives
D′(ξ) ≤ (L_b − ξ)σ. The bounds (I) and (II) (split chain at C's bottom and top vertices, H = C_top(ξ_t) − C_bot(ξ_b))
with weights M/(1 + M), 1/(1 + M), M = max(σ, σ′), remove L_b, L_t, and the Vertex Lemma finishes.

### 9.3 LB of type '−' [proved + certified]
(P−′): D′(ξ) ≤ (L_b − ξ)σ + Δ_b − E_R·cot t with Δ_b the shortfall of the common band end.
- (a) RB's band reaches Y = y0 + kc: as in (+, +).
- (b) RT's band contains Y: pair LB with RT; the reduced 2-D inequality min(W, B_max) < 0
  [certified: `code/g4/cert_m0145/caseb_cert_m015.py`, κ = 0.35/0.15 ≤ k/m, 23,841 boxes on t ∈ [0.001, π/4]; κ = k/m
  only gets worse as m grows, and κ = k/m ≥ (1/2 − m)/m = 2.448 at m = 0.145; for t < 0.001 the analytic part
  needs κ(1 − sin t) > 1 + sin t, which is clear there].
- (c) Y between the two right bands: −L_r pays Δ_b (straddle slopes and tilted RB included).
- (e) Y above RB's band and RT's band entirely below Y. Lemma P for LB–RT gives k + q ≤ 1, the position gives
  kc + q·s_q > 1 − 2m, and the bands of LB and RT overlap: q·s_q + ks = (q/c_q)·s_q c_q + (k/c)·sc ≤ (q/c_q + k/c)/2
  = (q + k + q(1/c_q − 1) + k(1/c − 1))/2 < (1 + m)/2 ≤ 1 − 2m for m ≤ 1/5, because k + q ≤ 1 (Lemma P) and
  k(1/c − 1) + q(1/c_q − 1) ≤ L_b + L_t < m by (I) (own losses of LB in the bottom pair and RT in the top pair).
  (Versions up to 3.8 used s, s_q ≤ 1/√2, valid to 0.1464.) On a common row,
  with A = q(1/c_q − 1) + T·max(0, 1 − 2m − q s_q − ks) (LB's left gap at the top of RT's band, which lies in LB's
  band), L_{LB,RT} − x0 ≥ k(1/c − 1) + A. Either A ≥ k·s(c − s)/c, and then L_{LB,RT} − x0 ≥ k(u − 1)
  (because u − 1 = (1/c − 1) + s(c − s)/c), which is exactly what case (b) uses, so case (b)'s argument applies;
  or k(1/c − 1) + A ≥ m and (I_RT) gives total ≤ 2 directly. One of the two holds on the whole range
  [certified: `code/g4/cert_m0145/case_e_cert_m0145.py`, k, q ∈ [0.3549, 0.5726], |k − q| < m, m = 0.145, 3,027 boxes, none
  open]. (Versions 3.0/3.1 used only the second option, which fails near m = 0.1; without the gap term the split
  fails near 0.105, with it near 0.18.)
- Mixed types (one '+', one '−'): mirror symmetry and the same bounds.

### 9.4 Straightening in a wall triangle [proved]
**Lemma (largest square in a triangle).** For a triangle Δ with side lengths ℓ_i and outward normals at angles α_i,
the largest square of orientation φ in Δ has side 2·Area(Δ)/F(φ), with
F(φ) = Σ ℓ_i (|cos(α_i − φ)| + |sin(α_i − φ)|)/2.
*Proof.* A square aU_φ + p (U_φ the unit square centred at 0) lies in Δ = {n_i·x ≤ h_i} iff
a·h_U(n_i) + n_i·p ≤ h_i for i = 1, 2, 3. Triangles with fixed normals are homothetic, and since Σ ℓ_i n_i = 0 such a
system is solvable in p iff a Σ ℓ_i h_U(n_i) ≤ Σ ℓ_i h_i = 2·Area. ∎
Each term of F is concave in φ between consecutive multiples of π/2 away from α_i, so **F is minimised at a kink:
a largest square has a side parallel to a side of the triangle** (and then, at maximal size, lies on that side).
This replaces the classical fact used earlier. Check: `code/g4/checks/tri_support.py` (LP vs formula, error 2e-15).

**Wall-triangle lemma.** If Δ has a side on the wall x = 0 with wall angles θ_b + θ_t ≤ arctan 2, the largest square
in Δ is the axis square on the wall side. Comparing the wall orientation with the two other kinks reduces to
cos(θ_b + θ_t) + cos θ_t ≥ sin(θ_b + θ_t).

**(−, −) double notch with C tilted.** If k + k_L + m ≤ 1 the chain closes it. Otherwise the channel lemma forces
t + t_L < 1, or k(1/c − 1) + k_L(1/c_L − 1) ≥ m and the bottom and top pairs give total ≤ 2 [certified:
`code/g4/cert_m0145/dn_tilt_cert_m0145.py`, m = 0.145, |k − k_L| < m, 4,667 boxes; without the second alternative it fails
at m = 0.14], so θ_b + θ_t < 1 < arctan 2 and C
can be replaced by an axis square C′ of side m at the wall (see 9.5 (i)); the axis-C proof then applies.

### 9.5 Short write-ups
- **(i) The triangle may stick out of the unit square [proved].** The lower line ℓ_b rises to the right and the upper
  line ℓ_t falls to the right. An axis square [0, m] × [y′, y′ + m] lies in Δ iff ℓ_b(m) ≤ y′ and y′ + m ≤ ℓ_t(m).
  Since C is in a notch, x0 < m (otherwise L_b ≥ m), so ℓ_b(m) ≥ ℓ_b(x0) ≥ 0, and by symmetry ℓ_t(m) ≤ 1. So C′ lies
  in [0,1]². It avoids LB and LT (other side of their lines) and RB, RT (their windows start after m, §4).
- **(ii) LT separated from C by a line through LT's bottom vertex [proved].** This is the mirror image of §9.6.

### 9.6 Straddle at the top vertex of a type '−' square [proved]
LB of type '−' has Tp = (x0 + ks_t, y0 + ku). Suppose C lies above a supporting line ℓ of LB at Tp, slope σ_ℓ ∈ [−T, cot t].
For x ≤ Tp_x, ℓ is above the top-left edge line; for x ≥ Tp_x it is above the top-right edge line.
- **σ_ℓ < 0.** C has a point with x ≤ Tp_x (otherwise C lies beyond the top-right edge line and misses (0, k)²).
  If v is C's lowest vertex and C's edge from v to the right has angle φ ∈ [0, π/2), the leftmost point of C is at
  x = v_x − m sin φ, so v_x − Tp_x ≤ m sin φ. If v_x ≤ Tp_x, then v lies above ℓ, which is at height ≥ Tp_y there, so
  D′(v_x) ≤ y0 + k − Tp_y < 0. Otherwise C's lower-left edge from v crosses the column x = Tp_x at height
  h = v_y + (v_x − Tp_x)cot φ, and h ≥ Tp_y (otherwise that point of C lies in LB); and v lies above ℓ, which lies
  above LB's top-right edge line for x ≥ Tp_x, so v_y ≥ Tp_y − T(v_x − Tp_x). Take as separating line the line
  through v with slope σ* = max(−T, −cot φ): C lies above it (σ* lies between the slopes −cot φ and tan φ of C's two
  lower edges), and LB lies below it (σ* ∈ [−T, 0], so Tp is LB's highest point relative to it, and the two bounds
  just given put Tp below it). With this line D′(v_x) = y0 + k − v_y ≤ −k(u − 1) + (v_x − Tp_x)·min(T, cot φ)
  ≤ −k(u − 1) + m·min(T sin φ, cos φ) ≤ −k(u − 1) + m·s_t (the minimum is largest at φ = π/2 − t), and this is
  ≤ 0 because (u − 1)/s_t = 1 − tan(t/2) ≥ 2 − √2 and (2 − √2)(1/2 − m) ≥ m for m ≤ (2 − √2)/(6 − 2√2) ≈ 0.1847.
  (Versions up to 3.5 used m√2 here; versions 3.6–3.8 used ℓ itself and v_x − Tp_x ≤ m, valid to 0.1464.)
  So LB gains nothing at v; use σ = 0 for LB, and the rest is the mirror of a single notch at LT.
- **Line form for σ ∈ [0, cot t].** D′(ξ) = −k(u − 1) + σ(Tp_x − ξ) ≤ (L_b − ξ)σ + (Δ_b T − E_R)σ, because
  σ(1 − c_t) ≤ u − 1 for σ ≤ cot t (equivalent to (1 − c_t)(1 − s_t) ≥ 0). So cases (a), (c), (e) of §9.3 apply.
- **D′(v) ≤ 0**: as for σ_ℓ < 0.
- **D′(v) > 0.** Then v is left of Tp, below it and above the top-left edge line. Let e1 = m(cos φ, sin φ) be C's
  edge from v to the right. If φ ≥ π/2 − t, v minimises y − cot t·x over C and §9.3 with σ = cot t applies in all
  cases, (b) included. If φ < π/2 − t, the line through v and v + e1 separates C from LB with slope tan φ, so (a), (c),
  (e) close, and case (b) is closed as follows. (In case (e), when the first option of §9.3 (e) is used, it supplies
  L_{LB,RT} − x0 ≥ k(u − 1) = X, which is bound (A) below, so case (e) is closed by the same computation as case (b);
  likewise case (e′) for LT feeds into (b′).)

**Case (b) with σ = tan φ < cot t.** Write a = m, c = cos φ, s = sin φ, U = c + s, τ = tan φ, X = k(u − 1),
K = k[(u − 1) − τ(1 − c_t)] ≥ 0, β = max(0, k − 1/2 + 2m), γ = β + e_max, e = b(1 − cos τ_RB) ≤ e_max = ((1 + m)/2)(1 − 1/√2),
G = (β + e_max)T. The case forces X < a·s (C's edge from v must clear Tp), hence k(u − 1) < m and t < 0.3559 for m ≤ 1/9 (for larger m the certificate below covers every t ∈ [0, π/4]).
Bounds, with D = total − 2:
- (A) D ≤ a − x0 − X (diagonal pair LB–RT on the row y = y0 + kc_t);
- (B) D ≤ a − L_b − L_t with L_b ≥ x0 + X − βT + e(1 − T) ((P−′), Δ_b ≤ m + kc_t − bc′, E_R ≥ e);
- (C_w) D ≤ a + g − Δy_w + (L_t − v_x − Δx_w)σ′ + e·[σ′ ≥ 1] for a vertex w of C (chain; LT's line form with slope
  σ′ ≥ 0; the e-term appears only for an LT of type '−', whose shortfall −L_r pays up to b(1 − cos τ_RB));
- g ≤ −X + τ(x0 + ks_t − v_x) and v_x ≥ a·s (C's left vertex is at x ≥ 0).
Facts for m ≤ 1/9 (k ∈ (0.3888, 0.5556), t < 0.3559): (u − 1)/T ≥ 0.7684, and jointly G = γT ≤ 0.9197X (in
particular G ≤ X and G < aU); and K ≥ 0.4099X. For 1/9 < m ≤ 0.1449, G ≤ X can fail (G/X reaches about 1.107 at m = 1/8), and the
two conditions below are certified directly [certified: `code/g4/cert_m0145/s96_cert.py`, with m itself a box
variable on [1/9, 0.145] (the float end is 0.14499999999999999) and t on [0, π/4], 45,409 boxes: it checks aU/(1 + s) + τK − G > 0 and aU − G > 0 everywhere, and where Z = X − G < 0 also
a(U − 1) + Z > 0 and the crossing condition below; K ≥ 0 is used only as a lower bound].
For σ′ ≤ τ, (C_w) + σ′(B) + (τ − σ′)(A) gives (1 + τ)D ≤ −aQ − K + σ′(G − ac) (w = top vertex) and
(1 + τ)D ≤ aP − K − σ′(aU − G) (w = right vertex), Q = (1 − c)(1 − s)/c, P = (1 − s)U/c. The first is ≤ 0 at σ′ = 0
and the two cover [0, τ] because their crossing condition is exactly aP + Ks − Gc ≥ 0, and
aU/(1 + s) + τK − G ≥ X[U/(s(1 + s)) + 0.4099τ − 0.9197] > 0 for m ≤ 1/9 (the bracket is ≥ 0.598, minimum near
φ ≈ 0.94); for 1/9 < m ≤ 0.1449 this condition is certified by `s96_cert.py`. For σ′ ≥ τ, (C_w) + σ′(B) gives
the same two lines continued with slopes a(1 − c) − (X − G) and −a(U − 1) − (X − G); their crossing condition reduces
exactly to Zc² + Ksc + s²(a − X) ≥ a(1 − c)(1 − s) with Z = X − G (the slope difference is a·s > 0, so this holds
for either sign of Z; when Z < 0 one also needs the second slope −a(U − 1) − Z to be negative). For Z ≥ 0 (and any m ≤ 0.1449) it is
true because s²(a − X) > a s²(1 − s) ≥ a(1 − c)(1 − s); for Z < 0 see the certificate above. An LT of type '−' in its own case (b′) is paired with RB; then (A) carries both diagonal losses,
(B) is not needed, and the m-terms close by s² ≥ (1 − c)(1 − s). So D ≤ 0.
The mirror image (C straddling LT's bottom vertex) is the same computation, which also settles §9.5 (ii).
Checks: `code/g4/checks/tp_families.py` (at m up to 1/8: 14.1 million grid points, max −2.5e-9),
`tp_claims.py` (the four facts on 4 million random samples), `tp_straddle_lp4.py` (linear program with every bound).

---

## 10. Conclusion for m ≤ 0.1449

Assume total > 2 and m ≤ 0.1449. By §4 the big squares are corner-anchored, and by §5 either total ≤ 2 already or all
four wall pairs have common bands. If C avoids every S_q, the Corner Lemma gives total ≤ 2. Otherwise C meets some S_q,
and by §6 it is in a corner case (§7), a notch or straddle (§8, §9), each of which gives total ≤ 2. Contradiction.
**So total ≤ 2 whenever the smallest side is at most 0.1449.** (The checks are run at m = 0.145; see the note at the top.)

Every interval check for this version is in `code/g4/cert_m0145/` (index in its README) and is run at m = 0.145 (some float box ends lie about 1e-16 below it) or higher
(or over a range of m that contains [0.13288, 0.1449] or [1/9, 0.1449], where m is a box variable) with size ranges that
contain the true ones; each checked expression is monotone in m in the favourable direction. Hand constants at
m = 0.145: wall-pair step 2 (needs m < 0.1621), gate fact (0.275 < 0.355), (k, k) ∈ K (m ≤ 0.229), the top-vertex step of §6
(m < 0.1847), the step σ_ℓ < 0 of §9.6 (m < 0.1847), channel step (2) (m < 1/4), the small-t bounds of G (0.0959) and (P+) (t < 0.0055, checked on a grid),
case (b)'s κ (2.448 ≥ 2.33), §9.3 (e) (m ≤ 1/5), §7 (m ≤ 1/6) and the label lemma (m ≤ 0.16). The certificates
of version 3.8 are in `code/g4/cert_m014/`, of 3.7 in `code/g4/cert_m013/`, of 3.6 in `code/g4/cert_m0125/`, of 3.4/3.5 in `code/g4/cert_m0111/`,
of 3.2/3.3 in `code/g4/cert/`, of 3.1 in `code/g4/cert_m0858/`.

---

## 11. Open: smallest side m > 0.1449

- Where the steps stop: the certificates at 0.145 (as run; for t ≥ 0.04, (P+) with the right pair's own loss has a
  numerical margin up to about 0.15, while the small-t hand bound at t = 0.0055 already fails at m = 0.15), the wall-pair step 2 at 0.1621, the top-vertex step of §6 and the step σ_ℓ < 0 of §9.6 at
  (2 − √2)/(6 − 2√2) ≈ 0.1847 (both were at 0.1464 up to version 3.8), the no-spanning
  certificate at 0.16 (not run above; a numerical search found three big squares beside a spanning one at
  m ≈ 0.17 but none at 0.14–0.16), the channel triangle
  near 0.168, §7 at 1/6, and the certificates, which were run only at the values listed. Equality layouts exist on both
  sides of 0.1449: (1/2, 1/2, 1/2, a, 1/2 − a) with 1/2 − a ≤ 0.1449 shows that Theorem A is sharp, while the same family
  with 1/2 − a > 0.1449 and (2/3, 1/3, 1/3, 1/3, 1/3) lie in the open range.
- Under total > 2 no triple is schedulable on one axis (§2). [numerical] Hill-climbing over layouts with all sides
  ≥ m\* and no schedulable triple (`code/bigm/nt_bigm.py`, 4 × 20 minutes) reached at most 1.7196. So a proof of
  "no schedulable triple and all sides ≥ m\* ⇒ total ≤ 2" has a numerical margin of about 0.28, but it is not proved.

---

## 12. Reproducing the checks

```
cd code/g4
sh run_all_m0145.sh  # version 3.9 certificates (m <= 0.145), logs to results/g4_m0145/
sh run_all_m014.sh   # version 3.8 certificates (m <= 0.14), logs to results/g4_m014/
sh run_all_m013.sh   # version 3.7 certificates (m <= 0.13), logs to results/g4_m013/
sh run_all_m0125.sh  # version 3.6 certificates (m <= 1/8), logs to results/g4_m0125/
sh run_all_m0111.sh  # version 3.4/3.5 certificates (m <= 1/9), logs to results/g4_m0111/
sh run_all.sh        # version 3.3 certificates (m <= 1/10) and the numerical checks, logs to results/g4/
```

Requirements: Python 3, NumPy, SciPy, mpmath. The interval checks use mpmath's `iv` context (80-bit, outward rounding).

## References

- D. J. Newman, f(5) = 2, personal communication to P. Erdős; see erdosproblems.com/106.
- Haobo Yang, *Three Squares in a Rectangle*, arXiv 2608.13595 (v2, 2026-08-27), Corollary 11 (§5).
- J. Baek, J. Koizumi, T. Ueoro, arXiv 2411.07274 (axis-parallel case).

---

## 한국어 요약

- **증명한 것:** 가장 작은 정사각형의 변이 0.1449 이하이면 다섯 변의 합은 2 이하예요(3.1까지는 약 0.0858 미만, 3.2와 3.3은 1/10 이하, 3.4와 3.5는 1/9 이하, 3.6은 1/8 이하, 3.7은 0.13 이하, 3.8은 0.14 이하).
- **흐름:** 합이 2보다 크다고 가정하면 큰 정사각형 4개가 네 모서리에 붙어요(이름표 보조정리). 가장 작은 정사각형 C가 모서리 자리를 막지 않으면 모서리 배치 보조정리로 끝나고, 막는 경우(모서리 삼각형, 벽 옆 홈, 걸친 경우)는 쌍 손실과 사슬 부등식으로 각각 막아요.
- **컴퓨터 인증:** 구간 산술(바깥 반올림)로 부등식들을 m = 0.145 이상의 값에서 확인했어요. `code/g4/run_all_m0145.sh`로 다시 돌릴 수 있어요.
- **3.4에서 새로 한 것:** 두 벽 정사각형의 띠가 겹치지 않는 경우를 따로 닫았어요(m ≤ 0.13). 1/10보다 조금 크면 예전의 벽 쌍 보조정리가 실제로 틀리기 때문이에요.
- **3.6에서 새로 한 것:** 꼭짓점 두 곳의 폭 어림을 더 날카로운 손 증명으로 바꾸고, 통로 보조정리에 위쪽 쌍 손실을 쓰고, §9.6의 한 경우를 G ≤ X 없이 구간 인증했어요.
- **3.7에서 새로 한 것:** §7에 대각 쌍 부등식을 더해 1/6까지 손 증명하고, 통로 보조정리를 날카롭게 하고, 인증서를 0.13에서 다시 돌렸어요.
- **3.8에서 새로 한 것:** 큰 정사각형 하나가 한 축 전체에 걸치는 배치를 0.16까지 막았어요(나머지 큰 정사각형들이 그 위나 아래에 들어갈 넓이와 크기가 모자람). 벽 쌍이 깨지는 경우와 겹노치 검사에 쌍의 두 변 합과 위·아래 쌍 손실을 더했어요.
- **3.9에서 새로 한 것:** §9.6 인증서를 모든 기울기로 넓히고, (P+)에 오른쪽 쌍의 자체 손실을 더하고(없으면 약 0.1445에서 깨짐), 인증서를 0.145에서 다시 돌렸어요. 몇몇 상자 끝값이 부동소수 때문에 0.145보다 1e-16쯤 작아서, 정리는 0.1449 이하로 적었어요.
- **남은 것:** 가장 작은 변이 0.1449보다 큰 경우예요. 3.8까지 0.146~0.148에서 멈추던 손 증명 다섯 곳을 넓혔어요: 통로 단계 (2)와 §9.3 (e)는 자체 손실로 1/4, 1/5까지, §6 꼭짓점과 §9.6 σ_ℓ < 0 단계는 C의 변 방향 투영으로 약 0.1847까지, 벽 쌍 2단계는 0.1621까지예요. 이제 가장 가까운 한계는 0.145에서 돌린 인증서들과 (P+)예요(t ≥ 0.04는 수치상 약 0.15까지 여유가 있지만, 작은 기울기 쪽은 더 일찍 막혀요).
