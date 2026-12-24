/- The separating line of the squares A (below) and D (above) when it leans away from the wall. Hand proof.
`v`, `w` are the half-angle parameters of A and D: K = 2v/(1+v²), N = (1-v²)/(1+v²) and C = 2w/(1+w²), S = (1-w²)/(1+w²). -/
import F5.Nbr
import F5.N29
namespace F5
namespace Layout

theorem half' {K N : ℝ} (hK : 0 ≤ K) (hN : 0 ≤ N) (h1 : K ^ 2 + N ^ 2 = 1) :
    ∃ v, 0 ≤ v ∧ v ≤ 1 ∧ K = 2 * v / (1 + v ^ 2) ∧ N = (1 - v ^ 2) / (1 + v ^ 2) := by
  obtain ⟨x, h0, h2, h3, h4⟩ := half hN hK (by linarith)
  exact ⟨x, h0, h2, h4, h3⟩

theorem hv_a {v K N : ℝ} (hK : K = 2 * v / (1 + v ^ 2)) (hN : N = (1 - v ^ 2) / (1 + v ^ 2)) :
    K = v * (1 + N) ∧ 1 - N = v * K ∧ K ^ 2 + N ^ 2 = 1 := by
  subst hK; subst hN
  have : 0 < 1 + v ^ 2 := by positivity
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring

theorem le_one_l {K N : ℝ} (h1 : K ^ 2 + N ^ 2 = 1) : K ≤ 1 := by nlinarith [sq_nonneg N]
theorem le_one_r {K N : ℝ} (h1 : K ^ 2 + N ^ 2 = 1) : N ≤ 1 := by nlinarith [sq_nonneg K]
theorem one_le_add {K N : ℝ} (hK : 0 ≤ K) (hN : 0 ≤ N) (h1 : K ^ 2 + N ^ 2 = 1) : 1 ≤ K + N := by
  have := mul_nonneg hK hN; nlinarith

theorem kl1 {v w K N C S : ℝ} (v1 : v ≤ 1) (w0 : 0 ≤ w) (w1 : w ≤ 1) (h : w ≤ v)
    (hK : K = 2 * v / (1 + v ^ 2)) (hN : N = (1 - v ^ 2) / (1 + v ^ 2)) (hC : C = 2 * w / (1 + w ^ 2)) (hS : S = (1 - w ^ 2) / (1 + w ^ 2)) :
    w * (C + S) ≤ K * C + S * N - S + S * v := by
  have hd : 0 < (1 + v ^ 2) * (1 + w ^ 2) := by positivity
  have v0 := w0.trans h
  have e : 0 ≤ (v - w) * ((1 - v) ^ 2 + w * (1 - w) + w * (1 - w * v ^ 2)) := by
    have : w * v ^ 2 ≤ 1 := by nlinarith [mul_nonneg v0 v0, mul_le_mul v1 v1 v0 zero_le_one]
    have := mul_nonneg w0 (sub_nonneg.2 this); have := mul_nonneg w0 (sub_nonneg.2 w1)
    exact mul_nonneg (sub_nonneg.2 h) (by positivity)
  apply sub_nonneg.1
  refine lift hd ?_ e
  subst hK; subst hN; subst hC; subst hS
  field_simp; ring

theorem kl2 {v w K N C S : ℝ} (v0 : 0 ≤ v) (v1 : v ≤ 1) (h : v ≤ w)
    (hK : K = 2 * v / (1 + v ^ 2)) (hN : N = (1 - v ^ 2) / (1 + v ^ 2)) (hC : C = 2 * w / (1 + w ^ 2)) (hS : S = (1 - w ^ 2) / (1 + w ^ 2)) :
    w * (C + S) ≤ K * C + N * C + S * N - S - S * N * v := by
  have hd : 0 < (1 + v ^ 2) * (1 + w ^ 2) := by positivity
  have w0 := v0.trans h
  have e : 0 ≤ (w - v) * ((1 - w) ^ 2 + 2 * w * v + v * (1 - v) + v + v ^ 2 * w ^ 2) := by
    have := mul_nonneg v0 (sub_nonneg.2 v1)
    exact mul_nonneg (sub_nonneg.2 h) (by positivity)
  apply sub_nonneg.1
  refine lift hd ?_ e
  subst hK; subst hN; subst hC; subst hS
  field_simp; ring


