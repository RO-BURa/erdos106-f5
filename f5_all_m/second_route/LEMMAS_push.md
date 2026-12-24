# Push theorem: free and pushed squares around any P

Prepared by AI Assistant, 2026-12-24.
Hand proofs. Used from elsewhere: the Corner Lemma (`CORNER.md`), pair sums ≤ 1 (Lemma P), the Vertex Lemma (`F5_PROOF.md` §9.1), and L1 (`LEMMAS_loss.md`). No condition on the smallest side m, and no scheduling graph.

This file replaces S10–S12 of `LEMMAS_schedule.md`.

## 0. Setting

Five interior-disjoint squares in [0,1]². Choose one of them as P, with side p and tilt t ∈ [0, π/2). Put c = cos t, s = sin t, T = tan t, u = c + s.
P's bounding box has gaps x0 (left), x1 (right), y0 (bottom), y1 (top), so x0 + x1 = y0 + y1 = 1 − pu. Its vertices are

  V_l = (x0, y0 + pc), V_b = (x0 + ps, y0), V_r = (x0 + pu, y0 + ps), V_t = (x0 + pc, y0 + pu).

Assign the other four squares to the corners: A to LB, B to RB, D to LT, E to RT, with sides a, b, d, e. Any assignment is allowed.

**Free.** A square is *free* if the axis square of its side at its corner is disjoint from P. So if B is free, then b ≤ max(1 − x, y) for every (x, y) ∈ P,
and similarly at the other corners.

**Pushed.** A is *pushed up* (partner D) if A is not free and there is a line y = ℓ(x) of slope ≥ 0 with P below it and

  a + d ≤ 1 − ℓ(a).

The other seven pushes are the images of this one under the symmetries of the unit square. Each square can be pushed in two directions:

| Square | vertical push (partner) | horizontal push (partner) |
|---|---|---|
| A | up (D) | right (B) |
| B | up (E) | left (A) |
| D | down (A) | right (E) |
| E | down (B) | left (D) |

---

## 1. When is a blocked square pushed? [proved]

Let A lie above the line ℓ(x) = ℓ0 + σx (σ ≥ 0) and P below it. Let a line with normal (τ, 1) separate A from D, with D on the upper side. Put
w = X_D + d·sin t_D cos t_D/u(t_D), where X_D is the left gap of D's box.

**N1.** a + d ≤ 1 − ℓ(a) holds in each of these cases:

- **(i)** τ ≥ 0, and w ≤ a·ω_A with ω_A = u_A/(1 + sin θ_A); **in particular whenever w ≤ a/2.** Here θ_A ∈ [0, π/2) is A's tilt
  (no condition on the angles of the two separating lines);
- **(ii)** τ < 0 and the top vertex of A has x-coordinate at most d(1 + φ(t_D));
- **(iii)** w = 0 (D axis-parallel and touching the left wall) and τ ≥ 0;
- **(iv)** A is axis-parallel and A, D can be scheduled on the y-axis with A first. No condition on D's tilt or position.

*Proof.* (iv): if A = [X, X + a] × [Y, Y + a], its lower right corner gives Y ≥ ℓ(X + a) ≥ ℓ(a), and the schedule gives a + d ≤ 1 − Y. (ii) is S9 (a) of
`LEMMAS_schedule.md`, and (iii) is a special case of (i). For (i) we need a lemma about one tilted square.

**N0 (two-slope lemma).** Let A have side a and tilt θ ∈ [0, π/2), and lie in x ≥ 0. Put c = cos θ, s = sin θ, u = c + s. For all σ, τ ≥ 0

  max_A(y + τx) − min_A(y − σx) ≥ a[1 + σ + τ·u/(1 + s)].

*Proof of N0.* Moving A to the wall x = 0 only lowers the left side. With a = 1 and the box at the origin the vertices are bottom (s, 0), right (u, s), top (c, u).
Using one vertex for the maximum and one for the minimum, the left side minus (1 + σ) is at least each of

