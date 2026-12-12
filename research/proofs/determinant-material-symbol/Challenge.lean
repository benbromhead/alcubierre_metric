import Mathlib

open Matrix
noncomputable section
namespace ElasticDet

abbrev V := Fin 3 → ℝ
abbrev M := Matrix (Fin 3) (Fin 3) ℝ

def Q (e : ℝ) (P : M) : M := (2 * e)⁻¹ • (e • (1 : M) + P)

def W (e : ℝ) (P B : M) : ℝ :=
  e * (1 - Q e P + Q e P * B).det

def rest (e : ℝ) (P D : M) : ℝ := W e P (D * Dᵀ)

def H (e : ℝ) (P D : M) : M := ((Q e P)⁻¹ - 1 + D * Dᵀ)⁻¹

def pair (L : M) (x y : V) : ℝ := x ⬝ᵥ (L *ᵥ y)

-- At rest, contract 2 W_B dX dX - W g against (τ,x) twice.
def stressPath (e : ℝ) (P D : M) (τ : ℝ) (x : V) (t : ℝ) : ℝ :=
  2 * W e P (D * Dᵀ + t • vecMulVec (D *ᵥ x) (D *ᵥ x)) -
    t * (x ⬝ᵥ x - τ ^ 2) * rest e P D

-- Perturb the full label gradient (v,D) by t a ⊗ (ω,n).
def wavePath (e : ℝ) (P D : M) (a n : V) (ω t : ℝ) : ℝ :=
  let F := D + t • vecMulVec a n
  let v := (t * ω) • a
  W e P (F * Fᵀ - vecMulVec v v)

def kinetic (e : ℝ) (P D : M) (a : V) : ℝ :=
  2 * rest e P D * pair (H e P D) a a

def acoustic (e : ℝ) (P D : M) (a n : V) : ℝ :=
  let w := D *ᵥ n
  let L := H e P D
  2 * rest e P D * ((n ⬝ᵥ n - pair L w w) * pair L a a + pair L a w ^ 2)

theorem determinant_material (e : ℝ) (P : M)
    (hp : (e • (1 : M) + P).PosDef) (hm : (e • (1 : M) - P).PosDef) :
    0 < e ∧ W e P 1 = e ∧
    (∀ (τ : ℝ) (x : V), HasDerivAt (stressPath e P 1 τ x) (e * τ ^ 2 + pair P x x) 0) ∧
    ∀ D : M, 0 < rest e P D ∧
      (∀ (τ : ℝ) (x : V), HasDerivAt (stressPath e P D τ x)
        (rest e P D * (τ ^ 2 + 2 * pair (H e P D) (D *ᵥ x) (D *ᵥ x) - x ⬝ᵥ x)) 0) ∧
      (∀ x : V, D *ᵥ x ≠ 0 → |deriv (stressPath e P D 0 x) 0| < rest e P D * (x ⬝ᵥ x)) ∧
      (∀ (a n : V) (ω : ℝ), HasDerivAt (deriv (wavePath e P D a n ω))
        (acoustic e P D a n - ω ^ 2 * kinetic e P D a) 0) ∧
      (∀ a : V, a ≠ 0 → 0 < kinetic e P D a) ∧
      (∀ a n : V, a ≠ 0 → n ≠ 0 →
        0 < acoustic e P D a n ∧ acoustic e P D a n ≤ n ⬝ᵥ n * kinetic e P D a) ∧
      (∀ n : V, acoustic e P D (D *ᵥ n) n = n ⬝ᵥ n * kinetic e P D (D *ᵥ n)) := by sorry

end ElasticDet
