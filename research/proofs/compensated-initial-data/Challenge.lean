import Mathlib
noncomputable section
open Filter Topology intervalIntegral
open scoped ContDiff
namespace EscapeConstraint

structure Vec where
  n : ℝ
  x : ℝ
  y : ℝ
  z : ℝ

def N : Vec := ⟨1,0,0,0⟩
def X : Vec := ⟨0,1,0,0⟩
def Y : Vec := ⟨0,0,1,0⟩
def Z : Vec := ⟨0,0,0,1⟩

def eta (u v : Vec) := -u.n*v.n + u.x*v.x + u.y*v.y + u.z*v.z

def pull (a p d y B V s t : ℝ) (u v : Vec) :=
  (3*a^2 - B^2 - V^2)*(p*u.n)*(p*v.n) +
  a^2*(d^2*u.x*v.x + y^2*(u.y*v.y + u.z*v.z)) +
  (s*p*B*u.n)*(s*p*B*v.n) + (t*p*V*u.n)*(t*p*V*v.n)

def stress (P : Vec → Vec → ℝ) (u v : Vec) :=
  P u v - eta u v * (-P N N + P X X + P Y Y + P Z Z)/2

def density (a p d y : ℝ) := a^2*(3*p^2 + d^2 + 2*y^2)/2

structure Profile (ρ : ℝ → ℝ) (a R L C : ℝ) : Prop where
  ha : 0 < a
  hR : 0 < R
  gap : R < L
  cont : Continuous ρ
  core : ∀ r : ℝ, 0 ≤ r → r ≤ R → ρ r = 3*a^2
  bounds : ∀ r : ℝ, 0 ≤ r → 0 ≤ ρ r ∧ ρ r ≤ C*a^2
  vac : ∀ r : ℝ, L ≤ r → ρ r = 0

def mass (ρ : ℝ → ℝ) (r : ℝ) := (∫ s in (0:ℝ)..r, ρ s*s^2)/2

def k (ρ : ℝ → ℝ) (r : ℝ) := √(2*mass ρ r/r^3)
def ell (ρ : ℝ → ℝ) (r : ℝ) := k ρ r + r*deriv (k ρ) r
def flux (M r : ℝ) := r*((1-2*M/r)⁻¹-1)/2
variable {a R L C : ℝ}
theorem common_data (p d y : ℝ → ℝ)
    (H : Profile (fun r => density a (p r) (d r) (y r)) a R L C)
    (small : C*a^2*L^2/3 < 1) :
    let f := fun r => density a (p r) (d r) (y r)
    ∃ M : ℝ, 0 < M ∧ Tendsto (flux M) atTop (𝓝 M) ∧
      (∀ r ≥ L, mass f r = M) ∧
      (∀ r : ℝ, 0 < r → r ≤ R → k f r = a ∧ ell f r = a) ∧
      ∀ r : ℝ, 0 < r → 2*mass f r/r < 1 ∧
        ∀ B V s t : ℝ, s^2 = 1 → t^2 = 1 →
        let T := stress (pull a (p r) (d r) (y r) B V s t)
        T = stress (pull a (p r) (d r) (y r) 0 0 0 0) ∧
        2*ell f r*k f r + k f r^2 = T N N ∧
        2*(deriv (k f) r - (ell f r-k f r)/r) = T N X := by
  sorry
end EscapeConstraint
