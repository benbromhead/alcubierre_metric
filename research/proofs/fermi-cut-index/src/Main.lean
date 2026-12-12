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


def l : V := ![0,0,0,1]
def liftV (i : Fin 2) (r : ℝ) : V := ![if i=0 then 1 else 0, if i=1 then 1 else 0, r, 0]
def tilt (E : T) (i : Fin 2) : ℝ := (E * rotation E) 2 i
lemma EndCut.rot (A : EndCut) : rotation A.frame * (rotation A.frame)ᵀ = 1 := by
  rw [← A.orth]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [rotation, η, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, A.tang]
lemma EndCut.lift (A : EndCut) (i : Fin 2) :
    (fun j => (A.frame * rotation A.frame) j i) = liftV i (tilt A.frame i) := by
  have ho := mul_eq_one_comm.mp A.rot
  ext j
  fin_cases j
  · simpa [rotation, Matrix.mul_apply, Fin.sum_univ_two, liftV, Matrix.one_apply, eq_comm] using congrFun (congrFun ho 0) i
  · simpa [rotation, Matrix.mul_apply, Fin.sum_univ_two, liftV, Matrix.one_apply, eq_comm] using congrFun (congrFun ho 1) i
  · rfl
  · simp [liftV, Matrix.mul_apply, A.tang]
lemma EndCut.tr (A : EndCut) : A.form 0 0 + A.form 1 1 = A.shape.trace := by
  rw [← trace_fin_two, EndCut.form, trace_mul_cycle, A.rot, one_mul]
lemma contract (H : M) (hr : ∀ j, H 2 j = 0) (hc : ∀ i, H i 2 = 0) (i : Fin 2) (r : ℝ) :
    quad H (liftV i r) = H (Fin.castLE (by decide : 2 ≤ 4) i) (Fin.castLE (by decide : 2 ≤ 4) i) := by
  fin_cases i <;> simp [quad, liftV, dotProduct, mulVec, Fin.sum_univ_four, hr, hc]
lemma ric (H : M) (hr : ∀ j, H 2 j = 0) (hc : ∀ i, H i 2 = 0) :
    (η * H).trace = H 0 0 + H 1 1 := by
  simp [η, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four, hr, hc]
def vel (s b : ℝ) (D : V) := (1+s*b) • k + s^2 • D
def res (s b : ℝ) (D : V) (L : M) :=
  -2*(1+s*b)*D 3 + s^2*quad η D + quad L (vel s b D)
lemma splitQ (s b : ℝ) (D : V) (L : M) :
    quad (η + s^2 • L) (vel s b D) = s^2 * res s b D L := by
  have hk : k ⬝ᵥ (η *ᵥ k) = 0 := by simp [k, η, dotProduct, mulVec, Fin.sum_univ_four]
  have ha : k ⬝ᵥ (η *ᵥ D) = -D 3 := by simp [k, η, dotProduct, mulVec, Fin.sum_univ_four]
  have hb : D ⬝ᵥ (η *ᵥ k) = -D 3 := by simp [k, η, dotProduct, mulVec, Fin.sum_univ_four]
  simp only [quad, res, vel, add_mulVec, smul_mulVec, mulVec_add, mulVec_smul, add_dotProduct,
    dotProduct_add, smul_dotProduct, dotProduct_smul, smul_eq_mul, hk, ha, hb]
  ring

