import Mathlib

open Filter Set Topology
noncomputable section
namespace WarpSource

-- Vacuum-subtracted single travelling mode, density in units ℏω/V.
-- Massless scalar state proportional to |0⟩ + (a/√2) exp(iφ) |2⟩.
-- θ is twice the travelling-wave phase (up to sign and origin).
def mode (a φ θ : ℝ) := (a^2 - a * Real.cos (θ - φ)) / (1 + a^2 / 2)

-- Comoving ds² = -dt² + (dx - b(s)dt)² + dy² + dz², s = x²+y²+z².
-- p,q,j,k are derivatives in s. u=x², w=s-u on a meridian. 8πG=c=1.
-- b is extended differentiably in s through 0, not via sqrt on negative arguments.
structure Wall where
  b : ℝ → ℝ
  p : ℝ → ℝ
  q : ℝ → ℝ
  j : ℝ → ℝ
  k : ℝ → ℝ
  db : ∀ s ≥ 0, HasDerivAt b (p s) s
  dp : ∀ s ≥ 0, HasDerivAt p (q s) s
  dq : ∀ s ≥ 0, HasDerivAt q (j s) s
  dj : ∀ s ≥ 0, HasDerivAt j (k s) s
  center : b 0 = 0
  tail : ∃ L : ℝ, L ≠ 0 ∧ Tendsto b atTop (𝓝 L)
  tp : Tendsto p atTop (𝓝 0)
  tq : Tendsto q atTop (𝓝 0)
  tj : Tendsto j atTop (𝓝 0)

-- At u=s the longitudinal mixed Einstein block has entries (0,-2p; 2p,0).
-- Any timelike eigenvector would have a time component t ≠ 0.
def restPossible (p : ℝ) : Prop :=
  ∃ t l eig : ℝ, t ≠ 0 ∧ -2*p*l = eig*t ∧ 2*p*t = eig*l

-- Nonzero entries of the orthonormal Riemann curvature operator on bivectors
-- (01,02,03,12,13,23), up to symmetry. Off-diagonal squares retain x² y².
def riemSq (b p q s u : ℝ) : ℝ :=
  let w := s-u
  let a := -2*b*p - 4*b*q*u - 4*p^2*u + p^2*w
  4*(a^2 + (-3*p^2*w)^2 + (-p^2*w)^2 +
    2*(4*u*w*(b*q+2*p^2)^2 - 4*q^2*u*w - (p+2*q*w)^2 - p^2))

def ricSq (b p q s u : ℝ) : ℝ :=
  let w := s-u
  let a := b*p+2*b*q*u+2*p^2*u
  (-2*(a+p^2*w))^2 + (2*(a-p^2*w))^2 + (2*p^2*w)^2 +
    2*(4*u*w*(b*q+2*p^2)^2 - (2*(p+q*w))^2 - 4*q^2*u*w)

def scalar (b p q s u : ℝ) := 4*b*p + 2*s*p^2 + u*(8*b*q+6*p^2)

def density (W : Wall) (s u : ℝ) := -(s-u)*(W.p s)^2

-- □R for R=U(s)+u A(s), U=4bp+2sp², A=8bq+6p².
-- Stationary box = spatial Laplacian minus ∂x(b² ∂x).
def boxR (b p q j k s u : ℝ) : ℝ :=
  let A := 8*b*q + 6*p^2
  let dA := 8*b*j + 20*p*q
  let ddA := 8*b*k + 28*p*j + 20*q^2
  let dU := 6*p^2 + 4*b*q + 4*s*p*q
  let ddU := 20*p*q + 4*b*j + 4*s*(q^2+p*j)
  4*s*(ddU+u*ddA) + 6*(dU+u*dA) + 8*u*dA + 2*A -
    (8*b*p*u*(dU+A+u*dA) + b^2*(2*(dU+A+u*dA)+4*u*(ddU+2*dA+u*ddA)))

-- Trace residual: Einstein + Weyl² + Euler + □R + arbitrary terms affine in u.
def residual (W : Wall) (c e h : ℝ) (m n : ℝ → ℝ) (s u : ℝ) :=
  let b := W.b s
  let p := W.p s
  let q := W.q s
  let R := scalar b p q s u
  let I := riemSq b p q s u
  let J := ricSq b p q s u
  R + c*(I-2*J+R^2/3) + e*(I-4*J+R^2) + h*boxR b p q (W.j s) (W.k s) s u + m s + n s*u

theorem subvacuum_and_source_obstruction :
    (∀ a : ℝ, 0 < a → a < 1 → ∀ φ : ℝ,
      (∀ᶠ θ in 𝓝 φ, mode a φ θ < 0) ∧
      (∀ᶠ θ in 𝓝 φ, 0 < mode a (φ + Real.pi) θ) ∧
      0 < ∫ θ in φ..(φ + 2*Real.pi), mode a φ θ) ∧
    (∃ W : Wall, (∀ s ∈ Icc (0:ℝ) 1, W.b s = 0) ∧ (∀ s ≥ 2, W.b s = -2)) ∧
    (∀ W : Wall,
      (∀ a d : ℝ, 0 < a → a < d → W.b a ≠ W.b d →
        ∃ r ∈ Ioo a d, density W r 0 ≤ -a*((W.b d-W.b a)/(d-a))^2 ∧
          density W r 0 < 0 ∧ ¬ restPossible (W.p r)) ∧
      (∃ s > 0, scalar (W.b s) (W.p s) (W.q s) s s < scalar (W.b s) (W.p s) (W.q s) s 0) ∧
      (∀ c e h : ℝ, c ≠ 0 → ∀ m n : ℝ → ℝ, ∃ s > 0,
        0 < c * (residual W c e h m n s 0 + residual W c e h m n s s -
        2 * residual W c e h m n s (s/2)))) := by sorry

end WarpSource
end
