/- Lemma P, L3 and S7 for all layouts of disjoint squares. The shapes N29 and N30 follow in `N29.lean` and `N30.lean`. -/
import F5.Pairs
namespace F5
namespace Layout

/-- the line with normal (a, b) separates `i` (below) from `j` (above) -/
def SepAB (L : Layout) (i j : Fin 5) (a b : ℝ) : Prop := ∀ k l : Fin 4,
  a * (L.corner i k).1 + b * (L.corner i k).2 ≤ a * (L.corner j l).1 + b * (L.corner j l).2

/-- `i` keeps the distance `g` from both walls on axis `z` -/
def Gap (L : Layout) (z : Bool) (i : Fin 5) (g : ℝ) : Prop := g ≤ L.pos z i ∧ L.pos z i + L.s i * L.u i + g ≤ 1

noncomputable def loss (L : Layout) (i : Fin 5) (g : ℝ) : ℝ :=
  L.s i * (1 + L.phi i) + L.sig i / L.u i * min (L.s i * L.sig i) g

/-- reflections of x and y -/
def refl (L : Layout) (fx fy : Bool) : Layout := L.moved id false fx fy

section
variable (L : Layout) (fx fy : Bool) (i : Fin 5)
theorem refl_u : (L.refl fx fy).u i = L.u i := moved_u L id false fx fy i
theorem refl_s : (L.refl fx fy).s i = L.s i := rfl
theorem refl_phi : (L.refl fx fy).phi i = L.phi i := by unfold phi; rw [refl_u]
theorem refl_sig : (L.refl fx fy).sig i = L.sig i := by
  unfold sig refl moved
  cases fx <;> cases fy <;> simp [min_comm]
theorem refl_loss (g : ℝ) : (L.refl fx fy).loss i g = L.loss i g := by
  unfold loss; rw [refl_phi, refl_sig, refl_u, refl_s]
theorem refl_gap (z : Bool) (g : ℝ) (h : L.Gap z i g) : (L.refl fx fy).Gap z i g := by
  obtain ⟨h1, h2⟩ := h
  unfold Gap; rw [refl_u]; unfold u at *
  cases z <;> cases fx <;> cases fy <;> simp [refl, moved] at * <;> constructor <;> linarith
end

set_option maxHeartbeats 1000000 in
/-- After reflections the normal has nonnegative components. -/
theorem sep_refl (L : Layout) (i j : Fin 5) (a b : ℝ) (H : L.SepAB i j a b) :
    ∃ fx fy, (L.refl fx fy).SepAB i j |a| |b| := by
  have h00 := H 0 0; have h01 := H 0 1; have h02 := H 0 2; have h03 := H 0 3
  have h10 := H 1 0; have h11 := H 1 1; have h12 := H 1 2; have h13 := H 1 3
  have h20 := H 2 0; have h21 := H 2 1; have h22 := H 2 2; have h23 := H 2 3
  have h30 := H 3 0; have h31 := H 3 1; have h32 := H 3 2; have h33 := H 3 3
  clear H
  simp only [corner] at h00 h01 h02 h03 h10 h11 h12 h13 h20 h21 h22 h23 h30 h31 h32 h33
  rcases le_total 0 a with ha | ha <;> rcases le_total 0 b with hb | hb
  · refine ⟨false, false, fun k l => ?_⟩
    rw [abs_of_nonneg ha, abs_of_nonneg hb]
    fin_cases k <;> fin_cases l <;> simp [corner, refl, moved] <;> linarith
  · refine ⟨false, true, fun k l => ?_⟩
    rw [abs_of_nonneg ha, abs_of_nonpos hb]
    fin_cases k <;> fin_cases l <;> simp [corner, refl, moved] <;> linarith
  · refine ⟨true, false, fun k l => ?_⟩
    rw [abs_of_nonpos ha, abs_of_nonneg hb]
    fin_cases k <;> fin_cases l <;> simp [corner, refl, moved] <;> linarith
  · refine ⟨true, true, fun k l => ?_⟩
    rw [abs_of_nonpos ha, abs_of_nonpos hb]
    fin_cases k <;> fin_cases l <;> simp [corner, refl, moved] <;> linarith

theorem sig_nonneg (L : Layout) (i : Fin 5) : 0 ≤ L.sig i := le_min (L.c_nonneg i) (L.n_nonneg i)

/-- the lower square: gap on the x- or the y-axis -/
theorem lower (L : Layout) (z : Bool) (i : Fin 5) {a b g M : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) (G : L.Gap z i g)
    (hr : a * (L.corner i 1).1 + b * (L.corner i 1).2 ≤ M) (ht : a * (L.corner i 2).1 + b * (L.corner i 2).2 ≤ M) :
    (a + b) * L.loss i g ≤ M := by
  unfold loss
  rw [one_add_phi]
  simp only [corner] at hr ht
  cases z
  · exact key (L.s_pos i) (L.c_nonneg i) (L.n_nonneg i) (L.unit i) hg G.1 (L.low true i) ha hb (sig_nonneg L i)
      (min_le_left _ _) (min_le_right _ _) hr ht
  · have := key (L.s_pos i) (L.n_nonneg i) (L.c_nonneg i) (by linarith [L.unit i]) hg G.1 (L.low false i) hb ha (sig_nonneg L i)
      (min_le_right _ _) (min_le_left _ _) (M := M) (by linarith) (by linarith)
    unfold u
    rw [add_comm (L.c i) (L.n i), mul_comm (L.c i) (L.n i), add_comm a b]
    exact this

