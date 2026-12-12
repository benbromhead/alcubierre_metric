import Mathlib

namespace LaunchLocal

/- Abstract causal geometry. E is the event set, ≤ is J⁺ (including the
   diagonal). Closed causal relation and compact diamonds are explicit global
   hypotheses. The auxiliary Cauchy time, separately chosen in each run, is
   never used to compare receiver readings. Every causal segment's endpoints
   lie on a complete causal history in this parametrization. These are inputs
   from globally hyperbolic, time-oriented spacetime geometry, not a
   formalization of the Lorentzian Cauchy problem. -/
structure Run (E S A : Type*) [PartialOrder E] [TopologicalSpace E] [TopologicalSpace S] where
  time : E → ℝ
  timeContinuous : Continuous time
  timeStrict : StrictMono time
  causalClosed : IsClosed {z : E × E | z.1 ≤ z.2}
  compactDiamond : ∀ x y : E, IsCompact (Set.Icc x y)
  completeThrough : ∀ x y : E, x ≤ y → ∃ c : ℝ → E,
    Continuous c ∧ Monotone c ∧ (∀ t, time (c t) = t) ∧
    c (time x) = x ∧ c (time y) = y
  slice : S → E
  sliceContinuous : Continuous slice
  sliceOpens : ∀ U : Set S, IsOpen U → ∃ O : Set E, IsOpen O ∧ slice ⁻¹' O = U
  sliceInj : Function.Injective slice
  sliceZero : ∀ s, time (slice s) = 0
  zeroCovered : ∀ x, time x = 0 → ∃ s, slice s = x
  /- A encodes full constrained gravity, matter, control and instrument data
     in a common initial marking, not just a local stress-energy scalar. -/
  dataAt : S → A
  launch : E
  launchBefore : time launch < 0
  /- Proper time on the marked receiver, with common slice reading zero.
     lengthOnReceiver is intrinsic arc length of its marked timelike segment;
     its values off the marked line are unused. Chronology is the interior of
     the causal future, as in Lorentzian geometry. The physical
     arc-length interpretation must come from the spacetime realization. -/
  receiver : ℝ → E
  receiverContinuous : Continuous receiver
  receiverStrict : StrictMono receiver
  receiverTimelike : ∀ a b : ℝ, a < b → receiver b ∈ interior (Set.Ici (receiver a))
  lengthOnReceiver : E → E → ℝ
  properParam : ∀ a b : ℝ, a ≤ b → lengthOnReceiver (receiver a) (receiver b) = b - a

variable {E F S A : Type*} [PartialOrder E] [TopologicalSpace E]
  [PartialOrder F] [TopologicalSpace F] [TopologicalSpace S]

def Domain (r : Run E S A) (U : Set S) : Set E :=
  {q | 0 ≤ r.time q ∧ ∀ c : ℝ → E, Continuous c → Monotone c →
    (∀ t, r.time (c t) = t) → c (r.time q) = q → ∃ s ∈ U, r.slice s = c 0}

def Cut (r : Run E S A) : Set S := {s | r.launch ≤ r.slice s}

def FromPatch (r : Run E S A) (K : Set S) (t : ℝ) : Prop :=
  ∃ s ∈ K, r.slice s ≤ r.receiver t

def Arrivals (r : Run E S A) : Set ℝ := {t | r.launch ≤ r.receiver t}

/- Domain uniqueness is a physical input for the chosen local evolution
   equations. It acts on every open initial data patch, not a receiver time
   window. The marked instrument is locally and uniquely evolved. Hence an
   isometry preserves its trace and lengths between its trace events within
   the causally convex future development. We request those consequences of
   isometry, not a map of fronts, launch events, or synchronized readings. -/
structure DevelopmentMatch (r : Run E S A) (s : Run F S A) (U : Set S) where
  map : Domain r U ≃o Domain s U
  extendsSlice : ∀ (u : S) (_ : u ∈ U) (x : Domain r U),
    x.1 = r.slice u → (map x).1 = s.slice u
  trace : ∀ x : Domain r U, x.1 ∈ Set.range r.receiver ↔ (map x).1 ∈ Set.range s.receiver
  length : ∀ x y : Domain r U, x ≤ y → x.1 ∈ Set.range r.receiver →
    y.1 ∈ Set.range r.receiver →
    s.lengthOnReceiver (map x).1 (map y).1 = r.lengthOnReceiver x.1 y.1


def LocalEvolution (r : Run E S A) (s : Run F S A) : Prop :=
  ∀ U : Set S, IsOpen U → (∀ u ∈ U, r.dataAt u = s.dataAt u) →
    Nonempty (DevelopmentMatch r s U)

/- K is a compact footprint on a Cauchy slice AFTER launch. In the no-device
   run it is exactly the launch cut. The device launch has not propagated
   beyond the matched aperture on that early slice. Neither proviso refers
   to a distant clock or assumes its light front. The receiver was calibrated
   at the corresponding point u outside the footprint. No eventual arrival is
   postulated: when communication is possible, first receptions are attained.
   Equality of the two footprint fronts is proved; equality of the point
   fronts needs the additional converse cut inclusion in the device run. -/
theorem launch_only_no_advance [T2Space S] (r : Run E S A) (s : Run F S A)
    (K : Set S) (finiteFootprint : IsCompact K) (u : S) (outside : u ∉ K)
    (cal₀ : r.receiver 0 = r.slice u) (cal₁ : s.receiver 0 = s.slice u)
    (sameData : ∀ v ∉ K, r.dataAt v = s.dataAt v)
    (locality : LocalEvolution r s)
    (baselineCut : Cut r = K) (deviceCut : Cut s ⊆ K) :
    (∀ t : ℝ, FromPatch r K t ↔ FromPatch s K t) ∧
    Arrivals s ⊆ Arrivals r ∧
    (K ⊆ Cut s → Arrivals s = Arrivals r) ∧
    ((Arrivals s).Nonempty → ∃ a b : ℝ,
      IsLeast (Arrivals r) a ∧ IsLeast (Arrivals s) b ∧ 0 < a ∧ a ≤ b) := by
  sorry

end LaunchLocal
