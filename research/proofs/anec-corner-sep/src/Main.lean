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
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro q0 q1 q2 q3 h1 h2 h3
    have pair : ∀ a b c d : ℝ, 0 < a + b → a + c < 0 → 0 ≤ (a + b) * (c + d) →
        0 ≤ (a + c) * (b + d) → False := by
      intro a b c d hx hy p1 p2
      have e1 : 0 ≤ c + d := (mul_nonneg_iff_of_pos_left hx).mp p1
      have e2 : b + d ≤ 0 := by nlinarith
      linarith
    by_cases hp : 0 < q0 + q1 ∨ 0 < q0 + q2 ∨ 0 < q0 + q3
    · by_cases hn : q0 + q1 < 0 ∨ q0 + q2 < 0 ∨ q0 + q3 < 0
      · exfalso
        rcases hp with p | p | p <;> rcases hn with n | n | n
        · linarith
        · exact pair q0 q1 q2 q3 p n h1 h2
        · exact pair q0 q1 q3 q2 p n (by nlinarith) (by nlinarith)
        · exact pair q0 q2 q1 q3 p n h2 h1
        · linarith
        · exact pair q0 q2 q3 q1 p n (by nlinarith) (by nlinarith)
        · exact pair q0 q3 q1 q2 p n h3 (by nlinarith)
        · exact pair q0 q3 q2 q1 p n (by nlinarith) (by nlinarith)
        · linarith
      · push Not at hn
        exact Or.inl ⟨hn.1, hn.2.1, hn.2.2⟩
    · push Not at hp
      exact Or.inr ⟨hp.1, hp.2.1, hp.2.2⟩
  · intro Q hs hN h0
    have s : ∀ i j, Q j i = Q i j := fun i j => hs.apply i j
    simp [NN, ev, tr, sq2, eta, Fin.sum_univ_four] at hN h0
    have s01 := s 0 1; have s02 := s 0 2; have s03 := s 0 3
    have s12 := s 1 2; have s13 := s 1 3
    have hA : Q 1 0 + Q 1 1 = -(Q 0 0 + Q 0 1) := by linarith
    rw [hA] at hN
    have hB : 0 ≤ -((Q 2 0 + Q 2 1) ^ 2 + (Q 3 0 + Q 3 1) ^ 2) := by nlinarith
    constructor <;> nlinarith [sq_nonneg (Q 2 0 + Q 2 1), sq_nonneg (Q 3 0 + Q 3 1)]
  · intro Q k₁ k₂ μ₁ μ₂ hs h1 h2 hne
    have e1 := h1 k₂
    have e2 := h2 k₁
    have e3 := hs k₁ k₂
    have hip : ip k₂ k₁ = ip k₁ k₂ := by
      simp only [ip, Fin.sum_univ_four]; ring
    have : (μ₁ - μ₂) * ip k₁ k₂ = 0 := by
      rw [hip] at e2; linear_combination -e1 + e2 + e3
    rcases mul_eq_zero.mp this with h | h
    · linarith
    · exact absurd h hne
  · intro R hs h1 h2 h3 k
    have s : ∀ i j, R j i = R i j := fun i j => hs.apply i j
    have c0 : ∀ i, R i 0 = 0 := fun i => by linarith [h1 i, h2 i]
    have c1 : ∀ i, R i 1 = 0 := fun i => by linarith [h1 i, h2 i]
    have c2 : ∀ i, R i 2 = 0 := fun i => by linarith [h3 i, c0 i]
    have r0 : ∀ j, R 0 j = 0 := fun j => by rw [← s]; exact c0 j
    have r1 : ∀ j, R 1 j = 0 := fun j => by rw [← s]; exact c1 j
    have r2 : ∀ j, R 2 j = 0 := fun j => by rw [← s]; exact c2 j
    simp only [ev, Fin.sum_univ_four, r0, r1, r2, c0, c1, c2]
    ring
  · intro Q hs hk
    have s : ∀ i j, Q j i = Q i j := fun i j => hs.apply i j
    have q1 := hk ![1, 1, 0, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q2 := hk ![1, -1, 0, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q3 := hk ![1, 0, 1, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q4 := hk ![1, 0, -1, 0] (by simp [nrm, eta, Fin.sum_univ_four])
    have q5 := hk ![1, 0, 0, 1] (by simp [nrm, eta, Fin.sum_univ_four])
    have q6 := hk ![1, 0, 0, -1] (by simp [nrm, eta, Fin.sum_univ_four])
    have q7 := hk ![5, 3, 4, 0] (by simp [nrm, eta, Fin.sum_univ_four]; norm_num)
    have q8 := hk ![5, 3, 0, 4] (by simp [nrm, eta, Fin.sum_univ_four]; norm_num)
    have q9 := hk ![5, 0, 3, 4] (by simp [nrm, eta, Fin.sum_univ_four]; norm_num)
    simp [ev, Fin.sum_univ_four] at q1 q2 q3 q4 q5 q6 q7 q8 q9
    have s10 : Q 0 1 = Q 1 0 := s 1 0
    have s20 : Q 0 2 = Q 2 0 := s 2 0
    have s30 : Q 0 3 = Q 3 0 := s 3 0
    have s21 : Q 1 2 = Q 2 1 := s 2 1
    have s31 : Q 1 3 = Q 3 1 := s 3 1
    have s32 : Q 2 3 = Q 3 2 := s 3 2
    intro i j
    fin_cases i <;> fin_cases j <;> simp [etaM, eta] <;> linarith

end Corner3S
