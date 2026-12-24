/- **N30**: A → P → B and D → E on the x-axis, A → D, B → E and P → D on the y-axis. Then total ≤ 2.
With this the theorem f(5) ≤ 2 has no hypothesis left. -/
import F5.Sides
namespace F5
namespace Layout

/-- simple consequences of A → P → B on x when the total exceeds 2 -/
theorem basics (L : Layout) (G : L.Geo) {A P B D E : Fin 5} (hPE : P ≠ E) (hDB : D ≠ B) (h1 : L.Sched false A P) (h2 : L.Sched false P B)
    (tot : 2 < L.s A + L.s B + L.s P + L.s D + L.s E) (hDE : D ≠ E) :
    L.s A - L.pos false P ≤ L.s P * (L.c P + L.n P - 1) ∧
    L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P) ≤ L.s P * (L.c P + L.n P - 1) ∧
    L.s P * (L.c P + L.n P - 1) + (1 - L.s D - L.s E) < (L.s A - L.pos false P) + (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ∧
    0 < L.c P ∧ 0 < L.n P := by
  have de := G.pair D E hDE
  have xA := L.low false A; have xB := L.high false B
  unfold Sched u at h1 h2
  have a1 : L.s A - L.pos false P ≤ L.s P * (L.c P + L.n P - 1) := by linarith
  have a2 : L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P) ≤ L.s P * (L.c P + L.n P - 1) := by linarith
  have a3 : L.s P * (L.c P + L.n P - 1) + (1 - L.s D - L.s E) < (L.s A - L.pos false P) + (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) := by linarith
  have q : 0 < L.s P * (L.c P + L.n P - 1) := by linarith
  have q2 : 0 < L.c P + L.n P - 1 := pos_of_mul_pos_right q (L.s_pos P).le
  have c1 := le_one_l (L.unit P); have n1 := le_one_r (L.unit P)
  exact ⟨a1, a2, a3, by linarith, by linarith⟩

theorem columns (L : Layout) (hL : L.Disjoint) {A P B D E : Fin 5} (hAE : A ≠ E) (hAD : A ≠ D) (hPE : P ≠ E) (hPD : P ≠ D) (hDB : D ≠ B) (hBE : B ≠ E) (hDE : D ≠ E)
    (h1 : L.Sched false A P) (h2 : L.Sched false P B) (h3 : L.Sched false D E) (h4 : L.Sched true A D)
    (n1 : ¬ L.Sched false A D) (n2 : ¬ L.Sched false D A)
    (tot : 2 < L.s A + L.s B + L.s P + L.s D + L.s E)
    (hU : L.c P * (L.pos true P + L.s P * L.c P) + L.n P * (L.s A - L.pos false P) ≤ L.c P * (L.pos true A + fx (L.n A) (L.c A) * L.s A))
    (up : L.Sched true P D ∨ (L.Sched false D P ∧ L.pos true P + L.s P * L.c P ≤ L.pos true D + F0 * L.s D))
    (τ : ℝ) (hτ : L.c P * τ = L.n P * (L.s A - L.pos false P)) :
    L.s A + L.s D + L.s P * L.c P + τ ≤ 1 + (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) + κ * (L.s D * (L.c D + L.n D - 1)) ∧
    L.s A + L.s D + L.s P * L.c P + τ / 2 ≤ 1 + (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) := by
  have G := geo L hL
  obtain ⟨a1, a2, a3, c0, s0⟩ := basics L G hPE hDB h1 h2 tot hDE
  have xA := L.low false A; have xB := L.high false B; have xD := L.low false D; have xE := L.high false E; have xP := L.low false P
  have yP := L.low true P; have yD := L.high true D
  have ae := G.pair A E hAE; have pe := G.pair P E hPE; have pd := G.pair P D hPD; have bd := G.pair D B hDB; have be := G.pair B E hBE
  have hU2 : L.pos true P + L.s P * L.c P + τ ≤ L.pos true A + L.s A * (L.n A * (L.c A / (1 + L.n A))) := by
    have e : fx (L.n A) (L.c A) = L.n A * (L.c A / (1 + L.n A)) := by unfold fx; rw [mul_div_assoc]
    rw [e] at hU
    exact le_of_mul_le_mul_left (by linarith) c0
  obtain ⟨m, n, hmn, S⟩ := hL A D hAD
  have hn := up_of L A D hmn S n1 n2 (not_both L true A D h4)
  obtain ⟨m', n', hmn', S'⟩ := hL P D hPD
  have h1' := h1; have h2' := h2; have h3' := h3
  unfold Sched u at h1' h2' h3'
  have uP := L.u_le P; unfold u at uP
  have pu := mul_le_mul_of_nonneg_left uP (L.s_pos P).le
  have s10 := S 1 0; have s13 := S 1 3; have s20 := S 2 0; have s23 := S 2 3; have s30 := S 3 0; have s31 := S 3 1; have s21 := S 2 1
  simp only [corner] at s10 s13 s20 s23 s30 s31 s21
  have H : Col (L.s P) (L.c P) (L.n P) (L.s A) (L.c A) (L.n A) (L.s D) (L.c D) (L.n D) (L.pos false P) (L.pos true P) (L.pos false A) (L.pos true A)
      (L.pos false D) (L.pos true D) (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) τ := by
    refine ⟨L.s_pos P, L.s_pos A, L.s_pos D, c0, s0, L.unit P, L.c_nonneg A, L.n_nonneg A, L.unit A, L.c_nonneg D, L.n_nonneg D, L.unit D, xP, yP, xA, xD, yD,
      by linarith, a1, a2, by linarith, by linarith, pd, by linarith, by linarith [L.s_pos P], hτ, ?_, ?_, ?_, ?_⟩
    · exact hU2
    · exact ⟨m, n, hn, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩
    · refine ⟨m', n', hmn', ?_⟩
      have q00 := S' 0 0; have q01 := S' 0 1; have q03 := S' 0 3
      have q10 := S' 1 0; have q11 := S' 1 1; have q13 := S' 1 3
      have q20 := S' 2 0; have q21 := S' 2 1; have q23 := S' 2 3
      have q30 := S' 3 0; have q31 := S' 3 1; have q33 := S' 3 3
      simp only [corner] at q00 q01 q03 q10 q11 q13 q20 q21 q23 q30 q31 q33
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨⟨q30, q33, q31⟩, ⟨q20, q23, q21⟩, ⟨q10, q13, q11⟩, q00, q03, q01⟩
    · rcases up with h | ⟨h, h'⟩
      · left; unfold Sched u at h; linarith
      · right; unfold Sched u at h; exact ⟨by linarith, h'⟩
  exact ⟨H.full, H.half⟩

