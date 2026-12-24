/- The separating line of A (below) and D (above) when it leans toward the wall: then the column inequality holds. Hand proof. -/
import F5.Away
namespace F5
namespace Layout

theorem toward {a d K N C S X Y x Z β μ n : ℝ} (ha : 0 < a) (hd : 0 < d)
    (K0 : 0 ≤ K) (N0 : 0 ≤ N) (k3 : K ^ 2 + N ^ 2 = 1) (C0 : 0 ≤ C) (S0 : 0 ≤ S) (c3 : C ^ 2 + S ^ 2 = 1)
    (hm : 0 ≤ μ) (hn : 0 < n)
    (l1 : -μ * X + n * (Y + a * K) ≤ -μ * (x + d * (C + S)) + n * (Z + d * S))
    (l2 : -μ * X + n * (Y + a * K) ≤ -μ * (x + d * S) + n * Z)
    (t1 : -μ * (X + a * K) + n * (Y + a * (K + N)) ≤ -μ * (x + d * (C + S)) + n * (Z + d * S))
    (t2 : -μ * (X + a * K) + n * (Y + a * (K + N)) ≤ -μ * (x + d * S) + n * Z)
    (hZ : Z + d * (C + S) ≤ 1) (neg : 1 + β < a + Y + a * (N * (K / (1 + N))) + d)
    (hx0 : 0 ≤ x) (hβ : 0 ≤ β) (h1 : a - β < d - X) (h2 : 0 < d - X) : False := by
  obtain ⟨v, v0, v1, hK, hN⟩ := half' K0 N0 k3
  obtain ⟨k1, k2, -⟩ := hv_a hK hN
  have ev : K / (1 + N) = v := by rw [div_eq_iff (by linarith)]; exact k1
  rw [ev] at neg
  have K1 : K ≤ 1 := le_one_l k3
  have C1 : C ≤ 1 := le_one_l c3
  have S1 : S ≤ 1 := le_one_r c3
  have UC := one_le_add C0 S0 c3
  have e1 : N * v = K - v := by linarith
  have mx := mul_nonneg hm hx0
  have hZ' := mul_le_mul_of_nonneg_left hZ hn.le
  have neg' := mul_lt_mul_of_pos_left neg hn
  rw [e1] at neg'
  -- one of the two vertices of D gives at most n (1 - d) - μ d
  have low : ∀ M, M ≤ -μ * (x + d * (C + S)) + n * (Z + d * S) → M ≤ -μ * (x + d * S) + n * Z → M ≤ n * (1 - d) - μ * d := by
    intro M m1 m2
    rcases le_or_gt (μ * (1 - S)) (n * (C + S - 1)) with g | g
    · have := mul_le_mul_of_nonneg_right g hd.le; linarith
    · have s : 0 < 1 - S := by
        by_contra h; rw [not_lt] at h
        have s1 : S = 1 := le_antisymm S1 (by linarith)
        rw [s1] at g; have := mul_nonneg hn.le C0; linarith
      have sq : (C + S - 1) * (C + S - 1) = 2 * ((1 - C) * (1 - S)) := by
        have : (C + S - 1) * (C + S - 1) = (C ^ 2 + S ^ 2 - 1) + 2 * ((1 - C) * (1 - S)) := by ring
        rw [this, c3]; ring
      have p := mul_le_mul_of_nonneg_right g.le (show 0 ≤ C + S - 1 by linarith)
      have p2 : n * (C + S - 1) * (C + S - 1) = n * (2 * ((1 - C) * (1 - S))) := by rw [mul_assoc, sq]
      have p3 : n * (1 - C) ≤ μ * (C + S - 1) := by
        have := mul_nonneg hn.le (mul_nonneg (sub_nonneg.2 C1) s.le)
        exact le_of_mul_le_mul_right (show n * (1 - C) * (1 - S) ≤ μ * (C + S - 1) * (1 - S) by linarith) s
      have := mul_le_mul_of_nonneg_right p3 hd.le; linarith
  have L := low _ l1 l2
  have T := low _ t1 t2
  have av := mul_nonneg ha.le v0
  rcases le_total μ n with g | g
  · have p1 := mul_le_mul_of_nonneg_left h1.le hm
    have p2 := mul_nonneg (sub_nonneg.2 g) hβ
    have p3 := mul_nonneg hm (mul_nonneg ha.le (sub_nonneg.2 K1))
    have p4 := mul_nonneg hn.le (mul_nonneg av (sub_nonneg.2 K1))
    have e3 : a * N = a - a * (v * K) := by rw [← k2]; ring
    have e4 : n * (a * N) = n * (a - a * (v * K)) := by rw [e3]
    linarith
  · have p1 := mul_le_mul_of_nonneg_right g h2.le
    have p2 : n * (d - X) < n * (a * (1 - v) - β) := by linarith
    have := lt_of_mul_lt_mul_left p2 hn.le
    linarith
end Layout
end F5