- L1 (top, right): τc + σ(u − 1) − (1 − c),  L2 (top, bottom): τc − σ(1 − s) + (u − 1),
- L3 (right, right): τu + σ(u − 1) − 1,  L4 (right, bottom): τu − σ(1 − s) − (1 − s).

The weights (1 − s)/c and (u − 1)/c are ≥ 0 and add to 1, and they remove σ. With (u − 1)² = 2(1 − c)(1 − s):

- from L1 and L2: τc + K1, K1 = (1 − c)(1 − s)/c;
- from L3 and L4: τu − K2, K2 = (1 − s)u/c.

Here K1 + K2 = (1 − s)(1 + s)/c = c. Take the first with weight K2/c and the second with weight K1/c. The constants cancel, and the coefficient of τ is
u − s·K2/c = u − s(1 − s)u/c² = u/(1 + s). ∎

*Proof of (i).* Let y + τx = k separate A from D. By N0, k ≥ max_A(y + τx) ≥ ℓ0 + a(1 + σ) + τaω_A = ℓ(a) + a + τaω_A. As in S9,
k ≤ min_D(y + τx) ≤ 1 − d(1 + φ(t_D)) + τw. So a + d ≤ 1 − ℓ(a) − τ(aω_A − w) − dφ(t_D). Finally ω_A ≥ 1/2, because u ≥ 1 and s ≤ 1. ∎

For orientation: ω_A = 1 for an axis-parallel A, about 0.83 at 45°, and it tends to 1/2 as θ → π/2. In a layout where D and E are scheduled side by side,
w ≤ (1 − d − e) + 0.354·d.

The condition on w cannot be dropped: if a is small, D can hang over A into the corner, and a + d ≤ 1 − ℓ(a) can fail.

---

## 2. Theorem

> **Push theorem.** Let p ≤ 1/2. If each of A, B, D, E is free or pushed, then p + a + b + d + e ≤ 2.

At most one of five disjoint squares has side > 1/2 (Lemma P), so every other square may be taken as P.

---

## 3. The push inequalities [proved]

Let A be pushed up and α = a − x0. Then α > 0, because a ≤ x0 makes A free.

**N2.** If α > p(u − 1), then total ≤ 2.

*Proof.* On [x0, x0 + pc] the line ℓ is above the edge V_l V_t, which has slope T, and ℓ is non-decreasing. Since p(u − 1) ≤ pc,
ℓ(a) ≥ y0 + pc + T·p(u − 1) ≥ y0 + p. The last step is s(u − 1) − c(1 − c) = (1 − c)(1 − s) ≥ 0. So a + d ≤ 1 − p, and b + e ≤ 1. ∎

So from now on 0 < α ≤ p(u − 1) for every push (α is the overlap: side minus the gap on the wall it is pushed away from). In particular
0 < t < π/2. The same edge gives the first line below; the others follow by symmetry (a rotation keeps t, a reflection exchanges c and s).

| Push | Overlap α | Inequality |
|---|---|---|
| A up | a − x0 | a + d ≤ 1 − y0 − pc − αT |
| B left | b − y0 | a + b ≤ 1 − x1 − pc − αT |
| E down | e − x1 | b + e ≤ 1 − y1 − pc − αT |
| D right | d − y1 | d + e ≤ 1 − x0 − pc − αT |
| B up | b − x1 | b + e ≤ 1 − y0 − ps − α/T |
| A right | a − y0 | a + b ≤ 1 − x0 − ps − α/T |
| D down | d − x0 | a + d ≤ 1 − y1 − ps − α/T |
| E left | e − y1 | d + e ≤ 1 − x1 − ps − α/T |

---

## 4. Two pushes in the same direction class [proved]

**N3.** If two squares are pushed vertically, total ≤ 2. The same holds for two horizontal pushes.

