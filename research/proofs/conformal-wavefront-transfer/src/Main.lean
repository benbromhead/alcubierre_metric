import Mathlib

open Real
open scoped ContDiff

noncomputable section
namespace ConformalTransfer

/-! Coordinate calculus on the chart `ℝ⁴`, definitions copied verbatim from the locked Challenge of
`frw-cosh-tensor-counterexample` (`Pt`, `Metric`, `pd`, `Gam`, `vel`). -/

/-- Points of the coordinate chart. -/
abbrev Pt := Fin 4 → ℝ

/-- A metric field in the chart: the matrix `g_ab(x)`. -/
abbrev Metric := Pt → Matrix (Fin 4) (Fin 4) ℝ

/-- Coordinate partial derivative `∂_μ f` at `x`. -/
def pd (μ : Fin 4) (f : Pt → ℝ) (x : Pt) : ℝ :=
  deriv (fun s => f (Function.update x μ s)) (x μ)

/-- Christoffel symbols `Γ^i_{jk} = ½ g^{il} (∂_j g_{lk} + ∂_k g_{lj} - ∂_l g_{jk})`. -/
def Gam (g : Metric) (x : Pt) (i j k : Fin 4) : ℝ :=
  ∑ l, (g x)⁻¹ i l *
    (pd j (fun y => g y l k) x + pd k (fun y => g y l j) x - pd l (fun y => g y j k) x) / 2