/-- the upper square -/
theorem upper (L : Layout) (z : Bool) (j : Fin 5) {a b g M : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) (G : L.Gap z j g)
    (hl : M ≤ a * (L.corner j 0).1 + b * (L.corner j 0).2) (hr : M ≤ a * (L.corner j 3).1 + b * (L.corner j 3).2) :
    (a + b) * L.loss j g ≤ (a + b) - M := by
  have h := lower (L.refl true true) z j ha hb hg (refl_gap L true true j z g G) (M := a + b - M)
    (by simp only [corner] at *; simp [refl, moved]; linarith) (by simp only [corner] at *; simp [refl, moved]; linarith)
  rwa [refl_loss] at h

/-- Two disjoint squares, each with some gap (0 is always allowed). -/
theorem pair_loss (L : Layout) {i j : Fin 5} (h : L.Sep i j) (z w : Bool) {g k : ℝ} (hg : 0 ≤ g) (hk : 0 ≤ k)
    (Gi : L.Gap z i g) (Gj : L.Gap w j k) : L.loss i g + L.loss j k ≤ 1 := by
  obtain ⟨a, b, hab, H⟩ := h
  obtain ⟨fx, fy, S⟩ := sep_refl L i j a b H
  have hpos : 0 < |a| + |b| := by
    rcases hab with h | h
    · linarith [abs_pos.mpr h, abs_nonneg b]
    · linarith [abs_pos.mpr h, abs_nonneg a]
  have h1 := lower (L.refl fx fy) z i (abs_nonneg a) (abs_nonneg b) hg (refl_gap L fx fy i z g Gi)
    (le_max_left _ _) (le_max_right _ _)
  have h2 := upper (L.refl fx fy) w j (abs_nonneg a) (abs_nonneg b) hk (refl_gap L fx fy j w k Gj)
    (max_le (S 1 0) (S 2 0)) (max_le (S 1 3) (S 2 3))
  rw [refl_loss] at h1 h2
  have : (|a| + |b|) * (L.loss i g + L.loss j k) ≤ (|a| + |b|) * 1 := by linarith
  exact le_of_mul_le_mul_left this hpos

theorem gap_zero (L : Layout) (z : Bool) (i : Fin 5) : L.Gap z i 0 :=
  ⟨L.low z i, by have := L.high z i; unfold u; linarith⟩

theorem loss_zero (L : Layout) (i : Fin 5) : L.loss i 0 = L.s i * (1 + L.phi i) := by
  unfold loss
  rw [min_eq_right (mul_nonneg (L.s_pos i).le (sig_nonneg L i))]; ring

