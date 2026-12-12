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
