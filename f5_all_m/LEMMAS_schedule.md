# The scheduling graph: lemmas valid for every m

Prepared by AI Assistant, 2026-12-24.
Sections 1–9 are hand proofs. They use Lemma P, L1, L3, L6 of `LEMMAS_loss.md` and the Vertex Lemma (`F5_PROOF.md` §9.1), and they hold for **every** smallest
side m. Section 11 is a computer enumeration, not a proof.

**Main results**

- **Corollary (hand proof):** f(5) ≤ 2 + (2 − √2)/3 ≈ 2.1953. The Cauchy–Schwarz bound is √5 ≈ 2.2361.
- **Structure theorem:** a layout with total > 2 has one of a few combinatorial types (S5, S6). This needs no upper limit on m.

## 0. The graph

Five interior-disjoint squares, sides s_i, tilts t_i, u_i = |cos t_i| + |sin t_i| ∈ [1, √2]. The window of square i on an axis has length s_i u_i.

By Lemma P every pair can be scheduled on the x-axis or the y-axis. Choose **one** such axis for each pair. Direct the edge from the
square whose window has the smaller centre to the other one (ties by index).

- **The centre order is always allowed.** "A first" is possible iff end_B − start_A ≥ a + b. This length is
  (c_B − c_A) + (half the sum of the window lengths), so it is larger in the centre order than in the opposite order.
- So G_x and G_y are **acyclic**, and together they contain every pair exactly once.

A square is *x-middle* if it has both an incoming and an outgoing edge in G_x; *y-middle* is the same for G_y.

---

## 1. S1: path lemma [proved]

**S1.** If S_1 → S_2 → … → S_j is a directed path in G_x (or in G_y), then

  s_1 + s_j + Σ_{1<i<j} s_i(2 − u_i) ≤ 1.

*Proof.* Let e_i be the right end of S_i's window. The edge S_1 → S_2 gives e_2 ≥ s_1 + s_2. For 1 < i < j the window of S_i starts at
e_i − s_i u_i, so the edge S_i → S_{i+1} gives e_{i+1} ≥ e_i − s_i u_i + s_i + s_{i+1}. Add these; e_j ≤ 1 gives
Σ s_i − Σ_{1<i<j} s_i(u_i − 1) ≤ 1. ∎

For a path A → P → R: **a + r + p(2 − u_P) ≤ 1.**

---

## 2. S2: a middle square always exists [proved]

**S2.** In every five-square layout some square P is x-middle or y-middle. If D, E are the two squares outside a path A → P → R, then

  total ≤ 2 + p(u_P − 1) − dφ(t_D) − eφ(t_E).

*Proof.* If no square were middle, every square would be a source or a sink in G_x and in G_y. That gives at most four label pairs, and
two squares with the same pair could not be joined in either graph. Five squares need five pairs, a contradiction. The bound is S1
plus L3 for D, E. ∎

- **Axis-parallel squares:** u_P = 1, so total ≤ 2. This is a short proof of g(5) = 2.
- **Under total > 2 every middle square is tilted**, with p(u_P − 1) > dφ(t_D) + eφ(t_E) for each path through it.

---

## 3. S3: double-middle lemma [proved]

**S3.** If the four squares other than P split into two pairs {A, R}, {A′, R′} such that A → P → R and A′ → P → R′ are paths (on the
same axis or on different axes), then

  total ≤ 2 − p(3 − 2u_P) ≤ 2 − (3 − 2√2)p < 2.

*Proof.* Add the two inequalities of S1 and p. ∎

**Consequence.** If total > 2, no square is both x-middle and y-middle: each pair uses one axis, so the four neighbours are distinct.

---

## 4. S4: no path of four squares [proved]

**S4.** If G_x or G_y contains a directed path with four squares and e is the fifth side, then

  total ≤ 2 − (3 − 2√2)(1 − e) < 2.

*Proof.* By S1, total ≤ 1 + e + s_2(u_2 − 1) + s_3(u_3 − 1). By Lemma P, s_2, s_3 ≤ 1 − e. So total ≤ 1 + e + 2(√2 − 1)(1 − e). ∎

---

## 5. S5: structure under total > 2 [proved]

**S5.** Suppose total > 2. Then:

- **(a)** Two x-middle squares are never joined in G_x, so they are joined in G_y. The same holds with x and y exchanged.
- **(b)** There are at most two x-middle and at most two y-middle squares, and no square is both.
- **(c)** The squares that are not middle on either axis have different corner labels among LB, RB, LT, RT
  (L = source in G_x, R = sink in G_x, B and T the same for G_y).
- **(d)** There are not two x-middle and two y-middle squares at the same time.

*Proof.*
- (a) If P → P′ are both x-middle, take A → P and P′ → R. G_x is acyclic, so A, P, P′, R are distinct and form a path of four. This
  contradicts S4.
