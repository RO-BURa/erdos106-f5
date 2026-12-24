/- Both outer squares A, B below P's vertices, and the wedge (both above): total ≤ 2. Hand proof.
D and E satisfy one of: Y (their corner squares lie above P's box), O (beyond the nearest upper edge of P), far (pushed across P's top vertex). -/
import F5.OneUp
namespace F5
namespace Layout

/-- both above: the two column inequalities of half strength -/
theorem wedge {p c s a b d e α β τ σ : ℝ} (hp : 0 < p) (c0 : 0 < c) (s0 : 0 < s) (hq : 0 < p * (c + s - 1))
    (a0 : 0 ≤ α) (b0 : 0 ≤ β) (a1 : α ≤ p * (c + s - 1)) (b1 : β ≤ p * (c + s - 1))
    (hτ : c * τ = s * α) (hσ : s * σ = c * β) (CA : a + d + p * c + τ / 2 ≤ 1 + β) (CB : b + e + p * s + σ / 2 ≤ 1 + α)
    (tot : 2 < a + b + p + d + e) : False := by
  generalize hqq : p * (c + s - 1) = q at *
  have h : q + τ / 2 + σ / 2 < α + β := by linarith
  have h2 := mul_lt_mul_of_pos_left h (mul_pos c0 s0)
  have e1 : c * s * (τ / 2) = s * s * α / 2 := by linarith [congrArg (s * ·) hτ]
  have e2 : c * s * (σ / 2) = c * c * β / 2 := by linarith [congrArg (c * ·) hσ]
  have h3 := mul_lt_mul_of_pos_left h2 hq
  have k1 := mul_nonneg (mul_pos c0 s0).le (mul_nonneg (sub_nonneg.2 a1) (sub_nonneg.2 b1))
  have k2 := mul_nonneg (mul_nonneg s0.le s0.le) (mul_nonneg a0 (sub_nonneg.2 b1))
  have k3 := mul_nonneg (mul_nonneg c0.le c0.le) (mul_nonneg b0 (sub_nonneg.2 a1))
  have k4 := mul_nonneg (mul_nonneg a0 b0) (sq_nonneg (s - c))
  have f1 : q * (c * s * (τ / 2)) = q * (s * s * α / 2) := by rw [e1]
  have f2 : q * (c * s * (σ / 2)) = q * (c * c * β / 2) := by rw [e2]
  linarith

theorem down_OO {p c s a b d e x y : ℝ} (hp : 0 < p) (c0 : 0 < c) (s0 : 0 < s) (P1 : c ^ 2 + s ^ 2 = 1)
    (A : (c + s) * a ≤ s * y + c * x + p * (s * c)) (B : (c + s) * b ≤ s * (1 - x) + c * y - p * s ^ 2)
    (D : (c + s) * d ≤ c * (1 - y) + s * x - p * c ^ 2) (E : (c + s) * e ≤ s * (1 - y) + c * (1 - x) - p * (1 + s * c))
    (tot : 2 < a + b + p + d + e) : False := by
  have u2 : c + s < 2 := by nlinarith only [P1, sq_nonneg (c - s), c0, s0]
  have h := mul_lt_mul_of_pos_left tot (show 0 < c + s by linarith)
  have h1 : p * (c ^ 2 + s ^ 2) = p := by rw [P1, mul_one]
  have h2 := mul_lt_mul_of_pos_left u2 hp
  linarith

theorem down_YY {p c s a b d e x y : ℝ} (hp : 0 < p) (c0 : 0 < c) (s0 : 0 < s) (P1 : c ^ 2 + s ^ 2 = 1)
    (A : (c + s) * a ≤ s * y + c * x + p * (s * c)) (B : (c + s) * b ≤ s * (1 - x) + c * y - p * s ^ 2)
    (D : d + y + p * (c + s) ≤ 1) (E : e + y + p * (c + s) ≤ 1)
    (ad : a + d ≤ 1) (be : b + e ≤ 1) (de : d + e ≤ 1) (tot : 2 < a + b + p + d + e) : False := by
  have hu : 0 < c + s := by linarith
  have h := mul_lt_mul_of_pos_left tot hu
  have h1 : p * (c + s) * (c ^ 2 + s ^ 2) = p * (c + s) := by rw [P1, mul_one]
  have w1 := mul_le_mul_of_nonneg_left A s0.le
  have w2 := mul_le_mul_of_nonneg_left B c0.le
  have w3 := mul_le_mul_of_nonneg_left D (mul_pos s0 s0).le
  have w4 := mul_le_mul_of_nonneg_left E (mul_pos c0 c0).le
  have w5 := mul_le_mul_of_nonneg_left ad (mul_nonneg hu.le (sub_nonneg.2 (le_one_r P1)))
  have w6 := mul_le_mul_of_nonneg_left be (mul_nonneg hu.le (sub_nonneg.2 (le_one_l P1)))
  have w7 := mul_le_mul_of_nonneg_left de (mul_pos c0 s0).le
  linarith

