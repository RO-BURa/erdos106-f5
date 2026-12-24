# f(5) ≤ 2: assembly of the argument

Prepared by AI Assistant, 2026-12-24.

**Status: candidate proof, computer-assisted, not reviewed by anyone outside this project.** All parts are now in place. It should not be cited as a theorem before an independent review. Several steps rest on floating-point interval checks, not on exact arithmetic (see the table).

**Claim (Erdős problem 106, k = 2).** Five interior-disjoint squares in a unit square, with arbitrary tilts, have total side length at most 2.

## The chain

1. **Scheduling graphs.** By Lemma P every pair of squares can be scheduled on the x- or the y-axis. This gives two acyclic graphs that contain every pair once (`LEMMAS_schedule.md` §0). Assume total > 2.
2. **Classes.** S3 (a square that is middle on both axes) and S4 (four squares in a row) exclude most graphs. 57,600 labelled patterns are left, in 67 classes. Every class has one, two or three middle squares.
3. **Middle squares are tilted (S2), and their path neighbours are strictly above or below them (N12).** 
4. **27 classes: N28** (`LEMMAS_core.md`), by hand.
5. **18 classes: N29** (`LEMMAS_core.md`), the 2 × 2 skeleton: N27 by hand near the axes, 640 cells for all other tilts.
6. **12 classes** with one middle square on each axis (19, 21, 22, 37–42, 55, 58, 66): N19–N21 (`LEMMAS_order.md`) and the one-middle theorem. That theorem never uses that the other squares are not middle.
7. **7 classes** with one middle square (9, 12, 28, 30, 32, 56, 63): N19, N20 and the one-middle theorem (`LEMMAS_one_middle.md`), with the wedge theorem of `LEMMAS_wedge.md`.
8. **3 classes** (15, 18, 57): S3.

`core_check/shapes.py` checks that these lists cover all 67 classes without overlap.

**Second route.** Steps 4 and 5 replaced a longer argument: exact certificates for the 27 classes (`size_certificates/`), and N19–N21, the one-middle theorem and 30,091 cells for the 18 classes (`skeleton_check/`). Those files are kept as a cross-check.

## What each part rests on

| Part | Kind |
|---|---|
| Lemma P, Corner Lemma, L1, L3, S1–S9, N0–N24, N27, N28 | hand proofs |
| List of 67 classes | exhaustive enumeration, done twice with independent code (`patterns_enum.py`, `skeleton_check/audit.py`) |
| Counting which classes and choices the lemmas cover | short programs (`shapes.py`, `lem.py`, `lem2.py`) |
| N25, N26 (wedge) | hand proof with interval checks: 137 and 1,873 boxes, 7,912 cells |
| One middle square | hand proof with interval checks: 17,732 cells and 7,806 boxes |
| N29 away from the corner | linear programs on cells of tilts, dual vectors re-checked; 640 cells |

Floating-point checks use double precision with outward padding and assume that the C library's sin and cos are accurate to about one unit in the last place.

## Known weak points, for a reviewer

1. **Mistakes were made on the way.** Two were found while writing the one-middle theorem (a wrong case and an unproved bound), and one false inequality was found earlier by testing on real layouts. All three were repaired. Others may be left.
2. **The cell programs.** The rows of N29 were compared with 5,562 real layouts that contain the skeleton. The programs for the wedge and for one middle square have not been compared with real layouts row by row.
3. **The step from one middle square to several** depends on reading the proof of the one-middle theorem correctly: no step may use that A, B, D or E is not middle.
4. **Padded double precision** should be replaced by exact or directed rounding.
5. The proofs of Lemma P and of the Corner Lemma are in `NOTES_full.md` and `CORNER.md` of this repository. They were not re-proved here.

Suggested order of review: `LEMMAS_schedule.md` §0–5, N12–N14 and N18 in `F5_REDUCTION.md`, `LEMMAS_skeleton.md`, `LEMMAS_core.md`, `LEMMAS_order.md`, then `LEMMAS_wedge.md` and `LEMMAS_one_middle.md`.

## 한국어 요약

- **상태:** f(5) ≤ 2의 증명 후보예요. 모든 조각이 이어졌지만, 외부 검토를 받지 않았어요. 검토 전에는 "증명됨"이라고 쓰면 안 돼요.
- **흐름:** 화살표 그래프로 67가지 유형을 만들어요. 27가지는 N28(손증명), 18가지는 N29(뼈대), 12가지는 순서 보조정리와 가운데 하나 정리, 7가지는 가운데 하나 정리, 3가지는 S3으로 닫아요.
- **약한 곳:** 배정밀도 계산에 기대는 부분, 그리고 "가운데 하나 정리"를 가운데가 여럿인 유형에 쓰는 단계예요.
