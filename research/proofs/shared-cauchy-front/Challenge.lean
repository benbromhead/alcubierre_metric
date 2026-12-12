import Mathlib

namespace PatchFront
open Set

/- Event orders are causal precedence, including coincidence. The slice
   consists of all initial marks, not just apparatus points. In smooth GH
   geometry the past cut is compact; advancing a little along a causal
   segment and flowing back timelike to the spacelike slice gives `push`.
   Clock readings are proper time in the common calibration, used only on
   [0,L]. No continuation of a clock past L is required. -/
structure Run (S E : Type*) [TopologicalSpace S] [TopologicalSpace E]
    [PartialOrder E] (L : ℝ) where
  slice : S → E
  sliceCont : Continuous slice
  acausal : ∀ x y, slice x ≤ slice y → x = y
  closedCausal : IsClosed {z : E × E | z.1 ≤ z.2}
  compactPast : ∀ q, IsCompact {x | slice x ≤ q}
  push : ∀ x q, slice x ≤ q → slice x ≠ q →
    x ∈ closure {y | q ∈ interior (Ici (slice y))}
  clock : ℝ → E
  clockCont : ContinuousOn clock (Icc 0 L)
  future : MonotoneOn clock (Icc 0 L)

variable {S E F H C : Type*} [TopologicalSpace S]
  [TopologicalSpace E] [PartialOrder E] [TopologicalSpace F] [PartialOrder F]
  [PartialOrder H] [PartialOrder C] {L : ℝ}

/- The future domain determined by U on the Cauchy slice. -/
def Domain (r : Run S E L) (U : Set S) : Set E :=
  {q | (∃ x, r.slice x ≤ q) ∧ ∀ x, r.slice x ≤ q → x ∈ U}

def Hits (r : Run S E L) (K : Set S) : Set ℝ :=
  {t ∈ Icc 0 L | ∃ x ∈ K, r.slice x ≤ r.clock t}

/- Common GH development of the unrestricted open patch U. Its marked
   clock trace, where defined, has a unique event at each reading. This
   does not prescribe the trace's time domain, nor where a run stops. -/
structure Patch (U : Set S) (H : Type*) [PartialOrder H] where
  initial : U → H
  compactPast : ∀ q, IsCompact {x | initial x ≤ q}
  reading : ℝ → H → Prop
  unique : ∀ t x y, reading t x → reading t y → x = y

/- Only these consequences of causal local geometric uniqueness for one
   law and identical full data on U are used. In particular neither map
   has to be onto or to identify the boundary of a domain. -/
structure IntoPatch (r : Run S E L) {U : Set S} (p : Patch U H) where
  map : Domain r U → H
  causal : Monotone map
  initial : ∀ (x : U) (q : Domain r U), q.val = r.slice x → map q = p.initial x
  trace : ∀ t ∈ Icc 0 L, ∀ q : Domain r U, q.val = r.clock t → p.reading t (map q)

/- Optional common early collar, with local causal order, time to roof
   and optical clearance to the lateral edge. A causal segment from the
   collar to the future of the slice first meets the roof or the edge.
   This property concerns arbitrary events, not the receiver or a launch. -/
structure Collar (S C : Type*) [PartialOrder C] where
  mark : C → S
  time : C → ℝ
  depth : C → ℝ
  speed : ∀ x y, x ≤ y → depth x - depth y ≤ time y - time x

structure Chart (c : Collar S C) (r : Run S E L) where
  event : C → E
  causal : Monotone event
  roof : ∀ z, c.time z = 0 → event z = r.slice (c.mark z)
  exit : ∀ x q, c.time x ≤ 0 → event x ≤ q → (∃ k, r.slice k ≤ q) →
    ∃ z, x ≤ z ∧ event z ≤ q ∧ c.time z ≤ 0 ∧ (c.time z = 0 ∨ c.depth z = 0)

def Foot (c : Collar S C) (a : C) : Set S :=
  {x | ∃ z, a ≤ z ∧ c.time z = 0 ∧ c.mark z = x}

def Point (r : Run S E L) (a : E) : Set ℝ :=
  {t ∈ Icc 0 L | a ≤ r.clock t}

/- K is closed, possibly noncompact. Its hit set is empty in both windows
   or is the same closed final interval, starting strictly after zero.
   For early point launches with enough clearance we also derive both
   actual slice cuts and transfer to the point fronts. Foot is computed
   entirely in C, not by assuming any global cut inclusion. -/
theorem common_patch_front [T2Space S] (r : Run S E L) (s : Run S F L)
    (window : 0 ≤ L) (K : Set S) (closedK : IsClosed K) (u : S) (outside : u ∉ K)
    (calR : r.clock 0 = r.slice u) (calS : s.clock 0 = s.slice u)
    (p : Patch Kᶜ H) (er : IntoPatch r p) (es : IntoPatch s p) :
    Hits r K = Hits s K ∧
    ((Hits r K = ∅ ∧ Hits s K = ∅) ∨
      ∃ a : ℝ, 0 < a ∧ a ≤ L ∧ Hits r K = Icc a L ∧ Hits s K = Icc a L) ∧
    (∀ (c : Collar S C) (i : Chart c r) (j : Chart c s) (a : C),
      c.time a < 0 → -c.time a < c.depth a → Foot c a = K →
      {x | i.event a ≤ r.slice x} = K ∧ {x | j.event a ≤ s.slice x} = K ∧
      Point r (i.event a) = Hits r K ∧ Point s (j.event a) = Hits s K ∧
      Point r (i.event a) = Point s (j.event a)) := by
  sorry

end PatchFront
