import Mathlib

open Real MeasureTheory

noncomputable section
namespace SmallCurvaturePlane


/-- If `w' ≤ -c a w²` on the whole line (`c > 0`, `a > 0` continuous) and the primitive of `a`
takes every real value, then `w ≡ 0`. -/
theorem riccati_weight {w w' a : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hw : ∀ t, HasDerivAt w (w' t) t) (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hineq : ∀ t, w' t ≤ -c * a t * w t ^ 2)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, w t = 0 := by
  set A : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, a s with hA
  have hAd : ∀ t, HasDerivAt A (a t) t := fun t => (ha.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hAmono : StrictMono A :=
    strictMono_of_deriv_pos (fun t => by rw [(hAd t).deriv]; exact hapos t)
  have hwanti : Antitone w := antitone_of_deriv_nonpos (fun t => (hw t).differentiableAt)
    (fun t => by
      rw [(hw t).deriv]
      have h1 := hineq t
      have h2 : 0 ≤ c * a t * w t ^ 2 := mul_nonneg (mul_nonneg hc.le (hapos t).le) (sq_nonneg _)
      linarith)
  have hψd : ∀ t, w t ≠ 0 → HasDerivAt (fun t => (w t)⁻¹ - c * A t)
      (-w' t / w t ^ 2 - c * a t) t := fun t ht => ((hw t).inv ht).sub ((hAd t).const_mul c)
  have hψnn : ∀ t, w t ≠ 0 → 0 ≤ -w' t / w t ^ 2 - c * a t := fun t ht => by
    have hw2 : 0 < w t ^ 2 := by positivity
    have h1 := hineq t
    rw [sub_nonneg, le_div_iff₀ hw2]
    linarith
  intro t0
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · have hlt : ∀ t, t0 ≤ t → w t < 0 := fun t ht => lt_of_le_of_lt (hwanti ht) hneg
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Ici t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici t0)
      · intro t ht
        exact (hψd t (hlt t ht).ne).continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        exact (hψd t (hlt t ht.le).ne).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hψd t (hlt t ht.le).ne).deriv]
        exact hψnn t (hlt t ht.le).ne
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c + 1)
    have hinv0 : (w t0)⁻¹ < 0 := inv_lt_zero.mpr hneg
    have hA1 : A t0 < A t1 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      have h3 : (w t0)⁻¹ / c < 0 := div_neg_of_neg_of_pos hinv0 hc
      linarith
    have h01 : t0 ≤ t1 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h01) h01
    simp only at hm
    have hinv1 : (w t1)⁻¹ < 0 := inv_lt_zero.mpr (hlt t1 h01)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ + c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      rw [this]; field_simp
    linarith
  · have hgt : ∀ t, t ≤ t0 → 0 < w t := fun t ht => lt_of_lt_of_le hpos (hwanti ht)
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Iic t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic t0)
      · intro t ht
        exact (hψd t (hgt t ht).ne').continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        exact (hψd t (hgt t ht.le).ne').differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hψd t (hgt t ht.le).ne').deriv]
        exact hψnn t (hgt t ht.le).ne'
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c - 1)
    have hinv0 : 0 < (w t0)⁻¹ := inv_pos.mpr hpos
    have hA1 : A t1 < A t0 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      have h3 : 0 < (w t0)⁻¹ / c := div_pos hinv0 hc
      linarith
    have h10 : t1 ≤ t0 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Iic.mpr h10) (Set.mem_Iic.mpr le_rfl) h10
    simp only at hm
    have hinv1 : 0 < (w t1)⁻¹ := inv_pos.mpr (hgt t1 h10)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ - c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      rw [this]; field_simp
    linarith

