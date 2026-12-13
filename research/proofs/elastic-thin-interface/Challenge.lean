import Mathlib
open MeasureTheory Set Filter Topology
namespace Bend29
noncomputable section

structure Plane where
  i : ℝ
  j : ℝ
  m : ℝ
  k : ℝ
  u : ℝ
  v : ℝ

def Plane.form (p : Plane) (x y z : ℝ) : ℝ :=
  p.i*x^2 + p.j*y^2 + 2*p.m*x*y + p.k*z^2 + p.u*x*z + p.v*y*z

def Plane.pass (p : Plane) (ρ t : ℝ) : Prop :=
  p.i ∈ Icc t (ρ+2*t) ∧ p.j ∈ Icc t (ρ+2*t) ∧ p.k ∈ Icc t (ρ+2*t) ∧
  p.form (1/2) (1/2) 1 ∈ Icc t (ρ+2*t) ∧ p.form (1/2) (1/2) (-1) ∈ Icc t (ρ+2*t)

structure Core where
  xy : Plane
  yz : Plane
  zx : Plane
  x : ℝ
  y : ℝ
  z : ℝ
  h : ℝ

def Core.pass (c : Core) : Prop :=
  c.xy.pass 1 (-4/5) ∧ c.yz.pass 1 (-4/5) ∧ c.zx.pass 1 (-4/5) ∧
  c.x^2+c.y^2+c.z^2 ≤ c.h

def Core.energy (c : Core) : ℝ :=
  4/5*c.h + c.xy.i*c.x^2 + c.yz.i*c.y^2 + c.zx.i*c.z^2 +
  2*c.xy.m*c.x*c.y + 2*c.yz.m*c.y*c.z + 2*c.zx.m*c.z*c.x

structure Layer where
  p : Plane
  x : ℝ
  y : ℝ
  b : ℝ

def dens (r f g : ℝ) := f + 9/20*r*g
def hoop (r f g : ℝ) := -4/5*f + 2/5*r*g
def Layer.strain (l : Layer) := l.x^2 + l.y^2
def Layer.energy (l : Layer) (r f g : ℝ) :=
  (8/5*f*r^2 - 2/5*g*r^3)*l.b + l.p.form l.x l.y 0 - hoop r f g*l.strain

variable {Ω : Type} [MeasurableSpace Ω]

def coreAt (μ : Measure Ω) (C : ℝ → Ω → Core) (t : ℝ) :=
  ∫ w, (C t w).energy ∂μ

def layerAt (μ : Measure Ω) (L : ℝ → Ω → Layer) (f g : ℝ → ℝ) (r : ℝ) :=
  ∫ w, (L r w).energy r (f r) (g r) ∂μ

def lo : ℝ := 899/1000
def hi : ℝ := 901/1000

def Data (μ : Measure Ω) (C : ℝ → Ω → Core) (L : ℝ → Ω → Layer) (f g : ℝ → ℝ) : Prop :=
  IntervalIntegrable g volume lo hi ∧ (∫ r in lo..hi, g r) = 1 ∧
  IntervalIntegrable (coreAt μ C) volume 0 1 ∧
  IntervalIntegrable (layerAt μ L f g) volume lo hi ∧
  (∀ t ∈ Icc (0 : ℝ) 1, (∀ w, (C t w).pass) ∧
    Integrable (fun w => (C t w).energy) μ ∧ Integrable (fun w => (C t w).h) μ ∧
    (∫ w, (C t w).h ∂μ) ≤ 2050 + 6565*t^2) ∧
  (∀ r ∈ Icc lo hi, f r ∈ Icc (0 : ℝ) 1 ∧ 0 ≤ g r ∧
    (∀ w, (L r w).p.pass (dens r (f r) (g r)) (hoop r (f r) (g r))) ∧
    Integrable (fun w => (L r w).energy r (f r) (g r)) μ ∧
    Integrable (fun w => (L r w).b) μ ∧ Integrable (fun w => (L r w).strain) μ ∧
    (∫ w, (L r w).b ∂μ) = 8000 ∧ (∫ w, (L r w).strain ∂μ) ≤ 85)

def total (μ : Measure Ω) (C : ℝ → Ω → Core) (L : ℝ → Ω → Layer) (f g : ℝ → ℝ) :=
  (∫ t in (0 : ℝ)..1, coreAt μ C t)/50 + ∫ r in lo..hi, layerAt μ L f g r

theorem thin_bend (μ : Measure Ω) (C : ℝ → Ω → Core) (L : ℝ → Ω → Layer)
    (f g : ℝ → ℝ) (h : Data μ C L f g) :
    total μ C L f g < -1600 ∧
    ∀ E K : ℕ → ℝ, Tendsto E atTop (𝓝 (total μ C L f g)) →
      (∀ᶠ n in atTop, 0 < K n ∧ K n ≤ 6/5) →
      ∀ᶠ n in atTop, E n / K n < -1200 := by
  sorry

end
end Bend29
