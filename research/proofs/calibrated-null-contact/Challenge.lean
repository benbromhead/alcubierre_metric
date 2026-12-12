import Mathlib

open Filter Topology Matrix MeasureTheory Set
noncomputable section
namespace CutIndex

abbrev V := Fin 4 → ℝ
abbrev M := Matrix (Fin 4) (Fin 4) ℝ
abbrev T := Matrix (Fin 4) (Fin 2) ℝ
abbrev N := Matrix (Fin 2) (Fin 2) ℝ

def η : M := !![1,0,0,0; 0,1,0,0; 0,0,0,-1; 0,0,-1,0]
def k : V := ![0,0,1,0]
def quad (A : M) (v : V) := v ⬝ᵥ (A *ᵥ v)
def rotation (E : T) : N := !![E 0 0,E 1 0; E 0 1,E 1 1]

structure EndCut where
  pts : Set V
  frame : T
  shape : N
  tang : ∀ j, frame 3 j = 0
  orth : frameᵀ * η * frame = 1

def EndCut.form (A : EndCut) := (rotation A.frame)ᵀ * A.shape * rotation A.frame

abbrev I := Icc (0 : ℝ) 1

structure Tube where
  g : V → M
  domain : Set V
  opened : IsOpen domain
  central : ∀ t ∈ I, t • k ∈ domain
  H : ℝ → M
  Hcont : Continuous H
  row : ∀ t ∈ I, ∀ j, H t 2 j = 0
  col : ∀ t ∈ I, ∀ i, H t i 2 = 0
  L : ℝ × ℝ × V → M
  good : Continuous L
  expand : ∀ t ∈ I, ∀ s : ℝ, ∀ v : V, g (t • k + s • v) = η + s^2 • L (t,s,v)
  tidal : ∀ t ∈ I, ∀ v : V, L (t,0,v) 2 2 = -quad (H t) v

def Fits (A : EndCut) (a : ℝ) := ∀ i : Fin 2, ∃ D : ℝ → V,
  Continuous D ∧ 2 * D 0 3 = A.form i i ∧
  ∀ᶠ s : ℝ in 𝓝 0, a • k + s • ((fun j => (A.frame * rotation A.frame) j i) + s • D s) ∈ A.pts

def Separated (U : Tube) (A B : EndCut) := ∀ X Y : ℝ → V,
  X 0 ∈ A.pts → X 1 ∈ B.pts → ContinuousOn Y I →
  (∀ t ∈ I, X t ∈ U.domain ∧ HasDerivAt X (Y t) t) →
  ∃ t ∈ I, 0 ≤ quad (U.g (X t)) (Y t)

end CutIndex
end



open Set MeasureTheory

namespace DelayProfile

noncomputable section

def L (m c : ℝ) : ℝ := 1 + c + 15 / 16 * m * (1 - c)

def D (m c : ℝ) : ℝ := c + m * (2 + c) * (1 - c) / L m c

def slope (m c : ℝ) : ℝ := 1 + m * (1 - c) / L m c - 2 * m * (2 + c) / L m c ^ 2

def z (ε c : ℝ) : ℝ := Real.sqrt (ε ^ 2 + (1 - ε ^ 2) * c ^ 2)

def profile (m ε δ c : ℝ) : ℝ := D m (z ε c) + δ

def rate (m ε c : ℝ) : ℝ := slope m (z ε c) * ((1 - ε ^ 2) * c / z ε c)

def G (m c : ℝ) : ℝ := D m c ^ 2 + (1 - 2 * m) * (1 - c ^ 2)

def optical (m c : ℝ) : ℝ := 1 / Real.sqrt (G m c)

def widthKernel (m ε s c : ℝ) : ℝ :=
  s / Real.sqrt ((s * D m (z ε c) + s * ε + 1 - s)^2 + s^2 * (1 - 2*m) * (1 - c^2))

def W (M R ε s : ℝ) : ℝ :=
  2 * R * (∫ c in (0 : ℝ)..1, widthKernel (M/R) ε s c)
end
end DelayProfile

namespace SlabContact
noncomputable section
open DelayProfile CutIndex Set MeasureTheory Filter Topology

-- A station is (radius, unit Cartesian direction); the last component is signed cos θ.
abbrev Site := ℝ × ℝ × ℝ × ℝ
abbrev Event := ℝ × Site
abbrev Record := ℝ × Site × Site

def valid (R : ℝ) (x : Site) := R ≤ x.1 ∧ x.2.1^2 + x.2.2.1^2 + x.2.2.2^2 = 1
def south (R : ℝ) : Site := (R,0,0,-1)
def north (R : ℝ) : Site := (R,0,0,1)

-- Clamped optical exterior extension; at radius R the argument is exactly cos θ.
def latitude (M R : ℝ) (x : Site) : ℝ :=
  if x.1 = R then x.2.2.2 else
    max (-1) (min 1 (x.1 / R * Real.sqrt ((1-2*M/R)/(1-2*M/x.1)) * x.2.2.2))

