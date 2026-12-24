# Straightening, the Corner Lemma, and a reduction of f(5) ≤ 2

Prepared by AI Assistant. Version 2 of this repository (2026-12-23).

**Note (version 3):** the open statement G4 of §3 is now settled for layouts whose smallest side is below 3/2 − √2; see `F5_PROOF.md`. The range m ≥ 3/2 − √2 is still open.

This file adds three hand-proved results to the one-tilted-square work in `PROOF.md` and records where a full proof of f(5) ≤ 2 stands. Every statement is marked **[proved]** (hand proof given here) or **[numerical]** (checked by computer only).

Notation: the unit square is [0,1]², o = (1/2, 1/2). A square of side d has tilt t, s = sin t, c = cos t, u = s + c. Two squares are *disjoint* if their interiors are disjoint.

---

## 1. Lemma R (straightening a boxed square) [proved]

**Lemma R.** Let B be an axis-parallel rectangle, C a convex set, and K a square (any tilt) with K ⊂ B and K disjoint from C. Then some axis-parallel square S ⊂ B, with a vertex at a vertex of B, has side(S) ≥ side(K) and is disjoint from C.

*Proof.* Take a separating line: a unit vector m and h with K ⊂ {m·x ≥ h} and C ⊂ {m·x ≤ h}. Let q be the vertex of B that maximises m·x. Use inward coordinates x = q + (σ₁ξ, σ₂η) with ξ ∈ [0, w], η ∈ [0, h_B] and σᵢ = −sign(mᵢ). Then m·x = m·q − (|m₁|ξ + |m₂|η), so K lies in the right triangle {ξ, η ≥ 0, |m₁|ξ + |m₂|η ≤ e} with e = m·q − h, and also in B.

The largest square in a right triangle with legs on the axes is the axis square at the right angle (Lemma T, `PROOF.md` §4). So side(K) ≤ s* := min(w, h_B, e/(|m₁| + |m₂|)). The axis square {0 ≤ ξ, η ≤ s*} lies in B and satisfies |m₁|ξ + |m₂|η ≤ e, so it lies in {m·x ≥ h} and is disjoint from C. ∎

**Corner form.** With B = [0,1]²: if K is separated from C by a line whose normal (pointing from C to K) lies in the closed quadrant toward a corner q of the unit square, then the axis square of side side(K) at corner q is disjoint from C.

---

## 2. The Corner Lemma [proved]

**Corner Lemma.** Let C be a square of side d in [0,1]². Put four axis-parallel squares at the four corners: A = [0,a]², B = [1−b,1]×[0,b], P = [0,p]×[1−p,1] and Q = [1−q,1]². Suppose they are pairwise disjoint and each is disjoint from C. Then

  d + a + b + p + q ≤ 2.

Equality needs tilt 0 (or d = 0).

### 2.1 Reduction to C alone

Let δ_A(C) = min over x ∈ C of max(x₁, x₂), the L∞ distance from the corner (0,0) to C. Define δ_B, δ_P, δ_Q in the same way from the other corners. A avoids C, so a ≤ δ_A, and so on.

Cut the square by its two diagonals into four closed sectors:
- S_B = {y ≤ x, y ≤ 1−x} (bottom),
- S_T (top),
- S_L (left),
- S_R (right).

For a point x of C in S_B we have δ_A ≤ x₁ and δ_B ≤ 1 − x₁. Hence a + b ≤ 1 − w_x(C ∩ S_B), where w_x is the width of the x-projection. Likewise:
- p + q ≤ 1 − w_x(C ∩ S_T),
- a + p ≤ 1 − w_y(C ∩ S_L),
- b + q ≤ 1 − w_y(C ∩ S_R).

Pair sums are ≤ 1 in any case, since the corner squares are disjoint. Therefore

  total ≤ 2 + d − max(rows, cols), with rows = w_x(C∩S_B) + w_x(C∩S_T) and cols = w_y(C∩S_L) + w_y(C∩S_R).

So it suffices to prove **Claim S: max(rows, cols) ≥ d**, except when o ∈ C.

