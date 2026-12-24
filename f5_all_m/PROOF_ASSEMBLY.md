# f(5) ≤ 2: assembly of the argument

Prepared by AI Assistant, 2026-12-24.

**Status: candidate proof, computer-assisted, not reviewed by anyone outside this project.** All parts are now in place. It should not be cited as a theorem before an independent review. Several steps rest on floating-point interval checks, not on exact arithmetic (see the table).

**Claim (Erdős problem 106, k = 2).** Five interior-disjoint squares in a unit square, with arbitrary tilts, have total side length at most 2.

## The chain

1. **Scheduling graphs.** By Lemma P every pair of squares can be scheduled on the x- or the y-axis. This gives two acyclic graphs that contain every pair once (`LEMMAS_schedule.md` §0). Assume total > 2.
2. **Classes.** S3 (a square that is middle on both axes) and S4 (four squares in a row) exclude most graphs. 57,600 labelled patterns are left, in 67 classes. Every class has one, two or three middle squares.
3. **Middle squares are tilted (S2), and their path neighbours are strictly above or below them (N12).** In the classes of step 5 this gives 2,720 choices of above/below.
4. **Sizes and tilts only.** 27 classes are closed by exact rational certificates (`size_certificates/`). Three more (15, 18, 57) are closed by S3.
5. **The other 37 classes.**
   - *N19–N21* (`LEMMAS_order.md`) close 2,386 choices by hand.
   - *The one-middle theorem* (`LEMMAS_one_middle.md`, with the wedge theorem of `LEMMAS_wedge.md`). Its proof uses only one middle square P, the edges A → P → B, A → D, B → E, D → E, the edges or neighbour positions of kind I or II, and the triple condition. It never uses that the other squares are not middle. So it applies in every class where such a P exists. It closes the 7 classes with one middle square, and 88 more choices. After this all choices of the 12 classes 19, 21, 22, 37, 38, 39, 40, 41, 42, 55, 58, 66 are closed.
   - *The last 246 choices* are in 18 classes: 2, 5, 23, 25, 27, 43, 47 (two middle squares on the same axis) and 34, 36, 45, 46, 51, 52, 53, 54, 62, 64, 65 (three). Each of them contains the skeleton of N27 (`skeleton_check/embed.py`). If P and Q are both within π/128 of the axis directions named there, N27 applies. For all other tilts, including 0 and π/2, `y5.cpp` and `y7.cpp` give a bound below 2 on every cell.

## What each part rests on

| Part | Kind |
|---|---|
| Lemma P, Corner Lemma, L1, L3, S1–S9, N0–N24, N27 | hand proofs |
| List of 67 classes | exhaustive enumeration, done twice with independent code (`patterns_enum.py`, `skeleton_check/audit.py`) |
| 27 classes | exact rational certificates |
| Counting which choices N19–N21, the one-middle theorem and N27 cover | short programs (`lem.py`, `lem2.py`, `embed.py`) |
| N25, N26 (wedge) | hand proof with interval checks: 137 and 1,873 boxes, 7,912 cells |
| One middle square | hand proof with interval checks: 17,732 cells and 7,806 boxes |
| Last 18 classes away from the corner | linear programs on cells of tilts, dual vectors re-checked; 30,091 cells |

Floating-point checks use double precision with outward padding and assume that the C library's sin and cos are accurate to about one unit in the last place.

## Known weak points, for a reviewer

1. **Mistakes were made on the way.** Two were found while writing the one-middle theorem (a wrong case and an unproved bound), and one false inequality was found earlier by testing on real layouts. All three were repaired. Others may be left.
2. **The cell programs.** The rows of the linear programs were compared with 6,652 real layouts. These come from 18 of the 30 classes with several middle squares; no layouts were found for the other 12. The programs for the wedge and for one middle square have not been compared with real layouts row by row.
3. **The step from one middle square to several** depends on reading the proof of the one-middle theorem correctly: no step may use that A, B, D or E is not middle.
4. **Padded double precision** should be replaced by exact or directed rounding.
5. The proofs of Lemma P and of the Corner Lemma are in `NOTES_full.md` and `CORNER.md` of this repository. They were not re-proved here.

Suggested order of review: `LEMMAS_schedule.md` §0–5, N12–N14 and N18 in `F5_REDUCTION.md`, `LEMMAS_order.md`, `LEMMAS_skeleton.md`, then `LEMMAS_wedge.md` and `LEMMAS_one_middle.md`.

## 한국어 요약

- **상태:** f(5) ≤ 2의 증명 후보예요. 모든 조각이 이어졌지만, 외부 검토를 받지 않았어요. 검토 전에는 "증명됨"이라고 쓰면 안 돼요.
- **흐름:** 화살표 그래프로 67가지 유형을 만들고, 27가지는 유리수 계산으로, 3가지는 S3으로, 7가지는 가운데가 하나인 정리로, 30가지는 순서 보조정리·가운데 하나 정리·뼈대 정리(N27)·칸 계산으로 닫아요.
- **약한 곳:** 배정밀도 계산에 기대는 부분, 그리고 "가운데 하나 정리"를 가운데가 여럿인 유형에 쓰는 단계예요.