/-- Velocity components `dΓ^i/dl` of a curve `Γ` in the chart. -/
def vel (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ := fun i => deriv (fun s => Γ s i) l

/-- The conformally rescaled metric `Ω² g`. -/
def conf (Ω : Pt → ℝ) (g : Metric) : Metric := fun x => Ω x ^ 2 • g x

/-- `Γ` satisfies the affinely parametrised geodesic equation of `g` at parameter value `l`:
`d²Γ^i/dl² + Γ^i_{bc} (dΓ^b/dl) (dΓ^c/dl) = 0`. -/
def GeodAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  ∀ i : Fin 4, DifferentiableAt ℝ (fun s => Γ s i) l ∧
    HasDerivAt (fun s => vel Γ s i)
      (-(∑ b, ∑ c, Gam g (Γ l) i b c * vel Γ l b * vel Γ l c)) l

/-- The tangent of `Γ` at `l` is a non-zero null vector of `g`. -/
def NullAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  vel Γ l ≠ 0 ∧ ∑ i, ∑ j, g (Γ l) i j * vel Γ l i * vel Γ l j = 0

/-- The cotangent covector `g_ab dΓ^b/dl` of `Γ` at `l`. -/
def covel (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ :=
  fun i => ∑ j, g (Γ l) i j * vel Γ l j


lemma pd_hasDerivAt {f : Pt → ℝ} {x : Pt} (μ : Fin 4) (hf : DifferentiableAt ℝ f x) :
    HasDerivAt (fun s => f (Function.update x μ s)) (pd μ f x) (x μ) := by
  have h1 : HasDerivAt (Function.update x μ) (Pi.single μ (1 : ℝ)) (x μ) := hasDerivAt_update x μ (x μ)
  have h2 : DifferentiableAt ℝ f (Function.update x μ (x μ)) := by
    rw [Function.update_eq_self]; exact hf
  have h3 := h2.hasFDerivAt.comp_hasDerivAt (x μ) h1
  rw [Function.update_eq_self] at h3
  have h4 : HasDerivAt (fun s => f (Function.update x μ s)) (fderiv ℝ f x (Pi.single μ 1)) (x μ) := h3
  unfold pd; rw [h4.deriv]; exact h4

lemma pd_eq_fderiv {f : Pt → ℝ} {x : Pt} (μ : Fin 4) (hf : DifferentiableAt ℝ f x) :
    pd μ f x = fderiv ℝ f x (Pi.single μ 1) := by
  have h1 : HasDerivAt (Function.update x μ) (Pi.single μ (1 : ℝ)) (x μ) := hasDerivAt_update x μ (x μ)
  have h2 : DifferentiableAt ℝ f (Function.update x μ (x μ)) := by
    rw [Function.update_eq_self]; exact hf
  have h3 := h2.hasFDerivAt.comp_hasDerivAt (x μ) h1
  rw [Function.update_eq_self] at h3
  have h4 : HasDerivAt (fun s => f (Function.update x μ s)) (fderiv ℝ f x (Pi.single μ 1)) (x μ) := h3
  unfold pd; exact h4.deriv

lemma fderiv_apply_sum {f : Pt → ℝ} {x : Pt} (hf : DifferentiableAt ℝ f x) (v : Pt) :
    fderiv ℝ f x v = ∑ μ, v μ * pd μ f x := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  rw [map_sum]
  refine Finset.sum_congr rfl (fun μ _ => ?_)
  rw [pd_eq_fderiv μ hf,
    show (Pi.single μ (v μ) : Pt) = v μ • (Pi.single μ (1 : ℝ) : Pt) by
      ext j; simp [Pi.single_apply], map_smul, smul_eq_mul]

theorem clause1 : ∀ (g : Metric) (Ω : Pt → ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      ∀ (x : Pt) (i j k : Fin 4),
        Gam (conf Ω g) x i j k = Gam g x i j k +
          ((if i = k then pd j Ω x else 0) + (if i = j then pd k Ω x else 0)
            - g x j k * ∑ l, (g x)⁻¹ i l * pd l Ω x) / Ω x := by
  intro g Ω hg hdet hΩ hpos x i j k
  have hgd : ∀ l k, DifferentiableAt ℝ (fun y => g y l k) x :=
    fun l k => (hg l k).differentiable one_ne_zero x
  have hΩd : DifferentiableAt ℝ Ω x := hΩ.differentiable one_ne_zero x
  have hO : Ω x ≠ 0 := (hpos x).ne'
  have hpd : ∀ μ l k, pd μ (fun y => conf Ω g y l k) x =
      2 * Ω x * pd μ Ω x * g x l k + Ω x ^ 2 * pd μ (fun y => g y l k) x := by
    intro μ l k
    have h' : HasDerivAt (fun s => (fun y => conf Ω g y l k) (Function.update x μ s))
        (2 * Ω x * pd μ Ω x * g x l k + Ω x ^ 2 * pd μ (fun y => g y l k) x) (x μ) := by
      have := ((pd_hasDerivAt μ hΩd).pow 2).mul (pd_hasDerivAt μ (hgd l k))
      convert this using 1
      · funext s; simp [conf]
      · simp only [Function.update_eq_self, Pi.pow_apply]; push_cast; ring
    exact h'.deriv
  have hunit : IsUnit (g x).det := isUnit_iff_ne_zero.mpr (hdet x)
  have hinv : (conf Ω g x)⁻¹ = (Ω x ^ 2)⁻¹ • (g x)⁻¹ := by
    apply Matrix.inv_eq_left_inv
    simp only [conf, Matrix.smul_mul, Matrix.mul_smul, smul_smul, Matrix.nonsing_inv_mul _ hunit]
    rw [mul_inv_cancel₀ (pow_ne_zero 2 hO), one_smul]
  have hQM : ∀ i k, ∑ l, (g x)⁻¹ i l * g x l k = if i = k then 1 else 0 := by
    intro i k
    rw [← Matrix.mul_apply, Matrix.nonsing_inv_mul _ hunit, Matrix.one_apply]
  have hk : (if i = k then pd j Ω x else 0) = pd j Ω x * ∑ l, (g x)⁻¹ i l * g x l k := by
    rw [hQM]; split_ifs <;> simp
  have hj : (if i = j then pd k Ω x else 0) = pd k Ω x * ∑ l, (g x)⁻¹ i l * g x l j := by
    rw [hQM]; split_ifs <;> simp
  rw [hk, hj]
  unfold Gam
  rw [hinv]
  simp only [Matrix.smul_apply, smul_eq_mul, hpd]
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib, Finset.sum_div, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun l _ => ?_)
  field_simp
  ring


theorem clause2 : ∀ (g : Metric) (Ω : Pt → ℝ) (γ : ℝ → Pt) (φ : ℝ → ℝ) (I J : Set ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      IsOpen I → IsOpen J → Set.MapsTo φ I J →
      (∀ l ∈ J, GeodAt g γ l ∧ NullAt g γ l) →
      (∀ s ∈ I, HasDerivAt φ (1 / Ω (γ (φ s)) ^ 2) s) →
      ∀ s ∈ I, GeodAt (conf Ω g) (γ ∘ φ) s ∧ NullAt (conf Ω g) (γ ∘ φ) s ∧
        covel (conf Ω g) (γ ∘ φ) s = covel g γ (φ s) := by
  intro g Ω γ φ I J hg hdet hΩ hpos hI hJ hmaps hγ hφ s hs
  have hΩd : ∀ x, DifferentiableAt ℝ Ω x := fun x => hΩ.differentiable one_ne_zero x
  have hl : φ s ∈ J := hmaps hs
  have hvel : ∀ s' ∈ I, vel (γ ∘ φ) s' = fun i => vel γ (φ s') i * (1 / Ω (γ (φ s')) ^ 2) := by
    intro s' hs'
    funext i
    have h1 := (((hγ (φ s') (hmaps hs')).1 i).1).hasDerivAt
    have h2 := h1.comp s' (hφ s' hs')
    exact h2.deriv
  have hvs := hvel s hs
  have hγl := hγ (φ s) hl
  have hO : Ω (γ (φ s)) ≠ 0 := (hpos _).ne'
  refine ⟨fun i => ⟨?_, ?_⟩, ?_, ?_⟩
  · exact (((hγl.1 i).1).hasDerivAt.comp s (hφ s hs)).differentiableAt
  · have hvd : HasDerivAt (fun s' => vel γ (φ s') i)
        (-(∑ b, ∑ c, Gam g (γ (φ s)) i b c * vel γ (φ s) b * vel γ (φ s) c) *
          (1 / Ω (γ (φ s)) ^ 2)) s :=
      (hγl.1 i).2.comp s (hφ s hs)
    have hγpi : HasDerivAt γ (vel γ (φ s)) (φ s) :=
      hasDerivAt_pi.2 (fun j => ((hγl.1 j).1).hasDerivAt)
    have hΩγ : HasDerivAt (fun s' => Ω (γ (φ s')))
        (fderiv ℝ Ω (γ (φ s)) (vel γ (φ s)) * (1 / Ω (γ (φ s)) ^ 2)) s :=
      ((hΩd _).hasFDerivAt.comp_hasDerivAt (φ s) hγpi).comp s (hφ s hs)
    have hw := (hasDerivAt_const s (1:ℝ)).div (hΩγ.pow 2) (pow_ne_zero 2 hO)
    have hprod := hvd.mul hw
    have hev : (fun s' => vel (γ ∘ φ) s' i) =ᶠ[nhds s]
        (fun s' => vel γ (φ s') i * (1 / Ω (γ (φ s')) ^ 2)) := by
      filter_upwards [hI.mem_nhds hs] with s' hs'
      rw [hvel s' hs']
    have hprod' : HasDerivAt (fun s' => vel γ (φ s') i * (1 / Ω (γ (φ s')) ^ 2)) _ s := hprod
    refine (hprod'.congr_of_eventuallyEq hev).congr_deriv ?_
    rw [hvs, fderiv_apply_sum (hΩd _)]
    simp only [Function.comp_apply, clause1 g Ω hg hdet hΩ hpos]
    have hn := hγl.2.2
    linear_combination (norm := skip)
      (-(∑ l, (g (γ (φ s)))⁻¹ i l * pd l Ω (γ (φ s))) / Ω (γ (φ s)) ^ 5) * hn
    fin_cases i <;> simp only [Fin.sum_univ_four] <;> simp <;> field_simp <;> ring
  · unfold NullAt
    rw [hvs]
    refine ⟨fun h => hγl.2.1 ?_, ?_⟩
    · funext j
      have := congrFun h j
      simp only [Pi.zero_apply, mul_eq_zero, one_div, inv_eq_zero, pow_eq_zero_iff, ne_eq,
        OfNat.ofNat_ne_zero, not_false_eq_true] at this
      rcases this with h' | h'
      · simpa using h'
      · exact absurd h' hO
    · have hn := hγl.2.2
      simp only [conf, Function.comp_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_four] at hn ⊢
      linear_combination (Ω (γ (φ s)) ^ 2 * (1 / Ω (γ (φ s)) ^ 2) * (1 / Ω (γ (φ s)) ^ 2)) * hn
  · funext i
    simp only [covel, conf, Function.comp_apply, Matrix.smul_apply, smul_eq_mul, hvs]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    field_simp

theorem clause3 : ∀ (a A ρ₁ p₁ ρ₂ p₂ : ℝ → ℝ),
      (∀ t, 0 < a t) → Differentiable ℝ a → Differentiable ℝ ρ₁ → Differentiable ℝ ρ₂ →
      (∀ t, deriv ρ₁ t + 3 * (deriv a t / a t) * (ρ₁ t + p₁ t) = 0) →
      (∀ t, deriv ρ₂ t + 3 * (deriv a t / a t) * (ρ₂ t + p₂ t) = 0) →
      (∀ t, -ρ₁ t + 3 * p₁ t = A t) → (∀ t, -ρ₂ t + 3 * p₂ t = A t) →
      ∃ C : ℝ, ∀ t, ρ₁ t - ρ₂ t = C / a t ^ 4 ∧ p₁ t - p₂ t = C / (3 * a t ^ 4) := by
  intro a A ρ₁ p₁ ρ₂ p₂ ha hda hd1 hd2 hc1 hc2 ht1 ht2
  set E : ℝ → ℝ := fun t => a t ^ 4 * (ρ₁ t - ρ₂ t) with hE
  have hEd : ∀ t, HasDerivAt E 0 t := by
    intro t
    have h1 : HasDerivAt E (4 * a t ^ 3 * deriv a t * (ρ₁ t - ρ₂ t) + a t ^ 4 * (deriv ρ₁ t - deriv ρ₂ t)) t := by
      have ha' := (hda t).hasDerivAt
      have hr := ((hd1 t).hasDerivAt).sub ((hd2 t).hasDerivAt)
      have := (ha'.pow 4).mul hr
      convert this using 1
      try (push_cast; ring)
    convert h1 using 1
    have e1 := hc1 t; have e2 := hc2 t; have f1 := ht1 t; have f2 := ht2 t
    have hat := (ha t).ne'
    have hp : p₁ t - p₂ t = (ρ₁ t - ρ₂ t) / 3 := by linarith
    have hdiff : deriv ρ₁ t - deriv ρ₂ t = -4 * (deriv a t / a t) * (ρ₁ t - ρ₂ t) := by
      have : deriv ρ₁ t - deriv ρ₂ t = -3 * (deriv a t / a t) * ((ρ₁ t - ρ₂ t) + (p₁ t - p₂ t)) := by
        linarith
      rw [this, hp]; ring
    rw [hdiff]; field_simp; ring
  have hEdiff : Differentiable ℝ E := fun t => (hEd t).differentiableAt
  have hconst : ∀ t, E t = E 0 := fun t =>
    is_const_of_deriv_eq_zero hEdiff (fun s => (hEd s).deriv) t 0
  refine ⟨E 0, fun t => ?_⟩
  have hat := (ha t).ne'
  have hp : p₁ t - p₂ t = (ρ₁ t - ρ₂ t) / 3 := by have f1 := ht1 t; have f2 := ht2 t; linarith
  have key : ρ₁ t - ρ₂ t = E 0 / a t ^ 4 := by
    rw [← hconst t]; simp only [hE]; field_simp
  refine ⟨key, ?_⟩
  rw [hp, key]; field_simp

theorem clause4 : ∀ F : (ℝ → ℝ) → ℝ → ℝ,
      (∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t s, F a t = F a s) →
      (∀ a b : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ContDiff ℝ ∞ b → (∀ t, 0 < b t) →
        ∀ t, a =ᶠ[nhds t] b → F a t = F b t) →
      ∀ r : ℝ → ℝ, ContDiff ℝ ∞ r → (∀ t, 0 < r t) → (∀ t, F r t = 0) →
      ∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t, F a t = 0 := by
  intro F hconst hloc r hr hrpos hr0 a ha hapos t
  set χ : ℝ → ℝ := fun s => 1 - Real.smoothTransition (s - t - 1) with hχ
  have hχs : ContDiff ℝ ∞ χ := by
    have : ContDiff ℝ ∞ (fun s : ℝ => Real.smoothTransition (s - t - 1)) :=
      Real.smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).sub contDiff_const)
    exact contDiff_const.sub this
  set b : ℝ → ℝ := fun s => χ s * a s + (1 - χ s) * r s with hb
  have hbs : ContDiff ℝ ∞ b := (hχs.mul ha).add ((contDiff_const.sub hχs).mul hr)
  have hbpos : ∀ s, 0 < b s := by
    intro s
    have h0 := Real.smoothTransition.nonneg (s - t - 1)
    have h1 := Real.smoothTransition.le_one (s - t - 1)
    have := hapos s; have := hrpos s
    simp only [hb, hχ]
    rcases le_total (a s) (r s) with h | h <;> nlinarith
  have hab : a =ᶠ[nhds t] b := by
    have : Set.Iio (t + 1) ∈ nhds t := Iio_mem_nhds (by linarith)
    filter_upwards [this] with s hs
    have : Real.smoothTransition (s - t - 1) = 0 :=
      Real.smoothTransition.zero_of_nonpos (by simp at hs; linarith)
    simp [hb, hχ, this]
  have hbr : b =ᶠ[nhds (t + 3)] r := by
    have : Set.Ioi (t + 2) ∈ nhds (t + 3) := Ioi_mem_nhds (by linarith)
    filter_upwards [this] with s hs
    have : Real.smoothTransition (s - t - 1) = 1 :=
      Real.smoothTransition.one_of_one_le (by simp at hs; linarith)
    simp [hb, hχ, this]
  rw [hloc a b ha hapos hbs hbpos t hab, hconst b hbs hbpos t (t + 3),
    hloc b r hbs hbpos hr hrpos (t + 3) hbr, hr0]