*Proof.* Three cases.
- *A up and B up:* total ≤ p + 2 − 2y0 − pu ≤ 2. (D down and E down: the same with y1.)
- *A up and E down:* total ≤ p + 2 − (y0 + y1) − 2pc = 1 + p(1 + s − c) ≤ 1 + 2p ≤ 2. (B up and D down: exchange s and c.)
- *Same column, A up and D down:* add the two bounds for a + d: 2(a + d) ≤ 2 − (y0 + y1) − pu = 1. So total ≤ p + 1/2 + 1 ≤ 2. (B, E: the same.) ∎

Only the last two cases use p ≤ 1/2.

So there is at most one vertical and at most one horizontal push, and the remaining squares are free.

---

## 5. One vertical and one horizontal push [proved]

By symmetry the vertical push is A up. The horizontal push is then D right, B left or E left, and the other two squares are free.

**N4.** *A up, D right, B free:* total ≤ 2.

*Proof.* Use a ≤ x0 + p(u − 1) and d + e ≤ 1 − x0 − pc.
- If V_b has x + y ≤ 1, then b ≤ 1 − x0 − ps, and total ≤ p + [p(u − 1) + 1 − ps] + [1 − x0 − pc] = 2 − x0.
- If V_b has x + y > 1, then b ≤ y0, and total ≤ p + x0 + p(u − 1) + y0 + 1 − x0 − pc = 1 + y0 + ps ≤ 2 − pc, since y0 + pu ≤ 1. ∎

*A up, B left, E free* is the image of N4 under the rotation by 90° that takes LT to LB.

**N5.** *A up, E left, B free:* total ≤ 2.

*Proof.* Let α = a − x0 and ε = e − y1, both in (0, p(u − 1)]. Then total ≤ 2 + E1 and total ≤ 2 + E2 with

  E1 = p(1 − c) − y0 − αT − 1 + (b + e),  E2 = p(1 − s) − x1 − ε/T − 1 + (a + b).

- *V_r has x + y ≤ 1.* Then b ≤ 1 − x0 − pu, so a + b ≤ 1 − pu + α ≤ 1 − p and E2 < 0.
- *V_b has x + y > 1.* Then b ≤ y0, so b + e ≤ y0 + y1 + p(u − 1) = 1 − p and E1 < 0.
- *Otherwise* the edge V_b V_r has a point K = (x0 + ps + g, y0 + gT), g ≥ 0, with x + y = 1, and b ≤ y_K = 1 − x_K. So
    E1 ≤ p(1 − 2c − s) − y0 − αT + ε + gT,  E2 ≤ p(1 − 2s) − x1 − ε/T + α − g.
  In E1 + T·E2 the terms α, ε and g cancel:
    E1 + T·E2 ≤ (p/c)(c + s − 2 − sc) = −(p/c)[1 + (1 − c)(1 − s)] < 0.
  So min(E1, E2) < 0. ∎

---

## 6. One push, three free squares [proved]

**N6.** *A up; B, D, E free:* total ≤ 2.

*Proof.* Cut the unit square by its diagonals into sectors S_B, S_R, S_T, S_L. Freeness gives b + e ≤ 1 − w_y(P ∩ S_R) and d + e ≤ 1 − w_x(P ∩ S_T), and
b ≤ 1 − x at every point of P with x + y ≤ 1. Let x* be the largest x of such a point. Then total ≤ 2 + E1 and total ≤ 2 + E2 with

  E1 = p(1 − c) − y0 − αT − w_y(P ∩ S_R),  E2 = p + α − (x* − x0) − w_x(P ∩ S_T).

If y0 ≥ p(1 − c), then E1 ≤ 0. Otherwise y0 < p(1 − c) ≤ ps, so V_b is below the line y = x. Follow the edge from V_b to V_r (slope T).

1. *V_r has x + y ≤ 1.* Then E2 ≤ α − p(u − 1) ≤ 0.
2. *V_b has x + y > 1.* If V_r ∈ S_R, then w_y ≥ ps and E1 ≤ p(1 − u) ≤ 0. If V_r ∈ S_T, then b ≤ y0, e ≤ 1 − x0 − pu and a + d ≤ 1 − y0 − pc, so
   total ≤ 2 − x0 − p(2c + s − 1) ≤ 2.
