/- The last position in the column inequality: D's lowest vertex lies to the right of P's top vertex.
Hand elimination down to two half-angles; the resulting polynomial inequalities are in `Poly30`. -/
import F5.Away
import F5.Poly30
namespace F5
namespace Layout

section
variable {v w c s C S : ℝ} (hc : c = 2 * v / (1 + v ^ 2)) (hs : s = (1 - v ^ 2) / (1 + v ^ 2))
  (hC : C = 2 * w / (1 + w ^ 2)) (hS : S = (1 - w ^ 2) / (1 + w ^ 2))
include hc hs hC hS

theorem l_I (v0 : 1/5 ≤ v) (v1 : v ≤ 1) (w0 : 0 ≤ w) (w1 : w ≤ 7/25) :
    S * (1 - S - 3/20 * (C + S - 1)) * (w * (C + S) + S - C) ≤ (w * (C + S) - S * (1 - S - 3/20 * (C + S - 1))) * (v * (C * c + S * s)) := by
  have p := mul_nonneg w0 (p30_I v w v0 v1 w0 w1)
  have hd : 0 < (1 + v ^ 2) * (1 + w ^ 2) ^ 4 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ p
  subst hc hs hC hS; field_simp; ring

theorem l_E (v0 : 0 ≤ v) (v1 : v ≤ 1) (w0 : 1/10 ≤ w) (w1 : w ≤ 1) (h : v ≤ 1/5 ∨ 7/25 ≤ w) :
    w * (C + S) * (c * S) - w * (C + S) * (s * ((C + S - 1) * (23/20))) + (s - c) * (S * (1 - S - 3/20 * (C + S - 1)))
      ≤ (w * (C + S) - S * (1 - S - 3/20 * (C + S - 1))) * v := by
  have hd : 0 < (1 + v ^ 2) * (1 + w ^ 2) ^ 4 := by positivity
  have p : 0 ≤ w * _ := mul_nonneg (by linarith) (show 0 ≤ _ from by
    rcases le_total w (7/25) with g | g
    · rcases h with h | h
      · exact p30_Ea v w v0 h w0 g
      · exact p30_Eb v w v0 v1 h w1
    · exact p30_Eb v w v0 v1 g w1)
  apply sub_nonneg.1
  refine lift hd ?_ p
  subst hc hs hC hS; field_simp; ring

theorem l_H1 (v0 : 0 ≤ v) (v1 : v ≤ 1) (w0 : 0 ≤ w) (w1 : w ≤ 4143/10000) :
    S * C * (w * (C + S) + S - C) ≤ (C + S - S * C) * (S * s * (1 + v) / 2 + C * c * v) := by
  have p := p30_H1 v w v0 v1 w0 w1
  have hd : 0 < (1 + v ^ 2) * (1 + w ^ 2) ^ 4 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ p
  subst hc hs hC hS; field_simp; ring

theorem l_H2 (v0 : 0 ≤ v) (v1 : v ≤ 1) (w0 : 4142/10000 ≤ w) (w1 : w ≤ 1) :
    S * C * (w * (C + S)) ≤ (C + S - S * C) * (S * s * (1 + v) / 2 + C * c * v + (C - S) * (1 - c - s * (1 - v) / 2)) := by
  have p := p30_H2 v w v0 v1 (by linarith) w1
  have hd : 0 < (1 + v ^ 2) * (1 + w ^ 2) ^ 4 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ p
  subst hc hs hC hS; field_simp; ring
end

/-- eliminate d: two linear relations in p, δ against the two coefficient conditions -/
theorem elim {k g G A B p δ d : ℝ} (hk : 0 < k) (hkg : 0 < k - g) (hp : 0 < p) (hδ : 0 ≤ δ) (hG : 0 ≤ G)
    (h1 : k * (p * A + B * δ) < G * d) (h2 : d * (k - g) ≤ k * (p + δ)) (hA : G ≤ (k - g) * A) (hB : G ≤ (k - g) * B) : False := by
  have a1 := mul_lt_mul_of_pos_right h1 hkg
  have a2 := mul_le_mul_of_nonneg_left h2 hG
  have a3 : k * ((p * A + B * δ) * (k - g)) < k * (G * (p + δ)) := by linarith
  have a4 := lt_of_mul_lt_mul_left a3 hk.le
  have a5 := mul_le_mul_of_nonneg_right hA hp.le
  have a6 := mul_le_mul_of_nonneg_right hB hδ
  linarith

