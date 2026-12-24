/- One outer square above P's vertex, the other below: total ≤ 2. Hand proof.
Notation: α = a - x, β = b - 1 + x + p (c + s) overlaps, T = tan t, v = tan of half the co-tilt, H = width of D's box over its side, minus 1. -/
import F5.Column
import F5.Uni30
namespace F5
namespace Layout

structure One (p c s a b d e x y H T v : ℝ) : Prop where
  hp : 0 < p
  ha : 0 < a
  hb : 0 < b
  hd : 0 < d
  he : 0 < e
  x0 : 0 ≤ x
  y0 : 0 ≤ y
  hc : c = 2 * v / (1 + v ^ 2)
  hs : s = (1 - v ^ 2) / (1 + v ^ 2)
  v0 : 0 < v
  v1 : v < 1
  hT : c * T = s
  H0 : 0 ≤ H
  H1 : H ≤ 41422/100000
  al : a - x ≤ p * (c - c * v)
  be : b - 1 + x + p * (c + s) ≤ p * (c - c * v)
  B : b + T * (b - 1 + x + p * (c + s)) ≤ y + p * s
  U : y + p * c + T * (a - x) + (1 - F0) * a + d ≤ 1
  C : a + d + p * c + T * (a - x) ≤ 1 + (b - 1 + x + p * (c + s)) + κ * (d * H)
  l : d + d * (100/283 * (H * H)) + e ≤ 1
  pb : p + b ≤ 1
  pd : p + d ≤ 1
  pe : p + e ≤ 1
  ab : a + b ≤ 1
  ad : a + d ≤ 1
  ae : a + e ≤ 1
  be' : b + e ≤ 1
  tot : 2 < a + b + p + d + e

theorem One.trig {p c s a b d e x y H T v : ℝ} (h : One p c s a b d e x y H T v) :
    0 < c ∧ 0 < s ∧ c ≤ 1 ∧ s ≤ 1 ∧ c = v * (1 + s) ∧ 1 - s = v * c ∧ 0 < T ∧ T * v = (1 - v ^ 2) / 2 ∧
      T * (p * (c - c * v)) = p * (s * (1 - v)) := by
  obtain ⟨k1, k2, k3⟩ := hv_a h.hc h.hs
  have v0 := h.v0; have v1 := h.v1
  have c0 : 0 < c := by rw [h.hc]; positivity
  have s0 : 0 < s := by rw [h.hs]; exact div_pos (by nlinarith) (by positivity)
  have T0 : 0 < T := by
    by_contra g; rw [not_lt] at g
    have := mul_nonneg c0.le (neg_nonneg.2 g); have := h.hT; linarith
  refine ⟨c0, s0, le_one_l k3, le_one_r k3, k1, k2, T0, ?_, ?_⟩
  · have e : 2 * v * T = 1 - v ^ 2 := by
      have := h.hT
      rw [h.hc, h.hs] at this
      field_simp at this; linarith
    linarith
  · have : T * (p * (c - c * v)) = p * ((c * T) * (1 - v)) := by ring
    rw [this, h.hT]

/-- (ii): from B, U and the total -/
theorem One.two {p c s a b d e x y H T v : ℝ} (h : One p c s a b d e x y H T v) :
    d + (T + 1) * (1 - d - e) < p * (1 - v) + F0 * a := by
  obtain ⟨c0, s0, c1, s1, k1, k2, T0, Tv, Tq⟩ := h.trig
  have w := mul_lt_mul_of_pos_left (show p * (c - c * v) + (1 - d - e) < (a - x) + (b - 1 + x + p * (c + s)) by
    have := h.tot; have : p * (c - c * v) = p * (c + s) - p := by rw [show c * v = 1 - s by linarith]; ring
    linarith) T0
  have := h.B; have := h.U; have := h.tot
  have k : p * (s * v) = p * (c - v) := by rw [show s * v = c - v by linarith]
  linarith