### 2.2 The case o ∈ C

Here Lemma O of the f(5) notes applies. Its proof is a direct computation at the vertices of C. It needs, for each corner square, a separating line from C whose normal lies in that corner's closed quadrant, and a corner square always has one. So the total is ≤ 2.

### 2.3 Half-plane lemma

**Half-plane lemma.** Let the centre of C lie on the line y = x. Then the x-width of C ∩ {y ≤ x} equals d(1 + sc)/u = d(1 + φ), where φ = (1−c)(1−s)/u ≥ 0.

*Proof.* This is a direct vertex computation; `code/corner/corner_checks.py` check 1 agrees to 4e-16.

- If the centre lies strictly below the line, C ∩ {y ≤ x} contains a translate of the centred piece, so the width is still ≥ d.
- Reflecting in a line perpendicular to the diagonal maps the half-plane to itself and exchanges x- and y-widths. So the y-width obeys the same bound.

### 2.4 Proof of Claim S when o ∉ C

**(i) C meets no diagonal.** Then C lies in one open sector, whose across-width is du ≥ d.

**(ii) C meets exactly one diagonal.** Then C lies in the two sectors on either side of it. Apply the half-plane lemma on the side that contains the centre.

**(iii) C meets both diagonals.** C lies in an open half-plane through o. So it spans one middle sector M, meets the two neighbours of M, and misses the opposite sector.

If the centre lies in a neighbour, argue as in (ii).

If the centre lies in M, take M = S_B and t ≤ π/4 (the reflection x ↦ 1−x covers the rest). With o as origin:
- every left point of C lies below y = −x,
- every right point of C lies below y = x.

Both hold because C misses S_T. Let e₁ and e₂ be the distances of the centre below the two diagonals, and put E_i = √2·e_i/d. All widths below are in units of d:

- rows = λ(E₁) + λ′(E₂) and cols = κ(E₁) + κ′(E₂), where:
- λ(E) = (c−s)/2 + s(E+s)/u for E ≤ c, and u/2 after.
- λ′(E) = (s−c)/2 + c(E+c)/u for E ≤ s, and u/2 after.
- κ(E) = (1 + cs − cE)/u for E ≤ s; u − c(E+s)/u − s(E−s)/(c−s) for s ≤ E ≤ c; and 0 after.
- κ′(E) = (1 + cs − sE)/u for E ≤ s; c(c−E)/(c−s) for s ≤ E ≤ c; and 0 after.

These formulas come from the vertices of C; check 2 confirms them against clipped polygons to 1e-14. Now split by regions:

- **R1** (E₁, E₂ ≤ s): cols ≥ (2 + cs − s²)/u ≥ 1, since cs ≥ s² and u ≤ √2.
- **R2** (E₂ ≥ s): rows ≥ λ(0) + u/2 = 1/(2u) + u/2 ≥ 1.
- **R3** (E₁ ≥ c): rows ≥ u/2 + λ′(0) = u/2 + 1/(2u) ≥ 1.
- **R4** (s ≤ E₁ ≤ c, E₂ ≤ s): rows < 1 means sE₁ + cE₂ < δ := c + s − 1.
  - cols is linear and decreasing in both variables, and along the line sE₁ + cE₂ = δ it decreases as E₁ grows.
  - So its minimum over {rows < 1} is at E₂ = 0, E₁ = δ/s. Note δ/s ≤ c because (1−c)(1−s) ≥ 0.
  - There, **cols − 1 = c(1−c)(1−s) / (s(c−s)) ≥ 0** (check 3, SymPy).

So max(rows, cols) ≥ 1 in every region. ∎

### 2.5 Independent checks [numerical]

- **81 patterns:** `code/corner/corner_patterns_lp.py`. For each corner the separating normal is horizontal, vertical, or the facing edge normal of C; over the 81 type patterns on a 180-point tilt grid, the LP maximum is exactly 2.
- **Direct check:** `code/corner/corner_checks.py` check 5. It moves C adversarially and solves an LP for the best corner sides. The largest value found was 1.9999994; values near 2 occur only near tilt 0.
- Outputs are in `results/corner_*.txt`.

