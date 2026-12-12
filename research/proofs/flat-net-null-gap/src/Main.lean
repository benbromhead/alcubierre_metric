import Mathlib

noncomputable section
namespace FlatNet

abbrev Pos := ℝ × (Fin 3 → ℝ)
def P : Pos := (80, ![20,0,0])
def Q : Pos := (120, ![-20,0,0])
def diamond (c : Pos) (δ : ℝ) : Set Pos :=
  {p | |p.1 - c.1| + Real.sqrt ((p.2 0 - c.2 0)^2 + (p.2 1 - c.2 1)^2 + (p.2 2 - c.2 2)^2) < δ}

def interval (p q : Pos) : ℝ :=
  (q.1-p.1)^2 - ((q.2 0-p.2 0)^2 + (q.2 1-p.2 1)^2 + (q.2 2-p.2 2)^2)

def slab (a b : ℝ) : Set Pos := {p | a < p.1 ∧ p.1 < b}

def xy (c s : ℝ) (p : Pos) : Pos :=
  (p.1, ![c*p.2 0 + s*p.2 1, c*p.2 1 - s*p.2 0, p.2 2])

def xz (c s : ℝ) (p : Pos) : Pos :=
  (p.1, ![c*p.2 0 + s*p.2 2, p.2 1, c*p.2 2 - s*p.2 0])

def boost (k : ℝ) (p : Pos) : Pos :=
  ((k*(p.1-p.2 0) + (p.1+p.2 0)/k)/2,
    ![((p.1+p.2 0)/k - k*(p.1-p.2 0))/2, p.2 1, p.2 2])

inductive Move : (Pos → Pos) → Prop where
  | shift (d : Pos) : Move (fun x => x + d)
  | turnXY (c s : ℝ) (h : c^2+s^2=1) : Move (xy c s)
  | turnXZ (c s : ℝ) (h : c^2+s^2=1) : Move (xz c s)
  | longitudinal (k : ℝ) (h : 0 < k) : Move (boost k)

variable {R : Type*} [Mul R]

def Across (A : Set Pos → Set R) (U V : Set Pos) : Prop :=
  ∀ a ∈ A U, ∀ b ∈ A V, a*b = b*a

/-- A assigns sets of represented observables to opens. Additivity is required
only at the double-centralizer level. Covariance requires transport of commuting
algebras under the individual symmetry generators, not an invariant state. -/
structure Laws (A : Set Pos → Set R) : Prop where
  iso : ∀ U V : Set Pos, IsOpen U → IsOpen V → U ⊆ V → A U ⊆ A V
  localComm : ∀ U V : Set Pos, IsOpen U → IsOpen V →
    (∀ p ∈ U, ∀ q ∈ V, interval p q < 0) → Across A U V
  cov : ∀ g : Pos → Pos, Move g → ∀ U V : Set Pos, IsOpen U → IsOpen V →
    Across A U V → Across A (g ⁻¹' U) (g ⁻¹' V)
  add : ∀ (U : Set Pos) (F : Set (Set Pos)), IsOpen U →
    (∀ V ∈ F, IsOpen V) → U ⊆ ⋃₀ F →
    A U ⊆ Set.centralizer (Set.centralizer (⋃ V ∈ F, A V))
  slice : ∀ a b : ℝ, a < b → A (slab a b) = A Set.univ

/-- For each point y of an infinite Cauchy slab, a single open neighborhood of
it works for a finite open cover of the compact ball about x. Balls use the
product sup metric, while diamonds and the Minkowski interval use Euclidean
spatial lengths. -/
def Patches (A : Set Pos → Set R) (δ : ℝ) (x y : Pos) : Prop :=
  ∃ (F : Set (Set Pos)) (V : Set Pos), F.Finite ∧ IsOpen V ∧ y ∈ V ∧
    Metric.closedBall x (δ/8) ⊆ ⋃₀ F ∧ ∀ U ∈ F, IsOpen U ∧ Across A U V

def Near (A : Set Pos → Set R) (p q : Pos) : Prop :=
  ∃ U V : Set Pos, IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Across A U V

