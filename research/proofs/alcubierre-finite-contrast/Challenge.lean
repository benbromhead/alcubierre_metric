import Mathlib
open Filter Set MeasureTheory Topology
noncomputable section
namespace Slice
abbrev E := EuclideanSpace ℝ (Fin 3)

namespace Flow
open scoped ContDiff

def leg (i : Fin 3) : E := EuclideanSpace.single i 1

def normalDir (b : ℝ × E → ℝ) (z : ℝ × E) : ℝ × E := (1, b z • leg 0)

def tanhWall (σ R : ℝ) (V X : ℝ → ℝ) (z : ℝ × E) :=
  let r := ‖z.2 - EuclideanSpace.single 0 (X z.1)‖
  V z.1 * ((Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R)))

namespace Einstein

abbrev Point := ℝ × E
abbrev Index := Option (Fin 3)

-- none labels the future normal; some i labels the spatial leg i.
def eps : Index → ℝ
  | none => -1
  | some _ => 1

def metric (u b : Point → ℝ) (z v w : Point) : ℝ :=
  (-(v.1 * w.1) + inner ℝ (v.2 - (b z * v.1) • leg 0)
    (w.2 - (b z * w.1) • leg 0)) / u z ^ 2

def tetrad (u b : Point → ℝ) (a : Index) (z : Point) : Point :=
  u z • (match a with
    | none => normalDir b z
    | some i => (0, leg i))

def D (u b : Point → ℝ) (a : Index) (f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (tetrad u b a z)

-- C_acd = g([e_a,e_c],e_d), Γ_acd = g(∇_{e_a} e_c,e_d) by Koszul.
def bracket (u b : Point → ℝ) (a c d : Index) (z : Point) : ℝ :=
  metric u b z (VectorField.lieBracket ℝ (tetrad u b a) (tetrad u b c) z) (tetrad u b d z)

def conn (u b : Point → ℝ) (a c d : Index) (z : Point) : ℝ :=
  (bracket u b a c d z - bracket u b c d a z + bracket u b d a c z) / 2

-- g(R(e_a,e_c)e_d,e_f), R(X,Y) = [∇_X,∇_Y] - ∇_[X,Y].
def riemann (u b : Point → ℝ) (a c d f : Index) (z : Point) : ℝ :=
  D u b a (conn u b c d f) z - D u b c (conn u b a d f) z +
  ∑ k, eps k * (conn u b c d k z * conn u b a k f z -
    conn u b a d k z * conn u b c k f z - bracket u b a c k z * conn u b k d f z)

def ricci (u b : Point → ℝ) (c d : Index) (z : Point) : ℝ :=
  ∑ a, eps a * riemann u b a c d a z

end Einstein

open Einstein

def transverse (b : Point → ℝ) (z : Point) : Point := normalDir b z + (0, leg 2)

def Ray (b : Point → ℝ) (γ : ℝ → Point) (l r : ℝ) : Prop :=
  ∀ t ∈ Icc l r, (γ t).1 = t ∧ HasDerivAt γ (transverse b (γ t)) t

def pulse (H t : ℝ) := Real.smoothTransition t - Real.smoothTransition (t-H)

-- Proper time of the fixed physical station at (0,S,0).
def stationTime (b : Point → ℝ) (S a d : ℝ) :=
  ∫ t in a..d, Real.sqrt (1 - b (t, S • leg 1)^2)

-- Only the contraction in the single null direction e_none + e_(some 2)
-- of the orthonormal tetrad for metric u b is required, on the outbound slab.
def TransverseNCC (u b : Point → ℝ) (H : ℝ) : Prop :=
  ∀ t ∈ Icc (0 : ℝ) (H+1), ∀ x : E,
    0 ≤ ricci u b none none (t,x) + ricci u b none (some 2) (t,x) +
      ricci u b (some 2) none (t,x) + ricci u b (some 2) (some 2) (t,x)

-- The ray passes the half-height contour at t=c. Choose the outbound pulse
-- endpoint toward which the initial directional derivative of u is nonnegative.
def contrastEnd (u b : Point → ℝ) (H : ℝ) (p : Point) : ℝ :=
  if 0 ≤ fderiv ℝ u p (transverse b p) then H+1 else 0

theorem finite_contrast
    {u b : Point → ℝ} {V X : ℝ → ℝ} {σ R v H S : ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hn : TransverseNCC u b H)
    (hσ : 0 < σ) (hR : 0 < R) (hv : 1 < v) (hH : 1 < H) (hS : 0 < S)
    (hX : ∀ t, HasDerivAt X (V t) t)
    (hV : ∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S))))
    (hshift : b = tanhWall σ R V X) :
    let d := v*H
    let f := ((H+1)+4*S)+(H+1)
    let ρ := stationTime b S (-2*S) (f+2*S) / stationTime b S (-2*S-2*d) (-2*S)
    let z := σ*d
    let c := (H+1/2)/2
    let y := Real.arsinh (Real.cosh (σ*R)) / σ
    let p : Point := (c, X c • leg 0 + y • leg 1)
    let e := contrastEnd u b H p
    let K := 4096 * (Real.exp 1)^2
    ∃ γ : ℝ → Point, Ray b γ 0 (H+1) ∧ γ c = p ∧
      1 + z^2 / (K*(2+z)) ≤ u (γ e) / u p ∧
      stationTime b S (-2*S-2*d) (-2*S) = 2*d ∧
      ((∀ x t : ℝ, |b (t, x • leg 0 + S • leg 1)| ≤ 1/2) →
        1 < z*ρ ∧ 1 + 1/(K*ρ*(1+2*ρ)) < u (γ e) / u p ∧
        ∀ m M : ℝ, 0 < m → (∀ t ∈ Icc (0 : ℝ) (H+1), ∀ x : E, u (t,x) ∈ Icc m M) →
          m < K*ρ*(1+2*ρ)*(M-m)) := by
  sorry

end Flow
end Slice
end
