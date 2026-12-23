# erdos106-f5-one-tilted-square

Erdős problem #106, case k = 2: five squares (any rotations) in the unit square.

**Version 3.1, 2026-12-23. Partial result, not yet reviewed by anyone outside this project.**

> **Theorem A (this version).** Let five interior-disjoint squares, each rotated arbitrarily, lie in the unit square,
> and let m be the side of the smallest one. If m < 3/2 − √2 ≈ 0.0858, the sum of their sides is at most 2.
>
> - **Proof:** `F5_PROOF.md` (hand proofs plus six interval-arithmetic certificates with outward rounding).
> - **Not covered:** layouts whose smallest square has side m ≥ 3/2 − √2. So f(5) ≤ 2 is **not** proved in full here.
>   Numerically, in that range the layouts where no three squares can be lined up on one axis reach at most 1.72
>   (`code/bigm/nt_bigm.py`), but there is no proof.
> - **Status of checking:** every step has been re-checked by the author's own computations, and by a separate
>   referee-style pass (see "Changes in 3.1" below); no outside review yet. Reports of errors are welcome.
> - **Dependence on other work:** Theorem A does not use Haobo Yang's preprint (arXiv 2608.13595); it is cited only
>   for context. The value f(5) = 2 is attributed to D. J. Newman (unpublished; see erdosproblems.com/106).

AI Assistant was used for the calculations, the computer checks and the writing.

## Changes in 3.1 (same day)

A referee-style re-check of version 3.0 found one algebra slip and a few missing justifications; none changes the theorem.
- §8 (★), sub-case B′_x < B_x: the hand argument dropped a term; the sub-case is now certified
  (`code/g4/cert/star_farkas_sub2.py`, 99 boxes, none open).
- §8 channel lemma: the proof is now written out (separating-axis argument plus a triangle bound,
  `code/g4/cert/channel_tri_cert.py`).
- §9.3 (e), §9.6, §7, §11: missing one-line reasons added, two constants corrected (0.855 → 0.8556), counts in the
  text matched to the logs.
- An independent numerical search for counterexamples (about 20,000 local climbs with smallest side ≤ 0.0858) found
  no layout above total 2.

## What is here

- `PROOF.md`: statements, hand proofs of every certificate, and the exact scope of the computer-assisted part.
- `F5_PROOF.md` (new in version 3): one document with the whole argument for f(5) ≤ 2 when the smallest square has side below 3/2 − √2, every step marked proved / certified / numerical, and what is still open.
- `NOTES_full.md` (new in version 3): the full working notes, with every derivation, including failed attempts.
- `CORNER.md` (new in version 2): the straightening lemma (Lemma R), the Corner Lemma with a full hand proof, and a reduction of f(5) ≤ 2 to one open statement (G4).
- `code/`: verification scripts (Python 3, NumPy, SciPy with the HiGHS solver).
  - `cert_interval.py`: interval relaxation for one box of (s, t).
  - `cert_interval2.py`: faster, tighter version of the relaxation.
  - `driver.py`, `driver2.py`, `driver3.py`: adaptive cover of the parameter range (resumable).
  - `cert_search.py`, `grid_all.py`: the same search at fixed (s, t) on a grid.
  - `caseRprime_milp_relaxation.py`: the check that accompanies the hand proof of case R′.
  - `milp_one_tilt.py`: exact fixed-angle model that finds the extremal value 2 − sφ(t).
  - `corner/corner_checks.py`: five checks for the Corner Lemma (formulas, the R4 identity in SymPy, a grid check and an adversarial search).
  - `corner/corner_patterns_lp.py`: the 81 separating-normal patterns of the Corner Lemma as linear programs.
  - `g4/cert/`: interval-arithmetic certificates (mpmath, outward rounding) used in `F5_PROOF.md`; `g4/checks/`: supporting checks; `g4/run_all.sh` runs them all.
  - `bigm/nt_bigm.py`: numerical search for the open range (smallest side ≥ 3/2 − √2).
- `results/`: outputs. `results/g4/` holds the logs of `code/g4/run_all.sh`. `cover_*.json` list every closed box (s1, s2, t1, t2, margin, version).

## Main results

1. **Proved by hand.** The certificates for one tilted square of side s and angle t:
   - the strip theorem,
   - balanced four-sides bounds,
   - the chain lemma together with the tilted pair lemma.

   Each one gives total ≤ 2 − sφ(t), where φ = (1 − cos t)(1 − sin t)/(cos t + sin t). Case R′, the hardest case of the strip method, is closed by hand.
