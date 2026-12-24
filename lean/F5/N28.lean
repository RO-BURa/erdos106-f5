/- N28: a → P → r, a → P → Q on one axis and r, Q, e a path on the other axis. Then total ≤ 2.
Everything is reduced to inequalities between real numbers, with S1, L3 and S7 as input. -/
import F5.Layout
namespace F5
namespace Layout
variable {L : Layout}

/-- linear lower bound for φ (tangent at u = 7/5) -/
theorem phi_ge (i : Fin 5) : 0.244897 * L.u i - 0.285715 ≤ L.phi i := by
  have h := L.one_le_u i
  unfold phi
  rw [le_div_iff₀ (by linarith)]
  nlinarith [sq_nonneg (L.u i - 7/5), sq_nonneg (L.u i)]

/-- σ/u is at least `t` if `u² (t² + (1-t)²) ≥ 1`. -/
theorem sig_ge (i : Fin 5) (t : ℝ) (ht : t ≤ 1/2) (h : 1 ≤ L.u i ^ 2 * (t ^ 2 + (1 - t) ^ 2)) : t * L.u i ≤ L.sig i := by
  have h1 := L.c_nonneg i; have h2 := L.n_nonneg i; have h3 := L.unit i; have hu := L.one_le_u i
  by_contra hc
  push Not at hc
  -- both cases are symmetric in c and n
  have key : ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → x ^ 2 + y ^ 2 = 1 → x + y = L.u i → x < t * L.u i → False := by
    intro x y hx hy hxy hs hlt
    have e : y = L.u i - x := by linarith
    subst e
    -- x² + (u-x)² > (tu)² + (u-tu)² because x < tu ≤ u/2
    have : 0 < (t * L.u i - x) * (L.u i - x - t * L.u i) := by
      apply mul_pos (by linarith)
      nlinarith
    nlinarith
  unfold sig at hc
  rcases min_lt_iff.mp hc with hh | hh
  · exact key _ _ h1 h2 h3 rfl hh
  · exact key _ _ h2 h1 (by linarith) (by unfold u; ring) hh

