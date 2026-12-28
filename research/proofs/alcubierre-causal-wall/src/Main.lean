import Mathlib

open Filter Set Topology
open scoped ContDiff
noncomputable section
namespace Warp

abbrev E := EuclideanSpace ℝ (Fin 3)

def axis (i : Fin 3) : E := EuclideanSpace.single i 1

def center (a : ℝ) : E := a • axis 1

def patch (a ρ : ℝ) := Metric.ball (center a) ρ

-- Proper half-turn about y. Both the observation point and the null direction turn.
def turn (q : E) : E := WithLp.toLp 2 (fun i => if i = 1 then q i else -q i)

def diagonal (ε : ℝ) : E := (1 / Real.sqrt 2) • (ε • axis 0 + axis 1)

def wallPeak (V : ℝ → ℝ) (j : ℕ) (t : ℝ) : ℝ :=
  sSup ((fun s => |iteratedDeriv j V s|) '' Icc 0 t)

def wallRecord (V : ℝ → ℝ) (j : ℕ) (t : ℝ) : Prop :=
  0 < t ∧ iteratedDeriv j V t ≠ 0 ∧
    ∀ s ∈ Icc 0 t, |iteratedDeriv j V s| ≤ |iteratedDeriv j V t|

-- Causal finite part D(θ log(t/ℓ)) on a smooth source zero in the past.
-- Only t>0 is tested. The value assigned to the integrand at τ=0 is immaterial.
def logResp (ℓ : ℝ) (g : ℝ → ℝ) (t : ℝ) : ℝ :=
  g t * Real.log (t / ℓ) + ∫ τ in (0 : ℝ)..t, (g (t - τ) - g t) / τ

def wallDir (u : E) (f : E → ℝ) (x : E) : ℝ := fderiv ℝ f x u

def wallLap (f : E → ℝ) (x : E) : ℝ :=
  ∑ i : Fin 3, wallDir (axis i) (wallDir (axis i) f) x

-- Coefficient of D^j for the spatially tested flat null contraction, D=∂t.
-- For l=(1,u), ‖u‖=1, L=∂u, Z=∂x, Δ=spatial Laplacian:
-- Q_lt=−Δ−D L, Q_lx=−D Z+u_x(−D²+Δ)−L Z, Q_ll=−(D+L)², Q_tx=−D Z.
-- The operator is 2 c₂ Q_lt Q_lx + (c₀−2 c₂/3) Q_ll Q_tx. The c's absorb
-- the factor 2 from the retarded logarithm and the overall residual sign.
def wallA (F : ℝ → ℝ) (c₂ c₀ : ℝ) (j : ℕ) (q u : E) : ℝ :=
  let f := fun x : E => F ‖x‖
  let L := wallDir u
  let Z := wallDir (axis 0)
  let b := c₀ - 2 * c₂ / 3
  match j with
  | 0 => 2 * c₂ * (wallLap (L (Z f)) q - u 0 * wallLap (wallLap f) q)
  | 1 => 2 * c₂ * (wallLap (Z f) q - u 0 * L (wallLap f) q + L (L (Z f)) q) +
         b * L (L (Z f)) q
  | 2 => 2 * c₂ * (u 0 * wallLap f q + L (Z f) q) + 2 * b * L (Z f) q
  | 3 => 2 * c₂ * u 0 * L f q + b * Z f q
  | _ => 0

abbrev WallCoeff := ℕ → E → E → ℝ
abbrev WallKernel := ℕ → E → E → ℝ → ℝ → ℝ
abbrev WallTest := E → E → ℝ → ℝ

-- Differentiate the entire translated wall term, not just V.
def wallTerm (V X : ℝ → ℝ) (A : WallCoeff) (j : ℕ) (q u : E) : ℝ → ℝ :=
  iteratedDeriv j (fun s => V s * A j (q - X s • axis 0) u)

-- A conditional model for the remaining source evaluated on n+u, n=∂t+b∂x,
-- b=V(t) F(|q−X(t)e_x|). B is the spatially tested finite contact response,
-- R the regular retarded kernels after spatial testing and the product rule,
-- H the entire nonlinear correction, including variation of the null vectors.
-- No formal derivation from vacuum data, field equations, spectral measures,
-- or renormalization axioms is asserted. Their required inputs are this specific
-- response law, nonzero net spin-two weight, contact covariance, regularity,
-- and the quantitative finite-past-jet bound below, not log dominance.
def wallResponse (V X F : ℝ → ℝ) (ℓ c₂ c₀ : ℝ) (K : ℕ) (B : WallCoeff)
    (R : WallKernel) (H : WallTest) (q u : E) (t : ℝ) : ℝ :=
  (∑ j ∈ Finset.range (K + 1), wallTerm V X B j q u t) +
  (∑ j ∈ Finset.range 4, logResp ℓ (wallTerm V X (wallA F c₂ c₀) j q u) t) +
  (∑ j ∈ Finset.range 4, ∫ s in (0 : ℝ)..t, R j q u t s * iteratedDeriv j V s) + H q u t

-- Only local conditions at each fixed test. No bounds over all space.
def wallContacts (a ρ : ℝ) (K : ℕ) (B : WallCoeff) : Prop :=
  ∀ j ≤ K, ∀ q ∈ patch a ρ, ∀ u : E, ‖u‖ = 1 →
    ContDiffAt ℝ ∞ (fun x => B j x u) q ∧ (3 < j → B j (turn q) (turn u) = -B j q u)

def wallRegular (a ρ : ℝ) (R : WallKernel) : Prop :=
  ∀ q ∈ patch a ρ, ∀ u : E, ‖u‖ = 1 → ∀ j < 4, ∃ δ : ℝ, 0 < δ ∧
    ContinuousOn (fun z : ℝ × ℝ => R j q u z.1 z.2)
      {z | 0 ≤ z.2 ∧ z.2 ≤ z.1 ∧ z.1 ≤ δ}

def wallQuadratic (V : ℝ → ℝ) (a ρ : ℝ) (H : WallTest) : Prop :=
  ∀ q ∈ patch a ρ, ∀ u : E, ‖u‖ = 1 → ∃ (r : ℕ) (C : ℝ), 0 ≤ C ∧
    ∀ᶠ t in 𝓝[>] (0 : ℝ), |H q u t| ≤ C * (⨆ j : Fin (r+1), wallPeak V j t)^2

-- The highest active time contact on the patch, with floor 3. If N=3 the
-- two witnesses must be the explicit opposite shears at the same event.
def wallOrder (a ρ : ℝ) (K : ℕ) (B : WallCoeff) (N : ℕ) (q u : E) : Prop :=
  ((N = 3 ∧ q = center a ∧ turn q = q ∧ u = diagonal 1 ∧ turn u = diagonal (-1)) ∨
    (3 < N ∧ N ≤ K ∧ B N q u ≠ 0)) ∧
  ∀ j ≤ K, N < j → ∀ x ∈ patch a ρ, ∀ w : E, ‖w‖ = 1 → B j x w = 0

-- Fixed rotation-paired observations, at all sufficiently early absolute
-- records of the selected derivative. Actual such observations accumulate at 0.
open MeasureTheory

section
variable {V : ℝ → ℝ}

private theorem wallPeak_deriv (hV : ContDiff ℝ ∞ V) (j : ℕ) (x : ℝ) :
    HasDerivAt (iteratedDeriv j V) (iteratedDeriv (j+1) V x) x := by
  rw [iteratedDeriv_succ]
  exact (hV.differentiable_iteratedDeriv j (WithTop.coe_lt_coe.mpr (ENat.natCast_lt_top j)) x).hasDerivAt

private theorem wallPeak_past (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (j : ℕ) : ∀ t ≤ (0 : ℝ), iteratedDeriv j V t = 0 := by
  induction j with
  | zero => simpa only [iteratedDeriv_zero] using hpast
  | succ j ih =>
    intro t ht
    have hu := uniqueDiffOn_Iic 0 t ht
    have hD : HasDerivWithinAt (iteratedDeriv j V) 0 (Iic 0) t :=
      (hasDerivWithinAt_const t (Iic 0) (0 : ℝ)).congr ih (ih t ht)
    exact ((wallPeak_deriv hV j t).hasDerivWithinAt.derivWithin hu).symm.trans (hD.derivWithin hu)

theorem wall_peak_attain (hV : ContDiff ℝ ∞ V) (j : ℕ) {t : ℝ} (ht : 0 ≤ t) :
    ∃ x ∈ Icc 0 t, |iteratedDeriv j V x| = wallPeak V j t ∧
      ∀ s ∈ Icc 0 t, |iteratedDeriv j V s| ≤ wallPeak V j t := by
  obtain ⟨x, hx, hm⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr ht)
    (hV.continuous_iteratedDeriv j (by simp)).abs.continuousOn
  have h : IsGreatest ((fun s => |iteratedDeriv j V s|) '' Icc 0 t) |iteratedDeriv j V x| := by
    refine ⟨⟨x, hx, rfl⟩, ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact hm hs
  rw [wallPeak, h.csSup_eq]
  exact ⟨x, hx, rfl, fun _ hs => hm hs⟩