3. *Otherwise* let K be the point of the edge with x + y = 1, so x* ≥ x_K. The edge crosses y = x at most once, because V_b is below it.
   - K above y = x: the part from K to V_r is in S_T, and E2 ≤ p + α − pu ≤ 0.
   - K on or below y = x: let the part in S_R have x-length h. Its height is hT, and the rest of the edge after K is in S_T. So
     E1 ≤ p(1 − c) − y0 − αT − hT and E2 ≤ p + α − pu + h. Hence
     E1 + T·E2 ≤ p(1 − c) − y0 − pT(u − 1) = −y0 − p(1 − c)(1 − s)/c ≤ 0. ∎

**Proof of the theorem.** No push: the Corner Lemma, since any two sides sum to at most 1. One push: N6 and its images. Two or more pushes: N3, N4, N5. ∎

---

## 7. The wedge: both bottom squares pushed up, with errors allowed [proved]

The case "A and B both up" of N3 has the slack p(u − 1) + 2y0. This slack can pay when the condition on w in N1 (i) fails.

**N7.** Let A lie above a line of slope σ ≥ 0 with P below it, let D be beyond A with normal (τ, 1), τ ≥ 0, and let w be as in N1. Define the *error*

  δ_A = max(0, τ(w − aω_A) − dφ(t_D)).

Define δ_B by the mirror image, with E beyond B. Suppose 0 < a − x0 ≤ p(u − 1) and 0 < b − x1 ≤ p(u − 1). Then

  total ≤ 2 − 2y0 − p(u − 1) − (a − x0)T − (b − x1)/T + δ_A + δ_B.

So total ≤ 2 whenever δ_A + δ_B ≤ 2y0 + p(u − 1).

*Proof.* The proof of N1 (i) gives a + d ≤ 1 − ℓ(a) + δ_A without any condition on w. Insert ℓ(a) ≥ y0 + pc + (a − x0)T from §3. The mirror image is
b + e ≤ 1 − y0 − ps − (b − x1)/T + δ_B. Add p and both. ∎

If D is separated from A towards the wall (τ < 0), the same holds with δ_A = max(0, |τ|(v − d(1 + φ(t_D)))), where v is the x-coordinate of A's top vertex. This is
S9 (a)(ii) without its condition.

### 7.1 N8: the wedge with row information [proved]

N7 uses only the two columns. The row A–P–B and the row D–E remove the wall gaps of D and E completely.

**Setting.** A lies above a line of slope ≥ 0 with P below it, B is the mirror image, D is beyond A and E is beyond B (separating lines not vertical). The scheduling edges A → P → B and D → E hold on the
x-axis, a ≥ x0, b ≥ x1. Write q = p(u − 1), and let X_A be the left gap of A's box and X_B the right gap of B's box. For A choose a line separating it from D:

- *type +*, normal (τ, 1) with τ ≥ 0: slope m = τ, core error **γ_A = τ(κ_D − aω_A) − dφ_D**, where κ_D = d·sin t_D cos t_D/u_D;
- *type −*, normal (−ρ, 1) with ρ > 0: slope m = ρ, core error **γ_A = ρ(a·cos θ_A − d(1 + φ_D))**.

Define m_B and γ_B by the mirror image. For λ ≥ 0 put

  g(λ) = 1 + λ − M_A − M_B,
  M_A = max(0, λ − T) for type +, max(m_A, λ − T) for type −; M_B is the same with 1/T instead of T.

**N8.** If some λ ≥ 0, at least as large as the slopes of all type + lines used, satisfies

  **γ_A + γ_B ≤ 2y0 + g(λ)·p(u − 1),**

then total ≤ 2.

*Proof.* Let α = a − x0 and β = b − x1. The edges give α ≤ q − X_A, β ≤ q − X_B, and d + e ≤ 1 − X_D − X_E. The row bound is total ≤ 2 + E2, the column bound (as in N7) is
total ≤ 2 + E1, with

  E2 = α + β − q − X_D − X_E,
  E1 = −2y0 − q − αT − β/T + (γ_A + τX_D or γ_A + ρX_A) + (γ_B + the mirror term).