/-- Lemma P for a normal with nonnegative components: one of the two natural orders works. -/
theorem lemmaP_pos (L : Layout) (i j : Fin 5) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 0 < a + b)
    (S : L.SepAB i j a b) : L.Sched false i j ∨ L.Sched true i j := by
  by_contra hc
  rw [not_or] at hc
  obtain ⟨h1, h2⟩ := hc
  unfold Sched at h1 h2
  rw [not_le] at h1 h2
  have s10 := S 1 0; have s13 := S 1 3; have s20 := S 2 0; have s23 := S 2 3
  simp only [corner] at s10 s13 s20 s23
  have ui := L.unit i; have uj := L.unit j
  have ci := L.c_nonneg i; have ni := L.n_nonneg i; have cj := L.c_nonneg j; have nj := L.n_nonneg j
  have si := L.s_pos i; have sj := L.s_pos j
  have vi := L.one_le_u i; have vj := L.one_le_u j
  unfold u at h1 h2 vi vj
  generalize L.pos false i = X at *
  generalize L.pos true i = Y at *
  generalize L.pos false j = X' at *
  generalize L.pos true j = Y' at *
  generalize L.c i = c at *
  generalize L.n i = n at *
  generalize L.c j = c' at *
  generalize L.n j = n' at *
  generalize L.s i = s at *
  generalize L.s j = s' at *
  -- weighted averages over the right/top vertex of i and the bottom/left vertex of j
  have up : (a * X + b * Y) + (a + b) * s * ((1 + c * n) / (c + n)) ≤ max (a * (X + s * (c + n)) + b * (Y + s * n)) (a * (X + s * c) + b * (Y + s * (c + n))) := by
    have k := key (X := 0) (Y := 0) (g := 0) (σ := 0) (M := max (a * (0 + s * (c + n)) + b * (0 + s * n)) (a * (0 + s * c) + b * (0 + s * (c + n))))
      si ci ni ui le_rfl le_rfl le_rfl ha hb le_rfl ci ni (le_max_left _ _) (le_max_right _ _)
    have e : max (a * (X + s * (c + n)) + b * (Y + s * n)) (a * (X + s * c) + b * (Y + s * (c + n)))
        = (a * X + b * Y) + max (a * (0 + s * (c + n)) + b * (0 + s * n)) (a * (0 + s * c) + b * (0 + s * (c + n))) := by
      rw [← max_add_add_left]; congr 1 <;> ring
    rw [e]; simp only [zero_div, zero_mul, add_zero] at k; linarith
  have one : 1 ≤ (1 + c * n) / (c + n) := by
    rw [le_div_iff₀ (by linarith)]
    nlinarith [mul_nonneg ci ni]
  have lo : ∀ m : ℝ, m ≤ a * (X' + s' * n') + b * Y' → m ≤ a * X' + b * (Y' + s' * c') →
      m ≤ (a * X' + b * Y') + (a + b) * s' * (c' + n' - 1) := by
    intro m m1 m2
    have : m * (c' + n') ≤ ((a * X' + b * Y') + (a + b) * s' * (c' + n' - 1)) * (c' + n') := by
      have t : m * (c' + n') ≤ (a * X' + b * Y') * (c' + n') + (a + b) * s' * (c' * n') := by
        nlinarith [mul_le_mul_of_nonneg_left m1 cj, mul_le_mul_of_nonneg_left m2 nj]
      have t2 : c' * n' ≤ (c' + n' - 1) * (c' + n') := by nlinarith
      have t3 := mul_le_mul_of_nonneg_left t2 (mul_nonneg hab.le sj.le)
      nlinarith
    exact le_of_mul_le_mul_right this (by linarith)
  have L1 := lo _ (max_le s10 s20) (max_le s13 s23)
  have w1 := mul_le_mul_of_nonneg_left one (mul_nonneg hab.le si.le)
  rcases lt_or_ge 0 a with ha' | ha'
  · nlinarith [mul_lt_mul_of_pos_left h1 ha', mul_le_mul_of_nonneg_left h2.le hb]
  · have : a = 0 := le_antisymm ha' ha
    subst this
    nlinarith [mul_lt_mul_of_pos_left h2 (show 0 < b by linarith)]

theorem refl_sched (L : Layout) (fx fy : Bool) (z : Bool) (i j : Fin 5) (h : (L.refl fx fy).Sched z i j) :
    L.Sched z i j ∨ L.Sched z j i := by
  unfold Sched at *
  rw [refl_u] at h
  unfold u at *
  cases z <;> cases fx <;> cases fy <;> simp [refl, moved] at h ⊢ <;> first | (left; linarith) | (right; linarith)

/-- **All three geometric facts.** -/
theorem geo (L : Layout) (hL : L.Disjoint) : L.Geo where
  lemmaP i j hij := by
    obtain ⟨a, b, hab, H⟩ := hL i j hij
    obtain ⟨fx, fy, S⟩ := sep_refl L i j a b H
    have hpos : 0 < |a| + |b| := by
      rcases hab with h | h
      · linarith [abs_pos.mpr h, abs_nonneg b]
      · linarith [abs_pos.mpr h, abs_nonneg a]
    rcases lemmaP_pos _ i j (abs_nonneg a) (abs_nonneg b) hpos S with h | h
    · rcases refl_sched L fx fy _ i j h with g | g <;> simp [g]
    · rcases refl_sched L fx fy _ i j h with g | g <;> simp [g]
  l3 i j hij := by
    have := pair_loss L (hL i j hij) false false le_rfl le_rfl (gap_zero L _ i) (gap_zero L _ j)
    rwa [loss_zero, loss_zero] at this
  s7 z a p r q h1 h2 hqp hg := by
    have G : L.Gap z p (min (L.s a) (L.s r) - L.s p * (L.u p - 1)) := by
      have m1 := min_le_left (L.s a) (L.s r); have m2 := min_le_right (L.s a) (L.s r)
      have l1 := L.low z a; have l2 := L.high z r
      unfold Sched at h1 h2
      constructor
      · linarith
      · unfold u at *; linarith
    have := pair_loss L (hL p q hqp.symm) z false hg le_rfl G (gap_zero L _ q)
    rw [loss_zero] at this
    unfold loss at this; linarith

/-- **f(5) ≤ 2, up to two shapes.** The two hypotheses are proved in `N29.lean` and `N30.lean`. -/
theorem f5_le_two_of_shapes
    (n29 : ∀ L : Layout, L.Disjoint → N29 L.Sched → L.total ≤ 2)
    (n30 : ∀ L : Layout, L.Disjoint → N30 L.Sched → L.total ≤ 2)
    (L : Layout) (hL : L.Disjoint) : L.total ≤ 2 :=
  f5_le_two geo n29 n30 L hL

#print axioms geo
#print axioms f5_le_two_of_shapes
end Layout
end F5
