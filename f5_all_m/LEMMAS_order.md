# Order lemmas N19–N21

Prepared by AI Assistant, 2026-12-24. Hand proofs, no outside review. **f(5) ≤ 2 is not proved here.**

Used: L1 (`LEMMAS_loss.md`), N12 and N14, N18 (`F5_REDUCTION.md` §6.6), the scheduling edges.

## Setting

Five interior-disjoint squares lie in [0,1]² and every three sides sum to more than 1. M is a middle square on the x-axis with side m, tilt t, c = cos t, s = sin t, u = c + s, T = s/c, and box corner (X, Y). By N12, t > 0, and every path neighbour of M is above or below M. "Left" and "right" neighbours are squares q with an x-edge q → M or M → q. For a square x, W_x is its box width and Y_x the bottom of its box, so W_x ≤ √2·x. The y-axis case is the same with the axes exchanged, and all mirror images hold.

An edge a → b on the y-axis means Y_a + a + b ≤ Y_b + W_b.

## N19 (no cycles)

Put H_x = Y_x + W_x − x and L_x = Y_x + x. For M put also v₋ = Y + mc and v₊ = Y + ms, the heights of its left and right vertex. Draw these arrows:

- L_a → H_b for every y-edge a → b;
- v → H_q if the neighbour q is above M, and L_q → v if q is below M, with v = v₋ for a left and v = v₊ for a right neighbour;
- H_x → L_x for every square, and H_M → v₋, v₊ → L_M.

**N19.** These arrows contain no directed cycle.

*Proof.* The value never decreases along an arrow. For y-edges this is the definition. For above and below it is N18. Next, L_x − H_x = 2x − W_x ≥ (2 − √2)x > 0. Finally v₋ − H_M = m(1 − s) > 0, v₊ − H_M = m(1 − c) > 0, L_M − v₋ = m(1 − c) > 0 and L_M − v₊ = m(1 − s) > 0, because 0 < t < π/2. Every cycle passes through some square, and there it uses one of these strict steps. So the value would increase around the cycle. ∎

*Examples.* A right neighbour q above M and a right neighbour q′ below M cannot have a y-edge q → q′. If M → M′ is a y-edge, a common right neighbour cannot be below M and above M′.

## N20 (two neighbours on the same side of M)

**N20.** Let a → M, M → q₂, M → q₃ be x-edges and M → d a y-edge, with {a, q₂, q₃, d} the other four squares. If q₂ and q₃ are both below M, then total ≤ 2.

*Proof.* Let r = 1 − X − mu and βᵢ = qᵢ − r. By N12, 0 < βᵢ ≤ m(u − 1). The edges give a ≤ X + m(u − 1) and d ≤ 1 − Y − m. L1 gives qᵢ ≤ Y + ms − βᵢT. We may assume q₂ ≤ q₃, so β₂ ≤ β₃. Use q₂ = r + β₂, the bound for q₃, and X + mu + r = 1:

  total ≤ 2 − m(1 − s) + β₂ − β₃T ≤ 2 − m(1 − s) + β₂(1 − T).

If T ≥ 1 we are done. If T < 1, then β₂(1 − T) ≤ m(u − 1)(1 − T), and it is enough that (u − 1)(c − s) ≤ c(1 − s). Since u − 1 ≤ s, the left side is at most cs − s². And cs − s² ≤ c − cs, because 2cs ≤ c² + s² ≤ c + s². ∎

## N21 (neighbours on opposite sides of M)

**N21a.** If a left neighbour b is above M and a right neighbour r is below M, or the other way round, then b + r ≤ 1 − m/u.

*Proof.* Let α = b − X and β = r − (1 − X − mu). L1 gives b + Y + mc + αT ≤ 1 and r + βT ≤ Y + ms. Add them, using α + β = b + r − 1 + mu:

  (b + r)(1 + T) ≤ 1 − mc + ms + T(1 − mu).

Multiply by c. The right side becomes c − mc² + mcs + s − ms(c + s) = u − m, so (b + r)u ≤ u − m. The other case is the mirror image. ∎

**N21.** Let b, r be as in N21a and let a, d be the other two squares. Then total ≤ 2 in each of these cases:

1. arrows of N19 lead from L_a to v₋ and to v₊, and from L_M to H_d;
2. arrows of N19 lead from L_a to H_M, and from v₋ and from v₊ to H_d.

*Proof.* Note a ≤ L_a and H_d ≤ 1 − d, and let μ = min(c, s). In case 1, a ≤ Y + mμ and d ≤ 1 − Y − m. In case 2, a ≤ Y + m(u − 1) and d ≤ 1 − Y − m·max(c, s). Since u − max(c, s) = μ, both cases give a + d + m ≤ 1 + mμ. With N21a, total ≤ 2 − m(1/u − μ). And μu = μ² + cs ≤ c² + s² = 1. ∎

## What they cover

Write "choice" for one assignment of above/below to all path neighbours in one scheduling class. The 30 classes with two or three middle squares have 2,720 choices. The count is done by `order_check/lem.py`.

| Lemma (first that applies) | Choices closed |
|---|---|
| N19 | 2,207 |
| N20 | 153 |
| N21 | 26 |
| **left** | **334** |

The lemmas hold for every tilt, also close to the axes, where the cell certificates stop.

**One middle square.** In each of the seven open classes (9, 12, 28, 30, 32, 56, 63) four choices are left. They are the four combinations of above/below for one left and one right neighbour. All other choices are closed by N19 and N20.

**Near the axes.** For the eight three-middle classes 34, 36, 45, 46, 51, 52, 62, 64 a numerical run over all tilts leaves six choices per class, always with some tilt close to an axis.

## Checks

- All 6,652 layouts of `lay0.txt` and `lay1.txt` lie in the 334 choices that are left, none in a closed one.
- N21a: 3,908 cases in these layouts, no violation.
- N20: the bound in the proof has maximum 1.99997 over 3.2 million random parameter values.

## What is still missing

- the 334 choices in the classes with two or three middle squares (many, but not all, are covered by `cell_certificates/` for middle tilts of at least 0.02);
- the four choices in each of the seven one-middle classes.
