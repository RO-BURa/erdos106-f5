/- The final theorem in plain terms: five open squares in the unit square, pairwise without a common point. -/
import F5.N30
import Mathlib.Analysis.LocallyConvex.Separation
namespace F5

/-- The open square with centre `(x, y)`, side `s` and sides parallel to the unit vectors `(c, n)` and `(-n, c)`. -/
def openSquare (x y s c n : ℝ) : Set (ℝ × ℝ) :=
  {p | |(p.1 - x) * c + (p.2 - y) * n| < s / 2 ∧ |(p.2 - y) * c - (p.1 - x) * n| < s / 2}

theorem openSquare_open (x y s c n : ℝ) : IsOpen (openSquare x y s c n) := by
  unfold openSquare
  exact IsOpen.and (isOpen_lt (by fun_prop) continuous_const) (isOpen_lt (by fun_prop) continuous_const)

theorem openSquare_convex (x y s c n : ℝ) : Convex ℝ (openSquare x y s c n) := by
  intro p hp q hq a b ha hb hab
  obtain ⟨p1, p2⟩ := hp; obtain ⟨q1, q2⟩ := hq
  rw [abs_lt] at p1 p2 q1 q2
  have hb' : b = 1 - a := by linarith
  subst hb'
  have key : ∀ P Q M : ℝ, P < M → Q < M → a * P + (1 - a) * Q < M := by
    intro P Q M h1 h2
    rcases ha.lt_or_eq with g | g
    · have := mul_lt_mul_of_pos_left h1 g; have := mul_le_mul_of_nonneg_left h2.le hb; linarith
    · rw [← g]; linarith
  refine ⟨?_, ?_⟩ <;> rw [abs_lt] <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> constructor
  · have := key _ _ _ (show -((p.1 - x) * c + (p.2 - y) * n) < s / 2 by linarith) (show -((q.1 - x) * c + (q.2 - y) * n) < s / 2 by linarith); linarith
  · have := key _ _ _ p1.2 q1.2; linarith
  · have := key _ _ _ (show -((p.2 - y) * c - (p.1 - x) * n) < s / 2 by linarith) (show -((q.2 - y) * c - (q.1 - x) * n) < s / 2 by linarith); linarith
  · have := key _ _ _ p2.2 q2.2; linarith

/-- the direction may be turned by a right angle until both coordinates are nonnegative -/
theorem fold (x y s c n : ℝ) (h : c ^ 2 + n ^ 2 = 1) :
    ∃ c' n', 0 ≤ c' ∧ 0 ≤ n' ∧ c' ^ 2 + n' ^ 2 = 1 ∧ openSquare x y s c n = openSquare x y s c' n' := by
  have turn : ∀ c n : ℝ, openSquare x y s c n = openSquare x y s n (-c) := by
    intro c n
    ext p
    unfold openSquare
    simp only [Set.mem_ofPred_eq]
    have e1 : (p.1 - x) * n + (p.2 - y) * -c = -((p.2 - y) * c - (p.1 - x) * n) := by ring
    have e2 : (p.2 - y) * n - (p.1 - x) * -c = (p.1 - x) * c + (p.2 - y) * n := by ring
    rw [e1, e2, abs_neg]; exact and_comm
  rcases le_total 0 c with hc | hc <;> rcases le_total 0 n with hn | hn
  · exact ⟨c, n, hc, hn, h, rfl⟩
  · refine ⟨-n, c, by linarith, hc, by linarith, ?_⟩
    rw [turn c n, turn n (-c), turn (-c) (-n), neg_neg]
  · exact ⟨n, -c, hn, by linarith, by linarith, turn c n⟩
  · refine ⟨-c, -n, by linarith, by linarith, by linarith, ?_⟩
    rw [turn c n, turn n (-c)]