In E1 + λE2 the terms with X_D and X_E have coefficients ≤ 0, because λ ≥ τ. The part with α is α(λ − T), plus ρX_A for type −. Since α, X_A ≥ 0 and α + X_A ≤ q, it is at most
M_A·q; the same holds for β. So E1 + λE2 ≤ −2y0 − (1 + λ)q + (M_A + M_B)q + γ_A + γ_B ≤ 0, and min(E1, E2) ≤ 0. ∎

**Remarks.**
- The gaps X_D, X_E have disappeared. Only the tilt term κ_D ≤ 0.354·d can hurt, and only if A is small compared with D.
- If both lines are of type +, g(λ) ≥ 0 for every λ ≤ 1 + T + 1/T, so for every λ ≤ 3; and g(λ) ≥ 1 for λ ≤ 1.
- If A and B are axis-parallel, N1 (iv) already gives both pushes, for any tilts of D and E.

### 7.2 N9: for type + the error is never positive unless A is small [proved]

In N8 the bound max_A(y + τx) ≥ ℓ(a) + a + τaω_A may be replaced by the stronger one behind it. For A with tilt θ, c = cos θ, s = sin θ, put

  Ω_θ(τ) = max( τc + (1 − c)(1 − s)/c, τ(c + s) − (1 − s)(c + s)/c ) ≥ τω_A.

The proof of N0 gives this directly. So in N8 the core error of type + may be taken as **γ_A = τκ_D − dφ_D − aΩ_θ(τ)**. By the separating-axis theorem the separating line can be taken along an edge of A or of D.

**N9.** Let the line of type + be along an edge of A or of D. If **d ≤ 2√2·a**, then γ_A ≤ 0.

*Proof.* Use half angles. With x = tan((π/2 − θ)/2) ∈ (0, 1]:

  Ω = max(f1, f2), f1 = x + 2x(τ − x)/(1 + x²), f2 = (τ − x)(1 + 2x − x²)/(1 + x²), ω_A = (1 + 2x − x²)/2.

ω_A increases with x on [0, 1].

*Edge of D.* Let t be D's tilt. A line of type + along an edge of D has τ = cot t, and then τκ_D − dφ_D = d(1 − sin t). With y = tan((π/2 − t)/2) ∈ (0, 1):
τ = 2y/(1 − y²) and 1 − sin t = 2y²/(1 + y²). We need Ω ≥ 2√2·2y²/(1 + y²).

- **x ≥ y.** Ω ≥ τω_A ≥ y(1 + 2y − y²)/(1 − y²). Put v = (1 − y²)/y > 0. The claim becomes (v + 2)√(v² + 4) ≥ 4√2·v. It holds because v + 2 ≥ 2√(2v) and v² + 4 ≥ 4v.
- **x < y.** Here τ > x. As a function of x, f2 is a product of positive log-concave functions on [0, y]: τ − x and 1 + 2x − x² are concave, and log(1 + x²) is convex for x < 1. So f2 is at least the smaller of its
  values at x = 0 and x = y. At x = y it is τω_A(y), the case above. At x = 0 it is τ, which is larger: τ − τω_A(y) = y(1 − y)/(1 + y) ≥ 0.

*Edge of A.* Now τ = cot θ = 2x/(1 − x²), where both terms of Ω equal τω_A. Over all tilts of D let h(τ) = max (τκ_D/d − φ_D) = max over u ∈ [1, √2] of (u − 1)[τ(u + 1) − (u − 1)]/(2u). Calculus gives

  h(τ) = 1 − √(1 − τ²) for τ ≤ 1/3, and h(τ) = 1 − (3 − τ)/(2√2) for τ ≥ 1/3.

We need 2√2·h(τ) ≤ τω_A.

