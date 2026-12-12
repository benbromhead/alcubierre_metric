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

private theorem compact_hits (r : Run S E L) (window : 0 ≤ L) {K : Set S} (hk : IsClosed K) :
    IsCompact (Hits r K) := by
  let W := {z : ↥(Icc (0 : ℝ) L) × S | r.slice z.2 ≤ r.clock z.1}
  have hc : Continuous (fun t : ↥(Icc (0 : ℝ) L) => r.clock t) :=
    continuousOn_iff_continuous_domRestrict.mp r.clockCont
  have hw : IsClosed W :=
    r.closedCausal.preimage ((r.sliceCont.comp continuous_snd).prodMk (hc.comp continuous_fst))
  let P := {x | r.slice x ≤ r.clock L} ∩ K
  have hp : IsCompact P := (r.compactPast _).inter_right hk
  have hd := ((isCompact_univ.prod hp).inter_right hw).image
    (continuous_subtype_val.comp continuous_fst)
  convert hd using 1
  ext t
  constructor
  · rintro ⟨ht,x,hx,h⟩
    have hL : L ∈ Icc (0 : ℝ) L := ⟨window,le_rfl⟩
    exact ⟨(⟨t,ht⟩,x),⟨⟨mem_univ _,h.trans (r.future ht hL ht.2),hx⟩,h⟩,rfl⟩
  · rintro ⟨⟨t,x⟩,⟨⟨_,_,hx⟩,h⟩,rfl⟩
    exact ⟨t.property,x,hx,h⟩

private theorem clock_domain (r : Run S E L) {K : Set S} {u : S}
    (cal : r.clock 0 = r.slice u) {t : ℝ} (ht : t ∈ Icc 0 L)
    (miss : t ∉ Hits r K) : r.clock t ∈ Domain r Kᶜ := by
  refine ⟨⟨u,?_⟩, fun x h hk => miss ⟨ht,x,hk,h⟩⟩
  rw [← cal]
  exact r.future ⟨le_rfl, ht.1.trans ht.2⟩ ht ht.1

private theorem positive_hit (r : Run S E L) {K : Set S} {u : S}
    (outside : u ∉ K) (cal : r.clock 0 = r.slice u)
    {a : ℝ} (hit : a ∈ Hits r K) : 0 < a := by
  refine lt_of_le_of_ne hit.1.1 ?_
  rintro rfl
  obtain ⟨_,x,hx,h⟩ := hit
  rw [cal] at h
  exact outside (r.acausal x u h ▸ hx)

private theorem earlier (r : Run S E L) {a : ℝ} (ha : 0 < a) (haL : a ≤ L)
    {y : S} (hy : r.clock a ∈ interior (Ici (r.slice y))) :
    ∃ b ∈ Ioo 0 a, r.slice y ≤ r.clock b := by
  have cc : ContinuousOn r.clock (closure (Ioo 0 a)) := by
    rw [closure_Ioo ha.ne]
    exact r.clockCont.mono (Icc_subset_Icc le_rfl haL)
  have hm : r.clock a ∈ closure (r.clock '' Ioo 0 a) :=
    cc.image_closure ⟨a, by rw [closure_Ioo ha.ne]; exact ⟨ha.le,le_rfl⟩,rfl⟩
  obtain ⟨_,hi,b,hb,rfl⟩ := mem_closure_iff.mp hm _ isOpen_interior hy
  exact ⟨b,hb,interior_subset hi⟩

