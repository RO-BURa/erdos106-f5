/-
The frame of the whole argument: disjointness by separating lines, the symmetries of the square,
and the reduction of f(5) ≤ 2 to statements about pairs and to the shapes N29 and N30.
-/
import F5.N28
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
namespace F5
namespace Layout

/-- The four corners of square `i`: bottom, right, top, left. -/
def corner (L : Layout) (i : Fin 5) : Fin 4 → ℝ × ℝ
  | 0 => (L.pos false i + L.s i * L.n i, L.pos true i)
  | 1 => (L.pos false i + L.s i * (L.c i + L.n i), L.pos true i + L.s i * L.n i)
  | 2 => (L.pos false i + L.s i * L.c i, L.pos true i + L.s i * (L.c i + L.n i))
  | 3 => (L.pos false i, L.pos true i + L.s i * L.c i)

/-- Squares `i` and `j` are separated by a line. For convex sets this is the same as having disjoint interiors, see `Statement.lean`. -/
def Sep (L : Layout) (i j : Fin 5) : Prop :=
  ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ ∀ k l : Fin 4,
    a * (L.corner i k).1 + b * (L.corner i k).2 ≤ a * (L.corner j l).1 + b * (L.corner j l).2

def Disjoint (L : Layout) : Prop := ∀ i j, i ≠ j → L.Sep i j

/-- Renumbering by `σ`, exchange of the axes (`sw`), reflections of x (`fx`) and y (`fy`). -/
def moved (L : Layout) (σ : Fin 5 → Fin 5) (sw fx fy : Bool) : Layout where
  s i := L.s (σ i)
  c i := if (sw ^^ fx ^^ fy) = true then L.n (σ i) else L.c (σ i)
  n i := if (sw ^^ fx ^^ fy) = true then L.c (σ i) else L.n (σ i)
  pos z i := if (if z then fy else fx) = true
    then 1 - L.pos (z ^^ sw) (σ i) - L.s (σ i) * (L.c (σ i) + L.n (σ i)) else L.pos (z ^^ sw) (σ i)
  s_pos i := L.s_pos _
  c_nonneg i := by split; exact L.n_nonneg _; exact L.c_nonneg _
  n_nonneg i := by split; exact L.c_nonneg _; exact L.n_nonneg _
  unit i := by
    have := L.unit (σ i)
    split <;> linarith
  low z i := by
    have h1 := L.low (z ^^ sw) (σ i); have h2 := L.high (z ^^ sw) (σ i)
    cases (if z then fy else fx) <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> linarith
  high z i := by
    have h1 := L.low (z ^^ sw) (σ i); have h2 := L.high (z ^^ sw) (σ i)
    have h3 : (if (sw ^^ fx ^^ fy) = true then L.n (σ i) else L.c (σ i))
        + (if (sw ^^ fx ^^ fy) = true then L.c (σ i) else L.n (σ i)) = L.c (σ i) + L.n (σ i) := by
      split
      · exact add_comm _ _
      · rfl
    rw [h3]
    cases (if z then fy else fx) <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> linarith

theorem moved_u (L : Layout) (σ sw fx fy) (i : Fin 5) : (L.moved σ sw fx fy).u i = L.u (σ i) := by
  simp only [u, moved]
  split
  · exact add_comm _ _
  · rfl

theorem moved_sched (L : Layout) (σ sw fx fy) (z : Bool) (i j : Fin 5)
    (h : move L.Sched σ sw fx fy z i j) : (L.moved σ sw fx fy).Sched z i j := by
  unfold Sched
  rw [moved_u]
  unfold move at h
  simp only [moved]
  cases hb : (if z then fy else fx)
  · rw [hb] at h
    simp only [Bool.false_eq_true, ite_false] at h ⊢
    exact h
  · rw [hb] at h
    simp only [ite_true] at h ⊢
    unfold Sched u at h; unfold u
    linarith

