import Mathlib

open Real MeasureTheory

noncomputable section
namespace PlaneQ

/-- `N = η(dψ, dψ) = -2 ψ_s ψ_u` along the geodesic. -/
def NQ (p q : ℝ → ℝ) (l : ℝ) : ℝ := -2 * p l * q l

/-- Data of a plane-symmetric conformally flat metric `g = ψ(s,u)⁻² η`, `η = -2 ds du + dx² + dy²`,
along one complete null geodesic of the family `s = const` (or, with the roles of `s` and `u`
exchanged, `u = const`), as functions of its affine parameter `l ∈ ℝ` (`d/dl = ψ² ∂` along the line):
`ψ`; `q`, `r` the first and second chart derivatives of `ψ` along the line; `p` the chart derivative
in the other null direction; `lam = λ⊥ = -2ψψ_su + 6ψ_sψ_u` the double (real) transverse Ricci
eigenvalue, whence `∂p = ψ_su = (6pq - lam)/(2ψ)`; `w` the second chart derivative in the other null
direction. `perp` and `pair` are the `β`-clause of literal `A_small[α, β; c]` on the geodesic: the two
remaining Ricci eigenvalues are `2λ⊥ + 3N ± 2ψ √(ψ_ss ψ_uu)`, real iff `ψ_ss ψ_uu ≥ 0`. -/
structure QLine (β c : ℝ) (ψ q r p lam w : ℝ → ℝ) : Prop where
  pos : ∀ l, 0 < ψ l
  dψ : ∀ l, HasDerivAt ψ (ψ l ^ 2 * q l) l
  dq : ∀ l, HasDerivAt q (ψ l ^ 2 * r l) l
  dp : ∀ l, HasDerivAt p (ψ l * (6 * p l * q l - lam l) / 2) l
  rcont : Continuous r
  perp : ∀ l, |β| * |lam l| ≤ c
  pair : ∀ l, 0 ≤ w l * r l →
    |β| * |2 * lam l + 3 * NQ p q l + 2 * ψ l * Real.sqrt (w l * r l)| ≤ c ∧
    |β| * |2 * lam l + 3 * NQ p q l - 2 * ψ l * Real.sqrt (w l * r l)| ≤ c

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

