# f(5) ≤ 2 for five squares in the unit square: proof draft

Prepared by AI Assistant (calculations, computer checks and writing). Version 3.5, 2026-12-23. Not yet reviewed by anyone outside this project.

Erdős problem #106 asks for f(n), the largest total side length of n interior-disjoint squares (any rotations) in the
unit square. The value f(5) = 2 is attributed to D. J. Newman (personal communication to P. Erdős, see
erdosproblems.com/106); no published proof is known to us. This file assembles a proof of f(5) ≤ 2 **for every layout
whose smallest square has side m ≤ 1/9**, and records exactly what is still open for m > 1/9. (Versions 3.0/3.1 had
the threshold m\* = 3/2 − √2 ≈ 0.0858, versions 3.2/3.3 had 1/10. Version 3.4 adds a branch for wall pairs without a
common band (§5) and re-runs every certificate at m ≥ 1/9; the certificates for this version are in
`code/g4/cert_m0111/`, see its README.)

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
| §4 | Size facts and label lemma under total > 2, m ≤ 1/9 | proved |
| §5 | Chord bands, pair losses, wall-pair lemma or band-failure branch | proved + certified |
| §6 | Where the smallest square C can block a corner (G4′ classification) | proved |
| §7 | Corner case S3′ | proved + certified (G, Q2) |
| §8 | Notches with C axis-parallel: (P+), S1, S2, double notch, (★) | proved + certified ((P+), dn_tilt, (★)) |
| §9 | Notches with C tilted: Vertex Lemma, type '−' scheme, straightening | proved + certified (case (b)) |
| §10 | Range m ≤ 1/9 closed | proved, given §2–§9 |
| §11 | Smallest side m > 1/9 | **open** (numerical evidence only) |

**Theorem A (this draft).** Let five interior-disjoint squares (any rotations) lie in [0,1]², with smallest side
m ≤ 1/9. Then the sum of their sides is at most 2.

Everything for m ≤ 1/9 is closed, including the straddle at the top vertex of a type '−' square (§9.6), which was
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

So under total > 2, C must meet some S_q. Sections 5–9 show that this is impossible when m ≤ 1/9.

---

## 4. Size facts and the label lemma [proved]

Assume total > 2 and let s1 ≥ s2 ≥ s3 ≥ s4 ≥ m be the sides.
- **Size facts.** Any two big sides sum to at most 1 (Lemma P), so any three big sides sum to at most 3/2, and each
  big side p exceeds 2 − m − 3/2 = 1/2 − m. The other three big sides are each at most 1 − p and sum to more than
  2 − m − p, so p < (1 + m)/2, every other big side exceeds p − m (two big sides differ by less than m), and any two
  big sides sum to more than 1 − m. At m = 1/9 the big sides lie in (0.3888, 0.5556).