- **τ ≥ 1/3.** This says τ(1 − ω_A) ≤ 3 − 2√2. Since 1 − ω_A = (1 − x)²/2, the left side is x(1 − x)/(1 + x), whose maximum on [0, 1] is (√2 − 1)² = 3 − 2√2, at x = √2 − 1.
- **τ < 1/3.** 1 − √(1 − τ²) = τ²/(1 + √(1 − τ²)) ≤ τ·(1/3)/(1 + √(8/9)) < 0.1717τ, so 2√2·h < 0.486τ < τ/2 ≤ τω_A.

If θ = 0 the line along A's top edge has τ = 0 and γ_A = −dφ_D ≤ 0. ∎

The constant 2√2 is sharp: equality holds when A and D are both tilted by 45°.

**N10 (triangle inequality for sides).** If every three sides sum to more than 1, then every side is smaller than the sum of any two others.

*Proof.* For sides d, a, p take another side z. Then d + z ≤ 1 < a + p + z. ∎

**Corollary.** Suppose every three sides sum to more than 1, P is a wedge as in N8, both lines are of type + along edges, their slopes are at most 1 + T + 1/T (for example at most 3), and
**p ≤ (2√2 − 1)·min(a, b) ≈ 1.83·min(a, b)**. Then total ≤ 2.

*Proof.* By N10, d < a + p ≤ 2√2·a and e ≤ 2√2·b. So γ_A, γ_B ≤ 0 by N9. Take λ as the larger slope; g(λ) ≥ 0, and N8 applies. ∎

**N11 (type −).** Let the line between A and D be of type − with slope ρ. Then γ_A = ρ(a·cos θ − d(1 + φ_D)).

- **(i)** If a·cos θ ≤ d(1 + φ_D), then γ_A ≤ 0. In particular this holds if a ≤ d.
- **(ii)** If every three sides sum to more than 1, then γ_A < ρp in any case.
- **(iii)** If also the line for B is of type + with γ_B ≤ 0 and slope τ_B ≤ 1/T, then **ρ ≤ 1 − 1/u** is enough for total ≤ 2 in a wedge as in N8. (With A and B exchanged, 1/T becomes T.)

*Proof.* (i) is clear. (ii) γ_A ≤ ρ(a − d) < ρp by N10 if a > d, and γ_A ≤ 0 otherwise. (iii) Take λ = τ_B in N8. Then M_B = 0 and M_A = max(ρ, τ_B − T), so
g(λ) = min(1 + τ_B − ρ, 1 + T) ≥ 1 − ρ. And ρp ≤ (1 − ρ)p(u − 1) is the same as ρ ≤ 1 − 1/u. ∎

**In the samples [numerical].** 12,369 wedges with every triple above 1.001: with the best choice of lines, γ_A ≤ 0 and γ_B ≤ 0 in all of them. Both lines were of type + in 9,070 and one was of type − in 3,299. The ratio max(d/a, e/b) was
at most 1.61 in 90% of them, and at most 5.34.

**Coverage of the hand hypotheses [numerical].** 26,310 further wedges (triples above 1 by 2e-6, 0.001 or 0.01) were tested with the hypotheses of N9 and N11 (i) only: d ≤ 2√2·a for type +, a·cos θ ≤ d(1 + φ_D) for type −, and
g(λ) ≥ 0 for some allowed λ. **26,309 of them have a wedge position that satisfies these.** One layout, with excess 2e-6, was not covered by N9–N11, but N8 itself closes it.

---

## 8. Which patterns occur? [numerical]

Layouts in which every three sides sum to more than 1 (necessary for total > 2), all squares tilted freely, exactly one middle square P, no square middle on both axes. The four
others were assigned to the corners by their scheduling labels.

- 15,380 layouts (steps of hill climbs, so not independent), smallest side at least 0.02 or at least 0.1. In **every** one each of A, B, D, E was free or pushed in the sense of the
  inequalities of §3.
- The pushed squares were recorded for 7,341 of them. Only two patterns occurred:
  1. **none pushed** (716 layouts), so the Corner Lemma applies; P touched no wall;
  2. **two neighbours pushed away from the wall between them** (6,625 layouts), with P touching that wall. This is the wedge of N7.