/-- Compensator kernel with the sharper quadratic form (`|4βB| ≤ (6/19) f`,
`4βA ≤ 4·(4βB) + (6/19) f`). -/
theorem comp_kernel_q (β : ℝ) (a θ f f1 τ κ T A B : ℝ → ℝ)
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hθ : ∀ t, HasDerivAt θ (a t * (-(θ t) ^ 2 - κ t / 2)) t)
    (hf : ∀ t, HasDerivAt f (a t * f1 t) t)
    (hf1 : ∀ t, HasDerivAt f1 (a t * ((f t - 2 * β * τ t) * κ t - T t)) t)
    (hG : ∀ t, HasDerivAt (fun t => θ t * B t) (a t * (-(κ t) * τ t / 2 - θ t ^ 2 * A t)) t)
    (hT : ∀ t, 0 ≤ T t) (hfpos : ∀ t, 0 < f t)
    (hA : ∀ t, 4 * β * A t ≤ 4 * (4 * β * B t) + 6 / 19 * f t)
    (hB : ∀ t, |4 * β * B t| ≤ 6 / 19 * f t)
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
  have hE : ∀ t, E t ≤ -(T t / f t) - ((f1 t / f t) ^ 2 + θ t ^ 2) / 3 ∧
      E t ≤ -(1 / 21) * Z t ^ 2 := fun t => by
    have hft := hfpos t
    have hTf : 0 ≤ T t / f t := div_nonneg (hT t) hft.le
    obtain ⟨σ, hσ⟩ : ∃ σ : ℝ, σ = f1 t / f t := ⟨_, rfl⟩
    obtain ⟨e, he⟩ : ∃ e : ℝ, e = 4 * β * B t / f t := ⟨_, rfl⟩
    obtain ⟨eA, heA⟩ : ∃ eA : ℝ, eA = 4 * β * A t / f t := ⟨_, rfl⟩
    have heA1 : eA ≤ 4 * e + 6 / 19 := by
      have h1 : eA - 4 * e - 6 / 19 = (4 * β * A t - 4 * (4 * β * B t) - 6 / 19 * f t) / f t := by
        rw [heA, he]; field_simp
      have h2 : (4 * β * A t - 4 * (4 * β * B t) - 6 / 19 * f t) / f t ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg (by linarith [hA t]) hft.le
      linarith
    have he1 : |e| ≤ 6 / 19 := by
      rw [he, abs_div, abs_of_pos hft, div_le_iff₀ hft]; exact hB t
    obtain ⟨hel, heu⟩ := abs_le.mp he1
    have eE : E t = -(T t / f t) - σ ^ 2 - 2 * θ t ^ 2 + eA * θ t ^ 2 + e * σ * θ t := by
      simp only [hEdef, hσ, he, heA]
    have eZ : Z t = σ + (2 - e) * θ t := by
      simp only [hZdef, hWdef, hσ, he]
      field_simp
      ring
    have h1 : 0 ≤ 2 / 3 * σ ^ 2 - e * σ * θ t + (5 / 3 - 4 * e - 6 / 19) * θ t ^ 2 := by
      nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ 6 / 19 + e) (sq_nonneg (σ - 9 / 38 * θ t)),
        mul_nonneg (by linarith : (0:ℝ) ≤ 6 / 19 - e) (sq_nonneg (σ + 9 / 38 * θ t)),
        mul_nonneg (by linarith : (0:ℝ) ≤ 6 / 19 + e) (sq_nonneg (θ t)),
        mul_nonneg (by linarith : (0:ℝ) ≤ 6 / 19 - e) (sq_nonneg (θ t))]
    have h9 : (2 - e) ^ 2 ≤ 6 := by
      nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ e + 6 / 19) (by linarith : (0:ℝ) ≤ 82 / 19 - e)]
    have h2 : (σ + (2 - e) * θ t) ^ 2 ≤ 7 * (σ ^ 2 + θ t ^ 2) := by
      nlinarith [sq_nonneg ((2 - e) * σ - θ t),
        mul_nonneg (sub_nonneg.mpr h9) (add_nonneg (sq_nonneg σ) (sq_nonneg (θ t)))]
    have h3 : eA * θ t ^ 2 ≤ (4 * e + 6 / 19) * θ t ^ 2 :=
      mul_le_mul_of_nonneg_right heA1 (sq_nonneg _)
    rw [eE, eZ, ← hσ]
    constructor
    · linarith
    · linarith
  have hZ0 : ∀ t, Z t = 0 := by
    refine riccati_weight (c := 1 / 21) (by norm_num) dZ ha hapos (fun t => ?_) hsurj
    have h := (hE t).2
    have hat := hapos t
    calc a t * E t ≤ a t * (-(1 / 21) * Z t ^ 2) := mul_le_mul_of_nonneg_left h hat.le
      _ = -(1 / 21) * a t * Z t ^ 2 := by ring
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

lemma babs {B x c : ℝ} (hB : 0 ≤ B) (h : B * |x| ≤ c) : B * x ≤ c ∧ -c ≤ B * x := by
  have h' : |B * x| ≤ c := by rw [abs_mul, abs_of_nonneg hB]; exact h
  exact ⟨(abs_le.mp h').2, (abs_le.mp h').1⟩

