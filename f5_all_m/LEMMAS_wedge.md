# Wedge lemmas N22–N26: total ≤ 2 in every wedge

Prepared by AI Assistant, 2026-12-24. Hand proofs, computer-assisted in N25 and N26. No outside review. **f(5) ≤ 2 is not proved here.**

Used: N7, N8, N9 (its proof), N10 (`LEMMAS_push.md`), N12 (`F5_REDUCTION.md`), L3 (pairs with φ).

## Setting

The wedge of N8. P has side m, tilt t, c = cos t, s = sin t, u = c + s, T = s/c, box gaps x0, x1, y0. Put q = m(u − 1), α = a − x0, β = b − x1. X_A, X_D are the left gaps of the boxes of A and D; X_B, X_E are the right gaps of B and E. φ_D = φ(tilt of D), κ_D as in N8. The edges A → P → B and D → E give

  0 < α, α + X_A ≤ q, 0 < β, β + X_B ≤ q, and L := 1 − d − e ≥ X_D + X_E.

L3 gives L ≥ dφ_D. **We assume total = 2 + ε with ε > 0 and look for a contradiction.** Then every three sides sum to more than 1.

**Row.** a + b + m = 1 + α + β − q, so ε = α + β − q − L. (0)
In particular α + β > q + L, and since α, β ≤ q: α > L and β > L.

**Column of A.** Let the line between A and D have normal (τ, 1) (type +) or (−ρ, 1) (type −). By N7 and N9

- type +: a + d ≤ 1 − y0 − mc − αT + τ(X_D + κ_D) − dφ_D − aΩ, with Ω = Ω_θ(τ);
- type −: a + d ≤ 1 − y0 − mc − αT + ρ(a cos θ_A − d(1 + φ_D) + X_A).

The column of B is the mirror image, with ms and β/T.

## N22 (lines leaning to the wall)

**N22.** Suppose the line of A is of type − with slope ≤ 1, and the line of B is of type − with slope ≤ 1, or of type + with slope ≤ 1 and γ_B ≤ 0 (for example e ≤ 2√2·b, by N9). Then total ≤ 2. No condition on the sizes of A and D is needed.

*Proof.* Since a + e ≤ 1, a − d ≤ 1 − d − e = L < α + β − q. In the same way b − e < α + β − q. So

  a − d + X_A < α + β − q + q − α = β, and b − e + X_B < α. (1)

Adding both columns and m gives

  0 < ε ≤ −q − αT − β/T + E_A + E_B, (2)

with E_A ≤ max(0, a − d + X_A), because a cos θ − d(1 + φ) ≤ a − d and the slope is ≤ 1.

*B of type −.* E_B ≤ max(0, b − e + X_B). If at most one maximum is positive, E_A + E_B ≤ max(α, β) ≤ q by (1), against (2). If both are positive, then, with a + b = 1 − m + (α + β − q) and d + e > 1 − (α + β − q),

  E_A + E_B < 2(α + β − q) − m + (q − α) + (q − β) = α + β − m ≤ 2q − m < 0,

because u − 1 < 1/2. This is a contradiction.

*B of type + with γ_B ≤ 0.* Now E_B ≤ X_E ≤ L < α + β − q. If E_A = 0, then −q + E_B < α + β − 2q ≤ 0, against (2). Otherwise E_A < β, and the right side of (2) is below

  α + 2β − 2q − αT − β/T.

This is linear in α and in β on [0, q]. Its values at (α, β) = (0, 0), (q, 0), (0, q), (q, q) are −2q, −q − qT, −q/T and q(1 − T − 1/T) ≤ −q. So it is ≤ 0, against (2). ∎

## N23 (lines leaning away from the wall, any slope, any sizes)

**N23.** Suppose the line of A is of type + with any slope τ ≥ 0, and B is fully pushed: b + e ≤ 1 − y0 − ms − β/T. Then total ≤ 2.

There is no condition on d/a and none on τ. N9 needed d ≤ 2√2·a and N8 needed τ ≤ 1 + T + 1/T.

### Step 1: reduction

Substitute e = 1 − d − L and b = 1 − mu − x0 + β in the column of B:

  d ≥ 1 − mc − x0 + β(1 + 1/T) − L. (3)

