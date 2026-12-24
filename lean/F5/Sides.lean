/- The neighbour lemma for all sides of P, in raw form, and the direction of a separating line. -/
import F5.Down
namespace F5
namespace Layout

theorem right_of (L : Layout) (hL : L.Disjoint) (P B : Fin 5) (hPB : P ≠ B) (h : L.Sched false P B)
    (b0 : 0 < L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) :
    (L.n P * (L.pos true P + L.s P * L.n P) + L.c P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P * (L.pos true B + F0 * L.s B) ∧
     L.n P * (L.pos true P + L.s P * L.n P) + L.c P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P * (L.pos true B + fx (L.c B) (L.n B) * L.s B) ∧
     L.n P * (L.s B + L.pos true P + L.s P * L.n P) + L.c P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.n P) ∨
    (L.n P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤
        L.c P * (L.pos true P + L.s P * L.n P - (L.pos true B + L.s B * (L.c B + L.n B) - F0 * L.s B)) ∧
     L.n P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤
        L.c P * (L.pos true P + L.s P * L.n P - (L.pos true B + L.s B * (L.c B + L.n B) - fx (L.n B) (L.c B) * L.s B)) ∧
     L.c P * L.s B + L.n P * (L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P)) ≤ L.c P * (L.pos true P + L.s P * L.n P)) := by
  have e : L.ov P B = L.s B - 1 + L.pos false P + L.s P * (L.c P + L.n P) := by unfold ov u; ring
  have b1 : L.ov P B ≤ L.s P * (L.u P - 1) := by
    have := L.high false B; unfold Sched at h; unfold ov; unfold u at *; linarith
  rcases nbrX L hL P B hPB h (by rw [e]; exact b0) b1 with ⟨⟨a1, a2⟩, a3, -⟩ | ⟨⟨a1, a2⟩, a3⟩
  · left; rw [e] at a1 a2 a3; unfold yR at a1 a2 a3; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · right; unfold BelowF at a3; rw [e] at a1 a2 a3; unfold yR at a1 a2 a3; unfold u at a1 a3; exact ⟨a1, a3, a2⟩

theorem refl_x (L : Layout) (i : Fin 5) : (L.refl true false).s i = L.s i ∧ (L.refl true false).c i = L.n i ∧ (L.refl true false).n i = L.c i ∧
    (L.refl true false).pos false i = 1 - L.pos false i - L.s i * (L.c i + L.n i) ∧ (L.refl true false).pos true i = L.pos true i := by
  simp [refl, moved]

theorem swap_x (L : Layout) (i : Fin 5) : (L.moved id true false false).s i = L.s i ∧ (L.moved id true false false).c i = L.n i ∧
    (L.moved id true false false).n i = L.c i ∧ (L.moved id true false false).pos false i = L.pos true i ∧ (L.moved id true false false).pos true i = L.pos false i := by
  simp [moved]

theorem refl_x_sched (L : Layout) (i j : Fin 5) (h : L.Sched false i j) : (L.refl true false).Sched false j i := by
  unfold Sched u at *
  rw [(refl_x L i).1, (refl_x L j).1, (refl_x L i).2.1, (refl_x L i).2.2.1, (refl_x L i).2.2.2.1, (refl_x L j).2.2.2.1]
  linarith

theorem refl_x_sched' (L : Layout) (i j : Fin 5) (h : (L.refl true false).Sched false j i) : L.Sched false i j := by
  unfold Sched u at *
  rw [(refl_x L i).1, (refl_x L j).1, (refl_x L i).2.1, (refl_x L i).2.2.1, (refl_x L i).2.2.2.1, (refl_x L j).2.2.2.1] at h
  linarith

theorem refl_x_schedy (L : Layout) (i j : Fin 5) : (L.refl true false).Sched true i j ↔ L.Sched true i j := by
  unfold Sched u
  rw [(refl_x L i).1, (refl_x L j).1, (refl_x L j).2.1, (refl_x L j).2.2.1, (refl_x L i).2.2.2.2, (refl_x L j).2.2.2.2, add_comm (L.n j)]

theorem refl_dis (L : Layout) (hL : L.Disjoint) (fx fy : Bool) : (L.refl fx fy).Disjoint :=
  moved_disjoint L id false fx fy (fun _ _ h => h) hL

theorem left_of (L : Layout) (hL : L.Disjoint) (P A : Fin 5) (hPA : P ≠ A) (h : L.Sched false A P)
    (b0 : 0 < L.s A - L.pos false P) :
    (L.c P * (L.pos true P + L.s P * L.c P) + L.n P * (L.s A - L.pos false P) ≤ L.c P * (L.pos true A + F0 * L.s A) ∧
     L.c P * (L.pos true P + L.s P * L.c P) + L.n P * (L.s A - L.pos false P) ≤ L.c P * (L.pos true A + fx (L.n A) (L.c A) * L.s A)) ∨
    (L.n P * L.s A + L.c P * (L.s A - L.pos false P) ≤ L.n P * (L.pos true P + L.s P * L.c P)) := by
  have k := right_of (L.refl true false) (refl_dis L hL true false) P A hPA (refl_x_sched L A P h)
  obtain ⟨p1, p2, p3, p4, p5⟩ := refl_x L P
  obtain ⟨a1, a2, a3, a4, a5⟩ := refl_x L A
  rw [p1, p2, p3, p4, p5, a1, a2, a3, a5] at k
  have e : L.s A - 1 + (1 - L.pos false P - L.s P * (L.c P + L.n P)) + L.s P * (L.n P + L.c P) = L.s A - L.pos false P := by ring
  rw [e] at k
  exact (k b0).imp (fun h => ⟨h.1, h.2.1⟩) (fun h => h.2.2)

