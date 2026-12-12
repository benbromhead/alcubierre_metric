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
private theorem domain_test (r : Run E S A) (K : Set S) (q : E) (hq : 0 ≤ r.time q) :
    q ∈ Domain r Kᶜ ↔ ¬ ∃ v ∈ K, r.slice v ≤ q := by
  constructor
  · intro hd ⟨v,hv,hvq⟩
    obtain ⟨c,hc,hm,ht,hs,he⟩ := r.completeThrough _ _ hvq
    rw [r.sliceZero] at hs
    obtain ⟨s,hsk,hs0⟩ := hd.2 c hc hm ht he
    exact hsk (r.sliceInj (hs0.trans hs) ▸ hv)
  · intro hn
    refine ⟨hq, ?_⟩
    intro c hc hm ht he
    obtain ⟨v,hv⟩ := r.zeroCovered _ (ht 0)
    refine ⟨v, ?_, hv⟩
    intro hvK
    apply hn
    exact ⟨v,hvK, hv.trans_le ((hm hq).trans_eq he)⟩

private theorem at_zero (r : Run E S A) (u : S) (K : Set S) (hu : u ∉ K) :
    r.slice u ∈ Domain r Kᶜ := by
  apply (domain_test r K _ (by simp [r.sliceZero])).2
  rintro ⟨v,hv,hvu⟩
  have eq : r.slice v = r.slice u := by
    by_contra h
    have := r.timeStrict (lt_of_le_of_ne hvu h)
    simpa [r.sliceZero] using this
  exact hu (r.sliceInj eq ▸ hv)

private theorem carry (r : Run E S A) (s : Run F S A) (K : Set S) (u : S)
    (hu : u ∉ K) (cr : r.receiver 0 = r.slice u) (cs : s.receiver 0 = s.slice u)
    (m : DevelopmentMatch r s Kᶜ) (t : ℝ) (ht : 0 ≤ t)
    (h : r.receiver t ∈ Domain r Kᶜ) : s.receiver t ∈ Domain s Kᶜ := by
  let x : Domain r Kᶜ := ⟨r.receiver t,h⟩
  let z : Domain r Kᶜ := ⟨r.slice u,at_zero r u K hu⟩
  have mz : (m.map z).val = s.receiver 0 := (m.extendsSlice u hu z rfl).trans cs.symm
  have xz : z ≤ x := by change r.slice u ≤ r.receiver t; rw [← cr]; exact r.receiverStrict.monotone ht
  obtain ⟨b,hb⟩ := (m.trace x).mp ⟨t,rfl⟩
  have h0b : 0 ≤ b := s.receiverStrict.le_iff_le.mp (mz ▸ hb ▸ m.map.monotone xz)
  have hl := m.length z x xz ⟨0,cr⟩ ⟨t,rfl⟩
  change s.lengthOnReceiver (m.map z).val (m.map x).val = r.lengthOnReceiver (r.slice u) (r.receiver t) at hl
  rw [mz, ← hb, ← cr, r.properParam _ _ ht,s.properParam _ _ h0b] at hl
  have eq : b = t := by simpa using hl
  exact eq ▸ hb.symm ▸ (m.map x).property

private def invertMatch (r : Run E S A) (s : Run F S A) (U : Set S)
    (m : DevelopmentMatch r s U) : DevelopmentMatch s r U where
  map := m.map.symm
  extendsSlice := by
    intro u hu y hy
    have h : r.slice u ∈ Domain r U := by
      refine ⟨by simp [r.sliceZero], ?_⟩
      intro c _ _ _ he
      exact ⟨u,hu,by simpa [r.sliceZero] using he.symm⟩
    let z : Domain r U := ⟨r.slice u,h⟩
    have eq : m.map z = y := Subtype.ext ((m.extendsSlice u hu z rfl).trans hy.symm)
    have hz : m.map.symm y = z := by rw [← eq]; simp
    exact congrArg Subtype.val hz
  trace := by intro x; simpa using (m.trace (m.map.symm x)).symm
  length := by
    intro x y h hx hy
    have h₁ := (m.trace (m.map.symm x)).mpr (by simpa using hx)
    have h₂ := (m.trace (m.map.symm y)).mpr (by simpa using hy)
    simpa using (m.length _ _ (m.map.symm.monotone h) h₁ h₂).symm

