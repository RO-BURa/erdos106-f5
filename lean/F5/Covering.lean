/- The covering lemma in readable form. -/
import F5.CoverTree
namespace F5

/-- The five shapes, for squares numbered 0..4. `E false` are the x-edges, `E true` the y-edges. -/
def S4 (E : Edges) : Prop := E false 0 1 ∧ E false 1 2 ∧ E false 2 3
/-- Square 0 is the middle of two disjoint pairs, on one axis or on two. -/
def S3 (E : Edges) : Prop :=
  (E false 1 0 ∧ E false 0 2 ∧ E false 3 0 ∧ E false 0 4) ∨ (E false 1 0 ∧ E false 0 2 ∧ E true 3 0 ∧ E true 0 4)
/-- a = 0, P = 1, r = 2, Q = 3, e = 4. -/
def N28 (E : Edges) : Prop := E false 0 1 ∧ E false 1 2 ∧ E false 1 3 ∧ E true 2 3 ∧ E true 3 4
/-- A = 0, P = 1, Q = 2, R = 3, S = 4. -/
def N29 (E : Edges) : Prop :=
  E false 0 1 ∧ E false 1 3 ∧ E false 0 2 ∧ E false 2 4 ∧ E true 1 2 ∧ E true 3 4
/-- A = 0, P = 1, B = 2, D = 3, E = 4. -/
def N30 (E : Edges) : Prop :=
  E false 0 1 ∧ E false 1 2 ∧ E false 3 4 ∧ E true 0 3 ∧ E true 2 4 ∧ E true 1 3

/-- The edges after renumbering the squares by `σ`, exchanging the axes (`sw`) and reflecting x (`fx`) or y (`fy`). -/
def move (E : Edges) (σ : Fin 5 → Fin 5) (sw fx fy : Bool) : Edges := fun z i j =>
  if (if z then fy else fx) = true then E (z ^^ sw) (σ j) (σ i) else E (z ^^ sw) (σ i) (σ j)

/-- Edge with a given code. -/
def Qof (E : Edges) (n : Nat) : Prop :=
  E (Nat.ble 25 n) ⟨n / 5 % 5, Nat.mod_lt _ (by decide)⟩ ⟨n % 5, Nat.mod_lt _ (by decide)⟩

theorem Qof_code (E : Edges) (z : Bool) (i j : Nat) (hi : i < 5) (hj : j < 5) :
    Qof E (code z i j) ↔ E z ⟨i, hi⟩ ⟨j, hj⟩ := by
  have h1 : (if z = true then 25 else 0) + (5 * i + j) = code z i j := rfl
  have a : code z i j / 5 % 5 = i := by unfold code; split <;> omega
  have b : code z i j % 5 = j := by unfold code; split <;> omega
  have c : Nat.ble 25 (code z i j) = z := by
    cases z
    · have h : code false i j < 25 := by simp [code]; omega
      cases hb : Nat.ble 25 (code false i j)
      · rfl
      · exact absurd (Nat.le_of_ble_eq_true hb) (by omega)
    · have : 25 ≤ code true i j := by simp [code]
      simpa [Nat.ble_eq] using this
  unfold Qof
  simp only [a, b, c]

def pf (c : Nat) (i : Fin 5) : Fin 5 := ⟨perm c i, Nat.mod_lt _ (by decide)⟩

theorem Qof_img (E : Edges) (c : Nat) (z : Bool) (i j : Fin 5) (h : Qof E (img c (z, i.1, j.1))) :
    move E (pf c) (sw c) (fx c) (fy c) z i j := by
  have h2 : Qof E (if (if z then fy c else fx c) = true then code (z ^^ sw c) (pf c j).1 (pf c i).1
      else code (z ^^ sw c) (pf c i).1 (pf c j).1) := h
  unfold move
  cases hb : (if z then fy c else fx c)
  · rw [hb] at h2; exact (Qof_code E _ _ _ (pf c i).2 (pf c j).2).mp h2
  · rw [hb] at h2; exact (Qof_code E _ _ _ (pf c j).2 (pf c i).2).mp h2

