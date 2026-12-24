/- The definitions are not empty: five disjoint squares with total exactly 2. So the bound 2 cannot be improved. -/
import F5.Geo
namespace F5
namespace Layout

/-- One square of side 2/3 in a corner and four squares of side 1/3. -/
noncomputable def sharp : Layout where
  s := ![2/3, 1/3, 1/3, 1/3, 1/3]
  c := fun _ => 1
  n := fun _ => 0
  pos := fun z => if z then ![0, 0, 1/3, 2/3, 2/3] else ![0, 2/3, 2/3, 0, 1/3]
  s_pos i := by fin_cases i <;> norm_num
  c_nonneg _ := by norm_num
  n_nonneg _ := by norm_num
  unit _ := by norm_num
  low z i := by cases z <;> fin_cases i <;> norm_num
  high z i := by cases z <;> fin_cases i <;> norm_num

theorem sharp_total : sharp.total = 2 := by simp [total, sharp]; norm_num

theorem sharp_disjoint : sharp.Disjoint := by
  have h : ∀ i j : Fin 5, i < j → sharp.Sep i j ∨ sharp.Sep j i := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp at hij <;> first
      | (left; refine ⟨1, 0, by norm_num, fun k l => ?_⟩; fin_cases k <;> fin_cases l <;> simp [corner, sharp] <;> norm_num; done)
      | (left; refine ⟨0, 1, by norm_num, fun k l => ?_⟩; fin_cases k <;> fin_cases l <;> simp [corner, sharp] <;> norm_num; done)
      | (right; refine ⟨1, 0, by norm_num, fun k l => ?_⟩; fin_cases k <;> fin_cases l <;> simp [corner, sharp] <;> norm_num; done)
  have sym : ∀ i j, sharp.Sep i j → sharp.Sep j i := by
    rintro i j ⟨a, b, hab, H⟩
    exact ⟨-a, -b, hab.imp neg_ne_zero.mpr neg_ne_zero.mpr, fun k l => by have := H l k; linarith⟩
  intro i j hij
  rcases lt_or_gt_of_ne hij with q | q
  · exact (h i j q).elim id (sym _ _)
  · exact (h j i q).elim (sym _ _) id

end Layout
end F5
