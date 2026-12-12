import Mathlib

open Real MeasureTheory

noncomputable section
namespace LorentzClass

/-- `m = ψψ' - qψ'²` along the geodesic (`Q` = value of `q = η(x,x)`, `p, p1` = values of `ψ, ψ'`). -/
def mL (Q p p1 : ℝ → ℝ) (l : ℝ) : ℝ := p l * p1 l - Q l * p1 l ^ 2

/-- `X = qψψ''` along the geodesic. -/
def XL (Q p p2 : ℝ → ℝ) (l : ℝ) : ℝ := Q l * p l * p2 l

/-- `N = 8αqψ³ψ'''' + 32αψ³ψ''' + ψ(2 + 16(α-β)m - 40αX)ψ''`: the null-null component of the classical
part is `E(n,n) = 4 η(x,n)² N / ψ²`. -/
def NL (α β : ℝ) (Q p p1 p2 p3 p4 : ℝ → ℝ) (l : ℝ) : ℝ :=
  8 * α * Q l * p l ^ 3 * p4 l + 32 * α * p l ^ 3 * p3 l
    + p l * (2 + 16 * (α - β) * mL Q p p1 l - 40 * α * XL Q p p2 l) * p2 l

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

/-- `df/dq` for `f = 1 - 16αm - 8αX`. -/
def dfL (α : ℝ) (Q p p1 p2 p3 : ℝ → ℝ) (l : ℝ) : ℝ :=
  -16 * α * (p2 l * (p l - 2 * (Q l * p1 l)))
    - 8 * α * (p l * p2 l + Q l * p1 l * p2 l + Q l * p l * p3 l)