theorem pf_inj (c : Nat) (h : distinct c = true) : ∀ i j, pf c i = pf c j → i = j := by
  simp only [distinct, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
  intro i j hij
  have hij' : perm c i.1 = perm c j.1 := congrArg Fin.val hij
  match i, j with
  | ⟨0, _⟩, ⟨0, _⟩ | ⟨1, _⟩, ⟨1, _⟩ | ⟨2, _⟩, ⟨2, _⟩ | ⟨3, _⟩, ⟨3, _⟩ | ⟨4, _⟩, ⟨4, _⟩ => rfl
  | ⟨0, _⟩, ⟨1, _⟩ | ⟨0, _⟩, ⟨2, _⟩ | ⟨0, _⟩, ⟨3, _⟩ | ⟨0, _⟩, ⟨4, _⟩ | ⟨1, _⟩, ⟨2, _⟩ | ⟨1, _⟩, ⟨3, _⟩ | ⟨1, _⟩, ⟨4, _⟩
  | ⟨2, _⟩, ⟨3, _⟩ | ⟨2, _⟩, ⟨4, _⟩ | ⟨3, _⟩, ⟨4, _⟩ | ⟨1, _⟩, ⟨0, _⟩ | ⟨2, _⟩, ⟨0, _⟩ | ⟨3, _⟩, ⟨0, _⟩ | ⟨4, _⟩, ⟨0, _⟩
  | ⟨2, _⟩, ⟨1, _⟩ | ⟨3, _⟩, ⟨1, _⟩ | ⟨4, _⟩, ⟨1, _⟩ | ⟨3, _⟩, ⟨2, _⟩ | ⟨4, _⟩, ⟨2, _⟩ | ⟨4, _⟩, ⟨3, _⟩ =>
    simp only at hij'; omega

/-- **Covering lemma.** If every pair of five squares has an edge on some axis and no axis has a directed 3-cycle,
then after renumbering and a symmetry of the square one of the five shapes is present. -/
theorem covering (E : Edges)
    (total : ∀ i j, i ≠ j → E false i j ∨ E false j i ∨ E true i j ∨ E true j i)
    (acyclic : ∀ z i j k, E z i j → E z j k → E z k i → False) :
    ∃ (σ : Fin 5 → Fin 5) (sw fx fy : Bool), (∀ i j, σ i = σ j → i = j) ∧
      let E' := move E σ sw fx fy
      S4 E' ∨ S3 E' ∨ N28 E' ∨ N29 E' ∨ N30 E' := by
  obtain ⟨c, hd, hc⟩ := T.sound (Qof E) (fun i j hi hj hij => by
    simp only [Qof_code E _ _ _ hi hj, Qof_code E _ _ _ hj hi]
    exact total ⟨i, hi⟩ ⟨j, hj⟩ (fun h => hij (congrArg Fin.val h))) tree [] tree_ok (fun n hn => by cases hn)
  have key : ∀ (z : Bool) (i j : Fin 5), (z, i.1, j.1) ∈ base (kind c) → move E (pf c) (sw c) (fx c) (fy c) z i j :=
    fun z i j h => Qof_img E c z i j (hc _ h)
  refine ⟨pf c, sw c, fx c, fy c, pf_inj c hd, ?_⟩
  match hk : kind c with
  | 0 =>
    rw [hk] at key
    have h1 := key false 0 1 (by decide); have h2 := key false 1 2 (by decide); have h3 := key false 2 0 (by decide)
    exfalso
    unfold move at h1 h2 h3
    cases hb : fx c
    · simp only [hb, Bool.false_eq_true, ite_false] at h1 h2 h3; exact acyclic _ _ _ _ h1 h2 h3
    · simp only [hb, Bool.false_eq_true, ite_true, ite_false] at h1 h2 h3; exact acyclic _ _ _ _ h1 h3 h2
  | 1 =>
    rw [hk] at key
    exact .inl ⟨key false 0 1 (by decide), key false 1 2 (by decide), key false 2 3 (by decide)⟩
  | 2 =>
    rw [hk] at key
    exact .inr (.inl (.inl ⟨key false 1 0 (by decide), key false 0 2 (by decide), key false 3 0 (by decide), key false 0 4 (by decide)⟩))
  | 3 =>
    rw [hk] at key
    exact .inr (.inl (.inr ⟨key false 1 0 (by decide), key false 0 2 (by decide), key true 3 0 (by decide), key true 0 4 (by decide)⟩))
  | 4 =>
    rw [hk] at key
    exact .inr (.inr (.inl ⟨key false 0 1 (by decide), key false 1 2 (by decide), key false 1 3 (by decide), key true 2 3 (by decide), key true 3 4 (by decide)⟩))
  | 5 =>
    rw [hk] at key
    exact .inr (.inr (.inr (.inl ⟨key false 0 1 (by decide), key false 1 3 (by decide), key false 0 2 (by decide), key false 2 4 (by decide), key true 1 2 (by decide), key true 3 4 (by decide)⟩)))
  | n+6 =>
    rw [hk, show base (n+6) = base 6 from rfl] at key
    exact .inr (.inr (.inr (.inr ⟨key false 0 1 (by decide), key false 1 2 (by decide), key false 3 4 (by decide), key true 0 3 (by decide), key true 2 4 (by decide), key true 1 3 (by decide)⟩)))

#print axioms covering
end F5