theorem down_YO {p c s a b d e x y : ℝ} (hp : 0 < p) (c0 : 0 < c) (s0 : 0 < s) (P1 : c ^ 2 + s ^ 2 = 1)
    (A : (c + s) * a ≤ s * y + c * x + p * (s * c)) (B : (c + s) * b ≤ s * (1 - x) + c * y - p * s ^ 2)
    (D : d + y + p * (c + s) ≤ 1) (E : (c + s) * e ≤ s * (1 - y) + c * (1 - x) - p * (1 + s * c))
    (ae : a + e ≤ 1) (be : b + e ≤ 1) (de : d + e ≤ 1) (tot : 2 < a + b + p + d + e) : False := by
  have c1 := le_one_l P1; have s1 := le_one_r P1
  have cs := mul_pos c0 s0
  have nu := mul_nonneg (sub_nonneg.2 c1) (sub_nonneg.2 s1)
  have h := mul_lt_mul_of_pos_left tot (show 0 < 1 + c * s by linarith)
  have h1 : (e + y - 1) * (c ^ 2 + s ^ 2) = e + y - 1 := by rw [P1, mul_one]
  have w1 := mul_le_mul_of_nonneg_left A (show 0 ≤ (1 - c) * (1 - s) + s by linarith)
  have w2 := mul_le_mul_of_nonneg_left B c0.le
  have w4 := mul_le_mul_of_nonneg_left E nu
  have ra : 0 ≤ 1 + c * s - (c + s) * ((1 - c) * (1 - s) + s) := by
    nlinarith only [P1, c0, s0, c1, s1, nu, cs, mul_nonneg cs.le (sub_nonneg.2 s1), mul_nonneg cs.le (sub_nonneg.2 c1), mul_nonneg nu c0.le, mul_nonneg nu s0.le]
  have rb : 0 ≤ 1 + c * s - (c + s) * c := by nlinarith only [P1, s0]
  have w5 := mul_le_mul_of_nonneg_left ae ra
  have w6 := mul_le_mul_of_nonneg_left be rb
  have w7 := mul_le_mul_of_nonneg_left de cs.le
  linarith

