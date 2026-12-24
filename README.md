# Erdős problem #106, case k = 2: five squares in a unit square

Five squares with disjoint interiors lie in a unit square. Each may be rotated by any angle. Is the sum of their side lengths always at most 2? In the usual notation the question is whether f(5) = 2.

**Status: candidate proof, checked by Lean, not reviewed by anyone outside this project.** The whole argument is formalized in Lean 4 with mathlib, without `sorry` and without extra hypotheses. Lean checks that the proof is correct for the statement in `lean/F5/Statement.lean`. Nobody outside this project has yet confirmed that this statement says what it should, or built the project independently. Please do not cite f(5) ≤ 2 as an established result before that. Reports of errors are welcome.

AI Assistant was used for the calculations, the computer checks and the writing.

## Where to start

- To check the result with a machine: `lean/README.md`. Read the statement in `lean/F5/Statement.lean`, then build.
- To read the argument: `f5_all_m/PROOF_ASSEMBLY.md`. It gives the whole chain, says what each part rests on, and suggests an order for reviewing.

## Outline of the argument

1. Every pair of squares can be scheduled on the x-axis or the y-axis. This gives two directed graphs on the five squares.
2. These graphs always contain one of five small shapes.
3. Each shape forces the total to be at most 2.

| Shape | Proof |
|---|---|
| S4, a path of four squares | by hand |
| S3, a square that is middle twice | by hand |
| N28 | by hand |
| N29, the 2 × 2 skeleton | by hand |
| N30, one middle square with four partners | by hand, with eleven polynomial inequalities in one or two variables checked by a program |

## Lean

The final theorem, shortened:

```
theorem F5.erdos_106_five (x y s c n : Fin 5 → ℝ)
    (hs : ∀ i, 0 < s i) (hcn : ∀ i, c i ^ 2 + n i ^ 2 = 1)
    (inside : every point of every open square lies in the unit square)
    (disj : any two of the open squares are disjoint) :
    ∑ i, s i ≤ 2
```

`(x i, y i)` is the centre of square `i`, `s i` its side, and `(c i, n i)` the direction of one side. See `lean/README.md`.

## Main documents

In `f5_all_m/`:

| File | Content |
|---|---|
| `PROOF_ASSEMBLY.md` | the whole argument, its status and its weak points |
| `LEMMAS_schedule.md` | scheduling graphs, S1–S9 |
| `LEMMAS_shapes.md` | five shapes are enough |
| `LEMMAS_loss.md` | loss inequalities |
| `LEMMAS_core.md` | N28 and N29 |
| `LEMMAS_column.md` | N30 |
| `F5_REDUCTION.md` | working document with N12–N18 and the history of the reduction |
| `ONE_TILT_hand_proof.md` | hand proof when only one square is tilted |

`core_check` holds two small programs for N28 and the covering lemma. `second_route` holds earlier, longer versions of the argument, kept as a cross-check.

In the main folder, from earlier work:

| File | Content |
|---|---|
| `F5_PROOF.md` | a separate argument for total ≤ 2 when the smallest side is at most 0.1449 |
| `CORNER.md` | the Corner Lemma, used by `F5_PROOF.md` and the second route |
| `PROOF.md` | results for one tilted square |
| `NOTES_full.md` | full working notes, including failed attempts and the proof of Lemma P |
| `code/`, `results/` | programs and logs for these files |

## Running the checks

Lean (needs an internet connection and several GB of disk space for mathlib):

```
cd lean && lake exe cache get && lake build
```

Python 3, seconds, exact fractions:

```
cd f5_all_m/core_check && python3 four_shapes.py && python3 k_exact.py
```

`F5_PROOF.md` is separate, and its certificates use floating point. They are run with `sh code/g4/run_all_m0145.sh`. This takes several days on one core.

## References

- D. J. Newman, f(5) = 2, personal communication to P. Erdős (see erdosproblems.com/106). No published proof is known.
- J. Baek, J. Koizumi, T. Ueoro, arXiv 2411.07274 (axis-parallel squares).
- Haobo Yang, Three Squares in a Rectangle, arXiv 2608.13595. Cited for context only.

## License

CC BY 4.0, see `LICENSE`.

---

## 한국어 요약

한 변이 1인 정사각형 안에 서로 겹치지 않는 정사각형 다섯 개를 넣을 때, 각자 마음대로 기울어도 다섯 변의 합이 항상 2 이하인지 묻는 문제입니다.

**상태: 증명 후보이며, Lean 검사는 통과했지만 외부 검토는 받지 않았습니다.** 전체 논증을 Lean 4와 mathlib로 옮겼고, `sorry`나 추가 가정은 없습니다. Lean은 `lean/F5/Statement.lean`에 적힌 문장에 대한 증명이 맞는지 확인합니다. 그 문장이 원래 문제와 같은지, 다른 사람의 컴퓨터에서도 빌드되는지는 아직 외부에서 확인하지 않았습니다. 그 전에는 확정된 결과로 인용하지 말아 주세요. 오류 제보를 환영합니다.

계산과 문서 작성에 AI Assistant를 사용했습니다.

- **시작점:** 기계로 확인하려면 `lean/README.md`, 논증을 읽으려면 `f5_all_m/PROOF_ASSEMBLY.md`부터 보세요.
- **방법:** 정사각형 쌍마다 x축이나 y축으로 순서를 정해 그래프를 만듭니다. 이 그래프는 항상 다섯 가지 작은 모양 중 하나를 품고, 모양마다 합이 2 이하임을 보입니다.
- **계산:** 다섯 모양 모두 손 증명입니다. N30에서는 변수가 한두 개인 다항식 부등식 11개를 프로그램이 분수로 정확히 확인하고, Lean도 다시 확인합니다.