lemma flatten (q : ℝ → ℝ) (h : Continuous q) : ∃ w d : ℝ → ℝ,
    Continuous w ∧ Continuous d ∧ w 0 = 0 ∧ w 1 = 0 ∧ (∀ t, HasDerivAt w (d t) t) ∧
    ∀ t, 2 * d t = (∫ x in (0:ℝ)..1, q x) - q t := by
  let P := fun t => ∫ x in (0:ℝ)..t, q x
  have hp : ∀ t, HasDerivAt P (q t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable 0 t)
      (h.stronglyMeasurableAtFilter _ _) h.continuousAt
  have hpc : Continuous P := continuous_iff_continuousAt.mpr fun t => (hp t).continuousAt
  refine ⟨fun t => (t * P 1 - P t)/2, fun t => (P 1 - q t)/2, by fun_prop, by fun_prop,
    by simp [P], by simp, ?_, ?_⟩
  · intro t
    simpa using ((((hasDerivAt_id' t).mul_const (P 1)).sub (hp t)).div_const 2)
  · intro t; dsimp [P]; ring
def screen (U : Tube) (i : Fin 2) (t : ℝ) :=
  U.H t (Fin.castLE (by decide : 2 ≤ 4) i) (Fin.castLE (by decide : 2 ≤ 4) i)
lemma screen_cont (U : Tube) (i : Fin 2) : Continuous (screen U i) :=
  U.Hcont.matrix_elem _ _

lemma perScreen (U : Tube) (A B : EndCut) (ha : Fits A 0) (hb : Fits B 1)
    (hsep : Separated U A B) (i : Fin 2) :
    (∫ x in (0:ℝ)..1, screen U i x) ≤ A.form i i - B.form i i := by
  obtain ⟨D,hd,da,dA⟩ := ha i
  obtain ⟨E,he,eb,eB⟩ := hb i
  simp only [A.lift i] at dA
  simp only [B.lift i] at eB
  obtain ⟨w,d,hw,hdc,w0,w1,hwder,hval⟩ := flatten _ (screen_cont U i)
  let r := tilt A.frame i
  let b := tilt B.frame i - r
  let C := fun p : ℝ × ℝ => D p.1 + p.2 • (E p.1 - D p.1) + w p.2 • l
  let W := fun p : ℝ × ℝ => liftV i r + p.2 • (b • k) + p.1 • C p
  let X := fun p : ℝ × ℝ => p.2 • k + p.1 • W p
  let Z := fun p : ℝ × ℝ => (E p.1 - D p.1) + d p.2 • l
  let L := fun p : ℝ × ℝ => U.L (p.2,p.1,W p)
  let F := fun p : ℝ × ℝ => res p.1 b (Z p) (L p)
  have hc : Continuous C := by unfold C; fun_prop
  have hW : Continuous W := by unfold W; fun_prop
  have hX : Continuous X := by unfold X; fun_prop
  have hZ : Continuous Z := by unfold Z; fun_prop
  have hL : Continuous L := U.good.comp (by fun_prop)
  have hF : Continuous F := by
    have hv : Continuous (fun p : ℝ × ℝ => vel p.1 b (Z p)) := by unfold vel; fun_prop
    have lq := hv.dotProduct (hL.matrix_mulVec hv)
    have eq := hZ.dotProduct ((continuous_const (y := η)).matrix_mulVec hZ)
    unfold F res quad; fun_prop
  by_contra! bad
  have hneg : ∀ t ∈ I, F (0,t) < 0 := by
    intro t ht
    have hh : W (0,t) = liftV i (r+t*b) := by
      ext j; fin_cases j <;> simp [W, liftV, k]
    have hz := U.tidal t ht (W (0,t))
    rw [hh, contract _ (U.row t ht) (U.col t ht)] at hz
    have hL0 : L (0,t) 2 2 = -screen U i t := by simp only [L, hh]; exact hz
    have hq : quad (L (0,t)) k = -screen U i t := by
      simp [quad, k, dotProduct, mulVec, Fin.sum_univ_four, hL0]
    simp only [F, res, vel, zero_mul, add_zero, one_smul, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow, zero_smul, hq, Z, Pi.add_apply, Pi.sub_apply,
      Pi.smul_apply, smul_eq_mul, l, Matrix.cons_val_three]
    change -2 * 1 * (E 0 3 - D 0 3 + d t * 1) + -screen U i t < 0
    linarith only [da, eb, bad, hval t]
  let good := {p | F p < 0} ∩ (X ⁻¹' U.domain)
  have op : IsOpen good := (isOpen_lt hF continuous_const).inter (U.opened.preimage hX)
  have sub : ({0} : Set ℝ) ×ˢ I ⊆ good := by
    rintro ⟨s,t⟩ ⟨hs,ht⟩
    have : s = 0 := hs
    subst s
    exact ⟨hneg t ht, show X (0,t) ∈ U.domain by simpa [X] using U.central t ht⟩
  obtain ⟨u,v,uo,_,hu,hv,uv⟩ := generalized_tube_lemma isCompact_singleton isCompact_Icc op sub
  have ev : ∀ᶠ s : ℝ in 𝓝[>] 0, s ∈ u ∧
      (0:ℝ) • k + s • (liftV i (tilt A.frame i) + s • D s) ∈ A.pts ∧
      (1:ℝ) • k + s • (liftV i (tilt B.frame i) + s • E s) ∈ B.pts :=
    (Filter.Eventually.and (uo.mem_nhds (hu (mem_singleton 0))) (dA.and eB)).filter_mono nhdsWithin_le_nhds
  obtain ⟨s,⟨su,sA,sB⟩,hs⟩ := (ev.and eventually_mem_nhdsWithin).exists
  have hpos : 0 < s := hs
  have xA : X (s,0) ∈ A.pts := by simpa [X, W, C, w0, r] using sA
  have xB : X (s,1) ∈ B.pts := by
    have e : liftV i r + b • k = liftV i (tilt B.frame i) := by
      ext j; fin_cases j <;> simp [liftV, k, b]
    have hC1 : C (s,1) = E s := by simp [C, w1]
    simpa only [X, W, one_smul, hC1, e] using sB
  have hy : ∀ t ∈ I, X (s,t) ∈ U.domain ∧
      HasDerivAt (fun u => X (s,u)) (vel s b (Z (s,t))) t := by
    intro t ht
    refine ⟨(uv (show (s,t) ∈ u ×ˢ v from ⟨su,hv ht⟩)).2, ?_⟩
    have h := hasDerivAt_id' t
    have hC := ((h.smul_const (E s - D s)).const_add (D s)).add ((hwder t).smul_const l)
    have hW1 := ((h.smul_const (b • k)).const_add (liftV i r)).add (hC.const_smul s)
    have hX1 := (h.smul_const k).add (hW1.const_smul s)
    have hv1 : vel s b (Z (s,t)) = (1:ℝ) • k + s • ((1:ℝ) • (b • k) +
        s • ((1:ℝ) • (E s - D s) + d t • l)) := by
      simp only [Z, vel, one_smul, add_smul, smul_add, smul_smul, sq, add_assoc, mul_assoc, one_mul]
    rw [hv1]
    exact hX1
  obtain ⟨t,ht,hq⟩ := hsep (fun t => X (s,t)) (fun t => vel s b (Z (s,t))) xA xB (by unfold vel; fun_prop) hy
  change 0 ≤ quad (U.g (t • k + s • W (s,t))) _ at hq
  rw [U.expand t ht, splitQ] at hq
  exact (mul_neg_of_pos_of_neg (sq_pos_of_pos hpos)
    (show F (s,t) < 0 from (uv (show (s,t) ∈ u ×ˢ v from ⟨su,hv ht⟩)).1)).not_ge hq
theorem nullIndex (U : Tube) (A B : EndCut) (ha : Fits A 0) (hb : Fits B 1)
    (hsep : Separated U A B) :
    (∫ t in (0:ℝ)..1, (η * U.H t).trace) ≤ A.shape.trace - B.shape.trace := by
  have eq : (∫ t in (0:ℝ)..1, (η * U.H t).trace) =
      ∫ t in (0:ℝ)..1, screen U 0 t + screen U 1 t := by
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)]
    intro t ht
    exact ric _ (U.row t ht) (U.col t ht)
  rw [eq, intervalIntegral.integral_add ((screen_cont U 0).intervalIntegrable _ _)
    ((screen_cont U 1).intervalIntegrable _ _), ← A.tr, ← B.tr]
  linarith only [perScreen U A B ha hb hsep 0, perScreen U A B ha hb hsep 1]
end CutIndex
