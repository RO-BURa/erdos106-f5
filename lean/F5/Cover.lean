/-
Covering lemma: five squares, every pair joined by an edge on the x- or the y-axis, no directed 3-cycle on an axis.
Then the graph contains one of the five shapes S4, S3, N28, N29, N30 (up to the symmetries of the square).
The proof is a decision tree (`F5/CoverTree.lean`) whose checker is proved correct here and evaluated by the Lean kernel.
-/
namespace F5

/-- An edge relation: `E z i j` means "square `i` comes before square `j` on axis `z`" (`false` = x, `true` = y). -/
abbrev Edges := Bool → Fin 5 → Fin 5 → Prop

/-- The shapes as lists of edges (axis, from, to). The first one is a 3-cycle, which is excluded by hypothesis. -/
def base : Nat → List (Bool × Nat × Nat)
  | 0 => [(false,0,1),(false,1,2),(false,2,0)]                                              -- cycle
  | 1 => [(false,0,1),(false,1,2),(false,2,3)]                                              -- S4
  | 2 => [(false,1,0),(false,0,2),(false,3,0),(false,0,4)]                                  -- S3, both pairs on one axis
  | 3 => [(false,1,0),(false,0,2),(true,3,0),(true,0,4)]                                    -- S3, two axes
  | 4 => [(false,0,1),(false,1,2),(false,1,3),(true,2,3),(true,3,4)]                        -- N28: a P r Q e
  | 5 => [(false,0,1),(false,1,3),(false,0,2),(false,2,4),(true,1,2),(true,3,4)]            -- N29: A P Q R S
  | _ => [(false,0,1),(false,1,2),(false,3,4),(true,0,3),(true,2,4),(true,1,3)]             -- N30: A P B D E

/-- Code of an edge: `25*axis + 5*from + to`. -/
def code (z : Bool) (i j : Nat) : Nat := (if z then 25 else 0) + (5 * i + j)

/-- Leaf number `c = 10 + k*8 + 4*sw + 2*fx + fy + 56*q`, `q` the permutation in base 5. -/
def perm (c n : Nat) : Nat := (c - 10) / 56 / 5 ^ n % 5
def kind (c : Nat) : Nat := (c - 10) % 56 / 8
def sw (c : Nat) : Bool := (c - 10) % 8 / 4 == 1
def fx (c : Nat) : Bool := (c - 10) % 4 / 2 == 1
def fy (c : Nat) : Bool := (c - 10) % 2 == 1

def img (c : Nat) (e : Bool × Nat × Nat) : Nat :=
  let i := perm c e.2.1
  let j := perm c e.2.2
  if (if e.1 then fy c else fx c) then code (e.1 ^^ sw c) j i else code (e.1 ^^ sw c) i j

def distinct (c : Nat) : Bool :=
  let a := perm c 0; let b := perm c 1; let d := perm c 2; let e := perm c 3; let f := perm c 4
  a != b && a != d && a != e && a != f && b != d && b != e && b != f && d != e && d != f && e != f

inductive T
  | leaf (c : Nat)
  | node (i j : Nat) (a b c d : T)

def T.check : T → List Nat → Bool
  | .leaf c, G => distinct c && (base (kind c)).all fun e => G.contains (img c e)
  | .node i j a b c d, G => Nat.blt i 5 && Nat.blt j 5 && i != j &&
      (a.check (code false i j :: G) && b.check (code false j i :: G) &&
       c.check (code true i j :: G) && d.check (code true j i :: G))

theorem T.sound (Q : Nat → Prop)
    (hQ : ∀ i j, i < 5 → j < 5 → i ≠ j → Q (code false i j) ∨ Q (code false j i) ∨ Q (code true i j) ∨ Q (code true j i)) :
    ∀ (t : T) (G : List Nat), t.check G = true → (∀ n ∈ G, Q n) →
      ∃ c, distinct c = true ∧ ∀ e ∈ base (kind c), Q (img c e)
  | .leaf c, G, h, hG => by
      simp only [T.check, Bool.and_eq_true, List.all_eq_true] at h
      exact ⟨c, h.1, fun e he => hG _ (List.contains_iff_mem.mp (h.2 e he))⟩
  | .node i j a b c d, G, h, hG => by
      simp only [T.check, Bool.and_eq_true, Nat.blt_eq, bne_iff_ne, ne_eq] at h
      obtain ⟨⟨⟨hi, hj⟩, hij⟩, ⟨⟨ha, hb⟩, hc⟩, hd⟩ := h
      have ext : ∀ m, Q m → ∀ n ∈ m :: G, Q n := fun m hm n hn => by
        cases hn with
        | head => exact hm
        | tail _ h' => exact hG n h'
      rcases hQ i j hi hj hij with q | q | q | q
      · exact T.sound Q hQ a _ ha (ext _ q)
      · exact T.sound Q hQ b _ hb (ext _ q)
      · exact T.sound Q hQ c _ hc (ext _ q)
      · exact T.sound Q hQ d _ hd (ext _ q)

/-- Reads a tree in prefix order. Entries below 10 are pairs, the others are leaves. Nothing has to be proved about this function. -/
def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]

def parse : Nat → List Nat → T × List Nat
  | 0, l => (.leaf 0, l)
  | _+1, [] => (.leaf 0, [])
  | f+1, x :: l =>
    if Nat.blt x 10 then
      let p := pairs.getD x (0,0)
      match parse f l with
      | (a, l) => match parse f l with
        | (b, l) => match parse f l with
          | (c, l) => match parse f l with
            | (d, l) => (.node p.1 p.2 a b c d, l)
    else (.leaf x, l)

end F5
