import Mathlib

noncomputable section
open Set
open scoped ContDiff
namespace Planar

abbrev Idx := Fin 4
abbrev E := Idx → ℝ
abbrev Form := Idx → Idx → ℝ

def η (i j : Idx) : ℝ := if i = j then (if i = 0 then -1 else 1) else 0

def quad (A : Form) (v : E) : ℝ := ∑ i, ∑ j, A i j * v i * v j

def D (i : Idx) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (Pi.single i 1)

-- Cartesian coordinates, h = g⁻¹. The output index is last.
def conn (g h : E → Form) (p : E) (i j k : Idx) : ℝ :=
  (∑ l, h p k l * (D i (fun x => g x j l) p + D j (fun x => g x i l) p -
    D l (fun x => g x i j) p)) / 2

-- Component d of [∇_a, ∇_b] ∂_c.
def riemann (g h : E → Form) (p : E) (a b c d : Idx) : ℝ :=
  D a (fun x => conn g h x b c d) p - D b (fun x => conn g h x a c d) p +
    ∑ k, (conn g h p b c k * conn g h p a k d - conn g h p a c k * conn g h p b k d)

def ricci (g h : E → Form) (p : E) (i j : Idx) : ℝ := ∑ k, riemann g h p k i j k

def scalar (g h : E → Form) (p : E) : ℝ := ∑ i, ∑ j, h p i j * ricci g h p i j

def einstein (g h : E → Form) (p : E) (i j : Idx) : ℝ :=
  ricci g h p i j - scalar g h p * g p i j / 2

-- Only the tested time band needs a common spatial bound. No gauge condition
-- is imposed to the future; the conclusion is vanishing curvature, not g = η.
open Filter Topology MeasureTheory

private abbrev pwTri := Idx → Idx → Idx → ℝ
private abbrev pwFour := Idx → Idx → Idx → Idx → ℝ

private structure PWMetric (g h : E → Form) : Prop where
  hg : ContDiff ℝ ∞ g
  hh : ContDiff ℝ ∞ h
  hsym : ∀ p i j, g p i j = g p j i
  hinv : ∀ p i j, (∑ k, g p i k * h p k j) = if i = j then 1 else 0

private def pwRaise (h A : Form) (i j : Idx) : ℝ :=
  ∑ k, ∑ l, h i k * h j l * A k l

private def pwS (g h : E → Form) (p : E) : Form := pwRaise (h p) (einstein g h p)

private def pwF (g h : E → Form) (p : E) (a b m n : Idx) : ℝ :=
  ∑ d, g p a d * riemann g h p m n b d

private def pwU (h : Form) (W : pwFour) (a b m n : Idx) : ℝ :=
  pwRaise h (fun i j => W i j m n) a b

private def pwL (Γ : pwTri) (W : pwFour) (a b c m n : Idx) : ℝ :=
  ∑ k, (Γ a m k * W b c k n + Γ a n k * W b c m k)

private def pwDH (h : E → Form) (p : E) (a i j : Idx) := D a (fun x => h x i j) p
private def pwDot (Γ : E → pwTri) (p : E) (a b c : Idx) := D 0 (fun x => Γ x a b c) p
private def pwK (g : E → Form) (T : ℝ) := closure {p : E | p 0 ∈ Icc 0 T ∧ g p ≠ η}
private def pwAt (t : ℝ) (p : E) : E := p + (t - p 0) • Pi.single 0 1
private def pwDiv (J : E → E) (p : E) : ℝ := ∑ a, D a (fun x => J x a) p
private def pwSq (t : ℝ) : ℝ := (max t 0)^2

private def pwWEC (h S : Form) : Prop :=
  (∀ i j, S i j = S j i) ∧ ∀ v : E, quad h v < 0 → 0 ≤ quad S v

private def pwCost (Γ : pwTri) (v : E) (S : Form) : ℝ :=
  ∑ a, ∑ b, ∑ c, (Γ a c a * S c b + Γ a c b * S a c) * v b

private def pwRad (p : E) : ℝ := 1 + ∑ i : Fin 3, (p i.succ)^2
private def pwCap (σ : ℝ) (p : E) := σ * pwRad p - p 0
private def pwV (σ : ℝ) (p : E) (i : Idx) : ℝ := if i = 0 then -1 else 2 * σ * p i
private def pwSp (S : Form) := ∑ i : Fin 3, S i.succ i.succ

private def pwCurrent (σ : ℝ) (S : E → Form) (p : E) (a : Idx) :=
  pwSq (pwCap σ p) * ∑ b, S p a b * pwV σ p b

private def pwSkew (W : pwFour) := ∀ a b m n, W a b m n = -W b a m n

-- Maxwell: the divergence and cyclic defects of the fixed (m,n) slice.
private def pwSource (Γ : pwTri) (U : pwFour) (c m n : Idx) : ℝ :=
  ∑ a, (pwL Γ U a a c m n - ∑ k, (Γ a k a * U k c m n + Γ a k c * U a k m n))

private def pwCurl (Γ : pwTri) (W : pwFour) (a b c m n : Idx) : ℝ :=
  pwL Γ W a b c m n + pwL Γ W b c a m n + pwL Γ W c a b m n

private def pwJmn (h : Form) (W : pwFour) (m n a : Idx) : ℝ :=
  let U := pwU h W
  ((if a = 0 then (∑ c, ∑ d, U c d m n * W c d m n) / 4 else 0) -
    ∑ c, U a c m n * W 0 c m n)

private def pwJ (h : Form) (W : pwFour) (a : Idx) : ℝ := ∑ m, ∑ n, pwJmn h W m n a

private def pwErrmn (h : Form) (dh Γ : pwTri) (W : pwFour) (m n : Idx) : ℝ :=
  let U := pwU h W
  ((∑ a, ∑ c, ∑ i, ∑ j,
      (dh 0 a i * h c j + h a i * dh 0 c j) * W i j m n * W a c m n) / 4 -
    (∑ c, pwSource Γ U c m n * W 0 c m n) -
    (∑ a, ∑ c, U a c m n * pwCurl Γ W a 0 c m n) / 2)

private def pwErr (h : Form) (dh Γ : pwTri) (W : pwFour) : ℝ :=
  ∑ m, ∑ n, pwErrmn h dh Γ W m n

private def pwFlux (τ : ℝ) (g h : E → Form) (p : E) (a : Idx) :=
  -pwSq (τ - p 0) * pwJ (h p) (pwF g h p) a
open scoped Matrix
private abbrev PMat := Matrix Idx Idx ℝ
private def pM (g : E → Form) (p : E) : PMat := Matrix.of (g p)
private def pD (i : Idx) (F : E → PMat) (p : E) : PMat :=
  Matrix.of fun a b => D i (fun x => F x a b) p
private def pSmooth (F : E → PMat) : Prop := ∀ a b, ContDiff ℝ ∞ (fun x => F x a b)
private def pΓ (g h : E → Form) (p : E) (i : Idx) : PMat :=
  Matrix.of fun a b => conn g h p i b a
private def pR (g h : E → Form) (p : E) (i j : Idx) : PMat :=
  Matrix.of fun a b => riemann g h p i j b a
private def pRC (R : Idx → Idx → PMat) : PMat :=
  Matrix.of fun i j => ∑ a, R a i a j
private def pQ (g h : E → Form) (p : E) (i a b : Idx) : PMat :=
  let Γ := pΓ g h p
  let R := pR g h p
  pD i (fun x => pR g h x a b) p + Γ i * R a b - R a b * Γ i -
    ∑ s, (Γ i s a • R s b + Γ i s b • R a s)

section
variable {g h : E → Form} {p : E} {T : ℝ}