- **No double label [proved].** Let m ≤ 1/8. No big square P (side p, tilt t) has an x-window that starts before m
  and ends after 1 − m. Otherwise pu(t) > 1 − 2m, and since its x- and y-windows both have length pu(t) and lie in
  [0, 1], its centre c_P is within m of o = (1/2, 1/2) in both coordinates. Take another big square Q and a line
  separating P from Q, with unit normal n (angle ψ) pointing to Q. By Lemma T (`NOTES_full.md`, "Central bound B(D)
  and Lemma T"), q ≤ (hi(ψ) − h_P(ψ))/u(ψ) with hi(ψ) = n·o + u(ψ)/2 and h_P(ψ) = n·c_P + (p/2)u(ψ − t). Since
  n·(o − c_P) < m·u(ψ) and u(ψ) ≤ u(t)·u(ψ − t) (a rotation by t multiplies the ℓ1 norm by at most u(t)),
  q < 1/2 + m − p/(2u(t)) for each of the other three big squares. Their sum exceeds 2 − m − p (total > 2), so
  3/2 + 3m − 3p/(2u) > 2 − m − p, i.e. p(1 − 3/(2u)) > 1/2 − 4m. The left side is negative because u ≤ √2 < 3/2,
  and the right side is ≥ 0 for m ≤ 1/8. Contradiction. (The same argument with p > (1 − 2m)/u works up to
  m ≈ 0.1329; version 3.2 used q > 1/2 − m instead and stopped at 1/10.) The same holds for y-windows.
- **Label lemma.** Let m ≤ 1/8. For two big squares P, Q scheduled on an axis with P first, P's window starts before
  1 − (p + q) < m and Q's window ends after p + q > 1 − m. By the previous item a big square cannot do both on one
  axis. Labelling each big square L/R on x and B/T on y and checking all six pairs, the four big squares carry the
  labels LB, RB, LT, RT exactly once, and each bounding box lies within m of the two walls of its own corner (offsets
  x_i, y_i ∈ [0, m]). (Versions 3.0/3.1 used instead pu ≤ (1/2 + m)√2 < 1 − 2m, which is exactly m < m\*. With the
  sharper size fact the same one-line argument gives pu < (1 + m)/√2 < 1 − 2m for m < (√2 − 1)/(1 + 2√2) ≈ 0.108,
  an independent second proof; at m = 0.1 the window is shorter than 0.778 < 0.8.)
- A big square's window starts at or after m at the far side: a square without the L label has an x-window starting
  at ≥ m, by the definition of the labels.

From now on sides of big squares lie in (1/2 − m, (1 + m)/2) ⊂ (0.3888, 0.5556), and two of them differ by less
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
   have to be ≤ m + kc, i.e. 1 − 2m ≤ 1.2258·(1 + m)/2, false for m < 0.148.
3. So 1 ≥ X_top(ξ) + k_l/c_l with X_top(ξ) ≥ kc + dT (type '+') or ks + d·cot t (type '−'), and A ≤ d < ks.
   For m ≤ 0.1 both right sides, with d replaced by A, exceed 1 [certified: `code/g4/cert/wall_pair01_cert.py`,
   597 + 165 boxes]. Contradiction. ∎
The lemma itself is false from m ≈ 0.112 (exact-geometry family in `NOTES_full.md`), so for 1/10 < m ≤ 1/9 the
following branch replaces it.

**Band-failure branch (m ≤ 0.13) [proved + certified].** Call a wall pair *failing* if its full-chord ranges are
disjoint. Steps 1–2 above do not use the conclusion and hold for m < 0.148.
- *Three or more failing pairs* are impossible [certified: `code/g4/cert_m0111/no_triple_fail_cert.py`, m = 0.13,
  eight variables, about 1.8 million boxes in four parts, none open]. So at most two pairs fail, and the remaining
  cases are: one failing pair, two opposite failing pairs, two adjacent failing pairs. In each, the pairs that do not
  fail have common bands.
- *One failing pair, or two opposite ones.* Say LB–LT fails with LB's range beyond LT's. With d as above,
  x0 ≥ k_l c_l − d, and d is bounded by d < ks and step 3's column inequality. Then
  F = k_l c_l − d + k(1/c − 1) + k_l(1/c_l − 1) − m ≥ 0 for every admissible d [certified:
  `code/g4/cert_m0111/single_fail_cert.py`, m = 0.14, 853 + 447 boxes; the other orientation is the mirror y ↦ 1 − y].
  So x0 + k(1/c − 1) + x2 + k_l(1/c_l − 1) ≥ m, and since the bottom and top pairs have bands, the bound
  total ≤ 2 + m − L_b − L_t with L_b ≥ x0 + k(1/c − 1), L_t ≥ x2 + k_l(1/c_l − 1) gives total ≤ 2. (If the
  right pair fails too, this needs no band on it: the left pair alone forces L_b + L_t ≥ m.)
- *Two adjacent failing pairs* (LB–LT and LB–RB). On the column at the end of the partner's band the partner's chord
  is full and LB's is partial, which gives k + k_l ≤ 1 − L′ with L′ ≥ LA := kc − k + (k_l c_l − m)T + k_l(1/c_l − 1)
  (LB type '+'; with ks and cot t for type '−'; the orientation is possible only if k_l c_l − m < ks and step 3's
  column inequality allows d = k_l c_l − m). With the band losses of the other two pairs (≥ τ_RB = b(1/c′ − 1) and
  ≥ τ_LT respectively): total ≤ 2 + m − L′_left − τ_RB and total ≤ 2 + m − L′_bottom − τ_LT, and
  max(L′_left + τ_RB, L′_bottom + τ_LT) ≥ m, where each failing pair is taken at the smaller of its two orientations
  that are not excluded, the partners' types are free, and the bottom pair is read after the diagonal reflection,
  which swaps the roles of the two pairs and flips LB's type [certified: `code/g4/cert_m0111/dbl_reduced_cert.py`, m = 0.13, sizes and
  tilts only (offsets only help and are dropped), all type combinations, none open].
