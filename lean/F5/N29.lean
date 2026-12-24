/- N29 by hand: A → P → R, A → Q → S on the x-axis and P → Q, R → S on the y-axis. Then total ≤ 2.
No computation with cells is used. -/
import F5.Nbr
namespace F5
namespace Layout

/-- half-angle parameter of a tilt in [0, 90°] -/
theorem half {c n : ℝ} (hc : 0 ≤ c) (hn : 0 ≤ n) (h1 : c ^ 2 + n ^ 2 = 1) :
    ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ c = (1 - x ^ 2) / (1 + x ^ 2) ∧ n = 2 * x / (1 + x ^ 2) := by
  have hd : 0 < 1 + c := by linarith
  refine ⟨n / (1 + c), by positivity, ?_, ?_, ?_⟩
  · rw [div_le_one hd]; nlinarith
  · have : n ^ 2 = (1 - c) * (1 + c) := by linarith
    have e : (n / (1 + c)) ^ 2 = (1 - c) / (1 + c) := by rw [div_pow, this]; field_simp
    rw [e]; field_simp; ring
  · have : n ^ 2 = (1 - c) * (1 + c) := by linarith
    have e : (n / (1 + c)) ^ 2 = (1 - c) / (1 + c) := by rw [div_pow, this]; field_simp
    rw [e]; field_simp; ring

/-- from a polynomial inequality in x to one in c, n -/
theorem lift {E P d : ℝ} (hd : 0 < d) (h : E * d = P) (hP : 0 ≤ P) : 0 ≤ E := by
  by_contra hc; rw [not_le] at hc; nlinarith

section trig
variable {c n : ℝ} (hc : 0 ≤ c) (hn : 0 ≤ n) (h1 : c ^ 2 + n ^ 2 = 1)
include hc hn h1

theorem t_La : n * (0.693 + 0.11 * (c + n - 1)) ≤ (c + n - 1) * c + n * (n - F0) := by
  obtain ⟨x, x0, x1, rfl, rfl⟩ := half hc hn h1
  have p := mul_nonneg x0 (p_La x x0 (by linarith))
  have hd : 0 < (1 + x ^ 2) ^ 2 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) p)
  unfold F0; field_simp; ring

theorem t_cubic : 0.41422 * (n + c) ≤ n ^ 3 + (0.693 + 0.11 * 0.41422) * c ^ 3 := by
  obtain ⟨x, x0, x1, rfl, rfl⟩ := half hc hn h1
  have hd : 0 < (1 + x ^ 2) ^ 3 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ (p_cubic x (by linarith) (by linarith))
  field_simp; ring

theorem t_psi (hF : F0 ≤ n) : (c + n - 1) * n ≤ 0.58 * ((c + n - 1) * c + n * (n - F0)) := by
  obtain ⟨x, x0, x1, rfl, rfl⟩ := half hc hn h1
  have hx : 3/20 ≤ x := by
    unfold F0 at hF; rw [le_div_iff₀ (by positivity)] at hF; nlinarith
  have p := mul_nonneg x0 (p_psi x hx (by linarith))
  have hd : 0 < (1 + x ^ 2) ^ 2 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) p)
  unfold F0; field_simp; ring

omit hc in
theorem small_x {x : ℝ} (x0 : 0 ≤ x) (x1 : x ≤ 1) (hn' : n = 2 * x / (1 + x ^ 2)) (hF : n ≤ F0) : x ≤ 4/25 := by
  rw [hn'] at hF; unfold F0 at hF; rw [div_le_iff₀ (by positivity)] at hF
  by_contra h; rw [not_le] at h; nlinarith

theorem t_small (hF : n ≤ F0) : n * (c + n - 1) + n * (F0 - n) ≤ 0.4 * ((c + n - 1) * c) := by
  obtain ⟨x, x0, x1, hcx, hnx⟩ := half hc hn h1
  have hx := small_x hn h1 x0 x1 hnx hF
  subst hcx; subst hnx
  have p := mul_nonneg x0 (p_small x (by linarith) hx)
  have hd : 0 < (1 + x ^ 2) ^ 2 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) p)
  unfold F0; field_simp; ring