- N8 was tested on wedges in further runs, with the real separating lines: it closed **all 4,918** of them. The smallest slack in its condition was about 0.018.
- One pushed square, or pushes in two different directions, never occurred. So N4–N6 may not be needed for the one-middle case.

**Target for a proof.** With one middle square and all triples above 1: either all four squares are free, or P is a wedge at a wall and
the condition of N8 holds.

---

## 9. What remains for f(5) ≤ 2

If total > 2, then for **every** square P with p ≤ 1/2 and **every** assignment of the other four to the corners, some square is neither free nor pushed.
For such a square one of these holds:

1. every line separating it from P has its normal towards the corner opposite to its label;
2. its partner is not beyond it in the direction of the push (for example A and D side by side, both above P's upper left edge);
3. the partner is beyond it, but none of the conditions of N1 holds (w > a·ω_A, that is, a small a next to a tilted or displaced D; or D separated towards the wall while A reaches
   further right than d).

It is enough to find **one** good P and one good assignment. The theorem does not show that they exist. They do exist
when at most one square is tilted (`ONE_TILT_hand_proof.md`), and a search over about 412,000 layouts found no exception (same file, §5).
**Correction:** those runs asked every triple to exceed 1 by only 2e-6. With an excess of 0.001 to 0.01 there are layouts where no P works for the push theorem (`F5_REDUCTION.md` §4). They are closed by S3 or N8.

**Check [numerical].** `push_check.py`: all 81 combinations of free/pushed on 4,974 random P. For p ≤ 1/2 the linear program in (a, b, d, e) never exceeded total 2.

---

## 한국어 요약

- **대상:** 다섯 개 중 변이 1/2 이하인 아무 정사각형 P와, 네 모서리에 배정한 나머지 넷이에요. m 조건도, 화살표 그래프도 필요 없어요.
- **비어 있음(free):** 자기 모서리에 곧게 놓아도 P와 안 겹쳐요.
- **밀림(pushed):** 겹치기는 하지만, 옆 모서리 쪽으로 밀려서 짝과의 합이 줄어요.
- **정리:** 넷이 모두 비어 있거나 밀려 있으면 합 ≤ 2예요. 몇 개가 어느 쪽으로 밀렸는지는 상관없어요.
- **N1:** A도 D도 기울어도 돼요. w ≤ a/2이면 각도와 상관없이 "밀림"이에요.
- **N7 (쐐기):** P가 벽에 붙어 양옆 둘을 밀어 올리면 여유 p(u − 1)이 남아요. w 조건이 조금 깨져도 그 여유로 갚을 수 있어요.
- **N8:** 가로 묶음까지 섞으면 D와 E가 벽에서 떨어진 거리가 식에서 사라져요. 실제 쐐기 배치 4,918개를 모두 닫았어요(수치).
- **N9 (손 증명):** 분리선이 오른쪽으로 기운 경우(type +), d ≤ 2√2·a이면 N8의 오차가 절대 양수가 안 돼요. 상수 2√2는 딱 맞아요.
- **N10:** 세 변의 합이 모두 1을 넘으면, 어떤 변도 다른 두 변의 합보다 작아요. 그래서 p ≤ 1.83·min(a, b)이면 충분해요.
- **N11 (손 증명):** 벽 쪽으로 기운 선(type −)은 a·cos θ ≤ d(1 + φ)이면 오차가 0 이하예요. 아니어도 오차는 ρp보다 작아요.
- **덮는 범위(수치):** 손으로 증명한 조건만으로 쐐기 26,310개 중 26,309개가 닫혀요.
- **수치:** 가운데가 하나인 배치에서는 "전부 비어 있음"과 "쐐기" 두 모양만 나왔어요.
- **남은 것:** 합이 2를 넘는 배치라면 비어 있지도 밀리지도 않은 정사각형이 꼭 있어야 해요. 그런 배치에서도 좋은 P와 배정이 있다는 건 아직 증명하지 못했어요.