theorem fx_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 2 + b ^ 2 = 1) : fx a b ≤ a + b - 1 ∧ fx a b ≤ F0 := by
  have a1 := le_one_l h; have b1 := le_one_r h
  have hd : 0 < 1 + a := by linarith
  constructor
  · unfold fx; rw [div_le_iff₀ hd]
    have := mul_nonneg ha (sub_nonneg.2 b1); have e : a * a + b * b = 1 := by linarith
    have := mul_nonneg hb (sub_nonneg.2 b1); have := mul_nonneg (sub_nonneg.2 a1) (sub_nonneg.2 b1)
    linarith
  · rcases hb.lt_or_eq with q | q
    · have h1 := err_bound ha hb h
      have h2 : fx a b * b = (1 - a) * a := by
        unfold fx; rw [div_mul_eq_mul_div, div_eq_iff hd.ne']
        have : b ^ 2 = (1 - a) * (1 + a) := by linarith
        have e : a * b * b = a * b ^ 2 := by ring
        rw [e, this]; ring
      exact le_of_mul_le_mul_right (by linarith) q
    · unfold fx F0; rw [← q]; norm_num

theorem trig_data {c s : ℝ} (c0 : 0 < c) (s0 : 0 < s) (h : c ^ 2 + s ^ 2 = 1) :
    ∃ v, c = 2 * v / (1 + v ^ 2) ∧ s = (1 - v ^ 2) / (1 + v ^ 2) ∧ 0 < v ∧ v < 1 ∧ c + s - 1 = c - c * v := by
  obtain ⟨v, v0, v1, hc, hs⟩ := half' c0.le s0.le h
  obtain ⟨k1, k2, -⟩ := hv_a hc hs
  refine ⟨v, hc, hs, ?_, ?_, by linarith⟩
  · rcases v0.lt_or_eq with g | g
    · exact g
    · rw [← g, zero_mul] at k1; linarith
  · rcases v1.lt_or_eq with g | g
    · exact g
    · rw [g] at hs; norm_num at hs; linarith

/-- the case "one square above, one below" for actual layouts -/
theorem one_of (L : Layout) (hL : L.Disjoint) {A P B D E : Fin 5} (hAB : A ≠ B) (hAE : A ≠ E) (hAD : A ≠ D) (hPB : P ≠ B) (hPE : P ≠ E) (hPD : P ≠ D) (hDB : D ≠ B) (hBE : B ≠ E) (hDE : D ≠ E)
    (h1 : L.Sched false A P) (h2 : L.Sched false P B) (h3 : L.Sched false D E) (h4 : L.Sched true A D) (h5 : L.Sched true B E)
    (n1 : ¬ L.Sched false A D) (n2 : ¬ L.Sched false D A)
    (tot : 2 < L.s A + L.s B + L.s P + L.s D + L.s E)
    (hA : L.c P * (L.pos true P + L.s P * L.c P) + L.n P * (L.s A - L.pos false P) ≤ L.c P * (L.pos true A + F0 * L.s A))
    (hU : L.c P * (L.pos true P + L.s P * L.c P) + L.n P * (L.s A - L.pos false P) ≤ L.c P * (L.pos true A + fx (L.n A) (L.c A) * L.s A))
    (hB : L.c P * L.s B + L.n P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.c P * (L.pos true P + L.s P * L.n P))
    (up : L.Sched true P D ∨ (L.Sched false D P ∧ L.pos true P + L.s P * L.c P ≤ L.pos true D + F0 * L.s D))
    (hE : L.Sched true P E ∨
      (L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P)) : False := by
  have G := geo L hL
  obtain ⟨a1, a2, a3, c0, s0⟩ := basics L G hPE hDB h1 h2 tot hDE
  obtain ⟨v, hc, hs, v0, v1, q⟩ := trig_data c0 s0 (L.unit P)
  obtain ⟨T, hT⟩ : ∃ T, T = L.n P / L.c P := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R, R = L.c P / L.n P := ⟨_, rfl⟩
  have cT : L.c P * T = L.n P := by rw [hT]; field_simp
  have sR : L.n P * R = L.c P := by rw [hR]; field_simp
  have TR : T * R = 1 := by rw [hT, hR]; field_simp
  have C := (columns L hL hAE hAD hPE hPD hDB hBE hDE h1 h2 h3 h4 n1 n2 tot hU up (T * (L.s A - L.pos false P)) (by rw [← mul_assoc, cT])).1
  have UD := one_le_add (L.c_nonneg D) (L.n_nonneg D) (L.unit D)
  have U2 : L.c D + L.n D ≤ 141422/100000 := by have := L.u_le D; unfold u at this; linarith
  have yD := L.high true D; have xE := L.high false E; have xD := L.low false D
  have h4' := h4; have h3' := h3
  unfold Sched u at h3' h4'
  have l3 := G.l3 D E hDE
  have ph : 100/283 * ((L.c D + L.n D - 1) * (L.c D + L.n D - 1)) ≤ L.phi D := by
    unfold phi u
    rw [le_div_iff₀ (by linarith)]
    have := mul_le_mul_of_nonneg_left (show 2 * (L.c D + L.n D) ≤ 283/100 by linarith) (mul_self_nonneg (L.c D + L.n D - 1))
    linarith
  have ph' := mul_le_mul_of_nonneg_left ph (L.s_pos D).le
  have phE := mul_nonneg (L.s_pos E).le (L.phi_nonneg E)
  have O : One (L.s P) (L.c P) (L.n P) (L.s A) (L.s B) (L.s D) (L.s E) (L.pos false P) (L.pos true P) (L.c D + L.n D - 1) T v := by
    refine ⟨L.s_pos P, L.s_pos A, L.s_pos B, L.s_pos D, L.s_pos E, L.low false P, L.low true P, hc, hs, v0, v1, cT, by linarith, by linarith,
      by rw [← q]; exact a1, by rw [← q]; exact a2, ?_, ?_, by linarith, by linarith, G.pair P B hPB, G.pair P D hPD, G.pair P E hPE, G.pair A B hAB, G.pair A D hAD,
      G.pair A E hAE, G.pair B E hBE, by linarith⟩
    · refine le_of_mul_le_mul_left ?_ c0
      have : L.c P * (T * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P))) = L.n P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) := by rw [← mul_assoc, cT]
      linarith
    · have : L.c P * (T * (L.s A - L.pos false P)) = L.n P * (L.s A - L.pos false P) := by rw [← mul_assoc, cT]
      have k := le_of_mul_le_mul_left (show L.c P * (L.pos true P + L.s P * L.c P + T * (L.s A - L.pos false P)) ≤ L.c P * (L.pos true A + F0 * L.s A) by linarith) c0
      linarith
  have trivialE : 0 ≤ L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P) := by
    by_contra g; rw [not_le] at g
    have := G.pair D B hDB; linarith
  have useO : L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P → False := by
    intro h
    refine O.noO TR ?_ (by linarith)
    refine le_of_mul_le_mul_left ?_ s0
    have : L.n P * (R * (L.s E + L.pos false P + L.s P * (L.c P + L.n P) - 1)) = L.c P * (L.s E + L.pos false P + L.s P * (L.c P + L.n P) - 1) := by rw [← mul_assoc, sR]
    linarith
  rcases hE with hE | hE
  · rcases le_or_gt (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) 0 with g | g
    · exact O.noY (by linarith)
    · rcases top_of L hL P E hPE hE g with ⟨-, -, h⟩ | ⟨h, -, -⟩
      · exact useO (by linarith)
      · refine O.noF TR ?_
        refine le_of_mul_le_mul_left ?_ s0
        have : L.n P * (R * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P))) = L.c P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) := by rw [← mul_assoc, sR]
        have := mul_le_mul_of_nonneg_left h3' s0.le
        have := mul_nonneg s0.le xD
        linarith
  · exact useO hE

