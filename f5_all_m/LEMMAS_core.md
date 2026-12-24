# N28 and N29: two shapes that close 45 of the 67 classes

Prepared by AI Assistant, 2026-12-24. Both are hand proofs, and both are proved in Lean.

Used: S1, S7, S8 (`LEMMAS_schedule.md`), L3 (`LEMMAS_loss.md`), N12, N14 and N18 (`F5_REDUCTION.md`).

Both statements also hold for all images under the symmetries of the square, and with all edges of one axis reversed.

## N28

**N28.** Let a, P, r, Q, e be the five squares. Let a → P → r and a → P → Q be paths on one axis, and let r → Q → e or e → Q → r be a path on the other axis. Then total ≤ 2.

*Proof.* Assume total > 2. Write a, p, r, q, e for the sides, u = u_P, v = u_Q, φ(x) = (x − 1)²/(2x), and k = 2 − u + φ(u). S1 gives

- (1) a + r + p(2 − u) ≤ 1,
- (2) a + q + p(2 − u) ≤ 1,
- (3) r + e + q(2 − v) ≤ 1.

L3 gives p(1 + φ(u)) + x ≤ 1 for x = q and x = e.

**Sizes.** (2) + (3) is total ≤ 2 + p(u − 1) − q(2 − v), so q(2 − v) < p(u − 1). (1) and L3 for P, e give total ≤ 2 + q − pk, so q > pk. The function k decreases in u, so k ≥ k(√2) > 0.6464. Therefore

- 0.6464p < q < p(u − 1)/(2 − √2) ≤ p/√2, (4)
- u > 1.3895 and v > 1.35919,
- q(v − 1) < 0.293p.

Three more bounds follow from total > 2:

- (2) and L3 for P, e give total ≤ 2 + r − pk, so r > pk.
- (1) gives e > 1 − p(u − 1) − q.
- (3) gives a > 1 − p − q(v − 1).

**First use of S7: path r, Q, e and the square P.** Let σ = min(sin, cos) of the tilt of Q. Then σ > 0.484 and σ/v > 0.356. Three numbers are at least 0.3128p:

- qσ, by (4);
- r − q(v − 1) ≥ (0.6464 − 0.293)p;
- e − q(v − 1) ≥ 1 − 1.4144p, because L3 for P, Q gives p ≤ 0.578.

So S7 gives p(1 + φ(u)) + q(1 + φ(v)) + 0.356·0.3128p ≤ 1. With φ(u) > 0.0545, φ(v) > 0.0474 and (4), **p < 0.5427**.

**Second use of S7: path a, P, r and the square e.** Let σ′ = min(sin, cos) of the tilt of P, so σ′ > 0.563 and σ′/u > 0.405. Put g = min(a, r) − p(u − 1). S7 improves L3 for P, e by the loss ℓ = (σ′/u)·min(pσ′, g). With (1), total ≤ 2 + (q − pk) − ℓ. By (4), q − pk < p·w(u) with w(u) = (u − 1)/(2 − √2) − k(u). The function w increases, and w(√2) < 0.0607. So it is enough that ℓ ≥ p·w(u).

- *The minimum is pσ′ or r − p(u − 1).* Here r − p(u − 1) > (0.6464 − 0.4143)p, so ℓ > 0.09p.
- *The minimum is a − p(u − 1).* It is at least 1 − p(u + 0.293) > 0.0734.
  - If u ≤ 1.41, then ℓ > 0.0297 and p·w(1.41) < 0.0274.
  - If u ≥ 1.41, then σ′/u > 0.461, so ℓ > 0.0338, and p·w(√2) < 0.0330.

In every case total ≤ 2, a contradiction. ∎

**Check.** `core_check/k_exact.py` checks the constants with exact fractions.

**What it closes in the list of 67 classes.** Exactly the 27 classes 0, 1, 3, 4, 6, 7, 8, 10, 11, 13, 14, 16, 17, 20, 24, 26, 29, 31, 33, 35, 44, 48, 49, 50, 59, 60, 61. These were closed by the rational certificates of `second_route/size_certificates/`, which are no longer needed. They remain as a second proof.

## N29

**N29.** Let A → P → R and A → Q → S be paths on one axis, and let P → Q and R → S be edges on the other axis. Then total ≤ 2, for all sizes and tilts.

This is a hand proof. It is also proved in Lean (`../lean/F5/N29.lean`), including the neighbour inequalities.

