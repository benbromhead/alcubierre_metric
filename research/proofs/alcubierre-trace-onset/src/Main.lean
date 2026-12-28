import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Warp

abbrev E := Fin 4 → ℝ
abbrev P := Fin 3 → ℝ
abbrev Shift := E → P

def e (i : Fin 4) : E := Pi.single i 1
def D (i : Fin 4) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (e i)
def N (b : Shift) (p : E) : E := Fin.cons 1 (b p)
abbrev Idx := Option (Fin 3)
def frame (b : Shift) (p : E) : Idx → E
  | none => N b p
  | some i => e i.succ

def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + ∑ i : Fin 3, (v i.succ - b p i * v 0) * (w i.succ - b p i * w 0)

def sgn : Idx → ℝ
  | none => -1
  | some _ => 1

def df (b : Shift) (p : E) (x : Idx) (f : E → ℝ) : ℝ :=
  fderiv ℝ f p (frame b p x)

def bracket (b : Shift) (p : E) (x y : Idx) : E :=
  fun k => df b p x (fun q => frame b q y k) - df b p y (fun q => frame b q x k)

def c (b : Shift) (p : E) (x y z : Idx) : ℝ :=
  g b p (bracket b p x y) (frame b p z)

-- Koszul formula in an orthonormal frame, with output index raised.
def conn (b : Shift) (p : E) (x y z : Idx) : ℝ :=
  sgn z * (c b p x y z - c b p y z x + c b p z x y) / 2

-- Output component w of R(x,y)z.
def riemann (b : Shift) (p : E) (x y z w : Idx) : ℝ :=
  df b p x (fun q => conn b q y z w) - df b p y (fun q => conn b q x z w) +
  ∑ k : Idx, (conn b p y z k * conn b p x k w -
    conn b p x z k * conn b p y k w - sgn k * c b p x y k * conn b p k z w)

def ricci (b : Shift) (p : E) (x y : Idx) : ℝ :=
  ∑ k : Idx, riemann b p k x y k

def scalar (b : Shift) (p : E) : ℝ :=
  ∑ k : Idx, sgn k * ricci b p k k

-- Orthonormal frame trace of the Hessian; conn already has the output index raised.
def wave (b : Shift) (S : E → ℝ) (p : E) : ℝ :=
  ∑ i, sgn i * (df b p i (fun q => df b q i S) - ∑ j, conn b p i i j * df b p j S)

abbrev Slot := Idx × Idx × Idx × Idx

def component (b : Shift) (p : E) (I : Slot) : ℝ :=
  riemann b p I.1 I.2.1 I.2.2.1 I.2.2.2

-- All fixed homogeneous quadratics of frame components, including the zero one.
def netTrace (b : Shift) (d : ℝ) (C : Slot → Slot → ℝ) (p : E) : ℝ :=
  -scalar b p + d * wave b (scalar b) p +
    ∑ I, ∑ J, C I J * component b p I * component b p J

def tanhWall (σ R : ℝ) (q : P) : ℝ :=
  let r := Real.sqrt (∑ i, (q i)^2)
  (Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R))

def offset (X : ℝ → ℝ) (p : E) : P :=
  fun i => p i.succ - (Pi.single 0 (X (p 0)) : P) i

def launch (σ R : ℝ) (V X : ℝ → ℝ) : Shift :=
  fun p => Pi.single 0 (V (p 0) * tanhWall σ R (offset X p))

def track (X : ℝ → ℝ) (t : ℝ) (q : P) : E := Fin.cons t (q + Pi.single 0 (X t))

-- One sequence of times per launch and wave coefficient. It works eventually for
-- each fixed wall, quadratic, and pair of offsets on opposite sides (not uniformly).
def B (b : Shift) (p : E) (i j : Fin 3) : ℝ := D i.succ (fun q => b q j) p
def K (b : Shift) (p : E) (i j : Fin 3) : ℝ := (B b p i j + B b p j i) / 2
def A (b : Shift) (p : E) (i j : Fin 3) : ℝ := (B b p i j - B b p j i) / 2
def θ (b : Shift) (p : E) : ℝ := ∑ i, K b p i i

def Dn (b : Shift) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (N b p)

lemma K_symm (b : Shift) (p : E) (i j : Fin 3) : K b p i j = K b p j i := by
  simp only [K, add_comm]

lemma A_skew (b : Shift) (p : E) (i j : Fin 3) : A b p i j = -A b p j i := by
  unfold A; ring

private lemma c_eval (b : Shift) (p : E) (x y z : Idx) : c b p x y z =
    match x, y, z with
    | some i, none, some j => B b p i j
    | none, some i, some j => -B b p i j
    | _, _, _ => 0 := by
  cases x <;> cases y <;> cases z <;>
    simp [c, g, bracket, df, frame, N, B, D, e, Pi.single_apply, mul_ite]

private lemma conn_eval (b : Shift) (p : E) (x y z : Idx) : conn b p x y z =
    match x, y, z with
    | some i, none, some j => K b p i j
    | none, some i, some j => -A b p i j
    | some i, some j, none => K b p i j
    | _, _, _ => 0 := by
  cases x <;> cases y <;> cases z <;> simp [conn, c_eval, sgn, K, A]
  ring


lemma normal_components (b : Shift) (p : E) :
    ricci b p none none = ∑ i : Fin 3, riemann b p (some i) none none (some i) := by
  rw [ricci, Fintype.sum_option]
  suffices riemann b p none none none none = 0 by rw [this, zero_add]
  simp [riemann, conn_eval, c_eval]

lemma tidal (b : Shift) (p : E) (i j : Fin 3) :
    riemann b p (some i) none none (some j) = -Dn b (fun q => K b q i j) p -
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) -
      (∑ k, K b p i k * K b p k j) := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, sgn, df, frame, Dn]
  conv_rhs => rw [← sub_add_eq_sub_sub, ← Finset.sum_add_distrib, sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold K A; ring

lemma gauss (b : Shift) (p : E) (k i j l : Fin 3) :
    riemann b p (some k) (some i) (some j) (some l) =
      K b p i j * K b p k l - K b p k j * K b p i l := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, df]

lemma time_spatial (b : Shift) (p : E) (i j : Fin 3) :
    riemann b p none (some i) (some j) none = Dn b (fun q => K b q i j) p +
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) +
      (∑ k, K b p i k * K b p k j) := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, sgn, df, frame, Dn]
  conv_rhs => rw [add_assoc, ← Finset.sum_add_distrib]
  congr 1
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold K A; ring

lemma spatial_ricci (b : Shift) (p : E) (i j : Fin 3) :
    ricci b p (some i) (some j) = Dn b (fun q => K b q i j) p +
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) + θ b p * K b p i j := by
  simp only [ricci, Fintype.sum_option, time_spatial, gauss, Finset.sum_sub_distrib,
    ← Finset.mul_sum, θ]
  simp_rw [mul_comm (K b p i j), mul_comm (K b p i _)]
  ring


