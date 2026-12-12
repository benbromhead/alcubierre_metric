import Mathlib

open Set Filter MeasureTheory
open scoped BigOperators Interval ContDiff Topology

namespace FiniteMatterClock
noncomputable section

-- Geometrized Gaussian units G=c=1. One global Cartesian spacetime chart.
abbrev I := Fin 4
abbrev X := I → ℝ
abbrev Profile := ℝ → ℝ

def rad (x : X) : ℝ := Real.sqrt (∑ i : Fin 3, x i.succ ^ 2)
def axis (t r : ℝ) : X := ![t, r, 0, 0]
def basis (i : I) : X := fun j => if j = i then 1 else 0
def D (i : I) (f : X → ℝ) (x : X) : ℝ := deriv (fun s : ℝ => f (x + s • basis i)) 0
def vel (γ : ℝ → X) (s : ℝ) : X := fun i => deriv (fun h => γ h i) s

-- Enclosed charge/mass changes smoothly from zero to one in the shell 1 < r < 2.
def bump (r : ℝ) := Real.smoothTransition (r-1) * Real.smoothTransition (2-r)
def Z : ℝ := ∫ s in (1:ℝ)..2, bump s
def enclosed (r : ℝ) := (∫ s in (1:ℝ)..r, bump s) / Z
def starU (r : ℝ) : ℝ := 3/2 + ∫ s in r..2, if s ≤ 1 then 0 else enclosed s / s^2
def starDensity (r : ℝ) : ℝ := if r ≤ 1 then 0 else bump r / (4 * Real.pi * Z * r^2 * (starU r)^3)
def flatU : Profile := fun _ => 1

def g (u : Profile) (x : X) (a b : I) : ℝ :=
  if a ≠ b then 0 else if a = 0 then -1 / u (rad x)^2 else u (rad x)^2
def gi (u : Profile) (x : X) (a b : I) : ℝ :=
  if a ≠ b then 0 else if a = 0 then -(u (rad x)^2) else 1 / u (rad x)^2
def dotG (u : Profile) (x v w : X) : ℝ := ∑ a, ∑ b, g u x a b * v a * w b

def conn (u : Profile) (x : X) (k a b : I) : ℝ :=
  (∑ j, gi u x k j * (D a (fun y => g u y b j) x + D b (fun y => g u y a j) x - D j (fun y => g u y a b) x)) / 2
def ric (u : Profile) (x : X) (a b : I) : ℝ := ∑ k,
  (D k (fun y => conn u y k a b) x - D b (fun y => conn u y k a k) x +
    ∑ j, (conn u x k k j * conn u x j a b - conn u x k b j * conn u x j a k))
def scalarR (u : Profile) (x : X) : ℝ := ∑ a, ∑ b, gi u x a b * ric u x a b

def A (u : Profile) (x : X) (a : I) : ℝ := if a = 0 then 1 / u (rad x) else 0
def F (u : Profile) (x : X) (a b : I) : ℝ := D a (fun y => A u y b) x - D b (fun y => A u y a) x
def Fup (u : Profile) (x : X) (a b : I) : ℝ := ∑ j, ∑ k, gi u x a j * gi u x b k * F u x j k
def flow (u : Profile) (x : X) : X := axis (u (rad x)) 0
def lowerFlow (u : Profile) (x : X) (a : I) : ℝ := ∑ b, g u x a b * flow u x b
def current (u ρ : Profile) (x : X) (a : I) : ℝ := ρ (rad x) * flow u x a

def stress (u ρ : Profile) (x : X) (a b : I) : ℝ :=
  ρ (rad x) * lowerFlow u x a * lowerFlow u x b +
  ((∑ j, ∑ k, gi u x j k * F u x a j * F u x b k) - g u x a b / 4 *
    (∑ j, ∑ k, F u x j k * Fup u x j k)) / (4 * Real.pi)

-- Both inhomogeneous and homogeneous Maxwell equations; J^a=ρv^a.
-- Our sign convention is ∇_b F^{ab}=4πJ^a and a^a=F^a{}_b v^b.
def ExactChargedDust (u ρ : Profile) : Prop := ∀ x : X,
  (∀ a b, ric u x a b - g u x a b * scalarR u x / 2 = 8 * Real.pi * stress u ρ x a b) ∧
  (∀ a, (∑ b, (D b (fun y => Fup u y a b) x + ∑ j,
    (conn u x a b j * Fup u x j b + conn u x b b j * Fup u x a j))) = 4 * Real.pi * current u ρ x a) ∧
  (∀ a b c, D a (fun y => F u y b c) x + D b (fun y => F u y c a) x + D c (fun y => F u y a b) x = 0) ∧
  dotG u x (flow u x) (flow u x) = -1 ∧
  ((∑ a, (D a (fun y => current u ρ y a) x + ∑ b, conn u x a a b * current u ρ x b)) = 0) ∧
  (∀ a, (∑ b, flow u x b * (D b (fun y => flow u y a) x + ∑ c, conn u x a b c * flow u x c)) =
    ∑ b, ∑ c, gi u x a b * F u x b c * flow u x c)

