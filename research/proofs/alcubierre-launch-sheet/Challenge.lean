import Mathlib

noncomputable section
open Set Filter Topology
namespace Launch

abbrev E := EuclideanSpace ℝ (Fin 3)
abbrev M := ℝ × E
abbrev Scalar := M → ℝ
def axis : E := EuclideanSpace.single 0 1

def wall (σ R : ℝ) (V X : ℝ → ℝ) (z : M) : ℝ :=
  let r := ‖z.2 - X z.1 • axis‖
  V z.1 * ((Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R)))

-- Moving components for j = −dt² + |dx − b dt axis|² and g = j / u².
-- lift takes j-frame components to coordinate velocities; g-frame vectors are u • lift.
def η (A B : M) := -(A.1 * B.1) + inner ℝ A.2 B.2
def lift (b : Scalar) (z A : M) : M := (A.1, A.2 + (A.1 * b z) • axis)
def spaceGrad (f : Scalar) (z : M) : E := gradient (fun x => f (z.1, x)) z.2

def twist (β : E) (A B : M) : M :=
  (0, (B.1 * inner ℝ β A.2 - A.1 * inner ℝ β B.2) • axis)

-- Levi-Civita connection of j in the moving frame; β is the spatial gradient of b.
def spin (β : E) (A B : M) : M :=
  let S := (1/2 : ℝ) • (inner ℝ β A.2 • axis + inner ℝ axis A.2 • β)
  let W := (1/2 : ℝ) • (inner ℝ axis B.2 • β - inner ℝ β B.2 • axis)
  (inner ℝ S B.2, A.1 • W + B.1 • S)

def logGrad (u b : Scalar) (z : M) : M :=
  (u z)⁻¹ • (-(fderiv ℝ u z (lift b z (1,0))), spaceGrad u z)

-- Components in the g-orthonormal frame, differentiated along lift b z A.
def conn (u b : Scalar) (z A B : M) : M :=
  spin (spaceGrad b z) A B - η (logGrad u b z) B • A + η A B • logGrad u b z

-- [∇_A, ∇_B] C − ∇_[A,B] C, paired with D. First two slots use lift,
-- last two use u • lift, so this is u² times the fully lowered coordinate contraction.
def curv (u b : Scalar) (z A B C D : M) : ℝ :=
  let Γ := conn u b
  η (fderiv ℝ (fun p => Γ p B C) z (lift b z A) -
     fderiv ℝ (fun p => Γ p A C) z (lift b z B) +
     Γ z A (Γ z B C) - Γ z B (Γ z A C) - Γ z (twist (spaceGrad b z) A B) C) D

-- The Ricci contraction in an arbitrary null screen.
def NCC (u b : Scalar) (z : M) : Prop :=
  ∀ K P Q : M, K ≠ 0 → η K K = 0 → η P K = 0 → η Q K = 0 →
    η P P = 1 → η Q Q = 1 → η P Q = 0 →
    0 ≤ curv u b z P K K P + curv u b z Q K K Q

-- The chart's first parameter is time. Its differential in the j-frame is J.
def chart (x : E → E) (s : E) : M := (s 0, x s)
def J (b : Scalar) (x : E → E) (s a : E) : M :=
  (a 0, fderiv ℝ x s a - (a 0 * b (chart x s)) • axis)

def Triad (n p q : E) : Prop :=
  inner ℝ n n = 1 ∧ inner ℝ p p = 1 ∧ inner ℝ q q = 1 ∧
  inner ℝ n p = 0 ∧ inner ℝ n q = 0 ∧ inner ℝ p q = 0 ∧
  ∀ y : E, y = inner ℝ n y • n + inner ℝ p y • p + inner ℝ q y • q

-- k is a normal in g-frame components, normalized by k.1 = 1. Total geodesicity
-- means precisely that covariant differentiation along the sheet preserves its line.
def Sheet (u b : Scalar) (x : E → E) (k : E → M) (p q : E → E) : Prop :=
  ∀ᶠ s in 𝓝 (0 : E),
    ContDiffAt ℝ 2 x s ∧ ContDiffAt ℝ 2 k s ∧ ContinuousAt p s ∧ ContinuousAt q s ∧
    (k s).1 = 1 ∧ Triad (k s).2 (p s) (q s) ∧
    (∀ A : M, η A (k s) = 0 ↔ ∃ a : E, J b x s a = A) ∧
    ∀ a : E, ∃ r : ℝ,
      fderiv ℝ k s a + conn u b (chart x s) (J b x s a) (k s) = r • k s

theorem no_launch_sheet {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R)
    {V X : ℝ → ℝ} (hV : ContDiff ℝ 2 V) (hX : ContDiff ℝ 2 X)
    (hzero : V 0 = 0) (hon : ∃ᶠ t in 𝓝[>] (0 : ℝ), V t ≠ 0)
    {u : Scalar} {x : E → E} {k : E → M} {p q : E → E}
    (hu : ∀ᶠ z in 𝓝 (chart x 0), ContDiffAt ℝ 2 u z ∧ 0 < u z)
    (hn : ∀ᶠ s in 𝓝 (0 : E), NCC u (wall σ R V X) (chart x s)) :
    ¬ Sheet u (wall σ R V X) x k p q := by
  sorry

end Launch
end
