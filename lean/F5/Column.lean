/- **Column inequality.** A is the left neighbour of P, above P's left vertex; D is above A and above P. Hand proof. -/
import F5.Toward
import F5.Last
namespace F5
namespace Layout

/-- All data about the squares P (box corner x0, y0), A (box corner X, Y), D (box corner x, Z); α = overlap of A and P on x is `a - x0`,
and β is the overlap of P with its right neighbour. `τ` is α tan t. -/
structure Col (p c s a K N d C S x0 y0 X Y x Z β τ : ℝ) : Prop where
  hp : 0 < p
  ha : 0 < a
  hd : 0 < d
  c0 : 0 < c
  s0 : 0 < s
  P1 : c ^ 2 + s ^ 2 = 1
  K0 : 0 ≤ K
  N0 : 0 ≤ N
  A1 : K ^ 2 + N ^ 2 = 1
  C0 : 0 ≤ C
  S0 : 0 ≤ S
  D1 : C ^ 2 + S ^ 2 = 1
  hx0 : 0 ≤ x0
  hy0 : 0 ≤ y0
  hX : 0 ≤ X
  hx : 0 ≤ x
  hZ : Z + d * (C + S) ≤ 1
  al0 : 0 < a - x0
  al1 : a - x0 ≤ p * (c + s - 1)
  be1 : β ≤ p * (c + s - 1)
  xb : x < a - x0 + β - p * (c + s - 1)
  bd : d + β ≤ x0 + p * (c + s)
  pd : p + d ≤ 1
  ae : a - β < d - X
  dX : 0 < d - X
  ht : c * τ = s * (a - x0)
  U1 : y0 + p * c + τ ≤ Y + a * (N * (K / (1 + N)))
  AD : ∃ m n : ℝ, 0 < n ∧
    (m * X + n * (Y + a * K) ≤ m * (x + d * (C + S)) + n * (Z + d * S)) ∧ (m * X + n * (Y + a * K) ≤ m * (x + d * S) + n * Z) ∧
    (m * (X + a * K) + n * (Y + a * (K + N)) ≤ m * (x + d * (C + S)) + n * (Z + d * S)) ∧
    (m * (X + a * K) + n * (Y + a * (K + N)) ≤ m * (x + d * S) + n * Z) ∧
    (m * (X + a * K) + n * (Y + a * (K + N)) ≤ m * x + n * (Z + d * C)) ∧
    (m * (X + a * (K + N)) + n * (Y + a * N) ≤ m * x + n * (Z + d * C)) ∧
    (m * (X + a * (K + N)) + n * (Y + a * N) ≤ m * (x + d * S) + n * Z)
  PD : ∃ m n : ℝ, (m ≠ 0 ∨ n ≠ 0) ∧ ∀ q ∈ [(x0, y0 + p * c), (x0 + p * c, y0 + p * (c + s)), (x0 + p * (c + s), y0 + p * s), (x0 + p * s, y0)],
    ∀ r ∈ [(x + d * S, Z), (x, Z + d * C), (x + d * (C + S), Z + d * S)], m * q.1 + n * q.2 ≤ m * r.1 + n * r.2
  /-- D is above P: P before D on the y-axis, or D left of P on the x-axis and above it -/
  up : y0 + p + d ≤ Z + d * (C + S) ∨ (x + d + p ≤ x0 + p * (c + s) ∧ y0 + p * c ≤ Z + F0 * d)

