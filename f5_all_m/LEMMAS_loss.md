# Tilt-loss lemmas

Prepared by AI Assistant, 2026-12-24.
Every lemma below has a hand proof here. Section 7 (where to use them) lists suggestions that have **not** been run.

## 0. Notation

- u(ψ) = |cos ψ| + |sin ψ|.
- φ(t) = (u(t) − 1)²/(2u(t)), as in `PROOF.md`. Then **1 + φ = (u + 1/u)/2**, and 0 ≤ φ ≤ 3/(2√2) − 1 ≈ 0.0607.
- n_ψ = (cos ψ, sin ψ); hi(ψ) = max of n_ψ·x over the unit square.
- A square of side q and tilt t has *inflated side* q(1 + φ(t)).

Two facts used throughout:

- **(F1)** u(ψ) ≤ u(t)·u(ψ − t). Expand cos ψ and sin ψ with ψ = t + (ψ − t) and use the triangle inequality.
- **(F2)** A square of side q and tilt t has width q·u(ψ − t) along n_ψ.

| Item | Statement | Relation to 3.9 |
|---|---|---|
| L1 | Sharp Lemma T | sharpens Lemma T (`NOTES_full.md`, "Central bound B(D) and Lemma T") |
| L2 | Chain lemma with tilted ends | sharpens the chain lemma |
| L3 | Additive pair lemma | closed form; follows from the general two-square theorem in the notes |
| L4 | Loss budget and size facts | sharpens the size facts of `F5_PROOF.md` §4 |
| L5 | Central-square lemma, no side condition | removes the triangle condition and adds the outer losses |
| L6 | Unified pair lemma | one closed formula for all tilts; contains the same-tilt and opposite-tilt theorems |

---

## 1. L1: sharp Lemma T [proved]

**L1.** A square of side q and tilt t inside {x ∈ [0,1]² : n_ψ·x ≥ h} satisfies

  q(1 + φ(t)) ≤ (hi(ψ) − h)/u(ψ).

*Proof.* As for Lemma T. Take cos ψ, sin ψ ≥ 0, so hi = u(ψ). Let t ∈ [0, π/2) and v = u(t). The bounding box starts at
(x0, y0) with x0, y0 ≤ 1 − qv. The bottom vertex is (x0 + q sin t, y0) and the left vertex is (x0, y0 + q cos t).
Average n_ψ·x over these two vertices with weights cos t/v and sin t/v:

  min over the square ≤ u(ψ)(1 − qv) + u(ψ)·q sin t cos t/v = u(ψ)[1 − q(v² + 1)/(2v)] = u(ψ)[1 − q(1 + φ(t))],

using sin t cos t = (v² − 1)/2. The minimum is at least h. ∎

The proof in the notes then uses (v² − 1)/(2v) ≤ v − 1. The amount lost in that step is exactly φ(t).

---

## 2. L2: chain lemma with tilted ends [proved]

**L2.** Let S_1, …, S_k (k ≥ 2) have sides s_i and tilts t_i, each beyond the previous one along n_ψ. Then

  s_1(1 + φ(t_1)) + s_k(1 + φ(t_k)) + Σ_{1<i<k} s_i·u(ψ − t_i)/u(ψ) ≤ 1,

and therefore, with no reference to ψ,

  s_1(1 + φ(t_1)) + s_k(1 + φ(t_k)) + Σ_{1<i<k} s_i/u(t_i) ≤ 1.

*Proof.* Use L1 for S_k, and L1 after x ↦ (1,1) − x for S_1. By (F2) each middle square takes width s_i·u(ψ − t_i), and the
unit square has width u(ψ). Divide by u(ψ). The second form is (F1). ∎

---

## 3. L3: additive pair lemma [proved]

**L3.** Two interior-disjoint squares with sides p, q and tilts t, r in the unit square satisfy

  p(1 + φ(t)) + q(1 + φ(r)) ≤ 1.

*Proof.* L2 with k = 2, along the normal of a separating line. ∎