theorem limit {A B M : ℝ} (h : ∀ t : ℝ, 0 < t → t < 1 → A + t * B ≤ M) : A + B ≤ M := by
  by_contra g; rw [not_le] at g
  rcases le_total B 0 with hB | hB
  · have := h (1/2) (by norm_num) (by norm_num); linarith
  · have hd : 0 < A + B - M := by linarith
    have hq : 0 < 2 * (B + (A + B - M)) := by linarith
    obtain ⟨r, hr⟩ : ∃ r, r = (A + B - M) / (2 * (B + (A + B - M))) := ⟨_, rfl⟩
    have r0 : 0 < r := by rw [hr]; exact div_pos hd hq
    have r1 : r ≤ 1/2 := by rw [hr, div_le_iff₀ hq]; linarith
    have e : r * (2 * (B + (A + B - M))) = A + B - M := by rw [hr]; field_simp
    have := h (1 - r) (by linarith) (by linarith)
    have := mul_pos r0 hd
    linarith

/-- the four vertices, scaled towards the centre, lie in the open square -/
theorem mem_scaled {x y s c n t a b : ℝ} (hs : 0 < s) (h : c ^ 2 + n ^ 2 = 1) (t0 : 0 < t) (t1 : t < 1) (ha : |a| = 1) (hb : |b| = 1) :
    (x + t * (s / 2 * (a * c - b * n)), y + t * (s / 2 * (a * n + b * c))) ∈ openSquare x y s c n := by
  have e1 : (x + t * (s / 2 * (a * c - b * n)) - x) * c + (y + t * (s / 2 * (a * n + b * c)) - y) * n = t * (s / 2) * a := by
    have : (x + t * (s / 2 * (a * c - b * n)) - x) * c + (y + t * (s / 2 * (a * n + b * c)) - y) * n = t * (s / 2) * a * (c ^ 2 + n ^ 2) := by ring
    rw [this, h, mul_one]
  have e2 : (y + t * (s / 2 * (a * n + b * c)) - y) * c - (x + t * (s / 2 * (a * c - b * n)) - x) * n = t * (s / 2) * b := by
    have : (y + t * (s / 2 * (a * n + b * c)) - y) * c - (x + t * (s / 2 * (a * c - b * n)) - x) * n = t * (s / 2) * b * (c ^ 2 + n ^ 2) := by ring
    rw [this, h, mul_one]
  have p : 0 < t * (s / 2) := by positivity
  have q : t * (s / 2) < s / 2 := by have := mul_lt_mul_of_pos_right t1 (show 0 < s / 2 by linarith); linarith
  refine ⟨?_, ?_⟩
  · show |_| < _
    rw [e1, abs_mul, ha, abs_of_pos p]; linarith
  · show |_| < _
    rw [e2, abs_mul, hb, abs_of_pos p]; linarith

