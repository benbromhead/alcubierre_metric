import Mathlib

noncomputable section
open Set Filter MeasureTheory
open scoped Topology ContDiff
namespace Switch

abbrev E := Fin 4 → ℝ

def metric (u : E → ℝ) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 + u p * v 0) * (w 1 + u p * w 0) + v 2 * w 2 + v 3 * w 3

def Future (u : E → ℝ) (p v : E) : Prop :=
  0 ≤ v 0 ∧ metric u p v v ≤ 0

structure Causal (u : E → ℝ) (I : Set ℝ) (γ : ℝ → E) : Prop where
  nonempty : I.Nonempty
  isOpen : IsOpen I
  convex : Convex ℝ I
  lip : LocallyLipschitzOn I γ
  future : ∀ᵐ s ∂volume.restrict I, ∃ v : E, HasDerivAt γ v s ∧ Future u (γ s) v

def Endless (I : Set ℝ) (γ : ℝ → E) : Prop :=
  (¬ ∃ p, Tendsto (fun s : I => γ s) atBot (𝓝 p)) ∧
  (¬ ∃ p, Tendsto (fun s : I => γ s) atTop (𝓝 p))

def CauchySlices (u : E → ℝ) : Prop :=
  ∀ (I : Set ℝ) (γ : ℝ → E), Causal u I γ → Endless I γ →
    ∀ t : ℝ, ∃! p : E, p ∈ γ '' I ∧ p 0 = t

def SpacelikeSlices (u : E → ℝ) : Prop :=
  ∀ p v : E, v 0 = 0 → v ≠ 0 → 0 < metric u p v v

abbrev X := Fin 3 → ℝ

def space (p : E) : X := ![p 1, p 2, p 3]
def event (t : ℝ) (x : X) : E := ![t, x 0, x 1, x 2]
def radiusSq (x : X) := x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2

def speed (t : ℝ) := 2 * Real.smoothTransition t
def wall (x : X) := Real.smoothTransition ((radiusSq x - 1) / 3)

def Vs (t : ℝ) : X := ![speed t, 0, 0]

def gradT (f : E → ℝ) (p : E) : E := ![-1, f p, 0, 0]

def coordTime : E := ![1, 0, 0, 0]

end Switch
open Switch

theorem switched_cauchy :
    (∀ (f : E → ℝ) (B : ℝ), Continuous f → 0 ≤ B → (∀ p, |f p| ≤ B) →
      SpacelikeSlices f ∧ CauchySlices f ∧
      ∀ (I : Set ℝ) (γ : ℝ → E), Causal f I γ → Endless I γ →
        Tendsto (fun s : I => γ s 0) atBot atBot ∧ Tendsto (fun s : I => γ s 0) atTop atTop) ∧
    (∃ f : E → ℝ,
      f = (fun p => speed (p 0) * wall (space p)) ∧
      ContDiff ℝ ∞ f ∧ (∀ p, |f p| ≤ 2) ∧
      (∀ p, ∃ A : E ≃ₗ[ℝ] E, ∀ v w, metric f p v w = metric 0 p (A v) (A w)) ∧
      (∀ p, (∀ v, metric f p (gradT f p) v = v 0) ∧
        metric f p (gradT f p) (gradT f p) = -1) ∧
      (∀ p, p 0 ≤ 0 → f p = 0) ∧
      (∀ p, radiusSq (space p) ≤ 1 → f p = 0) ∧
      (∀ p, 4 ≤ radiusSq (space p) → f p = speed (p 0)) ∧
      (∀ t ≤ 0, speed t = 0) ∧ (∀ t ≥ 1, speed t = 2 ∧ 1 < Real.sqrt (radiusSq (Vs t))) ∧
      (∀ p, 1 ≤ p 0 → 4 ≤ radiusSq (space p) → metric f p coordTime coordTime = 3) ∧
      (∀ (t : ℝ) (x : X), 4 < radiusSq x → ∀ n : ℕ,
        iteratedFDeriv ℝ (n + 1) (fun y => f (event t y)) x = 0) ∧
      (∃ γ, Causal f univ γ ∧ Endless univ γ) ∧
      SpacelikeSlices f ∧ CauchySlices f) := by sorry