With m + d(1 + φ_D) ≤ 1 this gives x0 ≥ β(1 + 1/T) + m(1 − c) − L + dφ_D. Add α > q − β + L from (0). Since m(1 − c) + q = ms,

  a > ms + β/T + dφ_D. (4)

Put (3) into the column of A and use β > L:

  aΩ + R < τ(X_D + κ_D), R := α(1 + T) + β/T + dφ_D. (5)

By N10, a > d − m. (6)
Also dφ_D ≤ L < β ≤ q, X_D ≤ L < β, α > q − β + L.

Everything is homogeneous, so let m = 1 from now on. Let w = u_D − 1 ∈ [0, g], g = √2 − 1, and

  k = κ_D/d = w(w + 2)/(2(1 + w)) ≤ 1/(2√2), φ = φ_D = w²/(2(1 + w)).

For τ > 0 write τ = 2x/(1 − x²) with x ∈ (0, 1), and ω = (1 + 2x − x²)/2. **Then Ω ≥ τω.** Proof: let x_A be the half-angle parameter of A in the proof of N9. If x_A ≥ x, Ω ≥ τω_A ≥ τω, because ω increases. If x_A < x, the log-concavity in that proof gives f2 ≥ min(τ, τω) = τω. For τ = 0, (5) is impossible.

So a contradiction follows from

  **(G)** ωa + R/τ > X_D + κ_D, where 1/τ = (1 − x²)/(2x).

### Step 2: vertical lines, x = 1

**(A)** a > X_D + κ_D.

*If T(1 + s) ≤ 1.* This is the case x = 1 of Step 3, which covers T ≤ 0.52.

*If s ≥ 0.4613 (T ≥ 0.52).* Combine (4) with weight 1 − k and (6) with weight k − φ, and use X_D < β:

  (1 − φ)(a − κ_D − β) > (1 − k)(s + β/T − β) − (k − φ)(1 + β).

The right side is ≥ 0 if s + β/T − β ≥ [2w/(2 − w²)](1 + β), and 2w/(2 − w²) ≤ 0.4531. Both sides are linear in β. At β = 0 this holds because s ≥ 0.4613. At β = q the left side is
1 − c·tan(t/2) ≥ 1 − 0.3003 and the right side is at most 0.4531·√2 < 0.641. ∎

**(B)** If R ≥ 0.2118·a, then (G) follows from (A). *Proof.* The derivative of ωa + R/τ in x is a(1 − x) − R(1 + x²)/(2x²). It is ≤ 0, because 2x²(1 − x)/(1 + x²) ≤ 0.2118. So the value is at least the value a at x = 1. ∎

### Step 3: T ≤ 0.52

Here T(1 + s) < 1. Take λ = 1/(1 + s). By (4) and (6), a > λ(s + β/T + dφ) + (1 − λ)(d − 1) = λ(β/T + dφ) + (1 − λ)d. Also R > β/T + dφ + (1 + T)L with L ≥ dφ, and X_D < β. The coefficient of β in ωa + R/τ − β is at least

  λ(ω + 1/τ)/T − 1 ≥ λ/T − 1 > 0,

because ω + 1/τ = (1 + x + x² − x³)/(2x) ≥ 1. So β may be replaced by dφ. After multiplying by 2(1 + w)(1 + s)/d, (G) follows from Q > 0, where

  Q = w²[ω(1/T + 1) − 2 − 2s + (1 + s)(1/T + 2 + T)/τ] − 2w(1 + s − ωs) + 2ωs.

Use ω + 1/τ ≥ 1 once more, and (1 + s)(1/T + 2 + T) − (1/T + 1) ≥ 2. With B = 1/T − 1 − 2s ≥ 0 and δ = 1 − ω = (1 − x)²/2:

  Q ≥ w²(B + 2/τ) − 2w(1 + sδ) + 2ωs. (7)

It is positive if the discriminant condition holds:

  2ωs(B + 2/τ) > (1 + sδ)². (8)

Note 2sB = 2c − 2s − 4s².