private lemma tr_rotation (b : Shift) (p : E) :
    (∑ i, ∑ k, (A b p i k * K b p k i + A b p i k * K b p i k)) = 0 := by
  let f := fun i k => A b p i k * K b p k i + A b p i k * K b p i k
  have he : (∑ i, ∑ k, f i k) = -(∑ i, ∑ k, f i k) := by
    conv_lhs => rw [Finset.sum_comm]
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro k _
    unfold f
    rw [A_skew b p k i]
    ring
  change (∑ i, ∑ k, f i k) = 0
  linarith


def Starts (a : ℝ) (f : ℝ → ℝ) := ∀ T > a, ∃ t ∈ Ioo a T, f t ≠ 0

theorem starts_next {a : ℝ} {f g : ℝ → ℝ} (hf : f a = 0)
    (h : Starts a f) (hd : ∀ t, HasDerivAt f (g t) t) : Starts a g := by
  intro T hT
  obtain ⟨u,hu,hne⟩ := h T hT
  obtain ⟨c,hc,dc⟩ := exists_hasDerivAt_eq_slope f g hu.1
    (fun t _ => (hd t).continuousAt.continuousWithinAt) (fun t _ => hd t)
  refine ⟨c,⟨hc.1, hc.2.trans hu.2⟩, ?_⟩
  rw [dc, hf, sub_zero]
  exact div_ne_zero hne (sub_pos.mpr hu.1).ne'

theorem peak_seq {a : ℝ} {J : ℝ → ℝ} (hc : Continuous J)
    (hz : J a = 0) (hs : Starts a J) :
    ∃ s : ℕ → ℝ, Tendsto s atTop (𝓝[>] a) ∧ ∀ n,
      J (s n) ≠ 0 ∧ ∀ u ∈ Icc a (s n), ‖J u‖ ≤ ‖J (s n)‖ := by
  apply (frequently_iff_seq_forall (l := 𝓝[>] a) (p := fun t => J t ≠ 0 ∧ ∀ u ∈ Icc a t, ‖J u‖ ≤ ‖J t‖)).mp
  rw [(nhdsGT_basis a).frequently_iff]
  intro T hT
  obtain ⟨t,ht,hne⟩ := hs T hT
  obtain ⟨s,hs,hm⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr ht.1.le) hc.norm.continuousOn
  have hsne : J s ≠ 0 := norm_pos_iff.mp ((norm_pos_iff.mpr hne).trans_le (hm (right_mem_Icc.mpr ht.1.le)))
  refine ⟨s, ⟨hs.1.lt_of_ne ?_, hs.2.trans_lt ht.2⟩, hsne, fun u hu => hm ⟨hu.1,hu.2.trans hs.2⟩⟩
  intro h; exact hsne (h ▸ hz)

theorem below_peak {a : ℝ} {s : ℕ → ℝ} {f g J : ℝ → ℝ}
    (hs : Tendsto s atTop (𝓝[>] a)) (hz : f a = 0)
    (hd : ∀ t, HasDerivAt f (g t) t) (hne : ∀ n, J (s n) ≠ 0)
    (hg : ∀ᶠ n in atTop, ∀ u ∈ Icc a (s n), ‖g u‖ ≤ ‖J (s n)‖) :
    (∀ᶠ n in atTop, ∀ u ∈ Icc a (s n), ‖f u‖ ≤ ‖J (s n)‖) ∧
    Tendsto (fun n => f (s n) / J (s n)) atTop (𝓝 0) := by
  obtain ⟨h1,h2⟩ := tendsto_nhdsWithin_iff.mp hs
  have h3 : Tendsto (fun n => s n - a) atTop (𝓝 0) := by simpa using h1.sub_const a
  have est : ∀ᶠ n in atTop, ∀ u ∈ Icc a (s n), ‖f u‖ ≤ ‖J (s n)‖ * (s n - a) := by
    filter_upwards [hg] with n hn u hu
    have h := norm_image_sub_le_of_norm_deriv_le_segment' (a := a) (b := s n) (f' := g)
      (fun t _ => (hd t).hasDerivWithinAt) (fun t ht => hn t ⟨ht.1,ht.2.le⟩) u hu
    rw [hz,sub_zero] at h
    exact h.trans (mul_le_mul_of_nonneg_left (sub_le_sub_right hu.2 a) (norm_nonneg _))
  constructor
  · filter_upwards [est, h3.eventually (gt_mem_nhds zero_lt_one)] with n hn ht u hu
    exact (hn u hu).trans (mul_le_of_le_one_right (norm_nonneg _) (le_of_lt ht))
  apply squeeze_zero_norm' _ h3
  filter_upwards [est,h2] with n hn ht
  rw [norm_div, div_le_iff₀ (norm_pos_iff.mpr (hne n)),mul_comm]
  exact hn _ (right_mem_Icc.mpr (le_of_lt ht))

private def trWall (σ R : ℝ) (X : ℝ → ℝ) (p : E) : ℝ := tanhWall σ R (offset X p)

private def trLong (f : E → ℝ) : Shift := fun p => Pi.single 0 (f p)

private def trMul (W : ℝ → ℝ) (F : E → ℝ) (p : E) : ℝ := W (p 0) * F p

private def trD (b : Shift) (i : Idx) (F : E → ℝ) (p : E) : ℝ := df b p i F

private def trTime (i : Idx) : ℝ := if i = none then 1 else 0

private def trWaveL (b : Shift) (F : E → ℝ) (p : E) : ℝ :=
  -2 * trD b none F p - (∑ i, sgn i * conn b p i i none) * F p

private def trPure (p : E) (V : ℝ → ℝ) (f : E → ℝ) : Prop :=
  ∃ A : E → ℝ, ContDiffAt ℝ ∞ A p ∧ f =ᶠ[𝓝 p] trMul V A

private def trLin (p : E) (V : ℝ → ℝ) (f : E → ℝ) : Prop :=
  ∃ A H : E → ℝ, ContDiffAt ℝ ∞ A p ∧ ContDiffAt ℝ ∞ H p ∧
    f =ᶠ[𝓝 p] trMul (deriv V) A + trMul V H

private def trLead (d : ℝ) : ℝ := if d = 0 then 1 else d

private structure TrSeq (V : ℝ → ℝ) (a d : ℝ) (s : ℕ → ℝ) (J : ℕ → ℝ) : Prop where
  right : Tendsto s atTop (𝓝[>] a)
  nz : ∀ n, J n ≠ 0
  small : Tendsto J atTop (𝓝 0)
  v0 : Tendsto (fun n => V (s n) / J n) atTop (𝓝 0)
  v1 : Tendsto (fun n => deriv V (s n) / J n) atTop (𝓝 (if d = 0 then 1 else 0))
  v2 : Tendsto (fun n => d * deriv (deriv V) (s n) / J n) atTop (𝓝 0)
  v3 : Tendsto (fun n => d * deriv (deriv (deriv V)) (s n) / J n) atTop (𝓝 d)

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem trPeak_past (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ a, V t = 0) :
    ∀ t ≤ a, deriv V t = 0 := by
  intro t ht
  have hu := uniqueDiffOn_Iic a t ht
  have hD : HasDerivWithinAt V 0 (Iic a) t :=
    (hasDerivWithinAt_const t (Iic a) (0 : ℝ)).congr hpast (hpast t ht)
  rw [← (hV.differentiable (by simp) t).derivWithin hu, hD.derivWithin hu]

