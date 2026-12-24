# N30: the column inequality

Prepared by AI Assistant, 2026-12-24. Hand proof, except for eleven polynomial inequalities in one or two variables that a program checks with exact fractions. Everything here is also proved in Lean (`../lean/F5/Away.lean` to `N30.lean`). No outside review.

Used: L3 (`LEMMAS_loss.md`), S3, S4 (`LEMMAS_schedule.md`), N29 (`LEMMAS_core.md`), and the neighbour lemma (N14, N18 in `F5_REDUCTION.md`).

**N30.** Let A → P → B and D → E on the x-axis, and A → D, B → E, P → D on the y-axis. Then total ≤ 2.

## 1. Notation

- a, b, p, d, e are the sides. Assume a + b + p + d + e > 2.
- P has tilt t, with c = cos t, s = sin t, T = s/c, and its box has the lower left corner (x₀, y₀). Put q = p(c + s − 1), v = c/(1 + s). Then c + s − 1 = c(1 − v), c − s·v = v and T·v = (1 − v²)/2.
- α = a − x₀ and β = b − (1 − x₀ − p(c + s)) are the overlaps of A and B with P on x. L = 1 − d − e ≥ 0.
- D has cos C, sin S, w = C/(1 + S), H = C + S − 1. Its box starts at x. A has cos K, sin N, and its box starts at (X, Y).

The edges and total > 2 give:

- 0 < α ≤ q, β ≤ q, α + β > q + L, x ≤ L, so x < β;
- X ≤ q − α, a ≤ d + L, so **a − β < d − X**;
- d − X > p(2 − c − s) > 0;
- d + β ≤ x₀ + p(c + s).

"A is above P" means: P's left vertex is below A. The neighbour lemma gives y₀ + pc + αT ≤ Y + a·KN/(1 + N) and KN/(1 + N) ≤ F = 0.3003. If A is not above P, then a + α/T ≤ y₀ + pc. For B the same holds with c and s exchanged.

## 2. The column inequality

**Theorem.** Let A be above P, A → D on y, and D above P. If A and D cannot be scheduled on x, then

- (C) a + d + pc + αT ≤ 1 + β + κdH, κ = 0.15;
- (C½) a + d + pc + αT/2 ≤ 1 + β.

Suppose one of them fails. Write μ for αT or αT/2 and e′ for κdH or 0. So 1 + β + e′ < a + d + pc + μ, and with y₀ ≥ 0

  (1) 1 + β + e′ < a + d + Y + a·KN/(1 + N).

Take a line that separates A and D. Since they cannot be scheduled on x, its normal (m, n) from A to D has n > 0 (`up_of`).

### 2.1 The line leans toward the wall (m ≤ 0)

Put ρ = −m/n and δ = d − X. One of D's right and bottom vertices has the value at most 1 − d − ρd, because H² = 2(1 − C)(1 − S). For the left and the top vertex of A, (1) gives, with v_A = K/(1 + N),

- ρδ < a(1 − v_A) − β,
- ρ(δ − aK) < −a·v_A(1 − K) − β.

If ρ ≥ 1, the first line and δ > 0 give δ < a − β. If ρ ≤ 1, the second one gives it. Both contradict a − β < δ.

### 2.2 The line leans away from the wall (m > 0)

**Lemma.** Put k = w(C + S). Then

- (A1) a − β ≤ dH;
- (A2) a < x + dS;
- (A3) k(a − β) ≤ S((1 − S)d − e′) if the right side is ≥ 0, and a < β otherwise.

*Proof.* Write (1) for the top and the right vertex of A against the left and the bottom vertex of D. If the direction can be replaced by the normal of D's lower left edge, then

  (2) a·k′ + Sβ < S((1 − S)d − e′) + Cx,

where k′ = KC + SN − S + S·v_A (top vertex, tilt of A at most that of D) or k′ = KC + NC + SN − S − SN·v_A (right vertex, otherwise). In both cases k′ ≥ k. In half-angles these are (v_A − w)((1 − v_A)² + w(1 − w) + w(1 − w·v_A²)) ≥ 0 and (w − v_A)((1 − w)² + 2w·v_A + v_A(1 − v_A) + v_A + v_A²w²) ≥ 0. From (2), x < β and k + S − C ≥ 0 one gets (A3) and (A2). Then (A1) follows from S(1 − S) ≤ kH.

The replacement fails in two positions. Then the normal of A's upper right edge is used.

- A's top vertex is left of D's left vertex. This gives a·k_A + Nβ < N((1 − S)d − e′) + Kx with k_A = v_A(K + N), and N·k ≤ S·k_A. So (A1)–(A3) hold again.
- A's right vertex is right of D's bottom vertex. This gives (1 + N)H < KS, but H ≥ S·w ≥ S·v_A, a contradiction. ∎

### 2.3 Where D's bottom vertex lies

Let z_b = x + dS. By (A2) z_b > a > x₀. By d + β ≤ x₀ + p(c + s) and x < β it is left of P's right vertex. D is above P at this abscissa (`pd_up`).