/-- E lies above P's box (or P's right neighbour condition E = Y) -/
theorem One.noY {p c s a b d e x y H T v : ℝ} (h : One p c s a b d e x y H T v) (E : e + y + p * (c + s) ≤ 1) : False := by
  obtain ⟨c0, s0, c1, s1, k1, k2, T0, Tv, Tq⟩ := h.trig
  have two := h.two
  obtain ⟨hp, ha, hb, hd, he, x0, y0, hc, hs, v0, v1, hT, H0, H1, al, be, B, U, C, l, pb, pd, pe, ab, ad, ae, be', tot⟩ := h
  have qe : p * (c - c * v) = p * (c + s) - p := by rw [show c * v = 1 - s by linarith]; ring
  have kk : p * (s * v) = p * (c - v) := by rw [show s * v = c - v by linarith]
  have w := mul_lt_mul_of_pos_left (show p * (c - c * v) + (1 - d - e) < (a - x) + (b - 1 + x + p * (c + s)) by linarith) T0
  have star : p * v + T * (1 - d - e) < κ * (d * H) := by linarith
  have ph := mul_le_mul_of_nonneg_left (show d * (100/283 * (H * H)) ≤ 1 - d - e by linarith) T0.le
  have hL : 0 ≤ 1 - d - e := by have := mul_nonneg hd.le (mul_nonneg H0 H0); linarith
  have hTL := mul_nonneg T0.le hL
  -- p is not small
  have pv := mul_pos hp v0
  have hF : F0 = 3003/10000 := rfl
  have pl : d ≤ 5 * p := by
    have e1 : 2 * e ≤ 1 + p := by
      have t0 : 0 ≤ T * (b - 1 + x + p * (c + s)) := mul_nonneg T0.le (by linarith)
      have := mul_le_mul_of_nonneg_left s1 hp.le
      have be0 : 0 ≤ b - 1 + x + p * (c + s) := by linarith
      linarith
    rw [hF] at two; linarith
  unfold κ at star
  rcases le_or_gt (3/4 * H) v with g | g
  · have t1 := mul_le_mul_of_nonneg_left g hd.le
    have t2 := mul_le_mul_of_nonneg_right pl v0.le
    linarith
  · have Tv2 : 45/100 ≤ T * v := by
      have : v ^ 2 ≤ 1/10 := by nlinarith only [g, H1, v0]
      linarith
    have t3 := mul_le_mul_of_nonneg_left g.le T0.le
    have t4 : 6/10 * H ≤ T * H * H := by
      have := mul_le_mul_of_nonneg_right (show 6/10 ≤ T * H by linarith) H0; linarith
    have t5 := mul_le_mul_of_nonneg_left t4 hd.le
    linarith