/-- Compensator kernel (clause (1)). -/
theorem comp_kernel (β : ℝ) (a θ f f1 τ κ T A B : ℝ → ℝ)
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hθ : ∀ t, HasDerivAt θ (a t * (-(θ t) ^ 2 - κ t / 2)) t)
    (hf : ∀ t, HasDerivAt f (a t * f1 t) t)
    (hf1 : ∀ t, HasDerivAt f1 (a t * ((f t - 2 * β * τ t) * κ t - T t)) t)
    (hG : ∀ t, HasDerivAt (fun t => θ t * B t) (a t * (-(κ t) * τ t / 2 - θ t ^ 2 * A t)) t)
    (hT : ∀ t, 0 ≤ T t) (hfpos : ∀ t, 0 < f t)
    (hA : ∀ t, 4 * β * A t ≤ f t) (hB : ∀ t, |4 * β * B t| ≤ f t)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ u in (0:ℝ)..t, a u) = M) :
    ∀ t, θ t = 0 ∧ f1 t = 0 ∧ T t = 0 ∧ κ t = 0 := by
  set W : ℝ → ℝ := fun t => f1 t + 2 * θ t * f t - 4 * β * (θ t * B t) with hWdef
  set Z : ℝ → ℝ := fun t => W t / f t with hZdef
  set E : ℝ → ℝ := fun t => -(T t / f t) - (f1 t / f t) ^ 2 - 2 * θ t ^ 2
      + 4 * β * A t / f t * θ t ^ 2 + 4 * β * B t / f t * (f1 t / f t) * θ t with hEdef
  have dW : ∀ t, HasDerivAt W (a t * (-(T t) - 2 * θ t ^ 2 * f t + 2 * θ t * f1 t
      + 4 * β * θ t ^ 2 * A t)) t := fun t => by
    have h1 := ((hf1 t).add (((hθ t).const_mul 2).mul (hf t))).sub ((hG t).const_mul (4 * β))
    refine h1.congr_deriv ?_
    ring
  have dZ : ∀ t, HasDerivAt Z (a t * E t) t := fun t => by
    have hft : f t ≠ 0 := (hfpos t).ne'
    have h1 := (dW t).div (hf t) hft
    refine h1.congr_deriv ?_
    simp only [hEdef, hWdef]
    field_simp
    ring
  have hE : ∀ t, E t ≤ -(T t / f t) - ((f1 t / f t) ^ 2 + θ t ^ 2) / 2 ∧
      E t ≤ -(1 / 20) * Z t ^ 2 := fun t => by
    have hft := hfpos t
    have hTf : 0 ≤ T t / f t := div_nonneg (hT t) hft.le
    obtain ⟨σ, hσ⟩ : ∃ σ : ℝ, σ = f1 t / f t := ⟨_, rfl⟩
    obtain ⟨e, he⟩ : ∃ e : ℝ, e = 4 * β * B t / f t := ⟨_, rfl⟩
    obtain ⟨eA, heA⟩ : ∃ eA : ℝ, eA = 4 * β * A t / f t := ⟨_, rfl⟩
    have heA1 : eA ≤ 1 := by rw [heA, div_le_one hft]; exact hA t
    have he1 : |e| ≤ 1 := by
      rw [he, abs_div, abs_of_pos hft, div_le_one hft]; exact hB t
    obtain ⟨hel, heu⟩ := abs_le.mp he1
    have eE : E t = -(T t / f t) - σ ^ 2 - 2 * θ t ^ 2 + eA * θ t ^ 2 + e * σ * θ t := by
      simp only [hEdef, hσ, he, heA]
    have eZ : Z t = σ + (2 - e) * θ t := by
      simp only [hZdef, hWdef, hσ, he]
      field_simp
      ring
    have h1 : e * σ * θ t ≤ (σ ^ 2 + θ t ^ 2) / 2 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr heu) (sq_nonneg (σ + θ t)),
        mul_nonneg (by linarith : (0:ℝ) ≤ 1 + e) (sq_nonneg (σ - θ t))]
    have h9 : (2 - e) ^ 2 ≤ 9 := by nlinarith
    have h2 : (σ + (2 - e) * θ t) ^ 2 ≤ 10 * (σ ^ 2 + θ t ^ 2) := by
      nlinarith [sq_nonneg (3 * σ - (2 - e) / 3 * θ t),
        mul_nonneg (sub_nonneg.mpr h9) (sq_nonneg (θ t))]
    have h3 : eA * θ t ^ 2 ≤ θ t ^ 2 := by nlinarith [sq_nonneg (θ t)]
    rw [eE, eZ, ← hσ]
    constructor
    · linarith
    · linarith
  have hZ0 : ∀ t, Z t = 0 := by
    refine riccati_weight (c := 1 / 20) (by norm_num) dZ ha hapos (fun t => ?_) hsurj
    have h := (hE t).2
    have hat := hapos t
    calc a t * E t ≤ a t * (-(1 / 20) * Z t ^ 2) := mul_le_mul_of_nonneg_left h hat.le
      _ = -(1 / 20) * a t * Z t ^ 2 := by ring
  have hE0 : ∀ t, E t = 0 := fun t => by
    have h0 : HasDerivAt Z 0 t := by
      have e : Z = fun _ => (0:ℝ) := funext hZ0
      rw [e]; exact hasDerivAt_const t 0
    have h1 := (dZ t).unique h0
    exact (mul_eq_zero.mp h1).resolve_left (hapos t).ne'
  have hθ0 : ∀ t, θ t = 0 := fun t => by
    have h := (hE t).1
    rw [hE0 t] at h
    have hTf : 0 ≤ T t / f t := div_nonneg (hT t) (hfpos t).le
    nlinarith [sq_nonneg (θ t), sq_nonneg (f1 t / f t)]
  intro t
  have h := (hE t).1
  rw [hE0 t] at h
  have hft := hfpos t
  have hTf : 0 ≤ T t / f t := div_nonneg (hT t) hft.le
  have hσ0 : f1 t / f t = 0 := by nlinarith [sq_nonneg (θ t), sq_nonneg (f1 t / f t)]
  have hT0 : T t / f t = 0 := by nlinarith [sq_nonneg (θ t), sq_nonneg (f1 t / f t)]
  refine ⟨hθ0 t, ?_, ?_, ?_⟩
  · rcases div_eq_zero_iff.mp hσ0 with h' | h'
    · exact h'
    · exact absurd h' hft.ne'
  · rcases div_eq_zero_iff.mp hT0 with h' | h'
    · exact h'
    · exact absurd h' hft.ne'
  · have h0 : HasDerivAt θ 0 t := by
      have e : θ = fun _ => (0:ℝ) := funext hθ0
      rw [e]; exact hasDerivAt_const t 0
    have h1 := (hθ t).unique h0
    have h2 := (mul_eq_zero.mp h1).resolve_left (hapos t).ne'
    rw [hθ0 t] at h2
    linarith

