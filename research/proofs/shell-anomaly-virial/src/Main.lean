import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open MeasureTheory Set
open scoped ContDiff
noncomputable section
namespace ShellTrace

/-- L and T lie strictly inside the flat core and the Schwarzschild end. -/
def Shell (χ : ℝ → ℝ) (M C L u v T : ℝ) : Prop :=
  ContDiff ℝ ∞ χ ∧ 1 ≤ C ∧ 2 * M < u ∧ 0 < L ∧ L < u ∧ u < v ∧ v < T ∧
  (∀ r, χ r ∈ Icc (0 : ℝ) 1) ∧ (∀ r, r < u → χ r = 0) ∧ (∀ r, v < r → χ r = 1)

variable (χ : ℝ → ℝ) (M C : ℝ)

def F (r : ℝ) : ℝ := 1 - 2 * M * χ r / r
def P (r : ℝ) : ℝ := C - (C - 1) * χ r
def N (r : ℝ) : ℝ := P χ C r * Real.sqrt (F χ M r)
def Q (r : ℝ) : ℝ := F χ M r * deriv (P χ C) r + P χ C r * deriv (F χ M) r / 2

/-- Lower orthonormal Riemann entries 0101, 0202=0303, 1212=1313, 2323. -/
def A (r : ℝ) : ℝ := deriv (Q χ M C) r / P χ C r
def U (r : ℝ) : ℝ := Q χ M C r / (r * P χ C r)
def V (r : ℝ) : ℝ := -deriv (F χ M) r / (2 * r)
def D (r : ℝ) : ℝ := (1 - F χ M r) / r ^ 2

def scalar (r : ℝ) : ℝ :=
  -2 * A χ M C r - 4 * U χ M C r + 4 * V χ M r + 2 * D χ M r

def riemSq (r : ℝ) : ℝ :=
  4 * (A χ M C r ^ 2 + 2 * U χ M C r ^ 2 + 2 * V χ M r ^ 2 + D χ M r ^ 2)

def ricSq (r : ℝ) : ℝ :=
  (A χ M C r + 2 * U χ M C r) ^ 2 + (-A χ M C r + 2 * V χ M r) ^ 2 +
  2 * (-U χ M C r + V χ M r + D χ M r) ^ 2

def weylSq (r : ℝ) : ℝ := riemSq χ M C r - 2 * ricSq χ M C r + scalar χ M C r ^ 2 / 3
def euler (r : ℝ) : ℝ := riemSq χ M C r - 4 * ricSq χ M C r + scalar χ M C r ^ 2

def boxR (r : ℝ) : ℝ :=
  F χ M r * deriv (deriv (scalar χ M C)) r +
  (deriv (F χ M) r + F χ M r * deriv (P χ C) r / P χ C r + 2 * F χ M r / r) *
    deriv (scalar χ M C) r

def residual (c a h r : ℝ) : ℝ :=
  scalar χ M C r + c * weylSq χ M C r - a * euler χ M C r + h * boxR χ M C r

def weighted (g : ℝ → ℝ) (r : ℝ) : ℝ := P χ C r * r ^ 2 * g r
def moment (L T : ℝ) (g : ℝ → ℝ) : ℝ := ∫ r in L..T, weighted χ C g r
def tail (T : ℝ) (g : ℝ → ℝ) : ℝ := ∫ r in Ioi T, weighted χ C g r

open Filter Topology

private lemma curvature (x : ℝ) :
    0 ≤ weylSq χ M C x ∧
    euler χ M C x = -8 * (A χ M C x * D χ M x + 2 * U χ M C x * V χ M x) := by
  have hw : weylSq χ M C x =
      4 / 3 * (A χ M C x - U χ M C x + V χ M x - D χ M x) ^ 2 := by
    unfold weylSq riemSq ricSq scalar
    ring
  rw [hw]
  constructor
  · positivity
  · unfold euler riemSq ricSq scalar
    ring

private structure Regular (x : ℝ) : Prop where
  f : ContDiffAt ℝ ∞ (F χ M) x
  p : ContDiffAt ℝ ∞ (P χ C) x
  q : ContDiffAt ℝ ∞ (Q χ M C) x
  s : ContDiffAt ℝ ∞ (scalar χ M C) x
  w : ContDiffAt ℝ ∞ (weylSq χ M C) x
  e : ContDiffAt ℝ ∞ (euler χ M C) x
  b : ContDiffAt ℝ ∞ (boxR χ M C) x