/-- D pushed across P's top vertex, E beyond the edge -/
theorem down_FO {p c s a b d e x y H T v R g : ℝ} (hp : 0 < p) (hd : 0 < d) (hx : 0 ≤ x)
    (hc : c = 2 * v / (1 + v ^ 2)) (hs : s = (1 - v ^ 2) / (1 + v ^ 2)) (v0 : 0 < v) (v1 : v < 1) (hT : c * T = s) (hR : T * R = 1)
    (H0 : 0 ≤ H) (g0 : 0 ≤ g) (g1 : g ≤ H) (g2 : g ≤ F0)
    (al : a - x ≤ p * (c - c * v)) (be : b - 1 + x + p * (c + s) ≤ p * (c - c * v))
    (A : a + R * (a - x) ≤ y + p * c) (B : b + T * (b - 1 + x + p * (c + s)) ≤ y + p * s)
    (D : x + p * c + T * (d + y + p * (c + s) - 1) + e + (1 - g) * d ≤ 1) (D0 : 0 < d + y + p * (c + s) - 1)
    (E : e + y + p * s + R * (e + x + p * (c + s) - 1) ≤ 1)
    (l : d + d * (100/283 * (H * H)) + e ≤ 1) (bd : b + d ≤ 1) (tot : 2 < a + b + p + d + e) : False := by
  obtain ⟨k1, k2, k3⟩ := hv_a hc hs
  have hF : F0 = 3003/10000 := rfl
  have c0 : 0 < c := by rw [hc]; positivity
  have s0 : 0 < s := by rw [hs]; exact div_pos (by nlinarith) (by positivity)
  have T0 : 0 < T := by
    by_contra g; rw [not_lt] at g; have := mul_nonneg c0.le (neg_nonneg.2 g); linarith
  have R0 : 0 < R := by
    by_contra g; rw [not_lt] at g; have := mul_nonneg T0.le (neg_nonneg.2 g); linarith
  have qe : p * (c - c * v) = p * (c + s) - p := by rw [show c * v = 1 - s by linarith]; ring
  have cv0 := mul_pos c0 v0
  have hL : d * (100/283 * (H * H)) ≤ 1 - d - e := by linarith
  have hL0 : 0 ≤ 1 - d - e := by have := mul_nonneg hd.le (mul_nonneg H0 H0); linarith
  have sg : p * (c - c * v) + (1 - d - e) < (a - x) + (b - 1 + x + p * (c + s)) := by linarith
  have gd1 := mul_le_mul_of_nonneg_left g1 hd.le
  have gd2 := mul_le_mul_of_nonneg_left g2 hd.le
  have Tv : T * v = (1 - v ^ 2) / 2 := by
    have e : 2 * v * T = 1 - v ^ 2 := by
      have := hT
      rw [hc, hs] at this
      field_simp at this; linarith
    linarith
  -- A + B + E, multiplied by T, and D
  have m0 : T * (b - 1 + x + p * (c + s)) + R * (a - x) + R * (e + x + p * (c + s) - 1) < p * (1 - s) + (d + y + p * (c + s) - 1) := by linarith
  have m1 := mul_lt_mul_of_pos_left m0 T0
  have r1 : ∀ t, T * (R * t) = t := fun t => by rw [← mul_assoc, hR, one_mul]
  have r2 : T * (p * (1 - s)) = p * (s * v) := by rw [k2, ← hT]; ring
  have kk : p * (s * v) = p * (c - v) := by rw [show s * v = c - v by linarith]
  have m2 : T * (T * (b - 1 + x + p * (c + s))) + (a - x) + (e + x + p * (c + s) - 1) + x + p * c + e + (1 - g) * d < p * (c - v) + 1 := by
    have := r1 (a - x); have := r1 (e + x + p * (c + s) - 1); linarith
  have u2 : c + s ≤ 141422/100000 := by nlinarith only [k3, sq_nonneg (c - s), c0, s0]
  have be0 : 1 - d - e < b - 1 + x + p * (c + s) := by linarith
  have T2 : T * (T * (p * (c - c * v))) = T * (p * (s * (1 - v))) := by
    have : T * (p * (c - c * v)) = p * ((c * T) * (1 - v)) := by ring
    rw [this, hT]
  have big : v ≤ 3/10 → 2 ≤ T * T := by
    intro q
    have h1 : 151/100 ≤ T := by
      by_contra q2; rw [not_le] at q2
      have := mul_lt_mul_of_pos_right q2 v0; nlinarith only [this, Tv, q, v0]
    nlinarith only [h1]
  rcases le_total 1 T with T1 | T1
  · have TT := mul_le_mul_of_nonneg_left al (show 0 ≤ T * T - 1 by nlinarith only [T1])
    have sg2 := mul_lt_mul_of_pos_left sg (mul_pos T0 T0)
    have m3 : p * (c + s - 1 + v) + (T * T - 2) * (1 - d - e) < g * d := by linarith
    have m4 : (1 - F0) * d ≤ p * (s - c) := by
      have t1 := mul_nonneg (sub_nonneg.2 T1) D0.le
      have t2 : 0 ≤ T * (b - 1 + x + p * (c + s)) := mul_nonneg T0.le (by linarith)
      linarith
    rw [hF] at m4 gd2
    rcases le_total v (1/5) with q | q
    · have w1 : 192/100 * v ≤ c := by
        rw [hc, le_div_iff₀ (by positivity)]; nlinarith only [v0, q, mul_nonneg v0.le (sub_nonneg.2 (show v ^ 2 ≤ 1/25 by nlinarith only [v0, q]))]
      have w2 : 253/100 * v ≤ c + s - 1 + v := by
        have : c + s - 1 + v = c * (1 - v) + v := by linarith
        rw [this]
        have := mul_le_mul w1 (show 4/5 ≤ 1 - v by linarith) (by norm_num) c0.le; linarith
      have w3 := mul_le_mul_of_nonneg_left w2 hp.le
      have w4 : (3:ℝ)/4 * d ≤ p * 1 + d * (504/10000) := by
        have := mul_le_mul_of_nonneg_left (show s - c ≤ 1 by linarith [le_one_r k3]) hp.le; linarith
      have w4' : 6997/10000 * d ≤ p := by
        have := mul_le_mul_of_nonneg_left (show s - c ≤ 1 by linarith [le_one_r k3]) hp.le; linarith
      have w5 := mul_le_mul_of_nonneg_right w4' v0.le
      have w6 : 15/100 ≤ (T * T - 2) * (v * v) := by
        have h1 : 48/100 ≤ T * v := by rw [Tv]; nlinarith only [v0, q]
        have h2 := mul_le_mul h1 h1 (by norm_num) (by linarith)
        have h3 : v * v ≤ 1/25 := by nlinarith only [v0, q]
        linarith
      have w7 := mul_le_mul_of_nonneg_left hL (show 0 ≤ T * T - 2 by
        by_contra q2; rw [not_le] at q2
        have := mul_nonneg (neg_nonneg.2 q2.le) (mul_nonneg v0.le v0.le); linarith)
      have w8 : d * (177/100 * v + (T * T - 2) * (100/283 * (H * H)) - H) < 0 := by linarith
      have w9 : 0 < 177/100 * v + (T * T - 2) * (100/283 * (H * H)) - H := by
        have h1 := mul_le_mul_of_nonneg_right w6 (mul_nonneg H0 H0)
        have h2 : 0 < (v * v) * (177/100 * v + (T * T - 2) * (100/283 * (H * H)) - H) := by
          have h3 : 0 < v * v := mul_pos v0 v0
          have h4 : 0 ≤ v * (1/5 - v) := mul_nonneg v0.le (by linarith)
          -- 1.77 v³ + 0.053 H² - v² H > 0
          have h5 : 0 < 177/100 * (v * v * v) + 5/100 * (H * H) - v * v * H := by
            have h6 : 5/100 * (H * H) + 5 * (v * v * (v * v)) ≥ v * v * H := by nlinarith only [sq_nonneg (H - 10 * (v * v))]
            have h7 : 5 * (v * v * (v * v)) ≤ v * v * v := by nlinarith only [mul_nonneg h3.le h4]
            have : 0 < v * v * v := mul_pos h3 v0
            linarith
          have : 0 ≤ H * H := mul_nonneg H0 H0
          linarith
        exact pos_of_mul_pos_right h2 (mul_pos v0 v0).le
      have := mul_pos hd w9; linarith
    · have Lq : 1 - d - e ≤ p * (c - c * v) := by linarith
      have w1 : v * p ≤ p * (c + s - 1 + v) + (T * T - 2) * (1 - d - e) ∧ 3/10 ≤ v ∨ v ≤ 4/10 ∧ v * p + p * (3/10) ≤ p * (c + s - 1 + v) + (T * T - 2) * (1 - d - e) := by
        rcases le_or_gt 2 (T * T) with q2 | q2
        · right
          have h1 : v ≤ 4/10 := by
            by_contra q3; rw [not_le] at q3
            have : T * v ≤ 42/100 := by rw [Tv]; nlinarith only [q3]
            have : T ≤ 105/100 := by
              by_contra q4; rw [not_le] at q4
              have := mul_lt_mul q4 q3.le (by norm_num) T0.le; linarith
            nlinarith only [this, q2, T0]
          have h2 : 3/10 ≤ c + s - 1 := by
            rw [hc, hs]
            have : 2 * v / (1 + v ^ 2) + (1 - v ^ 2) / (1 + v ^ 2) - 1 = (2 * v - 2 * v ^ 2) / (1 + v ^ 2) := by field_simp; ring
            rw [this, le_div_iff₀ (by positivity)]; nlinarith only [q, h1]
          have := mul_le_mul_of_nonneg_left h2 hp.le
          have := mul_nonneg (sub_nonneg.2 q2) hL0
          exact ⟨h1, by linarith⟩
        · left
          refine ⟨?_, by by_contra q3; rw [not_le] at q3; linarith [big q3.le]⟩
          have h1 := mul_le_mul_of_nonneg_left Lq (show 0 ≤ 2 - T * T by linarith)
          have h2 := mul_nonneg (show 0 ≤ T * T - 1 by nlinarith only [T1]) (hL0.trans Lq)
          linarith
      have q5 : v ≤ 415/1000 := by
        have : v ≤ T * v := by have := mul_le_mul_of_nonneg_right T1 v0.le; linarith
        nlinarith only [this, Tv, v0]
      have sc : s - c ≤ 54/100 := by
        rw [hc, hs, ← sub_div, div_le_iff₀ (by positivity)]; nlinarith only [q, v0]
      have m5 := mul_le_mul_of_nonneg_left sc hp.le
      rcases w1 with ⟨w1, q6⟩ | ⟨w0, w1⟩
      · have := mul_le_mul_of_nonneg_left q6 hp.le; linarith
      · have := mul_le_mul_of_nonneg_left q hp.le; linarith
  · have TT := mul_le_mul_of_nonneg_left be (show 0 ≤ 1 - T * T by nlinarith only [T1, T0])
    have m3 : T * (p * (s * (1 - v))) + p * v + x < g * d := by linarith
    have g : 2071/5000 ≤ v := by
      have : T * v ≤ v := by have := mul_le_mul_of_nonneg_right T1 v0.le; linarith
      nlinarith only [this, Tv, v0]
    have pu := mul_le_mul_of_nonneg_left u2 hp.le
    have t0 : 0 ≤ T * (p * (s * (1 - v))) := mul_nonneg T0.le (mul_nonneg hp.le (mul_nonneg s0.le (by linarith)))
    rw [hF] at gd2
    rcases le_total v (43/100) with q | q
    · have h1 : 94/100 ≤ T := by
        by_contra q2; rw [not_le] at q2
        have := mul_lt_mul_of_pos_right q2 v0; nlinarith only [this, Tv, q, g]
      have h2 : 68/100 ≤ s := by rw [hs, le_div_iff₀ (by positivity)]; nlinarith only [q, v0]
      have h3 := mul_le_mul h2 (show 57/100 ≤ 1 - v by linarith) (by norm_num) s0.le
      have h4 := mul_le_mul_of_nonneg_left h3 hp.le
      have h5 := mul_le_mul h1 h4 (by positivity) T0.le
      have := mul_le_mul_of_nonneg_left g hp.le
      linarith
    · have := mul_le_mul_of_nonneg_left q hp.le; linarith

