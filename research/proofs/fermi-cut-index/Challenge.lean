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

theorem nullIndex (U : Tube) (A B : EndCut) (ha : Fits A 0) (hb : Fits B 1)
    (hsep : Separated U A B) :
    (∫ t in (0:ℝ)..1, (η * U.H t).trace) ≤ A.shape.trace - B.shape.trace := by
  sorry

end CutIndex