theorem moved_total (L : Layout) (σ sw fx fy) (hσ : ∀ i j, σ i = σ j → i = j) :
    (L.moved σ sw fx fy).total = L.total := by
  have e : ∀ M : Layout, M.total = ∑ i, M.s i := fun M => by simp [total, Fin.sum_univ_five]
  rw [e, e]
  have : Function.Bijective σ := Finite.injective_iff_bijective.mp (fun i j h => hσ i j h)
  exact this.sum_comp L.s

set_option maxHeartbeats 2000000 in
theorem moved_disjoint (L : Layout) (σ sw fx fy) (hσ : ∀ i j, σ i = σ j → i = j) (h : L.Disjoint) :
    (L.moved σ sw fx fy).Disjoint := by
  intro i j hij
  obtain ⟨a, b, hab, H⟩ := h (σ i) (σ j) (fun e => hij (hσ i j e))
  have H' := fun k l => H k l
  simp only [corner] at H'
  have h00 := H 0 0; have h01 := H 0 1; have h02 := H 0 2; have h03 := H 0 3
  have h10 := H 1 0; have h11 := H 1 1; have h12 := H 1 2; have h13 := H 1 3
  have h20 := H 2 0; have h21 := H 2 1; have h22 := H 2 2; have h23 := H 2 3
  have h30 := H 3 0; have h31 := H 3 1; have h32 := H 3 2; have h33 := H 3 3
  clear H H'
  simp only [corner] at h00 h01 h02 h03 h10 h11 h12 h13 h20 h21 h22 h23 h30 h31 h32 h33
  have flip : ∀ x : ℝ, x ≠ 0 → -x ≠ 0 := fun x hx => neg_ne_zero.mpr hx
  cases sw <;> cases fx <;> cases fy
  · refine ⟨a, b, hab, fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith
  · refine ⟨a, -b, hab.imp id (flip b), fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith
  · refine ⟨-a, b, hab.imp (flip a) id, fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith
  · refine ⟨-a, -b, hab.imp (flip a) (flip b), fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith
  · refine ⟨b, a, hab.symm, fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith
  · refine ⟨b, -a, hab.symm.imp id (flip a), fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith
  · refine ⟨-b, a, hab.symm.imp (flip b) id, fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith
  · refine ⟨-b, -a, hab.symm.imp (flip b) (flip a), fun k l => ?_⟩
    fin_cases k <;> fin_cases l <;> simp [corner, moved] <;> linarith

/-- Schedulable, and directed from the box with the smaller centre to the other one (ties by number). -/
def Edge (L : Layout) (z : Bool) (i j : Fin 5) : Prop :=
  L.Sched z i j ∧ (2 * L.pos z i + L.s i * L.u i < 2 * L.pos z j + L.s j * L.u j ∨
    (2 * L.pos z i + L.s i * L.u i = 2 * L.pos z j + L.s j * L.u j ∧ i < j))

theorem edge_of_sched (L : Layout) (z : Bool) (i j : Fin 5) (hij : i ≠ j) (h : L.Sched z i j) :
    L.Edge z i j ∨ L.Edge z j i := by
  unfold Edge
  rcases lt_trichotomy (2 * L.pos z i + L.s i * L.u i) (2 * L.pos z j + L.s j * L.u j) with g | g | g
  · exact .inl ⟨h, .inl g⟩
  · rcases lt_or_gt_of_ne hij with q | q
    · exact .inl ⟨h, .inr ⟨g, q⟩⟩
    · refine .inr ⟨?_, .inr ⟨g.symm, q⟩⟩
      unfold Sched at *; linarith
  · refine .inr ⟨?_, .inl g⟩
    unfold Sched at *; linarith

theorem edge_acyclic (L : Layout) (z : Bool) (i j k : Fin 5) (h1 : L.Edge z i j) (h2 : L.Edge z j k)
    (h3 : L.Edge z k i) : False := by
  obtain ⟨-, h1⟩ := h1; obtain ⟨-, h2⟩ := h2; obtain ⟨-, h3⟩ := h3
  rcases h1 with h1 | ⟨h1, g1⟩ <;> rcases h2 with h2 | ⟨h2, g2⟩ <;> rcases h3 with h3 | ⟨h3, g3⟩ <;>
    first | linarith | exact absurd (g1.trans (g2.trans g3)) (lt_irrefl _)