---

## 3. A reduction of f(5) ≤ 2

Put the earlier results together:
- Yang (arXiv 2608.13595) for a guillotine cut,
- the chain lemma for three squares with pairwise disjoint x- or y-projections,
- pair scheduling (Lemma P) and schedulable triples (T1),
- Lemma R,
- Lemma O,
- the Corner Lemma.

These give:

**Theorem (conditional).** Suppose some square C of a five-square layout satisfies

  **(G4)** sorting the other four sides as k₁ ≥ k₂ ≥ k₃ ≥ k₄, and C's corner distances as δ₁ ≥ δ₂ ≥ δ₃ ≥ δ₄, we have kᵢ ≤ δᵢ for every i.

Then the total is ≤ 2.

*Proof.* G4 is Hall's condition for matching the four sides to corners with kᵢ ≤ δ_q. Put an axis square of side kᵢ at the matched corner. Each one avoids C. Any two of them are disjoint, because any two of the original sides sum to ≤ 1 (Lemma P). Now apply the Corner Lemma. ∎

**When the total exceeds 2** [proved]:
- Every three squares sum to more than 1, so there is no schedulable triple, no axis 3-chain and (Yang) no guillotine cut.
- The four largest sides lie in (1/2 − m, 1/2 + m), where m is the smallest side, and any two of them sum to more than 1 − m.

**Label lemma** [proved]. Assume the total exceeds 2 and m < 0.0858 (version 3.2: m ≤ 1/10; version 3.4: m ≤ 1/8, see `F5_PROOF.md` §4; the whole theorem holds for m ≤ 1/8 since 3.6). Take two big squares scheduled on some axis. The first one's window starts before m and the second one's ends after 1 − m. A big square cannot do both on one axis, because its window is shorter than 1 − 2m. Checking all six pairs shows the four big squares take the four corner types exactly once. Each one's bounding box is within m of the two walls of its own corner.

**What is open.**
- **G4 itself.** [numerical] It holds in every sampled layout with no guillotine cut, no axis 3-chain and no schedulable triple. Adversarial searches over about 2,000 restarts found no failure. Proving it needs a quantitative bound on how far the four big squares can tilt and slide away from their corners. That is the small-tilt stability question in a cleaner form: only C may tilt a lot.
- **Small m only.** The label lemma covers only m < 0.0858 (m ≤ 1/10 since version 3.2, m ≤ 1/8 since 3.4). Near the axis-parallel equality layout (2/3, 1/3, 1/3, 1/3, 1/3), the square closest to o is not a valid choice of C. G4 then needs a different C, for example one of the 1/3 squares.

---

## 4. What this adds to the one-tilted case

The corner configuration (C plus four axis squares at the corners) is a one-tilted configuration. It is now proved by hand for **all** sizes and tilts, including s < 0.02 and t < 0.02. Those are exactly the ranges that the interval cover of `PROOF.md` §5 leaves open for general one-tilted layouts.

---

## 한국어 요약

- **곧게 펴기 보조정리 (손 증명):** 상자 안의 기울어진 정사각형은 장애물 하나를 피한 채, 상자 모서리에 붙은 곧은 정사각형으로 바꿀 수 있어요. 바꿔도 크기가 줄지 않아요.
- **모서리 배치 보조정리 (손 증명):** 기울어진 정사각형 C 하나와 네 모서리의 곧은 정사각형 4개를 합하면 2 이하예요. 크기와 각도에 제한이 없어요. 마지막 경우는 c(1−c)(1−s)/(s(c−s)) ≥ 0 하나로 끝나요.
- **f(5) ≤ 2의 조건부 증명:** 나머지 4개의 크기를 C의 네 모서리 거리와 정렬해서 비교해요. 각 크기가 거리보다 작거나 같으면(G4) 합 ≤ 2예요. G4는 수치로만 확인했어요.
- **열린 부분:** G4의 증명이에요. 모서리 근처 큰 정사각형 4개가 얼마나 기울고 밀릴 수 있는지 정량적으로 묶어야 해요.