private lemma move_cont {g : Pos → Pos} (m : Move g) : Continuous g := by
  cases m with
  | shift => fun_prop
  | turnXY =>
    unfold xy
    apply Continuous.prodMk
    · fun_prop
    · apply continuous_pi
      intro i
      fin_cases i <;> simp <;> fun_prop
  | turnXZ =>
    unfold xz
    apply Continuous.prodMk
    · fun_prop
    · apply continuous_pi
      intro i
      fin_cases i <;> simp <;> fun_prop
  | longitudinal =>
    unfold boost
    apply Continuous.prodMk
    · fun_prop
    · apply continuous_pi
      intro i
      fin_cases i <;> simp <;> fun_prop

variable {A : Set Pos → Set R}

private lemma pull (L : Laws A) {p q : Pos} {g : Pos → Pos} (m : Move g)
    (h : Near A (g p) (g q)) : Near A p q := by
  obtain ⟨U,V,hU,hV,hp,hq,hc⟩ := h
  exact ⟨_,_,hU.preimage (move_cont m), hV.preimage (move_cont m),
    hp,hq,L.cov g m U V hU hV hc⟩

private lemma spacelike (L : Laws A) (p q : Pos) (h : interval p q < 0) :
    Near A p q := by
  have ho : IsOpen {z : Pos × Pos | interval z.1 z.2 < 0} := by
    apply isOpen_lt _ continuous_const
    unfold interval
    fun_prop
  obtain ⟨U,hU,V,hV,hsub⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds (x := (p,q)) h)
  obtain ⟨U',hu,huo,hp⟩ := mem_nhds_iff.mp hU
  obtain ⟨V',hv,hvo,hq⟩ := mem_nhds_iff.mp hV
  exact ⟨U',V',huo,hvo,hp,hq,L.localComm _ _ huo hvo
    (fun a ha b hb => hsub (a := (a,b)) ⟨hu ha,hv hb⟩)⟩

private lemma turn (x y : ℝ) : ∃ c s r : ℝ, c^2+s^2=1 ∧
    c*x+s*y=r ∧ c*y-s*x=0 ∧ 0 ≤ r ∧ r^2=x^2+y^2 := by
  let r := Real.sqrt (x^2+y^2)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have he : r^2 = x^2+y^2 := Real.sq_sqrt (by positivity)
  rcases hr.eq_or_lt with hz | hp
  · have hx : x = 0 := by nlinarith [sq_nonneg y]
    have hy : y = 0 := by nlinarith [sq_nonneg x]
    exact ⟨1,0,0,by norm_num [hx,hy]⟩
  · refine ⟨x/r,y/r,r,?_,?_,?_,hr,he⟩
    · field_simp
      nlinarith
    · field_simp
      nlinarith
    · ring

private lemma diamond_open (c : Pos) (δ : ℝ) : IsOpen (diamond c δ) := by
  apply isOpen_lt _ continuous_const
  fun_prop

private lemma axial (L : Laws A) {δ : ℝ} (hδ : δ ∈ Set.Ioc (0 : ℝ) 1)
    (gap : Across A (diamond P δ) (diamond Q δ))
    (t r : ℝ) (ht : 0 < t) (hd : t < δ) (hr : 0 ≤ r) (he : r^2 ≤ t^2) :
    Near A 0 (t, ![-r,0,0]) := by
  let k := 80/(t+r)
  let w := (t^2-r^2)/160
  have hk : 0 < k := by unfold k; positivity
  have hw : 0 ≤ w := by unfold w; linarith
  have hw' : w+w < δ := by
    unfold w
    nlinarith [hδ.2, sq_nonneg r, mul_le_mul_of_nonneg_left (hd.le.trans hδ.2) ht.le]
  have h1 : k*(t+r) = 80 := div_mul_cancel₀ _ (by positivity)
  have h2 : (t-r)/k = 2*w := by
    unfold k w
    rw [div_div_eq_mul_div]
    ring
  apply pull L (Move.longitudinal k hk)
  apply pull L (Move.shift P)
  have z : boost k 0 + P = P := by
    ext i <;> try fin_cases i
    all_goals simp [boost]
  have e : boost k (t, ![-r,0,0]) + P = (120+w, ![-20+w,0,0]) := by
    ext i <;> try fin_cases i
    all_goals simp [boost, P, h1, ← sub_eq_add_neg, h2]
    all_goals linarith
  rw [z,e]
  refine ⟨_,_,diamond_open P δ,diamond_open Q δ,?_,?_,gap⟩
  · simpa [diamond] using hδ.1
  · simpa [diamond, Q, Real.sqrt_sq_eq_abs, abs_of_nonneg hw] using hw'

