import Mathlib

/-!
# anec-corner-sep (task #519, corner {α = 0, β < 0}, NEC law): pointwise algebra of Theorem S

corner3.md §3.0. Minkowski components, η = diag(-1,1,1,1) (η⁻¹ has the same entries).
Q is the AdS_L-shifted Schouten form (in η components, up to the positive factor u²);
NEC of S_cl in the η-null direction k is `0 ≤ NN Q k`, and R_kk = 2 Q(k,k)/u² (corner3.md §1).
Clause (1): the type-I form of NEC ((q₀ + q_i)(q_j + q_k) ≥ 0) forces one sign of all q₀ + q_i.
Clauses (2)-(5): the steps of the dichotomy proof for every algebraic type.
-/

namespace Corner3S

/-- η_ii (also η^ii). -/
def eta (i : Fin 4) : ℝ := if i = 0 then -1 else 1

/-- E(a,b). -/
def ev (E : Matrix (Fin 4) (Fin 4) ℝ) (a b : Fin 4 → ℝ) : ℝ := ∑ i, ∑ j, E i j * a i * b j

/-- tr_η E. -/
def tr (E : Matrix (Fin 4) (Fin 4) ℝ) : ℝ := ∑ i, eta i * E i i

/-- (E η⁻¹ E)(k,k). -/
def sq2 (E : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) : ℝ :=
  ∑ i, eta i * (∑ j, E i j * k j) ^ 2

/-- NEC form N_E(k) = E(k,k) tr E − (E η⁻¹ E)(k,k). -/
def NN (E : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) : ℝ := ev E k k * tr E - sq2 E k

/-- η(a,b). -/
def ip (a b : Fin 4 → ℝ) : ℝ := ∑ i, eta i * a i * b i

/-- η(k,k). -/
def nrm (k : Fin 4 → ℝ) : ℝ := ∑ i, eta i * k i ^ 2

/-- The metric η as a form. -/
def etaM : Matrix (Fin 4) (Fin 4) ℝ := fun i j => if i = j then eta i else 0

/-- Statement (five clauses):
(1) type I: (q₀+q₁)(q₂+q₃) ≥ 0, (q₀+q₂)(q₁+q₃) ≥ 0, (q₀+q₃)(q₁+q₂) ≥ 0 ⇒ the three q₀ + q_i are all ≥ 0
    or all ≤ 0;
(2) a zero of Q(k,k) at k = e₀ + e₁ with N_Q(k) ≥ 0 is a null eigenvector: (Qk)₂ = (Qk)₃ = 0
    (with (Qk)₀ + (Qk)₁ = Q(k,k) = 0 this is Q k ∝ η k);
(3) for symmetric Q, null eigenvectors k₁, k₂ (Q(kᵢ,·) = μᵢ η(kᵢ,·)) with η(k₁,k₂) ≠ 0 have μ₁ = μ₂;
(4) a symmetric R annihilating e₀+e₁, e₀−e₁, e₀+e₂ is R₃₃ e³⊗e³: R(k,k) = R₃₃ (k³)² for all k;
(5) a symmetric Q with Q(k,k) = 0 on every η-null k is Q₁₁ η. -/
theorem corner_sep :
    (∀ q0 q1 q2 q3 : ℝ, 0 ≤ (q0 + q1) * (q2 + q3) → 0 ≤ (q0 + q2) * (q1 + q3) →
      0 ≤ (q0 + q3) * (q1 + q2) →
      (0 ≤ q0 + q1 ∧ 0 ≤ q0 + q2 ∧ 0 ≤ q0 + q3) ∨ (q0 + q1 ≤ 0 ∧ q0 + q2 ≤ 0 ∧ q0 + q3 ≤ 0)) ∧
    (∀ Q : Matrix (Fin 4) (Fin 4) ℝ, Q.IsSymm → 0 ≤ NN Q ![1, 1, 0, 0] →
      ev Q ![1, 1, 0, 0] ![1, 1, 0, 0] = 0 → Q 2 0 + Q 2 1 = 0 ∧ Q 3 0 + Q 3 1 = 0) ∧
    (∀ (Q : Matrix (Fin 4) (Fin 4) ℝ) (k₁ k₂ : Fin 4 → ℝ) (μ₁ μ₂ : ℝ),
      (∀ a b, ev Q a b = ev Q b a) → (∀ v, ev Q k₁ v = μ₁ * ip k₁ v) →
      (∀ v, ev Q k₂ v = μ₂ * ip k₂ v) → ip k₁ k₂ ≠ 0 → μ₁ = μ₂) ∧
    (∀ R : Matrix (Fin 4) (Fin 4) ℝ, R.IsSymm →
      (∀ i, R i 0 + R i 1 = 0) → (∀ i, R i 0 - R i 1 = 0) → (∀ i, R i 0 + R i 2 = 0) →
      ∀ k : Fin 4 → ℝ, ev R k k = R 3 3 * k 3 ^ 2) ∧
    (∀ Q : Matrix (Fin 4) (Fin 4) ℝ, Q.IsSymm → (∀ k, nrm k = 0 → ev Q k k = 0) →
      ∀ i j, Q i j = Q 1 1 * etaM i j) := by
  sorry

end Corner3S