def RegularShell (u ρ : Profile) : Prop :=
  0 < Z ∧ ContDiff ℝ ∞ (fun x : X => u (rad x)) ∧ ContDiff ℝ ∞ (fun x : X => ρ (rad x)) ∧
  (∀ r ≥ 0, 0 < u r ∧ 0 ≤ ρ r) ∧ (∀ r, 0 ≤ r → r ≤ 1 → u r = u 0 ∧ ρ r = 0) ∧
  (∀ r ∈ Ioo 1 2, 0 < ρ r) ∧ (∀ r ≥ 2, ρ r = 0 ∧ u r = 1 + 1/r) ∧
  Tendsto u atTop (𝓝 1) ∧ (∫ r in (0:ℝ)..2, 4 * Real.pi * r^2 * (u r)^3 * ρ r) = 1 ∧
  (∀ x : X, (∑ i : Fin 3, D i.succ (D i.succ (fun y => u (rad y))) x) = -4 * Real.pi * ρ (rad x) * (u (rad x))^3) ∧
  (∀ (x v : X), dotG u x v v ≤ 0 → 0 ≤ ∑ a, ∑ b, stress u ρ x a b * v a * v b)

def geodAt (u : Profile) (γ : ℝ → X) (s : ℝ) : Prop := ∀ a,
  deriv (fun h => vel γ h a) s + (∑ b, ∑ c, conn u (γ s) a b c * vel γ s b * vel γ s c) = 0

def clock (u : Profile) (τ : ℝ) := axis (τ * u 0) 0
def surveyLength (u : Profile) (R : ℝ) := ∫ r in (0:ℝ)..R, u r
def opticalClock (u : Profile) (R : ℝ) := (∫ r in (0:ℝ)..R, (u r)^2) / u 0

-- Invariant event matching in the chart: begin at proper time 0, follow a
-- perpendicular unit spacelike geodesic for L, and parallel-transport the
-- receiver velocity to specify the freely falling emitter at that event.
def MarkedExperiment (u : Profile) (L R : ℝ) : Prop :=
  ContDiff ℝ 2 (clock u) ∧ (∀ τ, geodAt u (clock u) τ ∧ dotG u (clock u τ) (vel (clock u) τ) (vel (clock u) τ) = -1) ∧
  ∃ (σ V e : ℝ → X) (ε : ℝ), 0 < ε ∧ ContDiff ℝ 2 σ ∧ ContDiff ℝ 1 V ∧
    σ 0 = clock u 0 ∧ σ L = axis 0 R ∧ vel σ 0 = axis 0 (1/u 0) ∧
    dotG u (σ 0) (vel σ 0) (vel (clock u) 0) = 0 ∧
    (∀ s ∈ Icc 0 L, geodAt u σ s ∧ dotG u (σ s) (vel σ s) (vel σ s) = 1) ∧
    V 0 = vel (clock u) 0 ∧ (∀ s ∈ Icc 0 L, ∀ a,
      vel V s a + (∑ b, ∑ c, conn u (σ s) a b c * vel σ s b * V s c) = 0) ∧
    e 0 = σ L ∧ vel e 0 = V L ∧ ContDiffOn ℝ 2 e (Ioo (-ε) ε) ∧
    (∀ s ∈ Ioo (-ε) ε, geodAt u e s ∧ dotG u (e s) (vel e s) (vel e s) = -1 ∧ 0 < vel e s 0)

-- All future causal absolutely continuous paths, including nonradial paths
-- and curves with pauses. Redefinition of a derivative at a null set is harmless.
def FutureCausal (u : Profile) (γ : ℝ → X) : Prop :=
  AbsolutelyContinuousOnInterval γ 0 1 ∧
  ∀ᵐ s ∂volume.restrict (Ioo (0:ℝ) 1), 0 ≤ vel γ s 0 ∧ dotG u (γ s) (vel γ s) (vel γ s) ≤ 0

def readings (u : Profile) (R : ℝ) : Set ℝ := {τ | ∃ γ : ℝ → X,
  γ 0 = axis 0 R ∧ γ 1 = clock u τ ∧ FutureCausal u γ}

def FirstLight (u : Profile) (R τ : ℝ) : Prop := IsLeast (readings u R) τ ∧
  ∃ γ : ℝ → X, γ 0 = axis 0 R ∧ γ 1 = clock u τ ∧ FutureCausal u γ ∧
    ∀ s ∈ Ioo (0:ℝ) 1, 0 < vel γ s 0 ∧ dotG u (γ s) (vel γ s) (vel γ s) = 0

-- No matter-solution, survey-existence or null-minimizer premise.
theorem finite_clock_counterexample : ∃ u ρ : Profile, u = starU ∧ ρ = starDensity ∧
    RegularShell u ρ ∧ ExactChargedDust u ρ ∧ ExactChargedDust flatU (fun _ => 0) ∧
    0 < surveyLength u 2 ∧ ∀ L > surveyLength u 2, ∃ R > 2,
      surveyLength u R = L ∧ surveyLength flatU L = L ∧
      MarkedExperiment u L R ∧ MarkedExperiment flatU L L ∧
      FirstLight u R (opticalClock u R) ∧ FirstLight flatU L L ∧
      0 < opticalClock u R ∧ opticalClock u R < L := by sorry

end
end FiniteMatterClock
