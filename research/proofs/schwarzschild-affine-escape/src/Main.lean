import Mathlib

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