- (b) Three x-middle squares would be pairwise joined in G_y. The middle one of these three is also y-middle, against S3.
- (c) Two squares with the same label pair cannot be joined in either graph. (A square with no edge in one graph gets either label
  there.)
- (d) By (a) the x-middle squares are MB and MT, and the y-middle squares are LM and RM. By symmetry let the fifth square be LB. MB and
  MT need a sink in G_x, and only RM is one, so MB–RM and MT–RM are x-edges. But RM needs a sink in G_y, and only MT is one, so
  MT–RM is a y-edge. Contradiction. ∎

---

## 6. S6: exactly one middle square; a hand bound for f(5) [proved]

**S6.** Suppose total > 2 and only one square P is middle. Then the other four carry the labels LB, RB, LT, RT once each. Up to a
symmetry of the unit square:

- P is joined to LB and RB in G_x, so k_LB + k_RB + p(2 − u_P) ≤ 1;
- P is joined to at least one of LT, RT in G_y, and P comes first in that pair.

So P sits between the two bottom squares and before a top square. No condition on m is needed.

*Proof.* The labels are S5 (c). Let P be x-middle; by S3 it is not y-middle, so its G_y-neighbours are all top or all bottom squares. By
reflection, no bottom square is among them, so LB and RB are G_x-neighbours. If LT and RT were too, the paths LB → P → RB and
LT → P → RT would give S3. ∎

**One tilted square.** If only one square is tilted and total > 2, it is the only middle square (S2), so S6 applies to it. This covers the
ranges s < 0.02 and t < 0.02 as well. It is a reduction, not a proof that such layouts have total ≤ 2.

**Corollary.** f(5) ≤ 2 + (2 − √2)/3 ≈ 2.1953.

*Proof.* Take P, D, E as in S2 and u = u_P. By L3, d + e ≤ 1 and d, e ≤ 1 − p(1 + φ), where 1 + φ = (u² + 1)/(2u). With S1,

  total ≤ p + 1 − p(2 − u) + min(1, 2 − 2p(1 + φ)).

The first option increases with p and the second decreases, so the maximum is where p = u/(u² + 1). Its value is
2 + u(u − 1)/(u² + 1), which increases with u. Put u = √2. ∎

---

## 7. S7: the middle square loses more against every partner [proved]

**S7.** Let A → P → R be a path in G_x, σ = min(sin t_P, cos t_P), and g = min(a, r) − p(u_P − 1). If g ≥ 0, then for **every** other square Q

  p(1 + φ(t_P)) + q(1 + φ(t_Q)) + (σ/u_P)·min(pσ, g) ≤ 1.

*Proof.* From the edges, P's window starts at or after a − p(u_P − 1) and ends at or before 1 − r + p(u_P − 1). So P's box is at least g away
from both side walls. Use L6 for P and Q, keeping only P's terms: the loss is at least pσ|α − a_P| + αg. If α ≥ a_P this is at least
a_P·g. If α < a_P it is pσ(a_P − α) + αg ≥ a_P·min(pσ, g). After the reflection in L6, a_P is cos t_P/u_P or sin t_P/u_P, so a_P ≥ σ/u_P. ∎

A middle square cannot use a corner of the unit square, so it pays either for the gap or for turning away from its best direction.

---

## 8. S8: a middle square next to a middle square [proved]

**S8.** Suppose A → P → P′ is a path on one axis and B → P′ → C is a path on the other axis, and these are the five squares. Then

  total ≤ 2 + p(u_P − 1) − p′(2 − u_P′).

In particular total ≤ 2 if p ≤ √2·p′.

*Proof.* Add the two S1 inequalities a + p′ + p(2 − u_P) ≤ 1 and b + c + p′(2 − u_P′) ≤ 1. For the last claim,
p(√2 − 1) ≤ p′(2 − √2) iff p ≤ √2·p′. ∎

---

## 9. S9: column lemma [proved]

The notch argument of `F5_PROOF.md` §8–9 uses offsets below m. This version has no condition on m.

**Notation.** P has side p, tilt t, u = u_P, and its bounding box has left gap x0, right gap x1 and bottom gap y0. Put
κ(q, r) = q·sin r·cos r/u(r) for a square of side q and tilt r, and κ_P = κ(p, t). An axis-parallel square has κ = 0.

**S9.** Let ℓ: y = ℓ0 + σx with σ ≥ 0 be a line with P below it and a square A (side a) above it. Let D (side d) be above A: some line with normal
(τ, 1) separates them, D on the upper side. Let X_D be the left gap of D's box. Suppose

- (i) τ ≥ 0 and w := X_D + κ(d, t_D) ≤ a, or
- (ii) τ < 0 and the top vertex of A has x-coordinate at most d(1 + φ_D); then put w := 0.

Then