/-- D pushed across, E beyond the edge or above P's box; raw form -/
theorem far_raw {p c s a b d e x y H g : ℝ} (hp : 0 < p) (hd : 0 < d) (hx : 0 ≤ x) (c0 : 0 < c) (s0 : 0 < s) (P1 : c ^ 2 + s ^ 2 = 1)
    (H0 : 0 ≤ H) (g0 : 0 ≤ g) (g1 : g ≤ H) (g2 : g ≤ F0)
    (al : a - x ≤ p * (c + s - 1)) (be : b - 1 + x + p * (c + s) ≤ p * (c + s - 1))
    (A : s * a + c * (a - x) ≤ s * (y + p * c)) (B : c * b + s * (b - 1 + x + p * (c + s)) ≤ c * (y + p * s))
    (D : c * (x + p * c) + s * (d - 1 + y + p * (c + s)) ≤ c * (1 - e - d + g * d)) (D0 : 0 < d - 1 + y + p * (c + s))
    (E : e - 1 + y + p * (c + s) ≤ 0 ∨ s * (e + y + p * s) + c * (e + x + p * (c + s) - 1) ≤ s)
    (l : d + d * (100/283 * (H * H)) + e ≤ 1) (bd : b + d ≤ 1) (tot : 2 < a + b + p + d + e) : False := by
  obtain ⟨v, hc, hs, v0, v1, q⟩ := trig_data c0 s0 P1
  have cT : c * (s / c) = s := by field_simp
  have sR : s * (c / s) = c := by field_simp
  have TR : s / c * (c / s) = 1 := by field_simp
  rw [q] at al be
  have D' : x + p * c + s / c * (d + y + p * (c + s) - 1) + e + (1 - g) * d ≤ 1 := by
    refine le_of_mul_le_mul_left ?_ c0
    have : c * (s / c * (d + y + p * (c + s) - 1)) = s * (d + y + p * (c + s) - 1) := by rw [← mul_assoc, cT]
    linarith
  refine down_FO hp hd hx hc hs v0 v1 cT TR H0 g0 g1 g2 al be ?_ ?_ D' (by linarith) ?_ l bd tot
  · refine le_of_mul_le_mul_left ?_ s0
    have : s * (c / s * (a - x)) = c * (a - x) := by rw [← mul_assoc, sR]
    linarith
  · refine le_of_mul_le_mul_left ?_ c0
    have : c * (s / c * (b - 1 + x + p * (c + s))) = s * (b - 1 + x + p * (c + s)) := by rw [← mul_assoc, cT]
    linarith
  · refine le_of_mul_le_mul_left ?_ s0
    have h : s * (c / s * (e + x + p * (c + s) - 1)) = c * (e + x + p * (c + s) - 1) := by rw [← mul_assoc, sR]
    rcases E with E | E
    · -- the box condition is stronger, because e + x + p c ≤ 1
      have t : 0 ≤ s / c * (d + y + p * (c + s) - 1) := mul_nonneg (div_pos s0 c0).le (by linarith)
      have g3 : 0 ≤ (1 - g) * d := mul_nonneg (by unfold F0 at g2; linarith) hd.le
      have := mul_le_mul_of_nonneg_left (show e + x + p * (c + s) - 1 ≤ p * s by linarith) c0.le
      have := mul_le_mul_of_nonneg_left E s0.le
      linarith
    · linarith