private lemma regularAt (x : ℝ) (hx : 0 < x) (hp0 : 0 < P χ C x)
    (hχ : ContDiff ℝ ∞ χ) : Regular χ M C x := by
  have hf : ContDiffAt ℝ ∞ (F χ M) x := by unfold F; fun_prop (disch := positivity)
  have hp : ContDiffAt ℝ ∞ (P χ C) x := by unfold P; fun_prop
  have hf' := hf.derivWithin (m := ∞) (by simp)
  have hp' := hp.derivWithin (m := ∞) (by simp)
  have hq : ContDiffAt ℝ ∞ (Q χ M C) x := by unfold Q; fun_prop
  have hq' := hq.derivWithin (m := ∞) (by simp)
  have ha : ContDiffAt ℝ ∞ (A χ M C) x := by unfold A; fun_prop (disch := positivity)
  have hu : ContDiffAt ℝ ∞ (U χ M C) x := by unfold U; fun_prop (disch := positivity)
  have hv : ContDiffAt ℝ ∞ (V χ M) x := by unfold V; fun_prop (disch := positivity)
  have hd : ContDiffAt ℝ ∞ (D χ M) x := by unfold D; fun_prop (disch := positivity)
  have hs : ContDiffAt ℝ ∞ (scalar χ M C) x := by unfold scalar; fun_prop
  have hs' := hs.derivWithin (m := ∞) (by simp)
  have hs'' := hs'.derivWithin (m := ∞) (by simp)
  have hi : ContDiffAt ℝ ∞ (riemSq χ M C) x := by unfold riemSq; fun_prop
  have hj : ContDiffAt ℝ ∞ (ricSq χ M C) x := by unfold ricSq; fun_prop
  refine ⟨hf, hp, hq, hs, ?_, ?_, ?_⟩
  · unfold weylSq; fun_prop
  · unfold euler; fun_prop
  · unfold boxR; fun_prop (disch := positivity)