/-- **O(3,1)-symmetric conformally flat metrics: small-curvature rigidity along a complete null
geodesic (jet level, every `α`, `β`).**
Setting (not formalised here): `g = ψ(q)⁻² η` on a region of Minkowski space, `q = η(x, x)`, `ψ > 0`.
Along a null line `x₀ + σ n` with `2 η(x₀, n) = 1` one has `q = q₀ + σ`, and the affine parameter `l`
of `g` obeys `dσ/dl = ψ²`. The functions below are the values along the geodesic, as functions of
`l`: `Q = q`, `p = ψ(q)`, `p1 = ψ'(q)`, …, `p4 = ψ''''(q)`; hence the chain-rule relations
`Q' = p²`, `p' = p² p1`, …, `p3' = p² p4`. With `m = ψψ' - qψ'²`, `X = qψψ''`:
scalar curvature `R = 48 m + 24 X`; the eigenvalues of the Ricci tensor are `12 m + 4 X` (three times)
and `12 m + 12 X`; the null-null component of the classical part `G - T^Q[α, β]` is
`4 η(x, n)² N / ψ²` with `N = NL`. (These tensor identities are computer algebra, not Lean.)
(1) If `|α| |R| ≤ c`, `|β| |λ| ≤ c` for both Ricci eigenvalues, `c ≤ 3/11`, and the null energy
condition `N ≥ 0` holds at every point of the geodesic, and the geodesic is complete (the functions
are defined for every real `l`), then `ψ' = 0` and `ψ'' = 0` along it: the conformal factor is
constant on the geodesic and `R_kk = 2ψ³ψ'' = 0`.
(2) The hypotheses of (1) are satisfiable: Minkowski space (`ψ ≡ 1`, `q = l`), every `α`, `β`,
`c ≥ 0`. -/
theorem lorentz_class_rigid :
    -- (1) rigidity along a complete null geodesic (variable: affine parameter)
    (∀ (α β c : ℝ) (Q p p1 p2 p3 p4 : ℝ → ℝ), c ≤ 3 / 11 →
      (∀ l, 0 < p l) →
      (∀ l, HasDerivAt Q (p l ^ 2) l) →
      (∀ l, HasDerivAt p (p l ^ 2 * p1 l) l) →
      (∀ l, HasDerivAt p1 (p l ^ 2 * p2 l) l) →
      (∀ l, HasDerivAt p2 (p l ^ 2 * p3 l) l) →
      (∀ l, HasDerivAt p3 (p l ^ 2 * p4 l) l) →
      (∀ l, |α| * |48 * mL Q p p1 l + 24 * XL Q p p2 l| ≤ c) →
      (∀ l, |β| * |12 * mL Q p p1 l + 4 * XL Q p p2 l| ≤ c) →
      (∀ l, |β| * |12 * mL Q p p1 l + 12 * XL Q p p2 l| ≤ c) →
      (∀ l, 0 ≤ NL α β Q p p1 p2 p3 p4 l) →
      ∀ l, p1 l = 0 ∧ p2 l = 0) ∧
    -- (2) the hypotheses of (1) are satisfiable (Minkowski space, `ψ ≡ 1`, `q = l`)
    (∀ (α β c : ℝ), 0 ≤ c →
      (∀ l : ℝ, HasDerivAt (fun l : ℝ => l) ((1:ℝ) ^ 2) l) ∧
      (∀ l : ℝ, |α| * |48 * mL (fun l => l) (fun _ => 1) (fun _ => 0) l
          + 24 * XL (fun l => l) (fun _ => 1) (fun _ => 0) l| ≤ c) ∧
      (∀ l : ℝ, 0 ≤ NL α β (fun l => l) (fun _ => 1) (fun _ => 0) (fun _ => 0) (fun _ => 0)
          (fun _ => 0) l)) := by
  refine ⟨?_, ?_⟩
  · intro α β c Q p p1 p2 p3 p4 hc hpos hQ hp hp1 hp2 hp3 hR hl1 hl2 hN
    have hm : ∀ l, HasDerivAt (fun y => mL Q p p1 y)
        (p l ^ 2 * (p2 l * (p l - 2 * Q l * p1 l))) l := fun l => by
      have h : HasDerivAt (fun y => p y * p1 y - Q y * (p1 y * p1 y)) _ l :=
        ((hp l).mul (hp1 l)).sub ((hQ l).mul ((hp1 l).mul (hp1 l)))
      have e : (fun y => mL Q p p1 y) = fun y => p y * p1 y - Q y * (p1 y * p1 y) := by
        funext y; simp only [mL]; ring
      rw [e]
      exact h.congr_deriv (by ring)
    have hX : ∀ l, HasDerivAt (fun y => XL Q p p2 y)
        (p l ^ 2 * (p l * p2 l + Q l * p1 l * p2 l + Q l * p l * p3 l)) l := fun l => by
      have h : HasDerivAt (fun y => Q y * p y * p2 y) _ l := ((hQ l).mul (hp l)).mul (hp2 l)
      exact h.congr_deriv (by (try simp only [Pi.mul_apply]); ring)
    have dθ : ∀ l, HasDerivAt (fun y => -(p y * p1 y))
        (1 * (-(-(p l * p1 l)) ^ 2 - (2 * p l ^ 3 * p2 l) / 2)) l := fun l => by
      have h : HasDerivAt (fun y => -(p y * p1 y)) _ l := ((hp l).mul (hp1 l)).neg
      exact h.congr_deriv (by ring)
    have df : ∀ l, HasDerivAt (fun y => 1 - 16 * α * mL Q p p1 y - 8 * α * XL Q p p2 y)
        (1 * (p l * p l * dfL α Q p p1 p2 p3 l)) l := fun l => by
      have h : HasDerivAt (fun y => 1 - 16 * α * mL Q p p1 y - 8 * α * XL Q p p2 y) _ l :=
        ((hasDerivAt_const l (1:ℝ)).sub ((hm l).const_mul (16 * α))).sub
          ((hX l).const_mul (8 * α))
      exact h.congr_deriv (by simp only [dfL]; ring)
    have df1 : ∀ l, HasDerivAt (fun y => p y * p y * dfL α Q p p1 p2 p3 y)
        (1 * ((1 - 16 * α * mL Q p p1 l - 8 * α * XL Q p p2 l - 2 * β * (4 * mL Q p p1 l))
            * (2 * p l ^ 3 * p2 l) - p l ^ 2 * NL α β Q p p1 p2 p3 p4 l)) l := fun l => by
      have a1 : HasDerivAt (fun y => p2 y * (p y - 2 * (Q y * p1 y))) _ l :=
        (hp2 l).mul ((hp l).sub (((hQ l).mul (hp1 l)).const_mul 2))
      have a2 : HasDerivAt (fun y => p y * p2 y) _ l := (hp l).mul (hp2 l)
      have a3 : HasDerivAt (fun y => Q y * p1 y * p2 y) _ l := ((hQ l).mul (hp1 l)).mul (hp2 l)
      have a4 : HasDerivAt (fun y => Q y * p y * p3 y) _ l := ((hQ l).mul (hp l)).mul (hp3 l)
      have hG : HasDerivAt (fun y => -16 * α * (p2 y * (p y - 2 * (Q y * p1 y)))
          - 8 * α * (p y * p2 y + Q y * p1 y * p2 y + Q y * p y * p3 y)) _ l :=
        (a1.const_mul (-16 * α)).sub (((a2.add a3).add a4).const_mul (8 * α))
      have h : HasDerivAt (fun y => p y * p y * (-16 * α * (p2 y * (p y - 2 * (Q y * p1 y)))
          - 8 * α * (p y * p2 y + Q y * p1 y * p2 y + Q y * p y * p3 y))) _ l :=
        ((hp l).mul (hp l)).mul hG
      have e : (fun y => p y * p y * dfL α Q p p1 p2 p3 y) =
          fun y => p y * p y * (-16 * α * (p2 y * (p y - 2 * (Q y * p1 y)))
          - 8 * α * (p y * p2 y + Q y * p1 y * p2 y + Q y * p y * p3 y)) := by
        funext y; simp only [dfL]
      rw [e]
      exact h.congr_deriv (by (try simp only [Pi.mul_apply]); simp only [NL, mL, XL]; ring)
    have dθB : ∀ l, HasDerivAt (fun y => -(p y * p1 y) * (2 * mL Q p p1 y))
        (1 * (-(2 * p l ^ 3 * p2 l) * (4 * mL Q p p1 l) / 2
          - (-(p l * p1 l)) ^ 2 * (2 * (mL Q p p1 l - XL Q p p2 l)))) l := fun l => by
      have h : HasDerivAt (fun y => -(p y * p1 y) * (2 * mL Q p p1 y)) _ l :=
        (((hp l).mul (hp1 l)).neg).mul ((hm l).const_mul 2)
      exact h.congr_deriv (by (try simp only [Pi.mul_apply, Pi.neg_apply]); simp only [mL, XL]; ring)
    have hTnn : ∀ l, 0 ≤ p l ^ 2 * NL α β Q p p1 p2 p3 p4 l :=
      fun l => mul_nonneg (sq_nonneg _) (hN l)
    have bR : ∀ l, |α * (48 * mL Q p p1 l + 24 * XL Q p p2 l)| ≤ c := fun l => by
      rw [abs_mul]; exact hR l
    have b1 : ∀ l, |β * (12 * mL Q p p1 l + 4 * XL Q p p2 l)| ≤ c := fun l => by
      rw [abs_mul]; exact hl1 l
    have b2 : ∀ l, |β * (12 * mL Q p p1 l + 12 * XL Q p p2 l)| ≤ c := fun l => by
      rw [abs_mul]; exact hl2 l
    have hfge : ∀ l, 1 - c / 3 ≤ 1 - 16 * α * mL Q p p1 l - 8 * α * XL Q p p2 l := fun l => by
      have h := abs_le.mp (bR l)
      nlinarith [h.1, h.2]
    have hfpos : ∀ l, 0 < 1 - 16 * α * mL Q p p1 l - 8 * α * XL Q p p2 l := fun l => by
      have := hfge l
      linarith
    have hA4 : ∀ l, 4 * β * (2 * (mL Q p p1 l - XL Q p p2 l))
        ≤ 1 - 16 * α * mL Q p p1 l - 8 * α * XL Q p p2 l := fun l => by
      have h1 := abs_le.mp (b1 l)
      have h2 := abs_le.mp (b2 l)
      have h3 := hfge l
      nlinarith [h1.1, h1.2, h2.1, h2.2]
    have hB4 : ∀ l, |4 * β * (2 * mL Q p p1 l)|
        ≤ 1 - 16 * α * mL Q p p1 l - 8 * α * XL Q p p2 l := fun l => by
      have h1 := abs_le.mp (b1 l)
      have h2 := abs_le.mp (b2 l)
      have h3 := hfge l
      rw [abs_le]
      constructor <;> nlinarith [h1.1, h1.2, h2.1, h2.2]
    have hsurj : ∀ M : ℝ, ∃ t, (∫ u in (0:ℝ)..t, (fun _ : ℝ => (1:ℝ)) u) = M := fun M =>
      ⟨M, by simp⟩
    have key := comp_kernel β (fun _ => 1) (fun y => -(p y * p1 y))
      (fun y => 1 - 16 * α * mL Q p p1 y - 8 * α * XL Q p p2 y)
      (fun y => p y * p y * dfL α Q p p1 p2 p3 y) (fun y => 4 * mL Q p p1 y)
      (fun y => 2 * p y ^ 3 * p2 y) (fun y => p y ^ 2 * NL α β Q p p1 p2 p3 p4 y)
      (fun y => 2 * (mL Q p p1 y - XL Q p p2 y)) (fun y => 2 * mL Q p p1 y) continuous_const
      (fun _ => one_pos) dθ df df1 dθB hTnn hfpos hA4 hB4 hsurj
    intro l
    obtain ⟨h1, -, -, h4⟩ := key l
    have hp0 := hpos l
    constructor
    · have h1' : -(p l * p1 l) = 0 := h1
      have : p l * p1 l = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · linarith
      · exact h
    · have h4' : 2 * p l ^ 3 * p2 l = 0 := h4
      have h3 : (2 * p l ^ 3) ≠ 0 := by positivity
      rcases mul_eq_zero.mp h4' with h | h
      · exact absurd h h3
      · exact h
  · intro α β c hc
    refine ⟨fun l => ?_, fun l => ?_, fun l => ?_⟩
    · have h := hasDerivAt_id' l
      simpa using h
    · simp [mL, XL, hc]
    · simp [NL, mL, XL]

end LorentzClass