/-- both outer squares below, for actual layouts -/
theorem two_of (L : Layout) (hL : L.Disjoint) {A P B D E : Fin 5} (hAE : A ≠ E) (hAD : A ≠ D) (hPA : P ≠ A) (hPB : P ≠ B) (hPE : P ≠ E) (hPD : P ≠ D) (hDB : D ≠ B) (hBE : B ≠ E) (hDE : D ≠ E)
    (h1 : L.Sched false A P) (h2 : L.Sched false P B) (h3 : L.Sched false D E)
    (tot : 2 < L.s A + L.s B + L.s P + L.s D + L.s E)
    (hA : L.n P * L.s A + L.c P * (L.s A - L.pos false P) ≤ L.n P * (L.pos true P + L.s P * L.c P))
    (hB : L.c P * L.s B + L.n P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.c P * (L.pos true P + L.s P * L.n P))
    (hD : L.Sched true P D)
    (hE : L.Sched true P E ∨
      (L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P)) : False := by
  have G := geo L hL
  obtain ⟨a1, a2, a3, c0, s0⟩ := basics L G hPE hDB h1 h2 tot hDE
  have xE := L.high false E; have xD := L.low false D
  have xP := L.low false P; have xP' := L.high false P
  have h3' := h3
  unfold Sched u at h3'
  have len : ∀ i j : Fin 5, i ≠ j → L.s i + L.s i * (100/283 * ((L.c i + L.n i - 1) * (L.c i + L.n i - 1))) + L.s j ≤ 1 := by
    intro i j hij
    have U1 := one_le_add (L.c_nonneg i) (L.n_nonneg i) (L.unit i)
    have U2 : L.c i + L.n i ≤ 141422/100000 := by have := L.u_le i; unfold u at this; linarith
    have ph : 100/283 * ((L.c i + L.n i - 1) * (L.c i + L.n i - 1)) ≤ L.phi i := by
      unfold phi u
      rw [le_div_iff₀ (by linarith)]
      have := mul_le_mul_of_nonneg_left (show 2 * (L.c i + L.n i) ≤ 283/100 by linarith) (mul_self_nonneg (L.c i + L.n i - 1))
      linarith
    have := mul_le_mul_of_nonneg_left ph (L.s_pos i).le
    have := mul_nonneg (L.s_pos j).le (L.phi_nonneg j)
    have := G.l3 i j hij
    linarith
  have P1 := L.unit P
  have p0 := L.s_pos P
  have UD := one_le_add (L.c_nonneg D) (L.n_nonneg D) (L.unit D)
  have UE := one_le_add (L.c_nonneg E) (L.n_nonneg E) (L.unit E)
  have A' : (L.c P + L.n P) * L.s A ≤ L.n P * L.pos true P + L.c P * L.pos false P + L.s P * (L.n P * L.c P) := by linarith
  have B' : (L.c P + L.n P) * L.s B ≤ L.n P * (1 - L.pos false P) + L.c P * L.pos true P - L.s P * L.n P ^ 2 := by linarith
  -- D: above P's box, beyond the upper left edge, or pushed across
  have dD : L.s D - 1 + L.pos true P + L.s P * (L.c P + L.n P) ≤ 0 ∨
      ((L.c P + L.n P) * L.s D ≤ L.c P * (1 - L.pos true P) + L.n P * L.pos false P - L.s P * L.c P ^ 2) ∨
      (0 < L.s D - 1 + L.pos true P + L.s P * (L.c P + L.n P) ∧
        L.c P * (L.pos false P + L.s P * L.c P) + L.n P * (L.s D - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤ L.c P * (1 - L.s E - L.s D + fx (L.n D) (L.c D) * L.s D)) := by
    rcases le_or_gt (L.s D - 1 + L.pos true P + L.s P * (L.c P + L.n P)) 0 with g | g
    · exact .inl g
    · rcases top_of L hL P D hPD hD g with ⟨-, h, -⟩ | ⟨-, -, h⟩
      · right; right; refine ⟨g, ?_⟩
        have := mul_le_mul_of_nonneg_left (show L.pos false D ≤ 1 - L.s E - L.s D by linarith) c0.le
        linarith
      · right; left; linarith
  have dE : L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P) ≤ 0 ∨
      (L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P) ∨
      (0 < L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P) ∧
        L.n P * (1 - L.pos false P - L.s P * L.c P) + L.c P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤ L.n P * (1 - L.s D - L.s E + fx (L.c E) (L.n E) * L.s E)) := by
    rcases hE with hE | hE
    · rcases le_or_gt (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) 0 with g | g
      · exact .inl g
      · rcases top_of L hL P E hPE hE g with ⟨-, -, h⟩ | ⟨-, h, -⟩
        · right; left; linarith
        · right; right; refine ⟨g, ?_⟩
          have := mul_le_mul_of_nonneg_left (show L.s D + L.s E ≤ L.pos false E + L.s E * (L.c E + L.n E) by linarith) s0.le
          linarith
    · exact .inr (.inl hE)
  have ad := G.pair A D hAD; have be := G.pair B E hBE; have de := G.pair D E hDE; have ae := G.pair A E hAE; have bd := G.pair D B hDB
  have fD := fx_le (L.n_nonneg D) (L.c_nonneg D) (by linarith [L.unit D]); have fD0 := fx_nonneg (L.n_nonneg D) (L.c_nonneg D)
  have fE := fx_le (L.c_nonneg E) (L.n_nonneg E) (L.unit E); have fE0 := fx_nonneg (L.c_nonneg E) (L.n_nonneg E)
  have tot' : 2 < L.s A + L.s B + L.s P + L.s D + L.s E := tot
  have EO : L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P →
      (L.c P + L.n P) * L.s E ≤ L.n P * (1 - L.pos true P) + L.c P * (1 - L.pos false P) - L.s P * (1 + L.n P * L.c P) := by
    intro h
    have : L.s P * (L.c P ^ 2 + L.n P ^ 2) = L.s P := by rw [P1, mul_one]
    linarith
  -- the far cases
  have farD := fun (g : 0 < L.s D - 1 + L.pos true P + L.s P * (L.c P + L.n P)) (h : L.c P * (L.pos false P + L.s P * L.c P) + L.n P * (L.s D - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤ L.c P * (1 - L.s E - L.s D + fx (L.n D) (L.c D) * L.s D))
      (k : L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P) ≤ 0 ∨ L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E + L.pos false P + L.s P * (L.c P + L.n P) - 1) ≤ L.n P) =>
    far_raw (H := L.c D + L.n D - 1) p0 (L.s_pos D) xP c0 s0 P1 (by linarith) fD0 (by linarith [fD.1]) fD.2 a1 a2 hA hB h g k (len D E hDE) (by linarith) tot
  have farE := fun (g : 0 < L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) (h : L.n P * (1 - L.pos false P - L.s P * L.c P) + L.c P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤ L.n P * (1 - L.s D - L.s E + fx (L.c E) (L.n E) * L.s E))
      (k : L.s D - 1 + L.pos true P + L.s P * (L.n P + L.c P) ≤ 0 ∨ L.c P * (L.s D + L.pos true P + L.s P * L.c P) + L.n P * (L.s D + (1 - L.pos false P - L.s P * (L.c P + L.n P)) + L.s P * (L.n P + L.c P) - 1) ≤ L.c P) =>
    far_raw (p := L.s P) (c := L.n P) (s := L.c P) (a := L.s B) (b := L.s A) (d := L.s E) (e := L.s D) (x := 1 - L.pos false P - L.s P * (L.c P + L.n P)) (y := L.pos true P)
      (H := L.c E + L.n E - 1) (g := fx (L.c E) (L.n E)) p0 (L.s_pos E) (by linarith) s0 c0 (by linarith) (by linarith) fE0 fE.1 fE.2 (by linarith) (by linarith) (by linarith) (by linarith)
      (by linarith) (by linarith) k (len E D hDE.symm) (by linarith) (by linarith)
  rcases dD with d1 | d1 | ⟨d0, d1⟩ <;> rcases dE with e1 | e1 | ⟨e0, e1⟩
  · exact down_YY p0 c0 s0 P1 A' B' (by linarith) (by linarith) ad be de tot
  · exact down_YO p0 c0 s0 P1 A' B' (by linarith) (EO e1) ae be de tot
  · exact farE e0 e1 (.inl (by linarith))
  · -- mirror image of YO
    refine down_YO (p := L.s P) (c := L.n P) (s := L.c P) (a := L.s B) (b := L.s A) (d := L.s E) (e := L.s D) (x := 1 - L.pos false P - L.s P * (L.c P + L.n P)) (y := L.pos true P)
      p0 s0 c0 (by linarith) ?_ ?_ (by linarith) ?_ (by linarith) ad (by linarith) (by linarith)
    · linarith
    · linarith
    · have : L.s P * (L.c P ^ 2 + L.n P ^ 2) = L.s P := by rw [P1, mul_one]
      linarith
  · exact down_OO p0 c0 s0 P1 A' B' d1 (EO e1) tot
  · exact farE e0 e1 (.inr (by linarith))
  · exact farD d0 d1 (.inl e1)
  · exact farD d0 d1 (.inr (by linarith))
  · have gD := mul_le_mul_of_nonneg_right fD.2 (L.s_pos D).le
    have gE := mul_le_mul_of_nonneg_right fE.2 (L.s_pos E).le
    have T0 : 0 < L.n P / L.c P := div_pos s0 c0
    have R0 : 0 < L.c P / L.n P := div_pos c0 s0
    refine down_FF (T := L.n P / L.c P) (R := L.c P / L.n P) p0 c0 s0 P1 (L.s_pos D) (L.s_pos E) T0 R0 a1 a2 (y := L.pos true P) ?_ (by linarith) ?_ e0
      (G.pair P A hPA) (G.pair P B hPB) (G.pair P D hPD) (G.pair P E hPE) tot
    · refine le_of_mul_le_mul_left ?_ c0
      have : L.c P * (L.n P / L.c P * (L.s D + L.pos true P + L.s P * (L.c P + L.n P) - 1)) = L.n P * (L.s D + L.pos true P + L.s P * (L.c P + L.n P) - 1) := by field_simp
      have := mul_le_mul_of_nonneg_left gD c0.le
      linarith
    · refine le_of_mul_le_mul_left ?_ s0
      have : L.n P * (L.c P / L.n P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P))) = L.c P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) := by field_simp
      have := mul_le_mul_of_nonneg_left gE s0.le
      linarith