/-- what is needed later about the squares A and D -/
def AD (a d C S w x β e : ℝ) : Prop :=
  a - β ≤ d * (C + S - 1) ∧ a < d * S + x ∧
    (e ≤ (1 - S) * d → w * (C + S) * (a - β) ≤ S * ((1 - S) * d - e)) ∧ ((1 - S) * d < e → a < β)

theorem kH {C S w : ℝ} (w0 : 0 ≤ w) (S1 : S ≤ 1) (C1 : C ≤ 1) (c1 : C = w * (1 + S)) (c2 : 1 - S = w * C) (c3 : C ^ 2 + S ^ 2 = 1) :
    S * (1 - S) ≤ w * (C + S) * (C + S - 1) := by
  have h := mul_nonneg w0 (mul_nonneg (sub_nonneg.2 S1) (sub_nonneg.2 C1))
  have e : w * (C + S) * (C + S - 1) - S * (1 - S) = w * ((1 - S) * (1 - C)) + w * (C ^ 2 + S ^ 2 - 1) + S * (w * C - (1 - S)) := by ring
  rw [c3, ← c2] at e
  linarith

theorem ad_of {a d C S w x β e : ℝ} (ha : 0 < a) (hd : 0 < d) (he : 0 ≤ e) (w0 : 0 ≤ w)
    (C0 : 0 ≤ C) (S0 : 0 ≤ S) (C1 : C ≤ 1) (S1 : S ≤ 1) (c1 : C = w * (1 + S)) (c2 : 1 - S = w * C) (c3 : C ^ 2 + S ^ 2 = 1)
    (hx0 : 0 ≤ x) (hx : x < β) (T0 : a * (w * (C + S)) + S * β < S * ((1 - S) * d - e) + C * x) : AD a d C S w x β e := by
  have hβ : 0 < β := by linarith
  have kpos : 0 < w * (C + S) := by
    rcases w0.lt_or_eq with g | g
    · refine mul_pos g ?_
      rcases C0.lt_or_eq with q | q
      · linarith
      · rw [← q] at c3; nlinarith
    · exfalso
      rw [← g] at c1 T0; rw [zero_mul] at c1; rw [c1] at c2 T0
      have : S = 1 := by linarith
      rw [this] at T0; linarith
  have cc : C ≤ w * (C + S) + S := by
    have : w * (C + S) + S - C = (1 - C) + w * S + (w * C - (1 - S)) := by ring
    have := mul_nonneg w0 S0
    linarith
  have p1 := mul_le_mul_of_nonneg_left hx.le C0
  have p2 := mul_le_mul_of_nonneg_right cc hβ.le
  have B : w * (C + S) * (a - β) ≤ S * ((1 - S) * d - e) := by linarith
  have k := mul_le_mul_of_nonneg_right (kH w0 S1 C1 c1 c2 c3) hd.le
  have Se := mul_nonneg S0 he
  refine ⟨?_, ?_, fun _ => B, fun h => ?_⟩
  · refine le_of_mul_le_mul_left (?_ : w * (C + S) * (a - β) ≤ w * (C + S) * (d * (C + S - 1))) kpos
    linarith
  · by_contra h; rw [not_lt] at h
    have p3 := mul_le_mul_of_nonneg_right cc hx0
    have p4 := mul_le_mul_of_nonneg_left hx.le S0
    have e2 : 1 - S ≤ w * (C + S) := by have := mul_nonneg w0 S0; linarith
    have p5 := mul_le_mul_of_nonneg_right e2 (mul_nonneg hd.le S0)
    have p6 := mul_le_mul_of_nonneg_left (show d * S ≤ a - x by linarith) kpos.le
    linarith
  · by_contra g; rw [not_lt] at g
    have p7 : 0 ≤ w * (C + S) * (a - β) := mul_nonneg kpos.le (by linarith)
    have p8 := mul_nonneg S0 (sub_pos.2 h).le
    linarith

