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

private lemma slope_deriv {m c : ℝ} (h : 0 < L m c) : HasDerivAt (D m) (slope m c) c := by
  have x := hasDerivAt_id' c
  have y := (hasDerivAt_const c (1 : ℝ)).sub x
  have hL : HasDerivAt (L m) (1 - 15 / 16 * m) c := by
    refine ((x.const_add 1).add (y.const_mul (15 / 16 * m))).congr_deriv ?_
    ring
  refine (x.add ((((x.const_add 2).const_mul m).mul y).fun_div hL h.ne')).congr_deriv ?_
  unfold slope
  simp only [Pi.mul_apply, Pi.sub_apply]
  field_simp
  unfold L
  ring

private lemma slope_pos {m c : ℝ} (hm : 0 < m) (hu : m < 1 / 2)
    (hc : 0 ≤ c) (ht : c ≤ 1) (h : 0 < L m c) : 0 < slope m c := by
  have ha : 0 < 1/2 - m := sub_pos.mpr hu
  have hb : 0 < 2 - 2*m - 2*(15/16*m)^2 := by nlinarith
  have he : L m c ^ 2 - 2*m*(2+c) =
      161/1024 + 319/256 * (1/2 - m) + 225/256 * (1/2 - m)^2 +
      (2 - 2*m - 2*(15/16*m)^2)*c + (1-15/16*m)^2*c^2 := by unfold L; ring
  have hp : 0 < L m c ^ 2 - 2*m*(2+c) := by rw [he]; positivity
  have hs : 2*m*(2+c) / L m c^2 < 1 := by
    apply (div_lt_iff₀ (by positivity : 0 < L m c ^ 2)).2
    linarith only [hp]
  exact sub_pos.mpr (hs.trans_le (le_add_of_nonneg_right
    (div_nonneg (mul_nonneg hm.le (sub_nonneg.mpr ht)) h.le)))

set_option maxHeartbeats 700000 in
private lemma residual {m c : ℝ} (hu : m < 1 / 2) (hc : 0 ≤ c) (ht : c ≤ 1)
    (h : 0 < L m c) : 2 * c * D m c + (1 - c ^ 2) * slope m c ≤
        2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) := by
  have he : (2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) -
      (2 * c * D m c + (1 - c ^ 2) * slope m c)) * (16 * L m c) ^ 2 =
      m^2 * (1-c)^2 * (368 + 128*c - 208*c^2 - 675*m*(1-c^2)) := by
    unfold D slope
    field_simp
    unfold L
    ring
  have ha : 0 ≤ 1 - c^2 := by nlinarith
  have hb : 0 < 368 + 128*c - 208*c^2 - 675*m*(1-c^2) := by
    linarith only [mul_le_mul_of_nonneg_right hu.le ha, hc, sq_nonneg c]
  apply sub_nonneg.mp
  apply nonneg_of_mul_nonneg_left _ (by positivity : 0 < (16 * L m c) ^ 2)
  rw [he]
  positivity

private lemma raw {m : ℝ} (hm : 0 < m) (hu : m < 1 / 2) (c : ℝ) (h : c ∈ Icc (0 : ℝ) 1) :
    0 < L m c ∧ 0 < D m c ∧ c ≤ D m c ∧
    HasDerivAt (D m) (slope m c) c ∧ 0 < slope m c ∧
    2 * c * D m c + (1 - c ^ 2) * slope m c ≤
      2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) ∧ 0 < G m c := by
  obtain ⟨hc, ht⟩ := h
  have hd := sub_nonneg.mpr ht
  have hL : 0 < L m c := by unfold L; positivity
  have hle : c ≤ D m c := le_add_of_nonneg_right (by positivity)
  have hD : 0 < D m c := by
    rcases ht.eq_or_lt with rfl | hlt
    · exact lt_of_lt_of_le zero_lt_one hle
    · have hp := sub_pos.mpr hlt
      unfold D
      positivity
  refine ⟨hL, hD, hle, slope_deriv hL, slope_pos hm hu hc ht hL, residual hu hc ht hL, ?_⟩
  have ha : 0 ≤ 1 - c^2 := by nlinarith
  have hf : 0 < 1 - 2*m := by linarith
  unfold G
  positivity