/-- the normal of the separating line of P and D points upwards -/
theorem pd_up {p c s d C S x0 y0 x Z m n : ℝ} (hp : 0 < p) (hd : 0 < d) (c0 : 0 < c) (s0 : 0 < s) (P1 : c ^ 2 + s ^ 2 = 1)
    (C0 : 0 ≤ C) (S0 : 0 ≤ S) (D1 : C ^ 2 + S ^ 2 = 1) (hmn : m ≠ 0 ∨ n ≠ 0) (z0 : x0 < x + d * S) (z1 : x + d * S < x0 + p * (c + s))
    (h : ∀ q ∈ [(x0, y0 + p * c), (x0 + p * c, y0 + p * (c + s)), (x0 + p * (c + s), y0 + p * s), (x0 + p * s, y0)],
      ∀ r ∈ [(x + d * S, Z), (x, Z + d * C), (x + d * (C + S), Z + d * S)], m * q.1 + n * q.2 ≤ m * r.1 + n * r.2)
    (up : y0 + p + d ≤ Z + d * (C + S) ∨ (x + d + p ≤ x0 + p * (c + s) ∧ y0 + p * c ≤ Z + F0 * d)) : 0 < n := by
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h
  obtain ⟨⟨l1, l2, l3⟩, -, ⟨r1, r2, r3⟩, b1, b2, b3⟩ := h
  by_contra g; rw [not_lt] at g
  have U1 := one_le_add C0 S0 D1
  have U2 : (C + S) * (C + S) ≤ 2 := by nlinarith only [D1, sq_nonneg (C - S)]
  have c1 : c ≤ 1 := le_one_l P1
  have s1 : s ≤ 1 := le_one_r P1
  have S1 : S ≤ 1 := le_one_r D1
  rcases g.lt_or_eq with g | g
  swap
  · subst g
    have hm : m ≠ 0 := by simpa using hmn
    rcases lt_or_gt_of_ne hm with q | q
    · have := mul_lt_mul_of_neg_left z0 q; linarith
    · have := mul_lt_mul_of_pos_left z1 q; linarith
  -- the point of D above its bottom vertex, at height d / (C + S)
  have dU : 0 < C + S := by linarith
  have top : ∀ M, M ≤ m * x + n * (Z + d * C) → M ≤ m * (x + d * (C + S)) + n * (Z + d * S) →
      (C + S) * M ≤ (C + S) * (m * (x + d * S)) + n * ((C + S) * Z + d) := by
    intro M m1 m2
    have e1 := mul_le_mul_of_nonneg_left m1 C0
    have e2 := mul_le_mul_of_nonneg_left m2 S0
    have e3 : n * d * (C ^ 2 + S ^ 2) = n * d * 1 := by rw [D1]
    linarith
  -- a point of P at the same abscissa
  have cmp : ∀ hh, (C + S) * (m * (x + d * S) + n * hh) ≤ (C + S) * (m * (x + d * S)) + n * ((C + S) * Z + d) → (C + S) * Z + d ≤ (C + S) * hh := by
    intro hh t
    by_contra t2; rw [not_le] at t2
    have := mul_lt_mul_of_neg_left t2 g; linarith
  rcases up with up | ⟨up1, up2⟩
  · have L := top _ l2 l3; have R := top _ r2 r3
    have pu : 0 < p * (c + s) := mul_pos hp (by linarith)
    have w1 := mul_le_mul_of_nonneg_left L (show 0 ≤ x0 + p * (c + s) - (x + d * S) by linarith)
    have w2 := mul_le_mul_of_nonneg_left R (show 0 ≤ x + d * S - x0 by linarith)
    have w3 : n * ((x0 + p * (c + s) - (x + d * S)) * (y0 + p * c) + (x + d * S - x0) * (y0 + p * s)) ≥ n * (p * (c + s) * (y0 + p)) := by
      have q1 := mul_nonneg (show 0 ≤ x0 + p * (c + s) - (x + d * S) by linarith) (mul_nonneg hp.le (sub_nonneg.2 c1))
      have q2 := mul_nonneg (show 0 ≤ x + d * S - x0 by linarith) (mul_nonneg hp.le (sub_nonneg.2 s1))
      exact mul_le_mul_of_nonpos_left (by linarith) g.le
    have w4 := mul_le_mul_of_nonneg_left w3.le dU.le
    have w5 : p * (c + s) * ((C + S) * (m * (x + d * S) + n * (y0 + p))) ≤ p * (c + s) * ((C + S) * (m * (x + d * S)) + n * ((C + S) * Z + d)) := by linarith
    have w6 := cmp _ (le_of_mul_le_mul_left w5 pu)
    have w7 := mul_le_mul_of_nonneg_left up dU.le
    have U3 : C + S ≤ 3/2 := by nlinarith only [U2, dU]
    have w8 : (C + S) * (C + S) < 1 + (C + S) := by nlinarith only [U3, U1]
    have w9 := mul_lt_mul_of_pos_left w8 hd
    linarith
  · have L := top _ l2 l3; have B := top _ b2 b3
    have ps : 0 < p * s := mul_pos hp s0
    have dS := mul_le_mul_of_nonneg_left S1 hd.le
    have pc1 := mul_le_mul_of_nonneg_left c1 hp.le
    have w1 := mul_le_mul_of_nonneg_left L (show 0 ≤ x0 + p * s - (x + d * S) by linarith)
    have w2 := mul_le_mul_of_nonneg_left B (show 0 ≤ x + d * S - x0 by linarith)
    have w3 : n * ((x0 + p * s - (x + d * S)) * (y0 + p * c) + (x + d * S - x0) * y0) ≥ n * (p * s * (y0 + p * c)) := by
      have q2 := mul_nonneg (show 0 ≤ x + d * S - x0 by linarith) (mul_nonneg hp.le c0.le)
      exact mul_le_mul_of_nonpos_left (by linarith) g.le
    have w4 := mul_le_mul_of_nonneg_left w3.le dU.le
    have w5 : p * s * ((C + S) * (m * (x + d * S) + n * (y0 + p * c))) ≤ p * s * ((C + S) * (m * (x + d * S)) + n * ((C + S) * Z + d)) := by linarith
    have w6 := cmp _ (le_of_mul_le_mul_left w5 ps)
    have w7 := mul_le_mul_of_nonneg_left up2 dU.le
    have w8 : (C + S) * (F0 * d) < d := by
      have : (C + S) ≤ 3/2 := by nlinarith only [U2, dU]
      have := mul_le_mul_of_nonneg_right this hd.le
      unfold F0; linarith
    linarith