private theorem transfer [T2Space S] (r : Run S E L) (s : Run S F L)
    (window : 0 ≤ L) {K : Set S} (closedK : IsClosed K) {u : S} (outside : u ∉ K)
    (calR : r.clock 0 = r.slice u) (calS : s.clock 0 = s.slice u)
    (p : Patch Kᶜ H) (er : IntoPatch r p) (es : IntoPatch s p) :
    Hits r K ⊆ Hits s K := by
  intro t ht
  by_contra miss
  obtain ⟨a,ha⟩ := (compact_hits r window closedK).exists_isLeast ⟨t,ht⟩
  have hat := ha.2 ht
  have ha0 := positive_hit r outside calR ha.1
  have haL := ha.1.1.2
  let tip : Domain s Kᶜ := ⟨s.clock t,clock_domain s calS ht.1 miss⟩
  let past := {x : ↥(Kᶜ) | p.initial x ≤ es.map tip}
  have closed : IsClosed (Subtype.val '' past) :=
    ((p.compactPast _).image continuous_subtype_val).isClosed
  have safe : {y | r.clock a ∈ interior (Ici (r.slice y))} ⊆ Subtype.val '' past := by
    intro y hy
    obtain ⟨b,hb,reach⟩ := earlier r ha0 haL hy
    have bt := hb.2.le.trans hat
    have wb : b ∈ Icc 0 L := ⟨hb.1.le,bt.trans ht.1.2⟩
    have mr : b ∉ Hits r K := fun h => (not_le.mpr hb.2) (ha.2 h)
    have ms : b ∉ Hits s K := by
      rintro ⟨_,z,hz,h⟩
      exact miss ⟨ht.1,z,hz,h.trans (s.future wb ht.1 bt)⟩
    let qr : Domain r Kᶜ := ⟨r.clock b,clock_domain r calR wb mr⟩
    let qs : Domain s Kᶜ := ⟨s.clock b,clock_domain s calS wb ms⟩
    let x : ↥(Kᶜ) := ⟨y,qr.property.2 y reach⟩
    let src : Domain r Kᶜ := ⟨r.slice y,⟨y,le_rfl⟩,
      fun z hz => qr.property.2 z (hz.trans reach)⟩
    refine ⟨x,?_,rfl⟩
    change p.initial x ≤ es.map tip
    calc
      p.initial x = er.map src := (er.initial x src rfl).symm
      _ ≤ er.map qr := er.causal (show src ≤ qr from reach)
      _ = es.map qs := p.unique b _ _ (er.trace b wb qr rfl) (es.trace b wb qs rfl)
      _ ≤ es.map tip := es.causal (show qs ≤ tip from s.future wb ht.1 bt)
  obtain ⟨wa,k,hk,hit⟩ := ha.1
  have ne : r.slice k ≠ r.clock a := by
    intro e
    have h := r.future (show (0:ℝ) ∈ Icc 0 L from ⟨le_rfl,ha0.le.trans haL⟩) wa ha0.le
    rw [calR,← e] at h
    exact outside ((r.acausal u k h).symm ▸ hk)
  obtain ⟨x,_,hx⟩ := closure_minimal safe closed (r.push k _ hit ne)
  exact x.property (hx.symm ▸ hk)

private theorem collar_transfer (r : Run S E L) (c : Collar S C) (i : Chart c r)
    {u : S} (cal : r.clock 0 = r.slice u) {a : C}
    (time : c.time a < 0) (deep : -c.time a < c.depth a) :
    {x | i.event a ≤ r.slice x} = Foot c a ∧
    Point r (i.event a) = Hits r (Foot c a) := by
  have cross : ∀ q, (∃ k, r.slice k ≤ q) →
      (i.event a ≤ q ↔ ∃ x ∈ Foot c a, r.slice x ≤ q) := by
    intro q hq
    constructor
    · intro h
      obtain ⟨z,haz,hz,ht,exit⟩ := i.exit a q time.le h hq
      have roof : c.time z = 0 := exit.resolve_right (by
        intro side
        linarith [c.speed a z haz])
      rw [i.roof z roof] at hz
      exact ⟨c.mark z,⟨z,haz,roof,rfl⟩,hz⟩
    · rintro ⟨_,⟨z,haz,ht,rfl⟩,hz⟩
      rw [← i.roof z ht] at hz
      exact (i.causal haz).trans hz
  constructor
  · ext x
    change i.event a ≤ r.slice x ↔ _
    rw [cross _ ⟨x,le_rfl⟩]
    exact ⟨fun ⟨y,hy,h⟩ => r.acausal y x h ▸ hy,fun h => ⟨x,h,le_rfl⟩⟩
  · ext t
    refine and_congr_right fun ht => cross _ ⟨u,?_⟩
    rw [← cal]
    exact r.future ⟨le_rfl,ht.1.trans ht.2⟩ ht ht.1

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
  have same := Subset.antisymm (transfer r s window closedK outside calR calS p er es)
    (transfer s r window closedK outside calS calR p es er)
  refine ⟨same,?_,?_⟩
  · rw [← same]
    rcases (Hits r K).eq_empty_or_nonempty with empty | ne
    · exact Or.inl ⟨empty,empty⟩
    obtain ⟨a,ha⟩ := (compact_hits r window closedK).exists_isLeast ne
    have pos := positive_hit r outside calR ha.1
    have interval : Hits r K = Icc a L := by
      ext t
      constructor
      · exact fun h => ⟨ha.2 h,h.1.2⟩
      · rintro ⟨hat,htL⟩
        obtain ⟨wa,x,hx,h⟩ := ha.1
        have wt : t ∈ Icc 0 L := ⟨pos.le.trans hat,htL⟩
        exact ⟨wt,x,hx,h.trans (r.future wa wt hat)⟩
    exact Or.inr ⟨a,pos,ha.1.1.2,interval,interval⟩
  · intro c i j a ht hd foot
    have hr := collar_transfer r c i calR ht hd
    have hs := collar_transfer s c j calS ht hd
    rw [foot] at hr hs
    exact ⟨hr.1,hs.1,hr.2,hs.2,hr.2.trans (same.trans hs.2.symm)⟩

end PatchFront