theorem move_mono {E F : Edges} (h : ∀ z i j, E z i j → F z i j) (σ sw fx fy) (z : Bool) (i j : Fin 5)
    (g : move E σ sw fx fy z i j) : move F σ sw fx fy z i j := by
  unfold move at *
  cases hb : (if z then fy else fx)
  · rw [hb] at g; simp only [Bool.false_eq_true, ite_false] at g ⊢; exact h _ _ _ g
  · rw [hb] at g; simp only [ite_true] at g ⊢; exact h _ _ _ g

/-- **Frame theorem.** Suppose that for all layouts of disjoint squares the facts in `Geo` hold (Lemma P, L3, S7)
and that the shapes N29 and N30 give total ≤ 2. Then every layout of five disjoint squares has total ≤ 2.
The hypotheses `geo`, `n29`, `n30` are proved in `Geo.lean`, `N29.lean` and `N30.lean`. -/
theorem f5_le_two
    (geo : ∀ L : Layout, L.Disjoint → L.Geo)
    (n29 : ∀ L : Layout, L.Disjoint → N29 L.Sched → L.total ≤ 2)
    (n30 : ∀ L : Layout, L.Disjoint → N30 L.Sched → L.total ≤ 2)
    (L : Layout) (hL : L.Disjoint) : L.total ≤ 2 := by
  obtain ⟨σ, sw, fx, fy, hσ, hs⟩ := covering L.Edge (fun i j hij => by
    rcases (geo L hL).lemmaP i j hij with h | h | h | h
    · rcases edge_of_sched L _ _ _ hij h with g | g <;> simp [g]
    · rcases edge_of_sched L _ _ _ hij.symm h with g | g <;> simp [g]
    · rcases edge_of_sched L _ _ _ hij h with g | g <;> simp [g]
    · rcases edge_of_sched L _ _ _ hij.symm h with g | g <;> simp [g]) (edge_acyclic L)
  have hM := moved_disjoint L σ sw fx fy hσ hL
  have G := geo _ hM
  have k : ∀ z i j, move L.Edge σ sw fx fy z i j → (L.moved σ sw fx fy).Sched z i j :=
    fun z i j h => moved_sched L σ sw fx fy z i j (move_mono (fun _ _ _ h => h.1) σ sw fx fy z i j h)
  rw [← moved_total L σ sw fx fy hσ]
  rcases hs with h | h | h | h | h
  · obtain ⟨a, b, c⟩ := h
    have := s4 G (e := 4) (by decide) (by decide) (k _ _ _ a) (k _ _ _ b) (k _ _ _ c)
    unfold total; linarith
  · rcases h with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩
    · have := s3 (k _ _ _ a) (k _ _ _ b) (k _ _ _ c) (k _ _ _ d); unfold total; linarith
    · have := s3 (k _ _ _ a) (k _ _ _ b) (k _ _ _ c) (k _ _ _ d); unfold total; linarith
  · obtain ⟨a, b, c, d, e⟩ := h
    have := Layout.n28 G (by decide) (by decide) (by decide) (k _ _ _ a) (k _ _ _ b) (k _ _ _ c) (.inl ⟨k _ _ _ d, k _ _ _ e⟩)
    unfold total; linarith
  · obtain ⟨a, b, c, d, e, f⟩ := h
    exact n29 _ hM ⟨k _ _ _ a, k _ _ _ b, k _ _ _ c, k _ _ _ d, k _ _ _ e, k _ _ _ f⟩
  · obtain ⟨a, b, c, d, e, f⟩ := h
    exact n30 _ hM ⟨k _ _ _ a, k _ _ _ b, k _ _ _ c, k _ _ _ d, k _ _ _ e, k _ _ _ f⟩

#print axioms f5_le_two
end Layout
end F5