- **s ≤ 0.15, x ≥ 0.3.** ω ≥ 0.755 and 2sB ≥ 1.587, so the left side is ≥ 1.198. The right side is ≤ 1.037² < 1.08.
- **s ≤ 0.15, x < 0.3.** ω ≥ 1/2 and 1/τ ≥ 1.516, so the left side is ≥ c + 2.03s − 2s² > (1 + s/2)².
- **0.15 ≤ s ≤ 0.285.** 2sB > 1, so the left side is > 1 − δ + 0.6ω/τ. Here ω/(τδ) = (1 + 2x − x²)(1 + x)/(2x(1 − x)) ≥ 3, so 0.6ω/τ ≥ 1.8δ, and (1 + sδ)² ≤ 1 + 0.62δ.
- **0.285 ≤ s ≤ 0.4613.** If x < 0.33, then ω/τ ≥ 1.04 and the left side is at least 4.16s + c − s − 2s² > (1 + s/2)². If x ≥ 0.33 then ω ≥ 0.775. The right side of (7) is a convex quadratic in w. If its vertex lies in [0, g], then B + 2/τ ≥ (1 + sδ)/g, and (8)
  follows from 2ωs/g > 1 + sδ, which holds. Otherwise its minimum over [0, g] is at w = g, with value

  f + 2g²/τ − √2·s(1 − x)², with f = g²B − 2g + 2s ≥ 0.1715/T + 1.6568s − 1 ≥ 0.037.

  The rest is ≥ 0: with y = 1 − x, 2g²/τ = g²·y(2 − y)/(1 − y) ≥ 0.6525y² ≥ √2·s·y². ∎

### Step 4: 0.52 ≤ T ≤ 1

Here q ≥ 0.348 and q ≥ 0.5857·s. Let a₀ = s + β/T + dφ. Lowering a with d and all other quantities fixed only makes (G) harder, so we may put a = max(a₀, d − 1). Note R ≥ (1 + T)(q − β + L) + β/T + dφ.

If a = a₀, then R − 0.2118a₀ ≥ (1 + T)(q − β) + 0.788β/T − 0.2118s ≥ 0.788q − 0.2118s > 0, and (B) applies.

If a = d − 1: If R ≥ 0.2118a, use (B). If not, a > 4.72R ≥ 4.72(q + (1 + T)L), so a > 1.64 and X_D ≤ L ≤ 0.14a. Also κ_D ≤ 0.3536(a + 1).

- x ≥ 0.3: ω ≥ 0.755 and ωa − X_D − κ_D ≥ 0.261a − 0.3536 > 0.
- x < 0.3: 1/τ > 1.51, so R/τ ≥ 1.51q + 1.51·1.52·L ≥ 0.525 + X_D, and ωa − κ_D ≥ −0.3536 + 0.146a. The sum is positive. ∎

### Step 5: T ≥ 1

Let z = (q − β)/q ∈ [0, 1]. Since s ≥ 1/√2 and s + q/T ≥ 1, (4) gives a ≥ 1 − 0.293z + dφ. Moreover (1 + T)q ≥ 0.5857, so R ≥ (1 + T)L + 0.5857z + dφ.
(s + q/T ≥ 1 is the same as (1 − c)(1 − s) ≥ 0. For the second bound, (1 + T)q = u(1 − tan(π/4 − t/2)) and t ≥ π/4.)

*τ ≤ 1 + T.* Then (1 + T)L/τ ≥ X_D. It is left to show ωa + (0.5857z + dφ)/τ > dk, with d < a + 1.

- a ≥ 1: d/a < 2, and it is enough that ω ≥ 2k − 2φ/τ. If x ≥ 0.235, ω ≥ 0.7071 ≥ 2k. If x < 0.235, 1/τ > 2.01 and 2k − 4.02φ < 0.47 < 1/2 ≤ ω.
- a < 1: d/a < 2 + 0.293z/a. The extra term costs at most 0.1036z/a. If τ ≤ 5.65 it is paid by 0.5857z/(τa), and the rest is the case above. If τ > 5.65, then ω ≥ 0.98 > 0.7071 + 0.1465.