theorem Col.common {p c s a K N d C S x0 y0 X Y x Z β τ μ e : ℝ} (H : Col p c s a K N d C S x0 y0 X Y x Z β τ)
    (he : 0 ≤ e) (hμ : μ ≤ τ) (neg : 1 + β + e < a + d + p * c + μ) :
    Layout.AD a d C S (C / (1 + S)) x β e ∧ S * (y0 + p * (c + s)) ≤ S * Z + C * (x + d * S - x0 - p * c) ∧
      s * (y0 + p * (c + s)) ≤ s * Z + c * (x + d * S - x0 - p * c) := by
  obtain ⟨hp, ha, hd, c0, s0, P1, K0, N0, A1, C0, S0, D1, hx0, hy0, hX, hx, hZ, al0, al1, be1, xb, bd, pd, ae, dX, ht, U1, AD, PD, up⟩ := H
  have hβ : x < β := by linarith
  have ad : Layout.AD a d C S (C / (1 + S)) x β e := by
    obtain ⟨m, n, hn, l1, l2, t1, t2, t3, r1, r2⟩ := AD
    rcases le_or_gt m 0 with g | g
    · exfalso
      refine toward (μ := -m) (n := n) (Z := Z) (Y := Y) (X := X) (x := x) (β := β) ha hd K0 N0 A1 C0 S0 D1 (by linarith) hn ?_ ?_ ?_ ?_ hZ (by linarith) hx (by linarith) ae dX <;> linarith
    · exact away ha hd he K0 N0 A1 C0 S0 D1 g hn t3 t2 r1 r2 hZ (by linarith) hX hx hβ (by linarith)
  refine ⟨ad, ?_⟩
  obtain ⟨a1, a2, -, -⟩ := ad
  have dS := mul_nonneg hd.le S0
  have dS1 := mul_le_mul_of_nonneg_left (le_one_r D1) hd.le
  obtain ⟨m, n, hmn, hall⟩ := PD
  have hn : 0 < n := pd_up hp hd c0 s0 P1 C0 S0 D1 hmn (by linarith) (by linarith) hall up
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hall
  obtain ⟨⟨l, -, -⟩, ⟨t, t', -⟩, ⟨r, -, -⟩, -⟩ := hall
  have pc := mul_pos hp c0
  have ps := mul_pos hp s0
  have c1 : c ≤ 1 := le_one_l P1
  have s1 : s ≤ 1 := le_one_r P1
  have qc : p * (c + s - 1) ≤ p * c := mul_le_mul_of_nonneg_left (by linarith) hp.le
  have right : x0 + p * c < x + d * S := by
    by_contra g; rw [not_lt] at g
    -- D's bottom vertex is above P's upper left edge
    have w1 := mul_le_mul_of_nonneg_left l (show 0 ≤ p * c - (x + d * S - x0) by linarith)
    have w2 := mul_le_mul_of_nonneg_left t (show 0 ≤ x + d * S - x0 by linarith)
    have w3 : n * (p * (c * (y0 + p * c) + s * (x + d * S - x0))) ≤ n * (p * (c * Z)) := by linarith
    have w4 := le_of_mul_le_mul_left (le_of_mul_le_mul_left w3 hn) hp
    have w5 := mul_le_mul_of_nonneg_left hZ c0.le
    have w6 := mul_lt_mul_of_pos_left neg c0
    have w7 := mul_le_mul_of_nonneg_left hμ c0.le
    have w8 := mul_lt_mul_of_pos_left a2 s0
    have w9 := mul_nonneg c0.le hy0
    have w10 := mul_le_mul_of_nonneg_left a1 c0.le
    have w11 := mul_nonneg c0.le he
    linarith
  constructor
  · -- P's top vertex is below D's lower left edge
    rcases hd.le.lt_or_eq with hd' | hd'
    · have w1 := mul_le_mul_of_nonneg_left t' (show 0 ≤ x + d * S - x0 - p * c by linarith)
      have w2 := mul_le_mul_of_nonneg_left t (show 0 ≤ x0 + p * c - x by linarith)
      have w3 : n * (d * (S * (y0 + p * (c + s)))) ≤ n * (d * (S * Z + C * (x + d * S - x0 - p * c))) := by linarith
      exact le_of_mul_le_mul_left (le_of_mul_le_mul_left w3 hn) hd
    · linarith
  · have w1 := mul_le_mul_of_nonneg_left t (show 0 ≤ x0 + p * (c + s) - (x + d * S) by linarith)
    have w2 := mul_le_mul_of_nonneg_left r (show 0 ≤ x + d * S - x0 - p * c by linarith)
    have w3 : n * (p * (s * (y0 + p * (c + s)))) ≤ n * (p * (s * Z + c * (x + d * S - x0 - p * c))) := by linarith
    exact le_of_mul_le_mul_left (le_of_mul_le_mul_left w3 hn) hp