- **(a)** a + d(1 + φ_D) + ℓ0 + σ(a − w) ≤ 1;
- **(b)** ℓ0 ≥ y0 − σx0 + p(1 + φ_P) − σκ_P;
- **(c)** a + d ≤ 1 − y0 − p(1 + φ_P) + σ(κ_P + w − (a − x0)).

*Proof.*
- (a)(i). The Vertex Lemma for A gives max_A(y + τx) ≥ ℓ0 + a(1 + max(σ, τ)). Average y + τx over D's bottom and left vertices with weights
  cos t_D/u_D and sin t_D/u_D, as in L1, and use that D's box starts at height at most 1 − d·u_D:
  min_D(y + τx) ≤ 1 − d·u_D + τX_D + (1 + τ)κ(d, t_D) = 1 − d(1 + φ_D) + τw.
  So a + d(1 + φ_D) + ℓ0 + a·max(σ, τ) − τw ≤ 1, and a·max(σ, τ) − τw ≥ σ(a − w) because w ≤ a.
- (a)(ii). Let v be A's top vertex. The Vertex Lemma (second slope 0) gives v_y ≥ ℓ0 + a(1 + σ). By L1 for D with normal (τ, 1),
  d(1 + φ_D)(1 + |τ|) ≤ 1 − v_y + |τ|v_x. Use v_x ≤ d(1 + φ_D).
- (b) ℓ0 ≥ max_P(y − σx). At P's centre this function is y0 + pu/2 − σ(x0 + pu/2), and P adds at least (p/2)(1 + σ)/u by (F1).
  Use (u + 1/u)/2 = 1 + φ_P and (u − 1/u)/2 = sin t cos t/u.
- (c) Insert (b) in (a) and drop dφ_D. ∎

**When a − x0 > 0.** If a ≤ x0, the axis square [0, a]² at LB is disjoint from P, so A does not block its corner. So for a blocking A the term
−σ(a − x0) helps.

---

## 10. S10–S12: replaced by the push theorem

S10 (two raised squares), S11 and S12 (one raised square) are special cases of the push theorem in `second_route/LEMMAS_push.md`, which has the proofs. It needs no
scheduling graph and holds for any P with side at most 1/2.

---

## 11. What is left [enumeration by `patterns_enum.py`; numerical]

- Removing the graphs excluded by S3 (different axes) and S4 leaves 57,600 labelled patterns: 67 classes up to relabelling and the
  symmetries of the square.
- With pair sums ≤ 1 and S1 only, a linear program in the sides closes 9 classes.
- With L3 and S7 added, and the tilts of the middle squares searched numerically, **30 classes** have maximum ≤ 2. The 21 new ones have
  maxima at most about 1.983. **Update:** this is now certified with exact rational arithmetic for 27 of the 30 (`F5_REDUCTION.md` §6.4). The other three are closed by S3.
- **37 classes remain:** 7 with one middle square (S6; maximum about 2.185), 19 with two, and 11 with three.
- These inequalities alone do not prove f(5) ≤ 2. For the S6 classes the maximum has P at 45° with side about 0.45, and S9 and the push theorem
  (not in the enumeration) are aimed at exactly these.

---

## 한국어 요약

- **그래프:** 정사각형 쌍마다 x축이나 y축 하나를 골라 화살표를 그려요. 모든 결과가 m의 크기와 상관없이 성립해요.
- **S1:** A → P → R이면 a + r + p(2 − u) ≤ 1이에요.
- **S2:** 다섯 개면 반드시 가운데 정사각형 P가 있어요. 합이 2를 넘으려면 P는 기울어 있어야 해요.
- **S3, S4:** P가 두 번 가운데이거나, 한 축에 네 개가 늘어서면 합은 2보다 작아요.
- **S5, S6:** 합이 2를 넘는 배치의 구조가 몇 가지로 좁혀져요. 가운데가 하나뿐이면 나머지 넷은 네 모서리 이름표를 하나씩 가져요.
- **따름정리:** f(5) ≤ 2 + (2 − √2)/3 ≈ 2.1953이에요. 코시-슈바르츠의 √5 ≈ 2.2361보다 좋아요.
- **S7:** 가운데 정사각형은 양쪽 벽에서 떨어져 있어서, 어느 짝과도 손실이 더 생겨요.
- **S8:** 가운데 정사각형 둘이 이어져 있으면 합 ≤ 2 + p(u − 1) − p′(2 − u′)예요.
- **S9 (세로 줄 보조정리):** A가 P 위에 얹혀 있고 D가 그 위에 있으면, P의 높이만큼 a + d가 줄어요. m 조건이 없어요.
- **S10–S12:** `second_route/LEMMAS_push.md`의 정리 하나로 합쳤어요.
- **남은 것:** 67가지 중 30가지가 수치로 닫히고 37가지가 남아요.