/-- **Erdős problem 106, k = 2.** If the unit square contains five open squares, in any position, no two of which have a common point,
then the sum of their sides is at most 2. -/
theorem erdos_106_five (x y s c n : Fin 5 → ℝ) (hs : ∀ i, 0 < s i) (hcn : ∀ i, c i ^ 2 + n i ^ 2 = 1)
    (inside : ∀ i, ∀ p ∈ openSquare (x i) (y i) (s i) (c i) (n i), 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1)
    (disj : ∀ i j, i ≠ j → Disjoint (openSquare (x i) (y i) (s i) (c i) (n i)) (openSquare (x j) (y j) (s j) (c j) (n j))) :
    ∑ i, s i ≤ 2 := by
  choose c' n' hc' hn' h1 hsq using fun i => fold (x i) (y i) (s i) (c i) (n i) (hcn i)
  simp only [hsq] at inside disj
  have one : |(1:ℝ)| = 1 := abs_one
  have mone : |(-1:ℝ)| = 1 := by rw [abs_neg, abs_one]
  let L : Layout :=
    { s := s, c := c', n := n'
      pos := fun z i => if z then y i - s i * (c' i + n' i) / 2 else x i - s i * (c' i + n' i) / 2
      s_pos := hs, c_nonneg := hc', n_nonneg := hn', unit := h1
      low := by
        intro z i
        cases z
        · have := limit (A := -(x i)) (B := s i / 2 * (c' i + n' i)) (M := 0) (fun t t0 t1 => by
            have := (inside i _ (mem_scaled (hs i) (h1 i) t0 t1 mone one)).1; simp only at this; linarith)
          simp only [Bool.false_eq_true, ite_false]; linarith
        · have := limit (A := -(y i)) (B := s i / 2 * (c' i + n' i)) (M := 0) (fun t t0 t1 => by
            have := (inside i _ (mem_scaled (hs i) (h1 i) t0 t1 mone mone)).2.2.1; simp only at this; linarith)
          simp only [ite_true]; linarith
      high := by
        intro z i
        cases z
        · have := limit (A := x i) (B := s i / 2 * (c' i + n' i)) (M := 1) (fun t t0 t1 => by
            have := (inside i _ (mem_scaled (hs i) (h1 i) t0 t1 one mone)).2.1; simp only at this; linarith)
          simp only [Bool.false_eq_true, ite_false]; linarith
        · have := limit (A := y i) (B := s i / 2 * (c' i + n' i)) (M := 1) (fun t t0 t1 => by
            have := (inside i _ (mem_scaled (hs i) (h1 i) t0 t1 one one)).2.2.2; simp only at this; linarith)
          simp only [ite_true]; linarith }
  have hL : L.Disjoint := by
    intro i j hij
    obtain ⟨f, u, hf, hg⟩ := geometric_hahn_banach_open_open (openSquare_convex (x i) (y i) (s i) (c' i) (n' i)) (openSquare_open _ _ _ _ _)
      (openSquare_convex (x j) (y j) (s j) (c' j) (n' j)) (openSquare_open _ _ _ _ _) (disj i j hij)
    have lin : ∀ p : ℝ × ℝ, f p = f (1, 0) * p.1 + f (0, 1) * p.2 := by
      intro p
      have : p = p.1 • ((1:ℝ), (0:ℝ)) + p.2 • ((0:ℝ), (1:ℝ)) := by ext <;> simp
      conv_lhs => rw [this, map_add, map_smul, map_smul]
      simp only [smul_eq_mul]; ring
    have cen : ∀ i, (x i, y i) ∈ openSquare (x i) (y i) (s i) (c' i) (n' i) := by
      intro i; have := hs i; unfold openSquare; simp; linarith
    have up : ∀ a b : ℝ, |a| = 1 → |b| = 1 → f (1, 0) * (x i + s i / 2 * (a * c' i - b * n' i)) + f (0, 1) * (y i + s i / 2 * (a * n' i + b * c' i)) ≤ u := by
      intro a b ha hb
      have := limit (A := f (1, 0) * x i + f (0, 1) * y i) (B := f (1, 0) * (s i / 2 * (a * c' i - b * n' i)) + f (0, 1) * (s i / 2 * (a * n' i + b * c' i))) (M := u)
        (fun t t0 t1 => by have := hf _ (mem_scaled (hs i) (h1 i) t0 t1 ha hb); rw [lin] at this; simp only at this; linarith)
      linarith
    have lo : ∀ a b : ℝ, |a| = 1 → |b| = 1 → u ≤ f (1, 0) * (x j + s j / 2 * (a * c' j - b * n' j)) + f (0, 1) * (y j + s j / 2 * (a * n' j + b * c' j)) := by
      intro a b ha hb
      have := limit (A := -(f (1, 0) * x j + f (0, 1) * y j)) (B := -(f (1, 0) * (s j / 2 * (a * c' j - b * n' j)) + f (0, 1) * (s j / 2 * (a * n' j + b * c' j)))) (M := -u)
        (fun t t0 t1 => by have := hg _ (mem_scaled (hs j) (h1 j) t0 t1 ha hb); rw [lin] at this; simp only at this; linarith)
      linarith
    refine ⟨f (1, 0), f (0, 1), ?_, ?_⟩
    · by_contra h
      rw [not_or, not_not, not_not] at h
      have a1 := hf _ (cen i); have a2 := hg _ (cen j)
      rw [lin, h.1, h.2] at a1 a2; linarith
    · have u0 := up (-1) (-1) mone mone; have u1 := up 1 (-1) one mone; have u2 := up 1 1 one one; have u3 := up (-1) 1 mone one
      have l0 := lo (-1) (-1) mone mone; have l1 := lo 1 (-1) one mone; have l2 := lo 1 1 one one; have l3 := lo (-1) 1 mone one
      intro k l
      fin_cases k <;> fin_cases l <;> simp [Layout.corner, L] <;> linarith
  have := Layout.f5 L hL
  have e : ∑ i, s i = L.total := by simp [Layout.total, Fin.sum_univ_five, L]
  rw [e]; exact this

#print axioms erdos_106_five
end F5
