# N28 and N29: two shapes that close 45 of the 67 classes

Prepared by AI Assistant, 2026-12-24. N28 is a hand proof. N29 is computer-assisted, with exact fractions. Neither has had an outside review.

Used: S1, S7, S8 (`LEMMAS_schedule.md`), L3 (`LEMMAS_loss.md`), N12 and N18 (`F5_REDUCTION.md`), N27 (`LEMMAS_skeleton.md`).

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

This is N27 without the condition on the tilts. No edge for the pairs AR, AS, PS and QR is used.

*Proof, computer-assisted.* Assume total > 2. By N12, A and R are each strictly above or below P, and A and S are each strictly above or below Q. That gives 16 choices. If the tilts of P and Q lie in the corner of N27 for that choice, N27 applies. The other tilts in [0, π/2]² are covered by cells. On each cell a linear program with these rows has a bound below 2:

- the six edges, the unit square, the pair bounds with φ, and "every three sides sum to more than 1";
- N18 and L1 for the four neighbour pairs;
- when needed, a case split over the separating lines of any of the ten pairs. This uses only that the squares are disjoint.

Tilts are given by tan(t/2), so all coefficients are rational. There are 1,091 cells, and none is open. The case splits end in 172,214 linear programs, and each bound is checked with exact fractions (`core_check/skelexact.py`, about five minutes). An earlier program in double precision, written separately, closed the same statement. ∎

**What it closes in the list of 67 classes.** Exactly the 18 classes 2, 5, 23, 25, 27, 34, 36, 43, 45, 46, 47, 51, 52, 53, 54, 62, 64, 65. Before, these needed 246 separate choices and 30,091 cells (`second_route/skeleton_check/`), which remain as a second route.

**Check.** 5,562 of the 6,652 real layouts contain the skeleton. On 600 of them, with random cells around them, no row and no case split was violated (`core_check/rowtest29.py`).
