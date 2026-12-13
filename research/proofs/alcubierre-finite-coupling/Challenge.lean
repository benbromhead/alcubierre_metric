import Mathlib
open Filter Set MeasureTheory Topology
noncomputable section
namespace Slice
abbrev E := EuclideanSpace ℝ (Fin 3)

namespace Flow
open scoped ContDiff

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

structure Frame (F : Type*) where
  w : F
  a : Fin 3 → F
  potential : ℝ

def leg (i : Fin 3) : E := EuclideanSpace.single i 1

def normalDir (b : ℝ × E → ℝ) (z : ℝ × E) : ℝ × E := (1, b z • leg 0)

def frame (u b : ℝ × E → ℝ) (Y : ℝ × E → F) (K : F → F →ₗ[ℝ] F)
    (P : F → ℝ) (z : ℝ × E) : Frame F :=
  ⟨u z • K (Y z) (fderiv ℝ Y z (normalDir b z)),
   fun i => u z • K (Y z) (fderiv ℝ Y z (0, leg i)), P (Y z)⟩

def Frame.rho (s : Frame F) :=
  (‖s.w‖ ^ 2 + ∑ i, ‖s.a i‖ ^ 2) / 2 + s.potential

def Frame.mom (s : Frame F) : E := WithLp.toLp 2 (fun i => inner ℝ s.w (s.a i))

def Frame.stress (s : Frame F) (i j : Fin 3) :=
  inner ℝ (s.a i) (s.a j) + if i = j then ‖s.w‖ ^ 2 - s.rho else 0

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

def eta (a c : Index) : ℝ := if a = c then eps a else 0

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

def tensor (u b : Point → ℝ) (c d : Index) (z : Point) : ℝ :=
  ricci u b c d z - (∑ a, eps a * ricci u b a a z) / 2 * eta c d

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

def source (s : Point → Frame F) (a c : Index) (z : Point) : ℝ :=
  match a, c with
  | none, none => (s z).rho
  | some i, none | none, some i => (s z).mom i
  | some i, some j => (s z).stress i j

end Einstein

open Einstein

-- Only Einstein's equation and the coupling bound are needed on the finite slab.
-- The squared kinetic norm at y is v ↦ ‖K y v‖². No sign condition on P.
structure Coupled (u b : Point → ℝ) (Y : Point → F) (K : F → F →ₗ[ℝ] F)
    (P U : F → ℝ) (C l r : ℝ) : Prop where
  hu : ContDiff ℝ 2 u
  hb : ContDiff ℝ 2 b
  hy : ContDiff ℝ 1 Y
  hU : ContDiff ℝ 1 U
  positive : ∀ z, 0 < u z
  coupling : ∀ z, u z = U (Y z)
  nonneg : 0 ≤ C
  bound : ∀ z : Point, z.1 ∈ Icc l r → ∀ w : F,
    |fderiv ℝ U (Y z) w| ≤ C * u z * ‖K (Y z) w‖
  einstein : ∀ t ∈ Icc l r, ∀ x a c,
    tensor u b a c (t,x) = source (frame u b Y K P) a c (t,x)

def transverse (b : Point → ℝ) (z : Point) : Point := normalDir b z + (0, leg 2)

def Ray (b : Point → ℝ) (γ : ℝ → Point) (l r : ℝ) : Prop :=
  ∀ t ∈ Icc l r, (γ t).1 = t ∧ HasDerivAt γ (transverse b (γ t)) t

def wall (b : Point → ℝ) (z : Point) : ℝ :=
  (fderiv ℝ b z (0, leg 0))^2 + (fderiv ℝ b z (0, leg 1))^2 / 2

def pulse (H t : ℝ) := Real.smoothTransition t - Real.smoothTransition (t-H)

-- Proper time of the fixed physical station at (0,S,0).
def stationTime (b : Point → ℝ) (S a d : ℝ) :=
  ∫ t in a..d, Real.sqrt (1 - b (t, S • leg 1)^2)

def costConstant : ℝ := 2 * (1 + 512 * (Real.exp 1)^2)

-- The second conclusion uses only the outbound slab of the signed station program.
-- It does not assume a grazing ray, a curvature formula or a shear estimate.
theorem finite_coupling_cost
    {u b : Point → ℝ} {Y : Point → F} {K : F → F →ₗ[ℝ] F} {P U : F → ℝ}
    {C l r : ℝ} (h : Coupled u b Y K P U C l r) :
    (∀ (γ : ℝ → Point) (m n : ℝ), l < m → m < n → n < r → Ray b γ l r →
      let G := ∫ t in m..n, wall b (γ t)
      let E := 1 / (m-l) + 1 / (r-n)
      (G-E) / (2 * (G+E)) < C^2) ∧
    ∀ (V X : ℝ → ℝ) (σ R v H S : ℝ), 0 < σ → 0 < R → 1 < v → 1 < H → 0 < S →
      l ≤ 1/2 → H ≤ r → (∀ t, HasDerivAt X (V t) t) →
      (∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S)))) →
      b = tanhWall σ R V X →
      let d := v*H
      let f := ((H+1)+4*S)+(H+1)
      (σ*d - costConstant) / (2 * (σ*d + costConstant)) < C^2 ∧
      stationTime b S (-2*S-2*d) (-2*S) = 2*d ∧
      ((∀ t ∈ Icc (-2*S) (f+2*S), |b (t, S • leg 1)| ≤ 1/2) →
        (1-2*C^2)*σ / ((1+2*C^2)*costConstant) <
          stationTime b S (-2*S) (f+2*S) / stationTime b S (-2*S-2*d) (-2*S)) ∧
      ((∀ x t : ℝ, |b (t, x • leg 0 + S • leg 1)| ≤ 1/2) →
        let ρ := stationTime b S (-2*S) (f+2*S) / stationTime b S (-2*S-2*d) (-2*S)
        1 < σ*d*ρ ∧ (1-costConstant*ρ) / (2*(1+costConstant*ρ)) < C^2) := by
  sorry

end Flow
end Slice
end