*Proof.* Assume total > 2. The first axis is x. Write h_P = u_P − 1 and h_Q = u_Q − 1, and let X_P, X_Q be the left gaps of P and Q.

**Overlaps.** Let β_R = r − (right gap of P) and β_S = s − (right gap of Q). The edges give β_R ≤ p·h_P, β_S ≤ q·h_Q, a ≤ X_P + p·h_P and a ≤ X_Q + q·h_Q. Adding up the widths, total > 2 gives

- (1) β_R + β_S is greater than a, p·h_P and q·h_Q;
- (2) a + p + r ≤ 1 + β_R and a + q + s ≤ 1 + β_S.

Put D = 1 − r − s and K = 1 − p − q. Both are ≥ 0, and total > 2 says D + K < a. The bottom gaps satisfy Y_P ≤ K and Y_R ≤ D.

**Neighbour inequalities.** Let (c, n) be the cosine and sine of P's tilt, y the height of P's right vertex, F = 0.3003. By N12, N14, N18 and L1, R is above or below P, and

- above: cβ_R ≤ n(Y_R + F·r − y) and n(r + y) + cβ_R ≤ n;
- below: nβ_R ≤ c(y − top of R's box + F·r) and cr + nβ_R ≤ cy.

The first inequality of each pair is N18 with the slope of P's edge: the point of that edge at x = 1 − r is higher than the right vertex by β_R·c/n. The same holds for Q and S.

**Case 1: R below P, S above Q.** With n, c for P and n′ = cos t_Q, c′ = sin t_Q the exact inequalities give β_R·n/c ≤ K + pn − r and β_S·n′/c′ ≤ K + qn′ − s. Moreover β_R(1 − n/c) ≤ p(1 − n), because (c + n − 1)(c − n) ≤ c(1 − n), and the same for β_S. Add: β_R + β_S ≤ 2K + p + q − r − s = K + D < a, against (1).

**Case 2: R above P, S below Q.** Here cβ_R ≤ n(D + F·r − pn), and the same for β_S with n′ = cos t_Q. Put x = D + F(r − p) and x′ = D + F(s − q). Then x, x′ ≤ D + K < a, and x + x′ ≤ (2 − F)(D + K) < 1.7a. Let m = β_R + β_S.

- If n ≥ F, eliminate p with β_R ≤ p·h: β_R(hc + n(n − F)) ≤ hn·x, so β_R ≤ 0.58x.
- If n < F, use x ≤ m and p·h ≤ m: hc·β_R ≤ (nh + n(F − n))m, so β_R ≤ 0.4m.

The same holds for β_S. In each of the four combinations β_R + β_S < m, a contradiction.

**Case 3: both above.** Let now (c′, n′) = (cos t_Q, sin t_Q) and u′ = c′ + n′. S above Q gives c′β_S ≤ n′(K − s + qc′).

- From L3 for Q and R, r ≤ 1 − q(1 + c′n′)/u′. With (2) for S and the bound for β_S, total > 2 becomes q < n′a + c′p.
- From (2) for R, in the same way, u′β_R > n′p + c′a − n′c′q.

Insert the first in the second:

  **u′β_R > n′³p + c′³a.** (3)

Also cβ_R ≤ n(a + (F − n)p), β_R ≤ p·h, and c′(p·h − β_R) < n′a, where h = h_P.

- *n′³ + c′³(n − F) ≥ 0.* Eliminate a, then use β_R ≤ p·h: n′³ + c′³(hc/n + n − F) < h·u′. But hc/n + n − F ≥ 0.693 + 0.11h and h ≤ 0.41422, and n′³ + 0.7385c′³ ≥ 0.41422(n′ + c′). Contradiction.
- *n′³ + c′³(n − F) < 0.* Then n < F and v = n′/c′ < 0.7. Bound a from above by (3) and from below by the other two inequalities. What is left is ((1 + v)(1 + v²)(n − n²/2) − v³)(v + n) > (0.6965 + 0.35n)n, which is false for v³ + n ≤ F.

**Both below** is the mirror image of case 3. ∎

The one- and two-variable inequalities are proved in `../lean/F5/Poly.lean`.

**What it closes in the list of 67 classes.** Exactly the 18 classes 2, 5, 23, 25, 27, 34, 36, 43, 45, 46, 47, 51, 52, 53, 54, 62, 64, 65. Two computer proofs of these classes are kept in `second_route/`.