private theorem pw_reg_D {f : E → ℝ} (hf : ContDiff ℝ ∞ f) (i : Idx) :
    ContDiff ℝ ∞ (D i f) :=
  (hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

private theorem pw_conn_smooth (hM : PWMetric g h) : ContDiff ℝ ∞ (conn g h) := by
  have hg := hM.hg
  have hh := hM.hh
  simp only [contDiff_pi] at hg hh ⊢
  intro i j k
  unfold conn
  apply ContDiff.div_const
  apply ContDiff.sum
  exact fun l _ => (hh k l).mul (((pw_reg_D (hg j l) i).add (pw_reg_D (hg i l) j)).sub
    (pw_reg_D (hg i j) l))

private theorem pw_R_smooth (hM : PWMetric g h) : ContDiff ℝ ∞ (riemann g h) := by
  have hc := pw_conn_smooth hM
  simp only [contDiff_pi] at hc ⊢
  intro a b c d
  unfold riemann
  refine ((pw_reg_D (hc b c d) a).sub (pw_reg_D (hc a c d) b)).add ?_
  apply ContDiff.sum
  exact fun k _ => ((hc b c k).mul (hc a k d)).sub ((hc a c k).mul (hc b k d))

private theorem pw_ricci_smooth (hM : PWMetric g h) : ContDiff ℝ ∞ (ricci g h) := by
  have hr := pw_R_smooth hM
  simp only [contDiff_pi] at hr ⊢
  intro i j
  unfold ricci
  apply ContDiff.sum
  exact fun k _ => hr k i j k

private theorem pw_S_smooth (hM : PWMetric g h) : ContDiff ℝ ∞ (pwS g h) := by
  have hg := hM.hg
  have hh := hM.hh
  have hr := pw_ricci_smooth hM
  simp only [contDiff_pi] at hg hh hr ⊢
  have hs : ContDiff ℝ ∞ (scalar g h) := by
    unfold scalar
    apply ContDiff.sum
    intro i _
    apply ContDiff.sum
    exact fun j _ => (hh i j).mul (hr i j)
  intro i j
  unfold pwS pwRaise einstein
  apply ContDiff.sum
  intro k _
  apply ContDiff.sum
  exact fun l _ => ((hh i k).mul (hh j l)).mul ((hr k l).sub ((hs.mul (hg k l)).div_const 2))

private theorem pw_F_smooth (hM : PWMetric g h) : ContDiff ℝ ∞ (pwF g h) := by
  have hg := hM.hg
  have hr := pw_R_smooth hM
  simp only [contDiff_pi] at hg hr ⊢
  intro a b m n
  unfold pwF
  apply ContDiff.sum
  exact fun d _ => (hg a d).mul (hr m n b d)

private theorem pw_DH_cont (hh : ContDiff ℝ ∞ h) : Continuous (pwDH h) := by
  simp only [contDiff_pi] at hh
  simp only [continuous_pi_iff]
  exact fun a i j => (pw_reg_D (hh i j) a).continuous

private theorem pw_dot_cont {Γ : E → pwTri} (hΓ : ContDiff ℝ ∞ Γ) : Continuous (pwDot Γ) := by
  simp only [contDiff_pi] at hΓ
  simp only [continuous_pi_iff]
  exact fun a b c => (pw_reg_D (hΓ a b c) 0).continuous

end

section
variable {g h : E → Form}

private theorem pD_mul {F G : E → PMat} (hF : pSmooth F) (hG : pSmooth G) (i : Idx) (p : E) :
    pD i (fun x => F x * G x) p = pD i F p * G p + F p * pD i G p := by
  ext a b
  have hf (k : Idx) := (hF a k).differentiable (by simp) p
  have hg (k : Idx) := (hG k b).differentiable (by simp) p
  simp only [pD, Matrix.of_apply, Matrix.add_apply, Matrix.mul_apply, D]
  rw [fderiv_fun_sum (A := fun k x => F x a k * G x k b) (fun k _ => (hf k).mul (hg k)),
    sum_apply, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [fderiv_fun_mul (hf k) (hg k)]
  simp only [add_apply, smul_apply, smul_eq_mul]
  ring

private theorem pD_comm {F : E → PMat} (hF : pSmooth F) (i j : Idx) (p : E) :
    pD i (pD j F) p = pD j (pD i F) p := by
  ext a b
  have hd := ((hF a b).fderiv_right (m := ∞) (by simp)).differentiable (by simp) p
  have he (v : E) := (hd.hasFDerivAt.clm_apply (hasFDerivAt_const v p)).fderiv
  simp only [pD, Matrix.of_apply, D, he, ContinuousLinearMap.comp_zero,
    zero_add, ContinuousLinearMap.flip_apply]
  exact ((hF a b).contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _

end

section
variable {g h : E → Form}

private theorem pInv (hM : PWMetric g h) (p : E) :
    pM g p * pM h p = 1 ∧ pM h p * pM g p = 1 ∧
    (pM g p)ᵀ = pM g p ∧ (pM h p)ᵀ = pM h p := by
  have hi : pM g p * pM h p = 1 := by
    ext i j
    rw [Matrix.mul_apply, Matrix.one_apply]
    exact hM.hinv p i j
  have hs : (pM g p)ᵀ = pM g p := by
    ext i j
    exact hM.hsym p j i
  refine ⟨hi, mul_eq_one_comm.mp hi, hs, ?_⟩
  have ht := congrArg Matrix.transpose hi
  rw [Matrix.transpose_mul, hs, Matrix.transpose_one] at ht
  calc
    (pM h p)ᵀ = (pM h p)ᵀ * (pM g p * pM h p) := by rw [hi, mul_one]
    _ = pM h p := by rw [← mul_assoc, ht, one_mul]

private theorem pTorsion (hM : PWMetric g h) (p : E) (i j k : Idx) :
    conn g h p i j k = conn g h p j i k := by
  have hsym : (fun x => g x i j) = fun x => g x j i := funext fun x => hM.hsym x i j
  unfold conn
  simp_rw [hsym, add_comm (D i (fun x => g x j _) p)]

private theorem pCompat (hM : PWMetric g h) (p : E) (i : Idx) :
    pD i (pM g) p = (pΓ g h p i)ᵀ * pM g p + pM g p * pΓ g h p i := by
  obtain ⟨hi, _, hs, _⟩ := pInv hM p
  let L : PMat := Matrix.of fun a b => (D i (fun x => g x b a) p +
    D b (fun x => g x i a) p - D a (fun x => g x i b) p) / 2
  have hΓ : pΓ g h p i = pM h p * L := by
    ext a b
    simp only [pΓ, pM, L, conn, Matrix.of_apply, Matrix.mul_apply,
      Finset.sum_div, mul_div_assoc]
  have hl : pM g p * pΓ g h p i = L := by rw [hΓ, ← mul_assoc, hi, one_mul]
  have ht := congrArg Matrix.transpose hl
  rw [Matrix.transpose_mul, hs] at ht
  rw [hl, ht]
  ext a b
  have hsym : (fun x => g x b a) = fun x => g x a b := funext fun x => hM.hsym x b a
  simp only [pD, pM, L, Matrix.of_apply, Matrix.transpose_apply, Matrix.add_apply, hsym]
  ring

private theorem pCompatH (hM : PWMetric g h) (p : E) (i : Idx) :
    pD i (pM h) p = -(pΓ g h p i * pM h p + pM h p * (pΓ g h p i)ᵀ) := by
  obtain ⟨hi, hi', _, _⟩ := pInv hM p
  have hg : pSmooth (pM g) := fun a b => contDiff_pi.mp (contDiff_pi.mp hM.hg a) b
  have hh : pSmooth (pM h) := fun a b => contDiff_pi.mp (contDiff_pi.mp hM.hh a) b
  have hm := pD_mul hg hh i p
  have hconst : (fun x => pM g x * pM h x) = fun _ => 1 := funext fun x => (pInv hM x).1
  rw [hconst, show pD i (fun _ => 1) p = 0 by ext; simp [pD, D], pCompat hM] at hm
  have he := congrArg (fun A : PMat => pM h p * A) hm
  simp only [mul_zero, mul_add, add_mul, mul_assoc, hi, mul_one] at he
  rw [← mul_assoc (pM h p) (pM g p), hi', one_mul,
    ← mul_assoc (pM h p) (pM g p), hi', one_mul] at he
  rw [eq_neg_iff_add_eq_zero]
  rw [add_comm, add_comm (pΓ g h p i * pM h p)]
  exact he.symm

end

section
variable {g h : E → Form}

private theorem pR_eq (g h : E → Form) (p : E) (a b : Idx) :
    pR g h p a b = pD a (fun x => pΓ g h x b) p - pD b (fun x => pΓ g h x a) p +
      pΓ g h p a * pΓ g h p b - pΓ g h p b * pΓ g h p a := by
  ext i j
  simp only [pR, pΓ, pD, Matrix.of_apply, Matrix.add_apply, Matrix.sub_apply,
    Matrix.mul_apply, riemann, Finset.sum_sub_distrib]
  simp_rw [mul_comm (conn g h p b j _), mul_comm (conn g h p a j _)]
  ring

private theorem pR_skew (g h : E → Form) (p : E) (a b : Idx) :
    pR g h p a b = -pR g h p b a := by
  rw [pR_eq, pR_eq]
  abel

private theorem pR_first (hM : PWMetric g h) (p : E) (a b c d : Idx) :
    riemann g h p a b c d + riemann g h p b c a d + riemann g h p c a b d = 0 := by
  have ht (i j : Idx) : (fun x => conn g h x i j d) = (fun x => conn g h x j i d) :=
    funext fun x => pTorsion hM x i j d
  have hs : (∑ k, (conn g h p b c k * conn g h p a k d - conn g h p a c k * conn g h p b k d)) +
      (∑ k, (conn g h p c a k * conn g h p b k d - conn g h p b a k * conn g h p c k d)) +
      (∑ k, (conn g h p a b k * conn g h p c k d - conn g h p c b k * conn g h p a k d)) = 0 := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro k _
    rw [pTorsion hM p b c k, pTorsion hM p c a k, pTorsion hM p a b k]
    ring
  rw [riemann, riemann, riemann, ht b c, ht c a, ht a b]
  linarith only [hs]

end

section
variable {g h : E → Form}

private theorem pwIB_smoothM {f : E → Form} (hf : ContDiff ℝ ∞ f) : pSmooth (pM f) :=
  fun a b => contDiff_pi.mp (contDiff_pi.mp hf a) b

private theorem pwIB_dCompat (hM : PWMetric g h) (p : E) (a b : Idx) :
    pD a (pD b (pM g)) p =
      (pD a (fun x => pΓ g h x b) p)ᵀ * pM g p + (pΓ g h p b)ᵀ * pD a (pM g) p +
      (pD a (pM g) p * pΓ g h p b + pM g p * pD a (fun x => pΓ g h x b) p) := by
  let G := pM g
  let L := fun x => pΓ g h x b
  let LT := fun x => (L x)ᵀ
  have hG : pSmooth G := pwIB_smoothM hM.hg
  have hL : pSmooth L := fun i j =>
    contDiff_pi.mp (contDiff_pi.mp (contDiff_pi.mp (pw_conn_smooth hM) b) j) i
  have hLT : pSmooth LT := fun i j => hL j i
  have hm {U V : E → PMat} (hU : pSmooth U) (hV : pSmooth V) :
      pSmooth (fun x => U x * V x) := by
    intro i j
    simp only [Matrix.mul_apply]
    exact ContDiff.sum fun k _ => (hU i k).mul (hV k j)
  have heq : pD b G = fun x => LT x * G x + G x * L x := funext fun x => pCompat hM x b
  rw [show pD b (pM g) = _ from heq]
  have hsum : pD a (fun x => LT x * G x + G x * L x) p =
      pD a (fun x => LT x * G x) p + pD a (fun x => G x * L x) p := by
    ext i j
    simp only [pD, Matrix.of_apply, Matrix.add_apply, D]
    rw [fderiv_fun_add (((hm hLT hG) i j).differentiable (by simp) p)
      (((hm hG hL) i j).differentiable (by simp) p)]
    rfl
  rw [hsum, pD_mul hLT hG, pD_mul hG hL]
  rfl

private theorem pR_metric (hM : PWMetric g h) (p : E) (a b : Idx) :
    (pR g h p a b)ᵀ * pM g p + pM g p * pR g h p a b = 0 := by
  have hc := sub_eq_zero.mpr (pD_comm (pwIB_smoothM hM.hg) a b p)
  rw [pwIB_dCompat hM p a b, pwIB_dCompat hM p b a, pCompat hM p a, pCompat hM p b] at hc
  rw [pR_eq, Matrix.transpose_sub, Matrix.transpose_add, Matrix.transpose_sub,
    Matrix.transpose_mul, Matrix.transpose_mul]
  refine Eq.trans ?_ hc
  noncomm_ring

private theorem pwIB_raised (hM : PWMetric g h) (p : E) (a b : Idx) :
    (pR g h p a b * pM h p)ᵀ = -(pR g h p a b * pM h p) := by
  obtain ⟨hGH, hHG, _, hT⟩ := pInv hM p
  have hm := congrArg (fun X => pM h p * X * pM h p) (pR_metric hM p a b)
  rw [mul_add, ← mul_assoc (pM h p) (pM g p), hHG, one_mul, add_mul,
    mul_assoc (pM h p) _ (pM h p), mul_assoc _ (pM g p), hGH, mul_one, mul_zero, zero_mul] at hm
  rw [Matrix.transpose_mul, hT]
  exact eq_neg_of_add_eq_zero_left hm

private theorem pQ_metric (hM : PWMetric g h) (p : E) (i a b : Idx) :
    (pQ g h p i a b * pM h p)ᵀ = -(pQ g h p i a b * pM h p) := by
  let R := fun x => pR g h x a b
  let H := pM h
  let G := pΓ g h p i
  let U := fun x => R x * H x
  have hR : pSmooth R := fun j k => contDiff_pi.mp (contDiff_pi.mp
    (contDiff_pi.mp (contDiff_pi.mp (pw_R_smooth hM) a) b) k) j
  have hU (x : E) : (U x)ᵀ = -U x := pwIB_raised hM x a b
  have hD : (pD i U p)ᵀ = -(pD i U p) := by
    ext j k
    have hs : (fun x => U x k j) = -(fun x => U x j k) :=
      funext fun x => congrArg (fun Y => Y j k) (hU x)
    simp only [Matrix.transpose_apply, pD, Matrix.of_apply, Matrix.neg_apply, D,
      hs, fderiv_neg, neg_apply]
  have ha : (pD i R p + G * R p - R p * G) * H p =
      pD i U p + G * U p + U p * Gᵀ := by
    unfold U H G
    rw [pD_mul hR (pwIB_smoothM hM.hh), pCompatH hM]
    noncomm_ring
  let T := ∑ s, (G s a • pR g h p s b + G s b • pR g h p a s)
  have ht : (T * H p)ᵀ = -(T * H p) := by
    unfold T H
    simp only [Finset.sum_mul, add_mul, smul_mul_assoc, Matrix.transpose_sum,
      Matrix.transpose_add, Matrix.transpose_smul, pwIB_raised hM, smul_neg, ← neg_add,
      Finset.sum_neg_distrib]
  change ((pD i R p + G * R p - R p * G - T) * H p)ᵀ = -((pD i R p + G * R p - R p * G - T) * H p)
  rw [sub_mul, ha, Matrix.transpose_sub, ht, Matrix.transpose_add, Matrix.transpose_add,
    hD, Matrix.transpose_mul G (U p), Matrix.transpose_mul (U p) Gᵀ, hU p, Matrix.transpose_transpose]
  noncomm_ring

end

section
variable {g h : E → Form}

private theorem pw_F_skew (hM : PWMetric g h) (p : E) (a b m n : Idx) :
    pwF g h p a b m n = -pwF g h p b a m n := by
  have hs : (pM g p * pR g h p m n)ᵀ + pM g p * pR g h p m n = 0 := by
    rw [Matrix.transpose_mul, (pInv hM p).2.2.1]
    exact pR_metric hM p m n
  have hba := congrArg (fun M : PMat => M b a) hs
  change pwF g h p a b m n + pwF g h p b a m n = 0 at hba
  exact eq_neg_of_add_eq_zero_left hba

private theorem pw_F_pair (hM : PWMetric g h) (p : E) (a b m n : Idx) :
    pwF g h p a b m n = pwF g h p m n a b := by
  have flip (i j k l : Idx) : pwF g h p i j k l = pwF g h p j i l k := by
    rw [pw_F_skew hM p i j k l]
    change -(pM g p * pR g h p k l) j i = (pM g p * pR g h p l k) j i
    rw [pR_skew g h p k l, Matrix.mul_neg, Matrix.neg_apply, neg_neg]
  have cyc (i j k l : Idx) : pwF g h p i j k l + pwF g h p i k l j + pwF g h p i l j k = 0 := by
    unfold pwF
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun d _ => ?_
    rw [← mul_add, ← mul_add, pR_first hM p k l j d, mul_zero]
  linarith only [cyc a b m n, cyc b a n m, cyc m n a b, cyc n m b a,
    flip a b m n, flip b n m a, flip m a b n, flip m b n a, flip m n a b, flip n a m b]

private theorem pw_ricci_symm (hM : PWMetric g h) (p : E) (a b : Idx) :
    ricci g h p a b = ricci g h p b a := by
  have lower (i j k l : Idx) : riemann g h p i j k l =
      ∑ r, h p l r * pwF g h p r k i j := by
    change (pR g h p i j) l k = (pM h p * (pM g p * pR g h p i j)) l k
    rw [← Matrix.mul_assoc, (pInv hM p).2.1, Matrix.one_mul]
  unfold ricci
  simp_rw [lower]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  have hs : h p j i = h p i j := congrArg (fun M : PMat => M i j) (pInv hM p).2.2.2
  rw [hs, pw_F_pair hM p i b j a]

private theorem pw_S_symm (hM : PWMetric g h) (p : E) (a b : Idx) :
    pwS g h p a b = pwS g h p b a := by
  unfold pwS pwRaise
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [mul_comm (h p a j) (h p b i)]
  unfold einstein
  rw [pw_ricci_symm hM p j i, hM.hsym p j i]

end

section
variable {g h : E → Form}

private theorem pQ_skew (g h : E → Form) (p : E) (i a b : Idx) :
    pQ g h p i a b = -pQ g h p i b a := by
  have hd : pD i (fun x => pR g h x a b) p = -pD i (fun x => pR g h x b a) p := by
    rw [show (fun x => pR g h x a b) = (fun x => -pR g h x b a) from funext fun x => pR_skew g h x a b]
    ext r s
    simp only [pD, Matrix.of_apply, Matrix.neg_apply, D, fderiv_fun_neg, neg_apply]
  have hs : (∑ s, (pΓ g h p i s a • pR g h p s b + pΓ g h p i s b • pR g h p a s)) =
      -∑ s, (pΓ g h p i s b • pR g h p s a + pΓ g h p i s a • pR g h p b s) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro s _
    rw [pR_skew g h p s b, pR_skew g h p a s, smul_neg, smul_neg]
    abel
  simp only [pQ]
  rw [hd, hs, pR_skew g h p a b, mul_neg, neg_mul]
  abel

private theorem pwsec_diff_four {F G H K : E → PMat}
    (hf : pSmooth F) (hg : pSmooth G) (hh : pSmooth H) (hk : pSmooth K) (i : Idx) (p : E) :
    pD i (fun x => F x - G x + H x - K x) p = pD i F p - pD i G p + pD i H p - pD i K p := by
  ext a b
  have f := (hf a b).differentiable (by simp) p
  have g := (hg a b).differentiable (by simp) p
  have h := (hh a b).differentiable (by simp) p
  have k := (hk a b).differentiable (by simp) p
  simp only [pD, Matrix.of_apply, Matrix.add_apply, Matrix.sub_apply, D]
  rw [fderiv_fun_sub ((f.fun_sub g).fun_add h) k, fderiv_fun_add (f.fun_sub g) h, fderiv_fun_sub f g]
  rfl

private theorem pwsec_Γ (hM : PWMetric g h) (i : Idx) : pSmooth (fun x => pΓ g h x i) := by
  intro a b
  exact contDiff_pi.mp (contDiff_pi.mp (contDiff_pi.mp (pw_conn_smooth hM) i) b) a

private theorem pwsec_dR (hM : PWMetric g h) (p : E) (i a b : Idx) :
    pD i (fun x => pR g h x a b) p =
      pD i (pD a (fun x => pΓ g h x b)) p - pD i (pD b (fun x => pΓ g h x a)) p +
      (pD i (fun x => pΓ g h x a) p * pΓ g h p b + pΓ g h p a * pD i (fun x => pΓ g h x b) p) -
      (pD i (fun x => pΓ g h x b) p * pΓ g h p a + pΓ g h p b * pD i (fun x => pΓ g h x a) p) := by
  have hd (s t : Idx) : pSmooth (pD s (fun x => pΓ g h x t)) := by
    intro r l
    exact ((pwsec_Γ hM t r l).fderiv_right (m := ∞) (by simp)).clm_apply
      (contDiff_const (c := (Pi.single s 1 : E)))
  have hm (s t : Idx) : pSmooth (fun x => pΓ g h x s * pΓ g h x t) := by
    intro r l
    simp only [Matrix.mul_apply]
    exact ContDiff.sum (f := fun k x => pΓ g h x s r k * pΓ g h x t k l)
      fun k _ => (pwsec_Γ hM s r k).mul (pwsec_Γ hM t k l)
  simp only [pR_eq]
  rw [pwsec_diff_four (hd a b) (hd b a) (hm a b) (hm b a),
    pD_mul (pwsec_Γ hM a) (pwsec_Γ hM b), pD_mul (pwsec_Γ hM b) (pwsec_Γ hM a)]

private def pwsec_slot (g h : E → Form) (p : E) (i a b : Idx) :=
  ∑ s, (pΓ g h p i s a • pR g h p s b + pΓ g h p i s b • pR g h p a s)

private theorem pwsec_slots (hM : PWMetric g h) (p : E) (i a b : Idx) :
    pwsec_slot g h p i a b + pwsec_slot g h p a b i + pwsec_slot g h p b i a = 0 := by
  have ht (r l s : Idx) : pΓ g h p r s l = pΓ g h p l s r := pTorsion hM p r l s
  simp only [pwsec_slot, ← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro s _
  rw [ht a i s, ht b i s, ht b a s, pR_skew g h p a s, pR_skew g h p b s,
    pR_skew g h p i s]
  simp only [smul_neg]
  abel

private theorem pQ_cyclic (hM : PWMetric g h) (p : E) (i a b : Idx) :
    pQ g h p i a b + pQ g h p a b i + pQ g h p b i a = 0 := by
  have he : ∀ u v w : Idx, pQ g h p u v w =
      pD u (fun x => pR g h x v w) p + pΓ g h p u * pR g h p v w -
      pR g h p v w * pΓ g h p u - pwsec_slot g h p u v w := fun _ _ _ => rfl
  rw [he, he, he, sub_add_sub_comm, sub_add_sub_comm, pwsec_slots hM, sub_zero]
  simp only [pwsec_dR hM]
  simp only [pR_eq]
  rw [pD_comm (pwsec_Γ hM b) i a, pD_comm (pwsec_Γ hM a) i b, pD_comm (pwsec_Γ hM i) a b]
  noncomm_ring

end

section

private theorem pBi_one (Q : Idx → Idx → Idx → PMat)
    (hq : ∀ i a b, Q i a b = -Q i b a) (hb : ∀ i a b, Q i a b + Q a b i + Q b i a = 0)
    (m n b : Idx) : (∑ a, Q a m n a b) = pRC (Q m) n b - pRC (Q n) m b := by
  simp only [pRC, Matrix.of_apply, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl (fun a _ => ?_)
  have H := congrArg (fun Z : PMat => Z a b) (hb a m n)
  rw [hq m n a] at H
  simp only [Matrix.add_apply, Matrix.neg_apply, Matrix.zero_apply] at H
  linarith only [H]

private theorem pBi_two (Q : Idx → Idx → Idx → PMat) (h : PMat)
    (hsk : ∀ i a b, (Q i a b * h)ᵀ = -(Q i a b * h))
    (hc : ∀ m n b, (∑ a, Q a m n a b) = pRC (Q m) n b - pRC (Q n) m b) (n : Idx) :
    2 * (∑ a, (pRC (Q a) * h) n a) = (pRC (Q n) * h).trace := by
  have shift (a : Idx) : (∑ m, (Q a m n * h) a m) = -(pRC (Q a) * h) n a := by
    simp only [pRC, Matrix.mul_apply, Matrix.of_apply, Finset.sum_mul]
    conv_rhs => rw [Finset.sum_comm, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro m _
    change (Q a m n * h) a m = -(Q a m n * h) m a
    exact congrArg (fun U : PMat => U m a) (hsk a m n)
  have trace (m : Idx) : (∑ a, (Q a m n * h) a m) =
      (pRC (Q m) * h) n m - (pRC (Q n) * h) m m := by
    simp only [Matrix.mul_apply]
    rw [Finset.sum_comm, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl (fun b _ => by rw [← Finset.sum_mul, hc, sub_mul])
  have e : (∑ a, ∑ m, (Q a m n * h) a m) = ∑ m, ∑ a, (Q a m n * h) a m := Finset.sum_comm
  simp only [shift, trace, Finset.sum_neg_distrib, Finset.sum_sub_distrib] at e
  change 2 * _ = ∑ m, (pRC (Q n) * h) m m
  linarith only [e]

end

section
variable {g h : E → Form}

private theorem pwRic_cancel (Γ : PMat) (R : Idx → Idx → PMat) (m b : Idx) :
    (∑ a, ((Γ * R a m - R a m * Γ -
      ∑ s, (Γ s a • R s m + Γ s m • R a s)) a b)) =
    -(Γᵀ * pRC R) m b - (pRC R * Γ) m b := by
  simp only [Matrix.sub_apply, Matrix.sum_apply, Matrix.add_apply, Matrix.smul_apply,
    smul_eq_mul, Matrix.mul_apply, Matrix.transpose_apply, pRC, Matrix.of_apply,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum, Finset.sum_mul]
  have hcancel : (∑ a, ∑ s, Γ a s * R a m s b) = (∑ a, ∑ s, Γ s a * R s m a b) :=
    Finset.sum_comm
  rw [hcancel, Finset.sum_comm (f := fun a s => Γ s m * R a s a b),
    Finset.sum_comm (f := fun a s => R a m a s * Γ s b)]
  abel

private theorem pwRic_Dsum {F : Idx → E → ℝ} (hF : ∀ a, ContDiff ℝ ∞ (F a)) (i : Idx) (p : E) :
    D i (fun x => ∑ a, F a x) p = ∑ a, D i (F a) p := by
  unfold D
  rw [fderiv_fun_sum (A := F) (fun a _ => (hF a).differentiable (by simp) p), sum_apply]

private theorem pRC_eq (hM : PWMetric g h) (p : E) (i : Idx) :
    pRC (pQ g h p i) = pD i (pM (ricci g h)) p -
      (pΓ g h p i)ᵀ * pM (ricci g h) p - pM (ricci g h) p * pΓ g h p i := by
  ext m b
  have hs (a : Idx) : ContDiff ℝ ∞ (fun x => riemann g h x a m b a) := by
    have := pw_R_smooth hM
    fun_prop
  have hd : pD i (pM (ricci g h)) p m b =
      ∑ a, pD i (fun x => pR g h x a m) p a b := pwRic_Dsum hs i p
  change (∑ a, pQ g h p i a m a b) = _
  rw [Matrix.sub_apply, Matrix.sub_apply, hd]
  simp only [pQ, add_sub_assoc, Matrix.add_apply]
  rw [Finset.sum_add_distrib]
  have he : pRC (pR g h p) = pM (ricci g h) p := rfl
  rw [pwRic_cancel, he]
  abel

private theorem pScalar_deriv (hM : PWMetric g h) (p : E) (i : Idx) :
    D i (scalar g h) p = (pRC (pQ g h p i) * pM h p).trace := by
  have hR : pSmooth (pM (ricci g h)) := by
    intro a b
    change ContDiff ℝ ∞ (fun x => ricci g h x a b)
    have := pw_ricci_smooth hM
    fun_prop
  have hh : pSmooth (pM h) := by
    intro a b
    exact contDiff_pi.mp (contDiff_pi.mp hM.hh a) b
  have htr : scalar g h = fun x => (pM (ricci g h) x * pM h x).trace := by
    funext x
    unfold scalar Matrix.trace
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Matrix.diag_apply, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun b _ => ?_
    have hsym : pM h x b a = pM h x a b :=
      congrArg (fun M : PMat => M a b) (pInv hM x).2.2.2
    rw [hsym, mul_comm]
    rfl
  have hdiag (a : Idx) : ContDiff ℝ ∞ (fun x => (pM (ricci g h) x * pM h x) a a) := by
    simp only [Matrix.mul_apply]
    exact ContDiff.sum fun b _ => (hR a b).mul (hh b a)
  have hd : D i (scalar g h) p =
      (pD i (fun x => pM (ricci g h) x * pM h x) p).trace := by
    rw [htr]
    exact pwRic_Dsum hdiag i p
  rw [hd, pD_mul hR hh, pCompatH hM, pRC_eq hM]
  simp only [mul_neg, mul_add, sub_mul, Matrix.trace_sub, Matrix.trace_add, Matrix.trace_neg,
    ← mul_assoc]
  rw [Matrix.trace_mul_cycle (pM (ricci g h) p) (pM h p) (pΓ g h p i)ᵀ]
  abel

end

section
variable {g h : E → Form}

private theorem pwBE_matrix (hM : PWMetric g h) (p : E) :
    pM (pwS g h) p = pM h p * (pM (ricci g h) p * pM h p) -
      (scalar g h p / 2) • pM h p := by
  have he : pM (einstein g h) p = pM (ricci g h) p - (scalar g h p / 2) • pM g p := by
    ext i j
    simp only [pM, Matrix.of_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, einstein]
    ring
  have hr : pM (pwS g h) p = pM h p * (pM (einstein g h) p * (pM h p)ᵀ) := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.transpose_apply, pM, Matrix.of_apply, pwS, pwRaise,
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
    ring
  obtain ⟨hinv,_,_,hs⟩ := pInv hM p
  rw [hr, hs, he, sub_mul, Matrix.smul_mul, hinv, mul_sub, Matrix.mul_smul, mul_one]

private theorem pwBE_product {F G : E → PMat} (hF : pSmooth F) (hG : pSmooth G) :
    pSmooth (fun x => F x * G x) := by
  intro a b
  simp only [Matrix.mul_apply]
  exact ContDiff.sum (fun i _ => (hF a i).mul (hG i b))

private theorem pwBE_deriv {F G : E → PMat} {r : E → ℝ} (hF : pSmooth F) (hG : pSmooth G)
    (hr : ContDiff ℝ ∞ r) (i : Idx) (p : E) :
    pD i (fun x => F x - (r x / 2) • G x) p = pD i F p -
      ((D i r p / 2) • G p + (r p / 2) • pD i G p) := by
  ext a b
  have h₁ := (hF a b).differentiable (by simp) p
  have h₂ := (hG a b).differentiable (by simp) p
  have h₃ := hr.differentiable (by simp) p
  have hd := h₁.hasFDerivAt.fun_sub ((h₃.hasFDerivAt.mul_const (2:ℝ)⁻¹).fun_mul h₂.hasFDerivAt)
  simp only [pD, Matrix.of_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.add_apply, D, div_eq_mul_inv]
  rw [hd.fderiv]
  simp only [sub_apply, add_apply, smul_apply, smul_eq_mul]
  ring

private theorem pwBE_cov (hM : PWMetric g h) (p : E) (i : Idx) :
    pD i (pM (pwS g h)) p + pΓ g h p i * pM (pwS g h) p + pM (pwS g h) p * (pΓ g h p i)ᵀ =
      pM h p * (pRC (pQ g h p i) * pM h p) - (D i (scalar g h) p / 2) • pM h p := by
  have hh : pSmooth (pM h) := fun a b => contDiff_pi.mp (contDiff_pi.mp hM.hh a) b
  have hr : pSmooth (pM (ricci g h)) := fun a b =>
    contDiff_pi.mp (contDiff_pi.mp (pw_ricci_smooth hM) a) b
  have hs : ContDiff ℝ ∞ (scalar g h) := by
    unfold scalar
    exact ContDiff.sum (fun a _ => ContDiff.sum (fun b _ => (hh a b).mul (hr a b)))
  have he : pM (pwS g h) = fun x => pM h x * (pM (ricci g h) x * pM h x) -
      (scalar g h x / 2) • pM h x := funext (pwBE_matrix hM)
  have hprod := pwBE_product hr hh
  rw [he, pwBE_deriv (pwBE_product hh hprod) hh hs, pD_mul hh hprod, pD_mul hr hh,
    pCompatH hM, pRC_eq hM]
  simp only [mul_sub, sub_mul, mul_add, add_mul, neg_mul, mul_neg, smul_neg,
    smul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_assoc]
  abel

private theorem pwBE_trace (hM : PWMetric g h) (p : E) (b : Idx) :
    (∑ a, (pM h p * (pRC (pQ g h p a) * pM h p) -
      (D a (scalar g h) p / 2) • pM h p) b a) = 0 := by
  have hcon := pBi_two (pQ g h p) (pM h p) (pQ_metric hM p)
    (pBi_one (pQ g h p) (pQ_skew g h p) (pQ_cyclic hM p))
  simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, Finset.sum_sub_distrib,
    sub_eq_zero]
  conv_lhs =>
    arg 2; ext a
    rw [Matrix.mul_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [← Finset.mul_sum, pScalar_deriv hM, ← hcon n]
  ring

private theorem pw_divS (hM : PWMetric g h) (p : E) (b : Idx) :
    (∑ a, D a (fun x => pwS g h x a b) p) =
      -(∑ a, ∑ k, (conn g h p a k a * pwS g h p k b + conn g h p a k b * pwS g h p a k)) := by
  rw [eq_neg_iff_add_eq_zero, ← Finset.sum_add_distrib]
  refine Eq.trans (Finset.sum_congr rfl fun a _ => ?_) (pwBE_trace hM p b)
  rw [← pwBE_cov hM p a, Matrix.add_apply, Matrix.add_apply, Matrix.mul_apply,
    Matrix.mul_apply, add_assoc, ← Finset.sum_add_distrib]
  congr 1
  · change D a (fun x => pwS g h x a b) p = D a (fun x => pwS g h x b a) p
    rw [show (fun x => pwS g h x a b) = (fun x => pwS g h x b a) from
      funext (fun x => pw_S_symm hM x a b)]
  · refine Finset.sum_congr rfl fun k _ => ?_
    simp only [pΓ, pM, Matrix.transpose_apply, Matrix.of_apply]
    rw [pw_S_symm hM p k a, pw_S_symm hM p b k]
    ring

end

section
variable {g h : E → Form}

private def pwLoCov (g h : E → Form) (p : E) (i a b : Idx) : PMat :=
  pD i (fun x => pR g h x a b) p + pΓ g h p i * pR g h p a b - pR g h p a b * pΓ g h p i

private theorem pwLo_cycle (hM : PWMetric g h) (p : E) (a b c : Idx) :
    pwLoCov g h p a b c + pwLoCov g h p b c a + pwLoCov g h p c a b = 0 := by
  let L := fun i j k : Idx => ∑ s, (conn g h p i j s • pR g h p s k + conn g h p i k s • pR g h p j s)
  have heq (i j k : Idx) : pwLoCov g h p i j k = pQ g h p i j k + L i j k :=
    (sub_add_cancel _ _).symm
  have hL : L a b c + L b c a + L c a b = 0 := by
    unfold L
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro s _
    rw [pTorsion hM p b a, pTorsion hM p c b, pTorsion hM p c a,
      pR_skew g h p b s, pR_skew g h p c s, pR_skew g h p a s]
    simp only [smul_neg]
    abel
  rw [heq, heq, heq]
  calc
    _ = (pQ g h p a b c + pQ g h p b c a + pQ g h p c a b) + (L a b c + L b c a + L c a b) := by abel
    _ = 0 := by rw [pQ_cyclic hM, hL, add_zero]

private theorem pwLo_d (hM : PWMetric g h) (p : E) (a b c m n : Idx) :
    D a (fun x => pwF g h x b c m n) p = pwL (conn g h p) (pwF g h p) a b c m n +
      (pM g p * pwLoCov g h p a b c) m n := by
  have hg : pSmooth (pM g) := by
    intro i j
    change ContDiff ℝ ∞ (fun x => g x i j)
    have := hM.hg
    fun_prop
  have hR : pSmooth (fun x => pR g h x b c) := by
    intro i j
    change ContDiff ℝ ∞ (fun x => riemann g h x b c j i)
    have := pw_R_smooth hM
    fun_prop
  have hA : pD a (fun x => pM g x * pR g h x b c) p =
      (pΓ g h p a)ᵀ * (pM g p * pR g h p b c) + (pM g p * pR g h p b c) * pΓ g h p a +
        pM g p * pwLoCov g h p a b c := by
    rw [pD_mul hg hR, pCompat hM, pwLoCov]
    noncomm_ring
  have hF (x : E) (i j : Idx) : pwF g h x b c i j = (pM g x * pR g h x b c) i j :=
    pw_F_pair hM x b c i j
  have hL : pwL (conn g h p) (pwF g h p) a b c m n =
      ((pΓ g h p a)ᵀ * (pM g p * pR g h p b c) + (pM g p * pR g h p b c) * pΓ g h p a) m n := by
    rw [pwL, Matrix.add_apply, Matrix.mul_apply, Matrix.mul_apply, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun s _ => ?_)
    rw [hF, hF, mul_comm (conn g h p a n s)]
    rfl
  rw [show (fun x => pwF g h x b c m n) = (fun x => (pM g x * pR g h x b c) m n) from
    funext (fun x => hF x m n), hL]
  exact congrArg (fun Z : PMat => Z m n) hA

private theorem pw_curlF (hM : PWMetric g h) (p : E) (a b c m n : Idx) :
    D a (fun x => pwF g h x b c m n) p + D b (fun x => pwF g h x c a m n) p +
      D c (fun x => pwF g h x a b m n) p =
    pwL (conn g h p) (pwF g h p) a b c m n + pwL (conn g h p) (pwF g h p) b c a m n +
      pwL (conn g h p) (pwF g h p) c a b m n := by
  have hz := congrArg (fun A : PMat => (pM g p * A) m n) (pwLo_cycle hM p a b c)
  simp only [Matrix.mul_add, Matrix.add_apply, mul_zero, Matrix.zero_apply] at hz
  rw [pwLo_d hM, pwLo_d hM, pwLo_d hM]
  linarith only [hz]

end

section
variable {g h : E → Form}

private theorem pw_U_eq (hM : PWMetric g h) (p : E) (a c m n : Idx) :
    pwU (h p) (pwF g h p) a c m n = (pR g h p m n * pM h p) a c := by
  have e : pwU (h p) (pwF g h p) a c m n =
      (pM h p * ((pM g p * pR g h p m n) * (pM h p)ᵀ)) a c := by
    rw [pwU, pwRaise, Matrix.mul_apply]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Matrix.mul_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    rw [mul_assoc, mul_comm (h p c j)]
    rfl
  rw [e, ← Matrix.mul_assoc, ← Matrix.mul_assoc, (pInv hM p).2.1, one_mul, (pInv hM p).2.2.2]

private theorem pwHi_d (hM : PWMetric g h) (p : E) (a c m n : Idx) :
    D a (fun x => pwU (h x) (pwF g h x) a c m n) p =
      (pQ g h p a m n * pM h p) a c + (pwL (conn g h p) (pwU (h p) (pwF g h p)) a a c m n -
        ∑ k, (conn g h p a k a * pwU (h p) (pwF g h p) k c m n +
          conn g h p a k c * pwU (h p) (pwF g h p) a k m n)) := by
  have hh : pSmooth (pM h) := by
    intro i j
    change ContDiff ℝ ∞ (fun x => h x i j)
    have := hM.hh
    fun_prop
  have hR : pSmooth (fun x => pR g h x m n) := by
    intro i j
    change ContDiff ℝ ∞ (fun x => riemann g h x m n j i)
    have := pw_R_smooth hM
    fun_prop
  let L := ∑ k, (pΓ g h p a k m • pR g h p k n + pΓ g h p a k n • pR g h p m k)
  let U := pR g h p m n * pM h p
  have hA : pD a (fun x => pR g h x m n * pM h x) p =
      pQ g h p a m n * pM h p +
        (L * pM h p - (pΓ g h p a * U + U * (pΓ g h p a)ᵀ)) := by
    rw [pD_mul hR hh, pCompatH hM]
    change _ = (pD a (fun x => pR g h x m n) p + pΓ g h p a * pR g h p m n -
      pR g h p m n * pΓ g h p a - L) * pM h p + _
    unfold U
    noncomm_ring
  have hL : pwL (conn g h p) (pwU (h p) (pwF g h p)) a a c m n = (L * pM h p) a c := by
    unfold L
    rw [pwL, Finset.sum_mul, Matrix.sum_apply]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    rw [pw_U_eq hM, pw_U_eq hM, add_mul, smul_mul_assoc, smul_mul_assoc]
    rfl
  have hΓ : (∑ k, (conn g h p a k a * pwU (h p) (pwF g h p) k c m n +
          conn g h p a k c * pwU (h p) (pwF g h p) a k m n)) =
      (pΓ g h p a * U + U * (pΓ g h p a)ᵀ) a c := by
    rw [Matrix.add_apply, Matrix.mul_apply, Matrix.mul_apply, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    rw [pw_U_eq hM, pw_U_eq hM, mul_comm (conn g h p a k c)]
    rfl
  rw [show (fun x => pwU (h x) (pwF g h x) a c m n) =
    (fun x => (pR g h x m n * pM h x) a c) from funext (fun x => pw_U_eq hM x a c m n), hL, hΓ]
  exact congrArg (fun Z : PMat => Z a c) hA

private theorem pw_divU (hM : PWMetric g h) (p : E) (hr : ∀ᶠ x in 𝓝 p, ricci g h x = 0)
    (c m n : Idx) :
    (∑ a, D a (fun x => pwU (h x) (pwF g h x) a c m n) p) =
      ∑ a, (pwL (conn g h p) (pwU (h p) (pwF g h p)) a a c m n -
        ∑ k, (conn g h p a k a * pwU (h p) (pwF g h p) k c m n +
          conn g h p a k c * pwU (h p) (pwF g h p) a k m n)) := by
  have h₀ : pM (ricci g h) p = 0 := by
    rw [pM, hr.self_of_nhds]
    rfl
  have hrc (i : Idx) : pRC (pQ g h p i) = 0 := by
    rw [pRC_eq hM, h₀, mul_zero, zero_mul, sub_zero, sub_zero]
    apply Matrix.ext
    intro j k
    have he : (fun x => ricci g h x j k) =ᶠ[𝓝 p] (fun _ => (0 : ℝ)) := by
      filter_upwards [hr] with x hx using congrArg (fun A : Form => A j k) hx
    change D i (fun x => ricci g h x j k) p = 0
    rw [D, he.fderiv_eq]
    simp
  have hz : (∑ a, (pQ g h p a m n * pM h p) a c) = 0 := by
    simp only [Matrix.mul_apply]
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro k _
    rw [← Finset.sum_mul, pBi_one _ (pQ_skew g h p) (pQ_cyclic hM p), hrc, hrc,
      Matrix.zero_apply, Matrix.zero_apply, sub_self, zero_mul]
  simp_rw [pwHi_d hM]
  rw [Finset.sum_add_distrib, hz, zero_add]

end

section
variable {g h : E → Form} {p : E} {T : ℝ}

private theorem pw_inact_D {f : E → ℝ} {c : ℝ} (hf : ∀ᶠ x in 𝓝 p, f x = c) (i : Idx) :
    D i f p = 0 := by
  have he : f =ᶠ[𝓝 p] fun _ => c := hf
  rw [D, he.fderiv_eq]
  simp

private theorem pw_inactive (hM : PWMetric g h) (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hp : p 0 ≤ 0 ∨ p 0 < T ∧ p ∉ pwK g T) :
    h p = η ∧ pwDH h p = 0 ∧ conn g h p = 0 ∧ pwDot (conn g h) p = 0 ∧
    pwS g h p = 0 ∧ pwF g h p = 0 := by
  let A : Set E := {x | h x = η ∧ pwDH h x = 0 ∧ conn g h x = 0 ∧
    pwDot (conn g h) x = 0 ∧ pwS g h x = 0 ∧ pwF g h x = 0}
  have hlocal (x : E) (hg : ∀ᶠ y in 𝓝 x, g y = η) : x ∈ A := by
    have hh : ∀ᶠ y in 𝓝 x, h y = η := by
      filter_upwards [hg] with y hy
      funext i j
      have hi := hM.hinv y i j
      simp only [hy, η, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true] at hi
      unfold η
      split_ifs at hi ⊢ <;> simp only [one_mul, neg_one_mul] at hi <;> linarith only [hi]
    have hc : ∀ᶠ y in 𝓝 x, conn g h y = 0 := by
      filter_upwards [hg.eventually_nhds] with y hy
      have hd (i j k : Idx) : D i (fun z => g z j k) y = 0 :=
        pw_inact_D (c := η j k) (hy.mono fun z hz => by rw [hz]) i
      funext i j k
      simp [conn, hd]
    have hd (i a b c : Idx) : D i (fun z => conn g h z a b c) x = 0 :=
      pw_inact_D (c := 0) (hc.mono fun z hz => by rw [hz]; rfl) i
    have hr : riemann g h x = 0 := by
      funext a b c d
      simp [riemann, hd, hc.self_of_nhds]
    refine ⟨hh.self_of_nhds, ?_, hc.self_of_nhds, ?_, ?_, ?_⟩
    · funext a i j
      exact pw_inact_D (f := fun z => h z i j) (c := η i j)
        (hh.mono fun z hz => by rw [hz]) a
    · funext a b c
      exact hd 0 a b c
    · funext i j
      simp [pwS, pwRaise, einstein, scalar, ricci, hr]
    · funext a b m n
      simp [pwF, hr]
  rcases hp with hp | ⟨ht, hk⟩
  · have hclosed : IsClosed A := by
      simp only [A, ofPred_and]
      exact (isClosed_eq hM.hh.continuous continuous_const).inter
        ((isClosed_eq (pw_DH_cont hM.hh) continuous_const).inter
        ((isClosed_eq (pw_conn_smooth hM).continuous continuous_const).inter
        ((isClosed_eq (pw_dot_cont (pw_conn_smooth hM)) continuous_const).inter
        ((isClosed_eq (pw_S_smooth hM).continuous continuous_const).inter
        (isClosed_eq (pw_F_smooth hM).continuous continuous_const)))))
    let L : ℝ → E := fun t => p + t • Pi.single 0 1
    have hl : Tendsto L (𝓝[<] 0) (𝓝 p) := by
      have hl' : Continuous L := by unfold L; fun_prop
      simpa [L] using hl'.continuousWithinAt (x := 0) (s := Iio 0) |>.tendsto
    apply hclosed.mem_of_tendsto hl
    filter_upwards [self_mem_nhdsWithin] with t ht
    have hn : L t 0 < 0 := by
      change t < 0 at ht
      simpa [L] using add_neg_of_nonpos_of_neg hp ht
    apply hlocal
    filter_upwards [(continuous_apply 0).continuousAt.eventually (gt_mem_nhds hn)] with y hy
    exact hpast y hy.le
  · apply hlocal
    filter_upwards [(continuous_apply 0).continuousAt.eventually (gt_mem_nhds ht),
      (show IsClosed (pwK g T) from isClosed_closure).isOpen_compl.mem_nhds hk] with y hy hyk
    rcases le_or_gt (y 0) 0 with hy0 | hy0
    · exact hpast y hy0
    · by_contra hn
      exact hyk (subset_closure ⟨⟨hy0.le, hy.le⟩, hn⟩)

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem pw_int_congr {J F : E → E} (he : J =ᶠ[𝓝 p] F) : pwDiv J p = pwDiv F p := by
  refine Finset.sum_congr rfl fun i _ => ?_
  have hd : (fun x => J x i) =ᶠ[𝓝 p] (fun x => F x i) := he.mono fun x hx => congrFun hx i
  rw [D, D, hd.fderiv_eq]

private theorem pw_int_global {J : E → E} (hJ : ContDiff ℝ 1 J) (hc : HasCompactSupport J)
    (hs : ∀ p, J p ≠ 0 → 0 ≤ pwDiv J p) (p : E) : pwDiv J p = 0 := by
  have hd (i : Idx) : ContDiff ℝ 1 (fun x => J x i) := contDiff_pi.mp hJ i
  have hk (i : Idx) : HasCompactSupport (fun x => J x i) :=
    hc.comp_left (g := fun v : E => v i) rfl
  have hD (i : Idx) : Continuous (D i (fun x => J x i)) :=
    ((hd i).continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hi (i : Idx) : Integrable (D i (fun x => J x i)) :=
    (hD i).integrable_of_hasCompactSupport ((hk i).fderiv_apply ℝ _)
  have hz (i : Idx) : (∫ x, D i (fun y => J y i) x) = 0 := by
    simpa [D] using integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
      (μ := volume) (f := fun _ => (1 : ℝ)) (g := fun x => J x i) (v := Pi.single i 1)
      (by simp) (by simpa only [one_mul] using! hi i)
      (by simpa using (hd i).continuous.integrable_of_hasCompactSupport (μ := volume) (hk i))
      (fun _ _ => differentiableAt_const _) (fun x _ => (hd i).differentiable one_ne_zero x)
  have hcont : Continuous (pwDiv J) := continuous_finsetSum _ fun i _ => hD i
  have hint : Integrable (pwDiv J) := integrable_finsetSum _ fun i _ => hi i
  have hn : 0 ≤ pwDiv J := by
    intro x
    change 0 ≤ pwDiv J x
    by_contra! hneg
    have he : J =ᶠ[𝓝 x] (0 : E → E) := by
      filter_upwards [hcont.continuousAt.eventually (gt_mem_nhds hneg)] with y hy
      exact by_contra fun h => not_lt_of_ge (hs y h) hy
    rw [pw_int_congr he] at hneg
    simp [pwDiv, D] at hneg
  by_contra hp
  have hpos := integral_pos_of_integrable_nonneg_nonzero hcont hint hn hp
  rw [show (∫ x, pwDiv J x) = 0 by
    unfold pwDiv
    rw [integral_finsetSum _ fun i _ => hi i]
    simp [hz]] at hpos
  exact lt_irrefl _ hpos

private theorem pw_integral {J : E → E} (hJ : ContDiff ℝ 1 J) (hK : IsCompact K)
    (hτ : τ < T) (hpast : ∀ p : E, p 0 ≤ 0 → J p = 0)
    (hout : ∀ p : E, p 0 < T → p ∉ K → J p = 0)
    (htop : ∀ p : E, p 0 ∈ Ioo τ T → J p = 0)
    (hsign : ∀ p ∈ K, p 0 ∈ Ioo 0 T → 0 ≤ pwDiv J p) :
    ∀ p : E, p 0 < T → pwDiv J p = 0 := by
  let F := fun p : E => if p 0 < T then J p else 0
  have hlo {p : E} (hp : p 0 < T) : F =ᶠ[𝓝 p] J := by
    filter_upwards [(continuous_apply (0 : Idx)).continuousAt.eventually (gt_mem_nhds hp)]
      with x hx using ite_eq_left hx
  have hF : ContDiff ℝ 1 F := by
    rw [contDiff_iff_contDiffAt]
    intro p
    by_cases hp : p 0 < T
    · exact hJ.contDiffAt.congr_of_eventuallyEq (hlo hp)
    refine (contDiffAt_const (c := (0 : E))).congr_of_eventuallyEq ?_
    filter_upwards [(continuous_apply (0 : Idx)).continuousAt.eventually
      (lt_mem_nhds (hτ.trans_le (le_of_not_gt hp)))] with x hx
    exact ite_eq_right_iff.mpr fun h => htop x ⟨hx, h⟩
  have hsub {p : E} (hp : F p ≠ 0) : p ∈ K ∧ p 0 ∈ Ioo 0 T := by
    have hT : p 0 < T := by_contra fun h => hp (ite_eq_right h)
    have hj : J p ≠ 0 := by simpa [F, hT] using hp
    exact ⟨by_contra fun h => hj (hout p hT h), lt_of_not_ge fun h => hj (hpast p h), hT⟩
  have hc : HasCompactSupport F :=
    HasCompactSupport.of_support_subset_isCompact hK fun _ hp => (hsub hp).1
  intro p hp
  rw [← pw_int_congr (hlo hp)]
  apply pw_int_global hF hc
  intro x hx
  obtain ⟨hk, ht⟩ := hsub hx
  rw [pw_int_congr (hlo ht.2)]
  exact hsign x hk ht

end

section

private theorem pw_sq_deriv (t : ℝ) : HasDerivAt pwSq (2 * max t 0) t := by
  rcases lt_trichotomy t 0 with ht | rfl | ht
  · rw [max_eq_right ht.le, mul_zero]
    refine (hasDerivAt_const t (0 : ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds ht] with x hx
    simp [pwSq, max_eq_right (le_of_lt hx)]
  · have hs : slope pwSq 0 = fun x => max x 0 := by
      funext x
      rw [slope_def_field]
      rcases le_or_gt x 0 with hx | hx
      · simp [pwSq, max_eq_right hx]
      · simp [pwSq, max_eq_left hx.le, sq, hx.ne']
    rw [hasDerivAt_iff_tendsto_slope, hs, max_self, mul_zero]
    exact ((continuous_id.max continuous_const).tendsto (0 : ℝ) |>.mono_left
      nhdsWithin_le_nhds) |>.trans (by simp)
  · rw [max_eq_left ht.le]
    have hd : HasDerivAt (fun x : ℝ => x ^ 2) (2 * t) t := by
      simpa [Pi.pow_def] using (hasDerivAt_id' t).pow 2
    refine hd.congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds ht] with x hx
    simp [pwSq, max_eq_left (le_of_lt hx)]

private theorem pw_sq_c1 : ContDiff ℝ 1 pwSq := by
  refine contDiff_one_iff_deriv.mpr ⟨fun t => (pw_sq_deriv t).differentiableAt, ?_⟩
  rw [show deriv pwSq = fun t => 2 * max t 0 from funext fun t => (pw_sq_deriv t).deriv]
  fun_prop

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem pw_tube {X V : Type} [TopologicalSpace X] [NormedAddCommGroup V]
    [NormedSpace ℝ V] [FiniteDimensional ℝ V] {K : Set X} (hK : IsCompact K)
    (P : ℝ → X → V → Prop) (ho : IsOpen {z : ℝ × X × V | P z.1 z.2.1 z.2.2})
    (hz : ∀ x ∈ K, ∀ v : V, ‖v‖ = 1 → P 0 x v)
    (hs : ∀ t x v, ∀ r : ℝ, 0 < r → P t x (r • v) → P t x v) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∀ x ∈ K, ∀ v : V, v ≠ 0 → P t x v := by
  have hc := hK.prod (isCompact_sphere (0 : V) 1)
  have hsub : ({0} : Set ℝ) ×ˢ (K ×ˢ Metric.sphere (0 : V) 1) ⊆
      {z : ℝ × X × V | P z.1 z.2.1 z.2.2} := by
    rintro ⟨t, x, v⟩ ⟨ht, hx, hv⟩
    change t = 0 at ht
    subst t
    exact hz x hx v (by simpa [Metric.mem_sphere] using hv)
  obtain ⟨u, w, hu, _, hu₀, hw, h⟩ := generalized_tube_lemma isCompact_singleton hc ho hsub
  filter_upwards [hu.mem_nhds (hu₀ rfl)] with t ht x hx v hv
  apply hs t x v ‖v‖⁻¹ (inv_pos.mpr (norm_pos_iff.mpr hv))
  refine h (show (t, x, ‖v‖⁻¹ • v) ∈ u ×ˢ w from ⟨ht, hw ⟨hx, ?_⟩⟩)
  simp [norm_smul, hv]

private theorem pw_mvt {G d : ℝ → ℝ} (hd : ∀ t, HasDerivAt G (d t) t)
    (hz : G 0 = 0) (T s : ℝ) : ∃ r ∈ Icc (0 : ℝ) 1, G (T*s) = T * (s * d (r*(T*s))) := by
  let f := fun r => G (r*(T*s))
  have hf (r : ℝ) : HasDerivAt f (d (r*(T*s)) * (T*s)) r := by
    simpa only [one_mul] using! (hd _).comp r ((hasDerivAt_id' r).mul_const (T*s))
  obtain ⟨r,hr,he⟩ := exists_hasDerivAt_eq_slope f _ zero_lt_one
    (fun r _ => (hf r).continuousAt.continuousWithinAt) (fun r _ => hf r)
  refine ⟨r, Ioo_subset_Icc_self hr, ?_⟩
  simp only [f, one_mul, zero_mul, hz, sub_zero, div_one] at he
  rw [← he]
  ring


end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem pwrt_quad (A : Form) (v : E) :
    quad A v = v ⬝ᵥ ((Matrix.of A) *ᵥ v) := by
  simp only [quad, dotProduct, Matrix.mulVec, Matrix.of_apply, Finset.mul_sum]
  simp only [mul_left_comm, mul_assoc]

private theorem pwrt_raise (H A : Form) :
    Matrix.of (pwRaise H A) = Matrix.of H * Matrix.of A * (Matrix.of H)ᵀ := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.of_apply, Matrix.transpose_apply, pwRaise, Finset.sum_mul]
  rw [Finset.sum_comm]
  simp only [mul_comm, mul_left_comm]

private theorem pw_wec (hM : PWMetric g h)
    (hw : ∀ v : E, quad (g p) v < 0 → 0 ≤ quad (einstein g h p) v) :
    pwWEC (h p) (pwS g h p) := by
  refine ⟨pw_S_symm hM p, ?_⟩
  intro v hv
  obtain ⟨hg, _, _, ht⟩ := pInv hM p
  have hh : quad (g p) (pM h p *ᵥ v) = quad (h p) v := by
    rw [pwrt_quad, pwrt_quad]
    change (pM h p *ᵥ v) ⬝ᵥ (pM g p *ᵥ (pM h p *ᵥ v)) = v ⬝ᵥ (pM h p *ᵥ v)
    rw [Matrix.mulVec_mulVec, hg, Matrix.one_mulVec, dotProduct_comm]
  have he := hw _ (hh.trans_lt hv)
  rw [pwrt_quad, pwS, pwrt_raise]
  change 0 ≤ v ⬝ᵥ ((pM h p * pM (einstein g h) p * (pM h p)ᵀ) *ᵥ v)
  rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    ← Matrix.mulVec_transpose, ht]
  rwa [pwrt_quad] at he

private theorem pw_vacuum (hM : PWMetric g h) (hz : pwS g h p = 0) : ricci g h p = 0 := by
  obtain ⟨hg, hi, _, ht⟩ := pInv hM p
  have hz' : pM h p * pM (einstein g h) p * (pM h p)ᵀ = 0 := by
    change Matrix.of (h p) * Matrix.of (einstein g h p) * (Matrix.of (h p))ᵀ = 0
    rw [← pwrt_raise]
    change Matrix.of (pwS g h p) = 0
    rw [hz]; rfl
  have hzero := congrArg (fun A : PMat => pM g p * A * pM g p) hz'
  rw [ht, ← mul_assoc, ← mul_assoc, hg, one_mul, mul_assoc, hi, mul_one, mul_zero, zero_mul] at hzero
  have hr (i j : Idx) : ricci g h p i j = scalar g h p * g p i j / 2 := by
    apply sub_eq_zero.mp
    exact congrArg (fun A : PMat => A i j) hzero
  have htr (i : Idx) : ∑ j, h p i j * g p i j = 1 := by
    have he := congrArg (fun A : PMat => A i i) hi
    simpa only [Matrix.mul_apply, Matrix.one_apply_eq, pM, Matrix.of_apply,
      fun j => hM.hsym p j i] using he
  have hs : scalar g h p = 0 := by
    have he : scalar g h p = ∑ _i : Idx, scalar g h p / 2 := by
      conv => lhs; unfold scalar
      apply Finset.sum_congr rfl; intro i _
      simp_rw [hr i]
      rw [← mul_one (scalar g h p / 2), ← htr i, Finset.mul_sum]
      apply Finset.sum_congr rfl; intro j _; ring
    simp [Idx] at he
    linarith
  funext i j
  rw [hr, hs, zero_mul, zero_div]
  rfl

private theorem pw_flat (hM : PWMetric g h) (hz : pwF g h p = 0) :
    ∀ a b c d, riemann g h p a b c d = 0 := by
  intro a b c d
  let v : E := fun j => riemann g h p a b c j
  have he : pM g p *ᵥ v = 0 := by
    funext i
    exact congrArg (fun W : pwFour => W i c a b) hz
  have hv := congrArg (fun w => pM h p *ᵥ w) he
  rw [Matrix.mulVec_mulVec, (pInv hM p).2.1, Matrix.one_mulVec, Matrix.mulVec_zero] at hv
  exact congrFun hv d

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private def pwrt_test (i j : Idx) (x y : ℝ) : E := fun a =>
  (if a = 0 then 2 else 0) + (if a = i then x else 0) + (if a = j then y else 0)

private theorem pwrt_eval (S : Form) (i j : Idx) (x y : ℝ) :
    quad S (pwrt_test i j x y) = 4 * S 0 0 + 2*x*(S 0 i + S i 0) +
      2*y*(S 0 j + S j 0) + x^2 * S i i + y^2 * S j j + x*y*(S i j + S j i) := by
  simp only [quad, pwrt_test, mul_add, add_mul, mul_ite, ite_mul, mul_zero, zero_mul, Finset.sum_add_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  ring

private theorem pw_dual (hw : pwWEC η S) (hn : S ≠ 0) : 0 < 13 * S 0 0 + pwSp S := by
  have test (i j : Idx) (x y : ℝ) (ht : quad η (pwrt_test i j x y) < 0) := hw.2 _ ht
  have h0 : 0 ≤ S 0 0 := by
    have h := test 0 0 0 0 (by norm_num [pwrt_eval, η])
    norm_num [pwrt_eval] at h
    linarith
  have hpm (i : Idx) (hi : i ≠ 0) :
      0 ≤ 4 * S 0 0 + 4 * S 0 i + S i i ∧ 0 ≤ 4 * S 0 0 - 4 * S 0 i + S i i := by
    have hp := test i i 1 0 (by norm_num [pwrt_eval, η, hi, Ne.symm hi])
    have hm := test i i (-1) 0 (by norm_num [pwrt_eval, η, hi, Ne.symm hi])
    rw [pwrt_eval, hw.1 i 0] at hp hm
    constructor <;> linarith only [hp, hm]
  by_contra! hn'
  have hvan : S 0 0 = 0 ∧ ∀ i : Idx, S i i = 0 ∧ S 0 i = 0 := by
    obtain ⟨h1,h2⟩ := hpm 1 (by decide)
    obtain ⟨h3,h4⟩ := hpm 2 (by decide)
    obtain ⟨h5,h6⟩ := hpm 3 (by decide)
    norm_num [pwSp, Fin.sum_univ_three] at hn'
    constructor
    · linarith
    · intro i
      fin_cases i <;> constructor <;> norm_num <;> linarith
  apply hn
  funext i j
  change S i j = 0
  by_cases hi : i = 0
  · exact hi.symm ▸ (hvan.2 j).2
  by_cases hj : j = 0
  · rw [hj, hw.1]; exact (hvan.2 i).2
  by_cases hij : i = j
  · rw [hij]; exact (hvan.2 j).1
  have hp := test i j 1 1 (by norm_num [pwrt_eval, η, hi, hj, Ne.symm hi, Ne.symm hj, hij, Ne.symm hij])
  have hm := test i j 1 (-1) (by norm_num [pwrt_eval, η, hi, hj, Ne.symm hi, Ne.symm hj, hij, Ne.symm hij])
  rw [pwrt_eval, hw.1 i 0, hw.1 j 0, hw.1 j i] at hp hm
  linarith only [hp, hm, hvan.1, (hvan.2 i).1, (hvan.2 j).1, (hvan.2 i).2, (hvan.2 j).2]

private theorem pw_closed : IsClosed {z : Form × Form | pwWEC z.1 z.2} := by
  have eq : {z : Form × Form | pwWEC z.1 z.2} =
      (⋂ i, ⋂ j, {z : Form × Form | z.2 i j = z.2 j i}) ∩
      (⋂ v, {z : Form × Form | 0 ≤ quad z.1 v} ∪ {z : Form × Form | 0 ≤ quad z.2 v}) := by
    ext z
    simp only [Set.mem_ofPred_eq, Set.mem_inter_iff, Set.mem_iInter, Set.mem_union, pwWEC]
    simp only [← not_lt, imp_iff_not_or]
  rw [eq]
  apply IsClosed.inter
  · exact isClosed_iInter (fun i => isClosed_iInter (fun j => isClosed_eq (by fun_prop) (by fun_prop)))
  · apply isClosed_iInter; intro v
    exact (isClosed_le continuous_const (by unfold quad; fun_prop)).union
      (isClosed_le continuous_const (by unfold quad; fun_prop))

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private def lvPWGood (H : Form) (Γ : pwTri) (s : ℝ) (v : E) (S : Form) : Prop :=
  quad H v < 0 ∧ (pwWEC H S → 0 < 13 * quad S v + pwSp S - s / 2 * pwCost Γ v S)

private theorem lvPW_open {Y : Type} [TopologicalSpace Y]
    {H : Y → Form} {Γ : Y → pwTri} {s : Y → ℝ} {v : Y → E} {S : Y → Form}
    (hh : Continuous H) (hg : Continuous Γ) (hs : Continuous s)
    (hv : Continuous v) (hS : Continuous S) :
    IsOpen {z | lvPWGood (H z) (Γ z) (s z) (v z) (S z)} := by
  have hc : IsClosed {z | pwWEC (H z) (S z)} := pw_closed.preimage (hh.prodMk hS)
  simp only [lvPWGood, imp_iff_not_or, ofPred_and, ofPred_or]
  refine (isOpen_lt ?_ continuous_const).inter (hc.isOpen_compl.union (isOpen_lt continuous_const ?_))
  · unfold quad; fun_prop
  · unfold quad pwSp pwCost; fun_prop

private theorem lvPW_scale {H : Form} {Γ : pwTri} {s r : ℝ} {v : E} (hr : 0 < r)
    (hp : lvPWGood H Γ s v (r • S)) : lvPWGood H Γ s v S := by
  have hq (w : E) : quad (r • S) w = r * quad S w := by
    simp only [quad, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]
  have hsp : pwSp (r • S) = r * pwSp S := by
    simp only [pwSp, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  have hc : pwCost Γ v (r • S) = r * pwCost Γ v S := by
    simp only [pwCost, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
      Finset.sum_congr rfl fun c _ => ?_
    ring
  refine ⟨hp.1, fun hw => ?_⟩
  have hw' : pwWEC H (r • S) := by
    refine ⟨fun i j => ?_, fun w ht => ?_⟩
    · simp only [Pi.smul_apply, hw.1 i j]
    · rw [hq]; exact mul_nonneg hr.le (hw.2 w ht)
  have hpos := hp.2 hw'
  rw [hq, hsp, hc] at hpos
  apply pos_of_mul_pos_right _ hr.le
  linarith only [hpos]

private theorem lvPW_zero (S : Form) (p : E) : quad S (pwV 0 p) = S 0 0 := by
  simp [quad, pwV, mul_ite]

private theorem pw_wec_tube (hM : PWMetric g h) (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hK : IsCompact K) (C : ℝ) :
    ∀ᶠ σ in 𝓝 (0 : ℝ), ∀ p ∈ K, ∀ s ∈ Icc 0 C, ∀ r ∈ Icc (0 : ℝ) 1,
      quad (h (pwAt (σ*s) p)) (pwV σ p) < 0 ∧
      ∀ S : Form, S ≠ 0 → pwWEC (h (pwAt (σ*s) p)) S →
        0 < 13 * quad S (pwV σ p) + pwSp S -
          s / 2 * pwCost (pwDot (conn g h) (pwAt (r*(σ*s)) p)) (pwV σ p) S := by
  let P (σ : ℝ) (x : E × ℝ × ℝ) (S : Form) :=
    lvPWGood (h (pwAt (σ*x.2.1) x.1))
      (pwDot (conn g h) (pwAt (x.2.2*(σ*x.2.1)) x.1)) x.2.1 (pwV σ x.1) S
  have ho : IsOpen {z : ℝ × (E × ℝ × ℝ) × Form | P z.1 z.2.1 z.2.2} := by
    unfold P
    apply lvPW_open
    · apply hM.hh.continuous.comp
      unfold pwAt
      fun_prop
    · apply (pw_dot_cont (pw_conn_smooth hM)).comp
      unfold pwAt
      fun_prop
    · fun_prop
    · apply continuous_pi
      intro i
      by_cases h : i = 0 <;> simp only [pwV, h, ite_true, ite_false] <;> fun_prop
    · fun_prop
  have hz (x : E × ℝ × ℝ) (_ : x ∈ K ×ˢ (Icc 0 C ×ˢ Icc (0 : ℝ) 1))
      (S : Form) (hS : ‖S‖ = 1) : P 0 x S := by
    have hz := pw_inactive (p := pwAt 0 x.1) (T := 0) hM hpast (Or.inl (by simp [pwAt]))
    simp only [P, lvPWGood, zero_mul, mul_zero, hz.1, hz.2.2.2.1, lvPW_zero]
    refine ⟨by simp [η], fun hw => ?_⟩
    have hne : S ≠ 0 := norm_ne_zero_iff.mp (hS.symm ▸ one_ne_zero)
    simpa [pwCost] using pw_dual hw hne
  have ht := pw_tube (hK.prod (isCompact_Icc.prod isCompact_Icc)) P ho hz
    (fun _ _ _ _ hr => lvPW_scale hr)
  filter_upwards [ht] with σ hσ p hp s hs r hr
  have hη : η ≠ 0 := by
    intro he
    have he' := congrFun (congrFun he 0) 0
    simp [η] at he'
  have ha := hσ (p,s,r) ⟨hp,hs,hr⟩
  exact ⟨(ha η hη).1, fun S hS => (ha S hS).2⟩

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem pw_contract (hM : PWMetric g h) (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (σ s : ℝ) (p v : E) (S : Form) :
    ∃ r ∈ Icc (0 : ℝ) 1, pwCost (conn g h (pwAt (σ*s) p)) v S =
      σ * (s * pwCost (pwDot (conn g h) (pwAt (r*(σ*s)) p)) v S) := by
  refine pw_mvt (G := fun t => pwCost (conn g h (pwAt t p)) v S)
    (d := fun t => pwCost (pwDot (conn g h) (pwAt t p)) v S) ?_ ?_ σ s
  · intro t
    have ht : HasDerivAt (fun x => pwAt x p) (Pi.single 0 1 : E) t := by
      simpa only [one_smul] using! ((((hasDerivAt_id' t).sub_const (p 0)).smul_const
        (Pi.single 0 1 : E)).const_add p)
    have hd (a b c : Idx) : HasDerivAt (fun x => conn g h (pwAt x p) a b c)
        (pwDot (conn g h) (pwAt t p) a b c) t := by
      have hs : ContDiff ℝ ∞ (fun x => conn g h x a b c) := by
        have := pw_conn_smooth hM
        fun_prop
      exact ((hs.differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt t ht)
    unfold pwCost
    refine HasDerivAt.fun_sum fun a _ => HasDerivAt.fun_sum fun b _ =>
      HasDerivAt.fun_sum fun c _ => ?_
    exact (((hd a c a).mul_const (S c b)).add ((hd a c b).mul_const (S a c))).mul_const (v b)
  · have hzero := (pw_inactive (T := 0) (p := pwAt 0 p) hM hpast
      (Or.inl (by simp [pwAt]))).2.2.1
    simp [hzero, pwCost]

end

section
variable {g h : E → Form}

private theorem pgWDiv_mul {F G : E → ℝ} {p : E} (a : Idx)
    (hf : DifferentiableAt ℝ F p) (hg : DifferentiableAt ℝ G p) :
    D a (fun x => F x * G x) p = D a F p * G p + F p * D a G p := by
  simp [D,fderiv_fun_mul hf hg]
  ring

private theorem pgWDiv_sum {ι : Type} [Fintype ι] {F : ι → E → ℝ} {p : E} (a : Idx)
    (hf : ∀ i, DifferentiableAt ℝ (F i) p) :
    D a (fun x => ∑ i, F i x) p = ∑ i, D a (F i) p := by
  unfold D
  rw [fderiv_fun_sum (fun i _ => hf i),sum_apply]

private theorem pgWDiv_cap (σ : ℝ) (a : Idx) (p : E) : D a (pwCap σ) p = pwV σ p a := by
  have hp (i : Idx) := hasFDerivAt_apply (𝕜 := ℝ) i p
  have hr (i : Fin 3) : DifferentiableAt ℝ (fun x : E => (x i.succ)^2) p := by fun_prop
  unfold D pwCap pwRad
  rw [fderiv_fun_sub (by fun_prop) (hp _).differentiableAt,
    fderiv_const_mul (by fun_prop),fderiv_const_add,
    fderiv_fun_sum (A := fun i : Fin 3 => fun x : E => (x i.succ)^2) (fun i _ => hr i)]
  simp only [sub_apply,smul_apply,
    sum_apply,smul_eq_mul,fderiv_fun_pow 2 (hp _).differentiableAt,
    (hp _).fderiv,ContinuousLinearMap.proj_apply]
  cases a using Fin.cases <;> simp [pwV,Pi.single_apply,mul_ite]
  ring

private theorem pgWDiv_V (σ : ℝ) (a b : Idx) (p : E) :
    D a (fun x => pwV σ x b) p = if b = a then (if a = 0 then 0 else 2*σ) else 0 := by
  by_cases h : b = 0
  · subst b
    by_cases ha : a = 0 <;> simp [D,pwV,ha,Ne.symm]
  simp only [D,pwV,ite_eq_right h]
  have he := hasFDerivAt_apply (𝕜 := ℝ) b p
  rw [fderiv_const_mul he.differentiableAt,he.fderiv]
  by_cases hba : b = a
  · subst b; simp [h]
  · simp [hba]

private theorem pgWDiv_cap_c1 (σ : ℝ) : ContDiff ℝ 1 (pwCap σ) := by
  unfold pwCap pwRad
  fun_prop

private theorem pgWDiv_V_c1 (σ : ℝ) (b : Idx) : ContDiff ℝ 1 (fun x => pwV σ x b) := by
  by_cases h : b = 0 <;> simp only [pwV,h,ite_true,ite_false] <;> fun_prop

private theorem pw_current_c1 (hM : PWMetric g h) (σ : ℝ) :
    ContDiff ℝ 1 (pwCurrent σ (pwS g h)) := by
  have hS : ContDiff ℝ 1 (pwS g h) := (pw_S_smooth hM).of_le (by simp)
  apply contDiff_pi.mpr
  intro a
  apply (pw_sq_c1.comp (pgWDiv_cap_c1 σ)).mul
  exact ContDiff.sum (fun b _ => (contDiff_pi.mp (contDiff_pi.mp hS a) b).mul (pgWDiv_V_c1 σ b))

private theorem pgWDiv_sp (S : Form) (σ : ℝ) (p : E) :
    (∑ a, ∑ b, S a b * D a (fun x => pwV σ x b) p) = 2 * σ * pwSp S := by
  simp only [pgWDiv_V, mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  rw [Fin.sum_univ_succ]
  simp [pwSp,Finset.mul_sum,mul_comm]

private theorem pgWDiv_cost (hM : PWMetric g h) (v p : E) :
    (∑ a, ∑ b, D a (fun x => pwS g h x a b) p * v b) =
      -pwCost (conn g h p) v (pwS g h p) := by
  unfold pwCost
  conv_lhs => rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  simp only [← Finset.sum_mul,pw_divS hM,neg_mul,Finset.sum_neg_distrib]

private theorem pw_current_div (hM : PWMetric g h) (σ : ℝ) (p : E) :
    pwDiv (pwCurrent σ (pwS g h)) p =
      2 * max (pwCap σ p) 0 * quad (pwS g h p) (pwV σ p) +
      pwSq (pwCap σ p) * (2 * σ * pwSp (pwS g h p) -
        pwCost (conn g h p) (pwV σ p) (pwS g h p)) := by
  have hc := (pgWDiv_cap_c1 σ).differentiable one_ne_zero p
  have hf : DifferentiableAt ℝ (fun x => pwSq (pwCap σ x)) p :=
    (pw_sq_c1.differentiable one_ne_zero _).comp p hc
  have hd (a) : D a (fun x => pwSq (pwCap σ x)) p = 2 * max (pwCap σ p) 0 * pwV σ p a := by
    have hsq := (pw_sq_deriv (pwCap σ p)).comp_hasFDerivAt p hc.hasFDerivAt
    change D a (pwSq ∘ pwCap σ) p = _
    rw [← pgWDiv_cap]
    unfold D
    rw [hsq.fderiv]
    rfl
  have hs (a b) : DifferentiableAt ℝ (fun x => pwS g h x a b) p :=
    (contDiff_pi.mp (contDiff_pi.mp (pw_S_smooth hM) a) b).differentiable (by simp) p
  have hv (b) := (pgWDiv_V_c1 σ b).differentiable one_ne_zero p
  have hprod (a b) : DifferentiableAt ℝ (fun x => pwS g h x a b * pwV σ x b) p :=
    (hs a b).mul (hv b)
  have row (a) : D a (fun x => pwCurrent σ (pwS g h) x a) p =
      2 * max (pwCap σ p) 0 * (∑ b, pwS g h p a b * pwV σ p a * pwV σ p b) +
      pwSq (pwCap σ p) * ((∑ b, D a (fun x => pwS g h x a b) p * pwV σ p b) +
        ∑ b, pwS g h p a b * D a (fun x => pwV σ x b) p) := by
    unfold pwCurrent
    rw [pgWDiv_mul a hf (DifferentiableAt.fun_sum (fun b _ => hprod a b)),
      hd,pgWDiv_sum a (hprod a)]
    simp only [pgWDiv_mul a (hs a _) (hv _),Finset.sum_add_distrib]
    congr 1
    simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro b _
    ring
  unfold pwDiv quad
  simp only [row,Finset.sum_add_distrib,← Finset.mul_sum]
  rw [pgWDiv_sp,pgWDiv_cost hM]
  ring

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem cfw_positive {x σ s q y z : ℝ} (hx : 0 < x) (hσ : 0 < σ)
    (hsmall : 13 * σ * x ≤ 1) (hq : 0 ≤ q) (hz : 0 < 13*q + y - s/2*z) :
    0 < 2*x*q + x^2*(2*σ*y - σ*(s*z)) := by
  have h1 := mul_nonneg (mul_nonneg hx.le hq) (sub_nonneg.mpr hsmall)
  have h2 := mul_pos (mul_pos (sq_pos_of_pos hx) hσ) hz
  linarith only [h1,h2]

private theorem pw_cap_sign (hM : PWMetric g h) (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hT : 0 < T) (hK : IsCompact K)
    (hwec : ∀ p : E, p 0 ∈ Ioo 0 T → ∀ v : E, quad (g p) v < 0 → 0 ≤ quad (einstein g h p) v) :
    ∃ σ ∈ Ioo 0 T, ∃ τ < T, (∀ p ∈ K, τ < p 0 → pwCap σ p ≤ 0) ∧
      ∀ p ∈ K, p 0 ∈ Ioo 0 T → 0 ≤ pwDiv (pwCurrent σ (pwS g h)) p ∧
        (p 0 < σ → pwS g h p ≠ 0 → 0 < pwDiv (pwCurrent σ (pwS g h)) p) := by
  have hrad : Continuous pwRad := by unfold pwRad; fun_prop
  obtain ⟨C,hC⟩ := hK.bddAbove_image hrad.continuousOn
  have hbound (p : E) (hp : p ∈ K) : pwRad p ≤ C := hC (mem_image_of_mem _ hp)
  have hlocal : ∀ᶠ σ in 𝓝 (0 : ℝ), σ < T ∧ σ*C < T ∧ 13*σ*(σ*C) < 1 := by
    have h1 : Continuous (fun s : ℝ => s*C) := by fun_prop
    have h2 : Continuous (fun s : ℝ => 13*s*(s*C)) := by fun_prop
    exact (gt_mem_nhds hT : ∀ᶠ s in 𝓝 (0 : ℝ), s < T).and
      ((h1.continuousAt.eventually (gt_mem_nhds (by simpa using hT))).and
       (h2.continuousAt.eventually (gt_mem_nhds (by norm_num))))
  have hpos : ∀ᶠ s in 𝓝[>] (0:ℝ), 0 < s := self_mem_nhdsWithin
  obtain ⟨σ,hσ,⟨hσT,hCT,hsmall⟩,htube⟩ := (hpos.and
    ((hlocal.and (pw_wec_tube hM hpast hK C)).filter_mono nhdsWithin_le_nhds)).exists
  refine ⟨σ, ⟨hσ,hσT⟩, σ*C, hCT, ?_, ?_⟩
  · intro p hp ht
    exact sub_nonpos.mpr ((mul_le_mul_of_nonneg_left (hbound _ hp) hσ.le).trans ht.le)
  intro p hp ht
  have hrad1 : 1 ≤ pwRad p := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have hstrict (hx : 0 < pwCap σ p) (hs : pwS g h p ≠ 0) :
      0 < pwDiv (pwCurrent σ (pwS g h)) p := by
    let s := p 0 / σ
    have htime : σ*s = p 0 := mul_div_cancel₀ _ hσ.ne'
    have hat : pwAt (σ*s) p = p := by simp [pwAt, htime]
    have hsC : s ∈ Icc 0 C := by
      refine ⟨div_nonneg ht.1.le hσ.le, ?_⟩
      rw [← mul_le_mul_iff_right₀ hσ, htime]
      exact (sub_pos.mp hx).le.trans (mul_le_mul_of_nonneg_left (hbound p hp) hσ.le)
    obtain ⟨r,hr,he⟩ := pw_contract hM hpast σ s p (pwV σ p) (pwS g h p)
    have hnear := htube p hp s hsC r hr
    rw [hat] at hnear he
    have hw := pw_wec hM (hwec p ht)
    have hq := hw.2 _ hnear.1
    have htest := hnear.2 _ hs hw
    rw [pw_current_div hM, pwSq, max_eq_left hx.le, he]
    apply cfw_positive hx hσ _ hq htest
    have hcap : pwCap σ p ≤ σ*C := (sub_le_self _ ht.1.le).trans
      (mul_le_mul_of_nonneg_left (hbound p hp) hσ.le)
    exact (mul_le_mul_of_nonneg_left hcap (by positivity : 0 ≤ 13*σ)).trans hsmall.le
  refine ⟨?_, fun htσ hs => hstrict (sub_pos.mpr
    (htσ.trans_le (le_mul_of_one_le_right hσ.le hrad1))) hs⟩
  by_cases hx : 0 < pwCap σ p
  · by_cases hs : pwS g h p = 0
    · simp [pw_current_div hM, hs, quad, pwSp, pwCost]
    exact (hstrict hx hs).le
  simp [pw_current_div hM, pwSq, max_eq_right (le_of_not_gt hx)]

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem pw_vacuum_slab (hM : PWMetric g h) (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hT : 0 < T) (hc : IsCompact (pwK g T))
    (hwec : ∀ p : E, p 0 ∈ Ioo 0 T → ∀ v : E, quad (g p) v < 0 → 0 ≤ quad (einstein g h p) v) :
    ∃ τ ∈ Ioo 0 T, ∀ p : E, p 0 ∈ Ioo 0 τ → ricci g h p = 0 := by
  obtain ⟨σ, hσ, τ, hτ, hcap, hs⟩ := pw_cap_sign hM hpast hT hc hwec
  have hz (p : E) (hp : p 0 ≤ 0 ∨ p 0 < T ∧ p ∉ pwK g T) : pwS g h p = 0 :=
    (pw_inactive hM hpast hp).2.2.2.2.1
  have hj (p : E) (hp : p 0 ≤ 0 ∨ p 0 < T ∧ p ∉ pwK g T) :
      pwCurrent σ (pwS g h) p = 0 := by
    funext a
    simp [pwCurrent, hz p hp]
  have htop (p : E) (hp : p 0 ∈ Ioo τ T) : pwCurrent σ (pwS g h) p = 0 := by
    by_cases hk : p ∈ pwK g T
    · funext a
      simp [pwCurrent, pwSq, max_eq_right (hcap p hk hp.1)]
    · exact hj p (.inr ⟨hp.2, hk⟩)
  have hd := pw_integral (pw_current_c1 hM σ) hc hτ (fun p hp => hj p (.inl hp))
    (fun p hp hk => hj p (.inr ⟨hp, hk⟩)) htop (fun p hk hp => (hs p hk hp).1)
  refine ⟨σ, hσ, ?_⟩
  intro p hp
  apply pw_vacuum hM
  have ht := hp.2.trans hσ.2
  by_cases hk : p ∈ pwK g T
  · by_contra hn
    exact ((hs p hk ⟨hp.1, ht⟩).2 hp.2 hn).ne' (hd p ht)
  · exact hz p (.inr ⟨ht, hk⟩)

end

section
variable {W : pwFour}

private theorem pw_energy_mn (hw : pwSkew W) (m n : Idx) :
    pwJmn η W m n 0 = (∑ a, ∑ b, W a b m n ^ 2) / 4 := by
  have hU (a b : Idx) : pwU η W a b m n =
      (if a = 0 then -1 else 1) * (if b = 0 then -1 else 1) * W a b m n := by
    unfold pwU pwRaise
    rw [Finset.sum_eq_single a, Finset.sum_eq_single b]
    · simp [η]
    · intro c _ hc
      simp [η, Ne.symm hc]
    · simp
    · intro c _ hc
      simp [η, Ne.symm hc]
    · simp
  -- The two time-slot corrections sum to the same row by skewness.
  let X (b : Idx) := pwU η W 0 b m n * W 0 b m n
  have hpair (a b : Idx) : pwU η W a b m n * W a b m n =
      W a b m n ^ 2 + (if a = 0 then 2 * X b else 0) + (if b = 0 then 2 * X a else 0) := by
    have h00 : W 0 0 m n = 0 := by linarith [hw 0 0 m n]
    by_cases ha : a = 0 <;> by_cases hb : b = 0 <;>
      simp [X, hU, ha, hb, h00] <;> try rw [hw a 0 m n]
    all_goals ring
  change (∑ a, ∑ b, pwU η W a b m n * W a b m n) / 4 - (∑ b, X b) = _
  simp only [hpair, Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun a b : Idx => if a = 0 then 2 * X b else 0)]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true, ← Finset.mul_sum]
  ring

private theorem pw_energy (hw : pwSkew W) (hn : W ≠ 0) : 0 < pwJ η W 0 := by
  have hne : ∃ a b m n, W a b m n ≠ 0 := by
    by_contra! hz
    exact hn (funext fun a => funext fun b => funext fun m => funext fun n => hz a b m n)
  obtain ⟨a, b, m, n, hab⟩ := hne
  simp only [pwJ, pw_energy_mn hw]
  refine Finset.sum_pos' (fun _ _ => by positivity) ⟨m, Finset.mem_univ _, ?_⟩
  refine Finset.sum_pos' (fun _ _ => by positivity) ⟨n, Finset.mem_univ _, ?_⟩
  refine div_pos ?_ (by norm_num)
  refine Finset.sum_pos' (fun _ _ => by positivity) ⟨a, Finset.mem_univ _, ?_⟩
  exact Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨b, Finset.mem_univ _, sq_pos_of_ne_zero hab⟩

end

section
variable {g h : E → Form} {K : Set E}

private theorem pw_mt_U (A : Form) (r : ℝ) (W : pwFour) :
    pwU A (r • W) = r • pwU A W := by
  funext a b m n
  simp only [pwU, pwRaise, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  simp only [mul_left_comm, mul_comm]

private theorem pw_mt_L (Γ : pwTri) (r : ℝ) (W : pwFour) (a b c m n : Idx) :
    pwL Γ (r • W) a b c m n = r * pwL Γ W a b c m n := by
  simp only [pwL, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_add]
  simp only [mul_left_comm]

private theorem pw_mt_source (Γ : pwTri) (r : ℝ) (W : pwFour) (c m n : Idx) :
    pwSource Γ (r • W) c m n = r * pwSource Γ W c m n := by
  simp only [pwSource, pw_mt_L, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_sub, mul_add]
  simp only [mul_left_comm]

private theorem pw_mt_J (A : Form) (r : ℝ) (W : pwFour) :
    pwJ A (r • W) 0 = r ^ 2 * pwJ A W 0 := by
  simp only [pwJ, pwJmn, ite_true, pw_mt_U, Pi.smul_apply, smul_eq_mul, Finset.mul_sum,
    mul_sub, ← mul_div_assoc, pow_two]
  simp only [mul_assoc, mul_left_comm, mul_comm]

private theorem pw_mt_err (A : Form) (B Γ : pwTri) (r : ℝ) (W : pwFour) :
    pwErr A B Γ (r • W) = r ^ 2 * pwErr A B Γ W := by
  simp only [pwErr, pwErrmn, pw_mt_U, pw_mt_source, pwCurl, pw_mt_L, Pi.smul_apply,
    smul_eq_mul, Finset.mul_sum, mul_sub, mul_add, ← mul_div_assoc, pow_two]
  simp only [mul_assoc, mul_left_comm, mul_comm]

private theorem pw_mt_cont {X : Type} [TopologicalSpace X] {A : X → Form} {B Γ : X → pwTri}
    {W : X → pwFour} (ha : Continuous A) (hb : Continuous B) (hc : Continuous Γ)
    (hw : Continuous W) :
    Continuous (fun x => pwJ (A x) (W x) 0) ∧
    Continuous (fun x => pwErr (A x) (B x) (Γ x) (W x)) := by
  have hu : Continuous (fun x => pwU (A x) (W x)) := by
    unfold pwU pwRaise
    fun_prop
  have hl {V : X → pwFour} (hv : Continuous V) :
      Continuous (fun x => pwL (Γ x) (V x)) := by
    unfold pwL
    fun_prop
  have hlu := hl hu
  have hlw := hl hw
  have hs : Continuous (fun x => pwSource (Γ x) (pwU (A x) (W x))) := by
    unfold pwSource
    fun_prop
  have hk : Continuous (fun x => pwCurl (Γ x) (W x)) := by
    unfold pwCurl
    fun_prop
  constructor
  · simp only [pwJ, pwJmn, ite_true]
    fun_prop
  · dsimp only [pwErr, pwErrmn]
    fun_prop

private theorem pw_max_tube (hM : PWMetric g h) (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hK : IsCompact K) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∀ p ∈ K, ∀ W : pwFour, W ≠ 0 → pwSkew W →
      0 < pwJ (h (pwAt t p)) W 0 ∧
      pwErr (h (pwAt t p)) (pwDH h (pwAt t p)) (conn g h (pwAt t p)) W <
        pwJ (h (pwAt t p)) W 0 := by
  refine pw_tube hK (fun t p W => pwSkew W → 0 < pwJ (h (pwAt t p)) W 0 ∧
    pwErr (h (pwAt t p)) (pwDH h (pwAt t p)) (conn g h (pwAt t p)) W <
      pwJ (h (pwAt t p)) W 0) ?_ ?_ ?_
  · have hat : Continuous (fun z : ℝ × E × pwFour => pwAt z.1 z.2.1) := by
      unfold pwAt
      fun_prop
    have hsk : IsClosed {z : ℝ × E × pwFour | pwSkew z.2.2} := by
      simp only [pwSkew, ofPred_forall]
      repeat' (apply isClosed_iInter; intro)
      exact isClosed_eq (by fun_prop) (by fun_prop)
    obtain ⟨hj, he⟩ := pw_mt_cont (hM.hh.continuous.comp hat) ((pw_DH_cont hM.hh).comp hat)
      ((pw_conn_smooth hM).continuous.comp hat) (continuous_snd.comp continuous_snd)
    simp only [imp_iff_not_or]
    exact hsk.isOpen_compl.union ((isOpen_lt continuous_const hj).inter (isOpen_lt he hj))
  · intro p _ W hnorm hsk
    have hz : (pwAt 0 p) 0 ≤ 0 := by simp [pwAt]
    obtain ⟨ha, hb, hc, _⟩ := pw_inactive (T := 0) hM hpast (Or.inl hz)
    have hj := pw_energy hsk (norm_ne_zero_iff.mp (by rw [hnorm]; exact one_ne_zero))
    rw [ha, hb, hc]
    refine ⟨hj, ?_⟩
    simpa [pwErr, pwErrmn, pwSource, pwCurl, pwL] using hj
  · intro t p W r _ hgood hsk
    have hsk' : pwSkew (r • W) := by
      intro a b m n
      simp only [Pi.smul_apply, smul_eq_mul]
      rw [hsk a b m n, mul_neg]
    specialize hgood hsk'
    rw [pw_mt_J, pw_mt_err] at hgood
    exact ⟨pos_of_mul_pos_right hgood.1 (sq_nonneg _),
      lt_of_mul_lt_mul_left hgood.2 (sq_nonneg _)⟩

end

section
variable {g h : E → Form}

private theorem pwPair_swap (f : pwFour) :
    (∑ a, ∑ c, ∑ i, ∑ j, f a c i j) = ∑ i, ∑ j, ∑ a, ∑ c, f a c i j := by
  simpa only [Fintype.sum_prod_type] using
    (Finset.sum_comm (s := Finset.univ) (t := Finset.univ)
      (f := fun (x y : Idx × Idx) => f x.1 x.2 y.1 y.2))

private theorem pw_pair_deriv (hM : PWMetric g h) (p : E) (m n : Idx) :
    D 0 (fun x => ∑ a, ∑ c, pwU (h x) (pwF g h x) a c m n * pwF g h x a c m n) p =
      2 * (∑ a, ∑ c, pwU (h p) (pwF g h p) a c m n * D 0 (fun x => pwF g h x a c m n) p) +
      (∑ a, ∑ c, ∑ i, ∑ j, (pwDH h p 0 a i * h p c j + h p a i * pwDH h p 0 c j) *
        pwF g h p i j m n * pwF g h p a c m n) := by
  have hs (a i : Idx) : h p a i = h p i a :=
    congrArg (fun A : PMat => A i a) (pInv hM p).2.2.2
  have hh := hM.hh.differentiable (by simp)
  have hf := (pw_F_smooth hM).differentiable (by simp)
  have hd (a c i j : Idx) : D 0 (fun x => h x a i * h x c j * pwF g h x i j m n *
      pwF g h x a c m n) p =
      h p a i * h p c j * pwF g h p i j m n * D 0 (fun x => pwF g h x a c m n) p +
      h p i a * h p j c * pwF g h p a c m n * D 0 (fun x => pwF g h x i j m n) p +
      (pwDH h p 0 a i * h p c j + h p a i * pwDH h p 0 c j) *
        pwF g h p i j m n * pwF g h p a c m n := by
    simp (disch := fun_prop) only [D, pwDH, fderiv_fun_mul,
      add_apply, smul_apply, smul_eq_mul]
    rw [hs i a, hs j c]
    ring
  have hsum (f : Idx → E → ℝ) (df : ∀ a, DifferentiableAt ℝ (f a) p) :
      D 0 (fun x => ∑ a, f a x) p = ∑ a, D 0 (f a) p := by
    simp only [D, fderiv_fun_sum (fun a _ => df a), sum_apply]
  simp only [pwU, pwRaise, Finset.sum_mul]
  simp (disch := fun_prop) only [hsum, hd, Finset.sum_add_distrib]
  rw [pwPair_swap (fun a c i j => h p i a * h p j c * pwF g h p a c m n *
    D 0 (fun x => pwF g h x i j m n) p), two_mul]

end

section
variable {g h : E → Form}

private theorem pw_curl_pair (hM : PWMetric g h) (p : E) (m n : Idx) :
    (∑ a, ∑ c, pwU (h p) (pwF g h p) a c m n * pwCurl (conn g h p) (pwF g h p) a 0 c m n) =
      2 * (∑ a, ∑ c, pwU (h p) (pwF g h p) a c m n * D a (fun x => pwF g h x 0 c m n) p) -
      (∑ a, ∑ c, pwU (h p) (pwF g h p) a c m n * D 0 (fun x => pwF g h x a c m n) p) := by
  have hU (a c : Idx) : pwU (h p) (pwF g h p) a c m n =
      -pwU (h p) (pwF g h p) c a m n := by
    unfold pwU pwRaise
    rw [Finset.sum_comm]
    simp only [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [pw_F_skew hM p j i m n]
    ring
  have hD (i a c : Idx) : D i (fun x => pwF g h x a c m n) p =
      -D i (fun x => pwF g h x c a m n) p := by
    rw [show (fun x => pwF g h x a c m n) = (fun x => -pwF g h x c a m n) from
      funext fun x => pw_F_skew hM x a c m n]
    simp only [D, fderiv_fun_neg, neg_apply]
  have hcyc (a c : Idx) : pwCurl (conn g h p) (pwF g h p) a 0 c m n =
      D a (fun x => pwF g h x 0 c m n) p - D 0 (fun x => pwF g h x a c m n) p -
      D c (fun x => pwF g h x 0 a m n) p := by
    unfold pwCurl
    rw [← pw_curlF hM, hD 0 c a, hD c a 0, sub_eq_add_neg, sub_eq_add_neg]
  have hswap : (∑ a, ∑ c, pwU (h p) (pwF g h p) a c m n * D c (fun x => pwF g h x 0 a m n) p) =
      -(∑ a, ∑ c, pwU (h p) (pwF g h p) a c m n * D a (fun x => pwF g h x 0 c m n) p) := by
    rw [Finset.sum_comm]
    simp only [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => ?_
    rw [hU c a, neg_mul]
  simp only [hcyc, mul_sub, Finset.sum_sub_distrib, hswap]
  ring

end

section
variable {g h : E → Form}

private theorem pw_mdiv_product (U W : Idx → Idx → E → ℝ) (p : E)
    (hu : ∀ a c, DifferentiableAt ℝ (U a c) p)
    (hw : ∀ a c, DifferentiableAt ℝ (W a c) p) :
    pwDiv (fun x a => (if a = 0 then (∑ i, ∑ c, U i c x * W i c x) / 4 else 0) -
      ∑ c, U a c x * W 0 c x) p =
    D 0 (fun x => ∑ i, ∑ c, U i c x * W i c x) p / 4 -
      ((∑ c, (∑ a, D a (U a c) p) * W 0 c p) +
       ∑ a, ∑ c, U a c p * D a (W 0 c) p) := by
  let B := fun x => ∑ i, ∑ c, U i c x * W i c x
  have hb : DifferentiableAt ℝ B p := DifferentiableAt.fun_sum fun i _ =>
    DifferentiableAt.fun_sum fun c _ => (hu i c).mul (hw i c)
  have he (a : Idx) : D a (fun x => (if a = 0 then B x / 4 else 0) -
      ∑ c, U a c x * W 0 c x) p = (if a = 0 then D 0 B p / 4 else 0) -
      ∑ c, (D a (U a c) p * W 0 c p + U a c p * D a (W 0 c) p) := by
    have hs := HasFDerivAt.fun_sum (u := Finset.univ) fun c _ =>
      (hu a c).hasFDerivAt.fun_mul (hw 0 c).hasFDerivAt
    unfold D
    by_cases ha : a = 0
    · subst a
      simp only [ite_true, div_eq_mul_inv]
      rw [((hb.hasFDerivAt.mul_const (4 : ℝ)⁻¹).fun_sub hs).fderiv]
      simp [add_comm, mul_comm]
    · simp only [ite_eq_right ha]
      rw [((hasFDerivAt_const (0 : ℝ) p (𝕜 := ℝ)).fun_sub hs).fderiv]
      simp [add_comm, mul_comm]
  unfold pwDiv
  dsimp only [B] at he
  simp_rw [he, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true, Finset.sum_mul]
  rw [Finset.sum_comm (f := fun a c => D a (U a c) p * W 0 c p)]

private theorem pw_max_div_mn (hM : PWMetric g h) (p : E) (hr : ∀ᶠ x in 𝓝 p, ricci g h x = 0)
    (m n : Idx) : pwDiv (fun x => pwJmn (h x) (pwF g h x) m n) p =
      pwErrmn (h p) (pwDH h p) (conn g h p) (pwF g h p) m n := by
  have hf := (pw_F_smooth hM).differentiable (by simp)
  have hh := hM.hh.differentiable (by simp)
  have hd := pw_mdiv_product (fun a c x => pwU (h x) (pwF g h x) a c m n)
    (fun a c x => pwF g h x a c m n) p (by intros; unfold pwU pwRaise; fun_prop)
    (by intros; fun_prop)
  unfold pwErrmn
  dsimp only
  refine hd.trans ?_
  rw [pw_pair_deriv hM, pw_curl_pair hM]
  simp_rw [pw_divU hM p hr]
  unfold pwSource
  ring

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem cfm_smooth (hM : PWMetric g h) (m n a : Idx) :
    ContDiff ℝ 1 (fun x => pwJmn (h x) (pwF g h x) m n a) := by
  have hh := hM.hh.of_le (m := 1) (by simp)
  have hF := (pw_F_smooth hM).of_le (m := 1) (by simp)
  unfold pwJmn pwU pwRaise
  dsimp only
  split_ifs <;> fun_prop

private theorem cfm_smooth_all (hM : PWMetric g h) (a : Idx) :
    ContDiff ℝ 1 (fun x => pwJ (h x) (pwF g h x) a) := by
  unfold pwJ
  apply ContDiff.sum
  intro m _
  exact ContDiff.sum (fun n _ => cfm_smooth hM m n a)

private theorem cfm_div_sum (J : Idx → E → E) (hd : ∀ m a, ContDiff ℝ 1 (fun x => J m x a)) (p : E) :
    pwDiv (fun x a => ∑ m, J m x a) p = ∑ m, pwDiv (J m) p := by
  unfold pwDiv D
  rw [Finset.sum_comm (f := fun m a => fderiv ℝ (fun x => J m x a) p (Pi.single a 1))]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [fderiv_fun_sum (A := fun m x => J m x a) (fun m _ => (hd m a).differentiable one_ne_zero p),
    sum_apply]

private theorem cfm_J_div (hM : PWMetric g h) (p : E) (hr : ∀ᶠ x in 𝓝 p, ricci g h x = 0) :
    pwDiv (fun x => pwJ (h x) (pwF g h x)) p = pwErr (h p) (pwDH h p) (conn g h p) (pwF g h p) := by
  let J := fun m n x => pwJmn (h x) (pwF g h x) m n
  have hd (m n a : Idx) : ContDiff ℝ 1 (fun x => J m n x a) := cfm_smooth hM m n a
  unfold pwJ pwErr
  rw [cfm_div_sum (fun m x a => ∑ n, J m n x a)
    (fun m a => ContDiff.sum (fun n _ => hd m n a)) p]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [cfm_div_sum (J m) (hd m) p]
  exact Finset.sum_congr rfl fun n _ => pw_max_div_mn hM p hr m n

private theorem pw_flux_c1 (hM : PWMetric g h) (τ : ℝ) : ContDiff ℝ 1 (pwFlux τ g h) := by
  apply contDiff_pi.mpr
  intro a
  have hc : ContDiff ℝ 1 (fun x : E => τ - x 0) := by fun_prop
  exact ((pw_sq_c1.comp hc).neg).mul (cfm_smooth_all hM a)

private theorem pw_flux_div (hM : PWMetric g h) (τ : ℝ) (p : E)
    (hr : ∀ᶠ x in 𝓝 p, ricci g h x = 0) :
    pwDiv (pwFlux τ g h) p = 2 * max (τ - p 0) 0 * pwJ (h p) (pwF g h p) 0 -
      pwSq (τ - p 0) * pwErr (h p) (pwDH h p) (conn g h p) (pwF g h p) := by
  let d := fun x : E => -pwSq (τ - x 0)
  let J := fun x : E => pwJ (h x) (pwF g h x)
  have hd := ((pw_sq_deriv (τ - p 0)).comp_hasFDerivAt p
    ((hasFDerivAt_const τ p).sub (hasFDerivAt_apply (𝕜 := ℝ) 0 p))).neg
  change HasFDerivAt d _ p at hd
  have hD (a : Idx) : D a d p = if a = 0 then 2 * max (τ - p 0) 0 else 0 := by
    unfold D
    rw [hd.fderiv]
    simp [Pi.single_apply, eq_comm]
  have hp (a : Idx) : D a (fun x => pwFlux τ g h x a) p =
      d p * D a (fun x => J x a) p + J p a * D a d p := by
    unfold D
    change fderiv ℝ (fun x => d x * J x a) p _ = _
    rw [fderiv_fun_mul (c := d) (d := fun x => J x a) hd.differentiableAt
      ((cfm_smooth_all hM a).differentiable one_ne_zero p)]
    simp only [add_apply, smul_apply, smul_eq_mul]
  have hsum : (∑ a, D a (fun x => J x a) p) = pwErr (h p) (pwDH h p) (conn g h p) (pwF g h p) :=
    cfm_J_div hM p hr
  unfold pwDiv
  simp_rw [hp, hD]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, hsum]
  simp [mul_ite, d, J]
  ring

end

section
variable {g h : E → Form} {p : E} {T τ σ C : ℝ} {K : Set E} {S : Form} {W : pwFour}

private theorem pw_flat_slab (hM : PWMetric g h) (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hc : IsCompact (pwK g T)) (hτ : τ ∈ Ioo 0 T)
    (hr : ∀ p : E, p 0 ∈ Ioo 0 τ → ricci g h p = 0) :
    ∃ δ ∈ Ioo 0 T, ∀ p : E, p 0 ∈ Icc 0 δ → ∀ a b c d, riemann g h p a b c d = 0 := by
  obtain ⟨r, hr0, htube⟩ := (nhdsGT_basis (0 : ℝ)).mem_iff.mp
    ((pw_max_tube hM hpast hc).filter_mono nhdsWithin_le_nhds)
  let δ := min r (min τ 1) / 2
  have hmin : 0 < min r (min τ 1) := lt_min hr0 (lt_min hτ.1 zero_lt_one)
  have hδ : 0 < δ := half_pos hmin
  obtain ⟨hdr, hdτ, hd1⟩ : δ < r ∧ δ < τ ∧ δ < 1 := by
    simpa only [lt_min_iff] using half_lt_self hmin
  have hz (p : E) (hp : p 0 ≤ 0 ∨ p 0 < T ∧ p ∉ pwK g T) : pwF g h p = 0 :=
    (pw_inactive hM hpast hp).2.2.2.2.2
  have hzero (p : E) (hw : pwF g h p = 0) : pwJ (h p) (pwF g h p) = 0 ∧
      pwErr (h p) (pwDH h p) (conn g h p) (pwF g h p) = 0 := by
    rw [hw]
    constructor
    · funext a
      simp [pwJ, pwJmn]
    · simp [pwErr, pwErrmn, pwU, pwRaise]
  have hj (p : E) (hp : p 0 ≤ 0 ∨ p 0 < T ∧ p ∉ pwK g T) : pwFlux δ g h p = 0 := by
    funext a
    simp [pwFlux, (hzero p (hz p hp)).1]
  have htop (p : E) (hp : p 0 ∈ Ioo δ τ) : pwFlux δ g h p = 0 := by
    funext a
    simp [pwFlux, pwSq, max_eq_right (sub_nonpos.mpr hp.1.le)]
  have hs (p : E) (hk : p ∈ pwK g T) (hp : p 0 ∈ Ioo 0 τ) :
      0 ≤ pwDiv (pwFlux δ g h) p ∧
      (p 0 < δ → pwF g h p ≠ 0 → 0 < pwDiv (pwFlux δ g h) p) := by
    have hgerm : ∀ᶠ x in 𝓝 p, ricci g h x = 0 := by
      filter_upwards [((continuous_apply (0 : Idx)).tendsto p).eventually (Ioo_mem_nhds hp.1 hp.2)]
        with x hx using hr x hx
    rw [pw_flux_div hM δ p hgerm]
    by_cases hlt : p 0 < δ
    · by_cases hw : pwF g h p = 0
      · obtain ⟨hj0, he0⟩ := hzero p hw
        rw [hj0, he0]
        simp [hw]
      · have hpos := htube (show p 0 ∈ Ioo 0 r from ⟨hp.1, hlt.trans hdr⟩) p hk _ hw (pw_F_skew hM p)
        rw [show pwAt (p 0) p = p by simp [pwAt]] at hpos
        have ht := sub_pos.mpr hlt
        have hlt2 : (δ - p 0)^2 < 2 * (δ - p 0) := by
          rw [sq]
          exact mul_lt_mul_of_pos_right (by linarith [hp.1]) ht
        rw [pwSq, max_eq_left ht.le]
        have hstrict := sub_pos.mpr ((mul_lt_mul_of_pos_left hpos.2 (sq_pos_of_pos ht)).trans
          (mul_lt_mul_of_pos_right hlt2 hpos.1))
        exact ⟨hstrict.le, fun _ _ => hstrict⟩
    · simp [pwSq, max_eq_right (sub_nonpos.mpr (le_of_not_gt hlt)), hlt]
  have hd := pw_integral (pw_flux_c1 hM δ) hc hdτ (fun p hp => hj p (.inl hp))
    (fun p hp hk => hj p (.inr ⟨hp.trans hτ.2, hk⟩)) htop (fun p hk hp => (hs p hk hp).1)
  have hhalf := half_lt_self hδ
  refine ⟨δ / 2, ⟨half_pos hδ, hhalf.trans (hdτ.trans hτ.2)⟩, ?_⟩
  intro p hp
  apply pw_flat hM
  have hlt := hp.2.trans_lt hhalf
  have ht := hlt.trans hdτ
  by_cases hk : p ∈ pwK g T
  · by_cases hpos : 0 < p 0
    · by_contra hn
      exact ((hs p hk ⟨hpos, ht⟩).2 hlt hn).ne' (hd p ht)
    · exact hz p (.inl (le_of_not_gt hpos))
  · exact hz p (.inr ⟨ht.trans hτ.2, hk⟩)

end

theorem planar_wec_flatness {g h : E → Form} {T : ℝ} (hT : 0 < T)
    (hg : ContDiff ℝ ∞ g) (hh : ContDiff ℝ ∞ h)
    (hsym : ∀ p i j, g p i j = g p j i)
    (hinv : ∀ p i j, (∑ k, g p i k * h p k j) = if i = j then 1 else 0)
    (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hc : IsCompact (closure {p : E | p 0 ∈ Icc 0 T ∧ g p ≠ η}))
    (hwec : ∀ p : E, p 0 ∈ Ioo 0 T → ∀ v : E, quad (g p) v < 0 → 0 ≤ quad (einstein g h p) v) :
    ∃ τ ∈ Ioo 0 T, ∀ p : E, p 0 ∈ Icc 0 τ → ∀ a b c d, riemann g h p a b c d = 0 := by
  have hM : PWMetric g h := ⟨hg, hh, hsym, hinv⟩
  obtain ⟨τ, hτ, hr⟩ := pw_vacuum_slab hM hpast hT hc hwec
  exact pw_flat_slab hM hpast hc hτ hr

end Planar
end