theorem t_Lb (hF : n ≤ F0) : n * (0.6965 + 0.35 * n) ≤ (c + n - 1) * c + n * (n - F0) := by
  obtain ⟨x, x0, x1, hcx, hnx⟩ := half hc hn h1
  have hx := small_x hn h1 x0 x1 hnx hF
  subst hcx; subst hnx
  have p := mul_nonneg x0 (p_Lb x (by linarith) hx)
  have hd : 0 < (1 + x ^ 2) ^ 2 := by positivity
  apply sub_nonneg.1
  refine lift hd ?_ (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) p)
  unfold F0; field_simp; ring
end trig

/-- one side of case 1 -/
theorem side {p c n β K : ℝ} (hp : 0 < p) (hc : 0 ≤ c) (hn : 0 ≤ n) (h1 : c ^ 2 + n ^ 2 = 1) (b0 : 0 < β)
    (b1 : β ≤ p * (c + n - 1)) (h : n * β ≤ c * (K + p * n)) : β ≤ K + p * n + p * (1 - n) := by
  have hc0 : 0 < c := by
    rcases hc.lt_or_eq with g | g
    · exact g
    · rw [← g] at h h1; have : n = 1 := by nlinarith
      subst this; linarith
  have n1 : n ≤ 1 := by nlinarith
  have : c * β ≤ c * (K + p * n + p * (1 - n)) := by
    rcases le_total c n with g | g
    · have := mul_le_mul_of_nonneg_right g b0.le
      have := mul_nonneg hc (mul_nonneg hp.le (sub_nonneg.2 n1)); linarith
    · have e1 := mul_le_mul_of_nonneg_left b1 (sub_nonneg.2 g)
      have e2 : (c + n - 1) * (c - n) ≤ c * (1 - n) := by nlinarith [sq_nonneg (c - n)]
      have e3 := mul_le_mul_of_nonneg_left e2 hp.le
      nlinarith
  exact le_of_mul_le_mul_left this hc0

theorem case1 {p q r s a c1 n1 c2 n2 b1 b2 : ℝ} (hp : 0 < p) (hq : 0 < q)
    (hc1 : 0 ≤ c1) (hn1 : 0 ≤ n1) (u1 : c1 ^ 2 + n1 ^ 2 = 1) (hc2 : 0 ≤ c2) (hn2 : 0 ≤ n2) (u2 : c2 ^ 2 + n2 ^ 2 = 1)
    (o1 : 0 < b1) (o2 : 0 < b2) (l1 : b1 ≤ p * (c1 + n1 - 1)) (l2 : b2 ≤ q * (c2 + n2 - 1))
    (T : 2 < a + p + q + r + s) (B : a < b1 + b2)
    (H1 : c1 * r + n1 * b1 ≤ c1 * (1 - p - q + p * n1)) (H2 : n2 * (s + p + q - q * c2) + c2 * b2 ≤ n2) : False := by
  have k1 := side (K := 1 - p - q - r) hp hc1 hn1 u1 o1 l1 (by linarith)
  have k2 := side (c := n2) (n := c2) (K := 1 - p - q - s) hq hn2 hc2 (by linarith) o2 (by linarith) (by linarith)
  linarith