private theorem tr_seq (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ a, V t = 0)
    (hstart : ∀ T > a, ∃ t ∈ Ioo a T, V t ≠ 0) (d : ℝ) :
    ∃ s J : ℕ → ℝ, TrSeq V a d s J := by
  obtain ⟨hD₀, h₁⟩ := contDiff_infty_iff_deriv.mp hV
  have hd₀ := fun t => (hD₀ t).hasDerivAt
  have hp₁ := trPeak_past hV hpast
  have hs₁ := starts_next (hpast a le_rfl) hstart hd₀
  by_cases hd : d = 0
  · subst d
    obtain ⟨s, hs, hP⟩ := peak_seq h₁.continuous (hp₁ a le_rfl) hs₁
    have hn := fun n => (hP n).1
    have hv₀ := (below_peak (J := deriv V) hs (hpast a le_rfl) hd₀ hn
      (Eventually.of_forall (fun n => (hP n).2))).2
    refine ⟨s, fun n => deriv V (s n), hs, hn, ?_, hv₀, ?_, ?_, ?_⟩
    · rw [← hp₁ a le_rfl]
      exact (h₁.continuous.tendsto a).comp (hs.mono_right nhdsWithin_le_nhds)
    · simp only [div_self (hn _)]
      exact tendsto_const_nhds
    · simp only [zero_mul, zero_div]
      exact tendsto_const_nhds
    · simp only [zero_mul, zero_div]
      exact tendsto_const_nhds
  · obtain ⟨hD₁, h₂⟩ := contDiff_infty_iff_deriv.mp h₁
    obtain ⟨hD₂, h₃⟩ := contDiff_infty_iff_deriv.mp h₂
    have hd₁ := fun t => (hD₁ t).hasDerivAt
    have hd₂ := fun t => (hD₂ t).hasDerivAt
    have hp₂ := trPeak_past h₁ hp₁
    have hp₃ := trPeak_past h₂ hp₂
    have hs₂ := starts_next (hp₁ a le_rfl) hs₁ hd₁
    have hs₃ := starts_next (hp₂ a le_rfl) hs₂ hd₂
    obtain ⟨s, hs, hP⟩ := peak_seq h₃.continuous (hp₃ a le_rfl) hs₃
    let U := deriv (deriv (deriv V))
    have hn := fun n => (hP n).1
    obtain ⟨hb₂, hv₂⟩ := below_peak (J := U) hs (hp₂ a le_rfl) hd₂ hn
      (Eventually.of_forall (fun n => (hP n).2))
    obtain ⟨hb₁, hv₁⟩ := below_peak (J := U) hs (hp₁ a le_rfl) hd₁ hn hb₂
    have hv₀ := (below_peak (J := U) hs (hpast a le_rfl) hd₀ hn hb₁).2
    refine ⟨s, fun n => U (s n), hs, hn, ?_, hv₀, ?_, ?_, ?_⟩
    · rw [← hp₃ a le_rfl]
      exact (h₃.continuous.tendsto a).comp (hs.mono_right nhdsWithin_le_nhds)
    · rwa [ite_eq_right hd]
    · simpa only [mul_div_assoc, mul_zero] using hv₂.const_mul d
    · simp only [U, mul_div_assoc, div_self (hn _), mul_one]
      exact tendsto_const_nhds

private theorem tr_sign {x y L M : ℝ} {u v : ℕ → ℝ} (hx : 0 < x) (hy : y < 0)
    (hL : x * L < 0) (hM : y * M < 0) (hne : ∀ n, J n ≠ 0)
    (hu : Tendsto (fun n => u n / J n) atTop (𝓝 (-trLead d * (2 * L))))
    (hv : Tendsto (fun n => v n / J n) atTop (𝓝 (-trLead d * (2 * M)))) :
    ∀ᶠ n in atTop, u n * v n < 0 := by
  have hl : L < 0 := neg_of_mul_neg_right hL hx.le
  have hm : 0 < M := pos_of_mul_neg_right hM hy.le
  have hne' : trLead d ≠ 0 := by by_cases hd : d = 0 <;> simp [trLead, hd]
  have hprod : -trLead d * (2 * L) * (-trLead d * (2 * M)) < 0 := by
    rw [show -trLead d * (2 * L) * (-trLead d * (2 * M)) = (2 * trLead d)^2 * (L * M) by ring]
    exact mul_neg_of_pos_of_neg (by positivity) (mul_neg_of_neg_of_pos hl hm)
  filter_upwards [(hu.mul hv).eventually_lt_const hprod] with n hn
  change u n / J n * (v n / J n) < 0 at hn
  rw [div_mul_div_comm, ← sq] at hn
  simpa using (div_lt_iff₀ (sq_pos_of_ne_zero (hne n))).mp hn

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_hess_line {ι : Type} [Fintype ι] {φ : (ι → ℝ) → ℝ} {x : ι → ℝ}
    (hf : ContDiffAt ℝ ∞ φ x) (v : ι → ℝ) :
    HasDerivAt (fun t : ℝ => φ (x + t • v)) (fderiv ℝ φ x v) 0 := by
  have hv : HasDerivAt (fun t : ℝ => x + t • v) v 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const v).const_add x
  have hd : DifferentiableAt ℝ φ (x + (0 : ℝ) • v) := by
    simpa using hf.differentiableAt (by simp)
  simpa [Function.comp_def] using hd.hasFDerivAt.comp_hasDerivAt 0 hv

private theorem tr_hess_tanh (x : ℝ) :
    HasDerivAt Real.tanh (1 / Real.cosh x ^ 2) x := by
  have h := (Real.hasDerivAt_sinh x).div (Real.hasDerivAt_cosh x) (Real.cosh_pos x).ne'
  rw [← sq, ← sq, Real.cosh_sq_sub_sinh_sq] at h
  rwa [show Real.tanh = Real.sinh / Real.cosh from funext Real.tanh_eq_sinh_div_cosh]