**z_b ≤ x₀ + pc.** The bottom vertex is above P's upper left edge, so 1 ≥ y₀ + pc + T(z_b − x₀) + d(C + S). With a < z_b this gives a − β > dH, against (A1).

**z_b > x₀ + pc.** Then P's top vertex is below D's lower left edge, and D's bottom vertex is above P's upper right edge. Put z = a − β and δ = q − α ≥ 0. For (C) this gives

- (I) S(psv − z) + C(z + pcv + 2δ) < S((1 − S)d − κdH),
- (E) pv + z(c − s) + s·dH(1 + κ) + 2cδ < cSd,
- (D) d ≤ z + p + δ, and (A3).

If the right side of (I) is negative, then z < 0 and S ≥ C, and (I) fails. Otherwise eliminate z and d. For w ≤ 0.28, v ≥ 0.2 use (I), (A3), (D). For w ≥ 0.28 or v ≤ 0.2 use (E), (A3), (D). What remains are polynomial inequalities in v and w: `p30_I`, `p30_Ea`, `p30_Eb`.

For (C½) the relation (I), with p·s(1 + v)/2 in place of psv and κ = 0, is enough, together with z ≥ p(1 − c − s(1 − v)/2) if S ≤ C (from p + d ≤ 1). The remaining inequalities are `p30_H1`, `p30_H2`. ∎

## 3. Proof of N30

**The pair P, E.** E → P on x gives the path D → E → P → B, and E → P on y gives B → E → P → D, against S4. So P → E.

- If P → E on x and the overlap of E is not positive, then e ≤ 1 − x₀ − p(c + s). With a ≤ x₀ + q and b + d ≤ 1 the total is at most 2.
- If P → E on x and E is below P's right vertex, then b + (1 − F)e ≤ y₀ + ps. With y₀ + p + d ≤ 1 and a + e + p(2 − c − s) ≤ 1 this contradicts total > 2.

So E satisfies one of these:

- (Y) e + y₀ + p(c + s) ≤ 1;
- (O) e + y₀ + ps + (e + x₀ + p(c + s) − 1)/T ≤ 1, E is beyond P's upper right edge;
- (far) d + (1 − F)e + (e + y₀ + p(c + s) − 1)/T ≤ x₀ + pc, E is pushed across P's top vertex.

**The column inequality may be used.** A → D on x gives N29, and D → A on x gives S4. The same holds for B and E.

**A and B above P.** Add (C½) and its mirror image: q + αT/2 + β/(2T) < α + β. But α, β ≤ q gives (α + β)q ≤ q² + αβ, and s²αq + c²βq ≥ (s² + c²)αβ ≥ 2csαβ. Contradiction.

**A above, B below.** Then b + βT ≤ y₀ + ps, and U: y₀ + pc + αT + (1 − F)a + d ≤ 1. Together with the total,

  (3) d + (T + 1)L < p(1 − v) + Fa.

- *(Y):* (C) and b + βT ≤ y₀ + ps give pv + TL < κdH. L3 gives L ≥ dH²/2.83, and (3) gives d ≤ 5p. These three contradict each other.
- *(O):* the same sum gives (T − 1)L + α + (e + x₀ + p(c + s) − 1)/T < psv + κdH. For T ≥ 1 this gives 2.08d ≥ 1 + p(1 − c)(1 − v²)/2, and with (3) 0.6757d ≤ p(1 − v − F(c + s − s(1 − v²)/2)). With p + d ≤ 1 this is impossible (`u_B1`, `u_A1`, `u_B2`, `u_A2`). For T ≤ 1 it gives a + d < p, against total > 2 (`u_T`).
- *(far):* (3), a + e ≤ 1 and p + d ≤ 1 contradict total > 2 (`u_far`).

The case A below, B above is the mirror image.

**A and B below P.** D satisfies (Y), (O) or (far) in mirrored form. With α, β the conditions of A and B read (c + s)a ≤ s·y₀ + c·x₀ + psc and (c + s)b ≤ s(1 − x₀) + c·y₀ − ps².

- *(O), (O):* add the four relations: (c + s)(a + b + d + e) ≤ 2(c + s) − 2p, so total < 2.
- *(Y), (Y):* use the weights s, c, s², c² for A, B, D, E, (c + s)(1 − s) for a + d ≤ 1, (c + s)(1 − c) for b + e ≤ 1 and cs for d + e ≤ 1. The result is total ≤ 2.
- *D (Y), E (O):* weights 1 − c + cs, c, 1, (1 − c)(1 − s) for A, B, D, E, then 1 + cs − (c + s)(1 − c + cs), 1 + cs − (c + s)c and cs for a + e, b + e, d + e ≤ 1.
- *D (far), E (Y) or (O):* here (Y) implies (O). For T ≥ 1 one gets p(c + s − 1 + v) + (T² − 2)L + x₀ < fd and 0.6997d ≤ p(s − c), where f ≤ min(H, F). With L ≥ dH²/2.83 this is impossible. T ≤ 1 is similar and easier.
- *Both (far):* the sum gives 1.7(d + e) ≤ 1, which is too small. ∎