private theorem patch_positive (r : Run E S A) (u : S) (K : Set S) (hu : u ∉ K)
    (cr : r.receiver 0 = r.slice u) (t : ℝ) (h : FromPatch r K t) : 0 < t := by
  by_contra! ht
  obtain ⟨v,hv,hvle⟩ := h
  have hd := (domain_test r K _ (by simp [r.sliceZero])).mp (at_zero r u K hu)
  exact hd ⟨v,hv,hvle.trans ((r.receiverStrict.monotone ht).trans_eq cr)⟩

private theorem point_patch (r : Run E S A) (u : S) (K : Set S) (hu : u ∉ K)
    (cr : r.receiver 0 = r.slice u) (cut : Cut r ⊆ K) (t : ℝ) (h : t ∈ Arrivals r) : FromPatch r K t := by
  have ht : 0 < t := by
    by_contra! hn
    exact hu (cut (h.trans ((r.receiverStrict.monotone hn).trans_eq cr)))
  obtain ⟨c,hc,hm,htc,hl,hq⟩ := r.completeThrough _ _ h
  obtain ⟨v,hv⟩ := r.zeroCovered _ (htc 0)
  have hqt : 0 ≤ r.time (r.receiver t) := by
    have hh := r.timeStrict.monotone (r.receiverStrict.monotone ht.le)
    simpa [cr, r.sliceZero] using hh
  exact ⟨v,cut (hl.symm.trans_le ((hm r.launchBefore.le).trans_eq hv.symm)),hv.trans_le ((hm hqt).trans_eq hq)⟩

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
  classical
  obtain ⟨m⟩ := locality Kᶜ finiteFootprint.isClosed.isOpen_compl sameData
  have eqP : ∀ t, FromPatch r K t ↔ FromPatch s K t := by
    intro t
    by_cases ht : 0 ≤ t
    · have htr : 0 ≤ r.time (r.receiver t) := by
        simpa [cal₀,r.sliceZero] using r.timeStrict.monotone (r.receiverStrict.monotone ht)
      have hts : 0 ≤ s.time (s.receiver t) := by
        simpa [cal₁,s.sliceZero] using s.timeStrict.monotone (s.receiverStrict.monotone ht)
      have e : r.receiver t ∈ Domain r Kᶜ ↔ s.receiver t ∈ Domain s Kᶜ :=
        ⟨carry r s K u outside cal₀ cal₁ m t ht,carry s r K u outside cal₁ cal₀ (invertMatch _ _ _ m) t ht⟩
      exact not_iff_not.mp ((domain_test r K _ htr).symm.trans (e.trans (domain_test s K _ hts)))
    · exact ⟨fun h => (ht (patch_positive r u K outside cal₀ t h).le).elim,
             fun h => (ht (patch_positive s u K outside cal₁ t h).le).elim⟩
  have back : ∀ {E' : Type _} [PartialOrder E'] [TopologicalSpace E'] (w : Run E' S A), K ⊆ Cut w →
      ∀ t, FromPatch w K t → t ∈ Arrivals w := by
    intro E' _ _ w hk t ⟨v,hv,hq⟩
    exact (hk hv).trans hq
  have sub : Arrivals s ⊆ Arrivals r := fun t h => back r baselineCut.ge t ((eqP t).mpr (point_patch s u K outside cal₁ deviceCut t h))
  refine ⟨eqP,sub,fun h => Set.Subset.antisymm sub (fun t ht => ?_), ?_⟩
  · obtain ⟨v,hv,hq⟩ := (eqP t).mp (point_patch r u K outside cal₀ baselineCut.le t ht)
    exact (h hv).trans hq
  · intro hs
    have closedA {E' : Type _} [PartialOrder E'] [TopologicalSpace E'] (w : Run E' S A) : IsClosed (Arrivals w) :=
      w.causalClosed.preimage (continuous_const.prodMk w.receiverContinuous)
    have pr : ∀ t ∈ Arrivals r, 0 < t := fun t ht => patch_positive r u K outside cal₀ t (point_patch r u K outside cal₀ baselineCut.le t ht)
    have hr := (closedA r).isLeast_csInf (hs.mono sub) ⟨0,fun t ht => (pr t ht).le⟩
    have hc : IsClosed (Arrivals s) := s.causalClosed.preimage (continuous_const.prodMk s.receiverContinuous)
    have he := hc.isLeast_csInf hs ⟨0,fun t ht => (pr t (sub ht)).le⟩
    exact ⟨_,_,hr,he,pr _ hr.1,hr.2 (sub he.1)⟩

end LaunchLocal