def mark (M R ε u : ℝ) (x : Site) : Event :=
  let c := latitude M R x
  (W M R ε u / 2 + (if c < 0 then -1 else 1) * R *
    (∫ a in (0 : ℝ)..|c|, widthKernel (M/R) ε u a), x)

structure Data where
  causal : Event → Event → Prop
  timelike : Event → Event → Prop
  tubes : Event → Event → Set Tube

def fiber (M R ε : ℝ) (G : Data) (p : Record) : Set Tube :=
  G.tubes (mark M R ε p.1 p.2.1) (mark M R ε p.1 p.2.2)

def records (M R T ε : ℝ) (G : Data) : Set Record := {p |
  p.1 ∈ I ∧ W M R ε p.1 ≤ T ∧ valid R p.2.1 ∧ valid R p.2.2 ∧ p.2.1 ≠ p.2.2 ∧
  G.causal (mark M R ε p.1 p.2.1) (mark M R ε p.1 p.2.2)}

def achronal (M R ε u : ℝ) (G : Data) := ∀ x y, valid R x → valid R y → x ≠ y →
  ¬ G.timelike (mark M R ε u x) (mark M R ε u y)

-- The normal sign is -1 at departure, +1 at reception. The other sign is hemisphere.
def expansion (m ε u normal h : ℝ) : ℝ :=
  let c := |h|
  let d := profile m ε (ε + (1-u)/u) c
  normal * (2*d^2 + (1-3*m)*(1-c^2)) -
    (if h < 0 then -1 else 1) * (2*c*d + (1-c^2)*rate m ε c)

def chart (M R ε : ℝ) (p : Record) (U : Tube) (A B : EndCut) :=
  p.2.1.1 = R ∧ p.2.2.1 = R ∧ Fits A 0 ∧ Fits B 1 ∧ Separated U A B ∧
  (∃ a : ℝ, 0 < a ∧ A.shape.trace = a * expansion (M/R) ε p.1 (-1) p.2.1.2.2.2) ∧
  (∃ b : ℝ, 0 < b ∧ B.shape.trace = b * expansion (M/R) ε p.1 1 p.2.2.2.2.2)

structure Bridge (M R T : ℝ) (G : Data) : Prop where
  initial : ∀ x y, valid R x → valid R y → x ≠ y → ¬ G.causal (0,x) (0,y)
  compact : ∀ ε ∈ Ioo (0:ℝ) 1, IsCompact (records M R T ε G)
  implies : ∀ a b, G.timelike a b → G.causal a b
  persists : ∀ ε ∈ Ioo (0:ℝ) 1, ∀ u ∈ Ioc (0:ℝ) 1, W M R ε u ≤ T →
    ∀ x y, valid R x → valid R y → x ≠ y → G.timelike (mark M R ε u x) (mark M R ε u y) →
      ∀ᶠ v in 𝓝[<] u, G.timelike (mark M R ε v x) (mark M R ε v y)
  extract : ∀ ε ∈ Ioo (0:ℝ) 1, ∀ p ∈ records M R T ε G, achronal M R ε p.1 G →
    ∃ U ∈ fiber M R ε G p, ∃ A B, chart M R ε p U A B

def negativeContact (M R T ε : ℝ) (G : Data) :=
  ∃ p ∈ records M R T ε G, 0 < p.1 ∧ (∀ q ∈ records M R T ε G, p.1 ≤ q.1) ∧
    achronal M R ε p.1 G ∧ ∃ U ∈ fiber M R ε G p, ∃ A B, chart M R ε p U A B ∧
    (∫ t in (0:ℝ)..1, (η * U.H t).trace) < 0 ∧ ∃ t ∈ I, (η * U.H t).trace < 0

def delay (M R T : ℝ) :=
  2 * R * (∫ c in (0:ℝ)..1, optical (M/R) c) ≤ T ∧
  2 * R < 2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M ∧
  2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M < T

theorem calibratedContact (M R T : ℝ) (hM : 0 < M) (hR : 2*M < R) (hT : 0 < T)
    (G : Data) (geo : Bridge M R T G) (arrived : G.causal (0,south R) (T,north R)) :
    (∀ ε ∈ Ioo (0:ℝ) 1, (records M R T ε G).Nonempty → negativeContact M R T ε G) ∧
    (delay M R T ∨ ∃ ε ∈ Ioo (0:ℝ) 1, ∃ s ∈ Ioc (0:ℝ) 1,
      W M R ε s = T ∧ negativeContact M R T ε G) ∧
    ((∀ ε ∈ Ioo (0:ℝ) 1, ∀ p ∈ records M R T ε G, ∀ U ∈ fiber M R ε G p,
      ∀ t ∈ I, 0 ≤ (η * U.H t).trace) → delay M R T) ∧
    ((∀ ε ∈ Ioo (0:ℝ) 1, ∀ p ∈ records M R T ε G, ∀ U ∈ fiber M R ε G p,
      0 ≤ ∫ t in (0:ℝ)..1, (η * U.H t).trace) → delay M R T) := by sorry

end
end SlabContact