theorem wall_peak_pos (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0) (j : ℕ) {t : ℝ} (ht : 0 < t) :
    0 < wallPeak V j t := by
  have hne : ∃ s ∈ Ioo 0 t, iteratedDeriv j V s ≠ 0 := by
    induction j with
    | zero => simpa only [iteratedDeriv_zero] using hstart t ht
    | succ j ih =>
      obtain ⟨s, hs, hns⟩ := ih
      obtain ⟨c, hc, hdc⟩ := exists_hasDerivAt_eq_slope _ _ hs.1
        (hV.continuous_iteratedDeriv j (by simp)).continuousOn (fun x _ => wallPeak_deriv hV j x)
      refine ⟨c, ⟨hc.1, hc.2.trans hs.2⟩, ?_⟩
      rw [hdc, wallPeak_past hV hpast j 0 le_rfl, sub_zero, sub_zero]
      exact div_ne_zero hns hs.1.ne'
  obtain ⟨s, hs, hns⟩ := hne
  obtain ⟨_, _, _, hmax⟩ := wall_peak_attain hV j ht.le
  exact (abs_pos.mpr hns).trans_le (hmax s ⟨hs.1.le, hs.2.le⟩)

private theorem wallPeak_mvt {f g k : ℝ → ℝ} {x R U W : ℝ}
    (hf : ∀ s, HasDerivAt f (g s) s) (hg : ∀ s, HasDerivAt g (k s) s)
    (hb : ∀ s ≤ x, |f s| ≤ R) (hk : ∀ s ≤ x, |k s| ≤ W)
    (hu : |g x| = U) (hp : 0 < U) (hw : 0 < W) : U^2 ≤ 8 * R * W := by
  let h := U / (2 * W)
  have hh : 0 < h := by unfold h; positivity
  have hs : x - h < x := sub_lt_self _ hh
  obtain ⟨c, hc, hdc⟩ := exists_hasDerivAt_eq_slope f g hs
    (fun s _ => (hf s).continuousAt.continuousWithinAt) (fun s _ => hf s)
  have hdiff : |g x - g c| ≤ W * (x - c) := by
    simpa only [Real.norm_eq_abs] using
      (norm_image_sub_le_of_norm_deriv_le_segment' (a := c) (b := x)
        (fun s _ => (hg s).hasDerivWithinAt)
        (fun s hsc => (Real.norm_eq_abs _).trans_le (hk s hsc.2.le))
        x (right_mem_Icc.mpr hc.2.le))
  have hhalf : U / 2 ≤ |g c| := by
    have hle := mul_le_mul_of_nonneg_left (show x - c ≤ h by linarith [hc.1]) hw.le
    have heq : W * h = U / 2 := by unfold h; field_simp
    linarith only [hu, hle, heq, hdiff, abs_sub_abs_le_abs_sub (g x) (g c)]
  have hmain : U / 2 * h ≤ R + R := by
    rw [hdc, sub_sub_cancel, abs_div, abs_of_pos hh] at hhalf
    exact ((le_div_iff₀ hh).mp hhalf).trans ((abs_sub _ _).trans
      (add_le_add (hb x le_rfl) (hb _ hs.le)))
  unfold h at hmain
  field_simp at hmain
  linarith only [hmain]

private theorem wallPeak_step (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0) {t : ℝ} (ht : 0 < t) (j : ℕ) :
    wallPeak V (j+1) t ^ 2 ≤ 8 * wallPeak V j t * wallPeak V (j+2) t := by
  have hpos (i : ℕ) := wall_peak_pos hV hpast hstart i ht
  obtain ⟨x, hx, hmx, _⟩ := wall_peak_attain hV (j+1) ht.le
  have hb (i : ℕ) (s : ℝ) (hs : s ≤ x) : |iteratedDeriv i V s| ≤ wallPeak V i t := by
    rcases le_total s 0 with h | h
    · rw [wallPeak_past hV hpast i s h, abs_zero]
      exact (hpos i).le
    obtain ⟨_, _, _, hm⟩ := wall_peak_attain hV i ht.le
    exact hm s ⟨h, hs.trans hx.2⟩
  exact wallPeak_mvt (wallPeak_deriv hV j) (wallPeak_deriv hV (j+1)) (hb j) (hb (j+2))
    hmx (hpos _) (hpos _)

private theorem wallPeak_mid (P : ℕ → ℝ) (hp : ∀ i, 0 < P i)
    (hs : ∀ i, P (i+1)^2 ≤ 8 * P i * P (i+2)) (j : ℕ) :
    P j ^ 2 ≤ (8^j)^j * P 0 * P (j+j) := by
  have hstep (i d : ℕ) : P (i+1) * P (i+d) ≤ 8^d * P i * P (i+d+1) := by
    induction d with
    | zero => simp [mul_comm]
    | succ d ih =>
      apply le_of_mul_le_mul_right _ (hp (i+d))
      calc
        _ = P (i+1) * P (i+d) * P (i+d+1) := by rw [← Nat.add_assoc i d 1]; ring
        _ ≤ 8^d * P i * P (i+d+1) * P (i+d+1) := mul_le_mul_of_nonneg_right ih (hp _).le
        _ = 8^d * P i * P (i+d+1)^2 := by ring
        _ ≤ 8^d * P i * (8 * P (i+d) * P (i+d+2)) :=
          mul_le_mul_of_nonneg_left (hs _) (mul_nonneg (by positivity) (hp _).le)
        _ = _ := by rw [← Nat.add_assoc i d 1, pow_succ]; ring
  have hshift (k : ℕ) : P k * P j ≤ (8^j)^k * P 0 * P (k+j) := by
    induction k with
    | zero => simp
    | succ k ih =>
      apply le_of_mul_le_mul_right _ (hp (k+j))
      calc
        _ = P (k+1) * P (k+j) * P j := by ring
        _ ≤ 8^j * P k * P (k+j+1) * P j := mul_le_mul_of_nonneg_right (hstep k j) (hp _).le
        _ = 8^j * P (k+j+1) * (P k * P j) := by ring
        _ ≤ 8^j * P (k+j+1) * ((8^j)^k * P 0 * P (k+j)) :=
          mul_le_mul_of_nonneg_left ih (mul_nonneg (by positivity) (hp _).le)
        _ = _ := by rw [Nat.succ_add, pow_succ]; ring
  simpa only [sq] using hshift j

