/-
The facts about two disjoint squares: Lemma P, L3 and S7, proved from the separating line.
All three come from one estimate for a square and a direction (a, b) with a, b ≥ 0.
-/
import F5.Main
namespace F5
namespace Layout

/-- The inflated side is `s K` with `K = (u + 1/u)/2 = 1 + φ`. -/
theorem one_add_phi (L : Layout) (i : Fin 5) : 1 + L.phi i = (1 + L.c i * L.n i) / L.u i := by
  have h := L.one_le_u i; have h3 := L.unit i
  unfold phi
  have hu : L.u i ≠ 0 := by linarith
  field_simp
  unfold u; nlinarith

/-- **Key estimate.** A square with box corner `(X, Y)`, `X ≥ g ≥ 0`, `Y ≥ 0`. If the linear form `a x + b y`, a, b ≥ 0,
is at most `M` at the right and at the top vertex, then `M ≥ (a+b) (s K + (σ/v) min (s σ) g)`. -/
theorem key {s c n X Y a b M g σ : ℝ} (hs : 0 < s) (hc : 0 ≤ c) (hn : 0 ≤ n) (h1 : c ^ 2 + n ^ 2 = 1)
    (hg : 0 ≤ g) (hX : g ≤ X) (hY : 0 ≤ Y) (ha : 0 ≤ a) (hb : 0 ≤ b) (hσ : 0 ≤ σ) (hσc : σ ≤ c) (hσn : σ ≤ n)
    (hr : a * (X + s * (c + n)) + b * (Y + s * n) ≤ M) (ht : a * (X + s * c) + b * (Y + s * (c + n)) ≤ M) :
    (a + b) * (s * ((1 + c * n) / (c + n)) + σ / (c + n) * min (s * σ) g) ≤ M := by
  have hv : 0 < c + n := by nlinarith [mul_nonneg hc hn]
  have hm1 : min (s * σ) g ≤ s * σ := min_le_left _ _
  have hm2 : min (s * σ) g ≤ g := min_le_right _ _
  have hm0 : 0 ≤ min (s * σ) g := le_min (mul_nonneg hs.le hσ) hg
  generalize min (s * σ) g = m at *
  have e : (a + b) * (s * ((1 + c * n) / (c + n)) + σ / (c + n) * m) = ((a + b) * (s * (1 + c * n) + σ * m)) / (c + n) := by
    field_simp
  rw [e, div_le_iff₀ hv]
  -- weights n, c for the right and the top vertex; the rest is a * n - b * c times something
  have w : (a + b) * (s * (1 + c * n)) + (a * X + b * Y) * (c + n)
      = n * (a * (X + s * (c + n)) + b * (Y + s * n)) + c * (a * (X + s * c) + b * (Y + s * (c + n))) := by
    have : (1:ℝ) = c ^ 2 + n ^ 2 := h1.symm
    rw [this]; ring
  have hbY := mul_nonneg hb hY
  have haX := mul_le_mul_of_nonneg_left hX ha
  rcases le_total (b * c) (a * n) with h | h
  · -- the right vertex is the higher one
    have d : a * (X + s * (c + n)) + b * (Y + s * n) - (a * (X + s * c) + b * (Y + s * (c + n))) = s * (a * n - b * c) := by ring
    -- (a+b) σ m ≤ a g (c+n) , because (a+b) c ≤ a (c+n)
    have q1 : (a + b) * σ ≤ a * (c + n) := by nlinarith
    have q2 : (a + b) * σ * m ≤ a * (c + n) * g := by
      calc (a + b) * σ * m ≤ a * (c + n) * m := mul_le_mul_of_nonneg_right q1 hm0
        _ ≤ _ := mul_le_mul_of_nonneg_left hm2 (mul_nonneg ha hv.le)
    nlinarith [mul_nonneg hn (sub_nonneg.2 hr), mul_nonneg hc (sub_nonneg.2 hr), mul_nonneg hc (mul_nonneg hs.le (sub_nonneg.2 h)),
      mul_le_mul_of_nonneg_right haX hv.le, mul_nonneg hbY hv.le]
  · -- the top vertex is the higher one: gain n s (b c - a n)
    have d : a * (X + s * c) + b * (Y + s * (c + n)) - (a * (X + s * (c + n)) + b * (Y + s * n)) = s * (b * c - a * n) := by ring
    have q3 : (a + b) * σ * m ≤ (b * c - a * n) * m + a * (c + n) * m := by
      have : (a + b) * σ ≤ (b * c - a * n) + a * (c + n) := by nlinarith
      nlinarith
    have q4 : (b * c - a * n) * m ≤ (b * c - a * n) * (s * n) :=
      mul_le_mul_of_nonneg_left (hm1.trans (mul_le_mul_of_nonneg_left hσn hs.le)) (sub_nonneg.2 h)
    have q5 : a * (c + n) * m ≤ a * (c + n) * g := mul_le_mul_of_nonneg_left hm2 (mul_nonneg ha hv.le)
    nlinarith [mul_nonneg hn (sub_nonneg.2 ht), mul_nonneg hc (sub_nonneg.2 ht),
      mul_le_mul_of_nonneg_right haX hv.le, mul_nonneg hbY hv.le]

end Layout
end F5