/-- A's top vertex lies left of D's left vertex: the normal of A's upper right edge. -/
theorem ad_edge {a d K N C S v w x β e : ℝ} (ha : 0 < a) (hd : 0 < d) (he : 0 ≤ e) (v0 : 0 ≤ v) (w0 : 0 ≤ w) (h : w ≤ v)
    (K0 : 0 ≤ K) (N0 : 0 < N) (K1 : K ≤ 1) (N1 : N ≤ 1) (C0 : 0 ≤ C) (S0 : 0 ≤ S) (C1 : C ≤ 1) (S1 : S ≤ 1) (NS : N ≤ S) (CK : C ≤ K)
    (k1 : K = v * (1 + N)) (k2 : 1 - N = v * K) (k3 : K ^ 2 + N ^ 2 = 1) (c1 : C = w * (1 + S)) (c2 : 1 - S = w * C) (c3 : C ^ 2 + S ^ 2 = 1)
    (aK : a * K ≤ x) (hx : x < β)
    (D2 : a * (v * (K + N)) + N * β < N * ((1 - S) * d - e) + K * x) : AD a d C S w x β e := by
  have aK0 := mul_nonneg ha.le K0
  have hβ : 0 < β := by linarith
  have U1 : 1 ≤ K + N := by
    have : (K + N) ^ 2 = 1 + 2 * (K * N) := by linarith
    have := mul_nonneg K0 N0.le; nlinarith
  have UC : 1 ≤ C + S := by
    have : (C + S) ^ 2 = 1 + 2 * (C * S) := by linarith
    have := mul_nonneg C0 S0; nlinarith
  have k0 : 0 < v * (K + N) := by
    rcases v0.lt_or_eq with g | g
    · exact mul_pos g (by linarith)
    · exfalso
      rw [← g, zero_mul] at k1; rw [← g] at h
      have : w = 0 := le_antisymm h w0
      rw [this, zero_mul] at c1
      rw [k1, ← g] at D2
      have s1 : S = 1 := by rw [c1] at c2; linarith
      rw [s1] at D2
      have := mul_nonneg N0.le he; have := mul_pos N0 hβ; linarith
  have NK : 1 - N ≤ v * (K + N) := by have := mul_nonneg v0 N0.le; linarith
  have kk0 : 1 - S ≤ w * (C + S) := by have := mul_nonneg w0 S0; linarith
  have S00 : 0 < S := lt_of_lt_of_le N0 NS
  have vN : v * N = K - v := by linarith
  have v1 : v ≤ 1 := by
    have : v * (1 + N) ≤ 1 * (1 + N) := by linarith
    exact le_of_mul_le_mul_right this (by linarith)
  have cmp : N * (w * (C + S)) ≤ S * (v * (K + N)) := by
    have e1 : w * (C + S) = 1 - S + w * S := by rw [c2]; ring
    have e2 : v * (K + N) = 1 - N + v * N := by rw [k2]; ring
    have := mul_nonneg (mul_nonneg S0 N0.le) (sub_nonneg.2 h)
    rw [e1, e2]; linarith
  -- the main bound for a - t, with t = x or β
  have main : ∀ t, 0 ≤ t → a * (v * (K + N)) + N * t < N * ((1 - S) * d - e) + K * t →
      (a - t) * (v * (K + N)) < N * ((1 - S) * d - e) := by
    intro t ht D
    have := mul_nonneg ht (sub_nonneg.2 v1)
    have e2 : t * (v * (K + N)) = t * (1 - N + (K - v)) := by rw [← vN, k2]; ring
    linarith
  have small : ∀ z, z * (v * (K + N)) < N * ((1 - S) * d - e) → e ≤ (1 - S) * d →
      w * (C + S) * z ≤ S * ((1 - S) * d - e) := by
    intro z hz hh
    have r0 : 0 ≤ (1 - S) * d - e := by linarith
    rcases le_total z 0 with g | g
    · have := mul_nonneg_of_nonpos_of_nonpos (neg_nonpos.2 (le_trans (by linarith) kk0 : (0:ℝ) ≤ w * (C + S))) g
      have := mul_nonneg S0 r0; linarith
    · have q1 := mul_le_mul_of_nonneg_right cmp g
      have q2 := mul_lt_mul_of_pos_left hz S00
      exact le_of_mul_le_mul_left (show N * _ ≤ N * _ by linarith) N0
  have neg : ∀ z, z * (v * (K + N)) < N * ((1 - S) * d - e) → (1 - S) * d < e → z < 0 := by
    intro z hz hh
    have := mul_pos N0 (sub_pos.2 hh)
    by_contra g; rw [not_lt] at g
    have := mul_nonneg g k0.le; linarith
  have x0 : 0 ≤ x := by linarith
  have Mb := main β hβ.le (by have := mul_le_mul_of_nonneg_left hx.le K0; linarith)
  have Mx := main x x0 (by have := mul_lt_mul_of_pos_left hx N0; linarith)
  have wk : 0 ≤ w * (C + S) := le_trans (by linarith) kk0
  refine ⟨?_, ?_, fun g => small _ Mb g, fun g => by linarith [neg _ Mb g]⟩
  · have hH : 0 ≤ d * (C + S - 1) := mul_nonneg hd.le (by linarith)
    rcases le_or_gt e ((1 - S) * d) with g | g
    · have B := small _ Mb g
      have k := mul_le_mul_of_nonneg_right (kH w0 S1 C1 c1 c2 c3) hd.le
      have Se := mul_nonneg S0 he
      rcases wk.lt_or_eq with q | q
      · exact le_of_mul_le_mul_left (show w * (C + S) * _ ≤ w * (C + S) * _ by linarith) q
      · -- then S = 1 and the bound at θ gives a ≤ β
        have s1 : S = 1 := by linarith
        rw [s1] at Mb g
        have : e = 0 := by linarith
        rw [this] at Mb
        by_contra t; rw [not_le] at t
        have := mul_nonneg (show 0 ≤ a - β by linarith) k0.le; linarith
    · linarith [neg _ Mb g]
  · by_contra t; rw [not_lt] at t
    have ax : d * S ≤ a - x := by linarith
    have dS := mul_pos hd S00
    have q1 := mul_le_mul_of_nonneg_right ax k0.le
    have q2 := mul_le_mul_of_nonneg_left NK dS.le
    have q3 := mul_le_mul_of_nonneg_left (show 1 - S ≤ 1 - N by linarith) dS.le
    have q4 := mul_le_mul_of_nonneg_right NS (mul_nonneg (sub_nonneg.2 S1) hd.le)
    have q5 := mul_nonneg N0.le he
    linarith