/-- E is a right neighbour of P below P's right vertex, B lies below E: impossible -/
theorem stack {p c s a b d e y β : ℝ} (hp : 0 < p) (c0 : 0 < c) (s0 : 0 < s) (P1 : c ^ 2 + s ^ 2 = 1) (he : 0 < e) (hβ : 0 ≤ β)
    (h : c * (b + (1 - F0) * e) + s * β ≤ c * (y + p * s)) (pd' : y + p + d ≤ 1) (ae : a + e + p * (2 - (c + s)) ≤ 1) (ab : a + b + p * (2 - (c + s)) ≤ 1)
    (pa : p + a ≤ 1) (pd : p + d ≤ 1) (tot : 2 < a + b + p + d + e) : False := by
  have hF : F0 = 3003/10000 := rfl
  have h1 : b + (1 - F0) * e ≤ y + p * s := le_of_mul_le_mul_left (by have := mul_nonneg s0.le hβ; linarith) c0
  rw [hF] at h1
  have h2 : c + 2 * s ≤ 2237/1000 := by nlinarith only [P1, sq_nonneg (2 * c - s), c0, s0]
  have := mul_le_mul_of_nonneg_left h2 hp.le
  linarith

/-- **N30.** -/
theorem n30_of (L : Layout) (hL : L.Disjoint) {A P B D E : Fin 5} (hAP : A ≠ P) (hAB : A ≠ B) (hAD : A ≠ D) (hAE : A ≠ E) (hPB : P ≠ B) (hPD : P ≠ D) (hPE : P ≠ E)
    (hBD : B ≠ D) (hBE : B ≠ E) (hDE : D ≠ E) (h1 : L.Sched false A P) (h2 : L.Sched false P B) (h3 : L.Sched false D E)
    (h4 : L.Sched true A D) (h5 : L.Sched true B E) (h6 : L.Sched true P D) :
    L.s A + L.s B + L.s P + L.s D + L.s E ≤ 2 := by
  by_contra tot
  rw [not_le] at tot
  have G := geo L hL
  have hM := refl_dis L hL true false
  have M1 : ∀ i j, L.Sched false i j → (L.refl true false).Sched false j i := refl_x_sched L
  have My : ∀ i j, L.Sched true i j → (L.refl true false).Sched true i j := fun i j h => (refl_x_schedy L i j).2 h
  have Ms : ∀ i, (L.refl true false).s i = L.s i := fun i => (refl_x L i).1
  obtain ⟨a1, a2, a3, c0, s0⟩ := basics L G hPE hBD.symm h1 h2 tot hDE
  have de := G.pair D E hDE; have bd := G.pair B D hBD
  have al0 : 0 < L.s A - L.pos false P := by linarith
  have be0 : 0 < L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P) := by linarith
  -- A and D, B and E cannot be scheduled on x
  have n1 : ¬ L.Sched false A D := fun h => by
    have := n29_of L hL (A := A) (P := P) (Q := D) (R := B) (S := E) hPD hPB hPE hBD.symm hDE hBE h1 h2 h h3 h6 h5; linarith
  have n2 : ¬ L.Sched false D A := fun h => by
    have := s4 G (a := D) (p := A) (q := P) (r := B) (e := E) hAE hPE h h1 h2; linarith
  have n3 : ¬ L.Sched false B E := fun h => by
    have := s4 G (a := A) (p := P) (q := B) (r := E) (e := D) hPD hBD h1 h2 h; linarith
  -- the relation of P and E
  have rel : (L.Sched true P E) ∨ (L.Sched false P E ∧ L.pos true P + L.s P * L.n P ≤ L.pos true E + F0 * L.s E ∧
      L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P) := by
    rcases G.lemmaP P E hPE with h | h | h | h
    · right
      rcases le_or_gt (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) 0 with g | g
      · exfalso; linarith
      · rcases right_of L hL P E hPE h g with ⟨k, -, k'⟩ | ⟨k, -, -⟩
        · refine ⟨h, ?_, k'⟩
          have := mul_pos c0 g
          exact le_of_mul_le_mul_left (show L.n P * _ ≤ L.n P * (L.pos true E + F0 * L.s E) by linarith) s0
        · exfalso
          have yB := L.low true B; have yD := L.high true D; have xA := L.low false A; have xE := L.high false E
          have h1' := h1; have h2' := h2; have h5' := h5; have h6' := h6; have h' := h; have xB := L.high false B
          unfold Sched u at h1' h2' h5' h6' h'
          refine stack (a := L.s A) (b := L.s B) (d := L.s D) (e := L.s E) (y := L.pos true P) (L.s_pos P) c0 s0 (L.unit P) (L.s_pos E) g.le ?_ (by linarith) (by linarith) (by linarith)
            (G.pair P A hAP.symm) (G.pair P D hPD) (by linarith)
          have := mul_le_mul_of_nonneg_left (show L.s B + L.s E ≤ L.pos true E + L.s E * (L.c E + L.n E) by linarith) c0.le
          linarith
    · exfalso; have := s4 G (a := D) (p := E) (q := P) (r := B) (e := A) hAE.symm hAP.symm h3 h h2; linarith
    · exact .inl h
    · exfalso; have := s4 G (a := B) (p := E) (q := P) (r := D) (e := A) hAE.symm hAP.symm h5 h h6; linarith
  have n4 : ¬ L.Sched false E B := fun h => by
    rcases rel with r | ⟨r, -, -⟩
    · have := n29_of (L.refl true false) hM (A := B) (P := P) (Q := E) (R := A) (S := D) hPE hAP.symm hPD hAE.symm hDE.symm hAD
        (M1 _ _ h2) (M1 _ _ h1) (M1 _ _ h) (M1 _ _ h3) (My _ _ r) (My _ _ h4)
      simp only [Ms] at this; linarith
    · have := s4 G (a := A) (p := P) (q := E) (r := B) (e := D) hPD hDE.symm h1 r h; linarith
  have m3 : ¬ (L.refl true false).Sched false B E := fun h => n4 (refl_x_sched' L E B h)
  have m4 : ¬ (L.refl true false).Sched false E B := fun h => n3 (refl_x_sched' L B E h)
  have hE : L.Sched true P E ∨
      (L.n P * (L.s E + L.pos true P + L.s P * L.n P) + L.c P * (L.s E - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P) := rel.imp id (fun h => h.2.2)
  obtain ⟨p1, p2, p3, p4, p5⟩ := refl_x L P
  obtain ⟨b1, b2, b3, b4, b5⟩ := refl_x L B
  obtain ⟨-, e2, e3, e4, e5⟩ := refl_x L E
  have upM : (L.refl true false).Sched true P E ∨ ((L.refl true false).Sched false E P ∧
      (L.refl true false).pos true P + (L.refl true false).s P * (L.refl true false).c P ≤ (L.refl true false).pos true E + F0 * (L.refl true false).s E) := by
    refine rel.imp (My _ _) (fun h => ⟨M1 _ _ h.1, ?_⟩)
    rw [p5, p1, p2, e5, Ms]; exact h.2.1
  have totM : 2 < (L.refl true false).s B + (L.refl true false).s A + (L.refl true false).s P + (L.refl true false).s E + (L.refl true false).s D := by
    simp only [Ms]; linarith
  have flip : ∀ t, t - (1 - L.pos false P - L.s P * (L.c P + L.n P)) = t - 1 + L.pos false P + L.s P * (L.c P + L.n P) := fun t => by ring
  have flip' : ∀ t, t - 1 + (1 - L.pos false P - L.s P * (L.c P + L.n P)) + L.s P * (L.n P + L.c P) = t - L.pos false P := fun t => by ring
  rcases left_of L hL P A hAP.symm h1 al0 with ⟨A1, A2⟩ | A1 <;> rcases right_of L hL P B hPB h2 be0 with ⟨B1, B2, -⟩ | ⟨-, -, B1⟩
  · -- the wedge
    have cT : L.c P * (L.n P / L.c P * (L.s A - L.pos false P)) = L.n P * (L.s A - L.pos false P) := by field_simp
    have sT : L.n P * (L.c P / L.n P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P))) = L.c P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) := by field_simp
    have C1 := (columns L hL hAE hAD hPE hPD hBD.symm hBE hDE h1 h2 h3 h4 n1 n2 tot A2 (.inl h6) _ cT).2
    have C2 := (columns (L.refl true false) hM (A := B) (P := P) (B := A) (D := E) (E := D) hBD hBE hPD hPE hAE.symm hAD hDE.symm
      (M1 _ _ h2) (M1 _ _ h1) (M1 _ _ h3) (My _ _ h5) m3 m4 totM
      (by rw [p1, p2, p3, p4, p5, b1, b2, b3, b5, flip]; linarith) upM _ (by rw [p2, p3, p4, b1, flip]; exact sT)).2
    simp only [Ms] at C2
    rw [p2, p3, p4, flip'] at C2
    exact wedge (L.s_pos P) c0 s0 (by linarith) al0.le be0.le a1 a2 cT sT C1 (by linarith) tot
  · exact one_of L hL hAB hAE hAD hPB hPE hPD hBD.symm hBE hDE h1 h2 h3 h4 h5 n1 n2 tot A1 A2 B1 (.inl h6) hE
  · refine one_of (L.refl true false) hM (A := B) (P := P) (B := A) (D := E) (E := D) hAB.symm hBD hBE hAP.symm hPD hPE hAE.symm hAD hDE.symm
      (M1 _ _ h2) (M1 _ _ h1) (M1 _ _ h3) (My _ _ h5) (My _ _ h4) m3 m4 totM ?_ ?_ ?_ upM (.inl (My _ _ h6))
    · rw [p1, p2, p3, p4, p5, b1, b5, flip]; linarith
    · rw [p1, p2, p3, p4, p5, b1, b2, b3, b5, flip]; linarith
    · rw [p1, p2, p3, p4, p5, Ms, flip']; exact A1
  · exact two_of L hL hAE hAD hAP.symm hPB hPE hPD hBD.symm hBE hDE h1 h2 h3 tot A1 B1 h6 hE

/-- **f(5) ≤ 2.** Five squares in the unit square, any two of them separated by a line, have total side at most 2. No hypothesis is left. -/
theorem f5 (L : Layout) (hL : L.Disjoint) : L.total ≤ 2 :=
  f5_le_two_of_n30 (fun M hM h => by
    obtain ⟨e1, e2, e3, e4, e5, e6⟩ := h
    have := n30_of M hM (A := 0) (P := 1) (B := 2) (D := 3) (E := 4) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
      e1 e2 e3 e4 e5 e6
    unfold total; linarith) L hL

#print axioms f5
end Layout
end F5