So for m ≤ 1/9 either all four wall pairs have common bands, or total ≤ 2 already. From here on the bands exist.

**Gate fact [proved].** On a common band line, RB's chord lies to the right of LB's: LB's chord starts at
x ≤ m + k·max(c − s)T ≤ 0.1112 + 0.5556·0.2257 = 0.237 < 0.3888 ≤ b/c′.

---

## 6. Where C can block a corner (criterion G4′) [proved]

The Corner Lemma needs only that S_q is disjoint from C. For K = LB:
- **(k, k) ∈ K.** In type '+' frame coordinates a1 = k(c + s − sc) − x0c − y0s and a2 = k(c − s + s²) + x0s − y0c both
  lie in [0, k] as soon as m ≤ k·min{0.6464, 0.7071, 0.6997}, i.e. m ≤ 0.3888·0.6464 = 0.251 (upper bounds use (1 − c)(1 − s) ≥ 0 and
  c(1 − c) ≤ s). Type '−' by the diagonal reflection. So (0, k)² \ K lies beyond K's lower-left, top-left or lower-right
  edge line.
- **Classification of C (any tilt φ) by the separating-axis theorem:**
  1. C beyond K's lower-left edge: C lies in the corner triangle with legs P, Q, so m ≤ PQ/(P + Q) = N/u. This is the
     *corner case* (§7).
  2. C beyond the top-right edge: C misses (0, k)², fine.
  3. C beyond the top-left (or lower-right) edge: a *notch* (§8, §9).
  4. Only an edge normal of C separates, C facing a vertex V of K:
     - V = top vertex (type '+'): impossible, the needed horizontal width is ≥ k(c + s − 1)/T ≥ (√2 − 1)k ≥
       0.4142·0.3888 = 0.1611 > 0.1572 ≥ m√2 (by hand; this width bound alone holds up to m ≈ 0.113).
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
   - β < k(1 − c)c/s and the minimum is k_L: here L_b − m = k(u − 1) − a and L_l − m ≥ Q(t) + aT with
     Q(t) = (1/2 − 2m − ks)T − k(1 − c)(c² − s)/(sc). Weights T and 1 remove a; it suffices that
     **Q2(t) = Q(t) + T·k(u − 1) > 0** [proved]. Using (1 − c)/(sT) = c/(1 + c), Q2 has the closed form
     Q2(t) = T·[1/2 − 2m − k(1 − s)/(1 + c)]. The fraction (1 − s)/(1 + c) decreases from 1/2 at t = 0, so Q2 > 0
     for t > 0 as soon as k ≤ 1 − 4m (this is the formula with k_L − x0 replaced by its lower bound 1/2 − 2m). For
     m ≤ 1/8 use also k_L > k − m (§4): then k_L − x0 > max(1/2, k) − 2m, and the same computation gives
     Q2/T > max(1/2 − 2m, k − 2m) − k/2 ≥ 1/4 − 2m ≥ 0.
     (Versions 3.0/3.1 certified Q2 by interval arithmetic at m = 0.0858.)