/-- **Kernels of the conformal transfer of the Hadamard condition and of the identification of the
conformal-vacuum stress tensor.**

(1) Christoffel symbols of `Ω² g`: for a `C¹` metric field with invertible matrix at every point (no
symmetry or signature assumed) and a `C¹` positive `Ω`,
`Γ̂^i_{jk} = Γ^i_{jk} + (δ^i_k ∂_jΩ + δ^i_j ∂_kΩ - g_{jk} g^{il} ∂_lΩ) / Ω`.

(2) Conformal invariance of null bicharacteristic strips: if `γ` is an affinely parametrised null
geodesic of `g` on an open parameter set `J`, and `φ` maps an open set `I` into `J` with
`φ' = Ω⁻²∘γ∘φ` on `I`, then on `I` the curve `γ ∘ φ` is an affinely parametrised null geodesic of
`Ω² g`, and its cotangent covector `ĝ_ab d(γ∘φ)^b/ds` at `s` equals the cotangent covector
`g_ab dγ^b/dl` of `γ` at `l = φ s`.

(3) Friedmann–Robertson–Walker uniqueness: two pairs `(ρ₁, p₁)`, `(ρ₂, p₂)` obeying the same
continuity equation `ρ' + 3 (a'/a) (ρ + p) = 0` and having the same trace `-ρ + 3p = A` differ by
radiation: `ρ₁ - ρ₂ = C / a⁴`, `p₁ - p₂ = C / (3 a⁴)` for one constant `C`.