/-- K ≤ C, and the line is flatter than D's edge, while A's right vertex passes D's bottom vertex: impossible. -/
theorem ad_not {a d K N C S v w X x β e : ℝ} (hd : 0 < d) (he : 0 ≤ e) (v0 : 0 ≤ v) (w1 : w ≤ 1) (h : v ≤ w)
    (K0 : 0 ≤ K) (N0 : 0 ≤ N) (K1 : K ≤ 1) (C1 : C ≤ 1) (S0 : 0 ≤ S) (k1 : K = v * (1 + N)) (k2 : 1 - N = v * K) (k3 : K ^ 2 + N ^ 2 = 1)
    (c1 : C = w * (1 + S)) (c2 : 1 - S = w * C) (hx0 : 0 ≤ x) (hx : x < β) (hX : 0 ≤ X)
    (r : x + d * S < X + a * (K + N))
    (D : K * (X + a * K - x - d * S) + N * (d * (C + S - 1) + e + β + a * (K + N - 1 - N * v)) ≤ 0) : False := by
  have w0 := v0.trans h
  have e1 : N * v = K - v := by linarith
  rcases N0.lt_or_eq with g | g
  · have e2 : K * K + N * (K + N - 1 - N * v) = v * (K + N) := by
      have : v * (K + N) = (1 - N) + (K - v) := by rw [k2, ← e1]; ring
      rw [this, e1]; linarith
    have e3 : K * (K + N) = v * (K + N) * (1 + N) := by rw [k1]; ring
    have q1 := mul_le_mul_of_nonneg_left r.le K0
    have f2 : a * (K * K + N * (K + N - 1 - N * v)) = a * (v * (K + N)) := by rw [e2]
    have f3 : a * (K * (K + N)) = a * (v * (K + N) * (1 + N)) := by rw [e3]
    have q2 : N * (d * (C + S - 1) + e + β) ≤ N * (a * (v * (K + N))) := by linarith
    have q3 := le_of_mul_le_mul_left q2 g
    have q4 := mul_nonneg K0 hX
    have q5 := mul_lt_mul_of_pos_left hx (show 0 < 1 + N by linarith)
    have q6 := mul_le_mul_of_nonneg_right (show K ≤ 1 + N by linarith) hx0
    have q7 := mul_nonneg N0 he
    have q8 : (1 + N) * (d * (C + S - 1)) < K * (d * S) := by linarith
    rw [k1] at q8
    have q9 : (1 + N) * (d * (C + S - 1)) < (1 + N) * (d * (v * S)) := by linarith
    have q10 := lt_of_mul_lt_mul_left (lt_of_mul_lt_mul_left q9 (by linarith)) hd.le
    have q11 := mul_le_mul_of_nonneg_right h S0
    have q12 := mul_nonneg w0 (sub_nonneg.2 C1)
    linarith
  · rw [← g] at k1 k2 k3 D r
    have v1 : v = 1 := by nlinarith
    have ww : w = 1 := le_antisymm w1 (by linarith)
    rw [ww] at c1
    have s0 : S = 0 := by linarith
    have : K = 1 := by rw [k1, v1]; ring
    rw [this, s0] at D; rw [this, s0] at r; linarith

