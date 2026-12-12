import Mathlib

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section
namespace WeakPackets

abbrev Mom := EuclideanSpace ℝ (Fin 3)
abbrev Event := ℝ × Mom
abbrev Pair := Mom × Mom
abbrev Triple := Mom × Mom × Mom
abbrev Packet := Pair → ℂ

-- The two-particle component, not the full state, has total four-momentum in S.
def total (z : Pair) : Event := (‖z.1‖ + ‖z.2‖, z.1 + z.2)
def band : Set Event := {P | ‖P.2‖ < P.1 ∧ P.2 ≠ 0}
def carrier (P x : Event) : ℂ :=
  Complex.exp (Complex.I * ((⟪P.2, x.2⟫ - P.1 * x.1 : ℝ) : ℂ))
def weight (p q : Mom) : ℝ :=
  (‖p‖ * ‖q‖ + ⟪p, q⟫) / Real.sqrt (‖p‖ * ‖q‖)

-- Lebesgue dp dq and dp dq dr, ħ=c_light=1. Normal-ordered canonical energy.
def cross (ψ : Packet) (x : Event) (z : Pair) : ℂ :=
  ψ z * (weight z.1 z.2 : ℂ) * carrier (total z) x

def diagonal (ψ : Packet) (x : Event) (z : Triple) : ℂ :=
  let p := z.1
  let q := z.2.1
  let r := z.2.2
  ψ (p,r) * conj (ψ (q,r)) * (weight p q : ℂ) * carrier (‖p‖-‖q‖,p-q) x

def normSq (ψ : Packet) := ∫ z, ‖ψ z‖^2

def rho (ψ : Packet) (a : ℝ) (x : Event) : ℝ :=
  (a^2 * (∫ z, diagonal ψ x z).re - a / Real.sqrt 2 * (∫ z, cross ψ x z).re) /
    ((2*Real.pi)^3 * (1 + a^2 * normSq ψ))

def Admissible (ψ : Packet) (S : Set Event) : Prop :=
  ContDiff ℝ ∞ ψ ∧ HasCompactSupport ψ ∧ (∀ p q, ψ (p,q) = ψ (q,p)) ∧
  (∀ z ∈ tsupport ψ, total z ∈ S) ∧
  Integrable (fun z => ‖ψ z‖^2) ∧ Integrable (fun z => (total z).1 * ‖ψ z‖^2) ∧
  ∀ x, Integrable (cross ψ x) ∧ Integrable (diagonal ψ x)

-- One fixed finite-norm packet for the entire amplitude interval; no uniform cost bound.
theorem compact_profile_control (K S : Set Event) (hK : IsCompact K) (hne : K.Nonempty)
    (hS : IsOpen S) (hs : S.Nonempty) (hb : S ⊆ band)
    (F : Event → ℝ) (hf : ContinuousOn F K) (ε : ℝ) (hε : 0 < ε) :
    ∃ ψ : Packet, Admissible ψ S ∧ ∃ a₀ > 0, ∀ a : ℝ, 0 < a → a < a₀ →
      ∀ x ∈ K, |rho ψ a x - a * F x| < a * ε := by sorry

end WeakPackets
end