*τ > 1 + T ≥ 2.* Then x > 0.618 and ω > 0.927. If R ≥ 0.2118a, use (B). If not, X_D ≤ L ≤ R/2 ≤ 0.106a, so ωa − X_D − κ_D ≥ 0.467a − 0.3536, which is positive for a > 0.758. If a ≤ 0.758, then z ≥ 0.82 and R ≥ 0.48 > 0.2118a, a contradiction. ∎

## N24 (both lines lean away, both errors positive)

For type + write η_A = τ(X_D + κ_D) − dφ_D − aΩ, so the column of A is a + d ≤ 1 − y0 − mc − αT + η_A. If η_B ≤ 0 or η_A ≤ 0, N23 applies.

**N24.** If both lines are of type + and η_A, η_B > 0, then total ≤ 2.

*Proof.* Assume total > 2 and put N = 1 − m. For each side let v = u_D (or u_E), p = 2v/(v² + 1) = 1/(1 + φ), and V = max(0, k − φ/τ)·p/ω. L3 gives d ≤ Np_D, e ≤ Np_E, so L ≥ 1 − N(p_D + p_E). From η_A > 0 and Ω ≥ τω: a < X_D/ω_A + N·V_A, and in the same way for b. By (0),
a + b > N + L. Let ω_A ≤ ω_B and e₁ = 1/ω_A − 1 ∈ [0, 1). Since X_D + X_E ≤ L < q ≤ g(1 − N),

  N(1 − V_A − V_B) < g(1 − N)e₁, and N > (1 − g)/(p_D + p_E − g).

The first inequality is hardest to satisfy for small N, so it holds also at the bound for N. With (1 − g)/g = √2 this gives √2(1 − V_A − V_B) < e₁(p_D + p_E − 1). This is false because of two facts.

- *(b)* V_B ≤ 1 − p_E/√2, that is √2·V_B + e₁p_E ≤ √2/3 + (2√2/3)e₁ (as p_E ≥ 2√2/3 and e₁ ≤ 1). With w = v − 1 the claim is H(w) = w²(ω + 1/τ − 1) − w(2 − (2 − √2)ω) + (2 − √2)ω ≥ 0 on [0, g].
  At w = g it says ω + (3 − 2√2)/τ ≥ 1, which is x(1 − x)/(1 + x) ≤ 3 − 2√2. If H′(g) ≤ 0, convexity gives H ≥ H(g) ≥ 0. If H′(g) > 0, the discriminant is negative: for ω ≥ 0.586 because √2·ω ≥ 1 − (1 − 1/√2)ω, and for ω < 0.586 because 1/τ > 5.
- *(a)* √2·V_A ≤ (2√2/3)(1 − e₁) + e₁(1 − p_D). It is enough that (k − φ/τ)p_D ≤ C := (2/3)x(2 − x), because 1 − e₁ = x(2 − x)/ω. For x ≥ 0.3, kp ≤ 1/3 ≤ C. For x ≤ 0.3 the claim is a quadratic in w with negative discriminant, because
  C² + 2C/τ ≥ (2/3)(2 − x)(1 − x²) ≥ 1.03. ∎

## N25 (one line leans to the wall, the other away)

**N25.** If the line of B is of type − with slope ≤ 1 and the line of A is of type + (any slope), then total ≤ 2. The mirror image holds too.

*Proof.* Assume total > 2. Let η_B be the error of B's column. If η_B ≤ 0, use N23. If η_A ≤ 0, then the sum of the columns is −q − αT − β/T + η_B with η_B ≤ (b − e + X_B)⁺ < α ≤ q, a contradiction. So let both be positive. By L3, b − e ≤ L − dφ_D, so

  η_B ≤ L − dφ_D + q − β.

Put p = dφ_D, δ = β − L > 0, m = 1. Step 1 of N23, now with η_B, gives with α > q − δ

- a > max(q − δ, 1 − c + β/T + δ + 2p, d − 1);
- aΩ + R < τ(X_D + κ_D), R = Tα + β/T + δ + 2p. (9)

*N18 for A.* A lies above P, so Y_A ≥ y0 + mc − a·f with f = sin θ_A(1 − sin θ_A)/cos θ_A = x_A(1 − x_A²)/(1 + x_A²), and A → D gives a + d ≤ 1 − Y_A. With (3) this becomes

- β/T + δ + p < a·f. (10)