2. **Computer-assisted.** The interval relaxation covers s ∈ [0.02, 1] and t ∈ [0.02, π/4] (and the mirror range) with 962 boxes. In that range every layout has a certificate with margin 0.95·sφ, so total ≤ 2 − 0.05·sφ < 2. The solver is floating-point HiGHS, so this is not an exact-arithmetic proof, and 23 boxes near the small corner have margins below 1e-4.
3. **Numerical evidence.** The sharp maximum is 2 − sφ(t) for s ≤ 0.45.
4. **Proved by hand (version 2).** The Corner Lemma: one square of any size and tilt, plus four axis-parallel squares at the four corners, has total ≤ 2. This includes the small ranges s < 0.02 and t < 0.02 for that configuration. See `CORNER.md`.
5. **Reduction (version 2).** f(5) ≤ 2 for all layouts follows from one statement, G4: some square C dominates the other four sides by its corner distances, in sorted order. See `CORNER.md` §3. Version 3 settles every layout whose smallest side is below 3/2 − √2 (item 6), partly through G4 and partly directly.
6. **Version 3: f(5) ≤ 2 when the smallest side is below 3/2 − √2 ≈ 0.0858.** For any rotations of all five squares. Hand proofs plus six interval-arithmetic certificates. See `F5_PROOF.md`.

Not covered yet: layouts whose smallest square has side ≥ 3/2 − √2 (numerically the relevant layouts stay below total 1.72, but there is no proof yet). See `F5_PROOF.md` §11.

## How to reproduce

```
cd code
python3 driver.py init
python3 driver2.py run 3000     # repeat until "todo 0"
python3 grid_all.py 0.1,0.2,0.3 # fixed-(s,t) grid check
python3 corner/corner_checks.py
python3 corner/corner_patterns_lp.py
sh g4/run_all.sh                # certificates for F5_PROOF.md (about 20-40 minutes)
```

## References

- D. J. Newman, f(5) = 2, personal communication to P. Erdős (see erdosproblems.com/106); no published proof known.
- J. Baek, J. Koizumi, T. Ueoro, arXiv 2411.07274 (axis-parallel case g(k² + 1) = k).
- Haobo Yang, Three Squares in a Rectangle, arXiv 2608.13595 (v2, 2026-08-27), Corollary 11 (§5): five interior-disjoint squares in the unit square that admit an axis-parallel guillotine cut (an axis-parallel line avoiding the interiors of all five squares and separating them into two nonempty subfamilies) have total side length ≤ 2.

---

## 한국어 요약

**버전 3.1 (2026-12-23), 부분 결과이고 아직 이 프로젝트 밖의 검토는 받지 않았어요.** 3.1에서는 별도 검산에서 찾은 계산 실수 1개((★)의 한 갈래, 지금은 구간 인증으로 닫음)와 빠진 설명 몇 개를 고쳤어요. 정리 내용은 그대로예요.

- **정리 A:** 단위 정사각형 안에 서로 겹치지 않는 정사각형 5개(각자 마음대로 기울어도 됨)가 있고, 가장 작은 것의 변이 3/2 − √2(약 0.0858)보다 작으면 다섯 변의 합은 2 이하예요.
- **증명하지 못한 범위:** 가장 작은 변이 3/2 − √2 이상인 경우예요. 그래서 f(5) ≤ 2 전체를 증명한 건 아니에요.
- **다른 연구에 기대는지:** 정리 A는 Yang의 원고(arXiv 2608.13595)를 쓰지 않아요. 참고로만 인용했어요.

이전 버전 내용(정사각형 1개만 기울어진 경우)도 그대로 들어 있어요.

- **손으로 증명한 부분:** 띠 정리, 네 변 균형, 세 개 일렬. 셋 중 어느 하나가 통하면 합 ≤ 2 − sφ(t)예요.
- **컴퓨터로 확인한 부분:** s ∈ [0.02, 1], 각도 ∈ [0.02, π/4] 전체를 상자 962개로 덮었어요. 이 범위에서는 항상 셋 중 하나가 통해서 합이 2보다 작아요. 부동소수 계산이라 정확 산술 증명은 아니에요.
- **손으로 증명한 부분 (버전 2):** 기울어진 정사각형 하나와 네 모서리의 곧은 정사각형 4개는 크기와 각도에 상관없이 합 ≤ 2예요(모서리 배치 보조정리).
- **f(5) ≤ 2의 조건부 증명 (버전 2):** G4라는 명제 하나만 증명하면 돼요. G4는 지금 수치로만 확인했어요. 자세한 건 `CORNER.md`에 있어요.
- **버전 3:** 가장 작은 정사각형의 변이 3/2 − √2(약 0.0858)보다 작으면, 다섯 개가 모두 기울어져도 합 ≤ 2임을 증명했어요. 손 증명과 구간 산술 인증 6개로 이뤄져 있어요. 자세한 건 `F5_PROOF.md`에 있어요.
- **남은 부분:** 가장 작은 변이 3/2 − √2 이상인 경우예요. 수치로는 해당 배치의 합이 1.72를 넘지 않았지만 아직 증명은 없어요.