/-- the bound for one neighbour in case 2: either 0.58 x or 0.4 m -/
theorem psi {p c n β x m : ℝ} (hp : 0 < p) (hc : 0 ≤ c) (hn : 0 ≤ n) (h1 : c ^ 2 + n ^ 2 = 1) (b0 : 0 < β)
    (b1 : β ≤ p * (c + n - 1)) (h : c * β ≤ n * (x + p * (F0 - n))) (hx : x ≤ m) (hm : p * (c + n - 1) ≤ m) (m0 : 0 < m) :
    β ≤ 0.58 * x ∨ β ≤ 0.4 * m := by
  have hh : 0 < c + n - 1 := by
    by_contra g; rw [not_lt] at g; nlinarith
  have hc0 : 0 < c := by
    rcases hc.lt_or_eq with g | g
    · exact g
    · rw [← g] at hh h1; nlinarith
  rcases le_total F0 n with g | g
  · left
    have t := t_psi hc hn h1 g
    have hF : 0 < F0 := by unfold F0; norm_num
    have hn0 : 0 < n := by linarith
    -- β (h c + n (n-F)) ≤ h n x
    have e1 : β * ((c + n - 1) * c + n * (n - F0)) ≤ (c + n - 1) * n * x := by
      nlinarith [mul_le_mul_of_nonneg_left h hh.le, mul_le_mul_of_nonneg_right b1 (mul_nonneg hn (sub_nonneg.2 g))]
    have D : 0 < (c + n - 1) * c + n * (n - F0) := by nlinarith [mul_pos hh hc0, mul_nonneg hn (sub_nonneg.2 g)]
    have x0 : 0 < x := by
      by_contra g2; rw [not_lt] at g2
      nlinarith [mul_pos b0 D, mul_nonneg (mul_pos hh hn0).le (neg_nonneg.2 g2)]
    have e2 := mul_le_mul_of_nonneg_right t x0.le
    have : ((c + n - 1) * c + n * (n - F0)) * β ≤ ((c + n - 1) * c + n * (n - F0)) * (0.58 * x) := by linarith
    exact le_of_mul_le_mul_left this D
  · right
    have t := t_small hc hn h1 g
    have e1 : ((c + n - 1) * c) * β ≤ (n * (c + n - 1) + n * (F0 - n)) * m := by
      nlinarith [mul_le_mul_of_nonneg_left h hh.le, mul_le_mul_of_nonneg_left hx (mul_nonneg hn hh.le),
        mul_le_mul_of_nonneg_left hm (mul_nonneg hn (sub_nonneg.2 g))]
    have e2 := mul_le_mul_of_nonneg_right t m0.le
    exact le_of_mul_le_mul_left (show ((c + n - 1) * c) * β ≤ ((c + n - 1) * c) * (0.4 * m) by linarith) (mul_pos hh hc0)

theorem case2 {p q r s a c1 n1 c2 n2 b1 b2 : ℝ} (hp : 0 < p) (hq : 0 < q)
    (hc1 : 0 ≤ c1) (hn1 : 0 ≤ n1) (u1 : c1 ^ 2 + n1 ^ 2 = 1) (hc2 : 0 ≤ c2) (hn2 : 0 ≤ n2) (u2 : c2 ^ 2 + n2 ^ 2 = 1)
    (o1 : 0 < b1) (o2 : 0 < b2) (l1 : b1 ≤ p * (c1 + n1 - 1)) (l2 : b2 ≤ q * (c2 + n2 - 1)) (a0 : 0 < a)
    (T : 2 < a + p + q + r + s) (B : a < b1 + b2) (Bp : p * (c1 + n1 - 1) < b1 + b2) (Bq : q * (c2 + n2 - 1) < b1 + b2)
    (qr : q + r ≤ 1) (ps : p + s ≤ 1) (pq : p + q ≤ 1) (rs : r + s ≤ 1)
    (H1 : c1 * b1 ≤ n1 * (1 - r - s + F0 * r - p * n1)) (H2 : n2 * b2 ≤ c2 * (1 - r - s + F0 * s - q * c2)) : False := by
  have hF : F0 = 0.3003 := by unfold F0; norm_num
  have k1 := psi (x := 1 - r - s + F0 * (r - p)) (m := b1 + b2) hp hc1 hn1 u1 o1 l1 (by linarith)
    (by rw [hF]; linarith) Bp.le (by linarith)
  have k2 := psi (c := n2) (n := c2) (x := 1 - r - s + F0 * (s - q)) (m := b1 + b2) hq hn2 hc2 (by linarith) o2 (by linarith)
    (by linarith) (by rw [hF]; linarith) (by linarith) (by linarith)
  rw [hF] at k1 k2
  rcases k1 with k1 | k1 <;> rcases k2 with k2 | k2 <;> linarith