/-- Step 1: local neighborhoods from explicit rigid motions and boosts.
No cover or slab argument is used here. -/
lemma propagate (L : Laws A) {δ : ℝ} (hδ : δ ∈ Set.Ioc (0 : ℝ) 1)
    (gap : Across A (diamond P δ) (diamond Q δ)) (p q : Pos)
    (ht : p.1 < q.1) (hd : q.1-p.1 < δ) : Near A p q := by
  by_cases h : interval p q < 0
  · exact spacelike L p q h
  let t := q.1 - p.1
  let x := q.2 0 - p.2 0
  let y := q.2 1 - p.2 1
  let z := q.2 2 - p.2 2
  obtain ⟨c,s,u,hu,ha,hb,_,hu2⟩ := turn x y
  obtain ⟨d,f,r,hr,hc,hd',hr0,hr2⟩ := turn u z
  have le : r^2 ≤ t^2 := by
    change ¬ t^2 - (x^2+y^2+z^2) < 0 at h
    linarith
  apply pull L (Move.shift (-p))
  have e : q + -p = (t, ![x,y,z]) := by
    ext i <;> try fin_cases i
    all_goals simp [t,x,y,z,sub_eq_add_neg]
  rw [add_neg_cancel,e]
  apply pull L (Move.turnXY c s hu)
  have e₁ : xy c s (t, ![x,y,z]) = (t, ![u,0,z]) := by simp [xy,ha,hb]
  have z₁ : xy c s 0 = 0 := by
    ext i <;> try fin_cases i
    all_goals simp [xy]
  rw [e₁,z₁]
  apply pull L (Move.turnXZ (-d) (-f) (by simpa using hr))
  have e₂ : xz (-d) (-f) (t, ![u,0,z]) = (t, ![-r,0,0]) := by
    ext i <;> try fin_cases i
    all_goals simp [xz]
    all_goals linarith
  have z₂ : xz (-d) (-f) 0 = 0 := by
    ext i <;> try fin_cases i
    all_goals simp [xz]
  rw [e₂,z₂]
  exact axial L hδ gap t r (sub_pos.mpr ht) hd hr0 le