/-- the constant κ in the column inequality -/
noncomputable def κ : ℝ := 3/20

theorem last_full {v w c s C S p d z δ : ℝ} (hc : c = 2 * v / (1 + v ^ 2)) (hs : s = (1 - v ^ 2) / (1 + v ^ 2))
    (hC : C = 2 * w / (1 + w ^ 2)) (hS : S = (1 - w ^ 2) / (1 + w ^ 2)) (v0 : 0 ≤ v) (v1 : v ≤ 1) (w0 : 0 ≤ w) (w1 : w ≤ 1)
    (hp : 0 < p) (hd : 0 < d) (hδ : 0 ≤ δ)
    (I : S * (p * (s * v) - z) + C * (z + p * (c * v) + 2 * δ) < S * ((1 - S) * d - κ * (d * (C + S - 1))))
    (E : p * v + z * (c - s) + s * (d * (C + S - 1) + κ * (d * (C + S - 1))) + 2 * c * δ < c * S * d)
    (D : d ≤ z + p + δ)
    (A : κ * (d * (C + S - 1)) ≤ (1 - S) * d → w * (C + S) * z ≤ S * ((1 - S) * d - κ * (d * (C + S - 1))))
    (B : (1 - S) * d < κ * (d * (C + S - 1)) → z < 0) (A1 : z ≤ d * (C + S - 1)) : False := by
  obtain ⟨k1, k2, k3⟩ := hv_a hc hs
  obtain ⟨c1, c2, c3⟩ := hv_a hC hS
  have cc0 : 0 ≤ c := by rw [hc]; positivity
  have s0 : 0 ≤ s := by rw [hs]; exact div_nonneg (by nlinarith) (by positivity)
  have C0 : 0 ≤ C := by rw [hC]; positivity
  have S0 : 0 ≤ S := by rw [hS]; exact div_nonneg (by nlinarith) (by positivity)
  have C1 : C ≤ 1 := le_one_l c3
  have S1 : S ≤ 1 := le_one_r c3
  have s1 : s ≤ 1 := le_one_r k3
  have UC := one_le_add C0 S0 c3
  have cv : v ≤ c := by
    have := mul_nonneg v0 s0
    have : c = v + v * s := by rw [k1]; ring
    linarith
  have sv := mul_nonneg hp.le (mul_nonneg s0 v0)
  have ccv := mul_nonneg hp.le (mul_nonneg cc0 v0)
  unfold κ at *
  rcases le_or_gt (3/20 * (C + S - 1)) (1 - S) with g | g
  swap
  · have gd := mul_lt_mul_of_pos_right g hd
    have z0 := B (by linarith)
    have SC : C ≤ S := by nlinarith only [c3, g, C1, C0, S1]
    have r1 := mul_nonneg (sub_nonneg.2 SC) (neg_nonneg.2 z0.le)
    have r2 := mul_nonneg S0 sv
    have r3 := mul_nonneg C0 (show 0 ≤ p * (c * v) + 2 * δ by linarith)
    have r4 := mul_nonneg S0 (sub_nonneg.2 gd.le)
    linarith
  · have gd := mul_le_mul_of_nonneg_right g hd.le
    have A' := A (by linarith)
    have w10 : 1/10 ≤ w := by
      by_contra h; rw [not_le] at h
      -- 1 - S = w C and C + S - 1 = C (1 - w)
      have e : C + S - 1 = C * (1 - w) := by linarith
      rw [e, c2] at g
      have Cp : 0 < C := by
        rcases C0.lt_or_eq with q | q
        · exact q
        · exfalso
          have : S = 1 := by rw [← q] at c2; linarith
          rw [← q, this] at I A1; linarith
      have := le_of_mul_le_mul_left (show C * (3/20 * (1 - w)) ≤ C * w by linarith) Cp
      linarith
    have kk : 0 < w * (C + S) := mul_pos (by linarith) (by linarith)
    have hG0 : 0 ≤ S * (1 - S - 3/20 * (C + S - 1)) := mul_nonneg S0 (by linarith)
    have hkg : 0 < w * (C + S) - S * (1 - S - 3/20 * (C + S - 1)) := by
      have r1 := mul_nonneg S0 (show 0 ≤ C + S - 1 by linarith)
      have r2 : S * (1 - S) = w * (S * C) := by rw [c2]; ring
      have r3 : 0 < w * (C + S - S * C) := mul_pos (by linarith) (by nlinarith only [C0, S0, C1, S1, UC, mul_nonneg C0 (sub_nonneg.2 S1), mul_nonneg S0 (sub_nonneg.2 C1)])
      linarith
    have D' := mul_le_mul_of_nonneg_left D kk.le
    by_cases h : v ≤ 1/5 ∨ 7/25 ≤ w
    · have P := l_E hc hs hC hS v0 v1 w10 w1 h
      have e1 := mul_lt_mul_of_pos_left E kk
      have kg : S * ((1 - S) * d - 3/20 * (d * (C + S - 1))) = S * (1 - S - 3/20 * (C + S - 1)) * d := by ring
      rw [kg] at A'
      generalize hg : S * (1 - S - 3/20 * (C + S - 1)) = G0 at *
      generalize hk : w * (C + S) = k at *
      have cvk := mul_le_mul_of_nonneg_left (show v ≤ 2 * c by linarith) hkg.le
      generalize hR : k * (c * S) - k * (s * ((C + S - 1) * (23/20))) + (s - c) * G0 = R at *
      have e2 : k * (p * v + z * (c - s) + 2 * c * δ) < d * (R - (s - c) * G0) := by rw [← hR]; linarith
      rcases le_total c s with q | q
      · have e3 := mul_le_mul_of_nonneg_left A' (sub_nonneg.2 q)
        have e4 : k * (p * v + 2 * c * δ) < R * d := by linarith
        rcases le_total 0 R with r | r
        · exact elim kk hkg hp hδ r e4 (by linarith) P (by linarith)
        · have := mul_nonneg kk.le (add_nonneg (mul_nonneg hp.le v0) (mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) cc0) hδ))
          have := mul_nonneg_of_nonpos_of_nonpos r (neg_nonpos.2 hd.le); linarith
      · have e3 := mul_le_mul_of_nonneg_left (show d - p - δ ≤ z by linarith) (mul_nonneg kk.le (sub_nonneg.2 q))
        have vs : 0 ≤ v - (c - s) := by have := mul_nonneg s0 (sub_nonneg.2 v1); linarith
        have e4 : k * (p * (v - (c - s)) + (c + s) * δ) < (R - (c - s) * (k - G0)) * d := by linarith
        rcases le_total 0 (R - (c - s) * (k - G0)) with r | r
        · exact elim kk hkg hp hδ r e4 (by linarith) (by linarith) (by linarith)
        · have := mul_nonneg kk.le (add_nonneg (mul_nonneg hp.le vs) (mul_nonneg (add_nonneg cc0 s0) hδ))
          have := mul_nonneg_of_nonpos_of_nonpos r (neg_nonpos.2 hd.le); linarith
    · rw [not_or, not_le, not_le] at h
      have P := l_I hc hs hC hS h.1.le v1 w0 h.2.le
      have SC : C ≤ S := by
        have : C * 1 ≤ w * 2 := by rw [c1]; linarith [mul_le_mul_of_nonneg_left S1 w0]
        have := mul_nonneg w0 C0
        have : w * C ≤ 7/25 * 1 := mul_le_mul h.2.le C1 C0 (by norm_num)
        linarith
      have i1 := mul_lt_mul_of_pos_left I kk
      have kg : S * ((1 - S) * d - 3/20 * (d * (C + S - 1))) = S * (1 - S - 3/20 * (C + S - 1)) * d := by ring
      rw [kg] at A' i1
      have CC : S * (1 - S - 3/20 * (C + S - 1)) * (w * (C + S) + S - C) ≤ (w * (C + S) - S * (1 - S - 3/20 * (C + S - 1))) * (2 * C) := by
        -- g ≤ S w C, k - g ≥ w (C + S - S C) and k + S - C ≤ 1
        have H0 : 0 ≤ C + S - 1 := by linarith
        have r0 := mul_nonneg S0 H0
        have r1 : S * (1 - S - 3/20 * (C + S - 1)) ≤ w * (S * C) := by
          have : S * (1 - S) = w * (S * C) := by rw [c2]; ring
          linarith
        have r2 : w * (C + S) + S - C ≤ 1 := by
          have : w * (C + S) = 1 - S + w * S := by rw [c2]; ring
          have := mul_nonneg S0 (sub_nonneg.2 w1)
          have : w * S ≤ C := by rw [c1]; linarith
          linarith
        have r3 : 0 ≤ w * (C + S) + S - C := by linarith
        have r4 : (1:ℝ)/2 ≤ C + S - S * C := by nlinarith only [C0, S0, C1, S1, UC, mul_nonneg C0 (sub_nonneg.2 S1), mul_nonneg S0 (sub_nonneg.2 C1)]
        have r5 := mul_le_mul_of_nonneg_left r2 hG0
        have r6 := mul_le_mul_of_nonneg_left r4 (mul_nonneg w0 C0)
        have r7 := mul_le_mul_of_nonneg_right (show w * (C + S - S * C) ≤ w * (C + S) - S * (1 - S - 3/20 * (C + S - 1)) by linarith) C0
        have r8 := mul_le_mul_of_nonneg_right S1 (mul_nonneg w0 C0)
        linarith
      generalize hg : S * (1 - S - 3/20 * (C + S - 1)) = G0 at *
      generalize hk : w * (C + S) = k at *
      have i2 := mul_le_mul_of_nonneg_left A' (sub_nonneg.2 SC)
      have G1 : 0 ≤ G0 * (k + S - C) := mul_nonneg hG0 (by linarith)
      refine elim (d := d) kk hkg hp hδ G1 (A := v * (C * c + S * s)) (B := 2 * C) ?_ (by linarith) P CC
      linarith

