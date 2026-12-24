# N27: the 2 × 2 skeleton close to the axes

Prepared by AI Assistant, 2026-12-24. Hand proof, no outside review. Used: S1–S2, L3, N12, N14.

**N27.** Let A → P → R and A → Q → S be paths on the x-axis, and P → Q, R → S edges on the y-axis. Let τ_P, τ_Q ≤ τ₀ := π/128 be the distances of the tilts of P and Q from an axis direction. Assume further

- if R is above P, the right vertex of P is its low side vertex (height p·sin τ_P above the bottom of its box); if R is below P, it is the high one;
- the same for S and Q.

Then total ≤ 2. The images under the symmetries of the square hold as well. The tilts of A, R, S are arbitrary.

*Proof.* Assume total > 2. Then every three sides sum to more than 1. The sides are a, p, q, r, s. Write q_P = p(u_P − 1), q_Q = q(u_Q − 1), α_P = a − (left gap of P), β_R = r − (right gap of P), and α_Q, β_S in the same way. As in N23,

  a + p + r = 1 + g_P, g_P = α_P + β_R − q_P, and a + q + s = 1 + g_Q, g_Q = α_Q + β_S − q_Q,

with g_P, g_Q > 0, and all overlaps lie in (0, q_P] or (0, q_Q] by N12. The sum is total + a = 2 + g_P + g_Q, so

  a < g_P + g_Q. (1)

**What must be shown.** α_P ≤ a and α_Q ≤ a give a ≥ g_P + (q_P − β_R) and a ≥ g_Q + (q_Q − β_S). Also g_P ≤ β_R and g_Q ≤ β_S. So (1) is false if

  q_P − β_R ≥ β_S or q_Q − β_S ≥ β_R. (2)

**Sizes.** g_P ≤ q_P ≤ pτ_P and g_Q ≤ qτ_Q, so a < (p + q)τ₀ ≤ τ₀ < 0.0246. The four sums p + q, r + s, p + r, q + s are at most 1, and at least 1 − a: for p + q and r + s because total > 2, for the others because g_P, g_Q > 0. The triples a + q + r and a + p + s
are greater than 1. So 2p ≤ 2 − (q + r) < 1 + a, and p ≥ 1 − a − q. In this way each of p, q, r, s lies in [1/2 − 1.5a, 1/2 + a/2]. In particular |p − r| ≤ 2a, and q_P ≥ 0.4574·τ_P, q_Q ≥ 0.4574·τ_Q.

**Outer tilts.** r(1 + φ_R) + s ≤ 1 and r + s ≥ 1 − a give rφ_R ≤ a. Let f(θ) = sin θ(1 − sin θ)/cos θ. Then f² ≤ 2φ, because this is (1 + sin θ)(sin θ + cos θ) ≤ 2 + 2cos θ. So r·f(θ_R) ≤ √(2ra) ≤ 0.1586, and the same holds for S.

**The overlap is small.** *R above P.* The edge of P above its right vertex is steep. At x = 1 − r, which is β_R to the left of the right vertex, it has height v + β_R·cot τ_P, where v ≥ 0 is the height of the right vertex. The box of R contains the line x = 1 − r, and R is above P there. As in N18, the bottom of R's box is at most r·f(θ_R) lower than this point. The edge R → S gives Y_R ≤ 1 − r − s ≤ a. Hence

  β_R ≤ tan τ_P·(a + 0.1586) ≤ 0.1832·τ_P.

*R below P.* In the same way the top of R's box is at most v − β_R·cot τ_P + r·f(θ_R), and it is at least r. Here v ≤ Y_P + p, and P → Q gives Y_P ≤ 1 − p − q ≤ a. Hence β_R ≤ tan τ_P·(a + 0.1586 + p − r) ≤ (0.1832 + 1.0003(p − r))·τ_P.

The reflection y ↦ 1 − y exchanges P with Q and R with S. So β_S ≤ 0.1832·τ_Q if S is below Q, and β_S ≤ (0.1832 + 1.0003(q − s))·τ_Q if S is above Q. Moreover (p − r) + (q − s) = (p + q) − (r + s) ≤ a.

**Conclusion.** Write β_R ≤ b_R·τ_P and β_S ≤ b_S·τ_Q. If both parts of (2) fail, then

  τ_P/τ_Q < b_S/(0.4574 − b_R) and τ_P/τ_Q > (0.4574 − b_S)/b_R.

The quotient of the first bound by the second is at most 0.446 (R above, S below), 0.689 (both below), 0.855 (both above) and 0.557 (R below, S above), for all p − r in [−2a, 2a]. So the two inequalities contradict each other, (2) holds, and (1) is false. ∎

**Checks.** `second_route/skeleton_check/skel.py`: the estimate for β·cot τ held in 20,903 cases taken from real layouts; the constants above are recomputed there.