/-- E lies beyond P's upper right edge -/
theorem One.noO {p c s a b d e x y H T v R : ℝ} (h : One p c s a b d e x y H T v) (hR : T * R = 1)
    (E : e + y + p * s + R * (e + x + p * (c + s) - 1) ≤ 1) (E0 : 0 ≤ e + x + p * (c + s) - 1) : False := by
  obtain ⟨c0, s0, c1, s1, k1, k2, T0, Tv, Tq⟩ := h.trig
  have two := h.two
  obtain ⟨hp, ha, hb, hd, he, x0, y0, hc, hs, v0, v1, hT, H0, H1, al, be, B, U, C, l, pb, pd, pe, ab, ad, ae, be', tot⟩ := h
  have hF : F0 = 3003/10000 := rfl
  have qe : p * (c - c * v) = p * (c + s) - p := by rw [show c * v = 1 - s by linarith]; ring
  have kk : p * (s * v) = p * (c - v) := by rw [show s * v = c - v by linarith]
  have sg : p * (c - c * v) + (1 - d - e) < (a - x) + (b - 1 + x + p * (c + s)) := by linarith
  have w := mul_lt_mul_of_pos_left sg T0
  have R0 : 0 < R := by
    by_contra g; rw [not_lt] at g; have := mul_nonneg T0.le (neg_nonneg.2 g); linarith
  have RE := mul_nonneg R0.le E0
  have hL : d * (100/283 * (H * H)) ≤ 1 - d - e := by linarith
  have hL0 : 0 ≤ 1 - d - e := by have := mul_nonneg hd.le (mul_nonneg H0 H0); linarith
  have dH := mul_nonneg hd.le H0
  -- (*)
  have st : (T - 1) * (1 - d - e) + (a - x) + R * (e + x + p * (c + s) - 1) < p * (s * v) + κ * (d * H) := by linarith
  have st2 := mul_lt_mul_of_pos_left st T0
  have r1 : T * (R * (e + x + p * (c + s) - 1)) = e + x + p * (c + s) - 1 := by rw [← mul_assoc, hR, one_mul]
  have r2 : T * (p * (s * v)) = p * (s * ((1 - v ^ 2) / 2)) := by rw [← Tv]; ring
  have iii : a + (T - 1) * (a - x) + (T * (T - 1) - 1) * (1 - d - e) < d - p * (c + s) + p * (s * ((1 - v ^ 2) / 2)) + κ * (T * (d * H)) := by linarith
  have i' : 1 - d - p + p * (s * (1 - v)) + T * (1 - d - e) ≤ a + T * (a - x) := by linarith
  rcases le_total 1 T with T1 | T1
  · have g : v ≤ 4143/10000 := by
      have : v ≤ T * v := by have := mul_le_mul_of_nonneg_right T1 v0.le; linarith
      nlinarith only [this, Tv, v0]
    have K : κ * (T * H) ≤ 8/100 + (T * T - 1) * (100/283 * (H * H)) := by
      unfold κ
      rcases le_total T (128/100) with q | q
      · have t1 := mul_le_mul q H1 H0 (by norm_num)
        have t2 := mul_nonneg (show 0 ≤ T * T - 1 by nlinarith only [T1]) (mul_nonneg H0 H0)
        linarith
      · have t1 : 38/100 * (T * T) ≤ T * T - 1 := by nlinarith only [q]
        have t2 := mul_le_mul_of_nonneg_right t1 (mul_nonneg H0 H0)
        nlinarith only [t2, sq_nonneg (T * H - 55/100)]
    have K' := mul_le_mul_of_nonneg_left K hd.le
    have L' := mul_le_mul_of_nonneg_left hL (show 0 ≤ T * T - 1 by nlinarith only [T1])
    have al0 : 0 ≤ a - x := by linarith
    have Tal := mul_nonneg (sub_nonneg.2 T1) al0
    have TL := mul_nonneg (sub_nonneg.2 T1) hL0
    -- (iv)
    have jj : s = (1 - v ^ 2) / 2 * (1 + s) := by
      rw [← Tv]
      have : T * v * (1 + s) = c * T := by rw [mul_assoc, ← k1, mul_comm]
      rw [this, hT]
    have sv : s * v = (1 - v ^ 2) / 2 * c := by
      have : (1 - v ^ 2) / 2 * c = (1 - v ^ 2) / 2 * (1 + s) * v := by rw [k1]; ring
      rw [this, ← jj]
    have iv : 1 + p * ((1 - v ^ 2) / 2 * (1 - c)) ≤ 208/100 * d := by
      have e1 : p * (s * v) = p * ((1 - v ^ 2) / 2 * c) := by rw [sv]
      have e2 : p * s = p * ((1 - v ^ 2) / 2 * (1 + s)) := by rw [← jj]
      linarith
    -- (ii) and (iii)
    have v' : d * (1 - F0 - F0 * (8/100)) ≤ p * (1 - v - F0 * (c + s - s * ((1 - v ^ 2) / 2))) := by
      rw [hF] at two ⊢; linarith
    have hd2 : 0 < (1 + v ^ 2) ^ 2 := by positivity
    have hd1 : 0 < 1 + v ^ 2 := by positivity
    rw [hF] at v'
    rcases le_total v (3/25) with q | q
    · have b1 : 37/100 ≤ (1 - v ^ 2) / 2 * (1 - c) := by
        apply sub_nonneg.1; refine lift hd2 ?_ (u_B1 v v0.le q); rw [hc]; field_simp; ring
      have a1 : 1 - v - 3003/10000 * (c + s - s * ((1 - v ^ 2) / 2)) ≤ 85/100 := by
        apply sub_nonneg.1; refine lift hd1 ?_ (u_A1 v v0.le q); rw [hc, hs]; field_simp; ring
      have b2 := mul_le_mul_of_nonneg_left b1 hp.le
      have a2 := mul_le_mul_of_nonneg_left a1 hp.le
      linarith
    · have q2 : v ≤ 259/625 := by linarith
      have b1 : 12/100 ≤ (1 - v ^ 2) / 2 * (1 - c) := by
        apply sub_nonneg.1; refine lift hd2 ?_ (u_B2 v q q2); rw [hc]; field_simp; ring
      have a1 : 1 - v - 3003/10000 * (c + s - s * ((1 - v ^ 2) / 2)) ≤ 662/1000 := by
        apply sub_nonneg.1; refine lift hd1 ?_ (u_A2 v q q2); rw [hc, hs]; field_simp; ring
      have b2 := mul_le_mul_of_nonneg_left b1 hp.le
      have a2 := mul_le_mul_of_nonneg_left a1 hp.le
      linarith
  · have g : 2071/5000 ≤ v := by
      have : T * v ≤ v := by have := mul_le_mul_of_nonneg_right T1 v0.le; linarith
      nlinarith only [this, Tv, v0]
    have key : 58/100 ≤ c + s - s * ((1 - v ^ 2) / 2) - 2 * (c - c * v) + s * (1 - v) * T := by
      have hT' : T = (1 - v ^ 2) / 2 / v := by rw [eq_div_iff v0.ne']; exact Tv
      apply sub_nonneg.1
      refine lift (show 0 < v * (1 + v ^ 2) ^ 2 by positivity) ?_ (u_T v g v1.le)
      rw [hT', hc, hs]; field_simp; ring
    have key' := mul_le_mul_of_nonneg_left key hp.le
    have Lq : 1 - d - e ≤ p * (c - c * v) := by linarith
    have t1 := mul_le_mul_of_nonneg_left al (sub_nonneg.2 T1)
    have t2 := mul_le_mul_of_nonneg_left Lq (show 0 ≤ 1 + T - T * T by nlinarith only [T1, T0])
    have t3 : T * (T * (p * (c - c * v))) = T * (p * (s * (1 - v))) := by rw [Tq]
    have t4 : T * (d * H) ≤ 41422/100000 * d := by
      have := mul_le_mul_of_nonneg_right T1 dH; have := mul_le_mul_of_nonneg_left H1 hd.le; linarith
    have t5 := mul_le_mul_of_nonneg_left (show 1 - v ≤ 2929/5000 by linarith) hp.le
    have t6 := mul_nonneg T0.le hL0
    rw [hF] at two; unfold κ at iii
    linarith

/-- E is pushed across P's top vertex -/
theorem One.noF {p c s a b d e x y H T v R : ℝ} (h : One p c s a b d e x y H T v) (hR : T * R = 1)
    (E : d + (1 - F0) * e + R * (e - 1 + y + p * (c + s)) ≤ x + p * c) : False := by
  obtain ⟨c0, s0, c1, s1, k1, k2, T0, Tv, Tq⟩ := h.trig
  have two := h.two
  obtain ⟨hp, ha, hb, hd, he, x0, y0, hc, hs, v0, v1, hT, H0, H1, al, be, B, U, C, l, pb, pd, pe, ab, ad, ae, be', tot⟩ := h
  have hF : F0 = 3003/10000 := rfl
  have R0 : 0 < R := by
    by_contra g; rw [not_lt] at g; have := mul_nonneg T0.le (neg_nonneg.2 g); linarith
  have qe : p * (c - c * v) = p * (c + s) - p := by rw [show c * v = 1 - s by linarith]; ring
  have hL0 : 0 ≤ 1 - d - e := by have := mul_nonneg hd.le (mul_nonneg H0 H0); linarith
  have r1 : R * (T * (b - 1 + x + p * (c + s))) = b - 1 + x + p * (c + s) := by rw [← mul_assoc, mul_comm R T, hR, one_mul]
  have RB := mul_le_mul_of_nonneg_left B R0.le
  -- b from below by the total, a from above by a + e ≤ 1
  have Rb := mul_le_mul_of_nonneg_left (show 2 - p - d - e - (1 - e) ≤ b by linarith) R0.le
  have G : (1 - F0) * (1 - d - (1 - d - e)) + R * (1 - 2 * d - (1 - d - e) - p * (1 - c)) ≤ p * (1 - s) := by
    rw [hF] at E ⊢; linarith
  have two' := mul_lt_mul_of_pos_left (show (1 - F0) * d + (T + 1 - F0) * (1 - d - e) < p * (1 - v) by
    have := mul_le_mul_of_nonneg_left (show a ≤ 1 - e by linarith) (by rw [hF]; norm_num : (0:ℝ) ≤ F0); linarith) R0
  have pd' := mul_le_mul_of_nonneg_left pd (show 0 ≤ (1 - F0) + R by rw [hF]; linarith)
  have RT : R * ((T + 1 - F0) * (1 - d - e)) = (1 + R * (1 - F0)) * (1 - d - e) := by
    have : R * ((T + 1 - F0) * (1 - d - e)) = (T * R + R * (1 - F0)) * (1 - d - e) := by ring
    rw [this, hR]
  have key : (1 - s) + R * (1 - c) + R * (1 - v) / (1 - F0) ≤ (1 - F0) + R := by
    have Rv : R * (1 - v ^ 2) = 2 * v := by
      have : R * (1 - v ^ 2) = 2 * v * (T * R) := by linarith [congrArg (R * ·) Tv]
      rw [this, hR, mul_one]
    have hv : 0 < 1 + v := by linarith
    have Rv1 : R * (1 - v) = 2 * v / (1 + v) := by rw [eq_div_iff hv.ne']; linarith
    have hd1 : 0 < 1 + v ^ 2 := by positivity
    have Rc : R * (1 - c) = 2 * v * (1 - v) / ((1 + v) * (1 + v ^ 2)) := by
      have e1 : 1 - c = (1 - v) * (1 - v) / (1 + v ^ 2) := by rw [hc]; field_simp; ring
      have e2 : R * (1 - c) = (R * (1 - v)) * (1 - v) / (1 + v ^ 2) := by rw [e1]; ring
      rw [e2, Rv1]; field_simp
    have R2 : 2 * v * (1 + v ^ 2) ≤ R := by
      have h2 : 0 < 1 - v ^ 2 := by nlinarith only [v0, v1]
      refine le_of_mul_le_mul_right (?_ : _ ≤ R * (1 - v ^ 2)) h2
      rw [Rv]; have : 0 ≤ v * v ^ 4 := by positivity
      linarith
    have := u_far v v0.le v1.le
    have k : 0 ≤ (1 - F0) + 2 * v * (1 + v ^ 2) - 2 * v / (1 + v) / (1 - F0) - (1 - s) - 2 * v * (1 - v) / ((1 + v) * (1 + v ^ 2)) := by
      refine lift (show 0 < (1 + v) * (1 + v ^ 2) by positivity) ?_ this
      rw [hF, hs]; field_simp; ring
    rw [Rc, Rv1]; linarith
  have kp := mul_le_mul_of_nonneg_left key hp.le
  rw [mul_add] at kp
  have F1 : (0:ℝ) < 1 - F0 := by rw [hF]; norm_num
  have e5 : p * (R * (1 - v) / (1 - F0)) * (1 - F0) = R * (p * (1 - v)) := by field_simp
  have RL := mul_nonneg R0.le hL0
  rw [mul_add, RT] at two'
  generalize p * (R * (1 - v) / (1 - F0)) = Q at *
  rw [hF] at *
  linarith
end Layout
end F5
