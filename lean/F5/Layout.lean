/-
Five squares in the unit square, described by sides, folded tilts and bounding boxes, and the hand proofs of S1, S3, S4.
The geometric facts about disjoint squares (Lemma P, L3, S7) are collected in the structure `Geo` as hypotheses.
They are proved in `Geo.lean`.
-/
import F5.Covering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.Real.Sqrt

namespace F5

/-- Side `s`, cosine `c` and sine `n` of the tilt in [0, 90°], lower left corner `(X, Y)` of the bounding box.
The box is a square of side `s (c + n)`. -/
structure Layout where
  s : Fin 5 → ℝ
  c : Fin 5 → ℝ
  n : Fin 5 → ℝ
  pos : Bool → Fin 5 → ℝ        -- `pos false` = X, `pos true` = Y
  s_pos : ∀ i, 0 < s i
  c_nonneg : ∀ i, 0 ≤ c i
  n_nonneg : ∀ i, 0 ≤ n i
  unit : ∀ i, c i ^ 2 + n i ^ 2 = 1
  low : ∀ z i, 0 ≤ pos z i
  high : ∀ z i, pos z i + s i * (c i + n i) ≤ 1

namespace Layout
variable (L : Layout)

def u (i : Fin 5) : ℝ := L.c i + L.n i
def total : ℝ := L.s 0 + L.s 1 + L.s 2 + L.s 3 + L.s 4
/-- the loss φ = (u-1)²/(2u) -/
noncomputable def phi (i : Fin 5) : ℝ := (L.u i - 1) ^ 2 / (2 * L.u i)
noncomputable def sig (i : Fin 5) : ℝ := min (L.c i) (L.n i)

/-- `i` can be scheduled before `j` on axis `z`: the two boxes contain disjoint intervals of lengths `s i`, `s j` in this order. -/
def Sched (z : Bool) (i j : Fin 5) : Prop := L.pos z i + L.s i + L.s j ≤ L.pos z j + L.s j * L.u j

theorem one_le_u (i : Fin 5) : 1 ≤ L.u i := by
  have h1 := L.c_nonneg i; have h2 := L.n_nonneg i; have h3 := L.unit i
  unfold u; nlinarith [mul_nonneg h1 h2]

theorem u_sq_le (i : Fin 5) : L.u i ^ 2 ≤ 2 := by
  have h3 := L.unit i
  unfold u; nlinarith [sq_nonneg (L.c i - L.n i)]

theorem u_le (i : Fin 5) : L.u i ≤ 1.41422 := by
  have := L.u_sq_le i; have := L.one_le_u i; nlinarith

theorem phi_nonneg (i : Fin 5) : 0 ≤ L.phi i := by
  have := L.one_le_u i; unfold phi; positivity

/-- What is used from geometry. All three are statements about pairwise disjoint squares, proved by hand in the documents. -/
structure Geo : Prop where
  /-- Lemma P -/
  lemmaP : ∀ i j, i ≠ j → L.Sched false i j ∨ L.Sched false j i ∨ L.Sched true i j ∨ L.Sched true j i
  /-- L3 -/
  l3 : ∀ i j, i ≠ j → L.s i * (1 + L.phi i) + L.s j * (1 + L.phi j) ≤ 1
  /-- S7 -/
  s7 : ∀ z a p r q, L.Sched z a p → L.Sched z p r → q ≠ p → 0 ≤ min (L.s a) (L.s r) - L.s p * (L.u p - 1) →
    L.s p * (1 + L.phi p) + L.s q * (1 + L.phi q)
      + L.sig p / L.u p * min (L.s p * L.sig p) (min (L.s a) (L.s r) - L.s p * (L.u p - 1)) ≤ 1

variable {L}

theorem Geo.pair (G : L.Geo) (i j : Fin 5) (h : i ≠ j) : L.s i + L.s j ≤ 1 := by
  have := G.l3 i j h
  have h1 := mul_nonneg (L.s_pos i).le (L.phi_nonneg i); have h2 := mul_nonneg (L.s_pos j).le (L.phi_nonneg j)
  linarith

/-- S1 for three squares. -/
theorem s1 {z : Bool} {a p r : Fin 5} (h1 : L.Sched z a p) (h2 : L.Sched z p r) :
    L.s a + L.s r + L.s p * (2 - L.u p) ≤ 1 := by
  have := L.low z a; have := L.high z r
  unfold Sched at h1 h2; unfold u at *; linarith

/-- S1 for four squares. -/
theorem s1_four {z : Bool} {a p q r : Fin 5} (h1 : L.Sched z a p) (h2 : L.Sched z p q) (h3 : L.Sched z q r) :
    L.s a + L.s r + L.s p * (2 - L.u p) + L.s q * (2 - L.u q) ≤ 1 := by
  have := L.low z a; have := L.high z r
  unfold Sched at h1 h2 h3; unfold u at *; linarith

/-- **S4.** A path of four squares gives total ≤ 2. -/
theorem s4 (G : L.Geo) {z : Bool} {a p q r e : Fin 5} (hpe : p ≠ e) (hqe : q ≠ e) (h1 : L.Sched z a p)
    (h2 : L.Sched z p q) (h3 : L.Sched z q r) : L.s a + L.s p + L.s q + L.s r + L.s e ≤ 2 := by
  have h := s1_four h1 h2 h3
  have a1 := G.pair p e hpe; have a2 := G.pair q e hqe
  have b1 := L.u_le p; have b2 := L.u_le q
  have := L.s_pos p; have := L.s_pos q; have := L.s_pos e
  nlinarith [mul_nonneg (L.s_pos p).le (sub_nonneg.2 b1), mul_nonneg (L.s_pos q).le (sub_nonneg.2 b2)]

/-- **S3.** A square that is the middle of two disjoint pairs gives total ≤ 2. -/
theorem s3 {z w : Bool} {p a r b t : Fin 5} (h1 : L.Sched z a p) (h2 : L.Sched z p r) (h3 : L.Sched w b p)
    (h4 : L.Sched w p t) : L.s p + L.s a + L.s r + L.s b + L.s t ≤ 2 := by
  have e1 := s1 h1 h2; have e2 := s1 h3 h4
  have := L.u_le p; have := L.s_pos p
  nlinarith

end Layout
end F5
