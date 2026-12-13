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
  sorry

end Corner3