/-- Plane-symmetric kernel (clause (2)). -/
theorem plane_kernel (β : ℝ) (θ f f1 τ ρ pk κ T : ℝ → ℝ)
    (hθ : ∀ l, HasDerivAt θ (-(θ l) ^ 2 - κ l / 2) l) (hf : ∀ l, HasDerivAt f (f1 l) l)
    (hf1 : ∀ l, HasDerivAt f1 ((f l - 2 * β * τ l) * κ l - T l) l)
    (hτ : ∀ l, HasDerivAt τ (κ l * ρ l - θ l * (τ l + 2 * pk l)) l)
    (hρ : ∀ l, HasDerivAt ρ (pk l) l)
    (hT : ∀ l, 0 ≤ T l) (hfpos : ∀ l, 0 < f l)
    (hA : ∀ l, 4 * β * (2 * τ l + pk l + 2 * θ l * ρ l) ≤ f l)
    (hB : ∀ l, |4 * β * (τ l + θ l * ρ l)| ≤ f l) :
    ∀ l, θ l = 0 ∧ f1 l = 0 ∧ T l = 0 ∧ κ l = 0 := by
  have hG : ∀ l, HasDerivAt (fun l => θ l * (τ l + θ l * ρ l))
      ((fun _ : ℝ => (1:ℝ)) l * (-(κ l) * τ l / 2
        - θ l ^ 2 * (2 * τ l + pk l + 2 * θ l * ρ l))) l := fun l => by
    refine ((hθ l).mul ((hτ l).add ((hθ l).mul (hρ l)))).congr_deriv ?_
    simp only [one_mul, Pi.add_apply, Pi.mul_apply]
    ring
  exact comp_kernel β (fun _ => 1) θ f f1 τ κ T
    (fun l => 2 * τ l + pk l + 2 * θ l * ρ l) (fun l => τ l + θ l * ρ l)
    continuous_const (fun _ => one_pos)
    (fun l => (hθ l).congr_deriv (one_mul _).symm)
    (fun l => (hf l).congr_deriv (one_mul _).symm)
    (fun l => (hf1 l).congr_deriv (one_mul _).symm)
    hG hT hfpos hA hB (fun M => ⟨M, by simp⟩)

