import Mathlib

/-!
# anec-corner-interface (task #519, m2 corner {α = 0, β < 0}, NEC law)

Algebra of the third-order interface lemma (corner3.md §2).
Minkowski ℝ⁴ with η = diag(-1,1,1,1) in Cartesian components; η⁻¹ has the same entries.
A symmetric covariant 2-form is a matrix `E : Matrix (Fin 4) (Fin 4) ℝ`; a vector is `k : Fin 4 → ℝ`;
a covector is `a : Fin 4 → ℝ`.  For g = u⁻² η and E := u K + ½(1/L² − |du|²_η) η (K = Hess_η u),
NEC of S_cl = Ein − (L²/2)·⁽³⁾H in the η-null direction k is `0 ≤ NN E k` (corner3.md §1, sympy).
`BB` is the polarisation of `NN`.
-/

namespace Corner3

/-- η_ii (also η^ii). -/
def eta (i : Fin 4) : ℝ := if i = 0 then -1 else 1

/-- E(a,b) for a form E and vectors a, b. -/
def ev (E : Matrix (Fin 4) (Fin 4) ℝ) (a b : Fin 4 → ℝ) : ℝ := ∑ i, ∑ j, E i j * a i * b j

/-- tr_η E = η^{ij} E_ij. -/
def tr (E : Matrix (Fin 4) (Fin 4) ℝ) : ℝ := ∑ i, eta i * E i i

/-- (E η⁻¹ F)(k,k) = η^{ii} (E k)_i (F k)_i. -/
def sq2 (E F : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) : ℝ :=
  ∑ i, eta i * (∑ j, E i j * k j) * (∑ j, F i j * k j)

/-- The NEC quadratic form: N_E(k) = E(k,k) tr E − (E η⁻¹ E)(k,k). -/
def NN (E : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) : ℝ := ev E k k * tr E - sq2 E E k

/-- Polarisation: BB E E k = NN E k. -/
noncomputable def BB (E F : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) : ℝ :=
  (ev E k k * tr F + ev F k k * tr E) / 2 - sq2 E F k

/-- The metric η as a form. -/
def etaM : Matrix (Fin 4) (Fin 4) ℝ := fun i j => if i = j then eta i else 0

