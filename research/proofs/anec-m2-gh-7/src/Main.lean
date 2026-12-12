import Mathlib

open Real Filter Topology Set

noncomputable section
namespace ClosedRigid2

/-! Closed (`k = +1`) FRW universe `-dt² + a(t)² dΩ₃²` in conformal time `η` (`dη = dt/a`), with
`v = 1/a` and jets `v1 = v'`, `v2 = v''`, `v3 = v'''` (`' = d/dη`). Then `H = ȧ/a = -v'`. -/

/-- `Y = Ḣ - 1/a² = -v (v'' + v)`. On a radial null geodesic `R_kk = -2 Y (k^t)²`. -/
def Yc (v v2 : ℝ → ℝ) (η : ℝ) : ℝ := -(v η * (v2 η + v η))

/-- `X = H² + 1/a² = v'² + v²`. -/
def Xc (v v1 : ℝ → ℝ) (η : ℝ) : ℝ := v1 η ^ 2 + v η ^ 2

/-- `r = (Ẏ + 4 H Y)/a = v² Y' - 4 v v' Y`, with `Y' = -v' (v'' + v) - v (v''' + v')`. -/
def rc (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  v η ^ 2 * (-(v1 η * (v2 η + v η)) - v η * (v3 η + v1 η)) - 4 * v η * v1 η * Yc v v2 η

/-- `N = (ρ + p)` of the classical part `S_cl = Ein - T^Q[α, β]` of the anomaly model on closed FRW:
`N = -2 F Y + 2 α r'`, `F = 1 - (2β + 4α) X - 2α Y`. NEC of `S_cl` is `N ≥ 0`. -/
def Nc (α β : ℝ) (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  -2 * (1 - (2 * β + 4 * α) * Xc v v1 η - 2 * α * Yc v v2 η) * Yc v v2 η
    + 2 * α * deriv (rc v v1 v2 v3) η

/-- The monotone quantity `𝔅 = 2α r + 2 (v v' + tan η · v²)
+ 2 (2β + 4α) (-(1/3) v v'³ - v³ v' - (tan³ η / 3 + tan η) v⁴)`. -/
def Bc (α β : ℝ) (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  2 * α * rc v v1 v2 v3 η + 2 * (v η * v1 η + tan η * v η ^ 2)
    + 2 * (2 * β + 4 * α) *
      (-(1 / 3) * v η * v1 η ^ 3 - v η ^ 3 * v1 η - (tan η ^ 3 / 3 + tan η) * v η ^ 4)

/-- `w = v' + v tan η` in jet variables `a = v`, `b = v'`, `t = tan η`. -/
def wj (a b t : ℝ) : ℝ := b + a * t

/-- The bracket `Q_s` (with `A = -α`, `c = 2β + 4α`):
`Q_s = 1 - (2c - 2As) v² - (2c - 2As(1-s)) v² tan² η + (4c/3 + 4As) v w tan η - (c/3) w²`. -/
def Qs (α β s a b t : ℝ) : ℝ :=
  1 - (2 * (2 * β + 4 * α) + 2 * α * s) * a ^ 2
    - (2 * (2 * β + 4 * α) + 2 * α * s * (1 - s)) * a ^ 2 * t ^ 2
    + (4 * (2 * β + 4 * α) / 3 - 4 * α * s) * a * wj a b t * t
    - (2 * β + 4 * α) / 3 * wj a b t ^ 2

/-- The Hardy-improved monotone quantity `𝔅_s = 𝔅 + 4 A s v² w² tan η` (`A = -α`). -/
def B2 (α β s : ℝ) (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  Bc α β v v1 v2 v3 η - 4 * α * s * (v η ^ 2 * (v1 η + v η * tan η) ^ 2 * tan η)

lemma hasDerivAt_tan1 {η : ℝ} (hc : cos η ≠ 0) : HasDerivAt tan (1 + tan η ^ 2) η := by
  have h := Real.hasDerivAt_tan hc
  have e : 1 / cos η ^ 2 = 1 + tan η ^ 2 := by
    rw [Real.tan_eq_sin_div_cos]; field_simp; linarith [Real.sin_sq_add_cos_sq η]
  rwa [e] at h

lemma cos_ne (p q : ℝ) (hp : -(π / 2) ≤ p) (hq : q ≤ π / 2) : ∀ η ∈ Ioo p q, cos η ≠ 0 :=
  fun η hη => (Real.cos_pos_of_mem_Ioo ⟨by linarith [hη.1], by linarith [hη.2]⟩).ne'

lemma w_zero (α β s p q : ℝ) (v v1 v2 v3 : ℝ → ℝ) (hα : α ≤ 0)
    (hp : -(π / 2) ≤ p) (hq : q ≤ π / 2)
    (hc : ∀ η ∈ Ioo p q, 0 < Qs α β s (v η) (v1 η) (tan η))
    (h1 : ∀ η ∈ Ioo p q, HasDerivAt v (v1 η) η)
    (h2 : ∀ η ∈ Ioo p q, HasDerivAt v1 (v2 η) η)
    (h3 : ∀ η ∈ Ioo p q, HasDerivAt v2 (v3 η) η)
    (h4 : ∀ η ∈ Ioo p q, DifferentiableAt ℝ v3 η)
    (hN : ∀ η ∈ Ioo p q, 0 ≤ Nc α β v v1 v2 v3 η)
    (hBp : Tendsto (B2 α β s v v1 v2 v3) (𝓝[>] p) (𝓝 0))
    (hBq : Tendsto (B2 α β s v v1 v2 v3) (𝓝[<] q) (𝓝 0)) :
    ∀ η ∈ Ioo p q, v1 η + v η * tan η = 0 := by
  have hcos := cos_ne p q hp hq
  have hB : ∀ η ∈ Ioo p q, HasDerivAt (B2 α β s v v1 v2 v3)
      (Nc α β v v1 v2 v3 η + 2 * (v1 η + v η * tan η) ^ 2 * Qs α β s (v η) (v1 η) (tan η)
        - 4 * α * (Yc v v2 η - s * v η * (v1 η + v η * tan η) * tan η) ^ 2) η := by
    intro η hη
    have d0 := h1 η hη
    have d1 := h2 η hη
    have d2 := h3 η hη
    have d3 := h4 η hη
    have dt := hasDerivAt_tan1 (hcos η hη)
    have dr : HasDerivAt (rc v v1 v2 v3) (deriv (rc v v1 v2 v3) η) η := by
      have e0 := d0.differentiableAt
      have e1 := d1.differentiableAt
      have e2 := d2.differentiableAt
      have : DifferentiableAt ℝ (fun η => v η ^ 2 * (-(v1 η * (v2 η + v η)) - v η * (v3 η + v1 η))
          - 4 * v η * v1 η * (-(v η * (v2 η + v η)))) η := by fun_prop
      exact this.hasDerivAt
    have A := d0.mul d1
    have T2 := dt.mul (d0.pow 2)
    have C1 := d0.mul (d1.pow 3)
    have C2 := (d0.pow 3).mul d1
    have C3 := (((dt.pow 3).div_const 3).add dt).mul (d0.pow 4)
    have W := d1.add (d0.mul dt)
    have H := ((d0.pow 2).mul (W.pow 2)).mul dt
    have tot := (((dr.const_mul (2 * α)).add ((A.add T2).const_mul 2)).add
      ((((C1.const_mul (-(1 / 3 : ℝ))).sub C2).sub C3).const_mul (2 * (2 * β + 4 * α)))).sub
      (H.const_mul (4 * α * s))
    convert tot using 1
    · funext x
      simp only [B2, Bc, Pi.add_apply, Pi.mul_apply, Pi.pow_apply, Pi.sub_apply]
      ring
    · simp only [Nc, Yc, Xc, Qs, wj, Pi.add_apply, Pi.mul_apply, Pi.pow_apply]
      push_cast
      ring
  have hBp_ge : ∀ η ∈ Ioo p q,
      2 * (v1 η + v η * tan η) ^ 2 * Qs α β s (v η) (v1 η) (tan η) ≤
      Nc α β v v1 v2 v3 η + 2 * (v1 η + v η * tan η) ^ 2 * Qs α β s (v η) (v1 η) (tan η)
        - 4 * α * (Yc v v2 η - s * v η * (v1 η + v η * tan η) * tan η) ^ 2 := by
    intro η hη
    have hn := hN η hη
    have hY : 0 ≤ (Yc v v2 η - s * v η * (v1 η + v η * tan η) * tan η) ^ 2 := sq_nonneg _
    nlinarith [mul_nonneg (neg_nonneg.2 hα) hY]
  have hpos : ∀ η ∈ Ioo p q,
      0 ≤ 2 * (v1 η + v η * tan η) ^ 2 * Qs α β s (v η) (v1 η) (tan η) := fun η hη =>
    mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) (hc η hη).le
  have hmono : MonotoneOn (B2 α β s v v1 v2 v3) (Ioo p q) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ioo p q)
    · exact fun η hη => (hB η hη).continuousAt.continuousWithinAt
    · rw [interior_Ioo]; exact fun η hη => (hB η hη).differentiableAt.differentiableWithinAt
    · rw [interior_Ioo]
      intro η hη
      rw [(hB η hη).deriv]
      linarith [hBp_ge η hη, hpos η hη]
  have hzero : ∀ η ∈ Ioo p q, B2 α β s v v1 v2 v3 η = 0 := by
    intro η hη
    have hle : B2 α β s v v1 v2 v3 η ≤ 0 := by
      refine ge_of_tendsto hBq ?_
      filter_upwards [Ioo_mem_nhdsLT hη.2] with y hy
      exact hmono hη ⟨hη.1.trans hy.1, hy.2⟩ hy.1.le
    have hge : 0 ≤ B2 α β s v v1 v2 v3 η := by
      refine le_of_tendsto hBp ?_
      filter_upwards [Ioo_mem_nhdsGT hη.1] with y hy
      exact hmono ⟨hy.1, hy.2.trans hη.2⟩ hη hy.2.le
    linarith
  intro η hη
  have hd0 : HasDerivAt (B2 α β s v v1 v2 v3) 0 η := by
    have he : B2 α β s v v1 v2 v3 =ᶠ[𝓝 η] fun _ : ℝ => (0 : ℝ) := by
      filter_upwards [isOpen_Ioo.mem_nhds hη] with y hy
      exact hzero y hy
    exact (hasDerivAt_const η (0 : ℝ)).congr_of_eventuallyEq he
  have hu := (hB η hη).unique hd0
  have hge := hBp_ge η hη
  rw [hu] at hge
  have hgap := hc η hη
  have hsq0 : (v1 η + v η * tan η) ^ 2 = 0 := by
    by_contra hne
    have : 0 < (v1 η + v η * tan η) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm hne)
    have := mul_pos (mul_pos (by norm_num : (0 : ℝ) < 2) this) hgap
    linarith
  exact pow_eq_zero_iff (two_ne_zero) |>.1 hsq0

lemma y_zero (p q : ℝ) (v v1 v2 : ℝ → ℝ) (hp : -(π / 2) ≤ p) (hq : q ≤ π / 2)
    (h1 : ∀ η ∈ Ioo p q, HasDerivAt v (v1 η) η)
    (h2 : ∀ η ∈ Ioo p q, HasDerivAt v1 (v2 η) η)
    (hw : ∀ η ∈ Ioo p q, v1 η + v η * tan η = 0) :
    ∀ η ∈ Ioo p q, Yc v v2 η = 0 := by
  intro η hη
  have dt := hasDerivAt_tan1 (cos_ne p q hp hq η hη)
  have dW := (h2 η hη).add ((h1 η hη).mul dt)
  have hd0 : HasDerivAt (v1 + v * tan) 0 η := by
    have he : (v1 + v * tan) =ᶠ[𝓝 η] fun _ : ℝ => (0 : ℝ) := by
      filter_upwards [isOpen_Ioo.mem_nhds hη] with y hy
      simpa using hw y hy
    exact (hasDerivAt_const η (0 : ℝ)).congr_of_eventuallyEq he
  have hu := dW.unique hd0
  have hw' := hw η hη
  have : v2 η + v η = 0 := by
    have h1' : v1 η = -(v η * tan η) := by linarith
    rw [h1'] at hu
    nlinarith [hu]
  simp only [Yc, this, mul_zero, neg_zero]

lemma v_cos (p q : ℝ) (v v1 : ℝ → ℝ) (hp : -(π / 2) ≤ p) (hpq : p < q) (hq : q ≤ π / 2)
    (h1 : ∀ η ∈ Ioo p q, HasDerivAt v (v1 η) η)
    (hw : ∀ η ∈ Ioo p q, v1 η + v η * tan η = 0) :
    ∃ h : ℝ, ∀ η ∈ Ioo p q, v η = h * cos η := by
  have hcos := cos_ne p q hp hq
  have hm : (p + q) / 2 ∈ Ioo p q := ⟨by linarith, by linarith⟩
  have hd : ∀ η ∈ Ioo p q, HasDerivAt (fun s => v s / cos s) 0 η := by
    intro η hη
    have d := (h1 η hη).div (Real.hasDerivAt_cos η) (hcos η hη)
    convert d using 1
    have hw' := hw η hη
    rw [Real.tan_eq_sin_div_cos] at hw'
    have hc := hcos η hη
    have h0 : v1 η * cos η + v η * sin η = 0 := by
      have : (v1 η + v η * (sin η / cos η)) * cos η = 0 := by rw [hw']; ring
      field_simp at this
      linarith
    have : v1 η * cos η - v η * -sin η = 0 := by linarith
    rw [this, zero_div]
  have hconst : ∀ η ∈ Ioo p q, v η / cos η = v ((p + q) / 2) / cos ((p + q) / 2) := by
    intro η hη
    exact isOpen_Ioo.is_const_of_deriv_eq_zero isPreconnected_Ioo
      (fun x hx => (hd x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (hd x hx).deriv) hη hm
  refine ⟨v ((p + q) / 2) / cos ((p + q) / 2), fun η hη => ?_⟩
  rw [← hconst η hη]
  field_simp [hcos η hη]

lemma end_right (p q h : ℝ) (v : ℝ → ℝ) (hp : -(π / 2) ≤ p) (hpq : p < q) (hq : q < π / 2)
    (hv : ∀ η ∈ Ioo p q, v η = h * cos η) (ht : Tendsto v (𝓝[<] q) (𝓝 0)) : h = 0 := by
  have h1 : Tendsto (fun η => h * cos η) (𝓝[<] q) (𝓝 (h * cos q)) :=
    ((continuous_const.mul Real.continuous_cos).tendsto q).mono_left nhdsWithin_le_nhds
  have h2 : Tendsto v (𝓝[<] q) (𝓝 (h * cos q)) := by
    refine h1.congr' ?_
    filter_upwards [Ioo_mem_nhdsLT hpq] with y hy
    exact (hv y hy).symm
  have h3 := tendsto_nhds_unique ht h2
  have hc : 0 < cos q := Real.cos_pos_of_mem_Ioo ⟨by linarith, hq⟩
  rcases mul_eq_zero.1 h3.symm with h0 | h0
  · exact h0
  · exact absurd h0 hc.ne'

lemma end_left (p q h : ℝ) (v : ℝ → ℝ) (hp : -(π / 2) < p) (hpq : p < q) (hq : q ≤ π / 2)
    (hv : ∀ η ∈ Ioo p q, v η = h * cos η) (ht : Tendsto v (𝓝[>] p) (𝓝 0)) : h = 0 := by
  have h1 : Tendsto (fun η => h * cos η) (𝓝[>] p) (𝓝 (h * cos p)) :=
    ((continuous_const.mul Real.continuous_cos).tendsto p).mono_left nhdsWithin_le_nhds
  have h2 : Tendsto v (𝓝[>] p) (𝓝 (h * cos p)) := by
    refine h1.congr' ?_
    filter_upwards [Ioo_mem_nhdsGT hpq] with y hy
    exact (hv y hy).symm
  have h3 := tendsto_nhds_unique ht h2
  have hc : 0 < cos p := Real.cos_pos_of_mem_Ioo ⟨hp, by linarith⟩
  rcases mul_eq_zero.1 h3.symm with h0 | h0
  · exact h0
  · exact absurd h0 hc.ne'

lemma ds_rc (h : ℝ) : rc (fun s => h * cos s) (fun s => -(h * sin s)) (fun s => -(h * cos s))
    (fun s => h * sin s) = fun _ => 0 := by
  funext s
  simp only [rc, Yc]
  ring

/-- **Closed-FRW rigidity with the Hardy-improved monotone quantity** (extends `anec-m2-gh-6`).
Closed FRW universe in conformal time `η`, `v = 1/a` with jets `v1, v2, v3` on `(p, q) ⊆ [-π/2, π/2]`
(conformal height `≤ π`), `A = -α ≥ 0`, `c = 2β + 4α`, `w = v' + v tan η`, `s` any real parameter.
Exact identity behind clause (1): `𝔅_s' = N + 2 w² Q_s + 4A (Y - s v w tan η)²`.
(1) If `α ≤ 0`, `Q_s > 0` on `(p, q)`, the classical part obeys the null energy condition (`N ≥ 0`)
and `𝔅_s → 0` at both ends, then `w = 0` and `Y = 0` on `(p, q)`, `v = h cos η` (de Sitter), and if
`q < π/2` (or `-π/2 < p`) and `v → 0` there, then `v = 0`: no such universe.
(2) Non-vacuity: de Sitter `v = h cos η` has `N = 0`, and `𝔅_s = 0` wherever `cos η ≠ 0`.
(3) `s = 0` is the bracket of `anec-m2-gh-6`: `Q_0 = 1 - (c/3) Ξ`, `Ξ = (v' - v tan η)² + 2 v² tan² η + 6 v²`.
(4) Sufficient condition from a bound on `X = v'² + v²` alone: if `d = 6As - 2As² - c > 0`,
`2c - 2As ≤ K`, `(c/3) d + (c/3 + 2As)² ≤ K d` and `K X < 1`, then `Q_s > 0`.
(5) Sufficient condition from bounds on `X` and `σ² = v² (1 + tan² η)` (`s = 1/2`): if `α ≤ 0`,
`c ≥ (9/8) A`, `X ≤ S`, `σ² ≤ S` and `(2c - A/2) S < 1`, then `Q_{1/2} > 0`. -/
theorem closed_rigid2 :
    (∀ (α β s p q : ℝ) (v v1 v2 v3 : ℝ → ℝ), α ≤ 0 →
      -(π / 2) ≤ p → p < q → q ≤ π / 2 →
      (∀ η ∈ Ioo p q, 0 < Qs α β s (v η) (v1 η) (tan η)) →
      (∀ η ∈ Ioo p q, HasDerivAt v (v1 η) η) →
      (∀ η ∈ Ioo p q, HasDerivAt v1 (v2 η) η) →
      (∀ η ∈ Ioo p q, HasDerivAt v2 (v3 η) η) →
      (∀ η ∈ Ioo p q, DifferentiableAt ℝ v3 η) →
      (∀ η ∈ Ioo p q, 0 ≤ Nc α β v v1 v2 v3 η) →
      Tendsto (B2 α β s v v1 v2 v3) (𝓝[>] p) (𝓝 0) →
      Tendsto (B2 α β s v v1 v2 v3) (𝓝[<] q) (𝓝 0) →
      (∀ η ∈ Ioo p q, v1 η + v η * tan η = 0 ∧ Yc v v2 η = 0) ∧
      (∃ h : ℝ, ∀ η ∈ Ioo p q, v η = h * cos η) ∧
      (q < π / 2 → Tendsto v (𝓝[<] q) (𝓝 0) → ∀ η ∈ Ioo p q, v η = 0) ∧
      (-(π / 2) < p → Tendsto v (𝓝[>] p) (𝓝 0) → ∀ η ∈ Ioo p q, v η = 0)) ∧
    (∀ (α β s h η : ℝ),
      Nc α β (fun x => h * cos x) (fun x => -(h * sin x)) (fun x => -(h * cos x))
        (fun x => h * sin x) η = 0 ∧
      (cos η ≠ 0 →
        B2 α β s (fun x => h * cos x) (fun x => -(h * sin x)) (fun x => -(h * cos x))
          (fun x => h * sin x) η = 0)) ∧
    (∀ (α β a b t : ℝ), Qs α β 0 a b t =
      1 - (2 * β + 4 * α) / 3 * ((b - a * t) ^ 2 + 2 * a ^ 2 * t ^ 2 + 6 * a ^ 2)) ∧
    (∀ (α β s K a b t : ℝ),
      0 < -6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α) →
      2 * (2 * β + 4 * α) + 2 * α * s ≤ K →
      (2 * β + 4 * α) / 3 * (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α))
        + ((2 * β + 4 * α) / 3 - 2 * α * s) ^ 2 ≤
        K * (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) →
      K * (b ^ 2 + a ^ 2) < 1 → 0 < Qs α β s a b t) ∧
    (∀ (α β S a b t : ℝ), α ≤ 0 → 9 / 8 * (-α) ≤ 2 * β + 4 * α →
      b ^ 2 + a ^ 2 ≤ S → a ^ 2 * (1 + t ^ 2) ≤ S →
      (2 * (2 * β + 4 * α) + α / 2) * S < 1 → 0 < Qs α β (1 / 2) a b t) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro α β s p q v v1 v2 v3 hα hp hpq hq hc h1 h2 h3 h4 hN hBp hBq
    have hw := w_zero α β s p q v v1 v2 v3 hα hp hq hc h1 h2 h3 h4 hN hBp hBq
    have hY := y_zero p q v v1 v2 hp hq h1 h2 hw
    obtain ⟨h, hh⟩ := v_cos p q v v1 hp hpq hq h1 hw
    refine ⟨fun η hη => ⟨hw η hη, hY η hη⟩, ⟨h, hh⟩, ?_, ?_⟩
    · intro hq' ht η hη
      rw [hh η hη, end_right p q h v hp hpq hq' hh ht, zero_mul]
    · intro hp' ht η hη
      rw [hh η hη, end_left p q h v hp' hpq hq hh ht, zero_mul]
  · intro α β s h η
    refine ⟨?_, ?_⟩
    · simp only [Nc, ds_rc, Yc, deriv_const]
      ring
    · intro hc
      simp only [B2, Bc, ds_rc, Real.tan_eq_sin_div_cos]
      field_simp
      ring
  · intro α β a b t
    simp only [Qs, wj]
    ring
  · intro α β s K a b t hd h1 h2 hK
    have e : Qs α β s a b t * (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) =
        (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) * (1 - (2 * (2 * β + 4 * α) + 2 * α * s) * a ^ 2)
        + ((-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) * (a * t) + ((2 * β + 4 * α) / 3 - 2 * α * s) * b) ^ 2
        - ((2 * β + 4 * α) / 3 * (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α))
            + ((2 * β + 4 * α) / 3 - 2 * α * s) ^ 2) * b ^ 2 := by
      simp only [Qs, wj]
      ring
    have ha : (2 * (2 * β + 4 * α) + 2 * α * s) * a ^ 2 ≤ K * a ^ 2 :=
      mul_le_mul_of_nonneg_right h1 (sq_nonneg a)
    have hb := mul_le_mul_of_nonneg_right h2 (sq_nonneg b)
    have hsq := sq_nonneg ((-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) * (a * t)
      + ((2 * β + 4 * α) / 3 - 2 * α * s) * b)
    have hgap : 0 < (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) * (1 - K * (b ^ 2 + a ^ 2)) :=
      mul_pos hd (by linarith)
    have hda := mul_le_mul_of_nonneg_left ha hd.le
    have hpos : 0 < Qs α β s a b t * (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) := by
      rw [e]; nlinarith
    by_contra hneg
    have hle : Qs α β s a b t ≤ 0 := not_lt.1 hneg
    have := mul_nonpos_of_nonpos_of_nonneg hle hd.le
    linarith
  · intro α β S a b t hα hc hX hσ hS
    have e : Qs α β (1 / 2) a b t =
        (1 - (2 * (2 * β + 4 * α) + α / 2) * S) + (-α / 2) * a ^ 2
        + (4 * (2 * β + 4 * α) / 3 + 3 * α / 2) * (S - a ^ 2 - (a * t) ^ 2)
        + (2 * (2 * β + 4 * α) / 3 - α) * (S - a ^ 2 - b ^ 2)
        + ((2 * β + 4 * α) / 3 - α) * (a * t + b) ^ 2 := by
      simp only [Qs, wj]
      ring
    rw [e]
    have t1 : 0 ≤ (-α / 2) * a ^ 2 := mul_nonneg (by linarith) (sq_nonneg a)
    have t2 : 0 ≤ (4 * (2 * β + 4 * α) / 3 + 3 * α / 2) * (S - a ^ 2 - (a * t) ^ 2) :=
      mul_nonneg (by linarith) (by nlinarith)
    have t3 : 0 ≤ (2 * (2 * β + 4 * α) / 3 - α) * (S - a ^ 2 - b ^ 2) :=
      mul_nonneg (by linarith) (by linarith)
    have t4 : 0 ≤ ((2 * β + 4 * α) / 3 - α) * (a * t + b) ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg _)
    linarith

end ClosedRigid2