theorem Col.pre {p c s a K N d C S x0 y0 X Y x Z β τ μ e l : ℝ} (H : Col p c s a K N d C S x0 y0 X Y x Z β τ)
    (he : 0 ≤ e) (hμ : μ ≤ τ) (neg : 1 + β + e < a + d + p * c + μ) (v : ℝ) (k1 : c = v * (1 + s)) (k2 : 1 - s = v * c) (hl : μ ≤ p * l) :
    0 ≤ p * (c + s - 1) - (a - x0) ∧
    S * (p * (s - l) - (a - β)) + C * ((a - β) + p * (c * v) + 2 * (p * (c + s - 1) - (a - x0))) < S * ((1 - S) * d - e) := by
  obtain ⟨-, I0, -⟩ := H.common he hμ neg
  obtain ⟨hp, ha, hd, c0, s0, P1, K0, N0, A1, C0, S0, D1, hx0, hy0, hX, hx, hZ, al0, al1, be1, xb, bd, pd, ae, dX, ht, U1, AD, PD, up⟩ := H
  refine ⟨by linarith, ?_⟩
  have q : c + s - 1 = c - c * v := by linarith
  have qp : p * (c + s - 1) = p * (c - c * v) := by rw [q]
  rw [qp] at xb ⊢
  have z1 := mul_le_mul_of_nonneg_left hZ S0
  have z2 := mul_nonneg S0 hy0
  have n1 := mul_le_mul_of_nonneg_left neg.le S0
  have n2 := mul_le_mul_of_nonneg_left xb.le C0
  have n3 := mul_le_mul_of_nonneg_left hl S0
  rcases S0.lt_or_eq with g | g
  · have n1 := mul_lt_mul_of_pos_left neg g; linarith
  · have : 0 < C := by
      rcases C0.lt_or_eq with h | h
      · exact h
      · rw [← g, ← h] at D1; norm_num at D1
    have n2 := mul_lt_mul_of_pos_left xb this; linarith

theorem Col.tau {p c s a K N d C S x0 y0 X Y x Z β τ : ℝ} (H : Col p c s a K N d C S x0 y0 X Y x Z β τ)
    (v : ℝ) (k2 : 1 - s = v * c) : τ ≤ p * (s * (1 - v)) ∧ 0 ≤ τ := by
  have q : p * (c + s - 1) = p * (c - c * v) := by congr 1; linarith
  have h := mul_le_mul_of_nonneg_left H.al1 H.s0.le
  rw [q, ← H.ht] at h
  refine ⟨le_of_mul_le_mul_left (show c * τ ≤ c * (p * (s * (1 - v))) by linarith) H.c0, ?_⟩
  have h2 := mul_pos H.s0 H.al0
  rw [← H.ht] at h2
  exact (pos_of_mul_pos_right h2 H.c0.le).le