set_option maxHeartbeats 4000000 in
theorem n28 (G : L.Geo) {z w : Bool} {a p r q e : Fin 5} (hpq : p ≠ q) (hpe : p ≠ e) (hep : e ≠ p)
    (h1 : L.Sched z a p) (h2 : L.Sched z p r) (h3 : L.Sched z p q)
    (h4 : (L.Sched w r q ∧ L.Sched w q e) ∨ (L.Sched w e q ∧ L.Sched w q r)) :
    L.s a + L.s p + L.s r + L.s q + L.s e ≤ 2 := by
  by_contra hT
  push Not at hT
  have e1 := s1 h1 h2
  have e2 := s1 h1 h3
  have e3 : L.s r + L.s e + L.s q * (2 - L.u q) ≤ 1 := by
    rcases h4 with ⟨x, y⟩ | ⟨x, y⟩
    · exact s1 x y
    · have := s1 x y; linarith
  -- S7 for the path r, Q, e and the square P
  have S1' : 0 ≤ min (L.s r) (L.s e) - L.s q * (L.u q - 1) → L.s q * (1 + L.phi q) + L.s p * (1 + L.phi p)
      + L.sig q / L.u q * min (L.s q * L.sig q) (min (L.s r) (L.s e) - L.s q * (L.u q - 1)) ≤ 1 := by
    rcases h4 with ⟨x, y⟩ | ⟨x, y⟩
    · exact G.s7 w r q e p x y hpq
    · intro h; rw [min_comm (L.s r)] at h ⊢; exact G.s7 w e q r p x y hpq h
  have S2' := G.s7 z a p r e h1 h2 hep
  have l1 := G.l3 p q hpq
  have l2 := G.l3 p e hpe
  have pe0 := mul_nonneg (L.s_pos e).le (L.phi_nonneg e)
  have fu := phi_ge (L := L) p
  have fv := phi_ge (L := L) q
  have su := sig_ge (L := L) p; have sv := sig_ge (L := L) q
  have pa := L.s_pos a; have pp := L.s_pos p; have pr := L.s_pos r; have pq := L.s_pos q; have pe := L.s_pos e
  have u1 := L.one_le_u p; have u2 := L.u_le p; have v1 := L.one_le_u q; have v2 := L.u_le q
  generalize L.phi p = f at *
  generalize L.phi q = g at *
  generalize L.phi e = o at *
  generalize L.sig p = σ at *
  generalize L.sig q = τ at *
  generalize L.u p = u at *
  generalize L.u q = v at *
  generalize L.s a = a' at *
  generalize L.s p = P at *
  generalize L.s r = r' at *
  generalize L.s q = Q at *
  generalize L.s e = e' at *
  -- sizes
  have A : Q * (2 - v) < P * (u - 1) := by nlinarith
  have B : P * (2 - u + f) < Q := by nlinarith
  have R : P * (2 - u + f) < r' := by nlinarith
  have k0 : 0.6464 ≤ 2 - u + f := by linarith
  have B' : 0.6464 * P < Q := by nlinarith
  have R' : 0.6464 * P < r' := by nlinarith
  have A1 : 0.58578 * Q < P * (u - 1) := by nlinarith
  have A2 : Q < 0.70713 * P := by nlinarith
  have hu : 1.3895 < u := by
    by_contra hc; push Not at hc
    have : P * (u - 1) ≤ 0.58578 * (P * (2 - u + f)) := by nlinarith
    nlinarith
  have hv : 1.35917 < v := by
    by_contra hc; push Not at hc
    nlinarith
  have hf : 0.05456 ≤ f := by linarith
  have hg : 0.04713 ≤ g := by linarith
  have Q1 : Q * (v - 1) ≤ 0.29292 * P := by nlinarith
  have Eb : 1 - P * (u - 1) - Q < e' := by linarith
  have Ab : 1 - P - Q * (v - 1) < a' := by linarith
  have p0 : P < 0.578 := by nlinarith
  -- first use of S7
  have t1 : 0.356 * v ≤ τ := sv 0.356 (by norm_num) (by nlinarith)
  have t1' : 0.4838 ≤ τ := by linarith
  have m1 : 0.3127 * P ≤ min (Q * τ) (min r' e' - Q * (v - 1)) := by
    apply le_min
    · nlinarith
    · have : 0.3127 * P + Q * (v - 1) ≤ min r' e' := le_min (by nlinarith) (by nlinarith)
      linarith
  have c1 : 0.356 ≤ τ / v := by rw [le_div_iff₀ (by linarith)]; exact t1
  have hS1 := S1' (by
    have := m1.trans (min_le_right _ _)
    nlinarith)
  have d1 : 0.1113 * P ≤ τ / v * min (Q * τ) (min r' e' - Q * (v - 1)) := by
    calc 0.1113 * P ≤ 0.356 * (0.3127 * P) := by nlinarith
      _ ≤ _ := mul_le_mul c1 m1 (by positivity) (by linarith)
  have p1 : P < 0.54272 := by nlinarith
  -- second use of S7
  have gain : Q - P * (2 - u + f) < P * (2.46224 * u - 3.4214) := by nlinarith
  have s1 : 0.405 * u ≤ σ := su 0.405 (by norm_num) (by nlinarith)
  have c2 : 0.405 ≤ σ / u := by rw [le_div_iff₀ (by linarith)]; exact s1
  have ga : 0.0735 ≤ a' - P * (u - 1) := by nlinarith
  have gr : 0.232 * P ≤ r' - P * (u - 1) := by nlinarith
  have gp : 0.232 * P ≤ P * σ := by nlinarith
  have g0 : 0 ≤ min a' r' - P * (u - 1) := by
    have : P * (u - 1) ≤ min a' r' := le_min (by linarith) (by nlinarith)
    linarith
  have hS2 := S2' g0
  have fin : P * (2.46224 * u - 3.4214) ≤ σ / u * min (P * σ) (min a' r' - P * (u - 1)) := by
    -- the minimum is one of three numbers
    have cases : 0.232 * P ≤ min (P * σ) (min a' r' - P * (u - 1)) ∨
        0.0735 ≤ min (P * σ) (min a' r' - P * (u - 1)) := by
      rcases le_total (0.232 * P) 0.0735 with hh | hh
      · left; apply le_min gp
        have : 0.232 * P + P * (u - 1) ≤ min a' r' := le_min (by linarith) (by linarith)
        linarith
      · right; apply le_min (by linarith)
        have : 0.0735 + P * (u - 1) ≤ min a' r' := le_min (by linarith) (by linarith)
        linarith
    rcases cases with hh | hh
    · calc P * (2.46224 * u - 3.4214) ≤ 0.405 * (0.232 * P) := by nlinarith
        _ ≤ _ := mul_le_mul c2 hh (by positivity) (by linarith)
    · rcases le_total u 1.41 with h | h
      · calc P * (2.46224 * u - 3.4214) ≤ 0.405 * 0.0735 := by nlinarith
          _ ≤ _ := mul_le_mul c2 hh (by norm_num) (by linarith)
      · have s2 : 0.461 * u ≤ σ := su 0.461 (by norm_num) (by nlinarith)
        have c3 : 0.461 ≤ σ / u := by rw [le_div_iff₀ (by linarith)]; exact s2
        calc P * (2.46224 * u - 3.4214) ≤ 0.461 * 0.0735 := by nlinarith
          _ ≤ _ := mul_le_mul c3 hh (by norm_num) (by linarith)
  nlinarith

end Layout
end F5
