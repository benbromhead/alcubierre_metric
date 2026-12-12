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


def Regular (ψ : Packet) (S : Set Event) : Prop :=
  ContDiff ℝ ∞ ψ ∧ HasCompactSupport ψ ∧ (∀ p q, ψ (p,q) = ψ (q,p)) ∧
  ∀ z ∈ tsupport ψ, total z ∈ S

def wave (K : Set Event) (P : Event) : C(K, ℂ) :=
  ⟨fun x => carrier P x.val, by unfold carrier; fun_prop⟩

def represents (K S : Set Event) (f : C(K, ℂ)) : Prop :=
  ∃ ψ : Packet, Regular ψ S ∧ ∀ x : K, (∫ z, cross ψ x.val z) = f x

end WeakPackets
open WeakPackets

theorem wpBase : Continuous (fun z : Pair => weight z.1 z.2) := by
  let b : Pair → ℝ := fun z => Real.sqrt (‖z.1‖ * ‖z.2‖)
  have bc : Continuous b := by unfold b; fun_prop
  refine continuous_iff_continuousAt.mpr ?_
  intro z
  by_cases h : b z = 0
  · unfold ContinuousAt
    have wh : weight z.1 z.2 = 0 := by unfold weight; rw [show Real.sqrt _ = 0 from h, div_zero]
    simp only [wh]
    apply squeeze_zero (g := fun y => b y + b y)
    · intro y
      exact div_nonneg (by linarith [(abs_le.mp (abs_real_inner_le_norm y.1 y.2)).1]) (Real.sqrt_nonneg _)
    · intro y
      unfold b weight
      calc
        _ ≤ (‖y.1‖ * ‖y.2‖ + ‖y.1‖ * ‖y.2‖) / Real.sqrt (‖y.1‖ * ‖y.2‖) :=
          div_le_div_of_nonneg_right (add_le_add le_rfl (abs_le.mp (abs_real_inner_le_norm y.1 y.2)).2) (Real.sqrt_nonneg _)
        _ = _ := by rw [add_div, Real.div_sqrt]
    · simpa only [h, add_zero] using (bc.tendsto z).add (bc.tendsto z)
  · have hn : Continuous (fun z : Pair => ‖z.1‖ * ‖z.2‖ + ⟪z.1,z.2⟫) := by fun_prop
    exact hn.continuousAt.div bc.continuousAt h

end