/-- the final contradiction of case 3 -/
theorem case3_core {p a c1 n1 c2 n2 b : ℝ} (hp : 0 < p) (a0 : 0 < a)
    (hc1 : 0 ≤ c1) (hn1 : 0 ≤ n1) (u1 : c1 ^ 2 + n1 ^ 2 = 1) (hc2 : 0 ≤ c2) (hn2 : 0 ≤ n2) (u2 : c2 ^ 2 + n2 ^ 2 = 1)
    (o1 : 0 < b) (l1 : b ≤ p * (c1 + n1 - 1)) (X1 : n2 ^ 3 * p + c2 ^ 3 * a < (c2 + n2) * b)
    (X2 : c1 * b ≤ n1 * (a + (F0 - n1) * p)) (X3 : c2 * (p * (c1 + n1 - 1) - b) < n2 * a) : False := by
  have hh : 0 < c1 + n1 - 1 := by
    by_contra g; rw [not_lt] at g; nlinarith
  have hn0 : 0 < n1 := by
    rcases hn1.lt_or_eq with g | g
    · exact g
    · rw [← g] at hh u1; nlinarith
  have hh2 : c1 + n1 - 1 ≤ 0.41422 := by nlinarith [sq_nonneg (c1 - n1)]
  have c3 : 0 ≤ c2 ^ 3 := by positivity
  have n3 : 0 ≤ n2 ^ 3 := by positivity
  have La := t_La hc1 hn1 u1
  rcases le_or_gt 0 (n2 ^ 3 + c2 ^ 3 * (n1 - F0)) with E | E
  · -- eliminate a
    have e1 : n1 * p * (n2 ^ 3 + c2 ^ 3 * (n1 - F0)) < b * (n1 * (c2 + n2) - c1 * c2 ^ 3) := by
      nlinarith [mul_le_mul_of_nonneg_left X2 c3, mul_lt_mul_of_pos_left X1 hn0]
    have e2 : 0 < n1 * (c2 + n2) - c1 * c2 ^ 3 := by
      by_contra g; rw [not_lt] at g
      have := mul_nonneg (mul_pos hn0 hp).le E
      nlinarith [mul_nonneg o1.le (neg_nonneg.2 g)]
    have e3 := mul_le_mul_of_nonneg_right l1 e2.le
    have e4 : n1 * (n2 ^ 3 + c2 ^ 3 * (n1 - F0)) < (c1 + n1 - 1) * (n1 * (c2 + n2) - c1 * c2 ^ 3) := by
      have : p * (n1 * (n2 ^ 3 + c2 ^ 3 * (n1 - F0))) < p * ((c1 + n1 - 1) * (n1 * (c2 + n2) - c1 * c2 ^ 3)) := by linarith
      exact lt_of_mul_lt_mul_left this hp.le
    have e5 := mul_le_mul_of_nonneg_left La c3
    have e6 : n1 * (n2 ^ 3 + c2 ^ 3 * (0.693 + 0.11 * (c1 + n1 - 1))) < n1 * ((c1 + n1 - 1) * (c2 + n2)) := by linarith
    have e7 := lt_of_mul_lt_mul_left e6 hn0.le
    have cub := t_cubic hc2 hn2 u2
    have c2l : c2 ^ 3 ≤ c2 := by
      have : c2 ≤ 1 := by nlinarith
      have h2 : c2 ^ 2 ≤ 1 := by nlinarith
      nlinarith
    nlinarith [mul_nonneg (sub_nonneg.2 hh2) (show 0 ≤ (c2 + n2) - 0.11 * c2 ^ 3 by linarith)]
  · have hF : F0 = 3003/10000 := rfl
    have hc0 : 0 < c2 := by
      rcases hc2.lt_or_eq with g | g
      · exact g
      · rw [← g] at E; norm_num at E; linarith
    have hnF : n1 ≤ F0 := by
      by_contra g; rw [not_le] at g
      nlinarith [mul_nonneg c3 (sub_nonneg.2 g.le)]
    have Lb := t_Lb hc1 hn1 u1 hnF
    have hc1' : c1 ≤ 1 := by nlinarith
    have hhm : c1 + n1 - 1 ≤ n1 - n1 ^ 2 / 2 := by nlinarith [sq_nonneg (1 - c1)]
    obtain ⟨v, hv⟩ : ∃ v, v = n2 / c2 := ⟨_, rfl⟩
    have hv2 : n2 = v * c2 := by rw [hv]; field_simp
    have v0 : 0 ≤ v := by rw [hv]; positivity
    have cc : c2 ^ 2 * (1 + v ^ 2) = 1 := by rw [hv2] at u2; linarith
    have c3p : 0 < c2 ^ 3 := by positivity
    have hr : v ^ 3 + n1 ≤ 3003/10000 := by
      rw [hv2] at E
      have : c2 ^ 3 * (v ^ 3 + n1 - F0) < c2 ^ 3 * 0 := by linarith
      have := lt_of_mul_lt_mul_left this c3p.le
      linarith
    have v1 : v ≤ 7/10 := by
      by_contra g; rw [not_le] at g
      have := pow_lt_pow_left₀ g (by norm_num) (n := 3) (by norm_num)
      norm_num at this; linarith
    -- a in terms of v
    have Y1 : v ^ 3 * p + a < (1 + v) * (1 + v ^ 2) * b := by
      have : c2 ^ 3 * (v ^ 3 * p + a) < c2 ^ 3 * ((1 + v) * (1 + v ^ 2) * b) := by
        have e : c2 ^ 3 * ((1 + v) * (1 + v ^ 2) * b) = (c2 + n2) * b * (c2 ^ 2 * (1 + v ^ 2)) := by rw [hv2]; ring
        rw [e, cc, mul_one]
        have : c2 ^ 3 * (v ^ 3 * p + a) = n2 ^ 3 * p + c2 ^ 3 * a := by rw [hv2]; ring
        rw [this]; exact X1
      exact lt_of_mul_lt_mul_left this c3p.le
    have Y3 : p * (c1 + n1 - 1) - b < v * a := by
      have : c2 * (p * (c1 + n1 - 1) - b) < c2 * (v * a) := by
        have e : c2 * (v * a) = n2 * a := by rw [hv2]; ring
        rw [e]; exact X3
      exact lt_of_mul_lt_mul_left this hc2
    have two := p_two v n1 v0 v1 hn1 (by linarith) hr
    have pol : ((1 + v) * (1 + v ^ 2) * (n1 - n1 ^ 2 / 2) - v ^ 3) * (v + n1) ≤ (0.6965 + 0.35 * n1) * n1 := by
      apply sub_nonneg.1; refine two.trans (le_of_eq ?_); ring
    have w0 : 0 ≤ (1 + v) * (1 + v ^ 2) := by positivity
    have a1 : a < ((1 + v) * (1 + v ^ 2) * (n1 - n1 ^ 2 / 2) - v ^ 3) * p := by
      have g1 := mul_le_mul_of_nonneg_left l1 w0
      have g2 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hhm hp.le) w0
      linarith
    -- lower bound for a
    have a2 : n1 * (0.6965 + 0.35 * n1) * p ≤ a * (v + n1) := by
      have g1 := mul_le_mul_of_nonneg_left Lb hp.le
      have g2 := mul_le_mul_of_nonneg_left Y3.le hc1
      have g3 := mul_le_mul_of_nonneg_right hc1' (mul_nonneg v0 a0.le)
      nlinarith
    have g4 := mul_lt_mul_of_pos_right a1 (show 0 < v + n1 by linarith)
    have g5 := mul_le_mul_of_nonneg_right pol hp.le
    linarith