(4) Locality rigidity: a functional `F` of smooth positive scale factors that is constant in time for
every scale factor, depends at time `t` only on the germ of the scale factor at `t`, and vanishes
identically on one reference scale factor `r`, vanishes identically on every scale factor. -/
theorem conformal_wavefront_transfer :
    (∀ (g : Metric) (Ω : Pt → ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      ∀ (x : Pt) (i j k : Fin 4),
        Gam (conf Ω g) x i j k = Gam g x i j k +
          ((if i = k then pd j Ω x else 0) + (if i = j then pd k Ω x else 0)
            - g x j k * ∑ l, (g x)⁻¹ i l * pd l Ω x) / Ω x) ∧
    (∀ (g : Metric) (Ω : Pt → ℝ) (γ : ℝ → Pt) (φ : ℝ → ℝ) (I J : Set ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      IsOpen I → IsOpen J → Set.MapsTo φ I J →
      (∀ l ∈ J, GeodAt g γ l ∧ NullAt g γ l) →
      (∀ s ∈ I, HasDerivAt φ (1 / Ω (γ (φ s)) ^ 2) s) →
      ∀ s ∈ I, GeodAt (conf Ω g) (γ ∘ φ) s ∧ NullAt (conf Ω g) (γ ∘ φ) s ∧
        covel (conf Ω g) (γ ∘ φ) s = covel g γ (φ s)) ∧
    (∀ (a A ρ₁ p₁ ρ₂ p₂ : ℝ → ℝ),
      (∀ t, 0 < a t) → Differentiable ℝ a → Differentiable ℝ ρ₁ → Differentiable ℝ ρ₂ →
      (∀ t, deriv ρ₁ t + 3 * (deriv a t / a t) * (ρ₁ t + p₁ t) = 0) →
      (∀ t, deriv ρ₂ t + 3 * (deriv a t / a t) * (ρ₂ t + p₂ t) = 0) →
      (∀ t, -ρ₁ t + 3 * p₁ t = A t) → (∀ t, -ρ₂ t + 3 * p₂ t = A t) →
      ∃ C : ℝ, ∀ t, ρ₁ t - ρ₂ t = C / a t ^ 4 ∧ p₁ t - p₂ t = C / (3 * a t ^ 4)) ∧
    (∀ F : (ℝ → ℝ) → ℝ → ℝ,
      (∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t s, F a t = F a s) →
      (∀ a b : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ContDiff ℝ ∞ b → (∀ t, 0 < b t) →
        ∀ t, a =ᶠ[nhds t] b → F a t = F b t) →
      ∀ r : ℝ → ℝ, ContDiff ℝ ∞ r → (∀ t, 0 < r t) → (∀ t, F r t = 0) →
      ∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t, F a t = 0) := by
  exact ⟨clause1, clause2, clause3, clause4⟩

end ConformalTransfer
