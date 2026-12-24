# f(5) ≤ 2: assembly of the argument

Prepared by AI Assistant, 2026-12-24.

**Status: candidate proof, checked by Lean, not reviewed by anyone outside this project.** All parts are in place and formalized in `../lean`. It should not be cited as an established theorem before an independent review.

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
| N29 | A → P → R, A → Q → S; P → Q, R → S on the other axis | hand, `LEMMAS_core.md` |
| N30 | A → P → B, D → E; A → D, B → E, P → D on the other axis | hand, with eleven polynomial inequalities checked by a program, `LEMMAS_column.md` |

## What is proved in Lean

Everything: Lemma P, L3, S1, S3, S4, S7, the neighbour inequalities, N28, N29, N30, the covering lemma, and the symmetries. The final theorem `F5.erdos_106_five` speaks about five open squares without common points and has no further hypothesis. There is no `sorry`, and the axioms are the three standard ones.

So a reviewer who trusts Lean has to check two things: that `../lean/F5/Statement.lean` states the problem correctly, and that the project builds.

## What each part rests on, on paper

| Part | Kind |
|---|---|
| Lemma P, L3, S1–S8, N12, N14, N18, N28, N29 | hand proofs |
| Covering lemma | hand proof, and an exhaustive program (`core_check/four_shapes.py`) |
| N30 | hand proof; eleven polynomial inequalities in one or two variables, exact fractions (`../lean/generator/bern30.py`, `uni30.py`) |

Lemma P is proved in `NOTES_full.md`, and in Lean by a shorter argument.

## Second route

Earlier versions of the argument are in `second_route/`, as a cross-check. One goes through 67 classes of graphs. The other proves N30 with the wedge theorem, the one-middle theorem, the Corner Lemma and N31, N32. That one uses 112 cells and about 10,000 boxes with exact fractions. Their documents contain working notes and refer to each other.

Mistakes were found and repaired on the way: a wrong case and an unproved bound in the one-middle theorem, a missing case in N31, and one false inequality. All of them belong to the second route.

Suggested order of reading: `LEMMAS_schedule.md` §0–5 and §7, `LEMMAS_shapes.md`, N12, N14 and N18 in `F5_REDUCTION.md`, `LEMMAS_core.md`, `LEMMAS_column.md`.

## 한국어 요약

- **상태:** f(5) ≤ 2의 증명 후보예요. 전체가 Lean으로 확인됐지만, 외부 검토는 받지 않았어요.
- **흐름:** 쌍마다 화살표를 그리면 그래프는 반드시 다섯 모양(S3, S4, N28, N29, N30) 중 하나를 품어요. 모양마다 합이 2 이하임을 손으로 보여요.
- **Lean:** 마지막 정리는 "서로 공통점이 없는 열린 정사각형 다섯 개"에 대한 문장이고, 다른 가정이 없어요.
- **검토할 것:** Lean을 믿는다면 `Statement.lean`의 문장이 문제를 제대로 옮겼는지, 그리고 직접 빌드되는지만 보면 돼요. 손 증명은 `LEMMAS_column.md`가 새로 쓴 부분이에요.
- **예전 경로:** 칸·상자 계산을 쓰던 이전 증명은 `second_route/`에 교차 확인용으로 남겨뒀어요.