private theorem tr_radial (hσ : 0 < σ) (hR : 0 < R) (hq : q 0 ≠ 0) :
    ContDiffAt ℝ ∞ (tanhWall σ R) q ∧
    q 0 * fderiv ℝ (tanhWall σ R) q (Pi.single 0 1) < 0 := by
  let r := Real.sqrt (∑ i, (q i)^2)
  have hsum : 0 < ∑ i, (q i)^2 := by
    rw [Fin.sum_univ_succ]
    exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hq) (Finset.sum_nonneg fun i _ => sq_nonneg _)
  have hr : 0 < r := Real.sqrt_pos.mpr hsum
  have hden : 0 < 2 * Real.tanh (σ * R) := by
    rw [Real.tanh_eq_sinh_div_cosh]
    exact mul_pos two_pos (div_pos (Real.sinh_pos_iff.mpr (mul_pos hσ hR)) (Real.cosh_pos _))
  have ht : ContDiff ℝ ∞ Real.tanh := by
    rw [show Real.tanh = Real.sinh / Real.cosh from funext Real.tanh_eq_sinh_div_cosh]
    exact Real.contDiff_sinh.div Real.contDiff_cosh fun x => (Real.cosh_pos x).ne'
  have hs : ContDiffAt ℝ ∞ (tanhWall σ R) q := by
    have hc : ContDiffAt ℝ ∞ (fun y : P => Real.sqrt (∑ i, (y i)^2)) q :=
      ContDiffAt.sqrt (by fun_prop) hsum.ne'
    unfold tanhWall
    fun_prop (disch := exact hden.ne')
  refine ⟨hs, ?_⟩
  let v : P := Pi.single 0 1
  let ρ := fun t : ℝ => Real.sqrt (∑ i, ((q + t • v) i)^2)
  have hρ : HasDerivAt ρ (q 0 / r) 0 := by
    have hd : HasDerivAt (fun t : ℝ => ∑ i, ((q + t • v) i)^2) (2 * q 0) 0 := by
      simp [Fin.sum_univ_succ, v, Pi.single_apply]
      simpa using ((((hasDerivAt_id' (0 : ℝ)).const_add (q 0)).pow 2).add_const
        (q 1 ^ 2 + q 2 ^ 2))
    have h := hd.sqrt (by simpa using hsum.ne')
    simpa [ρ, r, mul_div_mul_left _ _ (show (2 : ℝ) ≠ 0 by norm_num)] using h
  have hp := (tr_hess_tanh _).comp 0 ((hρ.add_const R).const_mul σ)
  have hm := (tr_hess_tanh _).comp 0 ((hρ.sub_const R).const_mul σ)
  have h := (hp.sub hm).div_const (2 * Real.tanh (σ * R))
  have hr0 : ρ 0 = r := by simp [ρ, r]
  rw [hr0] at h
  rw [(tr_hess_line hs v).unique h]
  have hh : Real.cosh (σ * (r - R)) < Real.cosh (σ * (r + R)) := by
    rw [Real.cosh_lt_cosh, abs_mul, abs_mul]
    apply mul_lt_mul_of_pos_left _ (abs_pos.mpr hσ.ne')
    rw [abs_of_pos (add_pos hr hR), abs_lt]
    constructor <;> linarith
  have hneg := sub_neg.mpr (one_div_lt_one_div_of_lt (sq_pos_of_pos (Real.cosh_pos _))
    (pow_lt_pow_left₀ hh (Real.cosh_pos _).le (by decide : (2 : ℕ) ≠ 0)))
  convert mul_neg_of_neg_of_pos hneg (show 0 < q 0 ^ 2 * σ / r / (2 * Real.tanh (σ * R)) by
    exact div_pos (div_pos (mul_pos (sq_pos_of_ne_zero hq) hσ) hr) hden) using 1
  ring

private theorem tr_track (hV : ContDiff ℝ ∞ V) (hX : ∀ t, HasDerivAt X (V t) t)
    (hσ : 0 < σ) (hR : 0 < R) (hq : q 0 ≠ 0) (a : ℝ) :
    Continuous (fun t => track X t q) ∧ (∀ t, track X t q 0 = t) ∧
    ContDiffAt ℝ ∞ (trWall σ R X) (track X a q) ∧
    q 0 * D 1 (trWall σ R X) (track X a q) < 0 := by
  have hx : ContDiff ℝ ∞ X := by
    rw [contDiff_infty_iff_deriv, show deriv X = V from funext fun t => (hX t).deriv]
    exact ⟨fun t => (hX t).differentiableAt, hV⟩
  have hc : Continuous (fun t => track X t q) := by
    apply continuous_pi
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_id
    | succ j =>
      simp only [track, Fin.cons_succ, Pi.add_apply, Pi.single_apply]
      split <;> fun_prop
  have ho : ContDiff ℝ ∞ (offset X) := by
    apply contDiff_pi.mpr
    intro i
    simp only [offset, Pi.single_apply]
    split <;> fun_prop
  obtain ⟨hwall,hneg⟩ := tr_radial hσ hR hq
  have he : offset X (track X a q) = q := by
    ext i
    simp [offset, track]
  have hs : ContDiffAt ℝ ∞ (trWall σ R X) (track X a q) := by
    exact ContDiffAt.comp _ (g := tanhWall σ R) (by rwa [he]) ho.contDiffAt
  refine ⟨hc, fun _ => rfl, hs, ?_⟩
  have ht : (fun t : ℝ => trWall σ R X (track X a q + t • e 1)) =
      (fun t : ℝ => tanhWall σ R (q + t • (Pi.single 0 1 : P))) := by
    funext t
    unfold trWall
    congr 1
    ext i
    have h1 : e 1 i.succ = (Pi.single 0 1 : P) i := by fin_cases i <;> simp [e]
    have h0 : e 1 0 = 0 := by simp [e]
    simp [offset, track, h1, h0]
    ring
  have hd := tr_hess_line hs (e 1)
  rw [ht] at hd
  rw [D, hd.unique (tr_hess_line hwall _)]
  exact hneg

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_scalar (b : Shift) (p : E) :
    scalar b p = 2 * (∑ i, Dn b (fun q => K b q i i) p) + (θ b p)^2 +
      ∑ i, ∑ j, (K b p i j)^2 := by
  rw [scalar, Fintype.sum_option]
  simp only [sgn, normal_components, tidal, spatial_ricci, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum]
  have h : (∑ i, ∑ j, K b p i j * K b p j i) = ∑ i, ∑ j, (K b p i j)^2 := by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [K_symm b p j i, sq]
  rw [h]
  have rot := tr_rotation b p
  simp only [Finset.sum_add_distrib] at rot
  unfold θ
  linarith only [rot]

private theorem tr_long (f : E → ℝ) (p : E) :
    scalar (trLong f) p = 2 * Dn (trLong f) (D 1 f) p + 2 * D 1 f p ^ 2 +
      (D 2 f p ^ 2 + D 3 f p ^ 2) / 2 := by
  rw [tr_scalar]
  simp [θ, K, B, trLong, Pi.single_apply, Fin.sum_univ_succ, Dn, D, add_self_div_two]
  ring!

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_smooth_mul (hW : ContDiff ℝ ∞ W) (hF : ContDiffAt ℝ ∞ F p) :
    ContDiffAt ℝ ∞ (trMul W F) p := by
  exact (hW.contDiffAt.comp p (contDiffAt_apply ℝ (fun _ : Fin 4 => ℝ) 0 p)).mul hF

private theorem tr_smooth_long (hf : ContDiffAt ℝ ∞ f p) :
    ContDiffAt ℝ ∞ (trLong f) p := by
  apply contDiffAt_pi.mpr
  intro j
  by_cases hj : j = 0
  · simpa only [trLong, hj, Pi.single_eq_same] using hf
  · simp only [trLong, Pi.single_eq_of_ne hj]
    exact contDiffAt_const

private theorem tr_smooth_D (hf : ContDiffAt ℝ ∞ f p) (i : Fin 4) :
    ContDiffAt ℝ ∞ (D i f) p := by
  exact (hf.fderiv_right (m := ∞) (by simp)).clm_apply (contDiffAt_const (c := e i))

private theorem tr_smooth_frame (hb : ContDiffAt ℝ ∞ b p) (i : Idx) :
    ContDiffAt ℝ ∞ (fun x => frame b x i) p := by
  cases i with
  | some i => exact contDiffAt_const (c := e i.succ)
  | none =>
    apply contDiffAt_pi.mpr
    intro j
    cases j using Fin.cases with
    | zero => exact contDiffAt_const (c := (1 : ℝ))
    | succ j => simpa only [frame, N, Fin.cons_succ] using contDiffAt_pi.mp hb j

private theorem tr_smooth_trD (hb : ContDiffAt ℝ ∞ b p) (hf : ContDiffAt ℝ ∞ f p) (i : Idx) :
    ContDiffAt ℝ ∞ (trD b i f) p := by
  exact (hf.fderiv_right (m := ∞) (by simp)).clm_apply (tr_smooth_frame hb i)

private theorem tr_smooth_c (hb : ContDiffAt ℝ ∞ b p) (i j k : Idx) :
    ContDiffAt ℝ ∞ (fun x => c b x i j k) p := by
  have hB (a l : Fin 3) : ContDiffAt ℝ ∞ (fun x => B b x a l) p :=
    tr_smooth_D (contDiffAt_pi.mp hb l) a.succ
  cases i <;> cases j <;> cases k <;> simp only [c_eval] <;>
    first | exact contDiffAt_const | exact hB _ _ | exact (hB _ _).neg

private theorem tr_smooth_conn (hb : ContDiffAt ℝ ∞ b p) (i j k : Idx) :
    ContDiffAt ℝ ∞ (fun x => conn b x i j k) p := by
  exact (contDiffAt_const.mul (((tr_smooth_c hb i j k).sub (tr_smooth_c hb j k i)).add
    (tr_smooth_c hb k i j))).div_const 2

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_D_congr (b : Shift) (i : Idx) (h : f =ᶠ[𝓝 p] g) :
    trD b i f =ᶠ[𝓝 p] trD b i g := by
  filter_upwards [h.fderiv (𝕜 := ℝ)] with x hx
  exact congrArg (fun L : E →L[ℝ] ℝ => L (frame b x i)) hx
private theorem tr_D_add (b : Shift) (i : Idx) (hf : ContDiffAt ℝ ∞ f p)
    (hg : ContDiffAt ℝ ∞ g p) : trD b i (f + g) =ᶠ[𝓝 p] trD b i f + trD b i g := by
  filter_upwards [(hf.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).eventually (by simp),
    (hg.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).eventually (by simp)] with x hx hy
  simp only [trD, df, fderiv_add (hx.differentiableAt one_ne_zero) (hy.differentiableAt one_ne_zero),
    Pi.add_apply, add_apply]
private theorem tr_D_mul (b : Shift) (i : Idx) (hW : ContDiff ℝ ∞ W)
    (hF : ContDiffAt ℝ ∞ F p) :
    trD b i (trMul W F) =ᶠ[𝓝 p]
      fun x => deriv W (x 0) * trTime i * F x + W (x 0) * trD b i F x := by
  filter_upwards [(hF.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).eventually (by simp)] with x hx
  have hc : frame b x i 0 = trTime i := by cases i <;> simp [frame, trTime, N, e]
  have ht := (hW.differentiable (by simp) (x 0)).hasDerivAt.comp_hasFDerivAt x
    (hasFDerivAt_apply (𝕜 := ℝ) (i := (0 : Fin 4)) x)
  have hd := ht.mul (hx.differentiableAt one_ne_zero).hasFDerivAt
  refine (congrArg (fun L : E →L[ℝ] ℝ => L (frame b x i)) hd.fderiv).trans ?_
  simp [hc, trD, df]
  ring
private theorem tr_D_space (i : Fin 3) (hW : ContDiff ℝ ∞ W)
    (hF : ContDiffAt ℝ ∞ F p) :
    D i.succ (trMul W F) =ᶠ[𝓝 p] trMul W (D i.succ F) := by
  filter_upwards [tr_D_mul 0 (some i) hW hF] with x hx
  simpa [trTime, trD, df, frame, trMul, D] using hx

-- SCALAR-FORM. tr_long, SMOOTH, PRODUCT. Obtain the exact leading term from
-- Dn(V D₁F). A possible H is 2*Dn(D₁F) + V*(2*(D₁F)^2+((D₂F)^2+(D₃F)^2)/2).
private theorem tr_scalar_form (hV : ContDiff ℝ ∞ V) (hF : ContDiffAt ℝ ∞ F p) :
    ∃ H : E → ℝ, ContDiffAt ℝ ∞ H p ∧
      scalar (trLong (trMul V F)) =ᶠ[𝓝 p]
        trMul (deriv V) (fun x => 2 * D 1 F x) + trMul V H := by
  let b := trLong (trMul V F)
  have hb : ContDiffAt ℝ ∞ b p := tr_smooth_long (tr_smooth_mul hV hF)
  have h₁ := tr_smooth_D hF 1
  have h₂ := tr_smooth_D hF 2
  have h₃ := tr_smooth_D hF 3
  have hn := tr_smooth_trD hb h₁ none
  have hv : ContDiffAt ℝ ∞ (fun x : E => V (x 0)) p := hV.contDiffAt.comp p (by fun_prop)
  refine ⟨fun x => 2 * trD b none (D 1 F) x +
    V (x 0) * (2 * D 1 F x ^ 2 + (D 2 F x ^ 2 + D 3 F x ^ 2) / 2), ?_, ?_⟩
  · exact (contDiffAt_const.mul hn).add (hv.mul ((contDiffAt_const.mul (h₁.pow 2)).add
      (((h₂.pow 2).add (h₃.pow 2)).div_const 2)))
  have hd₁ : D 1 (trMul V F) =ᶠ[𝓝 p] trMul V (D 1 F) := tr_D_space 0 hV hF
  have hd₂ : D 2 (trMul V F) =ᶠ[𝓝 p] trMul V (D 2 F) := tr_D_space 1 hV hF
  have hd₃ : D 3 (trMul V F) =ᶠ[𝓝 p] trMul V (D 3 F) := tr_D_space 2 hV hF
  have hd := (tr_D_congr b none hd₁).trans (tr_D_mul b none hV h₁)
  filter_upwards [hd₁, hd₂, hd₃, hd] with x hx₁ hx₂ hx₃ hx
  rw [tr_long]
  change 2 * trD b none (D 1 (trMul V F)) x + _ + _ = _
  rw [hx, hx₁, hx₂, hx₃]
  simp only [trMul, trTime, ite_true, Pi.add_apply]
  ring

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_conn_pure (hV : ContDiff ℝ ∞ V) (hF : ContDiffAt ℝ ∞ F p)
    (i j k : Idx) : trPure p V (fun x => conn (trLong (trMul V F)) x i j k) := by
  refine ⟨fun x => conn (trLong F) x i j k, tr_smooth_conn (tr_smooth_long hF) i j k, ?_⟩
  have hD : ∀ᶠ x in 𝓝 p, ∀ l : Fin 3,
      D l.succ (trMul V F) x = trMul V (D l.succ F) x :=
    eventually_all.mpr fun l => tr_D_space l hV hF
  filter_upwards [hD] with x hx
  have hB (l m : Fin 3) : B (trLong (trMul V F)) x l m = V (x 0) * B (trLong F) x l m := by
    by_cases h : m = 0
    · simp [B, trLong, h]
      exact hx l
    · simp [B, trLong, h, D]
  cases i <;> cases j <;> cases k <;> simp [trMul, conn_eval, K, A, hB] <;> ring

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_lin_add (hf : trLin p V f) (hg : trLin p V g) :
    trLin p V (fun x => f x + g x) := by
  obtain ⟨A, H, hA, hH, h₁⟩ := hf
  obtain ⟨B, K, hB, hK, h₂⟩ := hg
  refine ⟨fun x => A x + B x, fun x => H x + K x, hA.add hB, hH.add hK, ?_⟩
  filter_upwards [h₁, h₂] with x hx hy
  simp only [hx, hy, Pi.add_apply, trMul]
  ring

private theorem tr_lin_sub (hf : trLin p V f) (hg : trLin p V g) :
    trLin p V (fun x => f x - g x) := by
  obtain ⟨A, H, hA, hH, h₁⟩ := hf
  obtain ⟨B, K, hB, hK, h₂⟩ := hg
  refine ⟨fun x => A x - B x, fun x => H x - K x, hA.sub hB, hH.sub hK, ?_⟩
  filter_upwards [h₁, h₂] with x hx hy
  simp only [hx, hy, Pi.add_apply, trMul]
  ring

private theorem tr_lin_sum (u : Idx → E → ℝ) (h : ∀ i, trLin p V (u i)) :
    trLin p V (fun x => ∑ i, u i x) := by
  suffices ∀ S : Finset Idx, trLin p V (fun x => ∑ i ∈ S, u i x) from this Finset.univ
  intro S
  induction S using Finset.induction_on with
  | empty =>
    refine ⟨fun _ => 0, fun _ => 0, contDiffAt_const, contDiffAt_const, ?_⟩
    filter_upwards with x
    simp [trMul]
  | @insert i S hi ih =>
    simp only [Finset.sum_insert hi]
    exact tr_lin_add (h i) ih

private theorem tr_lin_mul (hf : ContDiffAt ℝ ∞ f p) (hg : trPure p V g) :
    trLin p V (fun x => f x * g x) := by
  obtain ⟨A, hA, h⟩ := hg
  refine ⟨fun _ => 0, fun x => f x * A x, contDiffAt_const, hf.mul hA, ?_⟩
  filter_upwards [h] with x hx
  simp only [hx, Pi.add_apply, trMul]
  ring

private theorem tr_lin_D (hV : ContDiff ℝ ∞ V) (hb : ContDiffAt ℝ ∞ b p)
    (hf : trPure p V f) (i : Idx) : trLin p V (trD b i f) := by
  obtain ⟨A, hA, h⟩ := hf
  refine ⟨fun x => trTime i * A x, trD b i A, contDiffAt_const.mul hA, tr_smooth_trD hb hA i, ?_⟩
  refine (tr_D_congr b i h).trans ((tr_D_mul b i hV hA).trans ?_)
  filter_upwards with x
  simp only [Pi.add_apply, trMul, mul_assoc]

private theorem tr_component (hV : ContDiff ℝ ∞ V) (hF : ContDiffAt ℝ ∞ F p) (I : Slot) :
    trLin p V (fun x => component (trLong (trMul V F)) x I) := by
  obtain ⟨i, j, k, l⟩ := I
  let b := trLong (trMul V F)
  have hb : ContDiffAt ℝ ∞ b p := tr_smooth_long (tr_smooth_mul hV hF)
  have h (a c d : Idx) : trPure p V (fun x => conn b x a c d) := tr_conn_pure hV hF a c d
  change trLin p V (fun x => riemann b x i j k l)
  unfold riemann
  refine tr_lin_add (tr_lin_sub (tr_lin_D hV hb (h j k l) i) (tr_lin_D hV hb (h i k l) j)) ?_
  refine tr_lin_sum (fun m x => conn b x j k m * conn b x i m l -
    conn b x i k m * conn b x j m l - sgn m * c b x i j m * conn b x m k l) ?_
  intro m
  exact tr_lin_sub (tr_lin_sub
    (tr_lin_mul (tr_smooth_conn hb j k m) (h i m l))
    (tr_lin_mul (tr_smooth_conn hb i k m) (h j m l)))
    (tr_lin_mul (contDiffAt_const.mul (tr_smooth_c hb i j m)) (h m k l))

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_DD_mul (hb : ContDiffAt ℝ ∞ b p) (i : Idx)
    (hW : ContDiff ℝ ∞ W) (hF : ContDiffAt ℝ ∞ F p) :
    trD b i (trD b i (trMul W F)) =ᶠ[𝓝 p] fun x =>
      deriv (deriv W) (x 0) * trTime i ^ 2 * F x +
      2 * deriv W (x 0) * trTime i * trD b i F x + W (x 0) * trD b i (trD b i F) x := by
  have hD := tr_smooth_trD hb hF i
  cases i with
  | some i =>
    have h : trD b (some i) (trMul W F) =ᶠ[𝓝 p] trMul W (trD b (some i) F) := by
      filter_upwards [tr_D_mul b (some i) hW hF] with x hx
      simp [hx, trTime, trMul]
    exact (tr_D_congr b (some i) h).trans (by
      simpa [trTime] using tr_D_mul b (some i) hW hD)
  | none =>
    have hW' : ContDiff ℝ ∞ (deriv W) := (contDiff_infty_iff_deriv.mp hW).2
    have h : trD b none (trMul W F) =ᶠ[𝓝 p]
        trMul (deriv W) F + trMul W (trD b none F) := by
      simpa [trTime, trMul, Pi.add_def] using tr_D_mul b none hW hF
    refine (tr_D_congr b none h).trans ((tr_D_add b none
      (tr_smooth_mul hW' hF) (tr_smooth_mul hW hD)).trans ?_)
    filter_upwards [tr_D_mul b none hW' hF, tr_D_mul b none hW hD] with x h₁ h₂
    rw [Pi.add_apply, h₁, h₂]
    simp only [trTime, ↓reduceIte]
    ring

private theorem tr_wave_mul (hb : ContDiffAt ℝ ∞ b p) (hW : ContDiff ℝ ∞ W)
    (hF : ContDiffAt ℝ ∞ F p) :
    wave b (trMul W F) =ᶠ[𝓝 p] fun x =>
      -deriv (deriv W) (x 0) * F x + deriv W (x 0) * trWaveL b F x + W (x 0) * wave b F x := by
  have h₁ : ∀ᶠ x in 𝓝 p, ∀ i, trD b i (trMul W F) x =
      deriv W (x 0) * trTime i * F x + W (x 0) * trD b i F x :=
    eventually_all.mpr fun i => tr_D_mul b i hW hF
  have h₂ : ∀ᶠ x in 𝓝 p, ∀ i, trD b i (trD b i (trMul W F)) x =
      deriv (deriv W) (x 0) * trTime i ^ 2 * F x +
      2 * deriv W (x 0) * trTime i * trD b i F x + W (x 0) * trD b i (trD b i F) x :=
    eventually_all.mpr fun i => tr_DD_mul hb i hW hF
  filter_upwards [h₁, h₂] with x h₁ h₂
  have hw (G : E → ℝ) : wave b G x = ∑ i, sgn i *
      (trD b i (trD b i G) x - ∑ j, conn b x i i j * trD b j G x) := rfl
  have hc (i : Idx) : (∑ j, conn b x i i j * trD b j (trMul W F) x) =
      conn b x i i none * (deriv W (x 0) * F x) +
      W (x 0) * ∑ j, conn b x i i j * trD b j F x := by
    simp only [h₁, mul_add, Finset.sum_add_distrib]
    congr 1
    · simp [trTime]
    · rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _
  rw [hw, hw, trWaveL]
  calc
    _ = ∑ i, ((if i = none then -deriv (deriv W) (x 0) * F x -
          2 * deriv W (x 0) * trD b none F x else 0) -
          deriv W (x 0) * (sgn i * conn b x i i none) * F x +
          W (x 0) * (sgn i * (trD b i (trD b i F) x -
            ∑ j, conn b x i i j * trD b j F x))) := by
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [h₂, hc]
      cases i <;> simp only [sgn, trTime, reduceCtorEq, ↓reduceIte] <;> ring
    _ = _ := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul,
        ← Finset.mul_sum, ← Finset.mul_sum, Fintype.sum_option]
      simp only [reduceCtorEq, ↓reduceIte, Finset.sum_const_zero]
      ring

end

section
variable {V : ℝ → ℝ} {p : E} {b : Shift} {G f g : E → ℝ}

private theorem tr_wave_congr (b : Shift) (h : f =ᶠ[𝓝 p] g) :
    wave b f =ᶠ[𝓝 p] wave b g := by
  have h₁ : ∀ᶠ x in 𝓝 p, ∀ i, trD b i f x = trD b i g x :=
    eventually_all.mpr fun i => tr_D_congr b i h
  have h₂ : ∀ᶠ x in 𝓝 p, ∀ i, trD b i (trD b i f) x = trD b i (trD b i g) x :=
    eventually_all.mpr fun i => tr_D_congr b i (tr_D_congr b i h)
  filter_upwards [h₁, h₂] with x hx hy
  delta trD at hx hy
  simp only [wave, hy, hx]

private theorem tr_wave_add (hb : ContDiffAt ℝ ∞ b p) (hf : ContDiffAt ℝ ∞ f p)
    (hg : ContDiffAt ℝ ∞ g p) : wave b (f + g) =ᶠ[𝓝 p] wave b f + wave b g := by
  have h₁ : ∀ᶠ x in 𝓝 p, ∀ i, trD b i (f + g) x = trD b i f x + trD b i g x :=
    eventually_all.mpr fun i => tr_D_add b i hf hg
  have h₂ : ∀ᶠ x in 𝓝 p, ∀ i, trD b i (trD b i (f + g)) x =
      trD b i (trD b i f) x + trD b i (trD b i g) x :=
    eventually_all.mpr fun i => (tr_D_congr b i (tr_D_add b i hf hg)).trans
      (tr_D_add b i (tr_smooth_trD hb hf i) (tr_smooth_trD hb hg i))
  filter_upwards [h₁, h₂] with x hx hy
  delta trD at hx hy
  simp only [Pi.add_apply, wave, hy, hx, mul_add, Finset.sum_add_distrib]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

private theorem tr_wave_smooth (hb : ContDiffAt ℝ ∞ b p) (hf : ContDiffAt ℝ ∞ f p) :
    ContDiffAt ℝ ∞ (wave b f) p ∧ ContDiffAt ℝ ∞ (trWaveL b f) p := by
  have hd := tr_smooth_trD hb hf
  constructor
  · unfold wave
    apply ContDiffAt.sum
    intro i _
    refine contDiffAt_const.mul ((tr_smooth_trD hb (hd i) i).sub ?_)
    apply ContDiffAt.sum
    exact fun j _ => (tr_smooth_conn hb i i j).mul (hd j)
  · unfold trWaveL
    refine (contDiffAt_const.mul (hd none)).sub (ContDiffAt.mul ?_ hf)
    apply ContDiffAt.sum
    exact fun i _ => contDiffAt_const.mul (tr_smooth_conn hb i i none)

private theorem tr_wave_form {H : E → ℝ} (hb : ContDiffAt ℝ ∞ b p)
    (hV : ContDiff ℝ ∞ V) (hG : ContDiffAt ℝ ∞ G p) (hH : ContDiffAt ℝ ∞ H p)
    (hf : f =ᶠ[𝓝 p] trMul (deriv V) G + trMul V H) :
    ∃ C₂ C₁ C₀ : E → ℝ, ContDiffAt ℝ ∞ C₂ p ∧ ContDiffAt ℝ ∞ C₁ p ∧
      ContDiffAt ℝ ∞ C₀ p ∧ wave b f =ᶠ[𝓝 p] fun x =>
        -deriv (deriv (deriv V)) (x 0) * G x + deriv (deriv V) (x 0) * C₂ x +
          deriv V (x 0) * C₁ x + V (x 0) * C₀ x := by
  have hV' : ContDiff ℝ ∞ (deriv V) :=
    (contDiff_succ_iff_deriv.mp (show ContDiff ℝ (∞ + 1) V from hV)).2.2
  obtain ⟨hwG, hLG⟩ := tr_wave_smooth hb hG
  obtain ⟨hwH, hLH⟩ := tr_wave_smooth hb hH
  refine ⟨trWaveL b G - H, wave b G + trWaveL b H, wave b H, hLG.sub hH,
    hwG.add hLH, hwH, ?_⟩
  refine (tr_wave_congr b hf).trans ?_
  refine (tr_wave_add hb (tr_smooth_mul hV' hG) (tr_smooth_mul hV hH)).trans ?_
  filter_upwards [tr_wave_mul hb hV' hG, tr_wave_mul hb hV hH] with x hx hy
  simp only [Pi.add_apply, Pi.sub_apply, hx, hy]
  ring

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem trJac_scaled (hs : TrSeq V a d s J) (hz : Tendsto z atTop (𝓝 p))
    (ht : ∀ n, z n 0 = s n) (hf : f =ᶠ[𝓝 p] trMul (deriv V) F + trMul V G)
    (hF : ContDiffAt ℝ ∞ F p) (hG : ContDiffAt ℝ ∞ G p) :
    Tendsto (fun n => f (z n) / J n) atTop (𝓝 ((if d = 0 then 1 else 0) * F p)) := by
  have h := (hs.v1.mul (hF.continuousAt.tendsto.comp hz)).add
    (hs.v0.mul (hG.continuousAt.tendsto.comp hz))
  rw [zero_mul, add_zero] at h
  apply h.congr'
  filter_upwards [hz.eventually hf] with n hn
  simp only [hn, Pi.add_apply, trMul, ht, Function.comp_apply]
  ring

private theorem tr_quad_limit (hs : TrSeq V a d s J) (hz : Tendsto z atTop (𝓝 p))
    (ht : ∀ n, z n 0 = s n) (u : Slot → E → ℝ) (hu : ∀ I, trLin p V (u I))
    (C : Slot → Slot → ℝ) :
    Tendsto (fun n => (∑ I, ∑ K, C I K * u I (z n) * u K (z n)) / J n) atTop (𝓝 0) := by
  have hscaled (I : Slot) : ∃ L : ℝ, Tendsto (fun n => u I (z n) / J n) atTop (𝓝 L) := by
    obtain ⟨A,H,hA,hH,he⟩ := hu I
    exact ⟨_, trJac_scaled hs hz ht he hA hH⟩
  have hzero (I : Slot) : Tendsto (fun n => u I (z n)) atTop (𝓝 0) := by
    obtain ⟨L,hL⟩ := hscaled I
    have h := hL.mul hs.small
    rw [mul_zero] at h
    exact h.congr (fun n => div_mul_cancel₀ _ (hs.nz n))
  have hterm (I K : Slot) :
      Tendsto (fun n => C I K * u I (z n) * u K (z n) / J n) atTop (𝓝 0) := by
    obtain ⟨L,hL⟩ := hscaled K
    simpa only [mul_div_assoc, mul_zero, zero_mul] using ((hzero I).const_mul (C I K)).mul hL
  have hd (I : Slot) := tendsto_finsetSum Finset.univ (fun K _ => hterm I K)
  simpa only [Finset.sum_div, Finset.sum_const_zero] using
    tendsto_finsetSum Finset.univ (fun I _ => hd I)

private theorem tr_trace_limit {H : E → ℝ} (hb : ContDiffAt ℝ ∞ b p)
    (hV : ContDiff ℝ ∞ V) (hG : ContDiffAt ℝ ∞ G p) (hH : ContDiffAt ℝ ∞ H p)
    (hf : f =ᶠ[𝓝 p] trMul (deriv V) G + trMul V H)
    (hs : TrSeq V a d s J) (hz : Tendsto z atTop (𝓝 p)) (ht : ∀ n, z n 0 = s n) :
    Tendsto (fun n => (-f (z n) + d * wave b f (z n)) / J n) atTop (𝓝 (-trLead d * G p)) := by
  obtain ⟨C₂,C₁,C₀,h₂,h₁,h₀,he⟩ := tr_wave_form hb hV hG hH hf
  have hv : Tendsto (fun n => d * (deriv V (s n) / J n)) atTop (𝓝 0) := by
    have h := hs.v1.const_mul d
    rw [show d * (if d = 0 then 1 else 0) = 0 by by_cases hd : d = 0 <;> simp [hd]] at h
    exact h
  have hw : Tendsto (fun n => d * wave b f (z n) / J n) atTop (𝓝 (-d * G p)) := by
    have h := ((((hs.v3.neg.mul (hG.continuousAt.tendsto.comp hz)).add
      (hs.v2.mul (h₂.continuousAt.tendsto.comp hz))).add
      (hv.mul (h₁.continuousAt.tendsto.comp hz))).add
      ((hs.v0.const_mul d).mul (h₀.continuousAt.tendsto.comp hz)))
    simp only [zero_mul, mul_zero, add_zero] at h
    apply h.congr'
    filter_upwards [hz.eventually he] with n hn
    simp only [hn, ht, Function.comp_apply]
    ring
  have h := (trJac_scaled hs hz ht hf hG hH).neg.add hw
  rw [show -((if d = 0 then 1 else 0) * G p) + -d * G p = -trLead d * G p by
    by_cases hd : d = 0 <;> simp [hd, trLead]] at h
  simpa only [add_div, neg_div] using h

end

section
variable {a d σ R : ℝ} {V W X : ℝ → ℝ} {s J : ℕ → ℝ} {p : E} {q : P}
  {b : Shift} {F G f g : E → ℝ} {z : ℕ → E}

private theorem tr_net (hV : ContDiff ℝ ∞ V) (hX : ∀ t, HasDerivAt X (V t) t)
    (hs : TrSeq V a d s J) (hσ : 0 < σ) (hR : 0 < R) (hq : q 0 ≠ 0)
    (C : Slot → Slot → ℝ) :
    ∃ L : ℝ, q 0 * L < 0 ∧
      Tendsto (fun n => netTrace (launch σ R V X) d C (track X (s n) q) / J n)
        atTop (𝓝 (-trLead d * (2 * L))) := by
  obtain ⟨hc, ht, hF, hneg⟩ := tr_track hV hX hσ hR hq a
  refine ⟨_, hneg, ?_⟩
  have hz : Tendsto (fun n => track X (s n) q) atTop (𝓝 (track X a q)) :=
    (hc.tendsto a).comp (tendsto_nhdsWithin_iff.mp hs.right).1
  have ht' := fun n => ht (s n)
  have hb := tr_smooth_long (tr_smooth_mul hV hF)
  obtain ⟨H, hH, hf⟩ := tr_scalar_form hV hF
  have hG := (contDiffAt_const (c := (2 : ℝ))).mul (tr_smooth_D hF 1)
  have htrace := tr_trace_limit hb hV hG hH hf hs hz ht'
  have hquad := tr_quad_limit hs hz ht' (fun I x => component (launch σ R V X) x I)
    (tr_component hV hF) C
  simpa only [netTrace, add_div, add_zero] using! htrace.add hquad

end

theorem trace_onset {V X : ℝ → ℝ} {a : ℝ} (hV : ContDiff ℝ ∞ V)
    (hX : ∀ t, HasDerivAt X (V t) t) (hpast : ∀ t ≤ a, V t = 0)
    (hstart : ∀ T > a, ∃ t ∈ Ioo a T, V t ≠ 0) (d : ℝ) :
    ∃ s : ℕ → ℝ, Tendsto s atTop (𝓝[>] a) ∧
      ∀ σ R : ℝ, 0 < σ → 0 < R → ∀ C : Slot → Slot → ℝ,
        ∀ q r : P, 0 < q 0 → r 0 < 0 →
          ∀ᶠ n in atTop, netTrace (launch σ R V X) d C (track X (s n) q) *
            netTrace (launch σ R V X) d C (track X (s n) r) < 0 := by
  obtain ⟨s, J, hs⟩ := tr_seq hV hpast hstart d
  refine ⟨s, hs.right, ?_⟩
  intro σ R hσ hR C q r hq hr
  obtain ⟨L, hL, hu⟩ := tr_net hV hX hs hσ hR (q := q) hq.ne' C
  obtain ⟨M, hM, hv⟩ := tr_net hV hX hs hσ hR (q := r) hr.ne C
  exact tr_sign hq hr hL hM hs.nz hu hv

end Warp
end