- **Special cases.** r = 0 is the tilted pair lemma (`PROOF.md` §4.2). r = t is the same-tilt theorem in the notes,
  because 1/(1 + φ) = 2u/(u² + 1).
- **Sharp** for r = 0 and for r = t: put the squares in opposite corners with facing edges on one line.
- **Relation to the notes.** The "two-square theorem, general tilts" has coefficients that depend on the separating normal.
  L3 is a weaker consequence, but it is one formula for all tilts and all normals.
- **Weaker for opposite tilts.** For tilts t and −t the theorem in the notes has a first-order loss and should be used instead.

---

## 4. L4: loss budget and sharper size facts [proved]

Let m be the smallest side, and let the four other squares have sides k_i and tilts t_i. Write φ_i = φ(t_i). For {i, j, l, r} = {1, 2, 3, 4}:

- **(a)** total ≤ 2 + m − Σ k_iφ_i.
- **(b)** If total > 2, then Σ k_iφ_i < m.
- **(c)** If total > 2, then (k_j − k_i) + 2k_jφ_j + k_lφ_l + k_rφ_r < m.
- **(d)** If total > 2, then 2k_j + 3k_jφ_j + Σ_{i≠j} k_iφ_i < 1 + m.

*Proof.*
- (a) Split the four squares into two pairs and add L3 for each pair. (b) is immediate.
- (c) By L3, k_l ≤ 1 − k_j − k_jφ_j − k_lφ_l, and the same for r. Hence
  total ≤ m + k_i + k_j + 2 − 2k_j − 2k_jφ_j − k_lφ_l − k_rφ_r.
- (d) Use L3 for j with each of the other three: total ≤ m + k_j + 3 − 3k_j − 3k_jφ_j − Σ_{i≠j} k_iφ_i. ∎

With all φ = 0, (c) and (d) are the facts in `F5_PROOF.md` §4: two big sides differ by less than m, and k_j < (1 + m)/2.

**Limit.** Under total > 2, Σ k_i ≤ 2, so Σ k_iφ_i ≤ 0.1214. Hence (b) alone excludes nothing once m > 0.1214. In the open
range m > 0.1449 these facts are only extra terms for other inequalities.

---

## 5. L5: central-square lemma without the triangle condition [proved]

**L5.** Let D have side d and tilt θ, u = u(θ). Suppose the other four squares, with sides q_i and tilts t_i, lie beyond the four
distinct edge lines of D. Then

  total ≤ 2 − d(2 − u)/u − Σ q_iφ(t_i) < 2.

*Proof.* Along each of the two edge normals of D there is a chain Q, D, Q′. In L2 take ψ equal to that normal: the middle
coefficient is 1/u. So q + q′ ≤ 1 − d/u − qφ − q′φ′. Add the two chains and d. ∎

The version in the notes assumes that each region beyond an edge is a corner triangle. L1 does not need this.

---

## 6. L6: unified pair lemma [proved]

For a tilt t ∈ [0, π/2) put c = cos t, s = sin t, **σ_t = min(s, c)** and **a_t = c/(c + s)**. An axis-parallel square has σ = 0.

**L6.** Let P (side p, tilt t) and Q (side q, tilt r) be interior-disjoint squares in the unit square. After a reflection, let P be
towards the corner (0,0) and Q towards (1,1) along the separating normal. Let X be the gap from P's bounding box to the left wall plus the gap
from Q's box to the right wall, and Y the same for bottom and top. Then for some α ∈ [0, 1]

  p(1 + φ(t)) + q(1 + φ(r)) + pσ_t|α − a_t| + qσ_r|α − a_r| + αX + (1 − α)Y ≤ 1.

*Proof.* Let n_ψ, ψ ∈ [0, π/2], separate them, and α = cos ψ/u(ψ). Each coordinate of P's centre is p·u(t)/2 plus its gap, and the same
holds for Q from the opposite walls. Write the separation as in L1 and divide by u(ψ):

  (p/2)[u(t) + ρ_t(α)] + (q/2)[u(r) + ρ_r(α)] + αX + (1 − α)Y ≤ 1,  ρ_t(α) = u(ψ − t)/u(ψ).