/-- a ⊗ b. -/
def outer (a b : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ := fun i j => a i * b j

/-- a(k) for a covector a and a vector k. -/
def dot (a k : Fin 4 → ℝ) : ℝ := ∑ i, a i * k i

/-- η(k,k). -/
def nrm (k : Fin 4 → ℝ) : ℝ := ∑ i, eta i * k i ^ 2

/-- Statement (seven clauses):
(1) rank-one forms are NEC-neutral: N_{a⊗a} ≡ 0;
(2) expansion of N along E(ρ) = ρA + ρ²Y + ρ³Z (the ρ³ coefficient is 2B(A,Y));
(3) B(a⊗a, η)(k) = a(k)² for η-null k;
(4) B(a⊗a, a⊗e + e⊗a) ≡ 0;
(5) odd-order lemma: A ρ³ + ρ⁴ g(ρ) ≥ 0 on (−δ, δ) with g bounded ⇒ A = 0;
(6) timelike interface (normal e₁): if h e₁ = 0, h symmetric and h(k,k) = κ k₁² for all null k, then
    h restricted to span(e₀,e₂,e₃) is −κ η (umbilic);
(7) spacelike interface (normal e₀): if h e₀ = 0, h symmetric and h(k,k) = κ k₀² for all null k, then
    h restricted to span(e₁,e₂,e₃) is κ δ (umbilic). -/
theorem corner_interface :
    (∀ a k : Fin 4 → ℝ, NN (outer a a) k = 0) ∧
    (∀ (A Y Z : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) (ρ : ℝ),
      NN (ρ • A + ρ ^ 2 • Y + ρ ^ 3 • Z) k
        = ρ ^ 2 * NN A k + ρ ^ 3 * (2 * BB A Y k) + ρ ^ 4 * (NN Y k + 2 * BB A Z k)
          + ρ ^ 5 * (2 * BB Y Z k) + ρ ^ 6 * NN Z k) ∧
    (∀ a k : Fin 4 → ℝ, nrm k = 0 → BB (outer a a) etaM k = dot a k ^ 2) ∧
    (∀ a e k : Fin 4 → ℝ, BB (outer a a) (outer a e + outer e a) k = 0) ∧
    (∀ (Aa δ G : ℝ) (g : ℝ → ℝ), 0 < δ → (∀ ρ, |ρ| < δ → |g ρ| ≤ G) →
      (∀ ρ, |ρ| < δ → 0 ≤ Aa * ρ ^ 3 + ρ ^ 4 * g ρ) → Aa = 0) ∧
    (∀ (h : Matrix (Fin 4) (Fin 4) ℝ) (κ : ℝ), h.IsSymm → (∀ j, h 1 j = 0) →
      (∀ k : Fin 4 → ℝ, nrm k = 0 → ev h k k = κ * k 1 ^ 2) →
      h 0 0 = κ ∧ h 2 2 = -κ ∧ h 3 3 = -κ ∧ h 0 2 = 0 ∧ h 0 3 = 0 ∧ h 2 3 = 0) ∧
    (∀ (h : Matrix (Fin 4) (Fin 4) ℝ) (κ : ℝ), h.IsSymm → (∀ j, h 0 j = 0) →
      (∀ k : Fin 4 → ℝ, nrm k = 0 → ev h k k = κ * k 0 ^ 2) →
      h 1 1 = κ ∧ h 2 2 = κ ∧ h 3 3 = κ ∧ h 1 2 = 0 ∧ h 1 3 = 0 ∧ h 2 3 = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a k
    simp only [NN, ev, tr, sq2, outer, eta, Fin.sum_univ_four]
    norm_num
    ring
  · intro A Y Z k ρ
    simp only [NN, BB, ev, tr, sq2, eta, Fin.sum_univ_four, Matrix.add_apply, Matrix.smul_apply,
      smul_eq_mul]
    norm_num
    ring
  · intro a k hk
    simp only [nrm, eta, Fin.sum_univ_four] at hk
    norm_num at hk
    simp only [BB, ev, tr, sq2, outer, etaM, eta, dot, Fin.sum_univ_four]
    norm_num
    linear_combination ((-a 0 ^ 2 + a 1 ^ 2 + a 2 ^ 2 + a 3 ^ 2) / 2) * hk
  · intro a e k
    simp only [BB, ev, tr, sq2, outer, eta, Fin.sum_univ_four, Matrix.add_apply]
    norm_num
    ring
  · intro Aa δ G g hδ hG h
    have hG0 : 0 ≤ G := le_trans (abs_nonneg _) (hG 0 (by simpa using hδ))
    have key : ∀ ρ, 0 < ρ → ρ < δ → |Aa| ≤ ρ * G := by
      intro ρ hρ hρδ
      have h1 := h ρ (by rw [abs_of_pos hρ]; exact hρδ)
      have g1 := abs_le.mp (hG ρ (by rw [abs_of_pos hρ]; exact hρδ))
      have h2 := h (-ρ) (by rw [abs_neg, abs_of_pos hρ]; exact hρδ)
      have g2 := abs_le.mp (hG (-ρ) (by rw [abs_neg, abs_of_pos hρ]; exact hρδ))
      have p3 : 0 < ρ ^ 3 := pow_pos hρ 3
      have e1 : 0 ≤ (Aa + ρ * G) * ρ ^ 3 := by nlinarith [pow_pos hρ 4]
      have e2 : 0 ≤ (ρ * G - Aa) * ρ ^ 3 := by nlinarith [pow_pos hρ 4]
      have f1 := (mul_nonneg_iff_of_pos_right p3).mp e1
      have f2 := (mul_nonneg_iff_of_pos_right p3).mp e2
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    by_contra hne
    have hA : 0 < |Aa| := abs_pos.mpr hne
    set ρ := min (δ / 2) (|Aa| / (2 * G + 2)) with hρdef
    have hρ : 0 < ρ := lt_min (by linarith) (div_pos hA (by linarith))
    have hρδ : ρ < δ := lt_of_le_of_lt (min_le_left _ _) (by linarith)
    have hρA : ρ ≤ |Aa| / (2 * G + 2) := min_le_right _ _
    have k1 := key ρ hρ hρδ
    have : ρ * (2 * G + 2) ≤ |Aa| := by
      rw [le_div_iff₀ (by linarith)] at hρA; exact hρA
    nlinarith
  · intro h κ hs h1 hk
    have s : ∀ i j, h j i = h i j := fun i j => hs.apply i j
    have ev4 : ∀ k : Fin 4 → ℝ, ev h k k = ∑ i, ∑ j, h i j * k i * k j := fun k => rfl
    have q1 := hk ![1, 1, 0, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q2 := hk ![1, 0, 1, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q3 := hk ![1, 0, -1, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q4 := hk ![1, 0, 0, 1] (by simp [nrm, eta, Fin.sum_univ_four])
    have q5 := hk ![1, 0, 0, -1] (by simp [nrm, eta, Fin.sum_univ_four])
    have q6 := hk ![5, 0, 3, 4] (by simp [nrm, eta, Fin.sum_univ_four]; norm_num)
    simp [ev, Fin.sum_univ_four, h1] at q1 q2 q3 q4 q5 q6
    have a10 := h1 0; have a12 := h1 2; have a13 := h1 3; have a11 := h1 1
    have s01 := s 0 1; have s02 := s 0 2; have s03 := s 0 3; have s23 := s 2 3
    have s12 := s 1 2; have s13 := s 1 3
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> nlinarith
  · intro h κ hs h0 hk
    have s : ∀ i j, h j i = h i j := fun i j => hs.apply i j
    have q1 := hk ![1, 1, 0, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q2 := hk ![1, 0, 1, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q3 := hk ![1, 0, 0, 1] (by simp [nrm, eta, Fin.sum_univ_four])
    have q4 := hk ![5, 3, 4, 0] (by simp [nrm, eta, Fin.sum_univ_four]; norm_num)
    have q5 := hk ![5, 3, 0, 4] (by simp [nrm, eta, Fin.sum_univ_four]; norm_num)
    have q6 := hk ![5, 0, 3, 4] (by simp [nrm, eta, Fin.sum_univ_four]; norm_num)
    simp [ev, Fin.sum_univ_four, h0] at q1 q2 q3 q4 q5 q6
    have a00 := h0 0; have a01 := h0 1; have a02 := h0 2; have a03 := h0 3
    have s10 : h 0 1 = h 1 0 := hs.apply 1 0
    have s20 : h 0 2 = h 2 0 := hs.apply 2 0
    have s30 : h 0 3 = h 3 0 := hs.apply 3 0
    have s12 : h 2 1 = h 1 2 := hs.apply 1 2
    have s13 : h 3 1 = h 1 3 := hs.apply 1 3
    have s23 : h 3 2 = h 2 3 := hs.apply 2 3
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end Corner3
