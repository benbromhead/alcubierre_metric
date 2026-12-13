import Mathlib

noncomputable section
open Set
namespace OpticalSquare

/-- D = C² − E₄ from the mixed Einstein components (−A,q,(A−q−S)/2,(A−q−S)/2). -/
def anomaly (A q S : ℝ) : ℝ :=
  2 * (A^2 + q^2 + 2 * ((A-q-S)/2)^2 - S^2/3)

/-- Euler boundary flux in optical radius, without setting it to zero at the edge. -/
def flux (L t y : ℝ) : ℝ := 8 * (y^2-1) * (t-y) / L

def weyl (L t dt : ℝ) : ℝ := 4/3 * (dt + (1-t^2)/L)^2

/-- Necessary optical radial data, not a sufficiency claim for realizability.
    In a metric L=r/N, x=√F, t=dL/dρ, w=N²r², p=r², J=p dS/dρ. -/
structure Jet (b : ℝ) where
  L : ℝ → ℝ
  t : ℝ → ℝ
  dt : ℝ → ℝ
  x : ℝ → ℝ
  z : ℝ → ℝ
  w : ℝ → ℝ
  p : ℝ → ℝ
  S : ℝ → ℝ
  J : ℝ → ℝ
  A : ℝ → ℝ
  q : ℝ → ℝ
  cw : ContinuousOn w (Icc 0 b)
  cp : ContinuousOn p (Icc 0 b)
  cS : ContinuousOn S (Icc 0 b)
  cJ : ContinuousOn J (Icc 0 b)
  cA : ContinuousOn A (Icc 0 b)
  cq : ContinuousOn q (Icc 0 b)
  ce : ContinuousOn (fun s => flux (L s) (t s) (x s)) (Icc 0 b)
  cz : ContinuousOn (fun s => flux (L s) (t s) (z s)) (Icc 0 b)
  axis : L 0 = 0
  center : J 0 = 0
  edge : J b = 0 ∧ S b = 0 ∧ q b = 0
  pos : ∀ s ∈ Ioc 0 b, 0 < L s ∧ 0 < x s ∧ 0 < z s ∧ 0 < w s ∧ 0 < p s
  rr : ∀ s ∈ Ioc 0 b, p s * q s = 3 * x s ^ 2 - 2 * t s * x s - 1
  root : ∀ s ∈ Ioc 0 b, 3 * z s ^ 2 - 2 * t s * z s = 1
  radial : ∀ s ∈ Ioo 0 b, HasDerivAt L (t s) s
  optical : ∀ s ∈ Ioo 0 b, HasDerivAt t (dt s) s
  smooth : ∀ s ∈ Ioo 0 b, DifferentiableAt ℝ z s
  scalar : ∀ s ∈ Ioo 0 b, HasDerivAt S (J s / p s) s
  euler : ∀ s ∈ Ioo 0 b, HasDerivAt (fun r => flux (L r) (t r) (x r))
    (w s * anomaly (A s) (q s) (S s) - weyl (L s) (t s) (dt s)) s

variable {b : ℝ}

def V (g : Jet b) (s : ℝ) : ℝ :=
  flux (g.L s) (g.t s) (g.z s) - flux (g.L s) (g.t s) (g.x s)

def corrected (g : Jet b) (s : ℝ) : ℝ :=
  4/3 * (g.dt s + (1-g.t s^2 + 3*(g.z s^2-1)) / g.L s)^2

/-- Exact trace with H = −h; no density sign, lapse or derivative bound. -/
def Exact (g : Jet b) (c H : ℝ) : Prop :=
  ∀ s ∈ Ioo 0 b, HasDerivAt g.J
    (g.w s * (g.S s + c * anomaly (g.A s) (g.q s) (g.S s)) / H) s

theorem signed_rigidity (hb : 0 < b) (g : Jet b) :
    (V g 0 = 0 ∧ V g b = 0 ∧ ∀ s ∈ Icc 0 b, 0 ≤ V g s) ∧
    (∀ s ∈ Ioo 0 b, HasDerivAt (V g)
      (corrected g s - g.w s * anomaly (g.A s) (g.q s) (g.S s)) s) ∧
    ∀ c H : ℝ, 0 ≤ c → 0 < H → Exact g c H →
      ∀ s ∈ Icc 0 b, g.S s = 0 ∧ (0 < c → g.A s = 0 ∧ g.q s = 0) := by
  sorry

end OpticalSquare