/-- top neighbour: beyond the upper right edge of P, or left of P's top vertex -/
theorem top_of (L : Layout) (hL : L.Disjoint) (P E : Fin 5) (hPE : P ≠ E) (h : L.Sched true P E)
    (b0 : 0 < L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) :
    (L.n P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) + L.c P * (L.pos false P + L.s P * L.c P) ≤ L.c P * (L.pos false E + F0 * L.s E) ∧
     L.n P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) + L.c P * (L.pos false P + L.s P * L.c P) ≤ L.c P * (L.pos false E + fx (L.n E) (L.c E) * L.s E) ∧
     L.c P * (L.s E + L.pos false P + L.s P * L.c P) + L.n P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤ L.c P) ∨
    (L.c P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤
        L.n P * (L.pos false P + L.s P * L.c P - (L.pos false E + L.s E * (L.c E + L.n E) - F0 * L.s E)) ∧
     L.c P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤
        L.n P * (L.pos false P + L.s P * L.c P - (L.pos false E + L.s E * (L.c E + L.n E) - fx (L.c E) (L.n E) * L.s E)) ∧
     L.n P * L.s E + L.c P * (L.s E - 1 + L.pos true P + L.s P * (L.c P + L.n P)) ≤ L.n P * (L.pos false P + L.s P * L.c P)) := by
  obtain ⟨p1, p2, p3, p4, p5⟩ := swap_x L P
  obtain ⟨a1, a2, a3, a4, a5⟩ := swap_x L E
  have k := right_of (L.moved id true false false) (moved_disjoint L id true false false (fun _ _ h => h) hL) P E hPE (by
    unfold Sched u at *; rw [p1, p4, a1, a2, a3, a4]; linarith)
  rw [p1, p2, p3, p4, p5, a1, a2, a3, a5, add_comm (L.n P), add_comm (L.n E)] at k
  rcases k b0 with ⟨k1, k2, k3⟩ | ⟨k1, k2, k3⟩
  · left; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · right; exact ⟨k1, k2, k3⟩

/-- If `i`, `j` cannot be scheduled on x and `j` not before `i` on y, the normal of every separating line points upwards. -/
theorem up_of (L : Layout) (i j : Fin 5) {a b : ℝ} (hab : a ≠ 0 ∨ b ≠ 0) (H : L.SepAB i j a b)
    (h1 : ¬ L.Sched false i j) (h2 : ¬ L.Sched false j i) (h3 : ¬ L.Sched true j i) : 0 < b := by
  by_contra hb; rw [not_lt] at hb
  have h00 := H 0 0; have h01 := H 0 1; have h02 := H 0 2; have h03 := H 0 3
  have h10 := H 1 0; have h11 := H 1 1; have h12 := H 1 2; have h13 := H 1 3
  have h20 := H 2 0; have h21 := H 2 1; have h22 := H 2 2; have h23 := H 2 3
  have h30 := H 3 0; have h31 := H 3 1; have h32 := H 3 2; have h33 := H 3 3
  clear H
  simp only [corner] at h00 h01 h02 h03 h10 h11 h12 h13 h20 h21 h22 h23 h30 h31 h32 h33
  have pos : 0 < |a| + -b := by
    rcases hab with h | h
    · linarith [abs_pos.mpr h]
    · have := lt_of_le_of_ne hb h; linarith [abs_nonneg a]
  rcases le_total 0 a with ha | ha
  · have S : (L.refl false true).SepAB i j a (-b) := by
      intro k l; fin_cases k <;> fin_cases l <;> simp [corner, refl, moved] <;> linarith
    rw [abs_of_nonneg ha] at pos
    rcases lemmaP_pos _ i j ha (neg_nonneg.2 hb) pos S with h | h
    · apply h1; unfold Sched at *; rw [refl_u] at h; simp [refl, moved] at h; exact h
    · apply h3; unfold Sched at *; rw [refl_u] at h; unfold u at *; simp [refl, moved] at h; linarith
  · have S : (L.refl true true).SepAB i j (-a) (-b) := by
      intro k l; fin_cases k <;> fin_cases l <;> simp [corner, refl, moved] <;> linarith
    rw [abs_of_nonpos ha] at pos
    rcases lemmaP_pos _ i j (neg_nonneg.2 ha) (neg_nonneg.2 hb) pos S with h | h
    · apply h2; unfold Sched at *; rw [refl_u] at h; unfold u at *; simp [refl, moved] at h; linarith
    · apply h3; unfold Sched at *; rw [refl_u] at h; unfold u at *; simp [refl, moved] at h; linarith

theorem not_both (L : Layout) (z : Bool) (i j : Fin 5) (h : L.Sched z i j) : ¬ L.Sched z j i := by
  intro g
  unfold Sched at *
  have b1 := L.u_le i; have b2 := L.u_le j; have p1 := L.s_pos i; have p2 := L.s_pos j
  have q1 := mul_le_mul_of_nonneg_left b1 p1.le; have q2 := mul_le_mul_of_nonneg_left b2 p2.le
  linarith
end Layout
end F5
