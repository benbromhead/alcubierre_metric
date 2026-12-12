import Mathlib

open Real Filter Topology

noncomputable section
namespace ClosedComplete

/-! ### Closed FRW universes `g = −dt² + a(t)² dΩ₃²` on `ℝ × S³`
`S³ = {y ∈ ℝ⁴ : |y| = 1}` with the round metric induced from `ℝ⁴`; `t` is cosmic time and `a` is
any differentiable scale factor. Curves are written `l ↦ (t l, y l)` with `y l ∈ S³`. -/

/-- `p` lies on the unit sphere `S³ ⊂ ℝ⁴`. -/
def OnS3 (p : Fin 4 → ℝ) : Prop := ∑ k, p k ^ 2 = 1

/-- `l ↦ (t l, y l)` is an affinely parametrised geodesic of `−dt² + a(t)² dΩ₃²` defined for every
real value of the affine parameter `l` (complete in both directions). Geodesic equations in ambient
form: `ẗ = −a a′(t) |ẏ|²` (from `Γ^t_ij = a a′ h_ij`) and, for the `S³` part,
`ÿ = −2 (a′/a)(t) ṫ ẏ − |ẏ|² y` (the term `−|ẏ|² y` is the normal part of `ÿ` for a curve on the
unit sphere, so the tangential acceleration is `−2 (a′/a) ṫ ẏ`, i.e. `Γ^i_{tj} = (a′/a) δ^i_j`
plus the Levi-Civita connection of the round sphere). -/
def IsCompleteGeodS3 (a : ℝ → ℝ) (t : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) : Prop :=
  ∀ l : ℝ, OnS3 (y l) ∧ DifferentiableAt ℝ t l ∧ (∀ k, DifferentiableAt ℝ (fun s => y s k) l) ∧
    HasDerivAt (deriv t) (-(a (t l) * deriv a (t l) * ∑ k, deriv (fun s => y s k) l ^ 2)) l ∧
    ∀ k, HasDerivAt (fun s => deriv (fun s => y s k) s)
      (-(2 * (deriv a (t l) / a (t l)) * deriv t l * deriv (fun s => y s k) l)
        - (∑ j, deriv (fun s => y s j) l ^ 2) * y l k) l

/-- **Causal geodesic completeness** of `−dt² + a(t)² dΩ₃²` on `ℝ × S³`: through every point
`(t₀, p)` and every non-zero causal tangent vector `(τ₀, v)` (`v` tangent to `S³` at `p`,
`a(t₀)² |v|² ≤ τ₀²`, `τ₀ ≠ 0`; equality = null) there is a geodesic defined on all of `ℝ`. -/
def CausallyComplete (a : ℝ → ℝ) : Prop :=
  ∀ (t₀ τ₀ : ℝ) (p v : Fin 4 → ℝ), OnS3 p → ∑ k, p k * v k = 0 → τ₀ ≠ 0 →
    a t₀ ^ 2 * ∑ k, v k ^ 2 ≤ τ₀ ^ 2 →
    ∃ (t : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ), IsCompleteGeodS3 a t y ∧ t 0 = t₀ ∧ y 0 = p ∧
      deriv t 0 = τ₀ ∧ ∀ k, deriv (fun s => y s k) 0 = v k

/-- `tanh (h t)`, written as in the FEFF2 projects. -/
def Th (h t : ℝ) : ℝ := Real.sinh (h * t) / Real.cosh (h * t)

/-- `q(T) = 50 − 18T² + 4T⁴ − 3T⁶` (the polynomial `qP` of `anec-effective-coupling-counterexample`). -/
def qW (T : ℝ) : ℝ := 50 - 18 * T ^ 2 + 4 * T ^ 4 - 3 * T ^ 6

/-- The scale factor of the FEFF2 witness `a(t) = (125/(3c)) cosh(ct) / q(tanh ct)` (`aW` of
`anec-effective-coupling-counterexample`, with `qP.eval` written out). -/
def aW (c : ℝ) : ℝ → ℝ := fun t => 125 / (3 * c) * Real.cosh (c * t) / qW (Th c t)

