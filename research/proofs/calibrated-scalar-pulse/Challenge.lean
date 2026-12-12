import Mathlib

namespace CalibratedScalarPulse
open scoped ContDiff Topology
open Filter
noncomputable section

abbrev Dir := Fin 3
abbrev Frame := Option Dir
abbrev Covector := Frame → ℝ
abbrev Tensor := Frame → Frame → ℝ
abbrev Space := EuclideanSpace ℝ Dir
abbrev Data := Space → Dir → ℝ

/- In an orthonormal Lorentz frame, none denotes time, some i denotes space. -/
def eta (a b : Frame) : ℝ := if a = b then (if a = none then -1 else 1) else 0

def scalar (d : Covector) : Tensor := fun a b =>
  d a * d b - eta a b * (-(d none)^2 + ∑ i : Dir, d (some i)^2) / 2

def ray (T : Tensor) (i : Dir) (s : ℝ) : ℝ :=
  T none none + s * T none (some i) + s * T (some i) none + s^2 * T (some i) (some i)

def total (n : ℕ) (T : Tensor) (a : Fin n → ℝ) (d : Fin n → Covector) : Tensor :=
  fun i j => T i j + ∑ k, a k * scalar (d k) i j

/- Initial spatial derivatives vanish. Clock entries are normalized by the
   positive square root of the material kinetic coefficient. -/
def normal (v : ℝ) : Covector := fun i => if i = none then v else 0

def loaded (B f : Space → ℝ) (e : ℝ) (bit : Bool) : Data := fun x =>
  ![Real.sqrt ((B x)^2 - (e * f x)^2), if bit then e * f x else 0,
    if bit then 0 else e * f x]

def kinetic (v : Dir → ℝ) : Tensor := fun i j => ∑ k, scalar (normal (v k)) i j

def Aperture (U : Set Space) (x : Space) (f : Space → ℝ) : Prop :=
  ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧ tsupport f ⊆ U ∧ f x ≠ 0

def Balanced (B f : Space → ℝ) (e : ℝ) : Prop :=
  (∀ x, |e * f x| < B x) ∧
  (∀ bit k, ContDiff ℝ ∞ (fun x => loaded B f e bit x k)) ∧
  (∀ x, f x = 0 → ∀ bit, loaded B f e bit x = ![B x, 0, 0]) ∧
  (∀ x, f x ≠ 0 → loaded B f e true x ≠ loaded B f e false x) ∧
  (∀ x bit, kinetic (loaded B f e bit x) = scalar (normal (B x)))

/- The receiver map, if used, acts on the whole initial profile. Its nonzero
   first variation is a conditional hypothesis, not a propagation theorem. -/
def contrast (R : Data → ℝ) (B f : Space → ℝ) (e : ℝ) : ℝ :=
  R (loaded B f e true) - R (loaded B f e false)

theorem vacuum_or_compensated_pulse :
    (∀ (n : ℕ) (T : Tensor) (a : Fin n → ℝ) (d : Fin n → Covector),
      (∀ k, 0 < a k) → (∀ i s, s^2 = 1 → 0 ≤ ray T i s) →
      (∀ i s, s^2 = 1 → ray (total n T a d) i s = 0) →
      (∀ k, d k = 0) ∧ ∀ i s, s^2 = 1 → ray T i s = 0) ∧
    (∀ (p q : Covector) (c s : ℝ), c^2 + s^2 = 1 →
      scalar (c • p - s • q) + scalar (s • p + c • q) = scalar p + scalar q) ∧
    (∀ (U : Set Space) (x : Space), IsOpen U → x ∈ U → ∃ f, Aperture U x f) ∧
    (∀ (U : Set Space) (x : Space) (B f : Space → ℝ),
      ContDiff ℝ ∞ B → (∀ y, 0 < B y) → Aperture U x f →
      (∀ y bit, HasDerivAt (fun e => loaded B f e bit y 0) 0 0) ∧
      (∀ᶠ e in 𝓝[>] (0 : ℝ), Balanced B f e) ∧
      ∀ (R : Data → ℝ) (k : ℝ), HasDerivAt (contrast R B f) k 0 → k ≠ 0 →
        ∀ᶠ e in 𝓝[>] (0 : ℝ), Balanced B f e ∧
          |k| * e / 2 < |R (loaded B f e true) - R (loaded B f e false)|) := by
  sorry

end
end CalibratedScalarPulse