theorem case3 {p q r s a c1 n1 c2 n2 b1 b2 : ℝ} (hp : 0 < p) (hq : 0 < q) (a0 : 0 < a)
    (hc1 : 0 ≤ c1) (hn1 : 0 ≤ n1) (u1 : c1 ^ 2 + n1 ^ 2 = 1) (hc2 : 0 ≤ c2) (hn2 : 0 ≤ n2) (u2 : c2 ^ 2 + n2 ^ 2 = 1)
    (o1 : 0 < b1) (l1 : b1 ≤ p * (c1 + n1 - 1))
    (T : 2 < a + p + q + r + s) (Bp : p * (c1 + n1 - 1) < b1 + b2)
    (qr : q + r ≤ 1) (rs : r + s ≤ 1) (pq : p + q ≤ 1)
    (qr' : (c2 + n2) * r + q * (1 + c2 * n2) ≤ c2 + n2)
    (z1 : a + p + r ≤ 1 + b1) (z2 : a + q + s ≤ 1 + b2)
    (H1 : c1 * b1 ≤ n1 * (1 - r - s + F0 * r - p * n1)) (H2 : n2 * (s + p + q - q * c2) + c2 * b2 ≤ n2) : False := by
  have hF : F0 = 3003/10000 := rfl
  have v1 : 1 ≤ c2 + n2 := by nlinarith [mul_nonneg hc2 hn2]
  have hc2' : c2 ≤ 1 := by nlinarith
  have z2' := mul_le_mul_of_nonneg_left z2 hc2
  have T' := mul_lt_mul_of_pos_left T (show 0 < c2 + n2 by linarith)
  have z1' := mul_le_mul_of_nonneg_left z1 (show 0 ≤ c2 + n2 by linarith)
  -- two consequences
  have A : q < n2 * a + c2 * p := by nlinarith
  have B : n2 * p + c2 * a - n2 * c2 * q < (c2 + n2) * b1 := by nlinarith
  have X1 : n2 ^ 3 * p + c2 ^ 3 * a < (c2 + n2) * b1 := by
    have e := mul_le_mul_of_nonneg_left A.le (mul_nonneg hn2 hc2)
    have e1 : n2 * p * (c2 ^ 2 + n2 ^ 2) = n2 * p * 1 := by rw [u2]
    have e2 : c2 * a * (c2 ^ 2 + n2 ^ 2) = c2 * a * 1 := by rw [u2]
    nlinarith
  have X2 : c1 * b1 ≤ n1 * (a + (F0 - n1) * p) := by
    have : 1 - r - s + F0 * r - p * n1 ≤ a + (F0 - n1) * p := by rw [hF]; nlinarith
    exact H1.trans (mul_le_mul_of_nonneg_left this hn1)
  have X3 : c2 * (p * (c1 + n1 - 1) - b1) < n2 * a := by
    -- c2 b2 ≤ n2 (1 - p - s) - n2 q (1 - c2) ≤ n2 a, and p h - b1 < b2
    have g1 : c2 * b2 ≤ n2 * a - n2 * (q * (1 - c2)) - n2 * (a - (1 - p - s)) := by linarith
    have g2 := mul_nonneg hn2 (mul_nonneg hq.le (sub_nonneg.2 hc2'))
    have g3 := mul_nonneg hn2 (show 0 ≤ a - (1 - p - s) by linarith)
    rcases hc2.lt_or_eq with g | g
    · have := mul_lt_mul_of_pos_left (show p * (c1 + n1 - 1) - b1 < b2 by linarith) g
      linarith
    · have : n2 = 1 := by rw [← g] at u2; nlinarith
      rw [← g, this]; linarith
  exact case3_core hp a0 hc1 hn1 u1 hc2 hn2 u2 o1 l1 X1 X2 X3

/-- **N29.** -/
theorem n29_of (L : Layout) (hL : L.Disjoint) {A P Q R S : Fin 5} (hPQ : P ≠ Q) (hPR : P ≠ R) (hPS : P ≠ S) (hQR : Q ≠ R)
    (hQS : Q ≠ S) (hRS : R ≠ S) (h1 : L.Sched false A P) (h2 : L.Sched false P R) (h3 : L.Sched false A Q)
    (h4 : L.Sched false Q S) (h5 : L.Sched true P Q) (h6 : L.Sched true R S) :
    L.s A + L.s P + L.s Q + L.s R + L.s S ≤ 2 := by
  by_contra hT
  rw [not_le] at hT
  have G := geo L hL
  have qr := G.pair Q R hQR; have ps := G.pair P S hPS; have pq := G.pair P Q hPQ; have rs := G.pair R S hRS
  have pr := G.pair P R hPR; have qs := G.pair Q S hQS
  have a0 := L.s_pos A; have p0 := L.s_pos P; have q0 := L.s_pos Q; have r0 := L.s_pos R; have s0 := L.s_pos S
  have xA := L.low false A; have xR := L.high false R; have xS := L.high false S
  have cP := L.c_nonneg P; have nP := L.n_nonneg P; have uP := L.unit P
  have cQ := L.c_nonneg Q; have nQ := L.n_nonneg Q; have uQ := L.unit Q
  have vP := L.one_le_u P; have vQ := L.one_le_u Q
  have l31 := G.l3 Q R hQR; have l32 := G.l3 P S hPS
  have fR := mul_nonneg r0.le (L.phi_nonneg R); have fS := mul_nonneg s0.le (L.phi_nonneg S)
  have h1' := h1; have h2' := h2; have h3' := h3; have h4' := h4; have h5' := h5; have h6' := h6
  unfold Sched u at h1' h2' h3' h4' h5' h6'
  unfold u at vP vQ
  -- overlaps
  have ob1 : L.ov P R ≤ L.s P * (L.u P - 1) := by unfold ov u; nlinarith
  have ob2 : L.ov Q S ≤ L.s Q * (L.u Q - 1) := by unfold ov u; nlinarith
  have oa1 : L.s A ≤ L.pos false P + L.s P * (L.u P - 1) := by unfold u; nlinarith
  have oa2 : L.s A ≤ L.pos false Q + L.s Q * (L.u Q - 1) := by unfold u; nlinarith
  have op1 : 0 < L.ov P R := by unfold ov u at *; linarith
  have op2 : 0 < L.ov Q S := by unfold ov u at *; linarith
  have yP := L.low true P; have yR0 := L.low true R; have yQ := L.high true Q; have yS := L.high true S
  have z1 : L.s A + L.s P + L.s R ≤ 1 + L.ov P R := by unfold ov u at *; linarith
  have z2 : L.s A + L.s Q + L.s S ≤ 1 + L.ov Q S := by unfold ov u at *; linarith
  have B : L.s A < L.ov P R + L.ov Q S := by linarith
  have Bp : L.s P * (L.c P + L.n P - 1) < L.ov P R + L.ov Q S := by
    have e : L.s P * (L.c P + L.n P - 1) + L.pos false P + L.s A < L.ov P R + L.ov Q S + L.s A := by
      unfold ov u at *; linarith
    have := L.low false P; linarith
  have Bq : L.s Q * (L.c Q + L.n Q - 1) < L.ov P R + L.ov Q S := by
    have e : L.s Q * (L.c Q + L.n Q - 1) + L.pos false Q + L.s A < L.ov P R + L.ov Q S + L.s A := by
      unfold ov u at *; linarith
    have := L.low false Q; linarith
  have lP : L.ov P R ≤ L.s P * (L.c P + L.n P - 1) := ob1
  have lQ : L.ov Q S ≤ L.s Q * (L.c Q + L.n Q - 1) := ob2
  have k3 : (L.c Q + L.n Q) * L.s R + L.s Q * (1 + L.c Q * L.n Q) ≤ L.c Q + L.n Q := by
    have e := one_add_phi L Q
    have : L.s Q * ((1 + L.c Q * L.n Q) / L.u Q) + L.s R ≤ 1 := by rw [← e]; linarith
    have hu : 0 < L.u Q := by unfold u; linarith
    have e2 : L.s Q * ((1 + L.c Q * L.n Q) / L.u Q) * L.u Q = L.s Q * (1 + L.c Q * L.n Q) := by field_simp
    have := mul_le_mul_of_nonneg_right this hu.le
    unfold u at *; linarith
  have k4 : (L.n P + L.c P) * L.s S + L.s P * (1 + L.n P * L.c P) ≤ L.n P + L.c P := by
    have e := one_add_phi L P
    have : L.s P * ((1 + L.c P * L.n P) / L.u P) + L.s S ≤ 1 := by rw [← e]; linarith
    have hu : 0 < L.u P := by unfold u; linarith
    have e2 : L.s P * ((1 + L.c P * L.n P) / L.u P) * L.u P = L.s P * (1 + L.c P * L.n P) := by field_simp
    have := mul_le_mul_of_nonneg_right this hu.le
    unfold u at *; linarith
  have NP := nbr L hL P R hPR h2 op1 ob1
  have NQ := nbr L hL Q S hQS h4 op2 ob2
  have hF : F0 = 3003/10000 := rfl
  unfold Above Below yR u at NP NQ
  rcases NP with ⟨a1, a2⟩ | ⟨a1, a2⟩ <;> rcases NQ with ⟨d1, d2⟩ | ⟨d1, d2⟩
  · -- both above
    refine case3 (r := L.s R) (s := L.s S) (a := L.s A) p0 q0 a0 cP nP uP cQ nQ uQ op1 lP (by linarith) Bp qr rs pq k3 z1 z2 ?_ ?_
    · refine a1.trans (mul_le_mul_of_nonneg_left ?_ nP); linarith
    · have := mul_le_mul_of_nonneg_left (show L.s S + L.s P + L.s Q - L.s Q * L.c Q ≤ L.s S + (L.pos true Q + L.s Q * L.n Q) by linarith) nQ
      linarith
  · -- R above, S below
    refine case2 (r := L.s R) (s := L.s S) (a := L.s A) p0 q0 cP nP uP cQ nQ uQ op1 op2 lP lQ a0 (by linarith) B Bp Bq qr ps pq rs ?_ ?_
    · refine a1.trans (mul_le_mul_of_nonneg_left ?_ nP); linarith
    · refine d1.trans (mul_le_mul_of_nonneg_left ?_ cQ); linarith
  · -- R below, S above
    refine case1 (r := L.s R) (s := L.s S) (a := L.s A) p0 q0 cP nP uP cQ nQ uQ op1 op2 lP lQ (by linarith) B ?_ ?_
    · refine a2.trans (mul_le_mul_of_nonneg_left ?_ cP); linarith
    · have := mul_le_mul_of_nonneg_left (show L.s S + L.s P + L.s Q - L.s Q * L.c Q ≤ L.s S + (L.pos true Q + L.s Q * L.n Q) by linarith) nQ
      linarith
  · -- both below: the mirror image of the first case, with P, R exchanged with Q, S
    refine case3 (p := L.s Q) (q := L.s P) (r := L.s S) (s := L.s R) (a := L.s A) (c1 := L.n Q) (n1 := L.c Q) (c2 := L.n P) (n2 := L.c P) (b1 := L.ov Q S) (b2 := L.ov P R)
      q0 p0 a0 nQ cQ (by linarith) nP cP (by linarith) op2 (by linarith) (by linarith) (by linarith) ps (by linarith) (by linarith) k4 (by linarith) (by linarith) ?_ ?_
    · refine d1.trans (mul_le_mul_of_nonneg_left ?_ cQ); linarith
    · have := mul_le_mul_of_nonneg_left (show L.pos true P + L.s P * L.n P ≤ 1 - L.s Q - L.s P + L.s P * L.n P by linarith) cP
      linarith

/-- **f(5) ≤ 2, up to one shape.** N30 is proved in `N30.lean`. -/
theorem f5_le_two_of_n30 (n30 : ∀ L : Layout, L.Disjoint → N30 L.Sched → L.total ≤ 2)
    (L : Layout) (hL : L.Disjoint) : L.total ≤ 2 := by
  refine f5_le_two_of_shapes (fun M hM h => ?_) n30 L hL
  obtain ⟨e1, e2, e3, e4, e5, e6⟩ := h
  have := n29_of M hM (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) e1 e2 e3 e4 e5 e6
  unfold total; linarith

#print axioms f5_le_two_of_n30
end Layout
end F5