/-! ### Proof -/

lemma qW_bounds (T : ℝ) (hT : T ^ 2 ≤ 1) : 29 ≤ qW T ∧ qW T ≤ 50 := by
  unfold qW
  have e4 : T ^ 4 = (T ^ 2) ^ 2 := by ring
  have e6 : T ^ 6 = (T ^ 2) ^ 3 := by ring
  rw [e4, e6]
  have hx0 : 0 ≤ T ^ 2 := sq_nonneg T
  generalize T ^ 2 = x at *
  constructor
  · nlinarith [mul_nonneg hx0 hx0, mul_nonneg (mul_nonneg hx0 hx0) (sub_nonneg.2 hT)]
  · nlinarith [mul_nonneg hx0 hx0, mul_nonneg (mul_nonneg hx0 hx0) hx0,
      mul_nonneg hx0 (sub_nonneg.2 hT)]

lemma Th_sq_le (c t : ℝ) : Th c t ^ 2 ≤ 1 := by
  unfold Th
  have h := Real.cosh_pos (c * t)
  rw [div_pow, div_le_one (by positivity), Real.cosh_sq]
  linarith

lemma aW_ge {c : ℝ} (hc : 0 < c) (t : ℝ) : 5 / (6 * c) ≤ aW c t := by
  have hq := qW_bounds (Th c t) (Th_sq_le c t)
  have hC := Real.one_le_cosh (c * t)
  have h1 : 5 / (6 * c) * Real.cosh (c * t) ≤ aW c t := by
    unfold aW
    rw [show 5 / (6 * c) * Real.cosh (c * t) = 125 / (3 * c) * Real.cosh (c * t) / 50 by
      field_simp; ring]
    exact div_le_div_of_nonneg_left (by positivity) (by linarith) hq.2
  have h0 : 0 < 5 / (6 * c) := by positivity
  nlinarith

lemma aW_diff {c : ℝ} (hc : 0 < c) : Differentiable ℝ (aW c) := by
  have hTh : Differentiable ℝ (Th c) := by
    intro t
    unfold Th
    exact ((Real.differentiable_sinh.comp (differentiable_id.const_mul c)) t).div
      ((Real.differentiable_cosh.comp (differentiable_id.const_mul c)) t)
      (Real.cosh_pos _).ne'
  intro t
  have hq := qW_bounds (Th c t) (Th_sq_le c t)
  unfold aW qW
  apply DifferentiableAt.div
  · exact ((Real.differentiable_cosh.comp (differentiable_id.const_mul c)) t).const_mul _
  · fun_prop
  · unfold qW at hq; linarith