private theorem wallPeak_zero (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (j : ℕ) : Tendsto (wallPeak V j) (𝓝[>] 0) (𝓝 0) := by
  have hc := (hV.continuous_iteratedDeriv j (by simp)).abs.tendsto 0
  rw [wallPeak_past hV hpast j 0 le_rfl, abs_zero] at hc
  refine tendsto_order.2 ⟨fun b hb => ?_, fun b hb => ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
    obtain ⟨x, _, hx, _⟩ := wall_peak_attain hV j ht.le
    exact hb.trans_le ((abs_nonneg _).trans_eq hx)
  · obtain ⟨δ, hδ, hn⟩ := Metric.mem_nhds_iff.mp (hc.eventually_lt_const hb)
    filter_upwards [Ioo_mem_nhdsGT hδ] with t ht
    obtain ⟨x, hx, hmx, _⟩ := wall_peak_attain hV j ht.1.le
    rw [← hmx]
    apply hn
    simpa only [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg hx.1] using hx.2.trans_lt ht.2

theorem wall_peak_small (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0) (r : ℕ) :
    Tendsto (fun t => (⨆ j : Fin (r+1), wallPeak V j t)^2 / wallPeak V 0 t) (𝓝[>] 0) (𝓝 0) := by
  have hsmall (j : ℕ) : Tendsto (fun t => wallPeak V j t ^ 2 / wallPeak V 0 t) (𝓝[>] 0) (𝓝 0) := by
    have hz := (wallPeak_zero hV hpast (j+j)).const_mul (((8:ℝ)^j)^j)
    rw [mul_zero] at hz
    refine squeeze_zero' ?_ ?_ hz
    · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
      exact div_nonneg (sq_nonneg _) (wall_peak_pos hV hpast hstart 0 ht).le
    · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
      have hp (i : ℕ) := wall_peak_pos hV hpast hstart i ht
      rw [div_le_iff₀ (hp 0), mul_right_comm]
      exact wallPeak_mid (fun i => wallPeak V i t) hp (wallPeak_step hV hpast hstart ht) j
  refine tendsto_order.2 ⟨fun b hb => ?_, fun b hb => ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
    exact hb.trans_le (div_nonneg (sq_nonneg _) (wall_peak_pos hV hpast hstart 0 ht).le)
  · have hall : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ j : Fin (r+1), wallPeak V j t ^ 2 / wallPeak V 0 t < b :=
      eventually_all.mpr (fun j => (hsmall j).eventually_lt_const hb)
    filter_upwards [hall] with t ht
    obtain ⟨i, hi⟩ := Finite.exists_max (fun j : Fin (r+1) => wallPeak V j t)
    rw [ciSup_eq_of_forall_le_of_forall_lt_exists_gt hi (fun _ h => ⟨i, h⟩)]
    exact ht i

end

section
variable {ℓ t C : ℝ} {g W a : ℝ → ℝ}

private theorem logResp_kernel_bound (ht : 0 < t)
    (hg : ∀ s ∈ Icc 0 t, DifferentiableAt ℝ g s)
    (hC : ∀ s ∈ Icc 0 t, |deriv g s| ≤ C) {τ : ℝ} (hτ : τ ∈ Ioc 0 t) :
    |(g (t-τ) - g t) / τ| ≤ C := by
  have h := Convex.norm_image_sub_le_of_norm_deriv_le hg
    (fun s hs => by simpa using hC s hs) (convex_Icc 0 t)
    (right_mem_Icc.mpr ht.le) (show t-τ ∈ Icc 0 t from ⟨sub_nonneg.mpr hτ.2, sub_le_self _ hτ.1.le⟩)
  rw [abs_div, abs_of_pos hτ.1, div_le_iff₀ hτ.1]
  simpa [Real.norm_eq_abs, abs_of_pos hτ.1] using h

theorem logResp_integrable_of_diff (ht : 0 < t)
    (hg : ∀ s ∈ Icc 0 t, DifferentiableAt ℝ g s) :
    IntervalIntegrable (fun τ => (g (t-τ) - g t) / τ) volume 0 t := by
  let f := fun τ => g (t-τ)
  have hs (τ) (hτ : τ ∈ Icc 0 t) : DifferentiableAt ℝ f τ :=
    (hg (t-τ) ⟨sub_nonneg.mpr hτ.2, sub_le_self _ hτ.1⟩).comp τ
      (differentiableAt_const t |>.sub differentiableAt_id)
  have hc : ContinuousOn (dslope f 0) (uIcc 0 t) := by
    rw [uIcc_of_le ht.le]
    intro τ hτ
    apply ContinuousAt.continuousWithinAt
    by_cases h : τ = 0
    · subst τ
      exact continuousAt_dslope_same.mpr (hs 0 hτ)
    · refine (((hs τ hτ).continuousAt.sub (continuousAt_const (y := f 0))).div
        continuousAt_id h).congr_of_eventuallyEq ?_
      filter_upwards [eventually_ne_nhds h] with y hy
      simp [dslope_of_ne f hy, slope_def_field]
  refine IntervalIntegrable.congr ?_ hc.intervalIntegrable
  rw [uIoc_of_le ht.le]
  intro τ hτ
  simp [dslope_of_ne f hτ.1.ne', slope_def_field, f]

theorem logResp_integrable (ht : 0 < t) (hW : ContDiff ℝ ∞ W) :
    IntervalIntegrable (fun τ => (W (t-τ) - W t) / τ) volume 0 t :=
  logResp_integrable_of_diff ht (fun s _ => hW.differentiable (by simp) s)

theorem logResp_add {f : ℝ → ℝ} (ℓ : ℝ) (ht : 0 < t)
    (hf : ∀ s ∈ Icc 0 t, DifferentiableAt ℝ f s)
    (hg : ∀ s ∈ Icc 0 t, DifferentiableAt ℝ g s) :
    logResp ℓ (fun s => f s + g s) t = logResp ℓ f t + logResp ℓ g t := by
  have hfun : (fun τ => (f (t-τ) + g (t-τ) - (f t + g t)) / τ) =
      fun τ => (f (t-τ) - f t) / τ + (g (t-τ) - g t) / τ := by
    funext τ; ring
  unfold logResp
  rw [hfun, intervalIntegral.integral_add (logResp_integrable_of_diff ht hf)
    (logResp_integrable_of_diff ht hg)]
  ring

theorem logResp_record (ht : 0 < t) (hlt : t < ℓ) (hne : W t ≠ 0)
    (hrec : ∀ s ∈ Icc 0 t, |W s| ≤ |W t|) :
    Real.sign (W t) * logResp ℓ W t ≤ -|W t| * Real.log (ℓ/t) ∧
    |W t| * Real.log (ℓ/t) ≤ |logResp ℓ W t| := by
  have hsgn : Real.sign (W t) * W t = |W t| := by
    rcases hne.lt_or_gt with hw | hw
    · rw [Real.sign_of_neg hw, neg_one_mul, abs_of_neg hw]
    · rw [Real.sign_of_pos hw, one_mul, abs_of_pos hw]
  have haux (x : ℝ) : Real.sign (W t) * x ≤ |x| := by
    rcases hne.lt_or_gt with hw | hw
    · rw [Real.sign_of_neg hw, neg_one_mul]; exact neg_le_abs _
    · rw [Real.sign_of_pos hw, one_mul]; exact le_abs_self _
  have hint : 0 ≤ ∫ τ in (0 : ℝ)..t, -Real.sign (W t) * ((W (t-τ) - W t) / τ) := by
    apply intervalIntegral.integral_nonneg ht.le
    intro τ hτ
    rw [← mul_div_assoc, neg_mul, mul_sub, hsgn, neg_sub]
    exact div_nonneg (sub_nonneg.mpr ((haux _).trans
      (hrec _ ⟨sub_nonneg.mpr hτ.2, sub_le_self _ hτ.1⟩))) hτ.1
  rw [intervalIntegral.integral_const_mul, neg_mul] at hint
  have hs : Real.sign (W t) * logResp ℓ W t ≤ -|W t| * Real.log (ℓ/t) := by
    rw [logResp, mul_add, ← mul_assoc, hsgn, Real.log_div ht.ne' (ht.trans hlt).ne',
      Real.log_div (ht.trans hlt).ne' ht.ne']
    linarith only [hint]
  refine ⟨hs, ?_⟩
  linarith only [hs, haux (-logResp ℓ W t), abs_neg (logResp ℓ W t)]

theorem logResp_mul_error (ℓ : ℝ) (ht : 0 < t) (hW : ContDiff ℝ ∞ W)
    (hrec : ∀ s ∈ Icc 0 t, |W s| ≤ |W t|)
    (ha : ∀ s ∈ Icc 0 t, DifferentiableAt ℝ a s) (hC : ∀ s ∈ Icc 0 t, |deriv a s| ≤ C) :
    |logResp ℓ (fun s => a s * W s) t - a t * logResp ℓ W t| ≤ C * t * |W t| := by
  have hi := (logResp_integrable_of_diff ht ha).mul_continuousOn
    (g := fun τ => W (t-τ)) (by have := hW.continuous; fun_prop)
  have he : logResp ℓ (fun s => a s * W s) t - a t * logResp ℓ W t =
      ∫ τ in (0 : ℝ)..t, (a (t-τ) - a t) / τ * W (t-τ) := by
    have hadd := intervalIntegral.integral_add ((logResp_integrable ht hW).const_mul (a t)) hi
    rw [intervalIntegral.integral_const_mul] at hadd
    have hfun : (fun τ => (a (t-τ) * W (t-τ) - a t * W t) / τ) =
        fun τ => a t * ((W (t-τ) - W t) / τ) + (a (t-τ) - a t) / τ * W (t-τ) := by
      funext τ; ring
    unfold logResp
    rw [hfun, hadd]
    ring
  rw [he]
  have hbd (τ : ℝ) (hτ : τ ∈ uIoc (0 : ℝ) t) :
      ‖(a (t-τ) - a t) / τ * W (t-τ)‖ ≤ C * |W t| := by
    rw [uIoc_of_le ht.le] at hτ
    rw [Real.norm_eq_abs, abs_mul]
    exact mul_le_mul (logResp_kernel_bound ht ha hC hτ)
      (hrec _ ⟨sub_nonneg.mpr hτ.2, sub_le_self _ hτ.1.le⟩) (abs_nonneg _)
      ((abs_nonneg _).trans (hC _ (right_mem_Icc.mpr ht.le)))
  have h := intervalIntegral.norm_integral_le_of_norm_le_const hbd
  rw [Real.norm_eq_abs, sub_zero, abs_of_pos ht, mul_right_comm] at h
  exact h

theorem logResp_mul_error_eventually (ℓ : ℝ) (hW : ContDiff ℝ ∞ W)
    (ha : ContDiffAt ℝ ∞ a 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ t in 𝓝[>] (0 : ℝ), (∀ s ∈ Icc 0 t, |W s| ≤ |W t|) →
      |logResp ℓ (fun s => a s * W s) t - a t * logResp ℓ W t| ≤ C * t * |W t| := by
  let C := |deriv a 0| + 1
  have hder : ContinuousAt (deriv a) 0 :=
    (ha.derivWithin (m := 0) (by simp)).continuousAt
  have hloc : ∀ᶠ s in 𝓝 (0 : ℝ), DifferentiableAt ℝ a s ∧ |deriv a s| ≤ C := by
    filter_upwards [(ha.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).eventually (by simp),
      hder.abs.eventually (gt_mem_nhds (show |deriv a 0| < C from lt_add_one _))] with s hs hd
    exact ⟨hs.differentiableAt one_ne_zero, hd.le⟩
  obtain ⟨δ, hδ, hloc'⟩ := Metric.eventually_nhds_iff.mp hloc
  refine ⟨C, by unfold C; positivity, ?_⟩
  filter_upwards [self_mem_nhdsWithin, eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds hδ)]
    with t ht hd hrec
  have hdist (s) (hs : s ∈ Icc 0 t) : dist s 0 < δ := by
    rw [Real.dist_eq, sub_zero, abs_of_nonneg hs.1]
    exact hs.2.trans_lt hd
  exact logResp_mul_error ℓ ht hW hrec (fun s hs => (hloc' (hdist s hs)).1)
    (fun s hs => (hloc' (hdist s hs)).2)

theorem logResp_bound (ℓ : ℝ) (ht : 0 < t)
    (hg : ∀ s ∈ Icc 0 t, DifferentiableAt ℝ g s)
    (hC : ∀ s ∈ Icc 0 t, |deriv g s| ≤ C) :
    |logResp ℓ g t| ≤ |g t| * |Real.log (t/ℓ)| + C*t := by
  have hbd (τ : ℝ) (hτ : τ ∈ uIoc (0 : ℝ) t) : ‖(g (t-τ) - g t) / τ‖ ≤ C := by
    rw [uIoc_of_le ht.le] at hτ
    rw [Real.norm_eq_abs]
    exact logResp_kernel_bound ht hg hC hτ
  have h := intervalIntegral.norm_integral_le_of_norm_le_const hbd
  rw [Real.norm_eq_abs, sub_zero, abs_of_pos ht] at h
  rw [logResp, ← abs_mul]
  exact (abs_add_le _ _).trans (add_le_add le_rfl h)

end

private def wrAlong (V : ℝ → ℝ) (N : ℕ) : Filter ℝ :=
  𝓝[>] (0 : ℝ) ⊓ 𝓟 {t | wallRecord V N t}

private def wrScale (V : ℝ → ℝ) (N : ℕ) (ℓ : ℝ) (t : ℝ) : ℝ :=
  if N = 3 then logResp ℓ (iteratedDeriv N V) t else iteratedDeriv N V t

private def wrControlled (V : ℝ → ℝ) (N : ℕ) (g : ℝ → ℝ) : Prop :=
  g 0 = 0 ∧ ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ t in wrAlong V N, ∀ s ∈ Icc 0 t,
    DifferentiableAt ℝ g s ∧ |deriv g s| ≤ C * |iteratedDeriv N V t|

private def wrCoeff (X : ℝ → ℝ) (A : WallCoeff) (j : ℕ) (q u : E) (s : ℝ) : ℝ :=
  A j (q - X s • axis 0) u

private def wrLead (F : ℝ → ℝ) (c₂ c₀ : ℝ) (B : WallCoeff) (N : ℕ) (q u : E) : ℝ :=
  if N = 3 then wallA F c₂ c₀ 3 q u else B N q u

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_right (V : ℝ → ℝ) (N : ℕ) : wrAlong V N ≤ 𝓝[>] (0 : ℝ) := by
  exact inf_le_left

private theorem wr_record (V : ℝ → ℝ) (N : ℕ) :
    ∀ᶠ t in wrAlong V N, wallRecord V N t := by
  exact eventually_inf_principal.mpr (Eventually.of_forall (fun _ ht => ht))

private theorem wr_records (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0) (N : ℕ) :
    ∃ᶠ t in 𝓝[>] (0 : ℝ), wallRecord V N t := by
  rw [(nhdsGT_basis (0 : ℝ)).frequently_iff]
  intro T hT
  obtain ⟨t, ht, htT⟩ := exists_between hT
  obtain ⟨x, hx, heq, hmax⟩ := wall_peak_attain hV N ht.le
  have hn : iteratedDeriv N V x ≠ 0 := abs_pos.mp
    (heq.symm ▸ wall_peak_pos hV hpast hstart N ht)
  have hx0 : 0 < x := lt_of_not_ge fun h => hn (wallPeak_past hV hpast N x h)
  refine ⟨x, ⟨hx0, hx.2.trans_lt htT⟩, hx0, hn, ?_⟩
  intro s hs
  rw [heq]
  exact hmax s ⟨hs.1, hs.2.trans hx.2⟩

private theorem wr_jets (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    {t : ℝ} (hr : wallRecord V N t) (ht : t ≤ 1) (hj : j ≤ N) :
    ∀ s ∈ Icc 0 t, |iteratedDeriv j V s| ≤ |iteratedDeriv N V t| := by
  induction hj using Nat.decreasingInduction with
  | self => exact hr.2.2
  | of_succ i hi ih =>
    intro s hs
    have h := norm_image_sub_le_of_norm_deriv_le_segment' (a := 0) (b := t)
      (fun x _ => (wallPeak_deriv hV i x).hasDerivWithinAt)
      (fun x hx => (Real.norm_eq_abs _).trans_le (ih x ⟨hx.1, hx.2.le⟩)) s hs
    rw [wallPeak_past hV hpast i 0 le_rfl, sub_zero, Real.norm_eq_abs, sub_zero] at h
    exact h.trans (mul_le_of_le_one_right (abs_nonneg _) (hs.2.trans ht))

end

section
variable {V g : ℝ → ℝ} {ℓ : ℝ} {N : ℕ}

private theorem wr_scale_growth (V : ℝ → ℝ) (hℓ : 0 < ℓ) :
    Tendsto (fun t => |wrScale V 3 ℓ t / iteratedDeriv 3 V t|) (wrAlong V 3) atTop := by
  have hd : Tendsto (fun t => ℓ / t) (wrAlong V 3) atTop := by
    simp only [div_eq_mul_inv]
    exact (tendsto_inv_nhdsGT_zero.const_mul_atTop hℓ).mono_left (wr_right V 3)
  refine tendsto_atTop_mono' _ ?_ (Real.tendsto_log_atTop.comp hd)
  have ht : ∀ᶠ t in wrAlong V 3, t < ℓ :=
    (gt_mem_nhds hℓ : ∀ᶠ t in 𝓝 (0 : ℝ), t < ℓ).filter_mono
      ((wr_right V 3).trans nhdsWithin_le_nhds)
  filter_upwards [wr_record V 3, ht] with t hr hlt
  rw [abs_div, le_div_iff₀ (abs_pos.mpr hr.2.1), mul_comm, wrScale, ite_eq_left rfl]
  exact (logResp_record hr.1 hlt hr.2.1 hr.2.2).2

private theorem wr_scale_nz (N : ℕ) (hℓ : 0 < ℓ) :
    ∀ᶠ t in wrAlong V N, wrScale V N ℓ t ≠ 0 := by
  by_cases hN : N = 3
  · subst N
    filter_upwards [(wr_scale_growth V hℓ).eventually (eventually_gt_atTop 0)] with t ht
    intro h
    simp [h] at ht
  · filter_upwards [wr_record V N] with t hr
    simpa only [wrScale, ite_eq_right hN] using hr.2.1

private theorem wr_ratio (N : ℕ) (hℓ : 0 < ℓ) :
    Tendsto (fun t => iteratedDeriv N V t / wrScale V N ℓ t) (wrAlong V N)
      (𝓝 (if N = 3 then 0 else 1)) := by
  by_cases hN : N = 3
  · subst N
    rw [ite_eq_left rfl, tendsto_zero_iff_abs_tendsto_zero]
    simpa only [Function.comp_def, ← abs_inv, inv_div] using
      (tendsto_inv_atTop_zero.comp (wr_scale_growth V hℓ))
  · rw [ite_eq_right hN]
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [wr_record V N] with t hr
    simp only [wrScale, ite_eq_right hN, div_self hr.2.1]

private theorem wr_rescale (hℓ : 0 < ℓ)
    (hg : Tendsto (fun t => g t / iteratedDeriv N V t) (wrAlong V N) (𝓝 0)) :
    Tendsto (fun t => g t / wrScale V N ℓ t) (wrAlong V N) (𝓝 0) := by
  have h := hg.mul (wr_ratio (V := V) N hℓ)
  rw [zero_mul] at h
  refine h.congr' ?_
  filter_upwards [wr_record V N] with t hr
  exact div_mul_div_cancel₀ hr.2.1

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_hess_center (ha : 0 < a) : ‖center a‖ = a := by
  simp [center, axis, norm_smul, abs_of_pos ha]

private theorem wr_hess_dir {f : E → ℝ} {v : E} (hf : ContDiffAt ℝ ∞ f q) :
    ContDiffAt ℝ ∞ (wallDir v f) q :=
  (hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

private theorem wr_hess_lap {f : E → ℝ} (hf : ContDiffAt ℝ ∞ f q) :
    ContDiffAt ℝ ∞ (wallLap f) q :=
  ContDiffAt.sum fun _ _ => wr_hess_dir (wr_hess_dir hf)

private theorem wr_spatial (hρ : 0 < ρ) (ha : ρ < a) (hq : q ∈ patch a ρ)
    (hF : ∀ r > (0 : ℝ), ContDiffAt ℝ ∞ F r) (c₂ c₀ : ℝ) (j : ℕ) (u : E) :
    ContDiffAt ℝ ∞ (fun x => wallA F c₂ c₀ j x u) q := by
  have hq0 : q ≠ 0 := by
    intro he
    rw [patch, Metric.mem_ball, he, dist_zero_left, wr_hess_center (hρ.trans ha)] at hq
    exact ha.not_ge hq.le
  have hf : ContDiffAt ℝ ∞ (fun x : E => F ‖x‖) q :=
    (hF _ (norm_pos_iff.mpr hq0)).comp q (contDiffAt_id.norm ℝ hq0)
  rcases j with _ | _ | _ | _ | j <;> simp only [wallA] <;>
    repeat' first | exact hf | exact contDiffAt_const | apply wr_hess_lap | apply wr_hess_dir |
      apply ContDiffAt.mul | apply ContDiffAt.sub | apply ContDiffAt.add

private theorem wr_shear (ha : 0 < a) (hF : ∀ r > (0 : ℝ), ContDiffAt ℝ ∞ F r)
    (c₂ c₀ : ℝ) (u : E) : wallA F c₂ c₀ 3 (center a) u =
      2 * c₂ * u 0 * (deriv F a * u 1) := by
  have hc := wr_hess_center ha
  have hn : ContDiffAt ℝ ∞ (fun x : E => ‖x‖) (center a) :=
    contDiffAt_id.norm ℝ (norm_pos_iff.mp (hc.symm ▸ ha))
  have hd := (hn.differentiableAt (by simp)).hasFDerivAt
  have hi := (hasFDerivAt_id (𝕜 := ℝ) (center a)).inner ℝ (hasFDerivAt_id (center a))
  have he : (fun x : E => ‖x‖) * (fun x : E => ‖x‖) = (fun x => inner ℝ (id x) (id x)) := by
    ext x
    simp [sq]
  have hm := hd.mul hd
  rw [he] at hm
  have dn (v : E) : fderiv ℝ (fun x : E => ‖x‖) (center a) v = v 1 := by
    have h := congrArg (fun L : E →L[ℝ] ℝ => L v) (hm.unique hi)
    simp only [add_apply, smul_apply, smul_eq_mul, hc, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.prod_apply, ContinuousLinearMap.id_apply, fderivInnerCLM_apply,
      id_eq, real_inner_comm (center a) v] at h
    simp only [center, axis, real_inner_smul_left, EuclideanSpace.inner_single_left,
      map_one, one_mul] at h
    apply mul_left_cancel₀ ha.ne'
    rw [← two_mul, ← two_mul] at h
    exact mul_left_cancel₀ two_ne_zero h
  have dF : HasDerivAt F (deriv F a) ‖center a‖ := by
    rw [hc]
    exact ((hF a ha).differentiableAt (by simp)).hasDerivAt
  have dw (v : E) : wallDir v (fun x => F ‖x‖) (center a) = deriv F a * v 1 := by
    change fderiv ℝ (F ∘ fun x : E => ‖x‖) (center a) v = _
    rw [(dF.comp_hasFDerivAt (center a) hd).fderiv, smul_apply, dn, smul_eq_mul]
  simp only [wallA, dw]
  simp [axis, EuclideanSpace.single]

private theorem wr_coeff (hX : ContDiff ℝ ∞ X) (hX0 : X 0 = 0)
    (hB : ContDiffAt ℝ ∞ (fun x => B j x u) q) :
    ContDiffAt ℝ ∞ (wrCoeff X B j q u) 0 ∧ wrCoeff X B j q u 0 = B j q u := by
  have hc : ContDiff ℝ ∞ (fun t => q - X t • axis 0) := by fun_prop
  constructor
  · exact ContDiffAt.comp 0 (g := fun x => B j x u) (by simpa [hX0] using hB) hc.contDiffAt
  · simp [wrCoeff, hX0]

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_select (hρ : 0 < ρ) (K : ℕ) (B : WallCoeff) :
    ∃ (N : ℕ) (q u : E), q ∈ patch a ρ ∧ turn q ∈ patch a ρ ∧
      ‖u‖ = 1 ∧ ‖turn u‖ = 1 ∧ wallOrder a ρ K B N q u := by
  classical
  have hturn (x : E) : ‖turn x‖ = ‖x‖ := by
    simp [EuclideanSpace.norm_eq, turn, Fin.sum_univ_three]
  have hc : turn (center a) = center a := by
    ext i
    fin_cases i <;> simp [turn, center, axis]
  have hpatch (x : E) (hx : x ∈ patch a ρ) : turn x ∈ patch a ρ := by
    have he : turn x - center a = turn (x - center a) := by
      conv_lhs => rw [← hc]
      ext i
      by_cases hi : i = 1 <;> simp [turn, hi, sub_eq_add_neg, add_comm]
    rw [patch, Metric.mem_ball, dist_eq_norm, he, hturn]
    exact (dist_eq_norm x (center a)) ▸ (Metric.mem_ball.mp hx)
  let S := (Finset.range (K+1)).filter (fun j => 3 < j ∧
    ∃ x ∈ patch a ρ, ∃ w : E, ‖w‖ = 1 ∧ B j x w ≠ 0)
  have hmem (j : ℕ) : j ∈ S ↔ j ≤ K ∧ 3 < j ∧
      ∃ x ∈ patch a ρ, ∃ w : E, ‖w‖ = 1 ∧ B j x w ≠ 0 := by
    simp only [S, Finset.mem_filter, Finset.mem_range, Nat.lt_succ_iff]
  by_cases hs : S.Nonempty
  · let N := S.max' hs
    obtain ⟨hK, hN, x, hx, w, hw, hne⟩ := (hmem N).mp (S.max'_mem hs)
    refine ⟨N, x, w, hx, hpatch x hx, hw, (hturn w).trans hw, .inr ⟨hN, hK, hne⟩, ?_⟩
    intro j hj hNj y hy v hv
    by_contra hn
    exact hNj.not_ge (S.le_max' j ((hmem j).mpr ⟨hj, hN.trans hNj, y, hy, v, hv, hn⟩))
  have hd : ‖diagonal 1‖ = 1 := by
    rw [diagonal, norm_smul]
    norm_num [EuclideanSpace.norm_eq, Fin.sum_univ_three, axis, Real.norm_eq_abs]
    rw [abs_of_nonneg (Real.sqrt_nonneg _), inv_mul_cancel₀ (by positivity)]
  have hd' : turn (diagonal 1) = diagonal (-1) := by
    ext i
    fin_cases i <;> simp [diagonal, turn, axis]
  have hm : center a ∈ patch a ρ := Metric.mem_ball_self hρ
  refine ⟨3, center a, diagonal 1, hm, hpatch _ hm, hd, (hturn _).trans hd,
    .inl ⟨rfl, rfl, hc, rfl, hd'⟩, ?_⟩
  intro j hj hNj y hy v hv
  by_contra hn
  exact hs ⟨j, (hmem j).mpr ⟨hj, hNj, y, hy, v, hv, hn⟩⟩

end

section
variable {V f g : ℝ → ℝ} {N j : ℕ}

private theorem wrp_smooth (hf : ContDiffAt ℝ ∞ f 0) (n : ℕ) :
    ContDiffAt ℝ ∞ (iteratedDeriv n f) 0 := by
  induction n with
  | zero => simpa using hf
  | succ n ih =>
    rw [iteratedDeriv_succ]
    exact (ih.fderiv_right (m := ∞) (by simp)).clm_apply (contDiffAt_const (c := (1 : ℝ)))

private theorem wrp_sum (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (I : Finset ℕ) (A : ℕ → ℝ → ℝ) (hA : ∀ i, ContDiffAt ℝ ∞ (A i) 0)
    (hi : ∀ i ∈ I, i < N) (he : g =ᶠ[𝓝 0] fun s => ∑ i ∈ I, iteratedDeriv i V s * A i s) :
    wrControlled V N g := by
  let D := fun i s => |A i s| + |deriv (A i) s|
  have ev : ∀ᶠ s in 𝓝 (0 : ℝ), ∀ i ∈ I, DifferentiableAt ℝ (A i) s ∧ D i s ≤ D i 0 + 1 := by
    rw [eventually_all_finset]
    intro i _
    have hc : ContinuousAt (deriv (A i)) 0 := by
      simpa using (wrp_smooth (hA i) 1).continuousAt
    have hd : ContinuousAt (D i) 0 := (hA i).continuousAt.abs.add hc.abs
    have h1 : ContDiffAt ℝ 1 (A i) 0 := (hA i).of_le (by simp)
    filter_upwards [h1.eventually (by simp),
      hd.eventually_lt continuousAt_const (show D i 0 < D i 0 + 1 by linarith)] with s hds hlt
    exact ⟨hds.differentiableAt one_ne_zero, hlt.le⟩
  obtain ⟨l, u, h0, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ev.and he.eventuallyEq_nhds)
  refine ⟨?_, ∑ i ∈ I, (D i 0 + 1), Finset.sum_nonneg (fun i _ => by unfold D; positivity), ?_⟩
  · rw [he.eq_of_nhds]
    simp [wallPeak_past hV hpast _ 0 le_rfl]
  have ht : ∀ᶠ t in wrAlong V N, t < u ∧ t < 1 :=
    ((gt_mem_nhds h0.2 : Iio u ∈ 𝓝 (0 : ℝ)) : ∀ᶠ t in 𝓝 (0 : ℝ), t < u).and
      (gt_mem_nhds zero_lt_one) |>.filter_mono ((wr_right V N).trans nhdsWithin_le_nhds)
  filter_upwards [ht, wr_record V N] with t ht hr s hs
  obtain ⟨ha,hg⟩ := hsub (show s ∈ Ioo l u from ⟨h0.1.trans_le hs.1, hs.2.trans_lt ht.1⟩)
  let B := fun i => iteratedDeriv (i+1) V s * A i s + iteratedDeriv i V s * deriv (A i) s
  have hd : HasDerivAt g (∑ i ∈ I, B i) s := by
    apply HasDerivAt.congr_of_eventuallyEq _ hg
    exact HasDerivAt.fun_sum (A := fun i x => iteratedDeriv i V x * A i x)
      (fun i h => (wallPeak_deriv hV i s).mul (ha i h).1.hasDerivAt)
  refine ⟨hd.differentiableAt, ?_⟩
  rw [hd.deriv, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs B I).trans (Finset.sum_le_sum fun i h => ?_)
  have h1 := wr_jets hV hpast hr ht.2.le (hi i h) s hs
  have h2 := wr_jets hV hpast hr ht.2.le (hi i h).le s hs
  apply le_trans _ (mul_le_mul_of_nonneg_right (ha i h).2 (abs_nonneg _))
  unfold B D
  rw [add_mul]
  apply le_trans (abs_add_le _ _)
  rw [abs_mul, abs_mul, mul_comm |A i s|, mul_comm |deriv (A i) s|]
  exact add_le_add (mul_le_mul_of_nonneg_right h1 (abs_nonneg _))
    (mul_le_mul_of_nonneg_right h2 (abs_nonneg _))

private def wrp_A (f : ℝ → ℝ) (j i : ℕ) (s : ℝ) :=
  (j.choose i : ℝ) * iteratedDeriv (j-i) f s

private theorem wrp_parts (hV : ContDiff ℝ ∞ V) (hf : ContDiffAt ℝ ∞ f 0) (j : ℕ) :
    iteratedDeriv j (fun x => V x * f x) =ᶠ[𝓝 0]
      fun s => ∑ i ∈ Finset.range (j+1), iteratedDeriv i V s * wrp_A f j i s := by
  have h : ContDiffAt ℝ j f 0 := hf.of_le (by simp)
  filter_upwards [h.eventually (by simp)] with s hs
  change iteratedDeriv j (V * f) s = _
  rw [iteratedDeriv_mul (hV.contDiffAt.of_le (by simp)) hs]
  refine Finset.sum_congr rfl fun i _ => ?_
  unfold wrp_A; ring

private theorem wr_product_low (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hf : ContDiffAt ℝ ∞ f 0) (hj : j < N) :
    wrControlled V N (iteratedDeriv j (fun s => V s * f s)) := by
  exact wrp_sum hV hpast (Finset.range (j+1)) (wrp_A f j)
    (fun i => contDiffAt_const.mul (wrp_smooth hf (j-i)))
    (fun i hi => (Nat.le_of_lt_succ (Finset.mem_range.mp hi)).trans_lt hj) (wrp_parts hV hf j)

private theorem wr_product_top (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hf : ContDiffAt ℝ ∞ f 0) (N : ℕ) :
    wrControlled V N (fun s => iteratedDeriv N (fun x => V x * f x) s -
      f s * iteratedDeriv N V s) := by
  refine wrp_sum hV hpast (Finset.range N) (wrp_A f N)
    (fun i => contDiffAt_const.mul (wrp_smooth hf (N-i)))
    (fun i hi => Finset.mem_range.mp hi) ?_
  filter_upwards [wrp_parts hV hf N] with s hs
  rw [hs, Finset.sum_range_succ]
  simp [wrp_A, mul_comm]

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_neglect_mvt {t C : ℝ} (ht : 0 < t) (h0 : g 0 = 0)
    (hg : ∀ s ∈ Icc 0 t, DifferentiableAt ℝ g s ∧ |deriv g s| ≤ C) :
    |g t| ≤ C * t := by
  have h := Convex.norm_image_sub_le_of_norm_deriv_le (fun s hs => (hg s hs).1)
    (C := C) (fun s hs => by simpa using (hg s hs).2) (convex_Icc 0 t)
    (left_mem_Icc.mpr ht.le) (right_mem_Icc.mpr ht.le)
  simpa [h0, abs_of_pos ht] using h

private theorem wr_small (hℓ : 0 < ℓ)
    (hg : wrControlled V N g) :
    Tendsto (fun t => g t / wrScale V N ℓ t) (wrAlong V N) (𝓝 0) := by
  obtain ⟨h0, C, _, hC⟩ := hg
  have ht : Tendsto (fun t => t) (wrAlong V N) (𝓝 0) :=
    tendsto_id.mono_left ((wr_right V N).trans nhdsWithin_le_nhds)
  apply wr_rescale hℓ
  refine squeeze_zero_norm' ?_ (show Tendsto (fun t => C * t) (wrAlong V N) (𝓝 0) by
    simpa using ht.const_mul C)
  filter_upwards [wr_record V N, hC] with t hr hct
  rw [Real.norm_eq_abs, abs_div, div_le_iff₀ (abs_pos.mpr hr.2.1), mul_right_comm]
  exact wr_neglect_mvt hr.1 h0 hct

private theorem wr_log_small (hℓ : 0 < ℓ)
    (hg : wrControlled V N g) :
    Tendsto (fun t => logResp ℓ g t / wrScale V N ℓ t) (wrAlong V N) (𝓝 0) := by
  obtain ⟨h0, C, _, hC⟩ := hg
  have ht : Tendsto (fun t => t) (wrAlong V N) (𝓝 0) :=
    tendsto_id.mono_left ((wr_right V N).trans nhdsWithin_le_nhds)
  have hl : Tendsto (fun t => Real.log t * t) (wrAlong V N) (𝓝 0) := by
    simpa using (tendsto_log_mul_rpow_nhdsGT_zero zero_lt_one).mono_left (wr_right V N)
  have hlim : Tendsto (fun t => C * (|Real.log t * t - Real.log ℓ * t| + t))
      (wrAlong V N) (𝓝 0) := by
    simpa using (((hl.sub (ht.const_mul (Real.log ℓ))).abs.add ht).const_mul C)
  apply wr_rescale hℓ
  refine squeeze_zero_norm' ?_ hlim
  filter_upwards [wr_record V N, hC] with t hr hct
  rw [Real.norm_eq_abs, abs_div, div_le_iff₀ (abs_pos.mpr hr.2.1), ← sub_mul,
    ← Real.log_div hr.1.ne' hℓ.ne', abs_mul, abs_of_pos hr.1]
  refine (logResp_bound ℓ hr.1 (fun s hs => (hct s hs).1) (fun s hs => (hct s hs).2)).trans ?_
  calc
    _ ≤ C * |iteratedDeriv N V t| * t * |Real.log (t / ℓ)| + C * |iteratedDeriv N V t| * t :=
      add_le_add_left (mul_le_mul_of_nonneg_right (wr_neglect_mvt hr.1 h0 hct) (abs_nonneg _)) _
    _ = _ := by ring

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_contacts (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hX : ContDiff ℝ ∞ X) (hX0 : X 0 = 0) (hℓ : 0 < ℓ)
    (hB : wallContacts a ρ K B) (hq : q ∈ patch a ρ) (hu : ‖u‖ = 1)
    (hNK : N = 3 ∨ N ≤ K)
    (hz : ∀ j ≤ K, N < j → ∀ x ∈ patch a ρ, ∀ w : E, ‖w‖ = 1 → B j x w = 0) :
    Tendsto (fun t => (∑ j ∈ Finset.range (K+1), wallTerm V X B j q u t) /
      wrScale V N ℓ t) (wrAlong V N) (𝓝 (if N = 3 then 0 else B N q u)) := by
  let L := if N = 3 then 0 else B N q u
  have hsum : (∑ j ∈ Finset.range (K + 1), if j = N then L else 0) = L := by
    rcases hNK with h | h
    · simp [L, h]
    · rw [Finset.sum_ite_eq', ite_eq_left (Finset.mem_range.mpr (Nat.lt_succ_of_le h))]
  have h0 : wrAlong V N ≤ 𝓝 (0 : ℝ) := (wr_right V N).trans nhdsWithin_le_nhds
  simp only [Finset.sum_div]
  change Tendsto _ _ (𝓝 L)
  rw [← hsum]
  refine tendsto_finsetSum (f := fun j t => wallTerm V X B j q u t / wrScale V N ℓ t)
    (a := fun j => if j = N then L else 0) _ ?_
  intro j hj
  have hjK := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  obtain ⟨hf, hf0⟩ := wr_coeff hX hX0 (hB j hjK q hq u hu).1
  rcases lt_trichotomy j N with h | rfl | h
  · rw [ite_eq_right h.ne]
    exact wr_small hℓ (wr_product_low hV hpast hf h)
  · rw [ite_eq_left rfl]
    have hs := wr_small hℓ (wr_product_top hV hpast hf j)
    have ht := (hf.continuousAt.tendsto.mono_left h0).mul (wr_ratio (V := V) j hℓ)
    rw [hf0] at ht
    simpa only [wallTerm, wrCoeff, sub_div, mul_div_assoc, sub_add_cancel, zero_add,
      mul_ite, mul_zero, mul_one, L] using hs.add ht
  · rw [ite_eq_right h.ne']
    have hc : ContinuousAt (fun t => q - X t • axis 0) 0 :=
      continuousAt_const.sub (hX.continuous.continuousAt.smul continuousAt_const)
    have hp : ∀ᶠ t in 𝓝 (0 : ℝ), q - X t • axis 0 ∈ patch a ρ := by
      apply hc.preimage_mem_nhds
      simp only [hX0, zero_smul, sub_zero]
      exact Metric.isOpen_ball.mem_nhds hq
    have he : (fun t => V t * B j (q - X t • axis 0) u) =ᶠ[𝓝 (0 : ℝ)] fun _ => 0 := by
      filter_upwards [hp] with t ht
      rw [hz j hjK h _ ht u hu, mul_zero]
    apply tendsto_const_nhds.congr'
    filter_upwards [(he.iteratedDeriv j).filter_mono h0] with t ht
    simp only [wallTerm, ht, iteratedDeriv_const, ite_self, zero_div]

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_log_smooth (hV : ContDiff ℝ ∞ V) (n : ℕ) : ContDiff ℝ ∞ (iteratedDeriv n V) := by
  induction n with
  | zero => simpa using hV
  | succ n ih =>
    rw [iteratedDeriv_succ]
    exact contDiff_iff_contDiffAt.mpr fun _ => ih.contDiffAt.derivWithin (by simp)

private theorem wr_log_mul_top (hV : ContDiff ℝ ∞ V) (hf : ContDiffAt ℝ ∞ f 0)
    (hℓ : 0 < ℓ) :
    Tendsto (fun t => logResp ℓ (fun s => f s * iteratedDeriv 3 V s) t /
      wrScale V 3 ℓ t) (wrAlong V 3) (𝓝 (f 0)) := by
  let W := iteratedDeriv 3 V
  have hW : ContDiff ℝ ∞ W := wr_log_smooth hV 3
  have h0 : Tendsto (fun t => t) (wrAlong V 3) (𝓝 0) :=
    tendsto_id.mono_left ((wr_right V 3).trans nhdsWithin_le_nhds)
  obtain ⟨C, _, hC⟩ := logResp_mul_error_eventually ℓ hW hf
  let E := fun t => logResp ℓ (fun s => f s * W s) t - f t * logResp ℓ W t
  have he : Tendsto (fun t => E t / W t) (wrAlong V 3) (𝓝 0) := by
    have hz : Tendsto (fun t => C * t) (wrAlong V 3) (𝓝 0) := by simpa using h0.const_mul C
    apply squeeze_zero_norm' _ hz
    filter_upwards [hC.filter_mono (wr_right V 3), wr_record V 3] with t hc hr
    rw [Real.norm_eq_abs, abs_div, div_le_iff₀ (abs_pos.mpr hr.2.1)]
    exact hc hr.2.2
  have hlim := (wr_rescale hℓ (N := 3) (g := E) he).add (hf.continuousAt.tendsto.comp h0)
  rw [zero_add] at hlim
  refine hlim.congr' ?_
  filter_upwards [wr_scale_nz (V := V) 3 hℓ] with t hn
  change (logResp ℓ (fun s => f s * W s) t - f t * wrScale V 3 ℓ t) / wrScale V 3 ℓ t + f t = _
  rw [sub_div, mul_div_cancel_right₀ _ hn, sub_add_cancel]

private theorem wr_log_full_top (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hf : ContDiffAt ℝ ∞ f 0) (hℓ : 0 < ℓ) :
    Tendsto (fun t => logResp ℓ (iteratedDeriv 3 (fun s => V s * f s)) t /
      wrScale V 3 ℓ t) (wrAlong V 3) (𝓝 (f 0)) := by
  let G := iteratedDeriv 3 (fun s => V s * f s)
  let A := fun s => f s * iteratedDeriv 3 V s
  let D := fun s => G s - A s
  have hd : wrControlled V 3 D := wr_product_top hV hpast hf 3
  have hd0 := wr_log_small hℓ hd
  have hlim := hd0.add (wr_log_mul_top hV hf hℓ)
  rw [zero_add] at hlim
  refine hlim.congr' ?_
  obtain ⟨C, _, hC⟩ := hd.2
  obtain ⟨δ, hδ, hδ'⟩ := Metric.eventually_nhds_iff.mp
    ((hf.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).eventually (by simp))
  have hlt := (gt_mem_nhds hδ).filter_mono ((wr_right V 3).trans nhdsWithin_le_nhds)
  filter_upwards [wr_record V 3, hlt, hC] with t hr ht hD
  have hA (s) (hs : s ∈ Icc 0 t) : DifferentiableAt ℝ A s := by
    have hs' : dist s 0 < δ := by simpa [Real.dist_eq, abs_of_nonneg hs.1] using hs.2.trans_lt ht
    exact ((hδ' hs').differentiableAt one_ne_zero).mul
      ((wr_log_smooth hV 3).differentiable (by simp) s)
  have he : (fun s => D s + A s) = G := funext fun s => sub_add_cancel (G s) (A s)
  have hadd := logResp_add ℓ hr.1 (f := D) (fun s hs => (hD s hs).1) hA
  rw [he] at hadd
  change logResp ℓ D t / _ + logResp ℓ A t / _ = logResp ℓ G t / _
  rw [← add_div, hadd]

private theorem wr_logs {A : WallCoeff} (hV : ContDiff ℝ ∞ V)
    (hpast : ∀ t ≤ (0 : ℝ), V t = 0) (hX : ContDiff ℝ ∞ X) (hX0 : X 0 = 0)
    (hℓ : 0 < ℓ) (hN : 3 ≤ N) (hA : ∀ j < 4, ContDiffAt ℝ ∞ (fun x => A j x u) q) :
    Tendsto (fun t => (∑ j ∈ Finset.range 4, logResp ℓ (wallTerm V X A j q u) t) /
      wrScale V N ℓ t) (wrAlong V N) (𝓝 (if N = 3 then A 3 q u else 0)) := by
  have hlow (j : ℕ) (hj : j < 4) (hjn : j < N) :
      Tendsto (fun t => logResp ℓ (wallTerm V X A j q u) t / wrScale V N ℓ t)
        (wrAlong V N) (𝓝 0) := by
    have hf := (wr_coeff (B := A) hX hX0 (hA j hj)).1
    exact wr_log_small hℓ (wr_product_low hV hpast hf hjn)
  have htop : Tendsto (fun t => logResp ℓ (wallTerm V X A 3 q u) t / wrScale V N ℓ t)
      (wrAlong V N) (𝓝 (if N = 3 then A 3 q u else 0)) := by
    rcases hN.eq_or_lt with h | h
    · subst N
      obtain ⟨hf, hf0⟩ := wr_coeff (B := A) hX hX0 (hA 3 (by decide))
      rw [ite_eq_left rfl, ← hf0]
      exact wr_log_full_top hV hpast hf hℓ
    · rw [ite_eq_right h.ne']
      exact hlow 3 (by decide) h
  have hsum := tendsto_finsetSum (f := fun j t => logResp ℓ (wallTerm V X A j q u) t /
    wrScale V N ℓ t) (a := fun _ => (0 : ℝ)) (Finset.range 3) (fun j hj =>
      hlow j ((Finset.mem_range.mp hj).trans (by decide)) ((Finset.mem_range.mp hj).trans_le hN))
  rw [Finset.sum_const_zero] at hsum
  have hlim := hsum.add htop
  rw [zero_add] at hlim
  refine hlim.congr' (Eventually.of_forall fun t => ?_)
  dsimp only
  rw [Finset.sum_div, show 4 = 3+1 from rfl, Finset.sum_range_succ _ 3]

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_regular (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hℓ : 0 < ℓ) (hN : 3 ≤ N) (hR : wallRegular a ρ R)
    (hq : q ∈ patch a ρ) (hu : ‖u‖ = 1) :
    Tendsto (fun t => (∑ j ∈ Finset.range 4,
      ∫ s in (0 : ℝ)..t, R j q u t s * iteratedDeriv j V s) / wrScale V N ℓ t)
      (wrAlong V N) (𝓝 0) := by
  have hlim : Tendsto (fun t => t) (wrAlong V N) (𝓝 0) :=
    tendsto_id.mono_left ((wr_right V N).trans nhdsWithin_le_nhds)
  have hterm (j : ℕ) (hj : j ∈ Finset.range 4) :
      Tendsto (fun t => (∫ s in (0 : ℝ)..t, R j q u t s * iteratedDeriv j V s) /
        iteratedDeriv N V t) (wrAlong V N) (𝓝 0) := by
    have hj' := Finset.mem_range.mp hj
    obtain ⟨δ,hδ,hc⟩ := hR q hq u hu j hj'
    have hk : IsCompact {z : ℝ × ℝ | 0 ≤ z.2 ∧ z.2 ≤ z.1 ∧ z.1 ≤ δ} := by
      apply ((isCompact_Icc (a := (0:ℝ)) (b := δ)).prod
        (isCompact_Icc (a := (0:ℝ)) (b := δ))).of_isClosed_subset
      · exact (isClosed_le continuous_const continuous_snd).inter
          ((isClosed_le continuous_snd continuous_fst).inter (isClosed_le continuous_fst continuous_const))
      · rintro z ⟨hs,hst,ht⟩
        exact ⟨⟨hs.trans hst, ht⟩, hs, hst.trans ht⟩
    obtain ⟨C,hC⟩ := hk.exists_bound_of_continuousOn hc
    apply squeeze_zero_norm' (a := fun t => C*t) _ (by simpa using hlim.const_mul C)
    filter_upwards [wr_record V N, hlim.eventually (gt_mem_nhds hδ),
      hlim.eventually (gt_mem_nhds zero_lt_one)] with t ht htδ ht1
    rw [norm_div, Real.norm_eq_abs (iteratedDeriv N V t), div_le_iff₀ (abs_pos.mpr ht.2.1)]
    have hjet := wr_jets hV hpast ht ht1.le (j := j) (by omega)
    refine (intervalIntegral.norm_integral_le_of_norm_le_const
      (C := C * |iteratedDeriv N V t|) ?_).trans_eq
        (by rw [sub_zero, abs_of_pos ht.1, mul_right_comm])
    rw [uIoc_of_le ht.1.le]
    intro s hs
    have hb : ‖R j q u t s‖ ≤ C := hC (t,s) ⟨hs.1.le,hs.2,htδ.le⟩
    rw [norm_mul, Real.norm_eq_abs (iteratedDeriv j V s)]
    exact mul_le_mul hb (hjet s ⟨hs.1.le,hs.2⟩) (abs_nonneg _) ((norm_nonneg _).trans hb)
  apply wr_rescale hℓ
  simpa only [Finset.sum_div, Finset.sum_const_zero] using tendsto_finsetSum (Finset.range 4) hterm

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_nonlinear (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0) (hℓ : 0 < ℓ) (N : ℕ)
    (hH : wallQuadratic V a ρ H) (hq : q ∈ patch a ρ) (hu : ‖u‖ = 1) :
    Tendsto (fun t => H q u t / wrScale V N ℓ t) (wrAlong V N) (𝓝 0) := by
  obtain ⟨r, C, hC, hbd⟩ := hH q hq u hu
  apply wr_rescale hℓ
  have hr := wr_right V N
  have hs := ((wall_peak_small hV hpast hstart r).mono_left hr).const_mul C
  rw [mul_zero] at hs
  refine squeeze_zero_norm' ?_ hs
  have ht : ∀ᶠ t in wrAlong V N, t ∈ Ioo (0 : ℝ) 1 := hr (Ioo_mem_nhdsGT zero_lt_one)
  filter_upwards [wr_record V N, hbd.filter_mono hr, ht] with t hrec hbound ht
  obtain ⟨s, hs, heq, _⟩ := wall_peak_attain hV 0 ht.1.le
  have hpeak : wallPeak V 0 t ≤ |iteratedDeriv N V t| :=
    heq.symm.trans_le (wr_jets hV hpast hrec ht.2.le (Nat.zero_le N) s hs)
  rw [Real.norm_eq_abs, abs_div, ← mul_div_assoc]
  exact (div_le_div_of_nonneg_left (abs_nonneg _) (wall_peak_pos hV hpast hstart 0 ht.1) hpeak).trans
    (div_le_div_of_nonneg_right hbound (wall_peak_pos hV hpast hstart 0 ht.1).le)

end

section
variable {V X F g f : ℝ → ℝ} {a ρ ℓ c₂ c₀ : ℝ} {j N K : ℕ} {q u : E}
  {B : WallCoeff} {R : WallKernel} {H : WallTest}

private theorem wr_net (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0)
    (hX : ContDiff ℝ ∞ X) (hX0 : X 0 = 0) (hρ : 0 < ρ) (ha : ρ < a)
    (hF : ∀ r > (0 : ℝ), ContDiffAt ℝ ∞ F r) (hℓ : 0 < ℓ)
    (hB : wallContacts a ρ K B) (hR : wallRegular a ρ R) (hH : wallQuadratic V a ρ H)
    (ho : wallOrder a ρ K B N q u) {x w : E} (hx : x ∈ patch a ρ) (hw : ‖w‖ = 1)
    (c₂ c₀ : ℝ) :
    Tendsto (fun t => wallResponse V X F ℓ c₂ c₀ K B R H x w t / wrScale V N ℓ t)
      (wrAlong V N) (𝓝 (wrLead F c₂ c₀ B N x w)) := by
  have hN : 3 ≤ N := ho.1.elim (fun h => h.1.ge) (fun h => h.1.le)
  have hNK : N = 3 ∨ N ≤ K := ho.1.imp (fun h => h.1) (fun h => h.2.1)
  have h₁ := wr_contacts hV hpast hX hX0 hℓ hB hx hw hNK ho.2
  have h₂ := wr_logs (A := wallA F c₂ c₀) (q := x) (u := w) hV hpast hX hX0 hℓ hN
    (fun j _ => wr_spatial hρ ha hx hF c₂ c₀ j w)
  have h₃ := wr_regular hV hpast hℓ hN hR hx hw
  have h₄ := wr_nonlinear hV hpast hstart hℓ N hH hx hw
  have h := ((h₁.add h₂).add h₃).add h₄
  by_cases heq : N = 3 <;>
    simpa only [wallResponse, wrLead, add_div, heq, ite_true, ite_false, zero_add, add_zero] using h

private theorem wr_sign (ha : 0 < a) (hF : ∀ r > (0 : ℝ), ContDiffAt ℝ ∞ F r)
    (hwall : deriv F a ≠ 0) (hc : c₂ ≠ 0) (hB : wallContacts a ρ K B)
    (ho : wallOrder a ρ K B N q u) (hq : q ∈ patch a ρ) (hu : ‖u‖ = 1) (c₀ : ℝ) :
    wrLead F c₂ c₀ B N q u * wrLead F c₂ c₀ B N (turn q) (turn u) < 0 := by
  rcases ho.1 with ⟨rfl, hq', ht, hu', ht'⟩ | ⟨hn, hK, hne⟩
  · rw [ht, ht', hq', hu']
    have hs (r : ℝ) : wrLead F c₂ c₀ B 3 (center a) (diagonal r) =
        r * (c₂ * deriv F a) := by
      norm_num [wrLead, wr_shear ha hF, diagonal, axis, PiLp.single_apply]
      field_simp
      ring_nf
      norm_num
    rw [hs, hs, one_mul, neg_one_mul, mul_neg, ← sq]
    exact neg_neg_of_pos (sq_pos_of_ne_zero (mul_ne_zero hc hwall))
  · have he := (hB N hK q hq u hu).2 hn
    simp only [wrLead, hn.ne', ite_false, he, mul_neg, ← sq]
    exact neg_neg_of_pos (sq_pos_of_ne_zero hne)

end

theorem wall_obstruction {V X F : ℝ → ℝ} {a ρ ℓ c₂ : ℝ} (c₀ : ℝ)
    {K : ℕ} {B : WallCoeff} {R : WallKernel} {H : WallTest}
    (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0)
    (hX : ContDiff ℝ ∞ X) (hX0 : X 0 = 0) (hρ : 0 < ρ) (ha : ρ < a)
    (hF : ∀ r > (0 : ℝ), ContDiffAt ℝ ∞ F r) (hwall : deriv F a ≠ 0)
    (hℓ : 0 < ℓ) (hc : c₂ ≠ 0) (hB : wallContacts a ρ K B)
    (hR : wallRegular a ρ R) (hH : wallQuadratic V a ρ H) :
    let S := wallResponse V X F ℓ c₂ c₀ K B R H
    ∃ (N : ℕ) (q u : E), q ∈ patch a ρ ∧ turn q ∈ patch a ρ ∧
      ‖u‖ = 1 ∧ ‖turn u‖ = 1 ∧ wallOrder a ρ K B N q u ∧
      (∀ᶠ t in 𝓝[>] (0 : ℝ), wallRecord V N t → S q u t * S (turn q) (turn u) t < 0) ∧
      ∀ δ > (0 : ℝ), ∃ t ∈ Ioo 0 δ, wallRecord V N t ∧ S q u t * S (turn q) (turn u) t < 0 := by
  let S := wallResponse V X F ℓ c₂ c₀ K B R H
  obtain ⟨N, q, u, hq, hq', hu, hu', ho⟩ := wr_select (a := a) hρ K B
  have h₁ := wr_net hV hpast hstart hX hX0 hρ ha hF hℓ hB hR hH ho hq hu c₂ c₀
  have h₂ := wr_net hV hpast hstart hX hX0 hρ ha hF hℓ hB hR hH ho hq' hu' c₂ c₀
  have hneg := wr_sign (hρ.trans ha) hF hwall hc hB ho hq hu c₀
  have he : ∀ᶠ t in 𝓝[>] (0 : ℝ), wallRecord V N t → S q u t * S (turn q) (turn u) t < 0 := by
    apply eventually_inf_principal.mp
    filter_upwards [(h₁.mul h₂).eventually (gt_mem_nhds hneg), wr_scale_nz (V := V) N hℓ] with t ht hn
    rw [div_mul_div_comm, div_lt_iff₀ (mul_self_pos.mpr hn), zero_mul] at ht
    exact ht
  refine ⟨N, q, u, hq, hq', hu, hu', ho, he, ?_⟩
  intro δ hδ
  obtain ⟨t, hr, ht, hd⟩ := ((wr_records hV hpast hstart N).and_eventually
    (he.and (Ioo_mem_nhdsGT hδ))).exists
  exact ⟨t, hd, hr, ht hr⟩

end Warp
end
