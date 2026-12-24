# f(5) ≤ 2: assembly of the argument

Prepared by AI Assistant, 2026-12-24.

**Status: candidate proof, computer-assisted, not reviewed by anyone outside this project.** All parts are now in place. It should not be cited as a theorem before an independent review. The computer checks use exact fractions (see the table).

**Claim (Erdős problem 106, k = 2).** Five interior-disjoint squares in a unit square, with arbitrary tilts, have total side length at most 2.

## The chain

1. **Scheduling graphs.** By Lemma P every pair of squares can be scheduled on the x- or the y-axis. This gives two acyclic graphs that contain every pair once (`LEMMAS_schedule.md` §0).
2. **Covering lemma** (`LEMMAS_shapes.md`). Such graphs always contain one of five small shapes.
3. **Each shape gives total ≤ 2:**

| Shape | Edges | Proof |
|---|---|---|
| S4 | a path of four squares on one axis | hand, `LEMMAS_schedule.md` |
| S3 | P is the middle of two disjoint pairs | hand, `LEMMAS_schedule.md` |
| N28 | a → P → r, a → P → Q; r → Q → e on the other axis | hand, `LEMMAS_core.md` |
| N29 | A → P → R, A → Q → S; P → Q, R → S on the other axis | N27 by hand near the axes, 1,091 cells for the other tilts, `LEMMAS_core.md` |
| N30 | A → P → B, D → E; A → D, B → E, P → D on the other axis | `LEMMAS_shapes.md`, with the one-middle theorem, the wedge theorem and N31, N32 (`LEMMAS_steep.md`) |

The 67 classes, the lemmas N19 and N21 and the choices of above/below are not needed for this chain.

**Second route.** The first version went through 67 classes: exact certificates for 27 (`size_certificates`), N19–N21, the one-middle theorem and 30,091 cells for the others (`order_check`, `skeleton_check`), and 25,644 cells for steep lines and pushed squares (`steep_programs`). These are in `second_route/`, as a cross-check.

## What each part rests on

| Part | Kind |
|---|---|
| Lemma P, Corner Lemma, L1, L3, S1–S8, N0–N18, N20, N22–N24, N27, N28 | hand proofs |
| Covering lemma | hand proof, and an exhaustive program (`core_check/four_shapes.py`) |
| N29 away from the corner | linear programs on 1,091 cells of tilts, 172,214 bounds, exact fractions |
| N31 (steep lines) | hand proof; one inequality in two variables with 333 boxes and a few in one variable, exact fractions |
| N32 (pushed squares) | linear programs, 112 cells, exact fractions |
| N25 (wedge) | hand proof with 2,122 boxes, exact fractions |
| One-middle theorem, §4 | hand proof with 7,692 boxes, exact fractions |

Floating point is used only to propose multipliers and case splits. Every accepted bound is checked with Python fractions.

## Known weak points, for a reviewer

1. **Mistakes were made on the way.** Two were found while writing the one-middle theorem (a wrong case and an unproved bound), one missing case while writing N31, and one false inequality earlier by testing on real layouts. All four were repaired. Others may be left.
2. **The programs.** Exact arithmetic does not help if a row of a linear program or a formula in a box check is wrong. The rows of N29 were compared with 600 real layouts, those of N32 with 170 real layouts and 196,532 real pairs. The formulas of N25 and of §4 of the one-middle theorem have not been compared with real layouts one by one.
3. **N30** depends on reading the proof of the one-middle theorem correctly: it may use only the edges of the shape, never that A, B, D or E is not middle.
4. **Numerical constants in hand proofs.** Those of N28 and N31 are checked exactly. The constants of N23, N24 and N27 were computed in double precision.
5. The proofs of Lemma P and of the Corner Lemma are in `NOTES_full.md` and `CORNER.md` of this repository. They were not re-proved here.

Suggested order of review: `LEMMAS_schedule.md` §0–5 and §7, `LEMMAS_shapes.md`, N12–N14, N17 and N18 in `F5_REDUCTION.md`, `LEMMAS_core.md`, `LEMMAS_skeleton.md`, then `LEMMAS_steep.md`, `LEMMAS_wedge.md` and `LEMMAS_one_middle.md`.

## 한국어 요약

- **상태:** f(5) ≤ 2의 증명 후보예요. 모든 조각이 이어졌지만, 외부 검토를 받지 않았어요. 검토 전에는 "증명됨"이라고 쓰면 안 돼요.
- **흐름:** 쌍마다 화살표를 그리면 그래프는 반드시 다섯 모양(S3, S4, N28, N29, N30) 중 하나를 품어요. 모양마다 합이 2 이하임을 따로 보여요. 유형 목록은 필요 없어요.
- **계산:** 주 증명의 칸·상자 검사는 모두 분수로 정확히 확인해요.
- **약한 곳:** 프로그램에 넣은 부등식 자체가 맞는지, 그리고 N30에서 가운데 하나 정리가 화살표 6개만 쓰는지예요.
