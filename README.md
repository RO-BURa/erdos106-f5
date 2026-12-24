# Erdős problem #106, case k = 2: five squares in a unit square

Five squares with disjoint interiors lie in a unit square. Each may be rotated by any angle. Is the sum of their side lengths always at most 2? In the usual notation the question is whether f(5) = 2.

**Status: candidate proof, not reviewed by anyone outside this project.** All cases are covered by hand arguments and computer checks, but nobody has checked the argument independently. Please do not cite f(5) ≤ 2 as proved on the basis of this repository. Reports of errors are welcome.

AI Assistant was used for the calculations, the computer checks and the writing.

## Where to start

Read `f5_all_m/PROOF_ASSEMBLY.md`. It gives the whole chain of the argument, says what each part rests on, lists the known weak points, and suggests an order for reviewing.

## Outline of the argument

1. Every pair of squares can be scheduled on the x-axis or the y-axis. This gives two directed graphs on the five squares.
2. If the total is more than 2, the graphs belong to one of 67 classes.
3. The classes are closed as follows.

| Method | Classes |
|---|---|
| N28, a hand lemma on sizes and tilts | 27 |
| N29, the 2 × 2 skeleton: a hand lemma near the axes and linear programs on 640 cells of tilts | 18 |
| Order lemmas and the one-middle theorem | 12 |
| Theorem on exactly one middle square | 7 |
| Hand lemma on a square that is middle twice (S3) | 3 |

## Main documents

In `f5_all_m/`:

| File | Content |
|---|---|
| `PROOF_ASSEMBLY.md` | the whole argument, its status and its weak points |
| `LEMMAS_schedule.md` | scheduling graphs and the list of classes |
| `LEMMAS_loss.md`, `LEMMAS_push.md` | loss and push inequalities |
| `LEMMAS_order.md` | N19–N21, order lemmas |
| `LEMMAS_wedge.md` | N22–N26, the wedge |
| `LEMMAS_one_middle.md` | exactly one middle square |
| `LEMMAS_skeleton.md` | N27, tilts close to the axes |
| `LEMMAS_core.md` | N28 and N29, the two shapes that close 45 classes |
| `F5_REDUCTION.md` | working document with N12–N18 and the history of the reduction |
| `ONE_TILT_hand_proof.md` | hand proof when only one square is tilted |

The folders `core_check`, `order_check`, `wedge_check` and `one_middle_check` hold the programs and their logs. `size_certificates` and `skeleton_check` belong to a longer second route for the same 45 classes, kept as a cross-check.

In the main folder, from earlier work:

| File | Content |
|---|---|
| `F5_PROOF.md` | a separate argument for total ≤ 2 when the smallest side is at most 0.1449 |
| `CORNER.md` | the Corner Lemma, used by both arguments |
| `PROOF.md` | results for one tilted square |
| `NOTES_full.md` | full working notes, including failed attempts and the proof of Lemma P |
| `code/`, `results/` | programs and logs for these files |

## What is not exact

- The constants of N28 and the 27 certificates in `size_certificates` are checked with exact fractions.
- The other computer checks in `f5_all_m` use double precision with a safety margin, not exact arithmetic.
- The rows of the linear programs for N29 were compared with 5,562 real layouts. The programs for one middle square were not compared with real layouts row by row.

## Running the checks

Needed: Python 3 with NumPy and SciPy, and a C++ compiler. Each check folder that needs more than one command has its own `README.md`.

```
cd f5_all_m/core_check && python3 k_exact.py && python3 run.py
cd f5_all_m/wedge_check && python3 smallbox.py
cd f5_all_m/one_middle_check   # see README.md there
```

The certificates for `F5_PROOF.md` are run with `sh code/g4/run_all_m0145.sh`. This takes several days on one core.

## References

- D. J. Newman, f(5) = 2, personal communication to P. Erdős (see erdosproblems.com/106). No published proof is known.
- J. Baek, J. Koizumi, T. Ueoro, arXiv 2411.07274 (axis-parallel squares).
- Haobo Yang, Three Squares in a Rectangle, arXiv 2608.13595. Cited for context only.

## License

CC BY 4.0, see `LICENSE`.

---

## 한국어 요약

한 변이 1인 정사각형 안에 서로 겹치지 않는 정사각형 다섯 개를 넣을 때, 각자 마음대로 기울어도 다섯 변의 합이 항상 2 이하인지 묻는 문제입니다.

**상태: 증명 후보이며, 외부 검토를 받지 않았습니다.** 모든 경우를 손 논증과 컴퓨터 계산으로 다루었지만 독립적인 검증은 아직 없습니다. 검토 전에는 증명된 결과로 인용하지 말아 주세요. 오류 제보를 환영합니다.

계산과 문서 작성에 AI Assistant를 사용했습니다.

- **시작점:** `f5_all_m/PROOF_ASSEMBLY.md`에 전체 흐름, 각 부분의 근거, 알려진 약점, 검토 순서가 있습니다.
- **방법:** 정사각형 쌍마다 x축이나 y축으로 순서를 정해 그래프를 만듭니다. 합이 2를 넘는다면 67가지 유형 중 하나여야 하고, 그 유형을 하나씩 닫습니다.
- **정확하지 않은 부분:** 27가지 유형을 닫는 N28의 상수는 유리수로 정확히 확인했습니다. `f5_all_m`의 나머지 컴퓨터 검사는 여유를 둔 배정밀도 계산입니다.
