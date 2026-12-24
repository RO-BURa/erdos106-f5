# Lean 4 formalization

**What is proved:** if the unit square contains five open squares, in any position, no two of which have a common point, then the sum of their sides is at most 2.

```
theorem F5.erdos_106_five (x y s c n : Fin 5 → ℝ) (hs : ∀ i, 0 < s i) (hcn : ∀ i, c i ^ 2 + n i ^ 2 = 1)
    (inside : ∀ i, ∀ p ∈ openSquare (x i) (y i) (s i) (c i) (n i), 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1)
    (disj : ∀ i j, i ≠ j → Disjoint (openSquare (x i) (y i) (s i) (c i) (n i)) (openSquare (x j) (y j) (s j) (c j) (n j))) :
    ∑ i, s i ≤ 2
```

There is no other hypothesis and no `sorry`. The axioms used are `propext`, `Classical.choice` and `Quot.sound`, as in most of mathlib.

## What to check as a reader

1. The definition `openSquare` and the theorem above, both in `F5/Statement.lean`. `(x i, y i)` is the centre, `s i` the side, and `(c i, n i)` the unit vector along one side.
2. That the project builds, and that the last line of `F5/Statement.lean`, `#print axioms`, shows only the three axioms.

Lean checks the rest. The build took about 8 minutes on two cores, with mathlib already compiled.

The proof was also replayed with `leanchecker`, and exported and checked with `nanoda`, an independent kernel written in Rust: 24,721 declarations, no errors, only the three axioms. The mathlib download by `lake exe cache get` could not be tested in the environment where this was written; there mathlib was compiled from its source.

## Build

```
lake exe cache get
lake build
```

## Files

| File | Content |
|---|---|
| `F5/Statement.lean` | the final theorem for open squares; separating lines come from the Hahn–Banach theorem in mathlib |
| `F5/Layout.lean`, `F5/Main.lean` | squares described by side, folded tilt and bounding box; S1, S3, S4; symmetries of the square; the frame of the argument |
| `F5/Pairs.lean`, `F5/Geo.lean` | Lemma P, L3 and S7, from the separating line |
| `F5/Cover.lean`, `F5/Tree/`, `F5/CoverTree.lean`, `F5/Covering.lean` | the covering lemma: a decision tree, its checker, and the proof that the checker is correct |
| `F5/N28.lean` | N28 |
| `F5/Nbr.lean`, `F5/Sides.lean` | a neighbour of a middle square is above or below it, with sharp bounds, for all four sides |
| `F5/N29.lean` | N29 |
| `F5/Away.lean`, `F5/Toward.lean`, `F5/Last.lean`, `F5/Column.lean` | the column inequality |
| `F5/OneUp.lean`, `F5/Down.lean` | the cases of N30 |
| `F5/N30.lean` | N30, and the theorem for layouts |
| `F5/Poly.lean`, `F5/Poly30.lean`, `F5/Uni30.lean` | polynomial inequalities, written by the programs in `generator` |
| `F5/Example.lean` | five disjoint squares with total exactly 2, so the bound cannot be improved |

The files in `F5/Tree/` were written by `generator/tree.py` and `generator/emit.py`. The argument on paper is in `../f5_all_m/PROOF_ASSEMBLY.md`.