/-- A differentiable function bounded above whose derivative is monotone has zero derivative. -/
lemma bdd_convex_const {U U1 : ℝ → ℝ} {C : ℝ} (hU : ∀ x, HasDerivAt U (U1 x) x)
    (hmono : Monotone U1) (hC : ∀ x, U x ≤ C) : ∀ x, U1 x = 0 := by
  intro x0
  have hd : ∀ t, HasDerivAt (fun t => U t - U1 x0 * (t - x0)) (U1 t - U1 x0) t := fun t => by
    have h := (hU t).sub (((hasDerivAt_id' t).sub_const x0).const_mul (U1 x0))
    refine h.congr_deriv ?_
    ring
  have hCU : 0 < C - U x0 + 1 := by linarith [hC x0]
  by_contra hne
  have e : U1 x0 * ((x0 + (C - U x0 + 1) / U1 x0) - x0) = C - U x0 + 1 := by
    field_simp
    ring
  have hC1 := hC (x0 + (C - U x0 + 1) / U1 x0)
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hg : AntitoneOn (fun t => U t - U1 x0 * (t - x0)) (Set.Iic x0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Iic x0)
      · exact fun t _ => (hd t).continuousAt.continuousWithinAt
      · exact fun t _ => (hd t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hd t).deriv]
        have := hmono (le_of_lt ht)
        linarith
    have hle : x0 + (C - U x0 + 1) / U1 x0 ≤ x0 := by
      have : (C - U x0 + 1) / U1 x0 < 0 := div_neg_of_pos_of_neg hCU hlt
      linarith
    have h := hg (Set.mem_Iic.mpr hle) (Set.mem_Iic.mpr le_rfl) hle
    simp only [sub_self, mul_zero, sub_zero] at h
    linarith
  · have hg : MonotoneOn (fun t => U t - U1 x0 * (t - x0)) (Set.Ici x0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici x0)
      · exact fun t _ => (hd t).continuousAt.continuousWithinAt
      · exact fun t _ => (hd t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hd t).deriv]
        have := hmono (le_of_lt ht)
        linarith
    have hle : x0 ≤ x0 + (C - U x0 + 1) / U1 x0 := by
      have : 0 < (C - U x0 + 1) / U1 x0 := div_pos hCU hgt
      linarith
    have h := hg (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hle) hle
    simp only [sub_self, mul_zero, sub_zero] at h
    linarith

/-- Liouville step (clause (3)). -/
theorem liouville_step (β C : ℝ) (V V1 V2 : ℝ → ℝ) (hβ : β ≠ 0)
    (hV : ∀ x, HasDerivAt V (V1 x) x) (hV1 : ∀ x, HasDerivAt V1 (V2 x) x)
    (h0 : ∀ x, 0 ≤ V x) (hC : ∀ x, V x ≤ C) (hineq : ∀ x, 3 * V x ≤ β * V2 x) :
    ∀ x, V x = 0 := by
  have key : ∀ x, V1 x = 0 := by
    rcases lt_or_gt_of_ne hβ with hneg | hpos
    · have hV2 : ∀ x, V2 x ≤ 0 := fun x => by
        by_contra hcon
        push_neg at hcon
        have h1 : β * V2 x < 0 := mul_neg_of_neg_of_pos hneg hcon
        linarith [hineq x, h0 x]
      have hanti : Antitone V1 := antitone_of_deriv_nonpos
        (fun x => (hV1 x).differentiableAt) (fun x => by rw [(hV1 x).deriv]; exact hV2 x)
      have h := bdd_convex_const (U := fun x => C - V x) (U1 := fun x => -V1 x) (C := C)
        (fun x => (hV x).const_sub C) hanti.neg (fun x => by linarith [h0 x])
      intro x
      have := h x
      linarith
    · have hV2 : ∀ x, 0 ≤ V2 x := fun x => by
        by_contra hcon
        push_neg at hcon
        have h1 : β * V2 x < 0 := mul_neg_of_pos_of_neg hpos hcon
        linarith [hineq x, h0 x]
      have hmono : Monotone V1 := monotone_of_deriv_nonneg
        (fun x => (hV1 x).differentiableAt) (fun x => by rw [(hV1 x).deriv]; exact hV2 x)
      exact bdd_convex_const hV hmono hC
  intro x
  have h0' : HasDerivAt V1 0 x := by
    have e : V1 = fun _ => (0:ℝ) := funext key
    rw [e]; exact hasDerivAt_const x 0
  have h2 : V2 x = 0 := (hV1 x).unique h0'
  have h3 := hineq x
  rw [h2, mul_zero] at h3
  linarith [h0 x]

/-- **Small-curvature rigidity along a null geodesic: compensator kernel, plane-symmetric
conformally flat metrics, and the transverse Liouville step.**
Notation along an affinely parametrised null geodesic with tangent `K` of a conformally flat metric
`g = ψ⁻² η`: `θ = K(ln u)`, `u = 1/ψ` (half the expansion of the parallel null lines), `κ = R_KK`,
`f = 1 - (α/3) R`, `τ` the trace of the Schouten tensor on the screen `K^⊥ / K`, `T = S_cl(K, K)`
the null-null component of the classical part `G - T^Q[α, β]`.
(1) Compensator kernel (weight `a`: `a⁻¹ d/dt` is the affine derivative). If
`θ' = -θ² - κ/2`, `f'' = (f - 2βτ) κ - T`, and there are functions `A, B` with
`(θ B)' = -κ τ / 2 - θ² A` (a compensator for the term `-2βτκ`), and `T ≥ 0`, `f > 0`,
`4βA ≤ f`, `|4βB| ≤ f`, and the affine parameter is onto `ℝ`, then `θ = 0`, `f' = 0`, `T = 0`,
`κ = 0` everywhere on the geodesic.
(2) Plane-symmetric case, affine parameter `l ∈ ℝ` (`ρ = ∂_{n'} ln ψ`, `pk = P(K, N)` with `N` the
second null direction of the symmetric 2-plane; `pk` = π): if `θ' = -θ² - κ/2`, `f'' = (f - 2βτ) κ - T`,
`τ' = κρ - θ(τ + 2pk)`, `ρ' = pk`, `T ≥ 0`, `f > 0`, `4β(2τ + pk + 2θρ) ≤ f` and
`|4β(τ + θρ)| ≤ f`, then `θ = 0`, `f' = 0`, `T = 0`, `κ = 0` on the whole line.
(3) Liouville step: a twice differentiable `V ≥ 0` on `ℝ` that is bounded above and satisfies
`β V'' ≥ 3 V` with `β ≠ 0` vanishes identically. -/
theorem small_curvature_plane :
    -- (1) compensator kernel
    (∀ (β : ℝ) (a θ f f1 τ κ T A B : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt θ (a t * (-(θ t) ^ 2 - κ t / 2)) t) →
      (∀ t, HasDerivAt f (a t * f1 t) t) →
      (∀ t, HasDerivAt f1 (a t * ((f t - 2 * β * τ t) * κ t - T t)) t) →
      (∀ t, HasDerivAt (fun t => θ t * B t) (a t * (-(κ t) * τ t / 2 - θ t ^ 2 * A t)) t) →
      (∀ t, 0 ≤ T t) → (∀ t, 0 < f t) →
      (∀ t, 4 * β * A t ≤ f t) → (∀ t, |4 * β * B t| ≤ f t) →
      (∀ M : ℝ, ∃ t, (∫ u in (0:ℝ)..t, a u) = M) →
      ∀ t, θ t = 0 ∧ f1 t = 0 ∧ T t = 0 ∧ κ t = 0) ∧
    -- (2) plane-symmetric conformally flat metrics, null lines normal to the planes
    (∀ (β : ℝ) (θ f f1 τ ρ pk κ T : ℝ → ℝ),
      (∀ l, HasDerivAt θ (-(θ l) ^ 2 - κ l / 2) l) → (∀ l, HasDerivAt f (f1 l) l) →
      (∀ l, HasDerivAt f1 ((f l - 2 * β * τ l) * κ l - T l) l) →
      (∀ l, HasDerivAt τ (κ l * ρ l - θ l * (τ l + 2 * pk l)) l) →
      (∀ l, HasDerivAt ρ (pk l) l) →
      (∀ l, 0 ≤ T l) → (∀ l, 0 < f l) →
      (∀ l, 4 * β * (2 * τ l + pk l + 2 * θ l * ρ l) ≤ f l) →
      (∀ l, |4 * β * (τ l + θ l * ρ l)| ≤ f l) →
      ∀ l, θ l = 0 ∧ f1 l = 0 ∧ T l = 0 ∧ κ l = 0) ∧
    -- (3) Liouville step of the second-order argument on a full null plane
    (∀ (β C : ℝ) (V V1 V2 : ℝ → ℝ), β ≠ 0 →
      (∀ x, HasDerivAt V (V1 x) x) → (∀ x, HasDerivAt V1 (V2 x) x) →
      (∀ x, 0 ≤ V x) → (∀ x, V x ≤ C) → (∀ x, 3 * V x ≤ β * V2 x) →
      ∀ x, V x = 0) := by
  exact ⟨comp_kernel, plane_kernel, liouville_step⟩

end SmallCurvaturePlane