3. **Tilted RB.** If RB's band starts later by D′ > 0, combine (A) L_b − m and (B) L_l + L_r − m with weights
   1/(1 + T), T/(1 + T); D′ cancels and the claim reduces to
   **G(t, τ) = (min(kc, 1/2 − 2m) − ks)T + (k(1/c − 1) + b(1/c′ − 1))(1 + 1/T) − bs′ ≥ 0**
   [certified: `code/g4/cert_m0111/G_cert_m015.py`, all four (k, b) corners of [0.35, 0.6]², m = 0.15, 2,860 boxes
   on t ∈ [0.01, π/4]; for t ≤ 0.01 the hand bound G/t ≥ A + k(0.495 − s) − 0.50005·b ≥ 0.2776 + 0.3888·0.485
   − 0.50005·0.5556 = 0.188, with A = 1/2 − 2m].

---

## 8. Notches with C axis-parallel [proved + certified]

Bounds used (for C in LB's notch; LT symmetric):
- **(I)** total − 2 ≤ m − L_b − L_t.
- **(II) chain** on a vertical line through C: k + m + k_L ≤ 1 + D_LB + D_LT, where D is the notch gain
  (D = k(1 − c) − (m − x0)T for LB of type '+'). With the right pair b + q ≤ 1 − L_r:
  total − 2 ≤ D_LB + D_LT − L_r.

**(P+) [certified].** For LB of type '+', any partner: L_b − x0 ≥ k(1 − c)/T. With e_min = max(0, kc − m − bs′):
RB '+': L_b − x0 ≥ k(1/c − 1) + b(u′ − 1) + e_min·T; RB '−': L_b − x0 ≥ k(1/c − 1) + b(1/c′ − 1) + e_min·T (plus the
band-end forms for τ > t). `code/g4/cert_m0111/plus_cert_m0125.py` (t ∈ [0.04, π/4], m = 1/8,
k, b ∈ [0.375, 0.5625], |k − b| < m: 556,437 + 72,407 boxes) and `plus_cert_lowt_m0111.py` (t ∈ [0.02, 0.04],
m = 0.1112: 671,097 + 119,357 boxes), none open (m enters only through e_min, which decreases with m). For t < 0.02
[proved]: with ρ = kc²/(1 + c) (so k(1 − c)/T = ρT), either e ≥ ρ and the e_min·T term pays, or
bs′ > kc/(1 + c) − m =: g ≥ 0.0833 and b(1/c′ − 1) ≥ g²/(2b) ≥ 0.00624 > 0.005556 ≥ k(1 − c)/T (b < 5/9).
Hence for type '+': L_b < m ⇒ D_LB ≤ 0, which closes the '+' notch through (I) and (II).

**S1** (type '−' notch, C overlapping LB's band) and **S2** (C above LB's band, α-cases), with RB and RT of any tilt:
proved by weighted combinations of (I), (II) and the triple through C; see `NOTES_full.md`, sections "S1 with tilted
RB: PROOF" and "S2 (α(ii) with RT tilted)".

**Double notch (C notched by LB and LT, both type '−')** [proved + certified]:
- (a) chain: only k + k_L + m > 1 matters.
- (b) channel lemma: B (LB's top vertex) and B′ (LT's bottom vertex) satisfy: if B_y ≤ B′_y then
  k(u − 1) + k_L(u_L − 1) < m; if B_x ≤ B′_x then B_y − B′_y ≤ (B′_x − B_x)T; if B′_x < B_x then
  B_y − B′_y ≤ (B_x − B′_x)T_L.
  *Proof of the last two.* (1) No vertical line separates LB and LT: both windows start before m, and each window is
  longer than m. (2) On the column x = m, which meets both squares, LB's lower boundary is at most m + ks ≤ m + k/√2 and
  LT's upper boundary is at least 1 − m − k_L/√2, and 1 − 2m − (k + k_L)/√2 ≥ 1 − 2m − 1/√2 > 0 (k + k_L ≤ 1 by
  Lemma P). So LB's chord there is below LT's, and every separating line has LB below and LT above. (3) By the
  separating-axis theorem a separating line can be taken through an edge of LB or of LT; by (2) it is the line of an
  upper edge of LB or of a lower edge of LT. (4) Two of these four lines cannot separate. If LT's lower-left edge line
  ℓ did, LB would lie in the right triangle {x, y ≥ 0, y ≤ ℓ(x)}, whose largest square (§9.4; for a right triangle with
  legs a, b it is ab/(a + b)) has side (B′_y s_L + B′_x c_L)/u_L ≤ (s_L(1 − k_L s_L) + m c_L)/u_L, using
  B′_x ≤ m + k_L s_L and B′_y ≤ 1 − k_L u_L. This is below max(1/2 − m, 1 − m − k_L, k_L − m) ≤ k (§4)
  [certified: `code/g4/cert_m0111/channel_tri_cert.py`, m = 0.1112, 75 boxes, margin 0.0014; the step fails near
  m ≈ 0.118]. LB's top-left
  edge line is excluded by the same computation with the roles of LB and LT exchanged. (5) So the separating line is
  LB's top-right edge line, which gives B′_y ≥ B_y − (B′_x − B_x)T, or LT's lower-right edge line, which gives
  B_y ≤ B′_y + (B_x − B′_x)T_L. In each sub-case one of the two is the claim and the other gives B_y ≤ B′_y. ∎