theorem complete_of_ge (a : ℝ → ℝ) (m₀ : ℝ) (ha : Differentiable ℝ a) (hm : 0 < m₀)
    (hge : ∀ t, m₀ ≤ a t) : CausallyComplete a := by
  intro t₀ τ₀ p v hp hpv hτ hcaus
  have hapos : ∀ s, 0 < a s := fun s => lt_of_lt_of_le hm (hge s)
  have hac : Continuous a := ha.continuous
  obtain ⟨σ, hσ, hστ⟩ : ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ σ * |τ₀| = τ₀ := by
    rcases lt_or_gt_of_ne hτ with h | h
    · exact ⟨-1, Or.inr rfl, by rw [abs_of_neg h]; ring⟩
    · exact ⟨1, Or.inl rfl, by rw [abs_of_pos h]; ring⟩
  have hσ2 : σ ^ 2 = 1 := by rcases hσ with h | h <;> rw [h] <;> norm_num
  set S := ∑ k, v k ^ 2 with hS
  have hS0 : 0 ≤ S := Finset.sum_nonneg (fun k _ => sq_nonneg (v k))
  set nv := Real.sqrt S with hnv
  have hnv2 : nv ^ 2 = S := Real.sq_sqrt hS0
  have ha₀ := hapos t₀
  set E := a t₀ ^ 2 * nv with hE
  set κ := τ₀ ^ 2 - a t₀ ^ 2 * S with hκ
  have hκ0 : 0 ≤ κ := by rw [hκ]; linarith
  have hE0 : 0 ≤ E := by positivity
  set Q : ℝ → ℝ := fun s => κ + E ^ 2 / a s ^ 2 with hQ
  have hQpos : ∀ s, 0 < Q s := by
    intro s
    have has := hapos s
    by_cases hS' : S = 0
    · have : κ = τ₀ ^ 2 := by rw [hκ, hS']; ring
      have h1 : 0 < τ₀ ^ 2 := by positivity
      have h2 : 0 ≤ E ^ 2 / a s ^ 2 := by positivity
      simp only [hQ]; linarith
    · have hSp : 0 < S := lt_of_le_of_ne hS0 (Ne.symm hS')
      have hnvp : 0 < nv := Real.sqrt_pos.mpr hSp
      have hEp : 0 < E := by positivity
      have h2 : 0 < E ^ 2 / a s ^ 2 := by positivity
      simp only [hQ]; linarith
  set G : ℝ → ℝ := fun s => Real.sqrt (Q s) with hG
  have hGpos : ∀ s, 0 < G s := fun s => Real.sqrt_pos.mpr (hQpos s)
  have hQc : Continuous Q := continuous_const.add
    (continuous_const.div (hac.pow 2) (fun s => by have := hapos s; positivity))
  have hGc : Continuous G := hQc.sqrt
  set B := κ + E ^ 2 / m₀ ^ 2 with hB
  have hQB : ∀ s, Q s ≤ B := by
    intro s
    have h3 : E ^ 2 / a s ^ 2 ≤ E ^ 2 / m₀ ^ 2 := by
      apply div_le_div_of_nonneg_left (by positivity) (by positivity)
      have := hge s; nlinarith
    simp only [hQ, hB]; linarith
  have hBpos : 0 < B := lt_of_lt_of_le (hQpos t₀) (hQB t₀)
  set c₀ := 1 / Real.sqrt B with hc₀
  have hc₀pos : 0 < c₀ := by positivity
  have hinvG : ∀ s, c₀ ≤ 1 / G s := fun s =>
    one_div_le_one_div_of_le (hGpos s) (Real.sqrt_le_sqrt (hQB s))
  have hic : Continuous (fun s => 1 / G s) :=
    continuous_const.div hGc (fun s => (hGpos s).ne')
  set Ψ : ℝ → ℝ := fun s => ∫ r in t₀..s, 1 / G r with hΨ
  have hΨd : ∀ s, HasDerivAt Ψ (1 / G s) s := fun s =>
    (hic.integral_hasStrictDerivAt t₀ s).hasDerivAt
  have hΨc : Continuous Ψ := continuous_iff_continuousAt.mpr fun s => (hΨd s).continuousAt
  have hΨ0 : Ψ t₀ = 0 := by simp [hΨ]
  have hΨmono : StrictMono Ψ := strictMono_of_deriv_pos fun s => by
    rw [(hΨd s).deriv]; exact one_div_pos.mpr (hGpos s)
  have hlin : Monotone (fun s => Ψ s - c₀ * s) := by
    have hd : ∀ s, HasDerivAt (fun s => Ψ s - c₀ * s) (1 / G s - c₀ * 1) s := fun s =>
      (hΨd s).sub ((hasDerivAt_id' s).const_mul c₀)
    exact monotone_of_deriv_nonneg (fun s => (hd s).differentiableAt)
      (fun s => by rw [(hd s).deriv]; have := hinvG s; linarith)
  have hup : ∀ s, t₀ ≤ s → c₀ * (s - t₀) ≤ Ψ s := fun s hs => by
    have := hlin hs; simp only at this; rw [hΨ0] at this; linarith
  have hdn : ∀ s, s ≤ t₀ → Ψ s ≤ c₀ * (s - t₀) := fun s hs => by
    have := hlin hs; simp only at this; rw [hΨ0] at this; linarith
  have hsurj : Function.Surjective Ψ := by
    intro M
    have e : c₀ * (t₀ + M / c₀ - t₀) = M := by
      rw [add_sub_cancel_left]; field_simp
    rcases le_total 0 M with hM | hM
    · have hb : t₀ ≤ t₀ + M / c₀ := by
        have : 0 ≤ M / c₀ := div_nonneg hM hc₀pos.le
        linarith
      have hMb : M ≤ Ψ (t₀ + M / c₀) := by have := hup _ hb; linarith
      obtain ⟨s, _, hs⟩ := intermediate_value_Icc hb hΨc.continuousOn
        ⟨by rw [hΨ0]; exact hM, hMb⟩
      exact ⟨s, hs⟩
    · have hb : t₀ + M / c₀ ≤ t₀ := by
        have : M / c₀ ≤ 0 := div_nonpos_of_nonpos_of_nonneg hM hc₀pos.le
        linarith
      have hMb : Ψ (t₀ + M / c₀) ≤ M := by have := hdn _ hb; linarith
      obtain ⟨s, _, hs⟩ := intermediate_value_Icc hb hΨc.continuousOn
        ⟨hMb, by rw [hΨ0]; exact hM⟩
      exact ⟨s, hs⟩
  set e := StrictMono.orderIsoOfSurjective Ψ hΨmono hsurj with he
  have hecoe : ∀ z, e z = Ψ z := fun z => by
    rw [he, StrictMono.coe_orderIsoOfSurjective]
  have heΨ : ∀ z, Ψ (e.symm z) = z := fun z => by
    rw [← hecoe]; exact e.apply_symm_apply z
  have he0 : e.symm 0 = t₀ := by
    rw [OrderIso.symm_apply_eq, hecoe, hΨ0]
  have hsymm : ∀ z, HasDerivAt e.symm (G (e.symm z)) z := fun z => by
    have h := HasDerivAt.of_local_left_inverse (f := Ψ) (g := e.symm)
      e.symm.continuous.continuousAt (hΨd (e.symm z)) (one_div_pos.mpr (hGpos _)).ne'
      (Filter.Eventually.of_forall heΨ)
    simpa using h
  set T : ℝ → ℝ := fun l => e.symm (σ * l) with hTdef
  have hT : ∀ l, HasDerivAt T (G (T l) * σ) l := fun l => by
    have h := (hsymm (σ * l)).comp l ((hasDerivAt_id' l).const_mul σ)
    rw [mul_one] at h
    exact h
  have hT0 : T 0 = t₀ := by simp [hTdef, he0]
  -- angle along the great circle
  have hjc : Continuous (fun s => E / (a s ^ 2 * G s)) :=
    continuous_const.div ((hac.pow 2).mul hGc)
      (fun s => by have := hapos s; have := hGpos s; positivity)
  set Θ : ℝ → ℝ := fun s => σ * ∫ r in t₀..s, E / (a r ^ 2 * G r) with hΘ
  have hΘd : ∀ s, HasDerivAt Θ (σ * (E / (a s ^ 2 * G s))) s := fun s =>
    ((hjc.integral_hasStrictDerivAt t₀ s).hasDerivAt).const_mul σ
  set θ : ℝ → ℝ := fun l => Θ (T l) with hθdef
  have hθ : ∀ l, HasDerivAt θ (E / a (T l) ^ 2) l := fun l => by
    have h := (hΘd (T l)).comp l (hT l)
    have h1 := hapos (T l)
    have h2 := (hGpos (T l)).ne'
    have key : σ * (E / (a (T l) ^ 2 * G (T l))) * (G (T l) * σ) = E / a (T l) ^ 2 := by
      rw [show σ * (E / (a (T l) ^ 2 * G (T l))) * (G (T l) * σ)
          = σ ^ 2 * (E / a (T l) ^ 2) by field_simp, hσ2, one_mul]
    rw [key] at h
    exact h
  have hθ0 : θ 0 = 0 := by simp [hθdef, hT0, hΘ]
  have hθE : E = 0 → ∀ l, θ l = 0 := fun h0 l => by simp [hθdef, hΘ, h0]
  set u : Fin 4 → ℝ := fun k => v k / nv with hu
  set y : ℝ → Fin 4 → ℝ := fun l k => Real.cos (θ l) * p k + Real.sin (θ l) * u k with hydef
  set w : ℝ → Fin 4 → ℝ := fun l k => -Real.sin (θ l) * p k + Real.cos (θ l) * u k with hwdef
  have hy : ∀ l k, HasDerivAt (fun s => y s k) (E / a (T l) ^ 2 * w l k) l := fun l k => by
    have h := ((hθ l).cos.mul_const (p k)).add ((hθ l).sin.mul_const (u k))
    convert h using 1
    simp only [hwdef]; ring
  have hdy : ∀ k, deriv (fun s => y s k) = fun l => E / a (T l) ^ 2 * w l k := fun k =>
    funext fun l => (hy l k).deriv
  have hdT : deriv T = fun l => G (T l) * σ := funext fun l => (hT l).deriv
  have hp' : ∑ k, p k ^ 2 = 1 := hp
  -- sphere identities
  have hcase : (∑ k, u k ^ 2 = 1 ∧ ∑ k, p k * u k = 0) ∨ E = 0 := by
    by_cases hS' : S = 0
    · right; rw [hE, hnv, hS', Real.sqrt_zero]; ring
    · left
      have hSp : 0 < S := lt_of_le_of_ne hS0 (Ne.symm hS')
      have hnvp : 0 < nv := Real.sqrt_pos.mpr hSp
      constructor
      · have : ∑ k, u k ^ 2 = S / nv ^ 2 := by
          simp only [hu, hS, div_pow, Finset.sum_div]
        rw [this, hnv2, div_self hS']
      · have : ∑ k, p k * u k = (∑ k, p k * v k) / nv := by
          simp only [hu, Finset.sum_div, mul_div_assoc]
        rw [this, hpv, zero_div]
  have hsum : ∀ l, ∑ k, (E / a (T l) ^ 2 * w l k) ^ 2 = (E / a (T l) ^ 2) ^ 2 := fun l => by
    have hx : ∑ k, (E / a (T l) ^ 2 * w l k) ^ 2 = (E / a (T l) ^ 2) ^ 2 *
        (Real.sin (θ l) ^ 2 * ∑ k, p k ^ 2 - 2 * Real.sin (θ l) * Real.cos (θ l) * ∑ k, p k * u k
          + Real.cos (θ l) ^ 2 * ∑ k, u k ^ 2) := by
      simp only [hwdef, Fin.sum_univ_four]; ring
    rcases hcase with ⟨h1, h2⟩ | h0
    · rw [hx, hp', h1, h2, mul_zero, sub_zero, mul_one, mul_one, Real.sin_sq_add_cos_sq, mul_one]
    · simp [h0]
  have hsph : ∀ l, OnS3 (y l) := fun l => by
    unfold OnS3
    have hx : ∑ k, y l k ^ 2 = Real.cos (θ l) ^ 2 * ∑ k, p k ^ 2
        + 2 * Real.sin (θ l) * Real.cos (θ l) * ∑ k, p k * u k
          + Real.sin (θ l) ^ 2 * ∑ k, u k ^ 2 := by
      simp only [hydef, Fin.sum_univ_four]; ring
    rcases hcase with ⟨h1, h2⟩ | h0
    · rw [hx, hp', h1, h2, mul_zero, add_zero, mul_one, mul_one, Real.cos_sq_add_sin_sq]
    · rw [hx, hθE h0 l, hp']; simp
  refine ⟨T, y, fun l => ⟨hsph l, (hT l).differentiableAt, fun k => (hy l k).differentiableAt,
    ?_, fun k => ?_⟩, hT0, ?_, ?_, fun k => ?_⟩
  · -- time component
    rw [hdT]
    simp only [hdy, hsum]
    have hA := (ha (T l)).hasDerivAt.comp l (hT l)
    have h1 := hapos (T l)
    have hQd : HasDerivAt (fun l => Q (T l))
        (0 + (0 * a (T l) ^ 2 - E ^ 2 * (↑2 * a (T l) ^ (2 - 1) * (deriv a (T l) * (G (T l) * σ))))
          / (a (T l) ^ 2) ^ 2) l :=
      (hasDerivAt_const l κ).add ((hasDerivAt_const l (E ^ 2)).div (hA.pow 2)
        (by positivity))
    have hGd := (hQd.sqrt (hQpos (T l)).ne').mul_const σ
    convert hGd using 1
    have h2 : Real.sqrt (Q (T l)) ≠ 0 := (hGpos (T l)).ne'
    have h3 : G (T l) = Real.sqrt (Q (T l)) := rfl
    rw [h3]
    rcases hσ with rfl | rfl <;> field_simp <;> ring
  · -- sphere components
    simp only [hdy, hdT, hsum]
    have hA := (ha (T l)).hasDerivAt.comp l (hT l)
    have h1 := hapos (T l)
    have hD : HasDerivAt (fun l => E / a (T l) ^ 2)
        ((0 * a (T l) ^ 2 - E * (↑2 * a (T l) ^ (2 - 1) * (deriv a (T l) * (G (T l) * σ))))
          / (a (T l) ^ 2) ^ 2) l :=
      (hasDerivAt_const l E).div (hA.pow 2) (by positivity)
    have hw : HasDerivAt (fun l => w l k)
        (-(Real.cos (θ l) * (E / a (T l) ^ 2)) * p k + -Real.sin (θ l) * (E / a (T l) ^ 2) * u k) l :=
      ((hθ l).sin.neg.mul_const (p k)).add ((hθ l).cos.mul_const (u k))
    convert hD.mul hw using 1
    simp only [hydef]
    field_simp
    ring
  · funext k; simp [hydef, hθ0]
  · rw [hdT]; simp only
    rw [hT0]
    have : Q t₀ = τ₀ ^ 2 := by
      simp only [hQ, hκ, hE, mul_pow, hnv2]
      field_simp; ring
    simp only [hG, this, Real.sqrt_sq_eq_abs]
    linarith [hστ]
  · rw [hdy]; simp only [hwdef, hθ0, hT0, Real.sin_zero, Real.cos_zero]
    by_cases hS' : S = 0
    · have hvk : v k = 0 := by
        have : v k ^ 2 ≤ S := Finset.single_le_sum (f := fun k => v k ^ 2)
          (fun j _ => sq_nonneg (v j)) (Finset.mem_univ k)
        nlinarith [sq_nonneg (v k)]
      simp [hE, hnv, hS', hvk]
    · have hnvp : 0 < nv := Real.sqrt_pos.mpr (lt_of_le_of_ne hS0 (Ne.symm hS'))
      simp only [hE, hu]
      rw [neg_zero, zero_mul, zero_add, one_mul]
      have h1 := ha₀.ne'
      have h2 := hnvp.ne'
      field_simp

/-- **Closed universes with a scale factor bounded away from zero are causally geodesically
complete; in particular the FEFF2 universe is.**
(1) For every differentiable `a` with `a ≥ m₀ > 0` on `ℝ`, the closed FRW universe
`−dt² + a(t)² dΩ₃²` on `ℝ × S³` is causally (null and timelike) geodesically complete.
(2) The FEFF2 scale factor `aW c` (`c > 0`) is differentiable and `aW c t ≥ 5/(6c)` for all `t`.
(3) Hence the FEFF2 universe `−dt² + (aW c)(t)² dΩ₃²` is causally geodesically complete. -/
theorem closed_complete :
    (∀ (a : ℝ → ℝ) (m₀ : ℝ), Differentiable ℝ a → 0 < m₀ → (∀ t, m₀ ≤ a t) →
      CausallyComplete a) ∧
    (∀ c : ℝ, 0 < c → Differentiable ℝ (aW c) ∧ ∀ t, 5 / (6 * c) ≤ aW c t) ∧
    (∀ c : ℝ, 0 < c → CausallyComplete (aW c)) :=
  ⟨complete_of_ge, fun c hc => ⟨aW_diff hc, aW_ge hc⟩,
    fun c hc => complete_of_ge (aW c) (5 / (6 * c)) (aW_diff hc) (by positivity) (aW_ge hc)⟩

end ClosedComplete
