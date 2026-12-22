# erdos106-f5-one-tilted-square

Five squares in the unit square when exactly one square is tilted (Erdős problem #106, case k = 2).

Made with AI assistance.

## What is here

- `PROOF.md`: statements, hand proofs of every certificate, and the exact scope of the computer-assisted part.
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
- `results/`: outputs. `cover_*.json` list every closed box (s1, s2, t1, t2, margin, version).

## Main results

1. **Proved by hand.** The certificates for one tilted square of side s and angle t:
   - the strip theorem,
   - balanced four-sides bounds,
   - the chain lemma together with the tilted pair lemma.

   Each one gives total ≤ 2 − sφ(t), where φ = (1 − cos t)(1 − sin t)/(cos t + sin t). Case R′, the hardest case of the strip method, is closed by hand.
2. **Computer-assisted.** The interval relaxation covers s ∈ [0.02, 1] and t ∈ [0.02, π/4] (and the mirror range) with 962 boxes. In that range every layout has a certificate with margin 0.95·sφ, so total ≤ 2 − 0.05·sφ < 2. The solver is floating-point HiGHS, so this is not an exact-arithmetic proof, and 23 boxes near the small corner have margins below 1e-4.
3. **Numerical evidence.** The sharp maximum is 2 − sφ(t) for s ≤ 0.45.
4. **Proved by hand (version 2).** The Corner Lemma: one square of any size and tilt, plus four axis-parallel squares at the four corners, has total ≤ 2. This includes the small ranges s < 0.02 and t < 0.02 for that configuration. See `CORNER.md`.
5. **Reduction (version 2).** f(5) ≤ 2 for all layouts follows from one statement, G4: some square C dominates the other four sides by its corner distances, in sorted order. G4 is checked numerically only. See `CORNER.md` §3.

Not covered yet: s < 0.02 or t < 0.02 for general one-tilted layouts; two or more tilted squares; a hand proof of G4. See `PROOF.md` §5 and §7, and `CORNER.md` §3.

## How to reproduce

```
cd code
python3 driver.py init
python3 driver2.py run 3000     # repeat until "todo 0"
python3 grid_all.py 0.1,0.2,0.3 # fixed-(s,t) grid check
python3 corner/corner_checks.py
python3 corner/corner_patterns_lp.py
```

## References

- D. J. Newman, f(5) = 2, personal communication to P. Erdős (see erdosproblems.com/106); no published proof known.
- J. Baek, J. Koizumi, T. Ueoro, arXiv 2411.07274 (axis-parallel case g(k² + 1) = k).
- Haobo Yang, Three Squares in a Rectangle, arXiv 2608.13595 (five squares with an axis-parallel guillotine cut have total ≤ 2).

---

## 한국어 요약

정사각형 5개 중 정확히 1개만 기울어진 경우를 다뤄요.

- **손으로 증명한 부분:** 띠 정리, 네 변 균형, 세 개 일렬. 셋 중 어느 하나가 통하면 합 ≤ 2 − sφ(t)예요.
- **컴퓨터로 확인한 부분:** s ∈ [0.02, 1], 각도 ∈ [0.02, π/4] 전체를 상자 962개로 덮었어요. 이 범위에서는 항상 셋 중 하나가 통해서 합이 2보다 작아요. 부동소수 계산이라 정확 산술 증명은 아니에요.
- **새로 손으로 증명한 부분 (버전 2):** 기울어진 정사각형 하나와 네 모서리의 곧은 정사각형 4개는 크기와 각도에 상관없이 합 ≤ 2예요(모서리 배치 보조정리).
- **f(5) ≤ 2의 조건부 증명 (버전 2):** G4라는 명제 하나만 증명하면 돼요. G4는 지금 수치로만 확인했어요. 자세한 건 `CORNER.md`에 있어요.
- **남은 부분:** 일반 배치에서 s나 각도가 0.02보다 작은 구석, 기울어진 정사각형이 2개 이상인 경우, 그리고 G4의 증명이에요.