theorem last_half {v w c s C S p d z δ : ℝ} (hc : c = 2 * v / (1 + v ^ 2)) (hs : s = (1 - v ^ 2) / (1 + v ^ 2))
    (hC : C = 2 * w / (1 + w ^ 2)) (hS : S = (1 - w ^ 2) / (1 + w ^ 2)) (v0 : 0 ≤ v) (v1 : v ≤ 1) (w0 : 0 ≤ w) (w1 : w ≤ 1)
    (hp : 0 < p) (hd : 0 < d) (hδ : 0 ≤ δ)
    (I : S * (p * (s * (1 + v) / 2) - z) + C * (z + p * (c * v) + 2 * δ) < S * ((1 - S) * d))
    (Lo : p * (1 - c - s * (1 - v) / 2) ≤ z)
    (D : d ≤ z + p + δ) (A : w * (C + S) * z ≤ S * ((1 - S) * d)) (A1 : z ≤ d * (C + S - 1)) : False := by
  obtain ⟨k1, k2, k3⟩ := hv_a hc hs
  obtain ⟨c1, c2, c3⟩ := hv_a hC hS
  have cc0 : 0 ≤ c := by rw [hc]; positivity
  have s0 : 0 ≤ s := by rw [hs]; exact div_nonneg (by nlinarith) (by positivity)
  have C0 : 0 ≤ C := by rw [hC]; positivity
  have S0 : 0 ≤ S := by rw [hS]; exact div_nonneg (by nlinarith) (by positivity)
  have C1 : C ≤ 1 := le_one_l c3
  have S1 : S ≤ 1 := le_one_r c3
  have UC := one_le_add C0 S0 c3
  have r4 : (1:ℝ)/2 ≤ C + S - S * C := by nlinarith only [C0, S0, C1, S1, UC, mul_nonneg C0 (sub_nonneg.2 S1), mul_nonneg S0 (sub_nonneg.2 C1)]
  have gg : S * (1 - S) = w * (S * C) := by rw [c2]; ring
  rcases w0.lt_or_eq with wp | wz
  swap
  · have C00 : C = 0 := by rw [c1, ← wz]; ring
    have S11 : S = 1 := by rw [C00] at c2; linarith
    rw [C00, S11] at I A1
    have := mul_nonneg hp.le (mul_nonneg s0 (show 0 ≤ 1 + v by linarith)); linarith
  have kk : 0 < w * (C + S) := mul_pos wp (by linarith)
  have hkg : 0 < w * (C + S) - w * (S * C) := by
    have := mul_pos wp (show 0 < C + S - S * C by linarith); linarith
  have D' := mul_le_mul_of_nonneg_left D kk.le
  have i1 := mul_lt_mul_of_pos_left I kk
  have SCd : S * ((1 - S) * d) = w * (S * C) * d := by rw [← gg]; ring
  rw [SCd] at A i1
  have wSC := mul_nonneg w0 (mul_nonneg S0 C0)
  have ws : w * S ≤ C := by rw [c1]; linarith
  have r2 : w * (C + S) = 1 - S + w * S := by rw [c2]; ring
  have Cw := mul_nonneg w0 C0
  have r6 := mul_le_mul_of_nonneg_left r4 Cw
  have r8 := mul_le_mul_of_nonneg_right S1 Cw
  rcases le_total C S with q | q
  · have w41 : w ≤ 4143/10000 := by
      by_contra h; rw [not_le] at h
      rw [hC, hS, div_le_div_iff_of_pos_right (by positivity)] at q; nlinarith only [q, h]
    have P := mul_le_mul_of_nonneg_left (l_H1 hc hs hC hS v0 v1 w0 w41) w0
    have i2 := mul_le_mul_of_nonneg_left A (sub_nonneg.2 q)
    have G1 : 0 ≤ w * (S * C) * (w * (C + S) + S - C) := mul_nonneg wSC (by linarith)
    have r9 := mul_le_mul_of_nonneg_left (show w * (C + S) + S - C ≤ 1 by linarith) wSC
    refine elim (d := d) kk hkg hp hδ G1 (A := S * s * (1 + v) / 2 + C * c * v) (B := 2 * C) ?_ (by linarith) (by linarith) (by linarith)
    linarith
  · have w41 : 4142/10000 ≤ w := by
      by_contra h; rw [not_le] at h
      rw [hC, hS, div_le_div_iff_of_pos_right (by positivity)] at q; nlinarith only [q, h, w0]
    have P := mul_le_mul_of_nonneg_left (l_H2 hc hs hC hS v0 v1 w41 w1) w0
    have i2 := mul_le_mul_of_nonneg_left Lo (mul_nonneg kk.le (sub_nonneg.2 q))
    have k1' : w * (C + S) ≤ 1 := by have := mul_le_mul_of_nonneg_right w1 S0; linarith
    have r9 := mul_le_mul_of_nonneg_left k1' wSC
    have G1 : 0 ≤ w * (S * C) * (w * (C + S)) := mul_nonneg wSC kk.le
    refine elim (d := d) kk hkg hp hδ G1 (A := S * s * (1 + v) / 2 + C * c * v + (C - S) * (1 - c - s * (1 - v) / 2)) (B := 2 * C) ?_ (by linarith) (by linarith) (by linarith)
    linarith
end Layout
end F5