- (c) a band reaching C's heights gives L ≥ m; (d) both bands miss: weights T and 1 close it.
- (e) α inside the double notch reduces to **(★) k_L s_L − k_L(1/c_L − 1) + k(1 − c) ≤ m**:
  sub-case B_y ≤ B′_y by hand; sub-case B_x ≤ B′_x [certified: Farkas certificates
  verified in interval arithmetic, 801 boxes at m = 0.12, `code/g4/cert_m0111/star_farkas_m012.py`]; sub-case B′_x < B_x [certified:
  `code/g4/cert_m0111/star_farkas_sub2_m012.py`, 435 boxes at m = 0.12, 0 open]. In the analytic region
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
  [certified: `code/g4/cert_m0111/caseb_cert_m015.py`, κ = 0.35/0.15 ≤ k/m, 23,841 boxes on t ∈ [0.001, π/4]; κ = k/m
  only gets worse as m grows; for t ≤ 0.5 the analytic part needs κ(1 − sin t) > 1 + sin t, true for κ = 3.5].
- (c) Y between the two right bands: −L_r pays Δ_b (straddle slopes and tilted RB included).
- (e) Y above RB's band and RT's band entirely below Y. Lemma P for LB–RT gives k + q ≤ 1, the position gives
  kc + q·s_q > 1 − 2m, and the bands of LB and RT overlap (q·s_q + ks ≤ (q + k)/√2 ≤ 0.7072 < 1 − 2m). On a common row,
  with A = q(1/c_q − 1) + T·max(0, 1 − 2m − q s_q − ks) (LB's left gap at the top of RT's band, which lies in LB's
  band), L_{LB,RT} − x0 ≥ k(1/c − 1) + A. Either A ≥ k·s(c − s)/c, and then L_{LB,RT} − x0 ≥ k(u − 1)
  (because u − 1 = (1/c − 1) + s(c − s)/c), which is exactly what case (b) uses, so case (b)'s argument applies;
  or k(1/c − 1) + A ≥ m and (I_RT) gives total ≤ 2 directly. One of the two holds on the whole range
  [certified: `code/g4/cert_m0111/case_e_cert_m012.py`, k, q ∈ [0.38, 0.56], |k − q| < m, m = 0.12, 587 boxes, none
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
t + t_L < 1 [certified: `code/g4/cert_m0111/dn_tilt_cert_m012.py`, 3,013 boxes at m = 0.12], so θ_b + θ_t < 1 < arctan 2 and C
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
- **σ_ℓ < 0.** At C's lowest vertex v: D′(v_x) ≤ −k(u − 1) + T·m√2 ≤ 0, since (u − 1)/T ≥ √2 − 1 and
  (√2 − 1)k ≥ 0.1611 > 0.1573 ≥ m√2.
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
G = (β + e_max)T. The case forces X < a·s (C's edge from v must clear Tp), hence k(u − 1) < m and t < 0.3559.
Bounds, with D = total − 2:
- (A) D ≤ a − x0 − X (diagonal pair LB–RT on the row y = y0 + kc_t);
- (B) D ≤ a − L_b − L_t with L_b ≥ x0 + X − βT + e(1 − T) ((P−′), Δ_b ≤ m + kc_t − bc′, E_R ≥ e);
- (C_w) D ≤ a + g − Δy_w + (L_t − v_x − Δx_w)σ′ + e·[σ′ ≥ 1] for a vertex w of C (chain; LT's line form with slope
  σ′ ≥ 0; the e-term appears only for an LT of type '−', whose shortfall −L_r pays up to b(1 − cos τ_RB));
- g ≤ −X + τ(x0 + ks_t − v_x) and v_x ≥ a·s (C's left vertex is at x ≥ 0).
Facts (m ≤ 1/9, k ∈ (0.3888, 0.5556), t < 0.3564): (u − 1)/T ≥ 0.7684, and jointly G = γT ≤ 0.9197X (in
particular G ≤ X and G < aU); and K ≥ 0.4099X. (At m = 0.1 the constants were 0.8119, 0.8503, 0.4247.)
For σ′ ≤ τ, (C_w) + σ′(B) + (τ − σ′)(A) gives (1 + τ)D ≤ −aQ − K + σ′(G − ac) (w = top vertex) and
(1 + τ)D ≤ aP − K − σ′(aU − G) (w = right vertex), Q = (1 − c)(1 − s)/c, P = (1 − s)U/c. The first is ≤ 0 at σ′ = 0
and the two cover [0, τ] because their crossing condition is exactly aP + Ks − Gc ≥ 0, and
aU/(1 + s) + τK − G ≥ X[U/(s(1 + s)) + 0.4099τ − 0.9197] > 0 (the bracket is ≥ 0.598, minimum near φ ≈ 0.94). For σ′ ≥ τ, (C_w) + σ′(B) gives
the same two lines continued with slopes a(1 − c) − (X − G) and −a(U − 1) − (X − G); their crossing condition reduces
exactly to Zc² + Ksc + s²(a − X) ≥ a(1 − c)(1 − s) with Z = X − G ≥ 0, true because s²(a − X) > a s²(1 − s)
≥ a(1 − c)(1 − s). An LT of type '−' in its own case (b′) is paired with RB; then (A) carries both diagonal losses,
(B) is not needed, and the m-terms close by s² ≥ (1 − c)(1 − s). So D ≤ 0.
The mirror image (C straddling LT's bottom vertex) is the same computation, which also settles §9.5 (ii).
Checks: `code/g4/checks/tp_families.py` (at m up to 1/8: 14.1 million grid points, max −2.5e-9),
`tp_claims.py` (the four facts on 4 million random samples), `tp_straddle_lp4.py` (linear program with every bound).

---

## 10. Conclusion for m ≤ 1/9

Assume total > 2 and m ≤ 1/9. By §4 the big squares are corner-anchored, and by §5 either total ≤ 2 already or all
four wall pairs have common bands. If C avoids every S_q, the Corner Lemma gives total ≤ 2. Otherwise C meets some S_q,
and by §6 it is in a corner case (§7), a notch or straddle (§8, §9), each of which gives total ≤ 2. Contradiction.
**So total ≤ 2 whenever the smallest side is at most 1/9.**

Every interval check for this version is in `code/g4/cert_m0111/` (index in its README) and is run at some m ≥ 1/9
with size ranges that contain the true ones; each checked expression is monotone in m in the favourable direction.
Hand constants recomputed at m = 1/9: wall-pair step 2 (needs m < 0.148), gate fact (0.237 < 0.3888), (k, k) ∈ K
(m ≤ 0.251), top-vertex width (0.1611 > 0.1573), channel step (2) (1 − 2m − 1/√2 = 0.071 > 0), the small-t bounds of
G (0.188) and (P+) (t < 0.02), case (b)'s κ (3.5) and §9.6. The certificates of versions 3.2/3.3 (m = 0.1) are in
`code/g4/cert/`, those of 3.1 (m = 0.0858) in `code/g4/cert_m0858/`.

---

## 11. Open: smallest side m > 1/9

- Where the steps stop: the channel lemma's triangle step near m ≈ 0.118, the top-vertex step near 0.1225 (the width bound alone
  near 0.113, the rest through (I), `top_vertex_cert.py`),
  the band-failure branch at 0.13 (as certified), the no-double-label argument near 0.133, Q2 at 1/8, and the
  certificates, which were run only at the values listed. Equality layouts exist on both sides of 1/9:
  (1/2, 1/2, 1/2, a, 1/2 − a) with 1/2 − a ≤ 1/9 shows that Theorem A is sharp, while the same family with
  1/2 − a > 1/9 and (2/3, 1/3, 1/3, 1/3, 1/3) lie in the open range.
- Under total > 2 no triple is schedulable on one axis (§2). [numerical] Hill-climbing over layouts with all sides
  ≥ m\* and no schedulable triple (`code/bigm/nt_bigm.py`, 4 × 20 minutes) reached at most 1.7196. So a proof of
  "no schedulable triple and all sides ≥ m\* ⇒ total ≤ 2" has a numerical margin of about 0.28, but it is not proved.

---

## 12. Reproducing the checks

```
cd code/g4
sh run_all_m0111.sh  # version 3.4 certificates (m <= 1/9), logs to results/g4_m0111/
sh run_all.sh        # version 3.3 certificates (m <= 1/10) and the numerical checks, logs to results/g4/
```

Requirements: Python 3, NumPy, SciPy, mpmath. The interval checks use mpmath's `iv` context (80-bit, outward rounding).

## References

- D. J. Newman, f(5) = 2, personal communication to P. Erdős; see erdosproblems.com/106.
- Haobo Yang, *Three Squares in a Rectangle*, arXiv 2608.13595 (v2, 2026-08-27), Corollary 11 (§5).
- J. Baek, J. Koizumi, T. Ueoro, arXiv 2411.07274 (axis-parallel case).

---

## 한국어 요약

- **증명한 것:** 가장 작은 정사각형의 변이 1/9 이하이면 다섯 변의 합은 2 이하예요(3.1까지는 약 0.0858 미만, 3.2와 3.3은 1/10 이하).
- **흐름:** 합이 2보다 크다고 가정하면 큰 정사각형 4개가 네 모서리에 붙어요(이름표 보조정리). 가장 작은 정사각형 C가 모서리 자리를 막지 않으면 모서리 배치 보조정리로 끝나고, 막는 경우(모서리 삼각형, 벽 옆 홈, 걸친 경우)는 쌍 손실과 사슬 부등식으로 각각 막아요.
- **컴퓨터 인증:** 구간 산술(바깥 반올림)로 부등식들을 m = 1/9 이상의 값에서 확인했어요. `code/g4/run_all_m0111.sh`로 다시 돌릴 수 있어요.
- **3.4에서 새로 한 것:** 두 벽 정사각형의 띠가 겹치지 않는 경우를 따로 닫았어요(m ≤ 0.13). 1/10보다 조금 크면 예전의 벽 쌍 보조정리가 실제로 틀리기 때문이에요.
- **남은 것:** 가장 작은 변이 1/9보다 큰 경우예요.
