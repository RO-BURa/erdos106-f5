/- The right neighbour `R` of a middle square `P`: it is above or below `P`, with sharp bounds (N12, N14, N18 and L1 of the documents). -/
import F5.Geo
import F5.Poly
namespace F5
namespace Layout

/-- the constant that bounds sin θ (1 - sin θ)/cos θ -/
noncomputable def F0 : ℝ := 3003/10000

theorem err_bound {c n : ℝ} (hc : 0 ≤ c) (hn : 0 ≤ n) (h1 : c ^ 2 + n ^ 2 = 1) : (1 - c) * c ≤ F0 * n := by
  have hc1 : c ≤ 1 := by nlinarith
  have h := p_err c (by linarith) (by linarith)
  unfold F0
  apply le_of_sq_le_sq _ (by positivity)
  have : n ^ 2 = (1 - c) * (1 + c) := by linarith
  have e : (3003/10000 * n) ^ 2 - ((1 - c) * c) ^ 2 = (1 - c) * (9018009/100000000 + 9018009/100000000 * c - c ^ 2 + c ^ 3) := by
    rw [mul_pow, this]; ring
  have := mul_nonneg (sub_nonneg.2 hc1) (show 0 ≤ 9018009/100000000 + 9018009/100000000 * c - c ^ 2 + c ^ 3 by linarith)
  linarith

theorem F0_nonneg : (0:ℝ) ≤ F0 := by unfold F0; norm_num

/-- the exact bound cos θ sin θ / (1 + cos θ) = used where F0 is too rough -/
noncomputable def fx (c n : ℝ) : ℝ := c * n / (1 + c)

theorem fx_nonneg {c n : ℝ} (hc : 0 ≤ c) (hn : 0 ≤ n) : 0 ≤ fx c n := by unfold fx; positivity
theorem fx_bound {c n : ℝ} (hc : 0 ≤ c) (h1 : c ^ 2 + n ^ 2 = 1) : (1 - c) * c ≤ fx c n * n := by
  unfold fx
  have h : 0 < 1 + c := by linarith
  rw [div_mul_eq_mul_div, le_div_iff₀ h]
  have : n ^ 2 = (1 - c) * (1 + c) := by linarith
  have e : c * n * n = c * n ^ 2 := by ring
  rw [e, this]; apply le_of_eq; ring

