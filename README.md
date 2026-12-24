# Erdős problem #106, case k = 2: five squares in a unit square

Five squares with disjoint interiors lie in a unit square. Each may be rotated by any angle. Is the sum of their side lengths always at most 2? In the usual notation the question is whether f(5) = 2.

**Status: candidate proof, not reviewed by anyone outside this project.** All cases are covered by hand arguments and computer checks, but nobody has checked the argument independently. Please do not cite f(5) ≤ 2 as proved on the basis of this repository. Reports of errors are welcome.

AI Assistant was used for the calculations, the computer checks and the writing.

## Where to start

Read `f5_all_m/PROOF_ASSEMBLY.md`. It gives the whole chain of the argument, says what each part rests on, lists the known weak points, and suggests an order for reviewing.

## Outline of the argument

1. Every pair of squares can be scheduled on the x-axis or the y-axis. This gives two directed graphs on the five squares.
2. These graphs always contain one of five small shapes.
3. Each shape forces the total to be at most 2.

| Shape | Proof |
|---|---|
| S4, a path of four squares | by hand |
| S3, a square that is middle twice | by hand |
| N28 | by hand |
| N29, the 2 × 2 skeleton | by hand near the axes, linear programs on 1,091 cells of tilts elsewhere |
| N30, one middle square with four partners | by hand with computer-checked steps |

## Main documents

In `f5_all_m/`:

| File | Content |
|---|---|
| `PROOF_ASSEMBLY.md` | the whole argument, its status and its weak points |
| `LEMMAS_schedule.md` | scheduling graphs, S1–S9 |
| `LEMMAS_shapes.md` | five shapes are enough; N30 |
| `LEMMAS_loss.md`, `LEMMAS_push.md` | loss and push inequalities |
| `LEMMAS_order.md` | N19–N21, order lemmas |
| `LEMMAS_wedge.md` | N22–N26, the wedge |
| `LEMMAS_steep.md` | N31 and N32, steep lines and pushed squares |
| `LEMMAS_one_middle.md` | exactly one middle square |
| `LEMMAS_skeleton.md` | N27, tilts close to the axes |
| `LEMMAS_core.md` | N28 and N29 |
| `F5_REDUCTION.md` | working document with N12–N18 and the history of the reduction |
| `ONE_TILT_hand_proof.md` | hand proof when only one square is tilted |

The folders `core_check`, `box_check`, `one_middle_check` and `wedge_check` hold the programs and their logs. `second_route` holds an earlier, longer version of the argument, kept as a cross-check.

In the main folder, from earlier work:

| File | Content |
|---|---|
| `F5_PROOF.md` | a separate argument for total ≤ 2 when the smallest side is at most 0.1449 |
| `CORNER.md` | the Corner Lemma, used by both arguments |
| `PROOF.md` | results for one tilted square |
| `NOTES_full.md` | full working notes, including failed attempts and the proof of Lemma P |
| `code/`, `results/` | programs and logs for these files |

## What the computer checks prove

- All cell and box checks used by the main argument are verified with exact fractions. Floating point only proposes multipliers and case splits.
- The programs prove the inequalities that were put into them. Whether these inequalities follow from the geometry is shown by hand, and that part needs review.
- Some constants in the hand proofs of N23, N24 and N27 were computed in double precision.
- `F5_PROOF.md` is separate. Its certificates use floating point.

## Running the checks

Needed: Python 3 with NumPy and SciPy. Start each line in the main folder. `skelexact.py` takes about five minutes on two cores, the rest seconds. Each check folder has its own `README.md`.

```
cd f5_all_m/core_check && python3 four_shapes.py && python3 k_exact.py && python3 skelexact.py
cd f5_all_m/one_middle_check && python3 pushexact.py
cd f5_all_m/box_check && python3 boxes_exact.py && python3 constants_exact.py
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
- **방법:** 정사각형 쌍마다 x축이나 y축으로 순서를 정해 그래프를 만듭니다. 이 그래프는 항상 다섯 가지 작은 모양 중 하나를 품고, 모양마다 합이 2 이하임을 보입니다.
- **계산:** 다섯 모양 중 S3, S4, N28은 손 증명입니다. N29와 N30에는 컴퓨터 계산이 들어가며, 칸과 상자 검사는 모두 분수로 정확히 확인합니다. 계산에 넣은 부등식이 기하에서 나온다는 부분은 손 증명이고, 검토가 필요합니다.