From here x = x_A. For fixed x, aΩ/τ + R/τ as a function of 1/τ is at least the smaller of a·u_A and aω + R(1 − x²)/(2x): the term f2 of Ω is linear and decreasing in 1/τ, f1/τ is increasing, and they meet at 1/τ = (1 − x²)/(2x) with common value ω. So (9) is false if

- (S) a·u_A ≥ L + κ_D and (M) aω + R(1 − x²)/(2x) ≥ L + κ_D.

Here κ_D ≤ (a + 1)/(2√2), and κ_D² ≤ K·p(a + 1) with K = (3 + 2√2)/(2√2) < 2.0607.

*T ≤ 1.* R ≥ Tq. Let y = T/(1 + T). By (10) L ≤ T(af − p − δ), so p ≤ yaf, and if a < q also p ≤ y(a(1 + f) − q), because δ > q − a. L + κ_D increases with p, so for a ≥ q, L + κ_D ≤ a[yf + √(Kyf(1 + 1/a))]. For a < q the bound ((1 + f)a − q)(a + 1)/a² increases with a up to a = q, so the case a = q is
the worst. For a = q/ν, 0 < ν ≤ 1, the root is at most ω/2 + Kf(y + νy/q)/(2ω). Then (M) is linear in ν, and it is enough to check ν = 0 and ν = 1:

  yf + Kfy/(2ω) ≤ ω/2, yf + Kf(y + y/q)/(2ω) ≤ ω/2 + T(1 − x²)/(2x).

These and (S), yf + √(Kf(y + y/q)) ≤ u_A, are inequalities in two variables T ∈ [0, 1], x ∈ [0, 1], with y/q = 1/(u(1 − tan(t/2))) ≤ 1.2072. `smallbox.py` proves all three with interval bounds (137 boxes).

*T ≥ 1.* (S) and (M) are checked for all t ∈ [π/4, π/2], x ∈ [0, 1], L, δ, p by `mixT1.cpp` with interval bounds: 1,873 boxes, none open. ∎

## N26 (steep lines that lean to the wall do not occur)

**N26.** If total ≥ 2, no line of type − separating A from D has slope ≥ 1 (a vertical line with D on the wall side included).

*Proof.* For slope ≥ 1 and vertices v of D, z of A: x_v − x_z ≤ y_v − y_z or x_v < x_z. If the right vertex of D is to the left of the left vertex of A, then d ≤ X_A, and a + b + d ≤ (x0 + q) + (x1 + q) = 1 − m(2 − u) < 1, a contradiction. So the first alternative holds for this pair. With Y_D + du_D ≤ 1 it reads
d(2cos t_D + sin t_D) + Y_A + a·cos θ_A ≤ 1 + X_A. The other pairs (right or bottom vertex of D, left or top vertex of A) give eight cases. In each case a linear program with these rows, the path edges, the pairs with φ, N18 for A and B, A → D and B → E has maximum below 2: at most 1.975 at points. `steepcell.cpp` proves
"below 2" for all tilts of P, A, B, D with 7,912 cells in total and checked dual vectors (padded floating point). ∎

## Theorem (wedge)

**Let P be in wedge position: A → P → B on the x-axis, A and B above P, A → D and B → E on the y-axis, D → E on the x-axis. Then total ≤ 2, for all sizes and all tilts.**

*Proof.* Assume total > 2. By N13 and N14 the lines between A and D and between B and E have normals with positive y-component, and P is below A and B as in N8. By N26 every type − line has slope < 1. Two lines of type −: N22. Two lines of type +: N23 or N24. One of each: N25. ∎

This is computer-assisted in N25 (`smallbox.py`, `mixT1.cpp`) and in N26 (`steepcell.cpp`). The arithmetic there is padded double precision, not exact.

## What is left for one middle square

In the seven classes with one middle square (9, 12, 28, 30, 32, 56, 63) the wedge was one of four position types. The other three are left: A above and B below P, its mirror image, and both below. By N17 these are its cases 1 (closed), 3, 4 and 5, each with one pair error.

**Checks.** `wedge_check/steps.py` tests each numerical claim above on dense grids, and (G) itself on 20 million random points (smallest value of the difference divided by a: 0.129).