Expanding |cos(ψ − t)| + |sin(ψ − t)| gives ρ_t(α) = max( c + s(1 − 2α), s + c(2α − 1) ). The two lines meet at α = a_t with value 1/u(t),
and their slopes are −2s and 2c. So ρ_t(α) ≥ 1/u(t) + 2σ_t|α − a_t|. ∎

**Corollary (all tilts, one formula).**

  p(1 + φ(t)) + q(1 + φ(r)) + min(pσ_t, qσ_r)·|a_t − a_r| ≤ 1.

- t = r gives the same-tilt theorem of the notes.
- For tilts t and −t it gives exactly the opposite-tilt theorem of the notes,
  p + q ≤ 1 − (u − 1)²/(u² + 1) − min(p, q)·s(c − s)/(1 + cs). (Use |a_t − a_r| = (c − s)/u and 1 + cs = (u² + 1)/2.)
- The notes list general tilts (t1, t2) through a formula that depends on the normal. Here the normal is gone. The loss is first order in
  |a_t − a_r| whenever both squares are tilted in different directions.

---

## 7. Suggested uses [not run]

1. **(P+), §8.** With q ≤ 1 − b − bφ(τ) for the pair LT–RB, the closing row becomes

     b − k ≥ m − b(1/c′ − 1) − bφ(τ).

   At the critical point given in §8 (b = 1/2, τ ≈ 0.35) the extra term is about 0.0155. In `plus_cert_m0145.py`, with
   `up = cp + sp`, the test is `((b-k)-M+b*(1/cp-1)+b*(up-1)**2/(2*up)).a >= 0`.
2. **Double band failure, §5.** Replace k_i + k_j ≤ 1 by L3 where it is used, and add (c) and (d) as closing rows.
   Whether this gets past m = 0.15 is unknown.
3. **Where a pair has a common band,** keep using k(1/c − 1). It is at least kφ(t), so L3 adds nothing there. L3 is for pairs
   without a band and for the diagonal pairs.

---

## 한국어 요약

- **L1 (날카로운 Lemma T):** 기존 증명의 마지막에 버리던 양이 정확히 φ(t)예요. 그걸 남기면 q가 q(1 + φ)로 바뀌어요.
- **L2 (양 끝이 기운 사슬):** 사슬 보조정리의 양 끝에도 φ 손실이 붙어요.
- **L3 (더하는 짝 보조정리):** p(1 + φ(t)) + q(1 + φ(r)) ≤ 1. 노트의 일반 두 정사각형 정리에서 나오는 간단한 꼴이에요.
- **L4 (손실 예산):** 합이 2를 넘으면 큰 네 정사각형의 손실 합이 m보다 작아요. 크기 조건 두 개도 더 세져요.
- **L5 (중앙 정사각형):** 노트에 남아 있던 삼각형 조건이 필요 없어요.
- **L6 (통합 짝 보조정리):** 같은 방향, 반대 방향, 아무 각도나 식 하나로 돼요. 노트의 두 정리가 특수한 경우로 나와요.
- **한계:** 이것만으로는 m > 0.1449를 닫지 못해요. 7절의 적용은 아직 돌려 보지 않았어요.

---

## Lemma P: a shorter proof [proved, also in Lean]

Let a line with normal (a, b), a, b ≥ 0, separate square 1 (below) from square 2 (above). Let s₁, s₂ be the sides, (Xᵢ, Yᵢ) the box corners, and Kᵢ = 1 + φᵢ.

- Average the right and the top vertex of square 1 with weights sin t₁/u₁ and cos t₁/u₁, and the bottom and the left vertex of square 2 as in L1:
  aX₁ + bY₁ + (a + b)s₁K₁ ≤ aX₂ + bY₂ + (a + b)s₂(u₂ − K₂).
- Suppose "1 before 2" fails on both axes: X₂ + s₂u₂ < X₁ + s₁ + s₂, and the same for Y. Add these with weights a and b, and use the line above: s₁K₁ + s₂K₂ < s₁ + s₂.

This is false because Kᵢ ≥ 1. The other signs of a and b follow by reflection. ∎