private lemma lapse (x : ℝ) (hf : 0 < F χ M x) (reg : Regular χ M C x) :
    Q χ M C x = Real.sqrt (F χ M x) * deriv (N χ M C) x := by
  have df := (reg.f.differentiableAt (by simp)).hasDerivAt
  have dp := (reg.p.differentiableAt (by simp)).hasDerivAt
  have dn : HasDerivAt (N χ M C) _ x := dp.fun_mul (df.sqrt hf.ne')
  rw [Q, dn.deriv, mul_add]
  have hs := Real.sqrt_ne_zero'.mpr hf
  rw [← mul_assoc, mul_comm (Real.sqrt _) (deriv _ _), mul_assoc, Real.mul_self_sqrt hf.le]
  field_simp

-- One calculation serves both constant collars.  The core has m=0 and p=C.
private lemma collar (x m p : ℝ) (hx : 0 < x) (hp0 : 0 < p)
    (hf : F χ M =ᶠ[𝓝 x] fun y => 1 - 2 * m / y)
    (hp : P χ C =ᶠ[𝓝 x] fun _ => p) (c a h : ℝ) :
    F χ M x = 1 - 2 * m / x ∧ Q χ M C x = p * m / x ^ 2 ∧
    deriv (scalar χ M C) x = 0 ∧
    residual χ M C c a h x = 48 * (c - a) * m ^ 2 / x ^ 6 := by
  have df : deriv (F χ M) =ᶠ[𝓝 x] fun y => 2 * m / y ^ 2 := by
    filter_upwards [hf.deriv, Ioi_mem_nhds hx] with y hy hy0
    rw [hy, (((hasDerivAt_const y (2 * m)).fun_div (hasDerivAt_id' y)
      (ne_of_gt (mem_Ioi.mp hy0))).const_sub 1).deriv]
    ring
  have hq : Q χ M C =ᶠ[𝓝 x] fun y => p * m / y ^ 2 := by
    filter_upwards [hp, hp.deriv, df] with y py dy fy
    rw [Q, py, dy, deriv_const, fy]
    ring
  have dq : deriv (Q χ M C) =ᶠ[𝓝 x] fun y => -2 * p * m / y ^ 3 := by
    filter_upwards [hq.deriv, Ioi_mem_nhds hx] with y hy hy0
    have h0 := mem_Ioi.mp hy0
    rw [hy, ((hasDerivAt_const y (p * m)).fun_div ((hasDerivAt_id' y).fun_pow 2)
      (pow_ne_zero 2 h0.ne')).deriv]
    field_simp
    ring
  have secs : ∀ᶠ y in 𝓝 x, A χ M C y = -2 * m / y ^ 3 ∧ U χ M C y = m / y ^ 3 ∧
      V χ M y = -m / y ^ 3 ∧ D χ M y = 2 * m / y ^ 3 := by
    filter_upwards [hp, hf, df, hq, dq, Ioi_mem_nhds hx] with y py fy dfy qy dqy hy
    have h0 := mem_Ioi.mp hy
    rw [A, U, V, D, py, fy, dfy, qy, dqy]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> field_simp
    ring
  have hz : scalar χ M C =ᶠ[𝓝 x] fun _ => 0 := by
    filter_upwards [secs] with y hy
    obtain ⟨α, β, γ, δ⟩ := hy
    rw [scalar, α, β, γ, δ]
    ring
  refine ⟨hf.eq_of_nhds, hq.eq_of_nhds, by rw [hz.deriv_eq, deriv_const], ?_⟩
  obtain ⟨α, β, γ, δ⟩ := secs.self_of_nhds
  rw [residual, weylSq, euler, boxR, hz.eq_of_nhds, hz.deriv_eq, hz.deriv.deriv_eq,
    riemSq, ricSq, α, β, γ, δ]
  simp only [deriv_const']
  ring

private lemma compensation (v T : ℝ) (hv : 0 ≤ v) (hT : v < T)
    (hχ : ∀ x, v < x → χ x = 1) (c a h : ℝ)
    (hd : ∀ x, v < x → residual χ M C c a h x = 48 * (c - a) * M ^ 2 / x ^ 6) :
    let d := residual χ M C c a h
    IntegrableOn (weighted χ C d) (Ioi T) ∧ tail χ C T d = 16 * (c - a) * M ^ 2 / T ^ 3 := by
  dsimp only
  have ht : 0 < T := hv.trans_lt hT
  have hp : (-4 : ℝ) < -1 := by norm_num
  have he : EqOn (weighted χ C (residual χ M C c a h))
      (fun r : ℝ => (48 * (c - a) * M ^ 2) * r ^ (-4 : ℝ)) (Ioi T) := by
    intro r hr
    have hx : v < r := lt_trans hT hr
    have h0 : 0 < r := hv.trans_lt hx
    dsimp only
    rw [weighted, hd r hx, P, hχ r hx, Real.rpow_neg h0.le]
    norm_num
    field_simp
  constructor
  · have hi : IntegrableOn (fun r : ℝ => (48 * (c - a) * M ^ 2) * r ^ (-4 : ℝ)) (Ioi T) :=
      (integrableOn_Ioi_rpow_of_lt hp ht).integrable.const_mul _
    exact hi.congr_fun he.symm measurableSet_Ioi
  · rw [tail, setIntegral_congr_fun measurableSet_Ioi he, integral_const_mul,
      integral_Ioi_rpow_of_lt hp ht, show (-4 : ℝ) + 1 = -3 by norm_num, Real.rpow_neg ht.le]
    norm_num
    ring

-- Pr² times each of R, E₄, □R is a radial derivative.
private def primitiveR (x : ℝ) : ℝ :=
  4 * M * (C * χ x - (C - 1) * χ x ^ 2 / 2) - 2 * (x ^ 2 * Q χ M C x)

private def primitiveE (x : ℝ) : ℝ := -8 * ((1 - F χ M x) * Q χ M C x)

private def primitiveB (x : ℝ) : ℝ :=
  P χ C x * x ^ 2 * F χ M x * deriv (scalar χ M C) x

private lemma fluxR (x : ℝ) (hx : 0 < x) (hp : 0 < P χ C x)
    (hχ : ContDiff ℝ ∞ χ) (reg : Regular χ M C x) :
    HasDerivAt (primitiveR χ M C) (weighted χ C (scalar χ M C) x) x := by
  have dχ := (hχ.differentiable (by simp) x).hasDerivAt
  have dq := (reg.q.differentiableAt (by simp)).hasDerivAt
  have df : HasDerivAt (F χ M) _ x :=
    (((dχ.const_mul (2 * M)).fun_div (hasDerivAt_id' x) hx.ne').const_sub 1)
  have da := ((dχ.const_mul C).fun_sub (((dχ.fun_pow 2).const_mul (C - 1)).div_const 2)).const_mul
    (4 * M)
  have db := (((hasDerivAt_id' x).fun_pow 2).fun_mul dq).const_mul 2
  apply (da.fun_sub db).congr_deriv
  rw [weighted, scalar, A, U, V, D, df.deriv, F]
  field_simp
  unfold P
  ring

private lemma fluxE (x : ℝ) (hx : 0 < x) (hp : 0 < P χ C x) (reg : Regular χ M C x) :
    HasDerivAt (primitiveE χ M C) (weighted χ C (euler χ M C) x) x := by
  have df := (reg.f.differentiableAt (by simp)).hasDerivAt
  have dq := (reg.q.differentiableAt (by simp)).hasDerivAt
  apply (((df.const_sub 1).fun_mul dq).const_mul (-8)).congr_deriv
  rw [weighted, (curvature χ M C x).2, A, U, V, D]
  field_simp
  ring

private lemma fluxB (x : ℝ) (hx : 0 < x) (hp : 0 < P χ C x) (reg : Regular χ M C x) :
    HasDerivAt (primitiveB χ M C) (weighted χ C (boxR χ M C) x) x := by
  have df := (reg.f.differentiableAt (by simp)).hasDerivAt
  have dp := (reg.p.differentiableAt (by simp)).hasDerivAt
  have ds := ((reg.s.derivWithin (m := ∞) (by simp)).differentiableAt (by simp)).hasDerivAt
  apply (((dp.fun_mul ((hasDerivAt_id' x).fun_pow 2)).fun_mul df).fun_mul ds).congr_deriv
  rw [weighted, boxR]
  field_simp
  ring

private lemma linearity (L T c a h : ℝ)
    (ir : IntervalIntegrable (weighted χ C (scalar χ M C)) volume L T)
    (iw : IntervalIntegrable (weighted χ C (weylSq χ M C)) volume L T)
    (ie : IntervalIntegrable (weighted χ C (euler χ M C)) volume L T)
    (ib : IntervalIntegrable (weighted χ C (boxR χ M C)) volume L T) :
    IntervalIntegrable (weighted χ C (residual χ M C c a h)) volume L T ∧
    moment χ C L T (residual χ M C c a h) =
      moment χ C L T (scalar χ M C) + c * moment χ C L T (weylSq χ M C) -
      a * moment χ C L T (euler χ M C) + h * moment χ C L T (boxR χ M C) := by
  have he : weighted χ C (residual χ M C c a h) = fun x =>
      weighted χ C (scalar χ M C) x + c * weighted χ C (weylSq χ M C) x -
      a * weighted χ C (euler χ M C) x + h * weighted χ C (boxR χ M C) x := by
    funext x
    unfold weighted residual
    ring
  have sum := ir.add (iw.const_mul c)
  have diff := sum.sub (ie.const_mul a)
  unfold moment
  rw [he]
  refine ⟨diff.add (ib.const_mul h), ?_⟩
  rw [intervalIntegral.integral_add diff (ib.const_mul h),
      intervalIntegral.integral_sub sum (ie.const_mul a),
      intervalIntegral.integral_add ir (iw.const_mul c),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul]

theorem shell_trace_virial (χ : ℝ → ℝ) (M C L u v T c a h : ℝ)
    (hs : Shell χ M C L u v T) (hM : 0 < M) (hc : 0 ≤ c) :
    let d := residual χ M C c a h
    (∀ r, 0 < r → 0 < F χ M r ∧ 0 < P χ C r ∧
      Q χ M C r = Real.sqrt (F χ M r) * deriv (N χ M C) r ∧ 0 ≤ weylSq χ M C r) ∧
    (∀ r, 0 < r → r < u → d r = 0) ∧
    (∀ r, v < r → d r = 48 * (c - a) * M ^ 2 / r ^ 6) ∧
    IntervalIntegrable (weighted χ C d) volume L T ∧
    IntegrableOn (weighted χ C d) (Ioi T) ∧
    moment χ C L T (scalar χ M C) = 2 * M * C ∧
    moment χ C L T (euler χ M C) = -16 * M ^ 2 / T ^ 3 ∧
    moment χ C L T (boxR χ M C) = 0 ∧
    tail χ C T d = 16 * (c - a) * M ^ 2 / T ^ 3 ∧
    moment χ C L T d + tail χ C T d =
      2 * M * C + c * (moment χ C L T (weylSq χ M C) + 16 * M ^ 2 / T ^ 3) ∧
    0 < 2 * M * C ∧ 2 * M * C ≤ moment χ C L T d + tail χ C T d ∧
    (∃ r ∈ Icc L T, 0 < d r) ∧
    (∀ τ : ℝ → ℝ, (∀ r, 0 < r → d r + τ r = 0) →
      moment χ C L T τ + tail χ C T τ ≤ -(2 * M * C)) := by
  intro d
  obtain ⟨hχ, hC, hMu, hL, hLu, huv, hvT, bounds, left, right⟩ := hs
  have hC0 : 0 < C := lt_of_lt_of_le zero_lt_one hC
  have hv := (hL.trans hLu).trans huv
  have hT := hv.trans hvT
  have hLT := ((hLu.trans huv).trans hvT).le
  have pos (x : ℝ) (hx : x ∈ uIcc L T) : 0 < x :=
    hL.trans_le ((uIcc_of_le hLT ▸ hx : x ∈ Icc L T).1)
  have pp (x : ℝ) : 0 < P χ C x := by
    unfold P
    nlinarith [mul_nonneg (sub_nonneg.mpr hC) (sub_nonneg.mpr (bounds x).2)]
  have pf (x : ℝ) (hx : 0 < x) : 0 < F χ M x := by
    unfold F
    by_cases h : x < u
    · simp [left x h]
    · rw [sub_pos, div_lt_iff₀ hx, one_mul]
      exact (mul_le_of_le_one_right (by positivity) (bounds x).2).trans_lt
        (hMu.trans_le (le_of_not_gt h))
  have reg (x : ℝ) (hx : 0 < x) := regularAt χ M C x hx (pp x) hχ
  have inside (x : ℝ) (hx : 0 < x) (hu : x < u) :
      F χ M x = 1 ∧ Q χ M C x = 0 ∧ deriv (scalar χ M C) x = 0 ∧ d x = 0 := by
    have hf : F χ M =ᶠ[𝓝 x] fun y => 1 - 2 * 0 / y := by
      filter_upwards [Iio_mem_nhds hu] with y hy
      simp [F, left y hy]
    have hp : P χ C =ᶠ[𝓝 x] fun _ => C := by
      filter_upwards [Iio_mem_nhds hu] with y hy
      simp [P, left y hy]
    simpa [d] using collar χ M C x 0 C hx hC0 hf hp c a h
  have outside (x : ℝ) (hx : v < x) :
      F χ M x = 1 - 2 * M / x ∧ Q χ M C x = M / x ^ 2 ∧
      deriv (scalar χ M C) x = 0 ∧ d x = 48 * (c - a) * M ^ 2 / x ^ 6 := by
    have hf : F χ M =ᶠ[𝓝 x] fun y => 1 - 2 * M / y := by
      filter_upwards [Ioi_mem_nhds hx] with y hy
      simp [F, right y hy]
    have hp : P χ C =ᶠ[𝓝 x] fun _ => 1 := by
      filter_upwards [Ioi_mem_nhds hx] with y hy
      rw [P, right y hy]
      ring
    simpa only [one_mul] using collar χ M C x M 1 (hv.trans hx) one_pos hf hp c a h
  have out (x : ℝ) (hx : v < x) := (outside x hx).2.2.2
  obtain ⟨iTail, mTail⟩ := compensation χ M C v T hv.le hvT right c a h out
  obtain ⟨fl, ql, sl, _⟩ := inside L hL hLu
  obtain ⟨ft, qt, st, _⟩ := outside T hvT
  have finite (g : ℝ → ℝ) (hg : ∀ x, 0 < x → ContDiffAt ℝ ∞ g x) :
      IntervalIntegrable (weighted χ C g) volume L T := by
    apply ContinuousOn.intervalIntegrable
    intro x hx
    have hp := (reg x (pos x hx)).p.continuousAt
    have hxg := (hg x (pos x hx)).continuousAt
    exact ((hp.mul (continuousAt_id.pow 2)).mul hxg).continuousWithinAt
  have ir := finite (scalar χ M C) (fun x hx => (reg x hx).s)
  have iw := finite (weylSq χ M C) (fun x hx => (reg x hx).w)
  have ie := finite (euler χ M C) (fun x hx => (reg x hx).e)
  have ib := finite (boxR χ M C) (fun x hx => (reg x hx).b)
  obtain ⟨iFin, sum⟩ := linearity χ M C L T c a h ir iw ie ib
  have mr : moment χ C L T (scalar χ M C) = 2 * M * C := by
    unfold moment
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun x hx => fluxR χ M C x (pos x hx) (pp x) hχ (reg x (pos x hx))) ir]
    unfold primitiveR
    rw [left L hLu, right T hvT, ql, qt]
    field_simp
    ring
  have me : moment χ C L T (euler χ M C) = -16 * M ^ 2 / T ^ 3 := by
    unfold moment
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun x hx => fluxE χ M C x (pos x hx) (pp x) (reg x (pos x hx))) ie]
    unfold primitiveE
    rw [fl, ft, ql, qt]
    field_simp
    ring
  have mb : moment χ C L T (boxR χ M C) = 0 := by
    unfold moment
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun x hx => fluxB χ M C x (pos x hx) (pp x) (reg x (pos x hx))) ib]
    simp [primitiveB, sl, st]
  have total : moment χ C L T d + tail χ C T d =
      2 * M * C + c * (moment χ C L T (weylSq χ M C) + 16 * M ^ 2 / T ^ 3) := by
    unfold d
    rw [sum, mr, me, mb, mTail]
    ring
  have hm : 0 < 2 * M * C := by positivity
  have bound : 2 * M * C ≤ moment χ C L T d + tail χ C T d := by
    have hw : 0 ≤ moment χ C L T (weylSq χ M C) :=
      intervalIntegral.integral_nonneg hLT (fun x _ =>
        mul_nonneg (mul_nonneg (pp x).le (sq_nonneg x)) (curvature χ M C x).1)
    rw [total]
    exact le_add_of_nonneg_right (by positivity)
  refine ⟨fun x hx => ⟨pf x hx, pp x, lapse χ M C x (pf x hx) (reg x hx),
    (curvature χ M C x).1⟩, fun x hx hu => (inside x hx hu).2.2.2, out,
    iFin, iTail, mr, me, mb, mTail, total, hm, bound, ?_, ?_⟩
  · by_cases ha : a < c
    · refine ⟨T, ⟨hLT, le_rfl⟩, ?_⟩
      rw [out T hvT]
      positivity
    by_contra! hn
    have hn' : 0 ≤ ∫ x in L..T, -weighted χ C d x := by
      apply intervalIntegral.integral_nonneg hLT
      intro x hx
      exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos
        (mul_nonneg (pp x).le (sq_nonneg x)) (hn x hx))
    rw [intervalIntegral.integral_neg] at hn'
    have ho : tail χ C T d ≤ 0 := by
      unfold d
      rw [mTail]
      exact div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos (by norm_num) (sub_nonpos.mpr (le_of_not_gt ha)))
        (sq_nonneg M)) (by positivity)
    unfold moment at bound
    linarith only [hm, bound, ho, hn']
  · intro τ hτ
    have cancel (x : ℝ) (hx : 0 < x) : weighted χ C τ x = -weighted χ C d x := by
      have eq : τ x = -d x := by linarith only [hτ x hx]
      rw [weighted, weighted, eq, mul_neg]
    have mf : moment χ C L T τ = -moment χ C L T d := by
      unfold moment
      rw [← intervalIntegral.integral_neg]
      exact intervalIntegral.integral_congr (fun x hx => cancel x (pos x hx))
    have mt : tail χ C T τ = -tail χ C T d := by
      unfold tail
      rw [← integral_neg]
      exact setIntegral_congr_fun measurableSet_Ioi (fun x hx => cancel x (hT.trans hx))
    rw [mf, mt, ← neg_add]
    exact neg_le_neg bound

end ShellTrace