set_option maxHeartbeats 1600000 in
theorem away {a d K N C S X Y x Z β e m n : ℝ} (ha : 0 < a) (hd : 0 < d) (he : 0 ≤ e)
    (K0 : 0 ≤ K) (N0 : 0 ≤ N) (k3 : K ^ 2 + N ^ 2 = 1) (C0 : 0 ≤ C) (S0 : 0 ≤ S) (c3 : C ^ 2 + S ^ 2 = 1)
    (hm : 0 < m) (hn : 0 < n)
    (t1 : m * (X + a * K) + n * (Y + a * (K + N)) ≤ m * x + n * (Z + d * C))
    (t2 : m * (X + a * K) + n * (Y + a * (K + N)) ≤ m * (x + d * S) + n * Z)
    (r1 : m * (X + a * (K + N)) + n * (Y + a * N) ≤ m * x + n * (Z + d * C))
    (r2 : m * (X + a * (K + N)) + n * (Y + a * N) ≤ m * (x + d * S) + n * Z)
    (hZ : Z + d * (C + S) ≤ 1) (neg : 1 + β + e < a + Y + a * (N * (K / (1 + N))) + d)
    (hX : 0 ≤ X) (hx0 : 0 ≤ x) (hx : x < β) (hxa : x < a) : AD a d C S (C / (1 + S)) x β e := by
  obtain ⟨v, v0, v1, hK, hN⟩ := half' K0 N0 k3
  obtain ⟨w, w0, w1, hC, hS⟩ := half' C0 S0 c3
  obtain ⟨k1, k2, -⟩ := hv_a hK hN
  obtain ⟨c1, c2, -⟩ := hv_a hC hS
  have ev : K / (1 + N) = v := by rw [div_eq_iff (by linarith)]; exact k1
  have ew : C / (1 + S) = w := by rw [div_eq_iff (by linarith)]; exact c1
  rw [ev] at neg; rw [ew]
  have K1 : K ≤ 1 := le_one_l k3
  have N1 : N ≤ 1 := le_one_r k3
  have C1 : C ≤ 1 := le_one_l c3
  have S1 : S ≤ 1 := le_one_r c3
  have hβ : 0 < β := by linarith
  have neg' := mul_lt_mul_of_pos_left neg hn
  have hZ' := mul_le_mul_of_nonneg_left hZ hn.le
  have q1 : m * (X + a * K - x) < n * ((1 - S) * d - e - β - a * (K + N - 1 - N * v)) := by linarith
  have q2 : m * (X + a * K - x - d * S) < n * (-(d * (C + S - 1)) - e - β - a * (K + N - 1 - N * v)) := by linarith
  have q3 : m * (X + a * (K + N) - x) < n * ((1 - S) * d - e - β + a * (1 + N * v - N)) := by linarith
  have q4 : m * (X + a * (K + N) - x - d * S) < n * (-(d * (C + S - 1)) - e - β + a * (1 + N * v - N)) := by linarith
  have U1 := one_le_add K0 N0 k3
  have UC := one_le_add C0 S0 c3
  have g0 : 0 ≤ K + N - 1 - N * v := by
    have : K + N - 1 - N * v = v * (1 - K) := by linarith
    rw [this]; exact mul_nonneg v0 (sub_nonneg.2 K1)
  have aU : a ≤ a * (K + N) := by have := mul_le_mul_of_nonneg_left U1 ha.le; linarith
  have aK0 := mul_nonneg ha.le K0
  have aN0 := mul_nonneg ha.le N0
  have dS0 := mul_nonneg hd.le S0
  have dH0 : 0 ≤ d * (C + S - 1) := mul_nonneg hd.le (by linarith)
  have ag := mul_nonneg ha.le g0
  have CX := mul_nonneg C0 hX
  clear t1 t2 r1 r2 neg neg' hZ hZ'
  have fin0 := ad_of (e := e) (x := x) (β := β) ha hd he w0 C0 S0 C1 S1 c1 c2 c3 hx0 hx
  have neg2 : X + a * K - x - d * S < 0 := by
    by_contra g; rw [not_lt] at g
    have := mul_nonneg hm.le g
    have := mul_nonneg hn.le (add_nonneg (add_nonneg (add_nonneg dH0 he) hβ.le) ag)
    linarith
  -- the line of A's upper right edge: valid when it lies between the two
  rcases le_total w v with h | h
  · have kl := mul_le_mul_of_nonneg_left (kl1 v1 w0 w1 h hK hN hC hS) ha.le
    have T : C * (X + a * K - x) < S * ((1 - S) * d - e - β - a * (K + N - 1 - N * v)) → AD a d C S w x β e := by
      intro t
      apply fin0
      have : S * (a * (K + N - 1 - N * v)) = a * (S * N - S + S * v) := by
        have : K + N - 1 - N * v = N - 1 + v := by linarith
        rw [this]; ring
      linarith
    rcases S0.lt_or_eq with s | s
    swap
    · exfalso
      rw [← s] at c1 c2 c3 neg2 q1
      have cw : w = 1 := by
        have c5 : C = 1 := by nlinarith only [c3, C0]
        rw [c5] at c1; linarith
      have vv : v = 1 := le_antisymm v1 (by linarith)
      have : N = 0 := by rw [hN, vv]; norm_num
      have : K = 1 := by rw [k1, vv, this]; ring
      rw [this] at neg2; linarith
    rcases le_total (m * S) (n * C) with r | r
    · apply T
      have i1 := mul_le_mul_of_nonpos_right r neg2.le
      have i2 := mul_lt_mul_of_pos_left q2 s
      have cs : S * (C + S - 1) + S * (1 - S) = S * C := by ring
      have cs' : n * d * (S * (C + S - 1) + S * (1 - S)) = n * d * (S * C) := by rw [cs]
      exact lt_of_mul_lt_mul_left (show n * _ < n * _ by linarith) hn.le
    · rcases le_total x (X + a * K) with g | g
      · apply T
        have i1 := mul_le_mul_of_nonneg_right r (show 0 ≤ X + a * K - x by linarith)
        have i2 := mul_lt_mul_of_pos_left q1 s
        exact lt_of_mul_lt_mul_left (show n * _ < n * _ by linarith) hn.le
      · have N00 : 0 < N := by
          rcases N0.lt_or_eq with s | s
          · exact s
          · exfalso
            have : K = 1 := by rw [← s] at k3; nlinarith only [k3, K0]
            rw [this] at g; linarith
        have D1 : K * (X + a * K - x) < N * ((1 - S) * d - e - β - a * (K + N - 1 - N * v)) := by
          rcases le_total (m * N) (n * K) with r2 | r2
          · have i1 := mul_le_mul_of_nonpos_right r2 (show X + a * K - x ≤ 0 by linarith)
            have i2 := mul_lt_mul_of_pos_left q1 N00
            exact lt_of_mul_lt_mul_left (show n * _ < n * _ by linarith) hn.le
          · have i1 := mul_le_mul_of_nonneg_right r2 (show 0 ≤ X + a * (K + N) - x by linarith)
            have i2 := mul_lt_mul_of_pos_left q3 N00
            exact lt_of_mul_lt_mul_left (show n * _ < n * _ by linarith) hn.le
        have NS : N ≤ S := by
          rw [hN, hS, div_le_div_iff₀ (by positivity) (by positivity)]
          have := mul_le_mul h h w0 v0; nlinarith only [this]
        have CK : C ≤ K := by
          rw [hC, hK, div_le_div_iff₀ (by positivity) (by positivity)]
          have := mul_nonneg (sub_nonneg.2 h) (show 0 ≤ 1 - v * w by nlinarith only [v0, v1, w0, w1]); nlinarith only [this]
        refine ad_edge ha hd he v0 w0 h K0 N00 K1 N1 C0 S0 C1 S1 NS CK k1 k2 k3 c1 c2 c3 (by linarith) hx ?_
        have e2 : a * (K * K + N * (K + N - 1 - N * v)) = a * (v * (K + N)) := by
          have e1 : N * v = K - v := by linarith
          have : v * (K + N) = (1 - N) + (K - v) := by rw [k2, ← e1]; ring
          rw [this, e1]; congr 1; linarith
        have := mul_nonneg K0 hX
        linarith
  · have kl := mul_le_mul_of_nonneg_left (kl2 v0 v1 h hK hN hC hS) ha.le
    have T : C * (X + a * (K + N) - x) < S * ((1 - S) * d - e - β + a * (1 + N * v - N)) → AD a d C S w x β e := by
      intro t; apply fin0; linarith
    rcases S0.lt_or_eq with s | s
    swap
    · -- D's sides are vertical and horizontal: bottom and left vertex have the same abscissa
      exfalso
      rw [← s] at c1 c2 c3 q4 q1 neg2 q3
      have cw : w = 1 := by
        have c5 : C = 1 := by nlinarith only [c3, C0]
        rw [c5] at c1; linarith
      have c1' : C = 1 := by rw [c1, cw]; ring
      refine ad_not (a := a) (d := d) (K := K) (N := N) (C := C) (S := S) (v := v) (w := w) (X := X) (x := x) (β := β) (e := e) hd he v0 w1 h K0 N0 K1 C1 S0 k1 k2 k3 (by rw [← s]; exact c1) (by rw [← s]; exact c2) hx0 hx hX ?_ ?_
      · rw [← s]; linarith
      · rw [← s, c1']
        rcases N0.lt_or_eq with s2 | s2
        · rcases le_total (m * N) (n * K) with r2 | r2
          · have i1 := mul_le_mul_of_nonpos_right r2 neg2.le
            have i2 := mul_lt_mul_of_pos_left q2 s2
            rw [← s, c1'] at i2
            exact le_of_mul_le_mul_left (show n * _ ≤ n * _ by linarith) hn
          · have i1 := mul_le_mul_of_nonneg_right r2 (show 0 ≤ X + a * (K + N) - x - d * 0 by linarith)
            have i2 := mul_lt_mul_of_pos_left q4 s2
            rw [c1'] at i2
            exact le_of_mul_le_mul_left (show n * _ ≤ n * _ by linarith) hn
        · rw [← s2]; have := mul_nonneg K0 (neg_nonneg.2 neg2.le); linarith
    rcases le_total (n * C) (m * S) with r | r
    · apply T
      have i1 := mul_le_mul_of_nonneg_right r (show 0 ≤ X + a * (K + N) - x by linarith)
      have i2 := mul_lt_mul_of_pos_left q3 s
      exact lt_of_mul_lt_mul_left (show n * _ < n * _ by linarith) hn.le
    · rcases le_or_gt (X + a * (K + N)) (x + d * S) with g | g
      · apply T
        have i1 := mul_le_mul_of_nonpos_right r (show X + a * (K + N) - x - d * S ≤ 0 by linarith)
        have i2 := mul_lt_mul_of_pos_left q4 s
        have cs : S * (C + S - 1) + S * (1 - S) = S * C := by ring
        have cs' : n * d * (S * (C + S - 1) + S * (1 - S)) = n * d * (S * C) := by rw [cs]
        exact lt_of_mul_lt_mul_left (show n * _ < n * _ by linarith) hn.le
      · exfalso
        refine ad_not hd he v0 w1 h K0 N0 K1 C1 S0 k1 k2 k3 c1 c2 hx0 hx hX g ?_
        rcases N0.lt_or_eq with s2 | s2
        · rcases le_total (m * N) (n * K) with r2 | r2
          · have i1 := mul_le_mul_of_nonpos_right r2 neg2.le
            have i2 := mul_lt_mul_of_pos_left q2 s2
            exact le_of_mul_le_mul_left (show n * _ ≤ n * _ by linarith) hn
          · have i1 := mul_le_mul_of_nonneg_right r2 (show 0 ≤ X + a * (K + N) - x - d * S by linarith)
            have i2 := mul_lt_mul_of_pos_left q4 s2
            exact le_of_mul_le_mul_left (show n * _ ≤ n * _ by linarith) hn
        · rw [← s2]; have := mul_nonneg K0 (neg_nonneg.2 neg2.le); linarith
end Layout
end F5