/-- Where `|β| |N| > c` the Ricci pair is complex: `ψ_ss ψ_uu < 0`. -/
lemma QLine.complex {β c : ℝ} {ψ q r p lam w : ℝ → ℝ} (h : QLine β c ψ q r p lam w) {l : ℝ}
    (hN : c < |β| * |NQ p q l|) : w l * r l < 0 := by
  by_contra hcon
  push Not at hcon
  obtain ⟨h1, h2⟩ := h.pair l hcon
  have hB := abs_nonneg β
  obtain ⟨a1, a2⟩ := babs hB h1
  obtain ⟨b1, b2⟩ := babs hB h2
  obtain ⟨c1, c2⟩ := babs hB (h.perp l)
  have e : |β| * |NQ p q l| = |(|β| * NQ p q l)| := by rw [abs_mul, abs_abs]
  have : |β| * |NQ p q l| ≤ c := by
    rw [e, abs_le]
    constructor <;> nlinarith
  linarith

/-- Reflection `l ↦ -l` of the affine parameter. -/
lemma QLine.reflect {β c : ℝ} {ψ q r p lam w : ℝ → ℝ} (h : QLine β c ψ q r p lam w) :
    QLine β c (fun l => ψ (-l)) (fun l => -q (-l)) (fun l => r (-l)) (fun l => -p (-l))
      (fun l => lam (-l)) (fun l => w (-l)) where
  pos := fun l => h.pos _
  dψ := fun l => by
    have h1 : HasDerivAt (fun l => ψ (-l)) (ψ (-l) ^ 2 * q (-l) * (-1)) l :=
      (h.dψ (-l)).comp l (hasDerivAt_neg l)
    exact h1.congr_deriv (by ring)
  dq := fun l => by
    have h1 : HasDerivAt (fun l => q (-l)) (ψ (-l) ^ 2 * r (-l) * (-1)) l :=
      (h.dq (-l)).comp l (hasDerivAt_neg l)
    have h2 : HasDerivAt (fun l => -q (-l)) (-(ψ (-l) ^ 2 * r (-l) * (-1))) l := h1.neg
    exact h2.congr_deriv (by ring)
  dp := fun l => by
    have h1 : HasDerivAt (fun l => p (-l))
        (ψ (-l) * (6 * p (-l) * q (-l) - lam (-l)) / 2 * (-1)) l :=
      (h.dp (-l)).comp l (hasDerivAt_neg l)
    have h2 : HasDerivAt (fun l => -p (-l))
        (-(ψ (-l) * (6 * p (-l) * q (-l) - lam (-l)) / 2 * (-1))) l := h1.neg
    exact h2.congr_deriv (by ring)
  rcont := h.rcont.comp continuous_neg
  perp := fun l => h.perp _
  pair := fun l hl => by
    have e : NQ (fun l => -p (-l)) (fun l => -q (-l)) l = NQ p q (-l) := by
      simp only [NQ]; ring
    have h1 := h.pair (-l) hl
    rw [e]
    exact h1