/-- Core: normal (a, b) with a ≥ 0, b > 0. `x, y` is the right vertex of P, β the overlap. -/
theorem nbr_core {p c n x y r c' n' X Y a b β F : ℝ} (hF0 : 0 ≤ F) (hd : (1 - c') * c' ≤ F * n') (hp : 0 < p) (hr : 0 < r) (hc : 0 ≤ c) (hn : 0 ≤ n)
    (hc' : 0 ≤ c') (hn' : 0 ≤ n') (h1' : c' ^ 2 + n' ^ 2 = 1)
    (ha : 0 ≤ a) (hb : 0 < b) (hβ : β = r - 1 + x) (b0 : 0 < β) (b1 : β ≤ p * n)
    (hX : X + r * (c' + n') ≤ 1) (hY : Y + r * (c' + n') ≤ 1)
    (s10 : a * x + b * y ≤ a * (X + r * n') + b * Y) (s13 : a * x + b * y ≤ a * X + b * (Y + r * c'))
    (s20 : a * (x - p * n) + b * (y + p * c) ≤ a * (X + r * n') + b * Y)
    (s23 : a * (x - p * n) + b * (y + p * c) ≤ a * X + b * (Y + r * c')) :
    c * β ≤ n * (Y + F * r - y) ∧ n * (r + y) + c * β ≤ n := by
  have hn0 : 0 < n := by
    rcases hn.lt_or_eq with h | h
    · exact h
    · rw [← h] at b1; linarith
  have v1 : 1 ≤ c' + n' := by nlinarith [mul_nonneg hc' hn']
  -- any lower bound m of the form at the bottom and left vertex of R, and the point of P's edge at x = 1 - r
  have pt : ∀ m, a * x + b * y ≤ m → a * (x - p * n) + b * (y + p * c) ≤ m → n * (a * (1 - r) + b * y) + b * c * β ≤ n * m := by
    intro m m1 m2
    have q1 := mul_le_mul_of_nonneg_left m1 (sub_nonneg.2 b1)
    have q2 := mul_le_mul_of_nonneg_left m2 b0.le
    have : p * (n * (a * (1 - r) + b * y) + b * c * β) ≤ p * (n * m) := by
      have e : (1:ℝ) - r = x - β := by linarith
      rw [e]; nlinarith
    exact le_of_mul_le_mul_left this hp
  constructor
  · -- the form at the point x = 1 - r of the lower boundary of R
    have key : ∃ m, (a * x + b * y ≤ m ∧ a * (x - p * n) + b * (y + p * c) ≤ m) ∧ m ≤ a * (1 - r) + b * (Y + F * r) := by
      have hF : 0 ≤ b * (F * r) := by positivity
      rcases le_or_gt (X + r * n') (1 - r) with h | h
      · refine ⟨a * (X + r * n') + b * Y, ⟨s10, s20⟩, ?_⟩
        nlinarith [mul_le_mul_of_nonneg_left h ha]
      · -- convex combination of the left and the bottom vertex
        have hX2 : X ≤ 1 - r := by nlinarith
        have hn'0 : 0 < n' := by
          rcases hn'.lt_or_eq with h' | h'
          · exact h'
          · rw [← h'] at h v1 h1'
            have : c' = 1 := by nlinarith
            subst this; nlinarith
        set δ := X + r * n' - (1 - r) with hδ
        have d0 : 0 ≤ δ := by linarith
        have d1 : δ ≤ r * n' := by linarith
        have d2 : δ ≤ r * (1 - c') := by nlinarith
        refine ⟨a * (1 - r) + b * (Y + δ * c' / n'), ?_, ?_⟩
        · have comb : ∀ M, M ≤ a * (X + r * n') + b * Y → M ≤ a * X + b * (Y + r * c') → M ≤ a * (1 - r) + b * (Y + δ * c' / n') := by
            intro M m1 m2
            have hrn : 0 < r * n' := mul_pos hr hn'0
            have e : r * n' * (a * (1 - r) + b * (Y + δ * c' / n')) = (r * n' - δ) * (a * (X + r * n') + b * Y) + δ * (a * X + b * (Y + r * c')) := by
              have : (1:ℝ) - r = X + r * n' - δ := by linarith
              rw [this]; field_simp; ring
            have q1 := mul_le_mul_of_nonneg_left m1 (sub_nonneg.2 d1)
            have q2 := mul_le_mul_of_nonneg_left m2 d0
            exact le_of_mul_le_mul_left (by rw [e]; linarith) hrn
          exact ⟨comb _ s10 s13, comb _ s20 s23⟩
        · have : δ * c' / n' ≤ F * r := by
            rw [div_le_iff₀ hn'0]
            nlinarith [mul_le_mul_of_nonneg_right d2 hc', mul_le_mul_of_nonneg_left hd hr.le]
          nlinarith [mul_le_mul_of_nonneg_left this hb.le]
    obtain ⟨m, ⟨m1, m2⟩, m3⟩ := key
    have h := pt m m1 m2
    have h3 := mul_le_mul_of_nonneg_left m3 hn
    have : b * (c * β) ≤ b * (n * (Y + F * r - y)) := by nlinarith
    exact le_of_mul_le_mul_left this hb
  · -- the point (1 - r, 1 - r) lies beyond the line
    have crn : ∀ M, M ≤ a * (X + r * n') + b * Y → M ≤ a * X + b * (Y + r * c') → M ≤ (a + b) * (1 - r) := by
      intro M m1 m2
      have q1 := mul_le_mul_of_nonneg_left m1 hc'
      have q2 := mul_le_mul_of_nonneg_left m2 hn'
      have e1 := mul_le_mul_of_nonneg_left hX (mul_nonneg ha (by linarith : (0:ℝ) ≤ c' + n'))
      have e2 := mul_le_mul_of_nonneg_left hY (mul_nonneg hb.le (by linarith : (0:ℝ) ≤ c' + n'))
      have hc1 : c' ≤ 1 := by nlinarith
      have hn1 : n' ≤ 1 := by nlinarith
      have e3 : 0 ≤ (a + b) * r * ((1 - c') * (1 - n')) :=
        mul_nonneg (mul_nonneg (by linarith) hr.le) (mul_nonneg (by linarith) (by linarith))
      have : (c' + n') * M ≤ (c' + n') * ((a + b) * (1 - r)) := by
        have sq : (a + b) * r * (c' ^ 2 + n' ^ 2) = (a + b) * r * 1 := by rw [h1']
        linarith
      exact le_of_mul_le_mul_left this (by linarith)
    have h := pt _ (crn _ s10 s13) (crn _ s20 s23)
    have : b * (n * (r + y) + c * β) ≤ b * n := by nlinarith
    exact le_of_mul_le_mul_left this hb

/-- right vertex height and overlap -/
def yR (L : Layout) (i : Fin 5) : ℝ := L.pos true i + L.s i * L.n i
def ov (L : Layout) (p r : Fin 5) : ℝ := L.s r - 1 + (L.pos false p + L.s p * L.u p)

def Above (L : Layout) (p r : Fin 5) : Prop :=
  L.c p * L.ov p r ≤ L.n p * (L.pos true r + F0 * L.s r - L.yR p) ∧ L.n p * (L.s r + L.yR p) + L.c p * L.ov p r ≤ L.n p
def Below (L : Layout) (p r : Fin 5) : Prop :=
  L.n p * L.ov p r ≤ L.c p * (L.yR p - (L.pos true r + L.s r * L.u r - F0 * L.s r)) ∧ L.c p * L.s r + L.n p * L.ov p r ≤ L.c p * L.yR p

/-- the first relation of `Above` with a general bound F -/
def AboveF (L : Layout) (F : ℝ) (p r : Fin 5) : Prop :=
  L.c p * L.ov p r ≤ L.n p * (L.pos true r + F * L.s r - L.yR p) ∧ L.n p * (L.s r + L.yR p) + L.c p * L.ov p r ≤ L.n p

theorem aboveF_of_sep (L : Layout) (F : ℝ) (p r : Fin 5) {a b : ℝ} (hb : 0 < b) (S : L.SepAB p r a b) (hs : L.Sched false p r)
    (b0 : 0 < L.ov p r) (b1 : L.ov p r ≤ L.s p * (L.u p - 1))
    (hF0 : 0 ≤ F) (hd : (1 - L.c r) * L.c r ≤ F * L.n r) : L.AboveF F p r := by
  have s10 := S 1 0; have s13 := S 1 3; have s20 := S 2 0; have s23 := S 2 3
  simp only [corner] at s10 s13 s20 s23
  have ui := L.unit p; have uj := L.unit r
  have ci := L.c_nonneg p; have ni := L.n_nonneg p; have cj := L.c_nonneg r; have nj := L.n_nonneg r
  have si := L.s_pos p; have sj := L.s_pos r
  have hX := L.high false r; have hY := L.high true r; have h0 := L.low true r
  have c1 : L.c p ≤ 1 := by nlinarith
  have c1' : L.c r ≤ 1 := by nlinarith
  have b1' : L.ov p r ≤ L.s p * L.n p := by unfold u at b1; nlinarith
  unfold AboveF yR
  have hβ : L.ov p r = L.s r - 1 + (L.pos false p + L.s p * (L.c p + L.n p)) := rfl
  rcases le_total 0 a with ha | ha
  · exact nbr_core hF0 hd si sj ci ni cj nj uj ha hb hβ b0 b1' hX hY s10 s13 (by nlinarith) (by nlinarith)
  · -- the horizontal line through the top vertex of P separates too
    have top : L.pos true p + L.s p * (L.c p + L.n p) ≤ L.pos true r := by
      have h1 : L.pos false p + L.s p * L.c p ≤ L.pos false r + L.s r * L.n r := by
        unfold Sched u at hs; nlinarith
      have : b * (L.pos true p + L.s p * (L.c p + L.n p)) ≤ b * L.pos true r := by nlinarith [mul_nonneg (neg_nonneg.2 ha) (sub_nonneg.2 h1)]
      exact le_of_mul_le_mul_left this hb
    have p1 := mul_nonneg si.le ci; have p2 := mul_nonneg sj.le cj
    exact nbr_core (a := 0) (b := 1) hF0 hd si sj ci ni cj nj uj le_rfl one_pos hβ b0 b1' hX hY (by nlinarith) (by nlinarith) (by nlinarith) (by nlinarith)

theorem above_of_sep (L : Layout) (p r : Fin 5) {a b : ℝ} (hb : 0 < b) (S : L.SepAB p r a b) (hs : L.Sched false p r)
    (b0 : 0 < L.ov p r) (b1 : L.ov p r ≤ L.s p * (L.u p - 1)) : L.Above p r ∧ L.AboveF (fx (L.c r) (L.n r)) p r :=
  ⟨aboveF_of_sep L F0 p r hb S hs b0 b1 F0_nonneg (err_bound (L.c_nonneg r) (L.n_nonneg r) (L.unit r)),
   aboveF_of_sep L _ p r hb S hs b0 b1 (fx_nonneg (L.c_nonneg r) (L.n_nonneg r)) (fx_bound (L.c_nonneg r) (L.unit r))⟩

/-- the first relation of `Below` with a general bound F -/
def BelowF (L : Layout) (F : ℝ) (p r : Fin 5) : Prop :=
  L.n p * L.ov p r ≤ L.c p * (L.yR p - (L.pos true r + L.s r * L.u r - F * L.s r))

/-- **Neighbour lemma.** -/
theorem nbrX (L : Layout) (hL : L.Disjoint) (p r : Fin 5) (hpr : p ≠ r) (hs : L.Sched false p r)
    (b0 : 0 < L.ov p r) (b1 : L.ov p r ≤ L.s p * (L.u p - 1)) :
    (L.Above p r ∧ L.AboveF (fx (L.c r) (L.n r)) p r) ∨ (L.Below p r ∧ L.BelowF (fx (L.n r) (L.c r)) p r) := by
  obtain ⟨a, b, hab, S⟩ := hL p r hpr
  rcases lt_trichotomy b 0 with hb | hb | hb
  · right
    -- reflect y
    have S' : (L.refl false true).SepAB p r a (-b) := by
      have h00 := S 0 0; have h01 := S 0 1; have h02 := S 0 2; have h03 := S 0 3
      have h10 := S 1 0; have h11 := S 1 1; have h12 := S 1 2; have h13 := S 1 3
      have h20 := S 2 0; have h21 := S 2 1; have h22 := S 2 2; have h23 := S 2 3
      have h30 := S 3 0; have h31 := S 3 1; have h32 := S 3 2; have h33 := S 3 3
      simp only [corner] at h00 h01 h02 h03 h10 h11 h12 h13 h20 h21 h22 h23 h30 h31 h32 h33
      intro k l
      fin_cases k <;> fin_cases l <;> simp [corner, refl, moved] <;> linarith
    have o : (L.refl false true).ov p r = L.ov p r := by unfold ov; rw [refl_u]; rfl
    have hs' : (L.refl false true).Sched false p r := by unfold Sched at *; rw [refl_u]; exact hs
    have A := above_of_sep (L.refl false true) p r (neg_pos.2 hb) S' hs' (by rw [o]; exact b0) (by rw [o, refl_u]; exact b1)
    unfold Above AboveF at A
    rw [o] at A
    unfold Below BelowF
    unfold yR u at *
    simp only [refl, moved, Bool.xor_false, Bool.xor_true, Bool.not_false, ite_true, id] at A
    obtain ⟨⟨A1, A2⟩, A3, -⟩ := A
    refine ⟨⟨?_, ?_⟩, ?_⟩ <;> nlinarith
  · exfalso
    subst hb
    have s13 := S 1 3; have s31 := S 3 1
    simp only [corner, zero_mul, add_zero] at s13 s31
    have ha : a ≠ 0 := by simpa using hab
    have hX := L.high false r
    have ur := L.one_le_u r; have up := L.one_le_u p; have sj := L.s_pos r; have si := L.s_pos p
    unfold ov at b0; unfold Sched at hs; unfold u at *
    rcases lt_or_gt_of_ne ha with h | h
    · have := le_of_mul_le_mul_left (show -a * (L.pos false r + L.s r * (L.c r + L.n r)) ≤ -a * L.pos false p by linarith) (neg_pos.2 h)
      nlinarith
    · have := le_of_mul_le_mul_left s13 h
      nlinarith
  · left; exact above_of_sep L p r hb S hs b0 b1

theorem nbr (L : Layout) (hL : L.Disjoint) (p r : Fin 5) (hpr : p ≠ r) (hs : L.Sched false p r)
    (b0 : 0 < L.ov p r) (b1 : L.ov p r ≤ L.s p * (L.u p - 1)) : L.Above p r ∨ L.Below p r :=
  (nbrX L hL p r hpr hs b0 b1).imp And.left And.left

end Layout
end F5