/-- full strength, with a small term for the width of D's box -/
theorem Col.full {p c s a K N d C S x0 y0 X Y x Z β τ : ℝ} (H : Col p c s a K N d C S x0 y0 X Y x Z β τ) :
    a + d + p * c + τ ≤ 1 + β + κ * (d * (C + S - 1)) := by
  by_contra neg; rw [not_le] at neg
  obtain ⟨v, v0, v1, hc, hs⟩ := half' H.c0.le H.s0.le H.P1
  obtain ⟨w, w0, w1, hC, hS⟩ := half' H.C0 H.S0 H.D1
  obtain ⟨k1, k2, -⟩ := hv_a hc hs
  obtain ⟨c1, c2, -⟩ := hv_a hC hS
  have ew : C / (1 + S) = w := by rw [div_eq_iff (by linarith [H.S0])]; exact c1
  have he : 0 ≤ κ * (d * (C + S - 1)) := by
    have := one_le_add H.C0 H.S0 H.D1
    have := mul_nonneg H.hd.le (sub_nonneg.2 this); unfold κ; linarith
  obtain ⟨t1, t0⟩ := H.tau v k2
  obtain ⟨d0, I⟩ := H.pre he le_rfl neg v k1 k2 t1
  obtain ⟨ad, -, E0⟩ := H.common he le_rfl neg
  rw [ew] at ad
  obtain ⟨a1, -, a3, a4⟩ := ad
  have q : p * (c + s - 1) = p * (c - c * v) := by congr 1; linarith
  refine last_full (z := a - β) (δ := p * (c + s - 1) - (a - x0)) hc hs hC hS v0 v1 w0 w1 H.hp H.hd d0 (by linarith) ?_ (by linarith [H.bd]) a3 (fun g => by linarith [a4 g]) a1
  have z1 := mul_le_mul_of_nonneg_left H.hZ H.s0.le
  have z2 := mul_nonneg H.s0.le H.hy0
  have n1 := mul_lt_mul_of_pos_left neg H.s0
  have xb := H.xb
  rw [q] at xb ⊢
  have n2 := mul_le_mul_of_nonneg_left xb.le H.c0.le
  have n3 := mul_le_mul_of_nonneg_left t1 H.s0.le
  have e : p * v = p * v * (c ^ 2 + s ^ 2) := by rw [H.P1, mul_one]
  linarith

/-- half strength, without that term -/
theorem Col.half {p c s a K N d C S x0 y0 X Y x Z β τ : ℝ} (H : Col p c s a K N d C S x0 y0 X Y x Z β τ) :
    a + d + p * c + τ / 2 ≤ 1 + β := by
  by_contra neg; rw [not_le] at neg
  obtain ⟨v, v0, v1, hc, hs⟩ := half' H.c0.le H.s0.le H.P1
  obtain ⟨w, w0, w1, hC, hS⟩ := half' H.C0 H.S0 H.D1
  obtain ⟨k1, k2, -⟩ := hv_a hc hs
  obtain ⟨c1, c2, -⟩ := hv_a hC hS
  have ew : C / (1 + S) = w := by rw [div_eq_iff (by linarith [H.S0])]; exact c1
  obtain ⟨t1, t0⟩ := H.tau v k2
  obtain ⟨d0, I⟩ := H.pre (e := 0) (μ := τ / 2) (l := s * (1 - v) / 2) le_rfl (by linarith) (by linarith) v k1 k2 (by linarith)
  obtain ⟨ad, -, -⟩ := H.common (e := 0) (μ := τ / 2) le_rfl (by linarith) (by linarith)
  rw [ew] at ad
  obtain ⟨a1, -, a3, a4⟩ := ad
  have S1 : S ≤ 1 := le_one_r H.D1
  have a3' := a3 (mul_nonneg (sub_nonneg.2 S1) H.hd.le)
  refine last_half (z := a - β) (δ := p * (c + s - 1) - (a - x0)) hc hs hC hS v0 v1 w0 w1 H.hp H.hd d0 (by linarith) ?_ (by linarith [H.bd]) (by linarith) a1
  linarith [H.pd]
end Layout
end F5