-- The last term is nonnegative. For small w the first term absorbs the possible
-- negative linear contribution of the middle term.
set_option maxHeartbeats 700000 in
private lemma optical_poly {w c : ℝ} (hw : 0 < w) (hc : 0 ≤ c) (ht : c ≤ 1) :
    0 < (1 + 15/16*w)^2 - ((c * (1 + 15/16*w) + (2+c)*w)^2 +
      (1-c^2-2*w*(1+c)^2)*(1+15/16*w)^2) * (1+9/10*w)^2 := by
  let p := ((3*w-1)^2*(4050*w^2+9099*w+5124)+269*w-4)/25600
  let q := 729*w^3/256+9801*w^2/1600+981*w/320-1/4
  let r := 729*w^3/512+12393*w^2/3200+2133*w/640+7/8
  have he : (1 + 15/16*w)^2 - ((c * (1 + 15/16*w) + (2+c)*w)^2 +
      (1-c^2-2*w*(1+c)^2)*(1+15/16*w)^2) * (1+9/10*w)^2 =
      w * (p + c*w*q + c^2*w*r) := by unfold p q r; ring
  rw [he]
  apply mul_pos hw
  have hr : 0 ≤ r := by unfold r; positivity
  apply add_pos_of_pos_of_nonneg _ (by positivity)
  have hq : 0 ≤ 729*w^3/256+9801*w^2/1600 := by positivity
  rcases le_total (1/10 : ℝ) w with h | h
  · have hp : 0 < p := by
      have hx : 0 ≤ (3*w-1)^2*(4050*w^2+9099*w+5124) := by positivity
      unfold p
      linarith only [h, hx]
    have hq' : 0 ≤ q := by unfold q; linarith only [h, hq]
    exact add_pos_of_pos_of_nonneg hp (by positivity)
  · have ha : (49:ℝ)/100 ≤ (3*w-1)^2 := by nlinarith [sq_nonneg (3*w-1+7/10)]
    have hb : (5124:ℝ) ≤ 4050*w^2+9099*w+5124 := by nlinarith
    have hp : 1/40 < p := by
      unfold p
      linarith only [mul_le_mul ha hb (by norm_num) (sq_nonneg _), hw]
    have hq' : -(1/4) ≤ q := by unfold q; linarith only [hq, hw]
    have hcw := (mul_le_mul_of_nonneg_right ht hw.le).trans (by simpa using h : 1*w ≤ 1/10)
    linarith only [hp, hcw, mul_le_mul_of_nonneg_left hq' (by positivity : 0 ≤ c*w)]

set_option maxHeartbeats 700000 in
private lemma optical_lt {m c : ℝ} (hm : 0 < m) (hc : 0 ≤ c) (ht : c < 1)
    (hL : 0 < L m c) (hG : 0 < G m c) :
    1 + 9 / 10 * (m * (1 - c) / (1 + c)) < optical m c := by
  let w := m * (1-c)/(1+c)
  let B := 1 + 15/16*w
  have hw : 0 < w := div_pos (mul_pos hm (sub_pos.mpr ht)) (by positivity)
  have hb : 0 < B := by unfold B; positivity
  have hp : 0 < 1 + c := by positivity
  have he : D m c * B = c * B + (2+c)*w := by
    unfold D B w
    field_simp
    unfold L
    ring
  have hf : (1-2*m)*(1-c^2) = 1-c^2-2*w*(1+c)^2 := by
    unfold w
    field_simp
    ring
  have hg : G m c * B^2 = (c * B + (2+c)*w)^2 + (1-c^2-2*w*(1+c)^2)*B^2 := by
    unfold G
    rw [hf, add_mul, ← mul_pow, he]
  have hx : 0 < B^2 - G m c * B^2 * (1+9/10*w)^2 := by
    rw [hg]
    exact optical_poly hw hc ht.le
  have hy : 0 < 1 - G m c * (1+9/10*w)^2 := by
    apply pos_of_mul_pos_left _ (by positivity : 0 ≤ B^2)
    linarith only [hx]
  apply (lt_div_iff₀ (Real.sqrt_pos.2 hG)).2
  change (1+9/10*w)*Real.sqrt (G m c) < 1
  have hs : ((1+9/10*w)*Real.sqrt (G m c))^2 < 1 := by
    rw [mul_pow, Real.sq_sqrt hG.le]
    linarith only [hy]
  nlinarith only [hs, sq_nonneg ((1+9/10*w)*Real.sqrt (G m c)-1)]

private lemma z_data {ε c : ℝ} (hε : 0 < ε) (hu : ε < 1) (hc : 0 ≤ c) (ht : c ≤ 1) :
    0 < z ε c ∧ c ≤ z ε c ∧ z ε c ≤ 1 ∧ z ε c ^ 2 = ε ^ 2 + (1 - ε ^ 2) * c ^ 2 ∧
    HasDerivAt (z ε) ((1 - ε ^ 2) * c / z ε c) c := by
  have he : 0 < 1 - ε ^ 2 := by nlinarith
  have ha : 0 ≤ 1 - c ^ 2 := by nlinarith
  have hz : 0 < ε ^ 2 + (1 - ε ^ 2) * c ^ 2 := by positivity
  have hp : 0 < z ε c := Real.sqrt_pos.2 hz
  have hs : z ε c ^ 2 = ε ^ 2 + (1 - ε ^ 2) * c ^ 2 := Real.sq_sqrt hz.le
  refine ⟨hp, ?_, ?_, hs, ?_⟩
  · nlinarith only [hc, hp, hs, mul_nonneg (sq_nonneg ε) ha]
  · nlinarith only [hp, hs, mul_nonneg he.le ha]
  · refine (((((hasDerivAt_id' c).pow 2).const_mul (1 - ε ^ 2)).const_add
      (ε ^ 2)).sqrt hz.ne').congr_deriv ?_
    unfold z
    simp only [Pi.pow_apply]
    ring

set_option maxHeartbeats 700000 in
private lemma smooth_sign {m ε δ c : ℝ} (hm : 0 < m) (hu : m < 1 / 2)
    (hε : 0 < ε) (ht : ε < 1) (hd : ε ≤ δ) (h : c ∈ Icc (0 : ℝ) 1) :
    0 < z ε c ∧ c ≤ z ε c ∧ z ε c ≤ 1 ∧ c < profile m ε δ c ∧
    HasDerivAt (profile m ε δ) (rate m ε c) c ∧ 0 ≤ rate m ε c ∧
    |2 * c * profile m ε δ c + (1 - c ^ 2) * rate m ε c| <
      2 * profile m ε δ c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) := by
  obtain ⟨hc, hc1⟩ := h
  obtain ⟨hp, hcZ, hz1, hs, hz'⟩ := z_data hε ht hc hc1
  obtain ⟨_, hD, hle, hD', hsl, hres, _⟩ := raw hm hu (z ε c) ⟨hp.le, hz1⟩
  have he : 0 < 1 - ε ^ 2 := by nlinarith
  have ha : 0 ≤ 1 - c ^ 2 := by nlinarith
  have hb : 0 ≤ 1 - z ε c ^ 2 := by nlinarith only [hp, hz1]
  have hδ := hε.trans_le hd
  have hpro : c < profile m ε δ c := (hcZ.trans hle).trans_lt (lt_add_of_pos_right _ hδ)
  have hr : 0 ≤ rate m ε c := by unfold rate; positivity
  refine ⟨hp, hcZ, hz1, hpro, (hD'.comp c hz').add_const δ, hr, ?_⟩
  have hv := hc.trans hpro.le
  rw [abs_of_nonneg (by positivity)]
  have hae : (1 - c^2) * rate m ε c = (1-z ε c^2)*slope m (z ε c)*(c/z ε c) := by
    have hj : 1 - z ε c^2 = (1-c^2)*(1-ε^2) := by rw [hs]; ring
    unfold rate
    rw [hj]
    ring
  rw [hae]
  have hv' := mul_le_of_le_one_right (mul_nonneg hb hsl.le) ((div_le_one hp).2 hcZ)
  have hdif : 0 ≤ z ε c^2 - c^2 := by nlinarith only [hc, hcZ]
  have hsq : z ε c^2 - c^2 ≤ δ^2 := by
    nlinarith only [hs, hε, hd, sq_nonneg (ε*c)]
  have hbad := mul_le_mul_of_nonneg_right (show -(1/2) ≤ 1-3*m by linarith) hdif
  have hl := mul_le_mul_of_nonneg_right hcZ hD.le
  have hδD := mul_nonneg (sub_nonneg.mpr (hcZ.trans hle)) hδ.le
  unfold profile
  linarith only [hres, hv', hbad, hl, hδD, mul_pos hδ hD, hsq, sq_pos_of_pos hδ]

private lemma area {m : ℝ} (hm : 0 < m) (hu : m < 1/2) :
    IntervalIntegrable (optical m) volume 0 1 ∧
    1 + 9/10*m*(2 * Real.log 2 - 1) < ∫ c in (0 : ℝ)..1, optical m c := by
  let J (c : ℝ) := 1 + 9/10*(m*(1-c)/(1+c))
  let H (c : ℝ) := c + 9/10*m*(2*Real.log (1+c)-c)
  have hJ : ContinuousOn J (Icc 0 1) := by
    unfold J
    fun_prop (disch := intro x hx; linarith [hx.1])
  have hO : ContinuousOn (optical m) (Icc 0 1) := by
    intro c hc
    obtain ⟨_, _, _, hd, _, _, hg⟩ := raw hm hu c hc
    have hG : ContinuousAt (G m) c := by
      have := hd.continuousAt
      unfold G
      fun_prop
    exact (continuousAt_const.div hG.sqrt (Real.sqrt_pos.2 hg).ne').continuousWithinAt
  have iJ : IntervalIntegrable J volume 0 1 := by
    apply ContinuousOn.intervalIntegrable
    rwa [uIcc_of_le zero_le_one]
  have iO : IntervalIntegrable (optical m) volume 0 1 := by
    apply ContinuousOn.intervalIntegrable
    rwa [uIcc_of_le zero_le_one]
  have hH : ∀ c ∈ uIcc (0 : ℝ) 1, HasDerivAt H (J c) c := by
    rw [uIcc_of_le zero_le_one]
    intro c hc
    have hp : 0 < 1+c := by linarith [hc.1]
    have x := hasDerivAt_id' c
    refine (x.add (((((x.const_add 1).log hp.ne').const_mul 2).sub x).const_mul
      (9/10*m))).congr_deriv ?_
    unfold J
    field_simp
    ring
  have eqJ := intervalIntegral.integral_eq_sub_of_hasDerivAt hH iJ
  have hj : H 1 - H 0 = 1 + 9/10*m*(2*Real.log 2-1) := by norm_num [H]
  have hlt (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) (ht : c < 1) : J c < optical m c := by
    obtain ⟨hl, _, _, _, _, _, hg⟩ := raw hm hu c hc
    exact optical_lt hm hc.1 ht hl hg
  have hint : 0 < ∫ c in (0 : ℝ)..1, optical m c - J c := by
    apply intervalIntegral.integral_pos zero_lt_one (hO.sub hJ)
    · intro c hc
      rcases hc.2.eq_or_lt with he | he
      · subst c
        norm_num [optical, G, D, L, J]
      · exact (sub_pos.mpr (hlt c ⟨hc.1.le, hc.2⟩ he)).le
    · exact ⟨0, ⟨le_rfl, zero_le_one⟩, sub_pos.mpr (hlt 0 ⟨le_rfl, zero_le_one⟩ zero_lt_one)⟩
  rw [intervalIntegral.integral_sub iO iJ, eqJ, hj] at hint
  exact ⟨iO, sub_pos.mp hint⟩

theorem calibratedProfile (M R : ℝ) (hM : 0 < M) (hR : 2 * M < R) :
    let m := M / R
    (∀ c ∈ Icc (0 : ℝ) 1,
      0 < L m c ∧ 0 < D m c ∧ c ≤ D m c ∧
      HasDerivAt (D m) (slope m c) c ∧ 0 < slope m c ∧
      2 * c * D m c + (1 - c ^ 2) * slope m c ≤
        2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) ∧
      0 < G m c ∧ (c < 1 → 1 + 9 / 10 * (m * (1 - c) / (1 + c)) < optical m c)) ∧
    optical m 1 = 1 ∧
    (∀ ε δ : ℝ, 0 < ε → ε < 1 → ε ≤ δ →
      StrictMonoOn (profile m ε δ) (Icc 0 1) ∧
      ∀ c ∈ Icc (0 : ℝ) 1,
        0 < z ε c ∧ c ≤ z ε c ∧ z ε c ≤ 1 ∧ c < profile m ε δ c ∧
        HasDerivAt (profile m ε δ) (rate m ε c) c ∧ 0 ≤ rate m ε c ∧
        |2 * c * profile m ε δ c + (1 - c ^ 2) * rate m ε c| <
          2 * profile m ε δ c ^ 2 + (1 - 3 * m) * (1 - c ^ 2)) ∧
    IntervalIntegrable (optical m) volume 0 1 ∧
    2 * R < 2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M ∧
    2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M <
      2 * R * (∫ c in (0 : ℝ)..1, optical m c) := by
  let m := M / R
  have hr : 0 < R := by linarith
  have hm : 0 < m := div_pos hM hr
  have hu : m < 1 / 2 := (div_lt_iff₀ hr).2 (by linarith)
  obtain ⟨hi, hi'⟩ := area hm hu
  refine ⟨?_, ?_, ?_, hi, ?_, ?_⟩
  · intro c hc
    obtain ⟨hl, hd, he, hder, hs, hb, hg⟩ := raw hm hu c hc
    exact ⟨hl, hd, he, hder, hs, hb, hg, fun ht => optical_lt hm hc.1 ht hl hg⟩
  · norm_num [optical, G, D, L]
  · intro ε δ he ht hd
    have hs (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) := smooth_sign hm hu he ht hd hc
    refine ⟨strictMonoOn_of_deriv_pos (convex_Icc 0 1) ?_ ?_, hs⟩
    · intro c hc
      exact (hs c hc).2.2.2.2.1.continuousAt.continuousWithinAt
    · rw [interior_Icc]
      intro c hc
      obtain ⟨hp, _, hz, _, hder, _, _⟩ := hs c ⟨hc.1.le, hc.2.le⟩
      obtain ⟨_, _, _, _, hsl, _, _⟩ := raw hm hu (z ε c) ⟨hp.le, hz⟩
      have ha : 0 < 1 - ε^2 := by nlinarith
      rw [hder.deriv]
      exact mul_pos hsl (div_pos (mul_pos ha hc.1) hp)
  · have hl : 0 < 2*Real.log 2 - 1 := by linarith [Real.log_two_gt_d9]
    exact lt_add_of_pos_right _ (by positivity)
  · have he : 2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M =
        2 * R * (1 + 9/10*m*(2 * Real.log 2 - 1)) := by
      unfold m
      field_simp
      ring
    rw [he]
    exact mul_lt_mul_of_pos_left hi' (by positivity)

end

end DelayProfile

namespace DelayProfile
noncomputable section
def widthKernel (m ε s c : ℝ) : ℝ :=
  s / Real.sqrt ((s * D m (z ε c) + s * ε + 1 - s)^2 + s^2 * (1 - 2*m) * (1 - c^2))

def W (M R ε s : ℝ) : ℝ :=
  2 * R * (∫ c in (0 : ℝ)..1, widthKernel (M/R) ε s c)

private lemma width_z_mem {ε c : ℝ} (hε : ε ∈ Icc (0 : ℝ) 1)
    (hc : c ∈ Icc (0 : ℝ) 1) : z ε c ∈ Icc (0 : ℝ) 1 := by
  have he2 : ε^2 ≤ 1 := by nlinarith [hε.1, hε.2]
  have hc2 : c^2 ≤ 1 := by nlinarith [hc.1, hc.2]
  refine ⟨Real.sqrt_nonneg _, Real.sqrt_le_one.mpr ?_⟩
  nlinarith [mul_nonneg (sub_nonneg.mpr he2) (sub_nonneg.mpr hc2)]

private lemma width_signs {m x : ℝ} (hm : 0 < m) (hx : x ∈ Icc (0 : ℝ) 1) :
    0 < L m x ∧ 0 < D m x := by
  have hx0 := hx.1
  have hx1 := sub_nonneg.mpr hx.2
  have hL : 0 < L m x := by unfold L; positivity
  refine ⟨hL, ?_⟩
  unfold D
  rcases hx0.eq_or_lt with h | h
  · subst x
    norm_num
    positivity
  · positivity

private lemma width_head {m ε s c : ℝ} (hm : 0 < m)
    (hε : ε ∈ Icc (0 : ℝ) 1) (hs : s ∈ Icc (0 : ℝ) 1) (hc : c ∈ Icc (0 : ℝ) 1) :
    0 < s * D m (z ε c) + s * ε + 1 - s := by
  have hd := (width_signs hm (width_z_mem hε hc)).2
  rcases hs.1.eq_or_lt with h | h
  · subst s; norm_num
  · linarith [hs.2, mul_pos h hd, mul_nonneg h.le hε.1]

private lemma width_cont {m : ℝ} (hm : 0 < m) (hm' : 0 < 1 - 2 * m) :
    ContinuousOn (fun p : (ℝ × ℝ) × ℝ => widthKernel m p.1.1 p.1.2 p.2)
      ((Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ×ˢ Icc (0 : ℝ) 1) := by
  rintro ⟨⟨ε, s⟩, c⟩ ⟨⟨hε, hs⟩, hc⟩
  have hL := (width_signs hm (width_z_mem hε hc)).1.ne'
  have hn : 0 ≤ 1 - c^2 := by nlinarith [hc.1, hc.2]
  have hden := (Real.sqrt_pos_of_pos (add_pos_of_pos_of_nonneg
    (sq_pos_of_pos (width_head hm hε hs hc)) (mul_nonneg (mul_nonneg (sq_nonneg s) hm'.le) hn))).ne'
  apply ContinuousAt.continuousWithinAt
  unfold widthKernel
  fun_prop (disch := first | exact hden | exact hL) [D, z, L]

private lemma width_shift {m ε s c : ℝ} (hs : 0 < s) :
    widthKernel m ε s c =
      1 / Real.sqrt (profile m ε (ε + (1-s)/s) c ^ 2 + (1-2*m)*(1-c^2)) := by
  have h : (s * D m (z ε c) + s * ε + 1 - s)^2 + s^2 * (1-2*m) * (1-c^2) =
      s^2 * (profile m ε (ε + (1-s)/s) c ^ 2 + (1-2*m)*(1-c^2)) := by
    unfold profile
    field_simp
    ring
  unfold widthKernel
  rw [h, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hs.le, ← mul_div_mul_left 1 _ hs.ne', mul_one]

private lemma width_mono {m ε c : ℝ} (hm : 0 < m) (hm' : 0 < 1 - 2 * m)
    (hε : ε ∈ Icc (0 : ℝ) 1) (hc : c ∈ Icc (0 : ℝ) 1) :
    MonotoneOn (fun s => widthKernel m ε s c) (Icc (0 : ℝ) 1) := by
  intro s hs t ht hst
  rcases hs.1.eq_or_lt with h | h
  · subst s
    simp only [widthKernel, zero_div]
    exact div_nonneg ht.1 (Real.sqrt_nonneg _)
  have ht' := h.trans_le hst
  change widthKernel m ε s c ≤ widthKernel m ε t c
  rw [width_shift h, width_shift ht']
  have hδ : (1-t)/t ≤ (1-s)/s :=
    (div_le_div_of_nonneg_right (sub_le_sub_left hst 1) ht'.le).trans
      (div_le_div_of_nonneg_left (sub_nonneg.mpr hs.2) h hst)
  have hpos : 0 < profile m ε (ε + (1-t)/t) c :=
    add_pos_of_pos_of_nonneg (width_signs hm (width_z_mem hε hc)).2
      (add_nonneg hε.1 (div_nonneg (sub_nonneg.mpr ht.2) ht'.le))
  have hle : profile m ε (ε + (1-t)/t) c ≤ profile m ε (ε + (1-s)/s) c :=
    add_le_add_right (add_le_add_right hδ _) _
  have hn : 0 ≤ 1 - c^2 := by nlinarith [hc.1, hc.2]
  apply one_div_le_one_div_of_le
  · exact Real.sqrt_pos_of_pos (add_pos_of_pos_of_nonneg (sq_pos_of_pos hpos)
      (mul_nonneg hm'.le hn))
  · exact Real.sqrt_le_sqrt (add_le_add_left (pow_le_pow_left₀ hpos.le hle 2) _)

theorem calibratedWidth (M R : ℝ) (hM : 0 < M) (hR : 2 * M < R) :
    let m := M / R
    let I := Icc (0 : ℝ) 1
    ContinuousOn (fun p : ℝ × ℝ => W M R p.1 p.2) (I ×ˢ I) ∧
    (∀ ε ∈ I, W M R ε 0 = 0) ∧
    W M R 0 1 = 2 * R * (∫ c in (0 : ℝ)..1, optical m c) ∧
    (∀ ε ∈ I, MonotoneOn (W M R ε) I) ∧
    (∀ ε ∈ I, ∀ s ∈ Ioc (0 : ℝ) 1, W M R ε s =
      2 * R * (∫ c in (0 : ℝ)..1,
        1 / Real.sqrt (profile m ε (ε + (1-s)/s) c ^ 2 + (1-2*m)*(1-c^2)))) ∧
    (∀ T : ℝ, 0 < T → T < 2 * R * (∫ c in (0 : ℝ)..1, optical m c) →
      ∃ ε ∈ Ioo (0 : ℝ) 1, ∃ s ∈ Ioc (0 : ℝ) 1, W M R ε s = T) := by
  intro m I
  have hR0 : 0 < R := by linarith
  have hm : 0 < m := div_pos hM hR0
  have hm' : 0 < 1 - 2 * m := by
    dsimp [m]
    rw [sub_pos, ← mul_div_assoc, div_lt_iff₀ hR0, one_mul]
    exact hR
  have h01 : (0 : ℝ) ≤ 1 := zero_le_one
  have hprod := width_cont hm hm'
  have hc (ε s : ℝ) (hε : ε ∈ I) (hs : s ∈ I) : ContinuousOn (widthKernel m ε s) I :=
    hprod.comp (f := fun c => ((ε,s),c)) (by fun_prop) fun _ hx => ⟨⟨hε,hs⟩,hx⟩
  have cont : ContinuousOn (fun p : ℝ × ℝ => W M R p.1 p.2) (I ×ˢ I) := by
    have hI : IsCompact I := isCompact_Icc
    obtain ⟨C, hC⟩ := ((hI.prod hI).prod hI).exists_bound_of_continuousOn hprod
    simp only [W, intervalIntegral.integral_of_le h01]
    apply continuousOn_const.mul
    apply continuousOn_of_dominated (F := fun p : ℝ × ℝ => widthKernel m p.1 p.2)
      (bound := fun _ => C)
    · intro p hp
      exact ((hc _ _ hp.1 hp.2).mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc
    · intro p hp
      exact ae_restrict_of_forall_mem measurableSet_Ioc fun c h =>
        hC (p,c) ⟨hp,Ioc_subset_Icc_self h⟩
    · exact integrableOn_const (by rw [Real.volume_Ioc]; exact ENNReal.ofReal_ne_top)
    · refine ae_restrict_of_forall_mem measurableSet_Ioc fun c h => ?_
      exact hprod.comp (f := fun p => (p,c)) (by fun_prop)
        fun _ hp => ⟨hp,Ioc_subset_Icc_self h⟩
  have flat (ε : ℝ) (_ : ε ∈ I) : W M R ε 0 = 0 := by simp [W, widthKernel]
  have lim : W M R 0 1 = 2 * R * (∫ c in (0 : ℝ)..1, optical m c) := by
    unfold W
    congr 1
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le h01]
    intro c hc'
    simp [widthKernel, z, Real.sqrt_sq hc'.1, optical, G, m]
  refine ⟨cont, flat, lim, ?_, ?_, ?_⟩
  · intro ε hε s hs t ht hst
    have hi (u : ℝ) (hu : u ∈ I) : IntervalIntegrable (widthKernel m ε u) volume 0 1 := by
      apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le h01]
      exact hc ε u hε hu
    exact mul_le_mul_of_nonneg_left
      (intervalIntegral.integral_mono_on h01 (hi s hs) (hi t ht)
        fun _ h => width_mono hm hm' hε h hs ht hst) (by positivity)
  · intro ε _ s hs
    unfold W
    congr 1
    exact intervalIntegral.integral_congr fun _ _ => width_shift hs.1
  · intro T hT hlim
    have hpath : ContinuousOn (fun t => W M R (1-t) t) I :=
      cont.comp (f := fun t => (1-t,t)) (by fun_prop)
        fun _ ht => ⟨⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩,ht⟩
    have hlo : W M R (1-0) 0 < T := by
      rw [sub_zero, flat 1 ⟨h01,le_rfl⟩]; exact hT
    have hhi : T < W M R (1-1) 1 := by rw [sub_self, lim]; exact hlim
    obtain ⟨s, hs, heq⟩ := intermediate_value_Icc h01 hpath ⟨hlo.le,hhi.le⟩
    have hs0 : 0 < s := hs.1.lt_of_ne (by rintro rfl; exact hlo.ne heq)
    have hs1 : s < 1 := hs.2.lt_of_ne (by rintro rfl; exact hhi.ne heq.symm)
    exact ⟨1-s, ⟨sub_pos.mpr hs1, sub_lt_self _ hs0⟩, s, ⟨hs0,hs.2⟩, heq⟩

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

private lemma start_mark (M R ε u : ℝ) : mark M R ε u (south R) = (0,south R) := by
  simp [mark, south, latitude, W]
  ring

private lemma end_mark (M R ε u : ℝ) : mark M R ε u (north R) = (W M R ε u,north R) := by
  norm_num [mark, north, latitude, W]
  ring

private lemma zero_mark (M R ε : ℝ) (x : Site) : mark M R ε 0 x = (0,x) := by
  simp [mark, W, widthKernel]

private lemma signs (M R ε u : ℝ) (hM : 0 < M) (hR : 2*M < R)
    (hε : ε ∈ Ioo (0:ℝ) 1) (hu : u ∈ Ioc (0:ℝ) 1) {x : Site} (hx : valid R x) :
    expansion (M/R) ε u (-1) x.2.2.2 < 0 ∧ 0 < expansion (M/R) ε u 1 x.2.2.2 := by
  have hc : |x.2.2.2| ∈ I := by
    refine ⟨abs_nonneg _, abs_le.mpr ⟨?_,?_⟩⟩ <;>
      nlinarith only [hx.2, sq_nonneg x.2.1, sq_nonneg x.2.2.1]
  have hδ : ε ≤ ε + (1-u)/u := le_add_of_nonneg_right (div_nonneg (sub_nonneg.mpr hu.2) hu.1.le)
  have hh := (((calibratedProfile M R hM hR).2.2.1 ε _ hε.1 hε.2 hδ).2 _ hc).2.2.2.2.2.2
  obtain ⟨h₁,h₂⟩ := abs_lt.mp hh
  dsimp only [expansion]
  split <;> constructor <;> linarith only [h₁,h₂]

private lemma first_contact (M R T : ℝ) (hM : 0 < M) (hR : 2*M < R)
    (G : Data) (geo : Bridge M R T G) (ε : ℝ) (hε : ε ∈ Ioo (0:ℝ) 1)
    (hne : (records M R T ε G).Nonempty) : negativeContact M R T ε G := by
  obtain ⟨p,hp,hmin⟩ := (geo.compact ε hε).exists_isMinOn hne continuous_fst.continuousOn
  obtain ⟨hu,hw,hx,hy,hxy,hc⟩ := hp
  have hu0 : 0 < p.1 := by
    refine lt_of_le_of_ne hu.1 ?_
    intro he
    rw [← he, zero_mark, zero_mark] at hc
    exact geo.initial _ _ hx hy hxy hc
  have least : ∀ q ∈ records M R T ε G, p.1 ≤ q.1 := fun _ hq => hmin hq
  have hac : achronal M R ε p.1 G := by
    intro x y ax ay ne ht
    have hpersist := geo.persists ε hε p.1 ⟨hu0,hu.2⟩ hw x y ax ay ne ht
    have hi : ∀ᶠ v in 𝓝[<] p.1, v ∈ Ioo 0 p.1 := Ioo_mem_nhdsLT hu0
    obtain ⟨v,hv,hprev⟩ := (hi.and hpersist).exists
    have hvI : v ∈ I := ⟨hv.1.le,hv.2.le.trans hu.2⟩
    have hm := (calibratedWidth M R hM hR).2.2.2.1 ε ⟨hε.1.le,hε.2.le⟩
    exact hv.2.not_ge (least (v,x,y) ⟨hvI,(hm hvI hu hv.2.le).trans hw,ax,ay,ne,
      geo.implies _ _ hprev⟩)
  have hit : p ∈ records M R T ε G := ⟨hu,hw,hx,hy,hxy,hc⟩
  obtain ⟨U,hU,A,B,hchart⟩ := geo.extract ε hε p hit hac
  refine ⟨p,hit,hu0,least,hac,U,hU,A,B,hchart,?_⟩
  obtain ⟨_,_,ha,hb,sep,⟨a,ha0,ta⟩,⟨b,hb0,tb⟩⟩ := hchart
  have sa := (signs M R ε p.1 hM hR hε ⟨hu0,hu.2⟩ hx).1
  have sb := (signs M R ε p.1 hM hR hε ⟨hu0,hu.2⟩ hy).2
  have neg : (∫ t in (0:ℝ)..1, (η * U.H t).trace) < 0 := by
    apply lt_of_le_of_lt (nullIndex U A B ha hb sep)
    rw [ta,tb]
    exact sub_neg.mpr ((mul_neg_of_pos_of_neg ha0 sa).trans (mul_pos hb0 sb))
  refine ⟨neg,?_⟩
  by_contra! h
  exact neg.not_ge (intervalIntegral.integral_nonneg zero_le_one h)

theorem calibratedContact (M R T : ℝ) (hM : 0 < M) (hR : 2*M < R) (hT : 0 < T)
    (G : Data) (geo : Bridge M R T G) (arrived : G.causal (0,south R) (T,north R)) :
    (∀ ε ∈ Ioo (0:ℝ) 1, (records M R T ε G).Nonempty → negativeContact M R T ε G) ∧
    (delay M R T ∨ ∃ ε ∈ Ioo (0:ℝ) 1, ∃ s ∈ Ioc (0:ℝ) 1,
      W M R ε s = T ∧ negativeContact M R T ε G) ∧
    ((∀ ε ∈ Ioo (0:ℝ) 1, ∀ p ∈ records M R T ε G, ∀ U ∈ fiber M R ε G p,
      ∀ t ∈ I, 0 ≤ (η * U.H t).trace) → delay M R T) ∧
    ((∀ ε ∈ Ioo (0:ℝ) 1, ∀ p ∈ records M R T ε G, ∀ U ∈ fiber M R ε G p,
      0 ≤ ∫ t in (0:ℝ)..1, (η * U.H t).trace) → delay M R T) := by
  have first := first_contact M R T hM hR G geo
  have alt : delay M R T ∨ ∃ ε ∈ Ioo (0:ℝ) 1, ∃ s ∈ Ioc (0:ℝ) 1,
      W M R ε s = T ∧ negativeContact M R T ε G := by
    rcases le_or_gt (2 * R * (∫ c in (0:ℝ)..1, optical (M/R) c)) T with h|h
    · obtain ⟨_,_,_,_,hm,hb⟩ := calibratedProfile M R hM hR
      exact Or.inl ⟨h,hm,hb.trans_le h⟩
    obtain ⟨ε,hε,s,hs,he⟩ := (calibratedWidth M R hM hR).2.2.2.2.2 T hT h
    refine Or.inr ⟨ε,hε,s,hs,he,first ε hε ⟨(s,south R,north R),⟨hs.1.le,hs.2⟩,he.le,
      by norm_num [valid,south],by norm_num [valid,north],by norm_num [south,north],?_⟩⟩
    simpa only [start_mark,end_mark,he] using arrived
  refine ⟨first,alt,?_⟩
  rcases alt with hd|⟨ε,hε,_,_,_,p,hp,_,_,_,U,hU,_,_,_,hint,t,ht,hneg⟩
  · exact ⟨fun _ => hd, fun _ => hd⟩
  exact ⟨fun ncc => (hneg.not_ge (ncc ε hε p hp U hU t ht)).elim,
    fun avg => (hint.not_ge (avg ε hε p hp U hU)).elim⟩

end
end SlabContact


open Set Filter MeasureTheory
open scoped Topology

namespace SchwarzschildEscape
noncomputable section

def V (M r : ℝ) : ℝ := (r - 2*M) / r^3

def gap (M R E J : ℝ) : ℝ := E^2 - J^2 * V M (max R (3*M))

def L (m c : ℝ) : ℝ := 1 + c + 15 / 16 * m * (1 - c)

def D (m c : ℝ) : ℝ := c + m * (2 + c) * (1 - c) / L m c

def z (ε c : ℝ) : ℝ := Real.sqrt (ε ^ 2 + (1 - ε ^ 2) * c ^ 2)

def profile (m ε δ c : ℝ) : ℝ := D m (z ε c) + δ

def contact (m R E J ε δ c : ℝ) : Prop :=
  J^2 / E^2 = R^2 * (1-c^2) / (profile m ε δ c ^ 2 + (1-2*m)*(1-c^2))

/- u increases away from the device on either end. E is the positive energy
   magnitude, σ its time orientation, and J the signed angular momentum. -/
def Arm (M R E J σ : ℝ) : Prop :=
  ∃ r t φ : ℝ → ℝ, r 0 = R ∧ t 0 = 0 ∧ φ 0 = 0 ∧ Tendsto r atTop atTop ∧
    ∀ u : ℝ, 0 ≤ u →
      R + Real.sqrt (gap M R E J) * u ≤ r u ∧ r u ≤ R + E*u ∧
      Real.sqrt (gap M R E J) ≤ deriv r u ∧ deriv r u ≤ E ∧
      HasDerivAt r (Real.sqrt (E^2 - J^2 * V M (r u))) u ∧
      HasDerivAt t (σ * E / (1 - 2*M / r u)) u ∧
      HasDerivAt φ (J / r u ^ 2) u ∧
      -(1 - 2*M / r u) * (deriv t u)^2 + (deriv r u)^2 / (1 - 2*M / r u) +
        r u ^ 2 * (deriv φ u)^2 = 0 ∧
      (0 < u → HasDerivAt (deriv r) (J^2 * (r u - 3*M) / r u ^ 4) u)

private lemma potential {M R : ℝ} (hM : 0 < M) (hR : 2*M < R) (r : ℝ) (hr : R ≤ r) :
    HasDerivAt (V M) (2*(3*M-r)/r^4) r ∧ 0 < V M r ∧ V M r ≤ V M (max R (3*M)) := by
  have hder (x : ℝ) (hx : 0 < x) : HasDerivAt (V M) (2*(3*M-x)/x^4) x := by
    have h := ((hasDerivAt_id' x).sub_const (2*M)).div
      ((hasDerivAt_id' x).pow 3) (by simp [Pi.pow_apply, hx.ne'])
    convert h using 1 <;> try rfl
    dsimp
    field_simp
    ring
  have hr0 : 0 < r := by linarith
  refine ⟨hder _ hr0, div_pos (by linarith) (by positivity), ?_⟩
  rcases le_total (3*M) R with h | h
  · rw [max_eq_left h]
    have hpos (x : ℝ) (hx : x ∈ Ici R) : 0 < x := by
      change R ≤ x at hx; linarith
    have hd : DifferentiableOn ℝ (V M) (Ici R) :=
      fun x hx => (hder x (hpos x hx)).differentiableAt.differentiableWithinAt
    have ha : AntitoneOn (V M) (Ici R) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici R) hd.continuousOn (hd.mono interior_subset)
      intro x hx
      have hxR : R ≤ x := interior_subset hx
      rw [(hder x (hpos x hxR)).deriv]
      exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)
    exact ha (a := R) (b := r) (by simp) hr hr
  · rw [max_eq_right h]
    unfold V
    field_simp
    nlinarith only [mul_nonneg (sq_nonneg (r-3*M)) (show 0 ≤ r+6*M by positivity)]

private lemma primitive {v : ℝ → ℝ} (hv : Continuous v) (a u : ℝ) :
    HasDerivAt (fun t => ∫ x in a..t, v x) (v u) u :=
  intervalIntegral.integral_hasDerivAt_right (hv.intervalIntegrable _ _)
    (hv.stronglyMeasurableAtFilter _ _) hv.continuousAt

/- A globally positive bounded speed yields a global affine parametrization.
   The inverse travel parameter is onto by the lower slope 1/E. -/
private lemma quadrature (R : ℝ) {E : ℝ} (hE : 0 < E) {v : ℝ → ℝ}
    (hv : Continuous v) (hp : ∀ x, 0 < v x) (hb : ∀ x, v x ≤ E) :
    ∃ r : ℝ ≃o ℝ, r 0 = R ∧ ∀ u, HasDerivAt (⇑r) (v (r u)) u := by
  let F (x : ℝ) := ∫ y in R..x, 1 / v y
  have h0 : F R = 0 := by simp [F]
  have hd (x : ℝ) : HasDerivAt F (1 / v x) x :=
    primitive (show Continuous (fun y => 1 / v y) from
      continuous_const.div hv (fun y => (hp y).ne')) R x
  have hdif : Differentiable ℝ F := fun x => (hd x).differentiableAt
  have hmono : StrictMono F := strictMono_of_deriv_pos fun x => by
    rw [(hd x).deriv]; exact one_div_pos.mpr (hp x)
  have hbound (x : ℝ) : 1/E ≤ deriv F x := by
    rw [(hd x).deriv]
    exact one_div_le_one_div_of_le (hp x) (hb x)
  have hon : Function.Surjective F := by
    intro y
    have ha := mul_sub_le_image_sub_of_le_deriv hdif hbound
      (show R - E*|y| ≤ R by exact sub_le_self _ (by positivity))
    have hb' := mul_sub_le_image_sub_of_le_deriv hdif hbound
      (show R ≤ R + E*|y| by exact le_add_of_nonneg_right (by positivity))
    rw [h0, show (1/E)*(R - (R - E*|y|)) = |y| by field_simp; ring] at ha
    rw [h0, show (1/E)*(R + E*|y| - R) = |y| by field_simp; ring] at hb'
    obtain ⟨x, _, hx⟩ := intermediate_value_Icc
      (show R - E*|y| ≤ R + E*|y| by linarith [mul_nonneg hE.le (abs_nonneg y)])
      hdif.continuous.continuousOn
      (show y ∈ Icc (F _) (F _) from ⟨by linarith [neg_le_abs y], by linarith [le_abs_self y]⟩)
    exact ⟨x,hx⟩
  let e := StrictMono.orderIsoOfSurjective F hmono hon
  refine ⟨e.symm, ?_, ?_⟩
  · rw [← h0]
    exact e.symm_apply_apply R
  · intro u
    have hi : ∀ᶠ x in 𝓝 u, F (e.symm x) = x := Eventually.of_forall e.apply_symm_apply
    simpa using HasDerivAt.of_local_left_inverse e.symm.continuous.continuousAt
      (hd (e.symm u)) (one_div_pos.mpr (hp _)).ne' hi

private lemma exterior {M R E J σ : ℝ} (hM : 0 < M) (hR : 2*M < R)
    (hE : 0 < E) (hg : 0 < gap M R E J) (hσ : σ^2 = 1) : Arm M R E J σ := by
  have hR0 : 0 < R := by linarith
  let v (x : ℝ) := Real.sqrt (E^2 - J^2 * V M (max R x))
  have hmax (x : ℝ) : 0 < max R x := hR0.trans_le (le_max_left _ _)
  have hlow (x : ℝ) : gap M R E J ≤ E^2 - J^2 * V M (max R x) :=
    sub_le_sub_left (mul_le_mul_of_nonneg_left
      (potential hM hR _ (le_max_left R x)).2.2 (sq_nonneg J)) _
  have hvlo (x : ℝ) : Real.sqrt (gap M R E J) ≤ v x := Real.sqrt_le_sqrt (hlow x)
  have hvhi (x : ℝ) : v x ≤ E :=
    Real.sqrt_le_iff.mpr ⟨hE.le, sub_le_self _ (mul_nonneg (sq_nonneg _)
      (potential hM hR _ (le_max_left R x)).2.1.le)⟩
  have hv : Continuous v := by
    unfold v V
    fun_prop (disch := exact fun x => pow_ne_zero _ (hmax x).ne')
  obtain ⟨r, hr0, hr⟩ := quadrature R hE hv
    (fun x => (Real.sqrt_pos_of_pos hg).trans_le (hvlo x)) hvhi
  have hrd : Differentiable ℝ (⇑r) := fun u => (hr u).differentiableAt
  have hext (u : ℝ) (hu : 0 ≤ u) : R ≤ r u := hr0 ▸ r.monotone hu
  have hrad (u : ℝ) (hu : 0 ≤ u) :
      HasDerivAt (⇑r) (Real.sqrt (E^2 - J^2 * V M (r u))) u := by
    simpa only [v, max_eq_right (hext u hu)] using hr u
  let w (u : ℝ) := σ*E / (1 - 2*M / max R (r u))
  let p (u : ℝ) := J / (max R (r u))^2
  have hf (u : ℝ) : 0 < 1 - 2*M / max R (r u) := by
    rw [sub_pos, div_lt_iff₀ (hmax _), one_mul]
    exact hR.trans_le (le_max_left _ _)
  have hw : Continuous w := by
    have hc := r.continuous
    unfold w
    fun_prop (disch := first | exact fun u => (hf u).ne' | exact fun u => (hmax (r u)).ne')
  have hp : Continuous p := by
    have hc := r.continuous
    unfold p
    fun_prop (disch := exact fun u => pow_ne_zero _ (hmax (r u)).ne')
  refine ⟨r, fun a => ∫ u in (0:ℝ)..a, w u, fun a => ∫ u in (0:ℝ)..a, p u,
    hr0, by simp, by simp, r.tendsto_atTop, ?_⟩
  intro u hu
  have hrdlo (x : ℝ) : Real.sqrt (gap M R E J) ≤ deriv (⇑r) x := by
    rw [(hr x).deriv]; exact hvlo _
  have hrdhi (x : ℝ) : deriv (⇑r) x ≤ E := by rw [(hr x).deriv]; exact hvhi _
  have ht := primitive hw 0 u
  have hφ := primitive hp 0 u
  simp only [w, p, max_eq_right (hext u hu)] at ht hφ
  refine ⟨?_, ?_, hrdlo u, hrdhi u, hrad u hu, ht, hφ, ?_, ?_⟩
  · linarith [mul_sub_le_image_sub_of_le_deriv hrd hrdlo hu]
  · linarith [image_sub_le_mul_sub_of_deriv_le hrd hrdhi hu]
  · have hpos := hg.trans_le (hlow (r u))
    rw [max_eq_right (hext u hu)] at hpos
    rw [ht.deriv, hφ.deriv, (hrad u hu).deriv, Real.sq_sqrt hpos.le, div_pow (σ * E), mul_pow σ, hσ]
    have hru := hR0.trans_le (hext u hu)
    have hmr := sub_pos.mpr (hR.trans_le (hext u hu))
    rw [show 1 - 2*M/r u = (r u - 2*M)/r u by field_simp]
    unfold V
    field_simp
    ring
  · intro hu'
    have hpos := hg.trans_le (hlow (r u))
    rw [max_eq_right (hext u hu)] at hpos
    have hV := ((potential hM hR (r u) (hext u hu)).1.comp u (hrad u hu))
    have h := ((hV.const_mul (J^2)).const_sub (E^2)).sqrt hpos.ne'
    have heq : deriv (⇑r) =ᶠ[𝓝 u] fun x => Real.sqrt (E^2 - J^2 * V M (r x)) := by
      filter_upwards [lt_mem_nhds hu'] with x hx
      exact (hrad x (le_of_lt hx)).deriv
    have hsqrt := Real.sqrt_pos_of_pos hpos
    have hru := hR0.trans_le (hext u hu)
    convert h.congr_of_eventuallyEq heq using 1
    simp only [Function.comp_apply]
    field_simp
    ring

private lemma lower_profile {m ε δ c : ℝ} (hm : 0 < m) (hm' : m < 1/2)
    (he : ε ∈ Icc (0 : ℝ) 1) (hd : ε ≤ δ) (hc : c ∈ Icc (0 : ℝ) 1) :
    m ≤ profile m ε δ c := by
  let x := z ε c
  have hx : 0 ≤ x := Real.sqrt_nonneg _
  have he2 : ε^2 ≤ 1 := by nlinarith [he.1, he.2]
  have hc2 : c^2 ≤ 1 := by nlinarith [hc.1, hc.2]
  have hx1 : x ≤ 1 := by
    apply Real.sqrt_le_one.mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr he2) (sub_nonneg.mpr hc2)]
  have hL : 0 < L m x := by
    have h := sub_nonneg.mpr hx1
    unfold L
    positivity
  have hL' : L m x ≤ 2 + x := by
    unfold L
    nlinarith [mul_nonneg hm.le hx]
  have hh : m*(1-x) ≤ m*(2+x)*(1-x) / L m x := by
    rw [le_div_iff₀ hL]
    nlinarith only [mul_le_mul_of_nonneg_left hL' (mul_nonneg hm.le (sub_nonneg.mpr hx1))]
  change m ≤ x + m*(2+x)*(1-x) / L m x + δ
  nlinarith [he.1, mul_nonneg (show 0 ≤ 1-m by linarith) hx]

private lemma impact {m R E J ε δ c : ℝ} (hm : 0 < m) (hm' : m < 1/2)
    (hR0 : 0 < R) (hE : 0 < E) (hc : c ∈ Icc (0 : ℝ) 1)
    (hd : m ≤ profile m ε δ c) (h : contact m R E J ε δ c) :
    |J| / E ≤ R / (1-m) := by
  have hA : 0 ≤ 1-c^2 := by nlinarith [hc.1, hc.2]
  have hd0 := hm.trans_le hd
  have hf : 0 < 1-2*m := by linarith
  have hm1 : 0 < 1-m := by linarith
  rw [← sq_le_sq₀ (by positivity : 0 ≤ |J| / E) (by positivity : 0 ≤ R / (1-m)),
    div_pow, sq_abs, h, div_pow]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  have hbound : (1-c^2)*(1-m)^2 ≤ profile m ε δ c ^ 2 + (1-2*m)*(1-c^2) := by
    nlinarith only [pow_le_pow_left₀ hm.le hd 2, sq_nonneg (m*c)]
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left hbound (sq_nonneg R)

private lemma margin {M R E J : ℝ} (hM : 0 < M) (hR : 2*M < R) (hE : 0 < E)
    (hi : |J| / E ≤ R / (1-M/R)) :
    (M/R*E)^2 ≤ gap M R E J ∧ (R ≤ 3*M → E^2 / 4 ≤ gap M R E J) := by
  let m := M/R
  have hR0 : 0 < R := by linarith
  have hm : 0 < m := div_pos hM hR0
  have hm' : m < 1/2 := by unfold m; rw [div_lt_iff₀ hR0]; linarith
  have h1 : 0 < 1-m := by linarith
  have hJ := (div_le_div_iff₀ hE h1).mp hi
  have hJ2 := pow_le_pow_left₀ (by positivity : 0 ≤ |J| * (1-m)) hJ 2
  rw [mul_pow, sq_abs, mul_pow] at hJ2
  by_cases h : R ≤ 3*M
  · have hlo : 1/3 ≤ m := by unfold m; rw [le_div_iff₀ hR0]; linarith
    have hprod : 2/9 ≤ m*(1-m) := by nlinarith
    have haux := mul_le_mul_of_nonneg_left hprod hR0.le
    have hRm : R*m = M := by unfold m; field_simp
    rw [← mul_assoc, hRm] at haux
    have hj : |J| ≤ (9/2)*M*E := by
      apply le_of_mul_le_mul_right _ h1
      nlinarith only [hJ, mul_le_mul_of_nonneg_right haux hE.le]
    have hj2 := pow_le_pow_left₀ (abs_nonneg J) hj 2
    rw [sq_abs] at hj2
    have hquarter : E^2/4 ≤ gap M R E J := by
      unfold gap V
      rw [max_eq_right h]
      have eq : (3*M - 2*M) / (3*M)^3 = 1 / (27*M^2) := by field_simp; ring
      rw [eq]
      field_simp
      nlinarith only [hj2]
    refine ⟨?_, fun _ => hquarter⟩
    exact le_trans (show (m*E)^2 ≤ E^2/4 by
      nlinarith only [pow_le_pow_left₀ (mul_pos hm hE).le
        (mul_le_mul_of_nonneg_right hm'.le hE.le) 2]) hquarter
  · refine ⟨?_, fun h' => (h h').elim⟩
    have hf : 0 < 1-2*m := by linarith
    have hV : V M (max R (3*M)) = (1-2*m)/R^2 := by
      rw [max_eq_left (le_of_not_ge h)]
      unfold V m
      field_simp
    unfold gap
    rw [hV]
    have hb : J^2 * ((1-2*m)/R^2) * (1-m)^2 ≤ E^2*(1-2*m) := by
      field_simp
      exact hJ2
    apply le_of_mul_le_mul_right _ (sq_pos_of_pos h1)
    change (m*E)^2 * (1-m)^2 ≤ _
    nlinarith only [hb, mul_le_mul_of_nonneg_left
      (show (1-m)^2 ≤ 1 by nlinarith) (sq_nonneg (m*E))]

theorem completeExterior (M R : ℝ) (hM : 0 < M) (hR : 2*M < R) :
    let m := M/R
    (∀ r : ℝ, R ≤ r → HasDerivAt (V M) (2*(3*M-r)/r^4) r ∧
      0 < V M r ∧ V M r ≤ V M (max R (3*M))) ∧
    (∀ E J : ℝ, 0 < E →
      (0 < gap M R E J → ∀ σ : ℝ, σ^2 = 1 → Arm M R E J σ) ∧
      ∀ ε δ c : ℝ, ε ∈ Icc (0 : ℝ) 1 → ε ≤ δ → c ∈ Icc (0 : ℝ) 1 →
        m ≤ profile m ε δ c ∧
        (contact m R E J ε δ c →
          |J| / E ≤ R / (1-m) ∧ (m*E)^2 ≤ gap M R E J ∧
          (R ≤ 3*M → E^2 / 4 ≤ gap M R E J))) ∧
    (∀ (q : ℝ → ℝ) (a b : ℝ), a < b → Continuous q →
      (∀ x ∉ Icc a b, q x = 0) → (∫ x in a..b, q x) < 0 →
      Integrable q ∧ (∫ x, q x) = (∫ x in a..b, q x) ∧ (∫ x, q x) < 0) := by
  intro m
  have hR0 : 0 < R := by linarith
  have hm : 0 < m := div_pos hM hR0
  have hm' : m < 1/2 := by unfold m; rw [div_lt_iff₀ hR0]; linarith
  refine ⟨potential hM hR, ?_, ?_⟩
  · intro E J hE
    refine ⟨fun hg _ hσ => exterior hM hR hE hg hσ, ?_⟩
    intro ε δ c he hd hc
    have h := lower_profile hm hm' he hd hc
    refine ⟨h, fun hcontact => ?_⟩
    have hi := impact hm hm' hR0 hE hc h hcontact
    exact ⟨hi, margin hM hR hE hi⟩
  · intro q a b hab hq hz hneg
    have hi := hq.integrable_of_hasCompactSupport
      (HasCompactSupport.of_support_subset_isCompact isCompact_Icc
        (Function.support_subset_iff'.mpr hz)) (μ := volume)
    have heq : (∫ x, q x) = ∫ x in a..b, q x := by
      rw [intervalIntegral.integral_of_le hab.le, ← integral_Icc_eq_integral_Ioc,
        setIntegral_eq_integral_of_forall_compl_eq_zero hz]
    exact ⟨hi, heq, heq.trans_lt hneg⟩

end
end SchwarzschildEscape


open Filter MeasureTheory Set
open scoped InnerProductSpace

namespace ExteriorBypass

noncomputable section

abbrev V := EuclideanSpace ℝ (Fin 3)

def impact (M S : ℝ) := Real.sqrt (M * S)

def leg (M S : ℝ) (e n : V) (t : ℝ) := (S * t) • e + (impact M S * (1 - t)) • n

def velocity (M S : ℝ) (e n : V) := S • e - impact M S • n

def speed (M : ℝ) (x v : V) :=
  let f := 1 - 2 * M / ‖x‖
  Real.sqrt (f * ‖v‖ ^ 2 + (1 - f) * (⟪x, v⟫_ℝ / ‖x‖) ^ 2) / f

def charge (M S : ℝ) (e n : V) (t : ℝ) := speed M (leg M S e n t) (velocity M S e n)

def cost (M S : ℝ) (e n : V) := ∫ t in (0 : ℝ)..1, charge M S e n t

def upper (M S : ℝ) := S + 13 / 2 * M + 3 / 2 * M * (Real.log S - Real.log M)

def LegBound (M S : ℝ) (e n : V) :=
  leg M S e n 0 = impact M S • n ∧ leg M S e n 1 = S • e ∧
  (∀ t ∈ Icc (0 : ℝ) 1,
    HasDerivAt (leg M S e n) (velocity M S e n) t ∧
    ‖leg M S e n t‖ ^ 2 = (S * t) ^ 2 + (impact M S * (1 - t)) ^ 2 ∧
    impact M S / 2 ≤ ‖leg M S e n t‖ ∧
    charge M S e n t ≤ ‖velocity M S e n‖ / (1 - 2 * M / ‖leg M S e n t‖)) ∧
  IntervalIntegrable (charge M S e n) volume 0 1 ∧ cost M S e n ≤ upper M S

-- Dimension, not a normalized cross product: this also handles parallel endpoints.
private lemma normal (e f : V) : ∃ n : V, ‖n‖ = 1 ∧ ⟪e, n⟫_ℝ = 0 ∧ ⟪f, n⟫_ℝ = 0 := by
  classical
  let K := Submodule.span ℝ ({e,f} : Set V)
  have hk : K ≠ ⊤ := by
    intro hh
    have h : Module.finrank ℝ K ≤ ({e,f} : Set V).toFinset.card := finrank_span_le_card _
    rw [hh, finrank_top, finrank_euclideanSpace_fin, Set.toFinset_insert] at h
    have hc := h.trans (Finset.card_insert_le _ _)
    simp at hc
  obtain ⟨w, hw, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (mt Submodule.orthogonal_eq_bot_iff.mp hk)
  refine ⟨‖w‖⁻¹ • w, ?_, ?_, ?_⟩
  · rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw0)]
  · rw [real_inner_smul_right, (K.mem_orthogonal w).mp hw e (Submodule.subset_span (by simp)), mul_zero]
  · rw [real_inner_smul_right, (K.mem_orthogonal w).mp hw f (Submodule.subset_span (by simp)), mul_zero]

private lemma geometry (M S t : ℝ) {e n : V} (he : ‖e‖ = 1) (hn : ‖n‖ = 1) (ho : ⟪e, n⟫_ℝ = 0) :
    HasDerivAt (leg M S e n) (velocity M S e n) t ∧
    ‖leg M S e n t‖ ^ 2 = (S * t) ^ 2 + (impact M S * (1 - t)) ^ 2 ∧
    ‖velocity M S e n‖ ^ 2 = S ^ 2 + impact M S ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · have x := hasDerivAt_id' t
    refine (((x.const_mul S).smul_const e).add
      ((((hasDerivAt_const t (1:ℝ)).sub x).const_mul (impact M S)).smul_const n)).congr_deriv ?_
    simp [velocity, sub_eq_add_neg]
  · unfold leg
    rw [norm_add_sq_real, real_inner_smul_left, real_inner_smul_right, ho]
    simp [norm_smul, he, hn, Real.norm_eq_abs, mul_pow, sq_abs]
  · unfold velocity
    rw [norm_sub_sq_real, real_inner_smul_left, real_inner_smul_right, ho]
    simp [norm_smul, he, hn, Real.norm_eq_abs, sq_abs]

private lemma speed_le {M : ℝ} {x : V} (v : V) (hm : 0 < M) (hr : 2*M < ‖x‖) :
    speed M x v ≤ ‖v‖ / (1 - 2 * M / ‖x‖) := by
  have hx : 0 < ‖x‖ := by linarith
  have hf : 0 < 1 - 2*M/‖x‖ := sub_pos.mpr ((div_lt_one hx).2 hr)
  have hi : |⟪x, v⟫_ℝ / ‖x‖| ≤ ‖v‖ := by
    rw [abs_div, abs_of_pos hx, div_le_iff₀ hx, mul_comm]
    exact abs_real_inner_le_norm x v
  have hs : (⟪x, v⟫_ℝ / ‖x‖)^2 ≤ ‖v‖ ^ 2 := by
    simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) hi 2
  apply div_le_div_of_nonneg_right _ hf.le
  apply Real.sqrt_le_iff.2
  refine ⟨norm_nonneg _, ?_⟩
  linarith only [mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ 2*M/‖x‖)]

private lemma affine_log (A B : ℝ) {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    (∫ t in a..b, A + B / t) = (b-a)*A + B * (Real.log b - Real.log a) := by
  have hz : (0 : ℝ) ∉ uIcc a b := by
    rw [uIcc_of_le hab]
    exact fun h => ha.not_ge h.1
  have hb := ha.trans_le hab
  have hi : IntervalIntegrable (fun t : ℝ => B * t⁻¹) volume a b := by
    apply ContinuousOn.intervalIntegrable
    exact continuousOn_const.mul (continuousOn_id.inv₀ (by intro t ht h; exact hz (h ▸ ht)))
  simp_rw [div_eq_mul_inv]
  rw [intervalIntegral.integral_add intervalIntegrable_const hi, intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, integral_inv hz, Real.log_div hb.ne' ha.ne', smul_eq_mul]

private lemma majorant {M S r d : ℝ} (hm : 0 < M) (hs : 4*M < S) (hr : 8*M < r)
    (hd : d ≤ S + M/2) : d / (1 - 2*M/r) ≤ S + M/2 + 3*M*S/r := by
  have hp : 0 < r := by linarith
  have hq : 0 < r - 2*M := by linarith
  have hS : 0 < S := by linarith
  have hf : 0 < 1 - 2*M/r := sub_pos.mpr ((div_lt_one hp).2 (by linarith))
  calc
    d / (1 - 2*M/r) = d + 2*M*d/(r-2*M) := by field_simp; ring
    _ ≤ _ := by
      apply add_le_add hd
      apply (div_le_div_iff₀ hq hp).2
      have hl : 2*d*r ≤ 3*S*(r-2*M) := by
        linarith only [mul_le_mul_of_nonneg_right (show d ≤ 9/8*S by linarith) hp.le,
          mul_le_mul_of_nonneg_left hr.le hS.le]
      linarith only [mul_le_mul_of_nonneg_left hl hm.le]

-- Separate the small interval nearest the common offset before integrating 1/t.
private lemma split_cost {M S : ℝ} {F : ℝ → ℝ} (hm : 0 < M) (hs : 0 < S)
    (hb : impact M S ≤ S) (hc : ContinuousOn F (Icc 0 1))
    (hnear : ∀ t ∈ Icc (0:ℝ) 1, F t ≤ S + M/2 + 6*M*S/impact M S)
    (hfar : ∀ t ∈ Ioc (0:ℝ) 1, F t ≤ S + M/2 + 3*M/t) :
    (∫ t in (0:ℝ)..1, F t) ≤ upper M S := by
  let a := impact M S / S
  have hp : 0 < impact M S := by unfold impact; positivity
  have ha : 0 < a := div_pos hp hs
  have ha1 : a ≤ 1 := (div_le_one hs).2 hb
  have i0 : IntervalIntegrable F volume 0 a := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le ha.le]
    exact hc.mono (Icc_subset_Icc le_rfl ha1)
  have i1 : IntervalIntegrable F volume a 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le ha1]
    exact hc.mono (Icc_subset_Icc ha.le le_rfl)
  have ip : IntervalIntegrable (fun t : ℝ => S + M/2 + 3*M/t) volume a 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le ha1]
    exact continuousOn_const.add (continuousOn_const.div continuousOn_id
      (fun t ht => (ha.trans_le ht.1).ne'))
  have h0 : (∫ t in (0:ℝ)..a, F t) ≤ ∫ _t in (0:ℝ)..a, S + M/2 + 6*M*S/impact M S :=
    intervalIntegral.integral_mono_on ha.le i0 intervalIntegrable_const
      (fun t ht => hnear t ⟨ht.1, ht.2.trans ha1⟩)
  have h1 : (∫ t in a..1, F t) ≤ ∫ t in a..1, S + M/2 + 3*M/t :=
    intervalIntegral.integral_mono_on ha1 i1 ip (fun t ht => hfar t ⟨ha.trans_le ht.1,ht.2⟩)
  rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at h0
  rw [affine_log _ _ ha ha1, Real.log_one] at h1
  have hlog : Real.log a = (Real.log M - Real.log S)/2 := by
    unfold a
    rw [Real.log_div hp.ne' hs.ne']
    unfold impact
    rw [Real.log_sqrt (by positivity), Real.log_mul hm.ne' hs.ne']
    ring
  have he : a * (6*M*S/impact M S) = 6*M := by unfold a; field_simp
  rw [hlog] at h1
  rw [← intervalIntegral.integral_add_adjacent_intervals i0 i1]
  unfold upper
  linarith only [he, h0, h1]

private lemma clearance {r S b t : ℝ} (hr : 0 ≤ r) (hb : 0 < b) (hbs : b ≤ S)
    (he : r ^ 2 = (S*t)^2 + (b*(1-t))^2) : b/2 ≤ r ∧ S*t ≤ r := by
  have hx : S*t ≤ r := by nlinarith only [hr, he, sq_nonneg (b*(1-t))]
  have hy : b*(1-t) ≤ r := by nlinarith only [hr, he, sq_nonneg (S*t)]
  refine ⟨?_, hx⟩
  rcases le_total t (1/2 : ℝ) with h | h
  · linarith only [hy, mul_le_mul_of_nonneg_left h hb.le]
  · linarith only [hx, hbs, mul_le_mul_of_nonneg_left h (hb.le.trans hbs)]

set_option maxHeartbeats 700000 in
private lemma leg_bound {M S : ℝ} {e n : V} (hm : 0 < M) (hs : 4*M < S)
    (hb : 16*M < impact M S) (he : ‖e‖ = 1) (hn : ‖n‖ = 1) (ho : ⟪e,n⟫_ℝ = 0) :
    LegBound M S e n := by
  have hS : 0 < S := by linarith
  have hp : 0 < impact M S := by linarith
  have hsq : impact M S ^ 2 = M * S := Real.sq_sqrt (by positivity)
  have hbs : impact M S ≤ S := by nlinarith
  have hd : ‖velocity M S e n‖ ≤ S + M/2 := by
    have hv := (geometry M S 0 he hn ho).2.2
    nlinarith only [hv, hsq, hS, hm, sq_nonneg M]
  have near (t : ℝ) := clearance (norm_nonneg _) hp hbs (geometry M S t he hn ho).2.1
  have h8 (t : ℝ) : 8*M < ‖leg M S e n t‖ := by linarith only [hb, (near t).1]
  have hr (t : ℝ) : 2*M < ‖leg M S e n t‖ := by linarith only [hm, h8 t]
  have hq (t : ℝ) : charge M S e n t ≤ S + M/2 + 3*M*S/‖leg M S e n t‖ :=
    (speed_le (velocity M S e n) hm (hr t)).trans (majorant hm hs (h8 t) hd)
  have hc : ContinuousOn (charge M S e n) (Icc 0 1) := by
    intro t _
    have hx : 0 < ‖leg M S e n t‖ := by linarith only [hm, hr t]
    have hf : 0 < 1 - 2*M/‖leg M S e n t‖ := sub_pos.mpr ((div_lt_one hx).2 (hr t))
    have hl := (geometry M S t he hn ho).1.continuousAt
    apply ContinuousAt.continuousWithinAt
    unfold charge speed
    fun_prop (disch := first | exact hx.ne' | exact hf.ne')
  refine ⟨by simp [leg], by simp [leg], ?_, ?_, ?_⟩
  · intro t _
    obtain ⟨ht, hs', _⟩ := geometry M S t he hn ho
    exact ⟨ht, hs', (near t).1, speed_le _ hm (hr t)⟩
  · apply ContinuousOn.intervalIntegrable
    rwa [uIcc_of_le zero_le_one]
  · apply split_cost hm hS hbs hc
    · intro t _
      have ht : 0 < ‖leg M S e n t‖ := by linarith only [hm, hr t]
      apply (hq t).trans
      apply add_le_add_right
      apply (div_le_div_iff₀ ht hp).2
      linarith only [mul_le_mul_of_nonneg_left (near t).1 (by positivity : 0 ≤ M*S)]
    · intro t ht
      have hx : 0 < ‖leg M S e n t‖ := by linarith only [hm, hr t]
      apply (hq t).trans
      apply add_le_add_right
      apply (div_le_div_iff₀ hx ht.1).2
      linarith only [mul_le_mul_of_nonneg_left (near t).2 hm.le]

theorem escapingTailBypass (M R C : ℝ) (hM : 0 < M) (hR : 2 * M < R) :
    ∀ᶠ S : ℝ in atTop,
      R < S ∧ R < impact M S / 2 ∧
      (∀ r ∈ Icc R S, 1 + 2 * M / r ≤ 1 / (1 - 2 * M / r)) ∧
      2 * upper M S + C < 2 * (∫ r in R..S, 1 + 2 * M / r) ∧
      ∀ e f : V, ‖e‖ = 1 → ‖f‖ = 1 → ∃ n : V, ‖n‖ = 1 ∧
        ⟪e, n⟫_ℝ = 0 ∧ ⟪f, n⟫_ℝ = 0 ∧ LegBound M S e n ∧ LegBound M S f n ∧
        cost M S e n + cost M S f n + C < 2 * (∫ r in R..S, 1 + 2 * M / r) := by
  have hr : 0 < R := by linarith
  filter_upwards [eventually_gt_atTop R, eventually_gt_atTop (256*M),
    eventually_gt_atTop ((2*R)^2/M), Real.tendsto_log_atTop.eventually
      (eventually_gt_atTop ((2*R+13*M+C-3*M*Real.log M+4*M*Real.log R)/M))]
    with S hs hs' hclear hgap
  have hp : 0 < S := hr.trans hs
  have h4 : 4*M < S := by linarith
  have h16 : 16*M < impact M S := by
    unfold impact
    rw [Real.lt_sqrt (by positivity)]
    nlinarith only [mul_lt_mul_of_pos_left hs' hM]
  have hbig : R < impact M S / 2 := by
    apply (lt_div_iff₀ (by norm_num : (0:ℝ)<2)).2
    unfold impact
    rw [Real.lt_sqrt (by positivity)]
    linarith only [(div_lt_iff₀ hM).1 hclear]
  have hcost : 2 * upper M S + C < 2 * (∫ r in R..S, 1 + 2 * M / r) := by
    rw [affine_log _ _ hr hs.le]
    unfold upper
    linarith only [(div_lt_iff₀ hM).1 hgap]
  refine ⟨hs, hbig, ?_, hcost, ?_⟩
  · intro r h
    have hpos := hr.trans_le h.1
    have hf := sub_pos.mpr ((div_lt_one hpos).2 (hR.trans_le h.1))
    apply (le_div_iff₀ hf).2
    nlinarith only [sq_nonneg (2*M/r)]
  · intro e f he hf
    obtain ⟨n, hn, hen, hfn⟩ := normal e f
    have h1 := leg_bound hM h4 h16 he hn hen
    have h2 := leg_bound hM h4 h16 hf hn hfn
    refine ⟨n, hn, hen, hfn, h1, h2, ?_⟩
    linarith only [hcost, h1.2.2.2.2, h2.2.2.2.2]

end

end ExteriorBypass


namespace SlabContact
noncomputable section
open DelayProfile CutIndex Set MeasureTheory Filter Topology
open scoped InnerProductSpace

/-- Exterior affine solution, retaining the actual radial, time and angular functions. -/
def Run (M R E J σ : ℝ) (r t φ : ℝ → ℝ) : Prop :=
  r 0 = R ∧ t 0 = 0 ∧ φ 0 = 0 ∧ Tendsto r atTop atTop ∧
    ∀ u : ℝ, 0 ≤ u →
      R + Real.sqrt (SchwarzschildEscape.gap M R E J) * u ≤ r u ∧ r u ≤ R + E*u ∧
      Real.sqrt (SchwarzschildEscape.gap M R E J) ≤ deriv r u ∧ deriv r u ≤ E ∧
      HasDerivAt r (Real.sqrt (E^2 - J^2 * SchwarzschildEscape.V M (r u))) u ∧
      HasDerivAt t (σ * E / (1 - 2*M / r u)) u ∧
      HasDerivAt φ (J / r u ^ 2) u ∧
      -(1 - 2*M / r u) * (deriv t u)^2 + (deriv r u)^2 / (1 - 2*M / r u) +
        r u ^ 2 * (deriv φ u)^2 = 0 ∧
      (0 < u → HasDerivAt (deriv r) (J^2 * (r u - 3*M) / r u ^ 4) u)

/-- A relative angular origin is the actual marked site; the plane orientation is external. -/
def Compatible (M R ε u : ℝ) (x : Site) (E J : ℝ) :=
  SchwarzschildEscape.contact (M/R) R E J ε (ε + (1-u)/u) |x.2.2.2|

def Escapes (M R ε u : ℝ) (x : Site) (σ : ℝ) :=
  x.1 = R ∧ ∀ E : ℝ, 0 < E →
    (∃ J : ℝ, Compatible M R ε u x E J) ∧
    ∀ J : ℝ, Compatible M R ε u x E J →
      |J| / E ≤ R / (1-M/R) ∧ (M/R*E)^2 ≤ SchwarzschildEscape.gap M R E J ∧
      (R ≤ 3*M → E^2 / 4 ≤ SchwarzschildEscape.gap M R E J) ∧
      ∃ r t φ, Run M R E J σ r t φ

/-- At large common radii, some pair of exterior legs strictly beats the elapsed
    Schwarzschild time, uniformly over the directions of the two crossings. -/
def Detour (M R ε : ℝ) (p : Record) :=
  ∀ (E₁ E₂ J₁ J₂ : ℝ) (r₁ t₁ φ₁ r₂ t₂ φ₂ : ℝ → ℝ), 0 < E₁ → 0 < E₂ →
    Compatible M R ε p.1 p.2.1 E₁ J₁ → Compatible M R ε p.1 p.2.2 E₂ J₂ →
    Run M R E₁ J₁ (-1) r₁ t₁ φ₁ → Run M R E₂ J₂ 1 r₂ t₂ φ₂ →
    ∀ᶠ S : ℝ in atTop, R < S ∧ R < ExteriorBypass.impact M S / 2 ∧
      ∃ u v : ℝ, 0 < u ∧ 0 < v ∧ r₁ u = S ∧ r₂ v = S ∧
        ∀ e f : ExteriorBypass.V, ‖e‖ = 1 → ‖f‖ = 1 → ∃ n : ExteriorBypass.V, ‖n‖ = 1 ∧
          ⟪e, n⟫_ℝ = 0 ∧ ⟪f, n⟫_ℝ = 0 ∧ ExteriorBypass.LegBound M S e n ∧
          ExteriorBypass.LegBound M S f n ∧
          ExteriorBypass.cost M S e n + ExteriorBypass.cost M S f n <
            ((mark M R ε p.1 p.2.2).1 + t₂ v) - ((mark M R ε p.1 p.2.1).1 + t₁ u)

/-- The formal line trace; no continuity across the two joins is needed. -/
def Q (U : Tube) : ℝ → ℝ := I.indicator (fun t => (η * U.H t).trace)

structure Assembly (M R T ε : ℝ) (G : Data) (p : Record) (U : Tube) : Prop where
  record : p ∈ records M R T ε G
  positive : 0 < p.1
  first : ∀ q ∈ records M R T ε G, p.1 ≤ q.1
  graph : achronal M R ε p.1 G
  linked : U ∈ fiber M R ε G p
  cuts : ∃ A B, chart M R ε p U A B
  past : Escapes M R ε p.1 p.2.1 (-1)
  future : Escapes M R ε p.1 p.2.2 1
  bypass : Detour M R ε p

def negativeLine (M R T ε : ℝ) (G : Data) :=
  ∃ p U, Assembly M R T ε G p U ∧ Integrable (Q U) ∧
    (∫ t, Q U t) = (∫ t in (0:ℝ)..1, (η * U.H t).trace) ∧
    (∫ t, Q U t) < 0 ∧ ∃ t ∈ I, (η * U.H t).trace < 0


end
end SlabContact
namespace SlabContact
noncomputable section
open Set Filter MeasureTheory
open scoped InnerProductSpace

theorem runElapsed {M R E J σ S : ℝ} {r t φ : ℝ → ℝ}
    (hM : 0 < M) (hR : 2*M < R) (hE : 0 < E) (hσ : σ^2 = 1)
    (run : Run M R E J σ r t φ) (hS : R < S) :
    ∃ u : ℝ, 0 < u ∧ r u = S ∧ (∫ x in R..S, 1 + 2*M / x) ≤ σ*t u := by
  obtain ⟨hr, ht, _, hlim, arm⟩ := run
  obtain ⟨b, hb, hsb⟩ := ((eventually_ge_atTop (0 : ℝ)).and
    (hlim.eventually (eventually_ge_atTop S))).exists
  have hc : ContinuousOn r (Icc 0 b) := fun w hw =>
    (arm w hw.1).2.2.2.2.1.continuousAt.continuousWithinAt
  obtain ⟨u, hu, hus⟩ := intermediate_value_Icc hb hc (show S ∈ Icc (r 0) (r b) from
    ⟨hr.symm ▸ hS.le, hsb⟩)
  refine ⟨u, lt_of_le_of_ne hu.1 (fun h => hS.ne (hr.symm.trans ((congrArg r h).trans hus))), hus, ?_⟩
  let F := fun x : ℝ => x + 2*M * Real.log x
  have hF (x : ℝ) (hx : 0 < x) : HasDerivAt F (1 + 2*M/x) x := by
    rw [div_eq_mul_inv]
    exact (hasDerivAt_id' x).add ((Real.hasDerivAt_log hx.ne').const_mul (2*M))
  have hR0 : 0 < R := by linarith
  have hi : ContinuousOn (fun x : ℝ => 1 + 2*M/x) (Icc R S) :=
    continuousOn_const.add (continuousOn_const.div continuousOn_id
      (fun _ hx => (hR0.trans_le hx.1).ne'))
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := F)
    (fun x hx => hF x (hR0.trans_le ((uIcc_of_le hS.le ▸ hx : x ∈ Icc R S).1)))
    (hi.intervalIntegrable_of_Icc hS.le)]
  let H := fun w => σ * t w - F (r w)
  have hD (w : ℝ) (hw : 0 ≤ w) : DifferentiableAt ℝ H w ∧ 0 ≤ deriv H w := by
    obtain ⟨hlo, _, _, hhi, dr, dt, _⟩ := arm w hw
    have hwr : 2*M < r w := hR.trans_le ((le_add_of_nonneg_right
      (mul_nonneg (Real.sqrt_nonneg _) hw)).trans hlo)
    have hw0 : 0 < r w := by linarith
    have dh := (dt.const_mul σ).sub ((hF (r w) hw0).comp w dr)
    refine ⟨dh.differentiableAt, ?_⟩
    change 0 ≤ deriv ((fun y => σ * t y) - F ∘ r) w
    rw [dh.deriv, sub_nonneg, ← dr.deriv, ← mul_div_assoc, ← mul_assoc, ← sq, hσ, one_mul]
    have hf : 0 < 1 - 2*M/r w := sub_pos.mpr ((div_lt_one hw0).mpr hwr)
    calc
      _ ≤ (1 + 2*M/r w) * E := mul_le_mul_of_nonneg_left hhi (by positivity)
      _ ≤ E / (1 - 2*M/r w) := by
        rw [le_div_iff₀ hf]
        nlinarith only [mul_nonneg hE.le (sq_nonneg (2*M/r w))]
  have hmono : MonotoneOn H (Ici 0) := monotoneOn_of_deriv_nonneg (convex_Ici _)
    (fun w hw => (hD w hw).1.continuousAt.continuousWithinAt)
    (fun w hw => (hD w (interior_subset hw)).1.differentiableWithinAt)
    (fun w hw => (hD w (interior_subset hw)).2)
  have h := hmono (mem_Ici.mpr le_rfl) (mem_Ici.mpr hu.1) hu.1
  simp only [H, ht, hr, hus, mul_zero] at h
  linarith only [h]

theorem runElapsedPos {M R E J σ S : ℝ} {r t φ : ℝ → ℝ}
    (hM : 0 < M) (hR : 2*M < R) (hE : 0 < E) (hσ : σ^2 = 1)
    (run : Run M R E J σ r t φ) (hS : R < S) :
    ∃ u : ℝ, 0 < u ∧ r u = S ∧ 0 < σ*t u ∧ (∫ x in R..S, 1 + 2*M / x) ≤ σ*t u := by
  obtain ⟨u, hu, hus, he⟩ := runElapsed hM hR hE hσ run hS
  refine ⟨u, hu, hus, lt_of_lt_of_le ?_ he, he⟩
  have hR0 : 0 < R := by linarith
  refine intervalIntegral.integral_pos hS (continuousOn_const.add
    (continuousOn_const.div continuousOn_id (fun _ hx => (hR0.trans_le hx.1).ne'))) ?_
    ⟨R, left_mem_Icc.mpr hS.le, by positivity⟩
  intro x hx
  have hx0 := hR0.trans hx.1
  positivity

theorem runDetour {M R ε : ℝ} {p : Record} (hM : 0 < M) (hR : 2*M < R)
    (bypass : ∀ᶠ S : ℝ in atTop,
      R < S ∧ R < ExteriorBypass.impact M S / 2 ∧
      (∀ r ∈ Icc R S, 1 + 2 * M / r ≤ 1 / (1 - 2 * M / r)) ∧
      2 * ExteriorBypass.upper M S + ((mark M R ε p.1 p.2.1).1 - (mark M R ε p.1 p.2.2).1) <
        2 * (∫ r in R..S, 1 + 2 * M / r) ∧
      ∀ e f : ExteriorBypass.V, ‖e‖ = 1 → ‖f‖ = 1 → ∃ n : ExteriorBypass.V, ‖n‖ = 1 ∧
        ⟪e, n⟫_ℝ = 0 ∧ ⟪f, n⟫_ℝ = 0 ∧ ExteriorBypass.LegBound M S e n ∧
        ExteriorBypass.LegBound M S f n ∧
        ExteriorBypass.cost M S e n + ExteriorBypass.cost M S f n +
          ((mark M R ε p.1 p.2.1).1 - (mark M R ε p.1 p.2.2).1) <
          2 * (∫ r in R..S, 1 + 2 * M / r)) : Detour M R ε p := by
  intro E₁ E₂ J₁ J₂ r₁ t₁ φ₁ r₂ t₂ φ₂ hE₁ hE₂ _ _ run₁ run₂
  filter_upwards [bypass] with S h
  obtain ⟨hS, hfar, _, _, legs⟩ := h
  obtain ⟨u, hu, hru, _, htu⟩ := runElapsedPos hM hR hE₁ (by norm_num) run₁ hS
  obtain ⟨v, hv, hrv, _, htv⟩ := runElapsedPos hM hR hE₂ (by norm_num) run₂ hS
  refine ⟨hS, hfar, u, v, hu, hv, hru, hrv, ?_⟩
  intro e f he hf
  obtain ⟨n, hn, hen, hfn, heLeg, hfLeg, hsum⟩ := legs e f he hf
  refine ⟨n, hn, hen, hfn, heLeg, hfLeg, ?_⟩
  linarith only [htu, htv, hsum]

end
end SlabContact

namespace SlabContact
noncomputable section
open DelayProfile CutIndex Set MeasureTheory Filter Topology

private lemma siteEscapes {M R ε u σ : ℝ} {x : Site} (hM : 0 < M) (hR : 2*M < R)
    (hε : ε ∈ Ioo (0:ℝ) 1) (hu : u ∈ Ioc (0:ℝ) 1) (hx : valid R x)
    (hr : x.1 = R) (hσ : σ^2 = 1) : Escapes M R ε u x σ := by
  have hR0 : 0 < R := by linarith
  have hm : 0 < M/R := div_pos hM hR0
  have hf : 0 < 1 - 2 * (M/R) := by
    rw [← mul_div_assoc]
    exact sub_pos.mpr ((div_lt_one hR0).mpr hR)
  have hc : |x.2.2.2| ∈ I := by
    refine ⟨abs_nonneg _, abs_le.mpr ⟨?_,?_⟩⟩ <;>
      nlinarith only [hx.2, sq_nonneg x.2.1, sq_nonneg x.2.2.1]
  have ha : 0 ≤ 1 - |x.2.2.2|^2 := by
    rw [sq_abs]
    nlinarith only [hx.2, sq_nonneg x.2.1, sq_nonneg x.2.2.1]
  have hδ : ε ≤ ε + (1-u)/u := le_add_of_nonneg_right (div_nonneg (sub_nonneg.mpr hu.2) hu.1.le)
  refine ⟨hr, ?_⟩
  intro E hE
  constructor
  · let d := SchwarzschildEscape.profile (M/R) ε (ε + (1-u)/u) |x.2.2.2|
    let z := R^2 * (1 - |x.2.2.2|^2) / (d^2 + (1 - 2*(M/R)) * (1 - |x.2.2.2|^2))
    have hz : 0 ≤ z := div_nonneg (mul_nonneg (sq_nonneg _) ha)
      (add_nonneg (sq_nonneg _) (mul_nonneg hf.le ha))
    refine ⟨Real.sqrt z * E, ?_⟩
    change (Real.sqrt z * E)^2 / E^2 = z
    rw [mul_pow, Real.sq_sqrt hz, mul_div_assoc, div_self (pow_ne_zero 2 hE.ne'), mul_one]
  · intro J hJ
    obtain ⟨arm, bounds⟩ := (SchwarzschildEscape.completeExterior M R hM hR).2.1 E J hE
    obtain ⟨hi, hg, hq⟩ := (bounds ε _ _ ⟨hε.1.le,hε.2.le⟩ hδ hc).2 hJ
    exact ⟨hi, hg, hq, arm ((sq_pos_of_pos (mul_pos hm hE)).trans_le hg) σ hσ⟩

private lemma extendContact {M R T ε : ℝ} {G : Data} (hM : 0 < M) (hR : 2*M < R)
    (hε : ε ∈ Ioo (0:ℝ) 1) (hit : negativeContact M R T ε G) : negativeLine M R T ε G := by
  obtain ⟨p,hp,hu,hfirst,hgraph,U,hU,A,B,hc,hneg,hpoint⟩ := hit
  have hr : p.1 ∈ Ioc (0:ℝ) 1 := ⟨hu,hp.1.2⟩
  have line : Assembly M R T ε G p U :=
    ⟨hp,hu,hfirst,hgraph,hU,⟨A,B,hc⟩,
     siteEscapes hM hR hε hr hp.2.2.1 hc.1 (by norm_num),
     siteEscapes hM hR hε hr hp.2.2.2.1 hc.2.1 (by norm_num),
     runDetour hM hR (ExteriorBypass.escapingTailBypass M R _ hM hR)⟩
  have hcont : Continuous (fun t => (η * U.H t).trace) :=
    (continuous_const.matrix_mul U.Hcont).matrix_trace
  have hi : Integrable (Q U) :=
    (integrable_indicator_iff measurableSet_Icc).mpr hcont.continuousOn.integrableOn_Icc
  have heq : (∫ t, Q U t) = (∫ t in (0:ℝ)..1, (η * U.H t).trace) := by
    unfold Q I
    rw [integral_indicator measurableSet_Icc, integral_Icc_eq_integral_Ioc,
      intervalIntegral.integral_of_le zero_le_one]
  exact ⟨p,U,line,hi,heq,heq.trans_lt hneg,hpoint⟩

theorem calibratedCompleteLine (M R T : ℝ) (hM : 0 < M) (hR : 2*M < R) (hT : 0 < T)
    (G : Data) (geo : Bridge M R T G) (arrived : G.causal (0,south R) (T,north R)) :
    (∀ ε ∈ Ioo (0:ℝ) 1, (records M R T ε G).Nonempty → negativeLine M R T ε G) ∧
    (delay M R T ∨ ∃ ε ∈ Ioo (0:ℝ) 1, ∃ s ∈ Ioc (0:ℝ) 1,
      W M R ε s = T ∧ negativeLine M R T ε G) ∧
    ((∀ ε ∈ Ioo (0:ℝ) 1, ∀ p U, Assembly M R T ε G p U →
      0 ≤ ∫ t, Q U t) → delay M R T) := by
  obtain ⟨first,alt,_⟩ := calibratedContact M R T hM hR hT G geo arrived
  refine ⟨fun ε hε hne => extendContact hM hR hε (first ε hε hne), ?_⟩
  rcases alt with hd | ⟨ε,hε,s,hs,he,hit⟩
  · exact ⟨Or.inl hd, fun _ => hd⟩
  have line := extendContact hM hR hε hit
  refine ⟨Or.inr ⟨ε,hε,s,hs,he,line⟩, ?_⟩
  intro avg
  obtain ⟨p,U,assembled,_,_,hneg,_⟩ := line
  exact (hneg.not_ge (avg ε hε p U assembled)).elim

end
end SlabContact