/-- both pushed across -/
theorem down_FF {p c s a b d e x y T R : ℝ} (hp : 0 < p) (c0 : 0 < c) (s0 : 0 < s) (P1 : c ^ 2 + s ^ 2 = 1) (hd : 0 < d) (he : 0 < e) (T0 : 0 < T) (R0 : 0 < R)
    (al : a - x ≤ p * (c + s - 1)) (be : b - 1 + x + p * (c + s) ≤ p * (c + s - 1))
    (D : x + p * c + T * (d + y + p * (c + s) - 1) + e + (1 - F0) * d ≤ 1) (D0 : 0 < d + y + p * (c + s) - 1)
    (E : d + (1 - F0) * e + R * (e - 1 + y + p * (c + s)) ≤ x + p * c) (E0 : 0 < e - 1 + y + p * (c + s))
    (pa : p + a ≤ 1) (pb : p + b ≤ 1) (pd : p + d ≤ 1) (pe : p + e ≤ 1) (tot : 2 < a + b + p + d + e) : False := by
  have hF : F0 = 3003/10000 := rfl
  rw [hF] at D E
  have := mul_pos T0 D0; have := mul_pos R0 E0
  have u2 : c + s ≤ 141422/100000 := by nlinarith only [P1, sq_nonneg (c - s), c0, s0]
  have := mul_le_mul_of_nonneg_left u2 hp.le
  linarith
end Layout
end F5