/-- Step 2: compactness is used only on the closed ball, never on a slab. -/
lemma localize (L : Laws A) {δ : ℝ} (hδ : 0 < δ)
    (step : ∀ p q : Pos, p.1 < q.1 → q.1 - p.1 < δ → Near A p q)
    (x y : Pos) (hy : y ∈ slab (x.1+δ/2) (x.1+3*δ/4)) : Patches A δ x y := by
  let D : Set (Set Pos × Set Pos) :=
    {i | IsOpen i.1 ∧ IsOpen i.2 ∧ y ∈ i.2 ∧ Across A i.1 i.2}
  have cover : Metric.closedBall x (δ/8) ⊆ ⋃ i ∈ D, i.1 := by
    intro p hp
    rw [Metric.mem_closedBall, Prod.dist_eq, max_le_iff, Real.dist_eq] at hp
    obtain ⟨lo,hi⟩ := abs_le.mp hp.1
    obtain ⟨U,V,hU,hV,hu,hv,h⟩ := step p y (by linarith [hy.1]) (by linarith [hy.2])
    exact Set.mem_iUnion₂.mpr ⟨(U,V),⟨hU,hV,hv,h⟩,hu⟩
  obtain ⟨B,hB,hfin,hcov⟩ := (isCompact_closedBall x (δ/8)).elim_finite_subcover_image
    (b := D) (c := Prod.fst) (fun i hi => hi.1) cover
  let V := ⋂ i ∈ B, i.2
  have hv : IsOpen V := hfin.isOpen_biInter (fun i hi => (hB hi).2.1)
  refine ⟨Prod.fst '' B,V,hfin.image _,hv,Set.mem_iInter₂.mpr
    (fun i hi => (hB hi).2.2.1),?_,?_⟩
  · rw [Set.sUnion_image]
    exact hcov
  · rintro _ ⟨i,hi,rfl⟩
    have hi' := hB hi
    have sub : V ⊆ i.2 := fun _ hp => Set.mem_iInter₂.mp hp i hi
    exact ⟨hi'.1,fun a ha b hb => hi'.2.2.2 a ha b (L.iso _ _ hv hi'.2.1 sub hb)⟩

private lemma covered (L : Laws A) {U W : Set Pos} {F : Set (Set Pos)}
    (o : IsOpen U) (sub : U ⊆ ⋃₀ F)
    (parts : ∀ V ∈ F, IsOpen V ∧ Across A V W) : Across A U W := by
  intro a ha b hb
  apply Eq.symm
  apply L.add U F o (fun V hv => (parts V hv).1) sub ha b
  intro c hc
  obtain ⟨V,hV,hc'⟩ := Set.mem_iUnion₂.mp hc
  exact (parts V hV).2 c hc' b hb

private lemma swap {U V : Set Pos} (h : Across A U V) : Across A V U :=
  fun b hb a ha => (h a ha b hb).symm

/-- Step 3: first use the finite cover, then the unrestricted neighborhood cover. -/
lemma coverSlab (L : Laws A) {δ : ℝ} (x : Pos)
    (step : ∀ y ∈ slab (x.1+δ/2) (x.1+3*δ/4), Patches A δ x y) :
    Across A (Metric.ball x (δ/8)) (slab (x.1+δ/2) (x.1+3*δ/4)) := by
  let F := {V : Set Pos | IsOpen V ∧ Across A V (Metric.ball x (δ/8))}
  apply swap
  apply covered L (F := F) _ _ (fun _ h => h)
  · exact continuous_fst.isOpen_preimage _ isOpen_Ioo
  · intro y hy
    obtain ⟨G,V,_,hV,hv,hsub,hparts⟩ := step y hy
    exact Set.mem_sUnion.mpr ⟨V,⟨hV,swap (covered L Metric.isOpen_ball
      (Metric.ball_subset_closedBall.trans hsub) hparts)⟩,hv⟩

/-- A represented gap near one nonzero null pair forces abelianity. Prove
propagation to arbitrary ordered short-time pairs, compact localization,
commutation with a whole translated slab, and the final algebra conclusion.
No point field, spectrum or Reeh-Schlieder assumption. External: that the
chosen physical net obeys Laws; any inference of the initial gap from curved
locality, time-slice identifications and identity of the represented evolution. -/
theorem central (A : Set Pos → Set R) (L : Laws A) (δ : ℝ) (hδ : δ ∈ Set.Ioc (0 : ℝ) 1)
    (gap : Across A (diamond P δ) (diamond Q δ)) :
    (∀ p q : Pos, p.1 < q.1 → q.1 - p.1 < δ →
      ∃ U V : Set Pos, IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Across A U V) ∧
    (∀ x : Pos, ∀ y ∈ slab (x.1+δ/2) (x.1+3*δ/4), Patches A δ x y) ∧
    (∀ x : Pos, Across A (Metric.ball x (δ/8)) (slab (x.1+δ/2) (x.1+3*δ/4))) ∧
    Across A Set.univ Set.univ := by
  have first := propagate L hδ gap
  have second := localize L hδ.1 first
  have third := fun x => coverSlab L x (second x)
  refine ⟨first,second,third,?_⟩
  apply covered L (F := Set.range (fun x : Pos => Metric.ball x (δ/8))) isOpen_univ
  · intro x _
    exact Set.mem_sUnion.mpr ⟨_,⟨x,rfl⟩,Metric.mem_ball_self (by linarith [hδ.1])⟩
  · rintro _ ⟨x,rfl⟩
    have h := third x
    unfold Across at h
    rw [L.slice (x.1+δ/2) (x.1+3*δ/4) (by linarith [hδ.1])] at h
    exact ⟨Metric.isOpen_ball,h⟩

end FlatNet
end