/-- Core of Theorem Q, case `ψ` increasing at `l₀`. -/
lemma q_core {β c : ℝ} {ψ q r p lam w : ℝ → ℝ} (h : QLine β c ψ q r p lam w) (l₀ : ℝ)
    (hN : c < |β| * |NQ p q l₀|) (hr : 0 < r l₀) (hq : 0 < q l₀) : False := by
  have hqc : Continuous q := continuous_iff_continuousAt.mpr fun l => (h.dq l).continuousAt
  have hpc : Continuous p := continuous_iff_continuousAt.mpr fun l => (h.dp l).continuousAt
  have hNc : Continuous (fun l => |β| * |NQ p q l|) := by
    have : Continuous (fun l => NQ p q l) := by
      show Continuous (fun l => -2 * p l * q l)
      fun_prop
    fun_prop
  have hc0 : 0 ≤ c := le_trans (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (h.perp l₀)
  -- sign of `r` on an interval of persistence
  have hsign : ∀ b, (∀ x ∈ Set.Icc l₀ b, c < |β| * |NQ p q x|) → ∀ x ∈ Set.Icc l₀ b, 0 < r x := by
    intro b hper x hx
    by_contra hneg
    push Not at hneg
    have hsub : Set.Icc (r x) (r l₀) ⊆ r '' Set.Icc l₀ x :=
      intermediate_value_Icc' hx.1 h.rcont.continuousOn
    obtain ⟨y, hy, hy0⟩ := hsub ⟨hneg, hr.le⟩
    have h1 := h.complex (hper y ⟨hy.1, le_trans hy.2 hx.2⟩)
    rw [hy0, mul_zero] at h1
    exact lt_irrefl _ h1
  have hqmono : ∀ b, (∀ x ∈ Set.Icc l₀ b, c < |β| * |NQ p q x|) →
      ∀ x ∈ Set.Icc l₀ b, q l₀ ≤ q x := by
    intro b hper x hx
    have hm : MonotoneOn q (Set.Icc l₀ b) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc l₀ b) hqc.continuousOn
      · exact fun y _ => (h.dq y).differentiableAt.differentiableWithinAt
      · intro y hy
        rw [interior_Icc] at hy
        rw [(h.dq y).deriv]
        have h1 := hsign b hper y ⟨hy.1.le, hy.2.le⟩
        have h2 := h.pos y
        positivity
    exact hm ⟨le_refl _, le_trans hx.1 hx.2⟩ hx hx.1
  have hd : ∀ y, HasDerivAt (fun l => NQ p q l ^ 2)
      (4 * ψ y * q y ^ 2 * (6 * p y ^ 2 * q y - p y * lam y)
        + 8 * ψ y ^ 2 * p y ^ 2 * q y * r y) y := fun y => by
    have h1 : HasDerivAt (fun l => p l * q l)
        (ψ y * (6 * p y * q y - lam y) / 2 * q y + p y * (ψ y ^ 2 * r y)) y := (h.dp y).mul (h.dq y)
    have h2 : HasDerivAt (fun l => 4 * ((p l * q l) * (p l * q l)))
        (4 * ((ψ y * (6 * p y * q y - lam y) / 2 * q y + p y * (ψ y ^ 2 * r y)) * (p y * q y)
          + (p y * q y) * (ψ y * (6 * p y * q y - lam y) / 2 * q y + p y * (ψ y ^ 2 * r y)))) y :=
      (h1.mul h1).const_mul 4
    have e : (fun l => NQ p q l ^ 2) = fun l => 4 * ((p l * q l) * (p l * q l)) := by
      funext l; simp only [NQ]; ring
    rw [e]
    exact h2.congr_deriv (by ring)
  have hNmono : ∀ b, l₀ ≤ b → (∀ x ∈ Set.Ico l₀ b, c < |β| * |NQ p q x|) →
      NQ p q l₀ ^ 2 ≤ NQ p q b ^ 2 := by
    intro b hb hper
    have hm : MonotoneOn (fun l => NQ p q l ^ 2) (Set.Icc l₀ b) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc l₀ b)
      · exact (continuous_iff_continuousAt.mpr fun y => (hd y).continuousAt).continuousOn
      · exact fun y _ => (hd y).differentiableAt.differentiableWithinAt
      · intro y hy
        rw [interior_Icc] at hy
        rw [(hd y).deriv]
        have hper' : ∀ x ∈ Set.Icc l₀ y, c < |β| * |NQ p q x| :=
          fun x hx => hper x ⟨hx.1, lt_of_le_of_lt hx.2 hy.2⟩
        have hyy : y ∈ Set.Icc l₀ y := ⟨hy.1.le, le_refl _⟩
        have hry := hsign y hper' y hyy
        have hqy : 0 < q y := lt_of_lt_of_le hq (hqmono y hper' y hyy)
        have hψy := h.pos y
        have hNy := hper' y hyy
        have hlam := h.perp y
        have hβpos : 0 < |β| := by
          rcases (abs_nonneg β).eq_or_lt with h0 | h0
          · rw [← h0, zero_mul] at hNy; linarith
          · exact h0
        have hL : |lam y| ≤ |NQ p q y| :=
          le_of_mul_le_mul_left (by linarith) hβpos
        have hNabs : |NQ p q y| = 2 * |p y| * q y := by
          simp only [NQ]
          rw [abs_mul, abs_mul, abs_of_pos hqy]
          norm_num
        rw [hNabs] at hL
        have hpl : p y * lam y ≤ 2 * p y ^ 2 * q y := by
          calc p y * lam y ≤ |p y * lam y| := le_abs_self _
            _ = |p y| * |lam y| := abs_mul _ _
            _ ≤ |p y| * (2 * |p y| * q y) := mul_le_mul_of_nonneg_left hL (abs_nonneg _)
            _ = 2 * p y ^ 2 * q y := by rw [← sq_abs (p y)]; ring
        have t1 : 0 ≤ 6 * p y ^ 2 * q y - p y * lam y := by
          nlinarith [mul_nonneg (sq_nonneg (p y)) hqy.le]
        have t2 : 0 ≤ 4 * ψ y * q y ^ 2 * (6 * p y ^ 2 * q y - p y * lam y) :=
          mul_nonneg (by positivity) t1
        have t3 : 0 ≤ 8 * ψ y ^ 2 * p y ^ 2 * q y * r y := by positivity
        linarith
    exact hm ⟨le_refl _, hb⟩ ⟨hb, le_refl _⟩ hb
  -- persistence of `|β| |N| > c` on `[l₀, ∞)`
  have hper : ∀ l, l₀ ≤ l → c < |β| * |NQ p q l| := by
    by_contra hcon
    push Not at hcon
    obtain ⟨l₁, hl₁, hbad⟩ := hcon
    have hScl : IsClosed (Set.Icc l₀ l₁ ∩ {x | |β| * |NQ p q x| ≤ c}) :=
      isClosed_Icc.inter (isClosed_le hNc continuous_const)
    have hScpt : IsCompact (Set.Icc l₀ l₁ ∩ {x | |β| * |NQ p q x| ≤ c}) :=
      isCompact_Icc.of_isClosed_subset hScl Set.inter_subset_left
    obtain ⟨ls, hls, hleast⟩ := hScpt.exists_isLeast ⟨l₁, ⟨hl₁, le_refl _⟩, hbad⟩
    have hper' : ∀ x ∈ Set.Ico l₀ ls, c < |β| * |NQ p q x| := by
      intro x hx
      by_contra hx'
      push Not at hx'
      have h1 : ls ≤ x := hleast ⟨⟨hx.1, le_trans hx.2.le hls.1.2⟩, hx'⟩
      linarith [hx.2]
    have h1 := hNmono ls hls.1.1 hper'
    have h2 : |NQ p q l₀| ≤ |NQ p q ls| := sq_le_sq.mp h1
    have h3 : |β| * |NQ p q l₀| ≤ |β| * |NQ p q ls| := mul_le_mul_of_nonneg_left h2 (abs_nonneg _)
    have h4 : |β| * |NQ p q ls| ≤ c := hls.2
    linarith
  have hqge : ∀ l, l₀ ≤ l → q l₀ ≤ q l := fun l hl =>
    hqmono l (fun x hx => hper x hx.1) l ⟨hl, le_refl _⟩
  -- `1/ψ` reaches zero in finite affine parameter
  have hd1 : ∀ y, HasDerivAt (fun l => (ψ l)⁻¹ + q l₀ * (l - l₀))
      (-(ψ y ^ 2 * q y) / ψ y ^ 2 + q l₀ * 1) y := fun y => by
    have h1 : HasDerivAt (fun l => (ψ l)⁻¹) (-(ψ y ^ 2 * q y) / ψ y ^ 2) y :=
      (h.dψ y).inv (h.pos y).ne'
    have h2 : HasDerivAt (fun l => q l₀ * (l - l₀)) (q l₀ * 1) y :=
      ((hasDerivAt_id' y).sub_const l₀).const_mul (q l₀)
    exact h1.add h2
  have hanti : AntitoneOn (fun l => (ψ l)⁻¹ + q l₀ * (l - l₀)) (Set.Ici l₀) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici l₀)
    · exact (continuous_iff_continuousAt.mpr fun y => (hd1 y).continuousAt).continuousOn
    · exact fun y _ => (hd1 y).differentiableAt.differentiableWithinAt
    · intro y hy
      rw [interior_Ici] at hy
      rw [(hd1 y).deriv]
      have h1 := hqge y hy.le
      have hψy := h.pos y
      have h2 : -(ψ y ^ 2 * q y) / ψ y ^ 2 = -q y := by field_simp
      rw [h2]
      linarith
  obtain ⟨L, hL⟩ : ∃ L : ℝ, L = l₀ + 2 / (ψ l₀ * q l₀) := ⟨_, rfl⟩
  have hψ0 := h.pos l₀
  have hLge : l₀ ≤ L := by
    rw [hL]
    have : 0 ≤ 2 / (ψ l₀ * q l₀) := by positivity
    linarith
  have h5 : (ψ L)⁻¹ + q l₀ * (L - l₀) ≤ (ψ l₀)⁻¹ + q l₀ * (l₀ - l₀) :=
    hanti (Set.mem_Ici.mpr (le_refl l₀)) (Set.mem_Ici.mpr hLge) hLge
  have h6 : q l₀ * (L - l₀) = 2 * (ψ l₀)⁻¹ := by
    rw [hL]; field_simp; ring
  have h7 : 0 < (ψ L)⁻¹ := inv_pos.mpr (h.pos L)
  have h8 : 0 < (ψ l₀)⁻¹ := inv_pos.mpr hψ0
  rw [h6, sub_self, mul_zero] at h5
  linarith

/-- Theorem Q on one complete null geodesic (clause (1)). -/
theorem q_bound {β c : ℝ} {ψ q r p lam w : ℝ → ℝ} (h : QLine β c ψ q r p lam w) (l : ℝ)
    (hr : 0 < r l) : |β| * |NQ p q l| ≤ c := by
  by_contra hcon
  push Not at hcon
  have hc0 : 0 ≤ c := le_trans (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (h.perp l)
  rcases lt_trichotomy (q l) 0 with hq | hq | hq
  · have e : NQ (fun l => -p (-l)) (fun l => -q (-l)) (-l) = NQ p q l := by
      simp only [NQ, neg_neg]; ring
    refine q_core h.reflect (-l) ?_ ?_ ?_
    · rw [e]; exact hcon
    · show 0 < r (- -l)
      rw [neg_neg]; exact hr
    · show 0 < -q (- -l)
      rw [neg_neg]; linarith
  · have e : NQ p q l = 0 := by simp [NQ, hq]
    rw [e, abs_zero, mul_zero] at hcon
    linarith
  · exact q_core h l hcon hr hq

/-- **Theorem Q (plane-symmetric conformally flat metrics): literal small curvature and null
completeness bound the conformal gradient; uniform small-curvature rigidity.**
(1) Along a complete null geodesic (`QLine`, all functions defined for every real affine parameter):
at every point where the second derivative of `ψ` along the line is positive, `|β| |N| ≤ c`.
(Otherwise the Ricci pair is complex there, `|N|` is non-decreasing along the half line on which `ψ`
increases, `ψ` stays convex and `1/ψ` reaches `0` at a finite affine parameter.)
(2) Two complete null geodesics through one point, one of each family (the data of the second are
those of the first with the two null directions exchanged at the common point `l = 0`):
`|β| |N| ≤ c` at that point. No energy condition and no sign of `β` is used in (1), (2).
(3) Rigidity with the uniform constant `c ≤ 3/20`: along a complete null geodesic with
`f = 1 - (α/3) R ≥ 1 - c/3`, `f' = f1`, `f1' = (f + 2βN) κ - T` (`κ = R_kk = 2ψ³r`, `T ≥ 0` the
null-null component of the classical part `G - T^Q[α, β]`; primes are affine derivatives),
`|β| |λ⊥| ≤ c` and `|β| |N| ≤ c`: `ψ` is constant on the geodesic (`q = 0`, `r = 0`).
(4) The hypotheses are satisfiable: Minkowski space (`ψ ≡ 1`), every `β` and `c ≥ 0`. -/
theorem plane_q :
    -- (1) Theorem Q on one complete null geodesic
    (∀ (β c : ℝ) (ψ q r p lam w : ℝ → ℝ), QLine β c ψ q r p lam w →
      ∀ l, 0 < r l → |β| * |NQ p q l| ≤ c) ∧
    -- (2) two complete null geodesics through one point
    (∀ (β c : ℝ) (ψ₁ q₁ r₁ p₁ lam₁ w₁ ψ₂ q₂ r₂ p₂ lam₂ w₂ : ℝ → ℝ),
      QLine β c ψ₁ q₁ r₁ p₁ lam₁ w₁ → QLine β c ψ₂ q₂ r₂ p₂ lam₂ w₂ →
      q₂ 0 = p₁ 0 → p₂ 0 = q₁ 0 → r₂ 0 = w₁ 0 →
      |β| * |NQ p₁ q₁ 0| ≤ c) ∧
    -- (3) rigidity with uniform `c ≤ 3/20`
    (∀ (β c : ℝ) (ψ q r p lam f f1 T : ℝ → ℝ), c ≤ 3 / 20 →
      (∀ l, 0 < ψ l) →
      (∀ l, HasDerivAt ψ (ψ l ^ 2 * q l) l) →
      (∀ l, HasDerivAt q (ψ l ^ 2 * r l) l) →
      (∀ l, HasDerivAt p (ψ l * (6 * p l * q l - lam l) / 2) l) →
      (∀ l, HasDerivAt f (f1 l) l) →
      (∀ l, HasDerivAt f1 ((f l + 2 * β * NQ p q l) * (2 * ψ l ^ 3 * r l) - T l) l) →
      (∀ l, 0 ≤ T l) → (∀ l, 1 - c / 3 ≤ f l) →
      (∀ l, |β| * |lam l| ≤ c) → (∀ l, |β| * |NQ p q l| ≤ c) →
      ∀ l, q l = 0 ∧ r l = 0) ∧
    -- (4) satisfiable
    (∀ β c : ℝ, 0 ≤ c →
      QLine β c (fun _ => 1) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro β c ψ q r p lam w h l hr
    exact q_bound h l hr
  · intro β c ψ₁ q₁ r₁ p₁ lam₁ w₁ ψ₂ q₂ r₂ p₂ lam₂ w₂ h1 h2 e1 e2 e3
    by_contra hcon
    push Not at hcon
    have hcx := h1.complex hcon
    rcases lt_or_ge 0 (r₁ 0) with hr | hr
    · exact absurd (q_bound h1 0 hr) (not_le.mpr hcon)
    · have hw : 0 < w₁ 0 := by
        by_contra hw
        push Not at hw
        have := mul_nonneg_of_nonpos_of_nonpos hw hr
        linarith
      have hr2 : 0 < r₂ 0 := by rw [e3]; exact hw
      have h3 := q_bound h2 0 hr2
      have e : NQ p₂ q₂ 0 = NQ p₁ q₁ 0 := by simp only [NQ, e1, e2]; ring
      rw [e] at h3
      exact absurd h3 (not_le.mpr hcon)
  · intro β c ψ q r p lam f f1 T hc hpos hψ hq hp hf hf1 hT hfge hlam hN
    have hc0 : 0 ≤ c := le_trans (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (hlam 0)
    have hfpos : ∀ l, 0 < f l := fun l => by have := hfge l; linarith
    have dθ : ∀ l, HasDerivAt (fun y => -(ψ y * q y))
        (1 * (-(-(ψ l * q l)) ^ 2 - (2 * ψ l ^ 3 * r l) / 2)) l := fun l => by
      have h : HasDerivAt (fun y => -(ψ y * q y))
          (-(ψ l ^ 2 * q l * q l + ψ l * (ψ l ^ 2 * r l))) l := ((hψ l).mul (hq l)).neg
      exact h.congr_deriv (by ring)
    have df : ∀ l, HasDerivAt f (1 * f1 l) l := fun l => (hf l).congr_deriv (by ring)
    have df1 : ∀ l, HasDerivAt f1
        (1 * ((f l - 2 * β * (-(NQ p q l))) * (2 * ψ l ^ 3 * r l) - T l)) l := fun l =>
      (hf1 l).congr_deriv (by ring)
    have dG : ∀ l, HasDerivAt (fun y => -(ψ y * q y) * (-(NQ p q y) / 2))
        (1 * (-(2 * ψ l ^ 3 * r l) * (-(NQ p q l)) / 2
          - (-(ψ l * q l)) ^ 2 * (-(lam l) / 2 - 2 * NQ p q l))) l := fun l => by
      have h : HasDerivAt (fun y => -((ψ y * p y) * (q y * q y)))
          (-((ψ l ^ 2 * q l * p l + ψ l * (ψ l * (6 * p l * q l - lam l) / 2)) * (q l * q l)
            + (ψ l * p l) * (ψ l ^ 2 * r l * q l + q l * (ψ l ^ 2 * r l)))) l :=
        (((hψ l).mul (hp l)).mul ((hq l).mul (hq l))).neg
      have e : (fun y => -(ψ y * q y) * (-(NQ p q y) / 2)) =
          fun y => -((ψ y * p y) * (q y * q y)) := by
        funext y; simp only [NQ]; ring
      rw [e]
      exact h.congr_deriv (by simp only [NQ]; ring)
    have hA : ∀ l, 4 * β * (-(lam l) / 2 - 2 * NQ p q l)
        ≤ 4 * (4 * β * (-(NQ p q l) / 2)) + 6 / 19 * f l := fun l => by
      have h1 := (abs_le.mp (by rw [abs_mul]; exact hlam l : |β * lam l| ≤ c)).1
      have h2 := hfge l
      nlinarith
    have hB : ∀ l, |4 * β * (-(NQ p q l) / 2)| ≤ 6 / 19 * f l := fun l => by
      have h1 := abs_le.mp (by rw [abs_mul]; exact hN l : |β * NQ p q l| ≤ c)
      have h2 := hfge l
      rw [abs_le]
      constructor <;> nlinarith [h1.1, h1.2]
    have hsurj : ∀ M : ℝ, ∃ t, (∫ u in (0:ℝ)..t, (fun _ : ℝ => (1:ℝ)) u) = M := fun M =>
      ⟨M, by simp⟩
    have key := comp_kernel_q β (fun _ => 1) (fun y => -(ψ y * q y)) f f1
      (fun y => -(NQ p q y)) (fun y => 2 * ψ y ^ 3 * r y) T
      (fun y => -(lam y) / 2 - 2 * NQ p q y) (fun y => -(NQ p q y) / 2) continuous_const
      (fun _ => one_pos) dθ df df1 dG hT hfpos hA hB hsurj
    intro l
    obtain ⟨h1, -, -, h4⟩ := key l
    have hp0 := hpos l
    constructor
    · have h1' : -(ψ l * q l) = 0 := h1
      have : ψ l * q l = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · linarith
      · exact h
    · have h4' : 2 * ψ l ^ 3 * r l = 0 := h4
      have h3 : (2 * ψ l ^ 3) ≠ 0 := by positivity
      rcases mul_eq_zero.mp h4' with h | h
      · exact absurd h h3
      · exact h
  · intro β c hc
    refine ⟨fun _ => one_pos, fun l => ?_, fun l => ?_, fun l => ?_, continuous_const,
      fun l => ?_, fun l _ => ?_⟩
    · simpa using hasDerivAt_const l (1:ℝ)
    · simpa using hasDerivAt_const l (0:ℝ)
    · simpa using hasDerivAt_const l (0:ℝ)
    · simpa using hc
    · simp [NQ, hc]

end PlaneQ
