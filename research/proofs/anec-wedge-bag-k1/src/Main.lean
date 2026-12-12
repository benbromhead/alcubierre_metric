import Mathlib

open Real Filter Topology
open scoped ContDiff

noncomputable section
namespace BagKernel

/-- `z⁴ N_F` as a polynomial in the jet `(F, F', F'', F''')` of the potential at `z` (units `μ = 1`,
i.e. `α = -8`, `β = 8r`). -/
def PhiN (r z F0 F1 F2 F3 : ℝ) : ℝ :=
  96 * F0 ^ 2 - 72 * F0 * F1 * z - 8 * F0 * F2 * z ^ 2 + 8 * F0 * F3 * z ^ 3 - 2 * F0 * z ^ 2
    - 128 * F0 + 12 * F1 ^ 2 * z ^ 2 + 4 * F1 * F2 * z ^ 3 + F1 * z ^ 3 + 56 * F1 * z
    + 8 * F2 * z ^ 2 - 8 * F3 * z ^ 3 + r * (32 * F0 ^ 2 - 16 * F0 * F1 * z)

/-- `z⁴ E` (`E` = energy density of the slice observers) as a polynomial in the jet. -/
def PhiE (r z F0 F1 F2 F3 : ℝ) : ℝ :=
  24 * F0 ^ 2 - 48 * F0 * F1 * z + 16 * F0 * F2 * z ^ 2 + 8 * F0 * F3 * z ^ 3 + F0 * z ^ 2
    - 32 * F0 + 6 * F1 ^ 2 * z ^ 2 + 4 * F1 * F2 * z ^ 3 + F1 * z ^ 3 + 32 * F1 * z
    - 16 * F2 * z ^ 2 - 8 * F3 * z ^ 3 + r * (8 * F0 ^ 2 - 16 * F0 * F1 * z)

/-- `z² Y`. -/
def PhiY (z F0 F1 : ℝ) : ℝ := F0 - z * F1 / 2

/-- Throat-and-layer part of the potential: `exp(1/20 - 2(z - 3/2) - 1/(43/2 - z))` for `z < 43/2`,
`0` for `z ≥ 43/2`. -/
def Sk (z : ℝ) : ℝ := Real.exp (1 / 20 - 2 * (z - 3 / 2)) * expNegInvGlue (43 / 2 - z)

/-- Smooth step: `0` for `z ≤ 2`, `1` for `z ≥ 3`. -/
def cstep (z : ℝ) : ℝ := Real.smoothTransition (z - 2)

/-- `z² · cstep z`. -/
def gB (z : ℝ) : ℝ := z ^ 2 * cstep z

/-- The bag potential `F_ε(z) = Sk z + ε z² cstep z`. -/
def Fbag (ε z : ℝ) : ℝ := Sk z + ε * gB z

def JN (ε r z : ℝ) : ℝ :=
  PhiN r z (Fbag ε z) (deriv (Fbag ε) z) (deriv (deriv (Fbag ε)) z)
    (deriv (deriv (deriv (Fbag ε))) z)

def JE (ε r z : ℝ) : ℝ :=
  PhiE r z (Fbag ε z) (deriv (Fbag ε) z) (deriv (deriv (Fbag ε)) z)
    (deriv (deriv (deriv (Fbag ε))) z)

def JY (ε z : ℝ) : ℝ := PhiY z (Fbag ε z) (deriv (Fbag ε) z)


/-! ### Regularity and jets -/

lemma Sk_contDiff : ContDiff ℝ ∞ Sk :=
  (Real.contDiff_exp.comp (contDiff_const.sub (contDiff_const.mul (contDiff_id.sub contDiff_const)))).mul
    (expNegInvGlue.contDiff.comp (contDiff_const.sub contDiff_id))

lemma gB_contDiff : ContDiff ℝ ∞ gB :=
  (contDiff_id.pow 2).mul (Real.smoothTransition.contDiff.comp (contDiff_id.sub contDiff_const))

lemma Fbag_contDiff (ε : ℝ) : ContDiff ℝ ∞ (Fbag ε) :=
  Sk_contDiff.add (contDiff_const.mul gB_contDiff)

lemma cdd {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) : ContDiff ℝ ∞ (deriv f) :=
  (contDiff_infty_iff_deriv.1 hf).2

lemma cdf {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) : Differentiable ℝ f := hf.differentiable (by simp)

lemma deriv_lin {f g : ℝ → ℝ} (hf : Differentiable ℝ f) (hg : Differentiable ℝ g) (ε : ℝ) :
    deriv (fun z => f z + ε * g z) = fun z => deriv f z + ε * deriv g z := by
  funext z
  have h := ((hf z).hasDerivAt).add (((hg z).hasDerivAt).const_mul ε)
  exact h.deriv

lemma Fbag_jets (ε : ℝ) :
    (deriv (Fbag ε) = fun z => deriv Sk z + ε * deriv gB z) ∧
    (deriv (deriv (Fbag ε)) = fun z => deriv (deriv Sk) z + ε * deriv (deriv gB) z) ∧
    (deriv (deriv (deriv (Fbag ε))) =
      fun z => deriv (deriv (deriv Sk)) z + ε * deriv (deriv (deriv gB)) z) := by
  have h1 : deriv (Fbag ε) = fun z => deriv Sk z + ε * deriv gB z :=
    deriv_lin (cdf Sk_contDiff) (cdf gB_contDiff) ε
  have h2 : deriv (deriv (Fbag ε)) = fun z => deriv (deriv Sk) z + ε * deriv (deriv gB) z := by
    rw [h1]; exact deriv_lin (cdf (cdd Sk_contDiff)) (cdf (cdd gB_contDiff)) ε
  refine ⟨h1, h2, ?_⟩
  rw [h2]; exact deriv_lin (cdf (cdd (cdd Sk_contDiff))) (cdf (cdd (cdd gB_contDiff))) ε

lemma deriv_eqOn {f g : ℝ → ℝ} {U : Set ℝ} (hU : IsOpen U) (h : ∀ x ∈ U, f x = g x) :
    ∀ x ∈ U, deriv f x = deriv g x := fun x hx =>
  Filter.EventuallyEq.deriv_eq (Filter.eventuallyEq_of_mem (hU.mem_nhds hx) h)

lemma deriv_zeroOn {f : ℝ → ℝ} {U : Set ℝ} (hU : IsOpen U) (h : ∀ x ∈ U, f x = 0) :
    ∀ x ∈ U, deriv f x = 0 := fun x hx => by
  rw [deriv_eqOn hU (g := fun _ => (0:ℝ)) h x hx]; simp

def tt (z : ℝ) : ℝ := 43 / 2 - z
def Eloc (z : ℝ) : ℝ := Real.exp (1 / 20 - 2 * (z - 3 / 2) - (tt z)⁻¹)
def e1 (z : ℝ) : ℝ := -2 - (tt z ^ 2)⁻¹
def e2 (z : ℝ) : ℝ := -2 * (tt z ^ 3)⁻¹
def e3 (z : ℝ) : ℝ := -6 * (tt z ^ 4)⁻¹

lemma hasDerivAt_tt (z : ℝ) : HasDerivAt tt (-1) z := by
  have h : HasDerivAt (fun z : ℝ => 43 / 2 - z) (0 - 1) z :=
    (hasDerivAt_const z (43 / 2 : ℝ)).sub (hasDerivAt_id' z)
  have e : tt = fun z : ℝ => 43 / 2 - z := rfl
  rw [e]
  exact h.congr_deriv (by norm_num)

lemma hasDerivAt_Eloc {z : ℝ} (hz : tt z ≠ 0) : HasDerivAt Eloc (Eloc z * e1 z) z := by
  have h1 : HasDerivAt (fun z => (tt z)⁻¹) (-(-1) / tt z ^ 2) z := (hasDerivAt_tt z).inv hz
  have h2 : HasDerivAt (fun z : ℝ => 1 / 20 - 2 * (z - 3 / 2)) (0 - 2 * (1 - 0)) z :=
    (hasDerivAt_const z (1 / 20 : ℝ)).sub
      (((hasDerivAt_id' z).sub (hasDerivAt_const z (3 / 2 : ℝ))).const_mul 2)
  have h3 : HasDerivAt (fun z => 1 / 20 - 2 * (z - 3 / 2) - (tt z)⁻¹)
      (0 - 2 * (1 - 0) - -(-1) / tt z ^ 2) z := h2.sub h1
  have h4 := h3.exp
  refine h4.congr_deriv ?_
  unfold Eloc e1
  field_simp
  ring

lemma hasDerivAt_e1 {z : ℝ} (hz : tt z ≠ 0) : HasDerivAt e1 (e2 z) z := by
  have h1 : HasDerivAt (fun z => tt z * tt z) (-1 * tt z + tt z * -1) z :=
    (hasDerivAt_tt z).mul (hasDerivAt_tt z)
  have h2 : HasDerivAt (fun z => (tt z * tt z)⁻¹) (-(-1 * tt z + tt z * -1) / (tt z * tt z) ^ 2) z :=
    h1.inv (mul_ne_zero hz hz)
  have h3 : HasDerivAt (fun z => -2 - (tt z * tt z)⁻¹)
      (0 - -(-1 * tt z + tt z * -1) / (tt z * tt z) ^ 2) z := (hasDerivAt_const z (-2 : ℝ)).sub h2
  have e : e1 = fun z => -2 - (tt z * tt z)⁻¹ := by funext z; unfold e1; rw [sq]
  rw [e]
  refine h3.congr_deriv ?_
  unfold e2
  field_simp
  ring

lemma hasDerivAt_e2 {z : ℝ} (hz : tt z ≠ 0) : HasDerivAt e2 (e3 z) z := by
  have h1 : HasDerivAt (fun z => tt z * tt z * tt z) ((-1 * tt z + tt z * -1) * tt z + tt z * tt z * -1) z :=
    ((hasDerivAt_tt z).mul (hasDerivAt_tt z)).mul (hasDerivAt_tt z)
  have h2 : HasDerivAt (fun z => (tt z * tt z * tt z)⁻¹)
      (-((-1 * tt z + tt z * -1) * tt z + tt z * tt z * -1) / (tt z * tt z * tt z) ^ 2) z :=
    h1.inv (mul_ne_zero (mul_ne_zero hz hz) hz)
  have h3 := h2.const_mul (-2 : ℝ)
  have e : e2 = fun z => -2 * (tt z * tt z * tt z)⁻¹ := by
    funext z; unfold e2; congr 2; ring
  rw [e]
  refine h3.congr_deriv ?_
  unfold e3
  field_simp
  ring

lemma Sk_jets {z : ℝ} (hz : z < 43 / 2) :
    Sk z = Eloc z ∧ deriv Sk z = Eloc z * e1 z ∧
    deriv (deriv Sk) z = Eloc z * (e1 z ^ 2 + e2 z) ∧
    deriv (deriv (deriv Sk)) z = Eloc z * (e1 z ^ 3 + 3 * e1 z * e2 z + e3 z) := by
  have hne : ∀ x ∈ Set.Iio (43 / 2 : ℝ), tt x ≠ 0 := fun x hx => by
    have : x < 43 / 2 := hx
    unfold tt; linarith
  have h0 : ∀ x ∈ Set.Iio (43 / 2 : ℝ), Sk x = Eloc x := fun x hx => by
    have : x < 43 / 2 := hx
    unfold Sk Eloc tt expNegInvGlue
    rw [if_neg (show ¬ (43 / 2 - x ≤ 0) by linarith), ← Real.exp_add]
    congr 1
  have h1 : ∀ x ∈ Set.Iio (43 / 2 : ℝ), deriv Sk x = Eloc x * e1 x := fun x hx => by
    rw [deriv_eqOn isOpen_Iio h0 x hx]; exact (hasDerivAt_Eloc (hne x hx)).deriv
  have d2 : ∀ x ∈ Set.Iio (43 / 2 : ℝ),
      HasDerivAt (fun x => Eloc x * e1 x) (Eloc x * (e1 x ^ 2 + e2 x)) x := fun x hx => by
    have h : HasDerivAt (fun x => Eloc x * e1 x) (Eloc x * e1 x * e1 x + Eloc x * e2 x) x :=
      (hasDerivAt_Eloc (hne x hx)).mul (hasDerivAt_e1 (hne x hx))
    exact h.congr_deriv (by ring)
  have h2 : ∀ x ∈ Set.Iio (43 / 2 : ℝ), deriv (deriv Sk) x = Eloc x * (e1 x ^ 2 + e2 x) :=
    fun x hx => by rw [deriv_eqOn isOpen_Iio h1 x hx]; exact (d2 x hx).deriv
  have d3 : ∀ x ∈ Set.Iio (43 / 2 : ℝ),
      HasDerivAt (fun x => Eloc x * (e1 x ^ 2 + e2 x))
        (Eloc x * (e1 x ^ 3 + 3 * e1 x * e2 x + e3 x)) x := fun x hx => by
    have ha : HasDerivAt (fun x => e1 x * e1 x + e2 x) (e2 x * e1 x + e1 x * e2 x + e3 x) x :=
      ((hasDerivAt_e1 (hne x hx)).mul (hasDerivAt_e1 (hne x hx))).add (hasDerivAt_e2 (hne x hx))
    have h : HasDerivAt (fun x => Eloc x * (e1 x * e1 x + e2 x))
        (Eloc x * e1 x * (e1 x * e1 x + e2 x) + Eloc x * (e2 x * e1 x + e1 x * e2 x + e3 x)) x :=
      (hasDerivAt_Eloc (hne x hx)).mul ha
    have e : (fun x => Eloc x * (e1 x ^ 2 + e2 x)) = fun x => Eloc x * (e1 x * e1 x + e2 x) := by
      funext x; rw [sq]
    rw [e]
    exact h.congr_deriv (by ring)
  have h3 : ∀ x ∈ Set.Iio (43 / 2 : ℝ),
      deriv (deriv (deriv Sk)) x = Eloc x * (e1 x ^ 3 + 3 * e1 x * e2 x + e3 x) :=
    fun x hx => by rw [deriv_eqOn isOpen_Iio h2 x hx]; exact (d3 x hx).deriv
  exact ⟨h0 z hz, h1 z hz, h2 z hz, h3 z hz⟩

lemma Sk_jets_zero {z : ℝ} (hz : 43 / 2 < z) :
    Sk z = 0 ∧ deriv Sk z = 0 ∧ deriv (deriv Sk) z = 0 ∧ deriv (deriv (deriv Sk)) z = 0 := by
  have h0 : ∀ x ∈ Set.Ioi (43 / 2 : ℝ), Sk x = 0 := fun x hx => by
    have : 43 / 2 < x := hx
    unfold Sk
    rw [expNegInvGlue.zero_of_nonpos (by linarith), mul_zero]
  have h1 := deriv_zeroOn isOpen_Ioi h0
  have h2 := deriv_zeroOn isOpen_Ioi h1
  have h3 := deriv_zeroOn isOpen_Ioi h2
  exact ⟨h0 z hz, h1 z hz, h2 z hz, h3 z hz⟩

lemma gB_jets_lo {z : ℝ} (hz : z < 2) :
    gB z = 0 ∧ deriv gB z = 0 ∧ deriv (deriv gB) z = 0 ∧ deriv (deriv (deriv gB)) z = 0 := by
  have h0 : ∀ x ∈ Set.Iio (2 : ℝ), gB x = 0 := fun x hx => by
    have : x < 2 := hx
    unfold gB cstep
    rw [Real.smoothTransition.zero_of_nonpos (by linarith), mul_zero]
  have h1 := deriv_zeroOn isOpen_Iio h0
  have h2 := deriv_zeroOn isOpen_Iio h1
  have h3 := deriv_zeroOn isOpen_Iio h2
  exact ⟨h0 z hz, h1 z hz, h2 z hz, h3 z hz⟩

lemma gB_jets_hi {z : ℝ} (hz : 3 < z) :
    gB z = z ^ 2 ∧ deriv gB z = 2 * z ∧ deriv (deriv gB) z = 2 ∧
    deriv (deriv (deriv gB)) z = 0 := by
  have h0 : ∀ x ∈ Set.Ioi (3 : ℝ), gB x = x ^ 2 := fun x hx => by
    have : 3 < x := hx
    unfold gB cstep
    rw [Real.smoothTransition.one_of_one_le (by linarith), mul_one]
  have h1 : ∀ x ∈ Set.Ioi (3 : ℝ), deriv gB x = 2 * x := fun x hx => by
    rw [deriv_eqOn isOpen_Ioi h0 x hx]
    have h : HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := by simpa using hasDerivAt_pow 2 x
    exact h.deriv
  have h2 : ∀ x ∈ Set.Ioi (3 : ℝ), deriv (deriv gB) x = 2 := fun x hx => by
    rw [deriv_eqOn isOpen_Ioi h1 x hx]
    have h : HasDerivAt (fun x : ℝ => 2 * x) (2 * 1) x := (hasDerivAt_id' x).const_mul 2
    simpa using h.deriv
  have h3 : ∀ x ∈ Set.Ioi (3 : ℝ), deriv (deriv (deriv gB)) x = 0 := fun x hx => by
    rw [deriv_eqOn isOpen_Ioi (g := fun _ => (2:ℝ)) h2 x hx]; simp
  exact ⟨h0 z hz, h1 z hz, h2 z hz, h3 z hz⟩

/-! ### Exponential bounds -/

lemma exp_neg_ge_T3 {y : ℝ} (hy : 0 ≤ y) : 1 - y + y ^ 2 / 2 - y ^ 3 / 6 ≤ Real.exp (-y) := by
  have hd : ∀ x : ℝ, HasDerivAt (fun x => Real.exp x * (1 - x + x ^ 2 / 2 - x ^ 3 / 6))
      (-(Real.exp x * x ^ 3 / 6)) x := fun x => by
    have h1 : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6)
        (0 - 1 + 2 * x / 2 - 3 * x ^ 2 / 6) x := by
      have a := (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id' x)
      have b : HasDerivAt (fun x : ℝ => x ^ 2 / 2) (2 * x / 2) x := by
        simpa using (hasDerivAt_pow 2 x).div_const 2
      have c : HasDerivAt (fun x : ℝ => x ^ 3 / 6) (3 * x ^ 2 / 6) x := by
        simpa using (hasDerivAt_pow 3 x).div_const 6
      exact (a.add b).sub c
    have h2 := (Real.hasDerivAt_exp x).mul h1
    exact h2.congr_deriv (by ring)
  have hanti : AntitoneOn (fun x => Real.exp x * (1 - x + x ^ 2 / 2 - x ^ 3 / 6)) (Set.Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici 0)
    · exact (continuous_iff_continuousAt.mpr fun x => (hd x).continuousAt).continuousOn
    · exact fun x _ => (hd x).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Ici] at hx
      rw [(hd x).deriv]
      have : 0 < x := hx
      have := Real.exp_pos x
      have : 0 ≤ Real.exp x * x ^ 3 / 6 := by positivity
      linarith
  have h := hanti (Set.mem_Ici.mpr (le_refl (0:ℝ))) (Set.mem_Ici.mpr hy) hy
  have h' : Real.exp y * (1 - y + y ^ 2 / 2 - y ^ 3 / 6) ≤ 1 := by simpa using h
  have hpos := Real.exp_pos y
  rw [Real.exp_neg]
  calc 1 - y + y ^ 2 / 2 - y ^ 3 / 6
      = (Real.exp y * (1 - y + y ^ 2 / 2 - y ^ 3 / 6)) * (Real.exp y)⁻¹ := by field_simp
    _ ≤ 1 * (Real.exp y)⁻¹ := by gcongr
    _ = (Real.exp y)⁻¹ := one_mul _

lemma exp_ge_T4 {y : ℝ} (hy : 0 ≤ y) :
    1 + y + y ^ 2 / 2 + y ^ 3 / 6 + y ^ 4 / 24 ≤ Real.exp y := by
  have h := Real.sum_le_exp_of_nonneg hy 5
  simp [Finset.sum_range_succ, Nat.factorial] at h
  linarith
def P_N1lo (w : ℝ) : ℝ :=
  43383287412000 + (-139659360202590) * w ^ 1 + (43661966718702599/80) * w ^ 2 + (-10498954484183444873/32000) * w ^ 3 + (81649830485048327/1600) * w ^ 4 + (761262812800504359/4000) * w ^ 5 + (-241453794256740991/12000) * w ^ 6 + (-100510878163937441/8000) * w ^ 7 + (15776112168443763/4000) * w ^ 8 + (-40710331064012/75) * w ^ 9 + (266355831517091/6000) * w ^ 10 + (-1170596293999/500) * w ^ 11 + (121363466023/1500) * w ^ 12 + (-133465618/75) * w ^ 13 + (340304/15) * w ^ 14 + (-128) * w ^ 15

lemma P_N1lo_c0 (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_N1lo w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 0 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (1/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N1lo w = 1421583561916416000 * (u ^ 0 * v ^ 15) + 19035574471187005440 * (u ^ 1 * v ^ 14) + (608513769936947711488/5) * (u ^ 2 * v ^ 13) + (61921897432005044235632/125) * (u ^ 3 * v ^ 12) + (180034924966910368678304/125) * (u ^ 4 * v ^ 11) + (79247486685993497901664/25) * (u ^ 5 * v ^ 10) + (2041080798824384966526704/375) * (u ^ 6 * v ^ 9) + (923918938994806721324668/125) * (u ^ 7 * v ^ 8) + (995025968061606348755372/125) * (u ^ 8 * v ^ 7) + (2535885340982847204451436/375) * (u ^ 9 * v ^ 6) + (335536845516379403411378/75) * (u ^ 10 * v ^ 5) + (845791333921710999353246/375) * (u ^ 11 * v ^ 4) + (313716219144088291686118/375) * (u ^ 12 * v ^ 3) + (16136305596699981981634/75) * (u ^ 13 * v ^ 2) + (2570175732786484201348/75) * (u ^ 14 * v ^ 1) + (318358998583858977456/125) * (u ^ 15 * v ^ 0) := by
    rw [hu, hv]; unfold P_N1lo; ring
  rw [e]; positivity

lemma P_N1lo_nonneg (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_N1lo w := by
  exact P_N1lo_c0 w h0 h1

def P_N1hi (w : ℝ) : ℝ :=
  867665748240000 + (-1099069830613200) * w ^ 1 + (14229399251234347/2) * w ^ 2 + (8403268462803045849/800) * w ^ 3 + (8672844600187398089409/1280000) * w ^ 4 + (518887980095838009369/160000) * w ^ 5 + (215519819985564528541/1920000) * w ^ 6 + (-596546117882866921877/1920000) * w ^ 7 + (421594213687909054421/30720000) * w ^ 8 + (202468356549116871901/15360000) * w ^ 9 + (-9501753299438674867/3072000) * w ^ 10 + (2689018854601468583/7680000) * w ^ 11 + (-93955299796024891/3840000) * w ^ 12 + (722479423547477/640000) * w ^ 13 + (-416486818901/12000) * w ^ 14 + (412708613/600) * w ^ 15 + (-119732/15) * w ^ 16 + (124/3) * w ^ 17

lemma P_N1hi_c0 (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_N1hi w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 0 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (1/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N1hi w = 113726684953313280000 * (u ^ 0 * v ^ 17) + 1861325003787259084800 * (u ^ 1 * v ^ 16) + 14547505384277762818048 * (u ^ 2 * v ^ 15) + (1808995625401664721842688/25) * (u ^ 3 * v ^ 14) + (160798426883242392982898436/625) * (u ^ 4 * v ^ 13) + (434450409803966102816114372/625) * (u ^ 5 * v ^ 12) + (110866653222370586019468914/75) * (u ^ 6 * v ^ 11) + (946529545303670193236592061/375) * (u ^ 7 * v ^ 10) + (209681218875145341988663928021/60000) * (u ^ 8 * v ^ 9) + (117982682931155427711995243261/30000) * (u ^ 9 * v ^ 8) + (430130401143010441808181937721/120000) * (u ^ 10 * v ^ 7) + (157313398804009852335628157671/60000) * (u ^ 11 * v ^ 6) + (1894685846457240788438275351/1250) * (u ^ 12 * v ^ 5) + (20290482793892893363597554707/30000) * (u ^ 13 * v ^ 4) + (26941917357320896737801771461/120000) * (u ^ 14 * v ^ 3) + (3130102747579723254354926909/60000) * (u ^ 15 * v ^ 2) + (28378933237982860370679853/3750) * (u ^ 16 * v ^ 1) + (1933661078904535847611061/3750) * (u ^ 17 * v ^ 0) := by
    rw [hu, hv]; unfold P_N1hi; ring
  rw [e]; positivity

lemma P_N1hi_nonneg (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_N1hi w := by
  exact P_N1hi_c0 w h0 h1

def P_E1lo (w : ℝ) : ℝ :=
  19122124212000 + (-155254676446590) * w ^ 1 + (29290303742990999/80) * w ^ 2 + (-4550005968025783673/32000) * w ^ 3 + (-85342471205101399/1600) * w ^ 4 + (1092165638486434677/6400) * w ^ 5 + (-67774952409763973/24000) * w ^ 6 + (-131889035309672489/8000) * w ^ 7 + (17701053043201643/4000) * w ^ 8 + (-13916662577429773/24000) * w ^ 9 + (6941279022197/150) * w ^ 10 + (-4809217210539/2000) * w ^ 11 + (123417023893/1500) * w ^ 12 + (-134756158/75) * w ^ 13 + (341744/15) * w ^ 14 + (-128) * w ^ 15

lemma P_E1lo_c0 (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/4)) : 0 ≤ P_E1lo w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 0 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (1/4) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E1lo w = 20532224530147442688000 * (u ^ 0 * v ^ 15) + 266307508084138794024960 * (u ^ 1 * v ^ 14) + (7984960125712750289616896/5) * (u ^ 2 * v ^ 13) + (733336217360580327212777472/125) * (u ^ 3 * v ^ 12) + (1843015205538044093669638144/125) * (u ^ 4 * v ^ 11) + (3351021015494853903900577792/125) * (u ^ 5 * v ^ 10) + (13635480769245636390059610112/375) * (u ^ 6 * v ^ 9) + (934619419973122959235582976/25) * (u ^ 7 * v ^ 8) + (3664319227028963556418745856/125) * (u ^ 8 * v ^ 7) + (6564017138082513848212298432/375) * (u ^ 9 * v ^ 6) + (2961626876012233311789901952/375) * (u ^ 10 * v ^ 5) + (199470273222248686313177456/75) * (u ^ 11 * v ^ 4) + (49420086002042875570378448/75) * (u ^ 12 * v ^ 3) + (14765845567927063485313488/125) * (u ^ 13 * v ^ 2) + (5484441172373993631842096/375) * (u ^ 14 * v ^ 1) + (124351058834995486773664/125) * (u ^ 15 * v ^ 0) := by
    rw [hu, hv]; unfold P_E1lo; ring
  rw [e]; positivity

lemma P_E1lo_c1 (w : ℝ) (h0 : (1/4) ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_E1lo w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (1/4) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (1/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E1lo w = (124351058834995486773664/125) * (u ^ 0 * v ^ 15) + (5707154122775600177787664/375) * (u ^ 1 * v ^ 14) + (47415518009403682099178416/375) * (u ^ 2 * v ^ 13) + (17747500001474240505363184/25) * (u ^ 3 * v ^ 12) + (354853726120554874286726672/125) * (u ^ 4 * v ^ 11) + (3108461866671187076374886176/375) * (u ^ 5 * v ^ 10) + (6756997466700651293226146048/375) * (u ^ 6 * v ^ 9) + (3698461646463010280006032384/125) * (u ^ 7 * v ^ 8) + (925535516463385620541096448/25) * (u ^ 8 * v ^ 7) + (2652347346289588152094815232/75) * (u ^ 9 * v ^ 6) + (1922741341290799783295131648/75) * (u ^ 10 * v ^ 5) + (5204824784086397323805339648/375) * (u ^ 11 * v ^ 4) + (408199258168372281832124416/75) * (u ^ 12 * v ^ 3) + (182720072149233474696503296/125) * (u ^ 13 * v ^ 2) + (90288970231909762259615744/375) * (u ^ 14 * v ^ 1) + (2294579513211116045991936/125) * (u ^ 15 * v ^ 0) := by
    rw [hu, hv]; unfold P_E1lo; ring
  rw [e]; positivity

lemma P_E1lo_nonneg (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_E1lo w := by
  rcases le_total w (1/4) with h | h
  · exact P_E1lo_c0 w h0 h
  have hprev := h; clear h
  exact P_E1lo_c1 w hprev h1

def P_E1hi (w : ℝ) : ℝ :=
  382442484240000 + (-2358374578453200) * w ^ 1 + (3976869896236747/2) * w ^ 2 + (4809565308667454649/800) * w ^ 3 + (5613083051207228578209/1280000) * w ^ 4 + (373290239476201888059/160000) * w ^ 5 + (385881064172592782477/960000) * w ^ 6 + (-464119411006962014447/1920000) * w ^ 7 + (-666417318429487675243/30720000) * w ^ 8 + (297956461036151912533/15360000) * w ^ 9 + (-14290891363915575101/3840000) * w ^ 10 + (3006035933322808121/7680000) * w ^ 11 + (-12622837358755673/480000) * w ^ 12 + (757496647831557/640000) * w ^ 13 + (-429231743291/12000) * w ^ 14 + (419985533/600) * w ^ 15 + (-120662/15) * w ^ 16 + (124/3) * w ^ 17

lemma P_E1hi_c0 (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/4)) : 0 ≤ P_E1hi w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 0 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (1/4) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E1hi w = 6570311849647181660160000 * (u ^ 0 * v ^ 17) + 101566159757827807956172800 * (u ^ 1 * v ^ 16) + 733631210341326189246808064 * (u ^ 2 * v ^ 15) + (82148871606540795601162862592/25) * (u ^ 3 * v ^ 14) + (6382557852034719314723753459712/625) * (u ^ 4 * v ^ 13) + (2918028686063230799742700322816/125) * (u ^ 5 * v ^ 12) + (76116207113173803055447014547456/1875) * (u ^ 6 * v ^ 11) + (34236915437841241457600586779648/625) * (u ^ 7 * v ^ 10) + (108717925278097491566347847274832/1875) * (u ^ 8 * v ^ 9) + (90648888788994990380846176807544/1875) * (u ^ 9 * v ^ 8) + (19822721063111223913967832138632/625) * (u ^ 10 * v ^ 7) + (10171384383116630711392770208299/625) * (u ^ 11 * v ^ 6) + (2424726137077776792307751002114/375) * (u ^ 12 * v ^ 5) + (14717989152443725546714238285819/7500) * (u ^ 13 * v ^ 4) + (838882067985131551369835189909/1875) * (u ^ 14 * v ^ 3) + (56043068624469391358923767359/750) * (u ^ 15 * v ^ 2) + (5349965136891677523974487049/625) * (u ^ 16 * v ^ 1) + (157474732196698360485948571/300) * (u ^ 17 * v ^ 0) := by
    rw [hu, hv]; unfold P_E1hi; ring
  rw [e]; positivity

lemma P_E1hi_c1 (w : ℝ) (h0 : (1/4) ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_E1hi w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (1/4) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (1/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E1hi w = (157474732196698360485948571/300) * (u ^ 0 * v ^ 17) + (34826970362246738062681220381/3750) * (u ^ 1 * v ^ 16) + (107950071925564574498655868729/1250) * (u ^ 2 * v ^ 15) + (1014539176413801422548437425456/1875) * (u ^ 3 * v ^ 14) + (18445905052840690994527135761571/7500) * (u ^ 4 * v ^ 13) + (418664659982822698738368814833/50) * (u ^ 5 * v ^ 12) + (13616622952658390428567500682273/625) * (u ^ 6 * v ^ 11) + (82436982537398733695843110448578/1875) * (u ^ 7 * v ^ 10) + (130361174402653743368041550404088/1875) * (u ^ 8 * v ^ 9) + (162463602161529401424183963992176/1875) * (u ^ 9 * v ^ 8) + (159714454938032333164459966296928/1875) * (u ^ 10 * v ^ 7) + (123302352076474011460329327882304/1875) * (u ^ 11 * v ^ 6) + (24644347681632605183568165579584/625) * (u ^ 12 * v ^ 5) + (33748798167183348680968098345856/1875) * (u ^ 13 * v ^ 4) + (11338348857977498683039381827328/1875) * (u ^ 14 * v ^ 3) + (2644373197942485162235413780992/1875) * (u ^ 15 * v ^ 2) + (382582258034562146471036329984/1875) * (u ^ 16 * v ^ 1) + (25872396267116755723215601664/1875) * (u ^ 17 * v ^ 0) := by
    rw [hu, hv]; unfold P_E1hi; ring
  rw [e]; positivity

lemma P_E1hi_nonneg (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ (1/2)) : 0 ≤ P_E1hi w := by
  rcases le_total w (1/4) with h | h
  · exact P_E1hi_c0 w h0 h
  have hprev := h; clear h
  exact P_E1hi_c1 w hprev h1

def P_N2a (w : ℝ) : ℝ :=
  (-1249366413) + 25859036856 * w ^ 1 + 12164435802 * w ^ 2 + (-1008104754) * w ^ 3 + (-4114137819/8) * w ^ 4 + (407712541/4) * w ^ 5 + (-32482579/4) * w ^ 6 + (670823/2) * w ^ 7 + (-7131) * w ^ 8 + 62 * w ^ 9

lemma P_N2a_c0 (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_N2a w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (1/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (3/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N2a w = (932234696407/64) * (u ^ 0 * v ^ 9) + (10760712372771/64) * (u ^ 1 * v ^ 8) + (26582653496749/32) * (u ^ 2 * v ^ 7) + 2328900429193 * (u ^ 3 * v ^ 6) + (65736544363265/16) * (u ^ 4 * v ^ 5) + (151994499718725/32) * (u ^ 5 * v ^ 4) + (115496379224343/32) * (u ^ 6 * v ^ 3) + (3484175324991/2) * (u ^ 7 * v ^ 2) + (31070258069469/64) * (u ^ 8 * v ^ 1) + (3813785986803/64) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N2a; ring
  rw [e]; positivity

lemma P_N2a_nonneg (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_N2a w := by
  exact P_N2a_c0 w h0 h1

def P_N2b (w : ℝ) : ℝ :=
  2143564370600 + (-2571782139473) * w ^ 1 + (13996506127335307/800) * w ^ 2 + (2867105165726857/100) * w ^ 3 + (2446149916395621/400) * w ^ 4 + (-832097597227127/400) * w ^ 5 + (-1162592972429699/6400) * w ^ 6 + (335670757786861/3200) * w ^ 7 + (-46621193789099/3200) * w ^ 8 + (1718645903463/1600) * w ^ 9 + (-38024133611/800) * w ^ 10 + (508992431/400) * w ^ 11 + (-95521/5) * w ^ 12 + 124 * w ^ 13

lemma P_N2b_c0 (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_N2b w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (1/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (3/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N2b w = (1869945346237375447/204800) * (u ^ 0 * v ^ 13) + (32257841584374324907/204800) * (u ^ 1 * v ^ 12) + (12747664524719589151/10240) * (u ^ 2 * v ^ 11) + (608766834265222544893/102400) * (u ^ 3 * v ^ 10) + (3912749535591105833399/204800) * (u ^ 4 * v ^ 9) + (357262706325880661709/8192) * (u ^ 5 * v ^ 8) + (116425124623958697607/1600) * (u ^ 6 * v ^ 7) + (4603230004712379125587/51200) * (u ^ 7 * v ^ 6) + (16859785533058903543717/204800) * (u ^ 8 * v ^ 5) + (11308286096917795966453/204800) * (u ^ 9 * v ^ 4) + (1351156762142568427021/51200) * (u ^ 10 * v ^ 3) + (174429754041161215801/20480) * (u ^ 11 * v ^ 2) + (340969851749154969773/204800) * (u ^ 12 * v ^ 1) + (30508332236045318107/204800) * (u ^ 13 * v ^ 0) := by
    rw [hu, hv]; unfold P_N2b; ring
  rw [e]; positivity

lemma P_N2b_nonneg (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_N2b w := by
  exact P_N2b_c0 w h0 h1

def P_E2a (w : ℝ) : ℝ :=
  (-3917324013) + 11831552616 * w ^ 1 + 10541502708 * w ^ 2 + 232099866 * w ^ 3 + (-5607691803/8) * w ^ 4 + (461737813/4) * w ^ 5 + (-8651062) * w ^ 6 + (692681/2) * w ^ 7 + (-7224) * w ^ 8 + 62 * w ^ 9

lemma P_E2a_c0 (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_E2a w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (1/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (3/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E2a w = (295840332451/64) * (u ^ 0 * v ^ 9) + (4085355831099/64) * (u ^ 1 * v ^ 8) + (22670970177053/64) * (u ^ 2 * v ^ 7) + (69099680243449/64) * (u ^ 3 * v ^ 6) + (129983379086759/64) * (u ^ 4 * v ^ 5) + (158212461657219/64) * (u ^ 5 * v ^ 4) + (125454563766687/64) * (u ^ 6 * v ^ 3) + (62778191340339/64) * (u ^ 7 * v ^ 2) + (9023608004637/32) * (u ^ 8 * v ^ 1) + (1138140152043/32) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E2a; ring
  rw [e]; positivity

lemma P_E2a_nonneg (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_E2a w := by
  exact P_E2a_c0 w h0 h1

def P_E2b (w : ℝ) : ℝ :=
  930506210600 + (-5841349825073) * w ^ 1 + (3484837473809707/800) * w ^ 2 + (1756319794599127/100) * w ^ 3 + (1400078540539977/200) * w ^ 4 + (-493056208379057/400) * w ^ 5 + (-2597979037219523/6400) * w ^ 6 + (420137899299013/3200) * w ^ 7 + (-6548704579921/400) * w ^ 8 + (1840657475361/1600) * w ^ 9 + (-1237792972/25) * w ^ 10 + (520640951/400) * w ^ 11 + (-96451/5) * w ^ 12 + 124 * w ^ 13

lemma P_E2b_c0 (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_E2b w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (1/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (3/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E2b w = (345675475258199971/204800) * (u ^ 0 * v ^ 13) + (7512401171674452067/204800) * (u ^ 1 * v ^ 12) + (71246928477621331127/204800) * (u ^ 2 * v ^ 11) + (78487905385750657039/40960) * (u ^ 3 * v ^ 10) + (88248698224007956967/12800) * (u ^ 4 * v ^ 9) + (882410102597527778283/51200) * (u ^ 5 * v ^ 8) + (634376240190182068427/20480) * (u ^ 6 * v ^ 7) + (833817192081192817663/20480) * (u ^ 7 * v ^ 6) + (8044123266456879030307/204800) * (u ^ 8 * v ^ 5) + (1128394758966205962911/40960) * (u ^ 9 * v ^ 4) + (112115781158358115459/8192) * (u ^ 10 * v ^ 3) + (935770360782514555759/204800) * (u ^ 11 * v ^ 2) + (3769510421242228021/4096) * (u ^ 12 * v ^ 1) + (8659539500392421267/102400) * (u ^ 13 * v ^ 0) := by
    rw [hu, hv]; unfold P_E2b; ring
  rw [e]; positivity

lemma P_E2b_nonneg (w : ℝ) (h0 : (1/2) ≤ w) (h1 : w ≤ (3/2)) : 0 ≤ P_E2b w := by
  exact P_E2b_c0 w h0 h1

def P_N3a0 (w : ℝ) : ℝ :=
  (-1185366413) + 25839836856 * w ^ 1 + 12166835802 * w ^ 2 + (-1008264754) * w ^ 3 + (-4114089819/8) * w ^ 4 + (407712061/4) * w ^ 5 + (-32482575/4) * w ^ 6 + (670823/2) * w ^ 7 + (-7131) * w ^ 8 + 62 * w ^ 9

lemma P_N3a0_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_N3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a0 w = (30530813705696/3814697265625) * (u ^ 0 * v ^ 9) + (600075691778664/3814697265625) * (u ^ 1 * v ^ 8) + (3986438513984256/3814697265625) * (u ^ 2 * v ^ 7) + (11375400940896914/3814697265625) * (u ^ 3 * v ^ 6) + (14460552040962096/3814697265625) * (u ^ 4 * v ^ 5) + (9817147577748196/3814697265625) * (u ^ 5 * v ^ 4) + (3860197758812864/3814697265625) * (u ^ 6 * v ^ 3) + (886617413232256/3814697265625) * (u ^ 7 * v ^ 2) + (110859547390464/3814697265625) * (u ^ 8 * v ^ 1) + (5848281668096/3814697265625) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a0; ring
  rw [e]; positivity

lemma P_N3a0_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_N3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a0 w = (11422425133/262144) * (u ^ 0 * v ^ 9) + (66411193461/262144) * (u ^ 1 * v ^ 8) + (40534519433/65536) * (u ^ 2 * v ^ 7) + (54467209069/65536) * (u ^ 3 * v ^ 6) + (89046963691/131072) * (u ^ 4 * v ^ 5) + (46249765851/131072) * (u ^ 5 * v ^ 4) + (7689734557/65536) * (u ^ 6 * v ^ 3) + (1589338905/65536) * (u ^ 7 * v ^ 2) + (745211493/262144) * (u ^ 8 * v ^ 1) + (37915837/262144) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a0; ring
  rw [e]; positivity

lemma P_N3a0_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_N3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a0 w = (19412908544/19683) * (u ^ 0 * v ^ 9) + (10794904064/2187) * (u ^ 1 * v ^ 8) + (22792668800/2187) * (u ^ 2 * v ^ 7) + (79989579200/6561) * (u ^ 3 * v ^ 6) + (19124934052/2187) * (u ^ 4 * v ^ 5) + (8772801376/2187) * (u ^ 5 * v ^ 4) + (7723034534/6561) * (u ^ 6 * v ^ 3) + (458863448/2187) * (u ^ 7 * v ^ 2) + (42275528/2187) * (u ^ 8 * v ^ 1) + (14280320/19683) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a0; ring
  rw [e]; positivity

lemma P_N3a0_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_N3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a0 w = (3743500206080/19683) * (u ^ 0 * v ^ 9) + (1908806254592/2187) * (u ^ 1 * v ^ 8) + (3209204989952/2187) * (u ^ 2 * v ^ 7) + (6799928139776/6561) * (u ^ 3 * v ^ 6) + (1505147121664/2187) * (u ^ 4 * v ^ 5) + (4493572761088/2187) * (u ^ 5 * v ^ 4) + (23706227717120/6561) * (u ^ 6 * v ^ 3) + (6718467130400/2187) * (u ^ 7 * v ^ 2) + (2841655030256/2187) * (u ^ 8 * v ^ 1) + (4378849120586/19683) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a0; ring
  rw [e]; positivity

lemma P_N3a0_c4 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a0 w = 4378849120586 * (u ^ 0 * v ^ 9) + 44021224356264 * (u ^ 1 * v ^ 8) + 196031849879712 * (u ^ 2 * v ^ 7) + 507595363851392 * (u ^ 3 * v ^ 6) + 842394702953472 * (u ^ 4 * v ^ 5) + 929405826420736 * (u ^ 5 * v ^ 4) + 681834331504640 * (u ^ 6 * v ^ 3) + 320797746921472 * (u ^ 7 * v ^ 2) + 87851676991488 * (u ^ 8 * v ^ 1) + 10671248900096 * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a0; ring
  rw [e]; positivity

lemma P_N3a0_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3a0 w := by
  rcases le_total w 14 with h | h
  · exact P_N3a0_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_N3a0_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_N3a0_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_N3a0_c3 w hprev h
  have hprev := h; clear h
  exact P_N3a0_c4 w hprev h1

def P_N3b0 (w : ℝ) : ℝ :=
  (-24715170537/32) + (192093322413/8) * w ^ 1 + (44090920851/4) * w ^ 2 + (-3831944925/4) * w ^ 3 + (-913982209/2) * w ^ 4 + 91510123 * w ^ 5 + (-29251135/4) * w ^ 6 + 302496 * w ^ 7 + (-6437) * w ^ 8 + 56 * w ^ 9

lemma P_N3b0_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_N3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b0 w = (28219486352016/3814697265625) * (u ^ 0 * v ^ 9) + (551258466038844/3814697265625) * (u ^ 1 * v ^ 8) + (3643908979651926/3814697265625) * (u ^ 2 * v ^ 7) + (10358909425420194/3814697265625) * (u ^ 3 * v ^ 6) + (13146601498433216/3814697265625) * (u ^ 4 * v ^ 5) + (8917357626628016/3814697265625) * (u ^ 5 * v ^ 4) + (3504532553778544/3814697265625) * (u ^ 6 * v ^ 3) + (804637130622176/3814697265625) * (u ^ 7 * v ^ 2) + (100582047073744/3814697265625) * (u ^ 8 * v ^ 1) + (5304963455216/3814697265625) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b0; ring
  rw [e]; positivity

lemma P_N3b0_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_N3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b0 w = (331560215951/8388608) * (u ^ 0 * v ^ 9) + (1927294424023/8388608) * (u ^ 1 * v ^ 8) + (1176082005959/2097152) * (u ^ 2 * v ^ 7) + (1579988058571/2097152) * (u ^ 3 * v ^ 6) + (2582485521457/4194304) * (u ^ 4 * v ^ 5) + (1340949636961/4194304) * (u ^ 5 * v ^ 4) + (222880495227/2097152) * (u ^ 6 * v ^ 3) + (46046853591/2097152) * (u ^ 7 * v ^ 2) + (21579591687/8388608) * (u ^ 8 * v ^ 1) + (1097270751/8388608) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b0; ring
  rw [e]; positivity

lemma P_N3b0_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_N3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b0 w = (5852110672/6561) * (u ^ 0 * v ^ 9) + (9753562064/2187) * (u ^ 1 * v ^ 8) + (20566275424/2187) * (u ^ 2 * v ^ 7) + (8003557648/729) * (u ^ 3 * v ^ 6) + (17171044528/2187) * (u ^ 4 * v ^ 5) + (7841364512/2187) * (u ^ 5 * v ^ 4) + (2284865186/2187) * (u ^ 6 * v ^ 3) + (402080726/2187) * (u ^ 7 * v ^ 2) + (35917324/2187) * (u ^ 8 * v ^ 1) + (3744736/6561) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b0; ring
  rw [e]; positivity

lemma P_N3b0_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (315/16)) : 0 ≤ P_N3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (315/16) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b0 w = (502609957879808/6561) * (u ^ 0 * v ^ 9) + (1093715904954368/2187) * (u ^ 1 * v ^ 8) + (3053278807982080/2187) * (u ^ 2 * v ^ 7) + (4724694961881088/2187) * (u ^ 3 * v ^ 6) + (4391438452326400/2187) * (u ^ 4 * v ^ 5) + (2498895718891520/2187) * (u ^ 5 * v ^ 4) + (295152749714432/729) * (u ^ 6 * v ^ 3) + (233093690384384/2187) * (u ^ 7 * v ^ 2) + (65318768233072/2187) * (u ^ 8 * v ^ 1) + (37891962967688/6561) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b0; ring
  rw [e]; positivity

lemma P_N3b0_c4 (w : ℝ) (h0 : (315/16) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_N3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (315/16) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b0 w = (37891962967688/6561) * (u ^ 0 * v ^ 9) + (162033009573056/2187) * (u ^ 1 * v ^ 8) + (1006807621104256/2187) * (u ^ 2 * v ^ 7) + (3549951078896128/2187) * (u ^ 3 * v ^ 6) + (7653857667330304/2187) * (u ^ 4 * v ^ 5) + (10506034903150592/2187) * (u ^ 5 * v ^ 4) + (1028814201743360/243) * (u ^ 6 * v ^ 3) + (5091828207411200/2187) * (u ^ 7 * v ^ 2) + (1595165597685760/2187) * (u ^ 8 * v ^ 1) + (653826471673856/6561) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b0; ring
  rw [e]; positivity

lemma P_N3b0_c5 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b0 w = 3831014482464 * (u ^ 0 * v ^ 9) + 38771870389080 * (u ^ 1 * v ^ 8) + 173636731478400 * (u ^ 2 * v ^ 7) + 451785247793280 * (u ^ 3 * v ^ 6) + 752891413213184 * (u ^ 4 * v ^ 5) + 833639706902528 * (u ^ 5 * v ^ 4) + 613483834310656 * (u ^ 6 * v ^ 3) + 289424193093632 * (u ^ 7 * v ^ 2) + 79448844009472 * (u ^ 8 * v ^ 1) + 9670819315712 * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b0; ring
  rw [e]; positivity

lemma P_N3b0_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3b0 w := by
  rcases le_total w 14 with h | h
  · exact P_N3b0_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_N3b0_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_N3b0_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (315/16) with h | h
  · exact P_N3b0_c3 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_N3b0_c4 w hprev h
  have hprev := h; clear h
  exact P_N3b0_c5 w hprev h1

def P_E3a0 (w : ℝ) : ℝ :=
  (-3853324013) + 11812352616 * w ^ 1 + 10543902708 * w ^ 2 + 231939866 * w ^ 3 + (-5607643803/8) * w ^ 4 + (461737333/4) * w ^ 5 + (-8651061) * w ^ 6 + (692681/2) * w ^ 7 + (-7224) * w ^ 8 + 62 * w ^ 9

lemma P_E3a0_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_E3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a0 w = (3646153648792/762939453125) * (u ^ 0 * v ^ 9) + (81584874839448/762939453125) * (u ^ 1 * v ^ 8) + (608084133084822/762939453125) * (u ^ 2 * v ^ 7) + (1898066826206488/762939453125) * (u ^ 3 * v ^ 6) + (2506070554187712/762939453125) * (u ^ 4 * v ^ 5) + (1734943691952692/762939453125) * (u ^ 5 * v ^ 4) + (690241571136448/762939453125) * (u ^ 6 * v ^ 3) + (159773498137472/762939453125) * (u ^ 7 * v ^ 2) + (20088378290688/762939453125) * (u ^ 8 * v ^ 1) + (1064145306112/762939453125) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a0; ring
  rw [e]; positivity

lemma P_E3a0_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_E3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a0 w = (10392044005/262144) * (u ^ 0 * v ^ 9) + (60681300621/262144) * (u ^ 1 * v ^ 8) + (37178130905/65536) * (u ^ 2 * v ^ 7) + (50117658445/65536) * (u ^ 3 * v ^ 6) + (82151035939/131072) * (u ^ 4 * v ^ 5) + (42759559059/131072) * (u ^ 5 * v ^ 4) + (7122016189/65536) * (u ^ 6 * v ^ 3) + (1474186665/65536) * (u ^ 7 * v ^ 2) + (692093565/262144) * (u ^ 8 * v ^ 1) + (35251573/262144) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a0; ring
  rw [e]; positivity

lemma P_E3a0_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_E3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a0 w = (18048805376/19683) * (u ^ 0 * v ^ 9) + (10052444672/2187) * (u ^ 1 * v ^ 8) + (21256774016/2187) * (u ^ 2 * v ^ 7) + (74698520000/6561) * (u ^ 3 * v ^ 6) + (17878638532/2187) * (u ^ 4 * v ^ 5) + (8205353104/2187) * (u ^ 5 * v ^ 4) + (7217716856/6561) * (u ^ 6 * v ^ 3) + (426842006/2187) * (u ^ 7 * v ^ 2) + (38672360/2187) * (u ^ 8 * v ^ 1) + (12622424/19683) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a0; ring
  rw [e]; positivity

lemma P_E3a0_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (315/16)) : 0 ≤ P_E3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (315/16) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a0 w = (1694153071132672/19683) * (u ^ 0 * v ^ 9) + (1257107668074496/2187) * (u ^ 1 * v ^ 8) + (3632471656628224/2187) * (u ^ 2 * v ^ 7) + (17819920898719744/6561) * (u ^ 3 * v ^ 6) + (6062224551378944/2187) * (u ^ 4 * v ^ 5) + (4066456114061312/2187) * (u ^ 5 * v ^ 4) + (5677758730365952/6561) * (u ^ 6 * v ^ 3) + (661169671093120/2187) * (u ^ 7 * v ^ 2) + (174530828331280/2187) * (u ^ 8 * v ^ 1) + (228108815277322/19683) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a0; ring
  rw [e]; positivity

lemma P_E3a0_c4 (w : ℝ) (h0 : (315/16) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_E3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (315/16) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a0 w = (228108815277322/19683) * (u ^ 0 * v ^ 9) + (281686802223364/2187) * (u ^ 1 * v ^ 8) + (1518417462229792/2187) * (u ^ 2 * v ^ 7) + (14545383758355136/6561) * (u ^ 3 * v ^ 6) + (9800237094126272/2187) * (u ^ 4 * v ^ 5) + (12892891401195392/2187) * (u ^ 5 * v ^ 4) + (33118179798871552/6561) * (u ^ 6 * v ^ 3) + (5948259630257152/2187) * (u ^ 7 * v ^ 2) + (1835950523279872/2187) * (u ^ 8 * v ^ 1) + (2232402151687168/19683) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a0; ring
  rw [e]; positivity

lemma P_E3a0_c5 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3a0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a0 w = 4360160452514 * (u ^ 0 * v ^ 9) + 43887361593024 * (u ^ 1 * v ^ 8) + 195619554350304 * (u ^ 2 * v ^ 7) + 506887790678528 * (u ^ 3 * v ^ 6) + 841664193444864 * (u ^ 4 * v ^ 5) + 928952260808704 * (u ^ 5 * v ^ 4) + 681677557858304 * (u ^ 6 * v ^ 3) + 320774481117184 * (u ^ 7 * v ^ 2) + 87851676991488 * (u ^ 8 * v ^ 1) + 10671248900096 * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a0; ring
  rw [e]; positivity

lemma P_E3a0_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3a0 w := by
  rcases le_total w 14 with h | h
  · exact P_E3a0_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_E3a0_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_E3a0_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (315/16) with h | h
  · exact P_E3a0_c3 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_E3a0_c4 w hprev h
  have hprev := h; clear h
  exact P_E3a0_c5 w hprev h1

def P_E3b0 (w : ℝ) : ℝ :=
  (-110819189337/32) + (85319891283/8) * w ^ 1 + (303540439401/32) * w ^ 2 + (1767724671/8) * w ^ 3 + (-1269115849/2) * w ^ 4 + 104359141 * w ^ 5 + (-62539655/8) * w ^ 6 + (625791/2) * w ^ 7 + (-13051/2) * w ^ 8 + 56 * w ^ 9

lemma P_E3b0_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_E3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b0 w = (16444922357028/3814697265625) * (u ^ 0 * v ^ 9) + (367885041578952/3814697265625) * (u ^ 1 * v ^ 8) + (2742245930029233/3814697265625) * (u ^ 2 * v ^ 7) + (8563053978328077/3814697265625) * (u ^ 3 * v ^ 6) + (11308140848837228/3814697265625) * (u ^ 4 * v ^ 5) + (7829350520497028/3814697265625) * (u ^ 5 * v ^ 4) + (3115051676382052/3814697265625) * (u ^ 6 * v ^ 3) + (721076193215108/3814697265625) * (u ^ 7 * v ^ 2) + (90661916346352/3814697265625) * (u ^ 8 * v ^ 1) + (4802607207728/3814697265625) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b0; ring
  rw [e]; positivity

lemma P_E3b0_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_E3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b0 w = (300162950483/8388608) * (u ^ 0 * v ^ 9) + (1752697524811/8388608) * (u ^ 1 * v ^ 8) + (1073808050351/2097152) * (u ^ 2 * v ^ 7) + (1447447555147/2097152) * (u ^ 3 * v ^ 6) + (2372340418453/4194304) * (u ^ 4 * v ^ 5) + (1234580972581/4194304) * (u ^ 5 * v ^ 4) + (205576431771/2097152) * (u ^ 6 * v ^ 3) + (42536427807/2097152) * (u ^ 7 * v ^ 2) + (19959934299/8388608) * (u ^ 8 * v ^ 1) + (1016010435/8388608) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b0; ring
  rw [e]; positivity

lemma P_E3b0_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_E3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b0 w = (5418722320/6561) * (u ^ 0 * v ^ 9) + (9045606704/2187) * (u ^ 1 * v ^ 8) + (19100838916/2187) * (u ^ 2 * v ^ 7) + (826900940/81) * (u ^ 3 * v ^ 6) + (15979209796/2187) * (u ^ 4 * v ^ 5) + (7297713596/2187) * (u ^ 5 * v ^ 4) + (2123118173/2187) * (u ^ 6 * v ^ 3) + (371255657/2187) * (u ^ 7 * v ^ 2) + (32441536/2187) * (u ^ 8 * v ^ 1) + (3210988/6561) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b0; ring
  rw [e]; positivity

lemma P_E3b0_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (627/32)) : 0 ≤ P_E3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (627/32) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b0 w = (220657415165575168/6561) * (u ^ 0 * v ^ 9) + (564010174688264192/2187) * (u ^ 1 * v ^ 8) + (1904526245358469120/2187) * (u ^ 2 * v ^ 7) + (1237351830346792960/729) * (u ^ 3 * v ^ 6) + (4594946364503228416/2187) * (u ^ 4 * v ^ 5) + (3739185827905273856/2187) * (u ^ 5 * v ^ 4) + (1996133841683296256/2187) * (u ^ 6 * v ^ 3) + (672573095591744000/2187) * (u ^ 7 * v ^ 2) + (129514536057970768/2187) * (u ^ 8 * v ^ 1) + (32546610297853480/6561) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b0; ring
  rw [e]; positivity

lemma P_E3b0_c4 (w : ℝ) (h0 : (627/32) ≤ w) (h1 : w ≤ (315/16)) : 0 ≤ P_E3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (627/32) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (315/16) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b0 w = (32546610297853480/6561) * (u ^ 0 * v ^ 9) + (65765125729150112/2187) * (u ^ 1 * v ^ 8) + (162577812961178752/2187) * (u ^ 2 * v ^ 7) + (22744684980841472/243) * (u ^ 3 * v ^ 6) + (130529723598849280/2187) * (u ^ 4 * v ^ 5) + (35712034627871744/2187) * (u ^ 5 * v ^ 4) + (12913591144564736/2187) * (u ^ 6 * v ^ 3) + (22503220508426240/2187) * (u ^ 7 * v ^ 2) + (15114661355370496/2187) * (u ^ 8 * v ^ 1) + (9906340399046656/6561) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b0; ring
  rw [e]; positivity

lemma P_E3b0_c5 (w : ℝ) (h0 : (315/16) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_E3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (315/16) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b0 w = (19348321091888/6561) * (u ^ 0 * v ^ 9) + (115093243907576/2187) * (u ^ 1 * v ^ 8) + (848425586080000/2187) * (u ^ 2 * v ^ 7) + (3238995726804352/2187) * (u ^ 3 * v ^ 6) + (7263484829131264/2187) * (u ^ 4 * v ^ 5) + (10182192546906368/2187) * (u ^ 5 * v ^ 4) + (3027511816245248/729) * (u ^ 6 * v ^ 3) + (5030873923844096/2187) * (u ^ 7 * v ^ 2) + (1583183829323776/2187) * (u ^ 8 * v ^ 1) + (650771076884480/6561) * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b0; ring
  rw [e]; positivity

lemma P_E3b0_c6 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3b0 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b0 w = 3813111778620 * (u ^ 0 * v ^ 9) + 38643741179412 * (u ^ 1 * v ^ 8) + 173242407060192 * (u ^ 2 * v ^ 7) + 451109032415808 * (u ^ 3 * v ^ 6) + 752193787068416 * (u ^ 4 * v ^ 5) + 833206857678848 * (u ^ 5 * v ^ 4) + 613334318546944 * (u ^ 6 * v ^ 3) + 289402017873920 * (u ^ 7 * v ^ 2) + 79448844009472 * (u ^ 8 * v ^ 1) + 9670819315712 * (u ^ 9 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b0; ring
  rw [e]; positivity

lemma P_E3b0_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3b0 w := by
  rcases le_total w 14 with h | h
  · exact P_E3b0_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_E3b0_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_E3b0_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (627/32) with h | h
  · exact P_E3b0_c3 w hprev h
  have hprev := h; clear h
  rcases le_total w (315/16) with h | h
  · exact P_E3b0_c4 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_E3b0_c5 w hprev h
  have hprev := h; clear h
  exact P_E3b0_c6 w hprev h1

def P_N3a1 (w : ℝ) : ℝ :=
  (-237105913849483/200000) + (1291930201278093/50000) * w ^ 1 + (304122247388363/25000) * w ^ 2 + (-50469192191879/50000) * w ^ 3 + (-25721593961461/50000) * w ^ 4 + (2549252259539/25000) * w ^ 5 + (-8114890321/1000) * w ^ 6 + (834278249/2500) * w ^ 7 + (-21813739/3125) * w ^ 8 + (173258/3125) * w ^ 9 + (18/125) * w ^ 10 + (-4/3125) * w ^ 11

lemma P_N3a1_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_N3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a1 w = (381566870936594944/7450580596923828125) * (u ^ 0 * v ^ 11) + (8262207787590241184/7450580596923828125) * (u ^ 1 * v ^ 10) + (13038004549806825984/1490116119384765625) * (u ^ 2 * v ^ 9) + (49840905633272071352/1490116119384765625) * (u ^ 3 * v ^ 8) + (102889454847581982504/1490116119384765625) * (u ^ 4 * v ^ 7) + (625391526906738464628/7450580596923828125) * (u ^ 5 * v ^ 6) + (473339169169736147728/7450580596923828125) * (u ^ 6 * v ^ 5) + (45924428322928794904/1490116119384765625) * (u ^ 7 * v ^ 4) + (14310177086969998352/1490116119384765625) * (u ^ 8 * v ^ 3) + (2774272495429183584/1490116119384765625) * (u ^ 9 * v ^ 2) + (1525136107373972384/7450580596923828125) * (u ^ 10 * v ^ 1) + (72750874197731744/7450580596923828125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a1; ring
  rw [e]; positivity

lemma P_N3a1_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_N3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a1 w = (2273464818679117/838860800000) * (u ^ 0 * v ^ 11) + (3551869618696211/167772160000) * (u ^ 1 * v ^ 10) + (60941074257159723/838860800000) * (u ^ 2 * v ^ 9) + (121004784970590833/838860800000) * (u ^ 3 * v ^ 8) + (15424354801608109/83886080000) * (u ^ 4 * v ^ 7) + (66227405847593227/419430400000) * (u ^ 5 * v ^ 6) + (39121377318981723/419430400000) * (u ^ 6 * v ^ 5) + (15926130138990129/419430400000) * (u ^ 7 * v ^ 4) + (8780466435063329/838860800000) * (u ^ 8 * v ^ 3) + (1565552146703451/838860800000) * (u ^ 9 * v ^ 2) + (162975208429807/838860800000) * (u ^ 10 * v ^ 1) + (7525115692637/838860800000) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a1; ring
  rw [e]; positivity

lemma P_N3a1_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_N3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a1 w = (240803702164384/553584375) * (u ^ 0 * v ^ 11) + (1686453494078624/553584375) * (u ^ 1 * v ^ 10) + (5193897736496992/553584375) * (u ^ 2 * v ^ 9) + (3088804627159216/184528125) * (u ^ 3 * v ^ 8) + (3542115998406632/184528125) * (u ^ 4 * v ^ 7) + (2740034410073872/184528125) * (u ^ 5 * v ^ 6) + (1459178072314684/184528125) * (u ^ 6 * v ^ 5) + (534631529761448/184528125) * (u ^ 7 * v ^ 4) + (131389164282184/184528125) * (u ^ 8 * v ^ 3) + (60777182812192/553584375) * (u ^ 9 * v ^ 2) + (5068174229024/553584375) * (u ^ 10 * v ^ 1) + (176939317888/553584375) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a1; ring
  rw [e]; positivity

lemma P_N3a1_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_N3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a1 w = (742137288774909952/553584375) * (u ^ 0 * v ^ 11) + (4890021860281942016/553584375) * (u ^ 1 * v ^ 10) + (13280223810549710848/553584375) * (u ^ 2 * v ^ 9) + (6302010736423469056/184528125) * (u ^ 3 * v ^ 8) + (5503824065522696192/184528125) * (u ^ 4 * v ^ 7) + (5816625267831586816/184528125) * (u ^ 5 * v ^ 6) + (10944146185569845248/184528125) * (u ^ 6 * v ^ 5) + (16068074675563179008/184528125) * (u ^ 7 * v ^ 4) + (14379170747152612864/184528125) * (u ^ 8 * v ^ 3) + (22990079920404653248/553584375) * (u ^ 9 * v ^ 2) + (6804227689956737216/553584375) * (u ^ 10 * v ^ 1) + (867777963874812436/553584375) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a1; ring
  rw [e]; positivity

lemma P_N3a1_c4 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3a1 w = (867777963874812436/3125) * (u ^ 0 * v ^ 11) + (10459334240178336656/3125) * (u ^ 1 * v ^ 10) + (57162842281330012032/3125) * (u ^ 2 * v ^ 9) + (187007286171936229888/3125) * (u ^ 3 * v ^ 8) + (406956834515179404288/3125) * (u ^ 4 * v ^ 7) + (618625558698131582976/3125) * (u ^ 5 * v ^ 6) + (134077718304271794176/625) * (u ^ 6 * v ^ 5) + (517963419269068095488/3125) * (u ^ 7 * v ^ 4) + (279655746578940952576/3125) * (u ^ 8 * v ^ 3) + (100498840201564520448/3125) * (u ^ 9 * v ^ 2) + (21637164360997535744/3125) * (u ^ 10 * v ^ 1) + (2114518640802922496/3125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3a1; ring
  rw [e]; positivity

lemma P_N3a1_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3a1 w := by
  rcases le_total w 14 with h | h
  · exact P_N3a1_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_N3a1_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_N3a1_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_N3a1_c3 w hprev h
  have hprev := h; clear h
  exact P_N3a1_c4 w hprev h1

def P_N3b1 (w : ℝ) : ℝ :=
  (-154502447105733/200000) + (1200521623559343/50000) * w ^ 1 + (275519607657113/25000) * w ^ 2 + (-47955266054379/50000) * w ^ 3 + (-22858087817711/50000) * w ^ 4 + (2288804953289/25000) * w ^ 5 + (-7307030321/1000) * w ^ 6 + (751989499/2500) * w ^ 7 + (-19644989/3125) * w ^ 8 + (154508/3125) * w ^ 9 + (18/125) * w ^ 10 + (-4/3125) * w ^ 11

lemma P_N3b1_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_N3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b1 w = (352675279015594944/7450580596923828125) * (u ^ 0 * v ^ 11) + (7594209282000491184/7450580596923828125) * (u ^ 1 * v ^ 10) + (11931816266892700984/1490116119384765625) * (u ^ 2 * v ^ 9) + (45464986108569071352/1490116119384765625) * (u ^ 3 * v ^ 8) + (93665797078045357504/1490116119384765625) * (u ^ 4 * v ^ 7) + (568589245011055214628/7450580596923828125) * (u ^ 5 * v ^ 6) + (429974223547191647728/7450580596923828125) * (u ^ 6 * v ^ 5) + (41691676713431544904/1490116119384765625) * (u ^ 7 * v ^ 4) + (12985418910541998352/1490116119384765625) * (u ^ 8 * v ^ 3) + (2516575991788183584/1490116119384765625) * (u ^ 9 * v ^ 2) + (1383084398092972384/7450580596923828125) * (u ^ 10 * v ^ 1) + (65959396536731744/7450580596923828125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b1; ring
  rw [e]; positivity

lemma P_N3b1_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_N3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b1 w = (2061231141772867/838860800000) * (u ^ 0 * v ^ 11) + (3219646439522461/167772160000) * (u ^ 1 * v ^ 10) + (55229978098715973/838860800000) * (u ^ 2 * v ^ 9) + (109642939842759583/838860800000) * (u ^ 3 * v ^ 8) + (13973213457861859/83886080000) * (u ^ 4 * v ^ 7) + (59983638554749477/419430400000) * (u ^ 5 * v ^ 6) + (35424595579037973/419430400000) * (u ^ 6 * v ^ 5) + (14417187042758879/419430400000) * (u ^ 7 * v ^ 4) + (7945921751132079/838860800000) * (u ^ 8 * v ^ 3) + (1416187436159701/838860800000) * (u ^ 9 * v ^ 2) + (147354907461057/838860800000) * (u ^ 10 * v ^ 1) + (6799890486387/838860800000) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b1; ring
  rw [e]; positivity

lemma P_N3b1_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_N3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b1 w = (72532165188128/184528125) * (u ^ 0 * v ^ 11) + (507629368626208/184528125) * (u ^ 1 * v ^ 10) + (1561973108365664/184528125) * (u ^ 2 * v ^ 9) + (927768431453072/61509375) * (u ^ 3 * v ^ 8) + (1062138793485544/61509375) * (u ^ 4 * v ^ 7) + (819698102924624/61509375) * (u ^ 5 * v ^ 6) + (435064654388228/61509375) * (u ^ 6 * v ^ 5) + (158620773628816/61509375) * (u ^ 7 * v ^ 4) + (38678846760728/61509375) * (u ^ 8 * v ^ 3) + (17640151429064/184528125) * (u ^ 9 * v ^ 2) + (1425574493008/184528125) * (u ^ 10 * v ^ 1) + (46287639296/184528125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b1; ring
  rw [e]; positivity

lemma P_N3b1_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (315/16)) : 0 ≤ P_N3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (315/16) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b1 w = (397607793970728927232/184528125) * (u ^ 0 * v ^ 11) + (3389697494017485307904/184528125) * (u ^ 1 * v ^ 10) + (12824487820650424041472/184528125) * (u ^ 2 * v ^ 9) + (376772738103258382336/2460375) * (u ^ 3 * v ^ 8) + (13330485736603884978176/61509375) * (u ^ 4 * v ^ 7) + (504368939576851431424/2460375) * (u ^ 5 * v ^ 6) + (1614311936555313004544/12301875) * (u ^ 6 * v ^ 5) + (3520679580490492264448/61509375) * (u ^ 7 * v ^ 4) + (1100235990833425555456/61509375) * (u ^ 8 * v ^ 3) + (873079298498120059648/184528125) * (u ^ 9 * v ^ 2) + (211158427232320969088/184528125) * (u ^ 10 * v ^ 1) + (29656912499782177756/184528125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b1; ring
  rw [e]; positivity

lemma P_N3b1_c4 (w : ℝ) (h0 : (315/16) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_N3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (315/16) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b1 w = (29656912499782177756/184528125) * (u ^ 0 * v ^ 11) + (441293647762886941544/184528125) * (u ^ 1 * v ^ 10) + (3174431503803779784208/184528125) * (u ^ 2 * v ^ 9) + (4517775666120194869792/61509375) * (u ^ 3 * v ^ 8) + (12450179340339368982656/61509375) * (u ^ 4 * v ^ 7) + (4642622526610528886528/12301875) * (u ^ 5 * v ^ 6) + (29995833952040266020352/61509375) * (u ^ 6 * v ^ 5) + (26992292172524764906496/61509375) * (u ^ 7 * v ^ 4) + (16648775869609328198656/61509375) * (u ^ 8 * v ^ 3) + (20183266457520317335552/184528125) * (u ^ 9 * v ^ 2) + (4823251018852513796096/184528125) * (u ^ 10 * v ^ 1) + (517605400746948222976/184528125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b1; ring
  rw [e]; positivity

lemma P_N3b1_c5 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_N3b1 w = (758211036250412436/3125) * (u ^ 0 * v ^ 11) + (9190329591492736656/3125) * (u ^ 1 * v ^ 10) + (50474510086569612032/3125) * (u ^ 2 * v ^ 9) + (165837344806352229888/3125) * (u ^ 3 * v ^ 8) + (362253106463614604288/3125) * (u ^ 4 * v ^ 7) + (552508995686752382976/3125) * (u ^ 5 * v ^ 6) + (120102277265444274176/625) * (u ^ 6 * v ^ 5) + (465195285722264895488/3125) * (u ^ 7 * v ^ 4) + (251755659012604952576/3125) * (u ^ 8 * v ^ 3) + (90662910326313320448/3125) * (u ^ 9 * v ^ 2) + (19556425930840735744/3125) * (u ^ 10 * v ^ 1) + (1914432723926122496/3125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_N3b1; ring
  rw [e]; positivity

lemma P_N3b1_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_N3b1 w := by
  rcases le_total w 14 with h | h
  · exact P_N3b1_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_N3b1_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_N3b1_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (315/16) with h | h
  · exact P_N3b1_c3 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_N3b1_c4 w hprev h
  have hprev := h; clear h
  exact P_N3b1_c5 w hprev h1

def P_E3a1 (w : ℝ) : ℝ :=
  (-770628010391083/200000) + (590615504318433/50000) * w ^ 1 + (210862438890763/20000) * w ^ 2 + (722330690473/3125) * w ^ 3 + (-35058501358723/50000) * w ^ 4 + (2886585941423/25000) * w ^ 5 + (-27007492262/3125) * w ^ 6 + (4304990233/12500) * w ^ 7 + (-22072603/3125) * w ^ 8 + (172574/3125) * w ^ 9 + (456/3125) * w ^ 10 + (-4/3125) * w ^ 11

lemma P_E3a1_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_E3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a1 w = (227851884788721376/7450580596923828125) * (u ^ 0 * v ^ 11) + (5553692466039232736/7450580596923828125) * (u ^ 1 * v ^ 10) + (9683173008858027336/1490116119384765625) * (u ^ 2 * v ^ 9) + (39926346837243781808/1490116119384765625) * (u ^ 3 * v ^ 8) + (86296851914194432716/1490116119384765625) * (u ^ 4 * v ^ 7) + (539468401209424136712/7450580596923828125) * (u ^ 5 * v ^ 6) + (415693947903445630912/7450580596923828125) * (u ^ 6 * v ^ 5) + (40820910371987607016/1490116119384765625) * (u ^ 7 * v ^ 4) + (12828626085012145808/1490116119384765625) * (u ^ 8 * v ^ 3) + (2502671270253355536/1490116119384765625) * (u ^ 9 * v ^ 2) + (1382408225151151136/7450580596923828125) * (u ^ 10 * v ^ 1) + (66190237657378976/7450580596923828125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a1; ring
  rw [e]; positivity

lemma P_E3a1_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_E3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a1 w = (2068444926793093/838860800000) * (u ^ 0 * v ^ 11) + (16209738085524199/838860800000) * (u ^ 1 * v ^ 10) + (55788068828537427/838860800000) * (u ^ 2 * v ^ 9) + (111070476646746377/838860800000) * (u ^ 3 * v ^ 8) + (70960593899613113/419430400000) * (u ^ 4 * v ^ 7) + (61066438053732211/419430400000) * (u ^ 5 * v ^ 6) + (36140223312507843/419430400000) * (u ^ 6 * v ^ 5) + (14736607203453321/419430400000) * (u ^ 7 * v ^ 4) + (8136304717441721/838860800000) * (u ^ 8 * v ^ 3) + (1452527911496067/838860800000) * (u ^ 9 * v ^ 2) + (151377863651959/838860800000) * (u ^ 10 * v ^ 1) + (6996528786581/838860800000) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a1; ring
  rw [e]; positivity

lemma P_E3a1_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_E3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a1 w = (223888921170592/553584375) * (u ^ 0 * v ^ 11) + (1569785568881696/553584375) * (u ^ 1 * v ^ 10) + (4839977636507344/553584375) * (u ^ 2 * v ^ 9) + (576280868676272/36905625) * (u ^ 3 * v ^ 8) + (3307542138975896/184528125) * (u ^ 4 * v ^ 7) + (2560719814890592/184528125) * (u ^ 5 * v ^ 6) + (1364407911571576/184528125) * (u ^ 6 * v ^ 5) + (499829795762372/184528125) * (u ^ 7 * v ^ 4) + (122614929827536/184528125) * (u ^ 8 * v ^ 3) + (56383049615368/553584375) * (u ^ 9 * v ^ 2) + (925076948128/110716875) * (u ^ 10 * v ^ 1) + (156402234976/553584375) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a1; ring
  rw [e]; positivity

lemma P_E3a1_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_E3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a1 w = (655998519768776704/553584375) * (u ^ 0 * v ^ 11) + (833982443403870208/110716875) * (u ^ 1 * v ^ 10) + (10529508078483668992/553584375) * (u ^ 2 * v ^ 9) + (4186236657531879424/184528125) * (u ^ 3 * v ^ 8) + (2226215955191103488/184528125) * (u ^ 4 * v ^ 7) + (2243997261104103424/184528125) * (u ^ 5 * v ^ 6) + (8160309602966130688/184528125) * (u ^ 6 * v ^ 5) + (14528530346668903424/184528125) * (u ^ 7 * v ^ 4) + (2758604264021234432/36905625) * (u ^ 8 * v ^ 3) + (22556942795426130496/553584375) * (u ^ 9 * v ^ 2) + (6743074993251431024/553584375) * (u ^ 10 * v ^ 1) + (864074417933246788/553584375) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a1; ring
  rw [e]; positivity

lemma P_E3a1_c4 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3a1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3a1 w = (864074417933246788/3125) * (u ^ 0 * v ^ 11) + (10425399798603809216/3125) * (u ^ 1 * v ^ 10) + (57024381205180673664/3125) * (u ^ 2 * v ^ 9) + (186677138329965849088/3125) * (u ^ 3 * v ^ 8) + (406449944114876095488/3125) * (u ^ 4 * v ^ 7) + (618105950733771177984/3125) * (u ^ 5 * v ^ 6) + (670033013623547133952/3125) * (u ^ 6 * v ^ 5) + (103561360219874394112/625) * (u ^ 7 * v ^ 4) + (279615460939160092672/3125) * (u ^ 8 * v ^ 3) + (20098846011835809792/625) * (u ^ 9 * v ^ 2) + (21637164360997535744/3125) * (u ^ 10 * v ^ 1) + (2114518640802922496/3125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3a1; ring
  rw [e]; positivity

lemma P_E3a1_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3a1 w := by
  rcases le_total w 14 with h | h
  · exact P_E3a1_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_E3a1_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_E3a1_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_E3a1_c3 w hprev h
  have hprev := h; clear h
  exact P_E3a1_c4 w hprev h1

def P_E3b1 (w : ℝ) : ℝ :=
  (-692583141147333/200000) + (533247194037183/50000) * w ^ 1 + (47424289839097/5000) * w ^ 2 + (5504288470659/25000) * w ^ 3 + (-31738623814973/50000) * w ^ 4 + (2609706135173/25000) * w ^ 5 + (-195219834971/25000) * w ^ 6 + (3886927733/12500) * w ^ 7 + (-39779581/6250) * w ^ 8 + (153824/3125) * w ^ 9 + (456/3125) * w ^ 10 + (-4/3125) * w ^ 11

lemma P_E3b1_c0 (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 14) : 0 ≤ P_E3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (3/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 14 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b1 w = (205528811202071376/7450580596923828125) * (u ^ 0 * v ^ 11) + (5008554661137332736/7450580596923828125) * (u ^ 1 * v ^ 10) + (8733074892562064836/1490116119384765625) * (u ^ 2 * v ^ 9) + (36017174446962769308/1490116119384765625) * (u ^ 3 * v ^ 8) + (77859484506932095216/1490116119384765625) * (u ^ 4 * v ^ 7) + (486755002007255899212/7450580596923828125) * (u ^ 5 * v ^ 6) + (375080148154265830912/7450580596923828125) * (u ^ 6 * v ^ 5) + (36832231383639957016/1490116119384765625) * (u ^ 7 * v ^ 4) + (11574829211632695808/1490116119384765625) * (u ^ 8 * v ^ 3) + (2257997852730205536/1490116119384765625) * (u ^ 9 * v ^ 2) + (1247205553241751136/7450580596923828125) * (u ^ 10 * v ^ 1) + (59713746121978976/7450580596923828125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b1; ring
  rw [e]; positivity

lemma P_E3b1_c1 (w : ℝ) (h0 : 14 ≤ w) (h1 : w ≤ 18) : 0 ≤ P_E3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 14 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 18 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b1 w = (1866054566311843/838860800000) * (u ^ 0 * v ^ 11) + (14623056770430449/838860800000) * (u ^ 1 * v ^ 10) + (50324573814568677/838860800000) * (u ^ 2 * v ^ 9) + (100186031244840127/838860800000) * (u ^ 3 * v ^ 8) + (64000924717206863/419430400000) * (u ^ 4 * v ^ 7) + (55070529236963461/419430400000) * (u ^ 5 * v ^ 6) + (32586481195239093/419430400000) * (u ^ 6 * v ^ 5) + (13284654994947071/419430400000) * (u ^ 7 * v ^ 4) + (7332556163235471/838860800000) * (u ^ 8 * v ^ 3) + (1308550778027317/838860800000) * (u ^ 9 * v ^ 2) + (136308241258209/838860800000) * (u ^ 10 * v ^ 1) + (6296279405331/838860800000) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b1; ring
  rw [e]; positivity

lemma P_E3b1_c2 (w : ℝ) (h0 : 18 ≤ w) (h1 : w ≤ (39/2)) : 0 ≤ P_E3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - 18 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (39/2) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b1 w = (67160313656864/184528125) * (u ^ 0 * v ^ 11) + (470566779027232/184528125) * (u ^ 1 * v ^ 10) + (1449496138252448/184528125) * (u ^ 2 * v ^ 9) + (172363899255424/12301875) * (u ^ 3 * v ^ 8) + (987492466208632/61509375) * (u ^ 4 * v ^ 7) + (762577293296864/61509375) * (u ^ 5 * v ^ 6) + (404833947219692/61509375) * (u ^ 6 * v ^ 5) + (147499922566624/61509375) * (u ^ 7 * v ^ 4) + (35869256180012/61509375) * (u ^ 8 * v ^ 3) + (16230093900956/184528125) * (u ^ 9 * v ^ 2) + (256645369376/36905625) * (u ^ 10 * v ^ 1) + (39677994992/184528125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b1; ring
  rw [e]; positivity

lemma P_E3b1_c3 (w : ℝ) (h0 : (39/2) ≤ w) (h1 : w ≤ (627/32)) : 0 ≤ P_E3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (39/2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (627/32) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b1 w = (698022669768670337564672/184528125) * (u ^ 0 * v ^ 11) + (6747217113702441863348224/184528125) * (u ^ 1 * v ^ 10) + (29464386893443696223584256/184528125) * (u ^ 2 * v ^ 9) + (25557918300280077160546304/61509375) * (u ^ 3 * v ^ 8) + (8799826795746294952361984/12301875) * (u ^ 4 * v ^ 7) + (10513050375834445759381504/12301875) * (u ^ 5 * v ^ 6) + (44419621911751222146105344/61509375) * (u ^ 6 * v ^ 5) + (26516284895473422689370112/61509375) * (u ^ 7 * v ^ 4) + (10942298302545303897178112/61509375) * (u ^ 8 * v ^ 3) + (8904587715370041294537728/184528125) * (u ^ 9 * v ^ 2) + (57071199371274657983296/7381125) * (u ^ 10 * v ^ 1) + (163491316365706123868/295245) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b1; ring
  rw [e]; positivity

lemma P_E3b1_c4 (w : ℝ) (h0 : (627/32) ≤ w) (h1 : w ≤ (315/16)) : 0 ≤ P_E3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (627/32) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (315/16) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b1 w = (163491316365706123868/295245) * (u ^ 0 * v ^ 11) + (32849024629863710144104/7381125) * (u ^ 1 * v ^ 10) + (2849044030017304334739728/184528125) * (u ^ 2 * v ^ 9) + (1838540933332140958804256/61509375) * (u ^ 3 * v ^ 8) + (2130575424590014860763264/61509375) * (u ^ 4 * v ^ 7) + (1458276993376346978730752/61509375) * (u ^ 5 * v ^ 6) + (110587281877875898736128/12301875) * (u ^ 6 * v ^ 5) + (176885882523168393044992/61509375) * (u ^ 7 * v ^ 4) + (187649499225677857719296/61509375) * (u ^ 8 * v ^ 3) + (19591476349177301436416/7381125) * (u ^ 9 * v ^ 2) + (198054225516367882080256/184528125) * (u ^ 10 * v ^ 1) + (30640375706460899237888/184528125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b1; ring
  rw [e]; positivity

lemma P_E3b1_c5 (w : ℝ) (h0 : (315/16) ≤ w) (h1 : w ≤ (159/8)) : 0 ≤ P_E3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (315/16) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (159/8) - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b1 w = (14961120950420360956/184528125) * (u ^ 0 * v ^ 11) + (300304661758043901704/184528125) * (u ^ 1 * v ^ 10) + (102400001535816451984/7381125) * (u ^ 2 * v ^ 9) + (3983129763246706854304/61509375) * (u ^ 3 * v ^ 8) + (2304495631774158987904/12301875) * (u ^ 4 * v ^ 7) + (22091374666860279387904/61509375) * (u ^ 5 * v ^ 6) + (29033150613047029462528/61509375) * (u ^ 6 * v ^ 5) + (26407187049978804663296/61509375) * (u ^ 7 * v ^ 4) + (16402590361670434333696/61509375) * (u ^ 8 * v ^ 3) + (19978981889912322402304/184528125) * (u ^ 9 * v ^ 2) + (4789926855517233729536/184528125) * (u ^ 10 * v ^ 1) + (515184423700102340608/184528125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b1; ring
  rw [e]; positivity

lemma P_E3b1_c6 (w : ℝ) (h0 : (159/8) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3b1 w := by
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = w - (159/8) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = 20 - w := ⟨_, rfl⟩
  have hu0 : 0 ≤ u := by rw [hu]; linarith
  have hv0 : 0 ≤ v := by rw [hv]; linarith
  have e : P_E3b1 w = (754664683154446788/3125) * (u ^ 0 * v ^ 11) + (9157856246323809216/3125) * (u ^ 1 * v ^ 10) + (50342093846934673664/3125) * (u ^ 2 * v ^ 9) + (165521803678654649088/3125) * (u ^ 3 * v ^ 8) + (361768930076476095488/3125) * (u ^ 4 * v ^ 7) + (552012955904676777984/3125) * (u ^ 5 * v ^ 6) + (600172123234043133952/3125) * (u ^ 6 * v ^ 5) + (93009186420040794112/625) * (u ^ 7 * v ^ 4) + (251717261183179292672/3125) * (u ^ 8 * v ^ 3) + (18131703660168609792/625) * (u ^ 9 * v ^ 2) + (19556425930840735744/3125) * (u ^ 10 * v ^ 1) + (1914432723926122496/3125) * (u ^ 11 * v ^ 0) := by
    rw [hu, hv]; unfold P_E3b1; ring
  rw [e]; positivity

lemma P_E3b1_nonneg (w : ℝ) (h0 : (3/2) ≤ w) (h1 : w ≤ 20) : 0 ≤ P_E3b1 w := by
  rcases le_total w 14 with h | h
  · exact P_E3b1_c0 w h0 h
  have hprev := h; clear h
  rcases le_total w 18 with h | h
  · exact P_E3b1_c1 w hprev h
  have hprev := h; clear h
  rcases le_total w (39/2) with h | h
  · exact P_E3b1_c2 w hprev h
  have hprev := h; clear h
  rcases le_total w (627/32) with h | h
  · exact P_E3b1_c3 w hprev h
  have hprev := h; clear h
  rcases le_total w (315/16) with h | h
  · exact P_E3b1_c4 w hprev h
  have hprev := h; clear h
  rcases le_total w (159/8) with h | h
  · exact P_E3b1_c5 w hprev h
  have hprev := h; clear h
  exact P_E3b1_c6 w hprev h1


/-! ### `S`-form of the jet polynomials -/

def a2f (r z x1 x2 x3 : ℝ) : ℝ :=
  12 * x1 ^ 3 * z ^ 3 + 4 * x1 ^ 2 * z ^ 2 + 28 * x1 * x2 * z ^ 3 - 16 * x1 * r * z - 72 * x1 * z
    - 8 * x2 * z ^ 2 + 8 * x3 * z ^ 3 + 32 * r + 96

def a1f (ε r z x1 x2 x3 : ℝ) : ℝ :=
  8 * x1 ^ 3 * ε * z ^ 5 - 8 * x1 ^ 3 * z ^ 3 + 8 * x1 ^ 2 * z ^ 2 + 24 * x1 * x2 * ε * z ^ 5
    - 24 * x1 * x2 * z ^ 3 - 16 * x1 * ε * r * z ^ 3 - 16 * x1 * ε * z ^ 3 + x1 * z ^ 3
    + 56 * x1 * z + 8 * x2 * z ^ 2 + 8 * x3 * ε * z ^ 5 - 8 * x3 * z ^ 3 + 32 * ε * r * z ^ 2
    + 32 * ε * z ^ 2 - 2 * z ^ 2 - 128

def b2f (r z x1 x2 x3 : ℝ) : ℝ :=
  12 * x1 ^ 3 * z ^ 3 + 22 * x1 ^ 2 * z ^ 2 + 28 * x1 * x2 * z ^ 3 - 16 * x1 * r * z - 48 * x1 * z
    + 16 * x2 * z ^ 2 + 8 * x3 * z ^ 3 + 8 * r + 24

def b1f (ε r z x1 x2 x3 : ℝ) : ℝ :=
  8 * x1 ^ 3 * ε * z ^ 5 - 8 * x1 ^ 3 * z ^ 3 + 24 * x1 ^ 2 * ε * z ^ 4 - 16 * x1 ^ 2 * z ^ 2
    + 24 * x1 * x2 * ε * z ^ 5 - 24 * x1 * x2 * z ^ 3 - 16 * x1 * ε * r * z ^ 3
    - 16 * x1 * ε * z ^ 3 + x1 * z ^ 3 + 32 * x1 * z + 24 * x2 * ε * z ^ 4 - 16 * x2 * z ^ 2
    + 8 * x3 * ε * z ^ 5 - 8 * x3 * z ^ 3 - 16 * ε * r * z ^ 2 - 16 * ε * z ^ 2 + z ^ 2 - 32

lemma PhiN_S (ε r z S x1 x2 x3 : ℝ) :
    PhiN r z (S + ε * z ^ 2) (S * x1 + ε * (2 * z)) (S * (x1 ^ 2 + x2) + ε * 2)
      (S * (x1 ^ 3 + 3 * x1 * x2 + x3) + ε * 0)
      = S ^ 2 * a2f r z x1 x2 x3 + S * a1f ε r z x1 x2 x3 := by
  unfold PhiN a2f a1f; ring

lemma PhiE_S (ε r z S x1 x2 x3 : ℝ) :
    PhiE r z (S + ε * z ^ 2) (S * x1 + ε * (2 * z)) (S * (x1 ^ 2 + x2) + ε * 2)
      (S * (x1 ^ 3 + 3 * x1 * x2 + x3) + ε * 0)
      = S ^ 2 * b2f r z x1 x2 x3 + S * b1f ε r z x1 x2 x3 + 3 * ε * z ^ 4
        - 24 * ε ^ 2 * r * z ^ 4 := by
  unfold PhiE b2f b1f; ring

lemma aN_mono {ε r z x1 x2 x3 S : ℝ} (hS : 0 ≤ S) (hx : x1 ≤ 0) (hz : 0 ≤ z) (hε : 0 ≤ ε)
    (hr : 1 ≤ r) (h : 0 ≤ a1f ε 1 z x1 x2 x3 + S * a2f 1 z x1 x2 x3) :
    0 ≤ S ^ 2 * a2f r z x1 x2 x3 + S * a1f ε r z x1 x2 x3 := by
  obtain ⟨m, rfl⟩ : ∃ m, x1 = -m := ⟨-x1, by ring⟩
  have hm : 0 ≤ m := by linarith
  have e : S ^ 2 * a2f r z (-m) x2 x3 + S * a1f ε r z (-m) x2 x3
      = S * (a1f ε 1 z (-m) x2 x3 + S * a2f 1 z (-m) x2 x3)
        + (r - 1) * (S ^ 2 * (16 * m * z + 32) + S * ε * (16 * m * z ^ 3 + 32 * z ^ 2)) := by
    unfold a1f a2f; ring
  rw [e]
  have hr' : 0 ≤ r - 1 := by linarith
  exact add_nonneg (mul_nonneg hS h) (mul_nonneg hr' (by positivity))

lemma bE_mono {ε r z x1 x2 x3 S : ℝ} (hS : 0 ≤ S) (hx : x1 ≤ -2) (hz : 1 ≤ z) (hε : 0 ≤ ε)
    (hr : 1 ≤ r) (hεr : ε * r ≤ 1 / 8) (h : 0 ≤ b1f ε 1 z x1 x2 x3 + S * b2f 1 z x1 x2 x3) :
    0 ≤ S ^ 2 * b2f r z x1 x2 x3 + S * b1f ε r z x1 x2 x3 + 3 * ε * z ^ 4
      - 24 * ε ^ 2 * r * z ^ 4 := by
  obtain ⟨m, rfl⟩ : ∃ m, x1 = -m := ⟨-x1, by ring⟩
  have hm : 2 ≤ m := by linarith
  have e : S ^ 2 * b2f r z (-m) x2 x3 + S * b1f ε r z (-m) x2 x3 + 3 * ε * z ^ 4
      - 24 * ε ^ 2 * r * z ^ 4
      = S * (b1f ε 1 z (-m) x2 x3 + S * b2f 1 z (-m) x2 x3)
        + (r - 1) * (S ^ 2 * (16 * m * z + 8) + S * ε * (16 * z ^ 2 * (m * z - 1)))
        + 3 * ε * z ^ 4 * (1 - 8 * (ε * r)) := by
    unfold b1f b2f; ring
  rw [e]
  have hr' : 0 ≤ r - 1 := by linarith
  have hmz : 0 ≤ m * z - 1 := by nlinarith
  have hz0 : 0 ≤ z := by linarith
  have hm0 : 0 ≤ m := by linarith
  have h8 : 0 ≤ 1 - 8 * (ε * r) := by linarith
  have t1 : 0 ≤ S ^ 2 * (16 * m * z + 8) + S * ε * (16 * z ^ 2 * (m * z - 1)) := by positivity
  have t2 : 0 ≤ 3 * ε * z ^ 4 * (1 - 8 * (ε * r)) := by positivity
  exact add_nonneg (add_nonneg (mul_nonneg hS h) (mul_nonneg hr' t1)) t2

lemma interp2 {A B S lo T : ℝ} (hT : 0 < T) (h1 : lo ≤ S) (h2 : S * T ≤ 1)
    (hlo : 0 ≤ A + lo * B) (hhi : 0 ≤ A * T + B) : 0 ≤ A + S * B := by
  rcases le_total 0 B with hB | hB
  · nlinarith [mul_le_mul_of_nonneg_right h1 hB]
  · have h3 : B ≤ S * T * B := by nlinarith [mul_le_mul_of_nonpos_right h2 hB]
    have h4 : 0 ≤ T * (A + S * B) := by nlinarith
    exact nonneg_of_mul_nonneg_right h4 hT

/-! ### Variables of the certificates: `w = z - 3/2 ∈ [0, 20)`, `t = 20 - w` -/

def X1 (w : ℝ) : ℝ := -2 - ((20 - w) ^ 2)⁻¹
def X2 (w : ℝ) : ℝ := -2 * ((20 - w) ^ 3)⁻¹
def X3 (w : ℝ) : ℝ := -6 * ((20 - w) ^ 4)⁻¹
def YY (w : ℝ) : ℝ := 2 * w + w / (20 * (20 - w))
def T2 (y : ℝ) : ℝ := 1 + y + y ^ 2 / 2
def T4 (y : ℝ) : ℝ := 1 + y + y ^ 2 / 2 + y ^ 3 / 6 + y ^ 4 / 24
def T3m (y : ℝ) : ℝ := 1 - y + y ^ 2 / 2 - y ^ 3 / 6
def A1 (ε w : ℝ) : ℝ := a1f ε 1 (3 / 2 + w) (X1 w) (X2 w) (X3 w)
def A2 (w : ℝ) : ℝ := a2f 1 (3 / 2 + w) (X1 w) (X2 w) (X3 w)
def B1 (ε w : ℝ) : ℝ := b1f ε 1 (3 / 2 + w) (X1 w) (X2 w) (X3 w)
def B2 (w : ℝ) : ℝ := b2f 1 (3 / 2 + w) (X1 w) (X2 w) (X3 w)

lemma link_N1lo (w : ℝ) (ht : 20 - w ≠ 0) : (A1 0 w + T3m (YY w) * A2 w) * (20 - w) ^ 9 = P_N1lo w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N1lo]
  field_simp
  ring

lemma link_N1hi (w : ℝ) (ht : 20 - w ≠ 0) : (A1 0 w * T4 (YY w) + A2 w) * (20 - w) ^ 10 = P_N1hi w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N1hi]
  field_simp
  ring

lemma link_E1lo (w : ℝ) (ht : 20 - w ≠ 0) : (B1 0 w + T3m (YY w) * B2 w) * (20 - w) ^ 9 = P_E1lo w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E1lo]
  field_simp
  ring

lemma link_E1hi (w : ℝ) (ht : 20 - w ≠ 0) : (B1 0 w * T4 (YY w) + B2 w) * (20 - w) ^ 10 = P_E1hi w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E1hi]
  field_simp
  ring

lemma link_N2a (w : ℝ) (ht : 20 - w ≠ 0) : (A1 0 w - 1) * (20 - w) ^ 6 = P_N2a w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N2a]
  field_simp
  ring

lemma link_N2b (w : ℝ) (ht : 20 - w ≠ 0) : ((A1 0 w - 1) * T2 (YY w) + A2 w) * (20 - w) ^ 8 = P_N2b w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N2b]
  field_simp
  ring

lemma link_E2a (w : ℝ) (ht : 20 - w ≠ 0) : (B1 0 w - 1) * (20 - w) ^ 6 = P_E2a w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E2a]
  field_simp
  ring

lemma link_E2b (w : ℝ) (ht : 20 - w ≠ 0) : ((B1 0 w - 1) * T2 (YY w) + B2 w) * (20 - w) ^ 8 = P_E2b w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E2b]
  field_simp
  ring

lemma link_N3a0 (w : ℝ) (ht : 20 - w ≠ 0) : (A1 0 w) * (20 - w) ^ 6 = P_N3a0 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N3a0]
  field_simp
  ring

lemma link_N3b0 (w : ℝ) (ht : 20 - w ≠ 0) : (A1 0 w + A2 w / 16) * (20 - w) ^ 6 = P_N3b0 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N3b0]
  field_simp
  ring

lemma link_E3a0 (w : ℝ) (ht : 20 - w ≠ 0) : (B1 0 w) * (20 - w) ^ 6 = P_E3a0 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E3a0]
  field_simp
  ring

lemma link_E3b0 (w : ℝ) (ht : 20 - w ≠ 0) : (B1 0 w + B2 w / 16) * (20 - w) ^ 6 = P_E3b0 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E3b0]
  field_simp
  ring

lemma link_N3a1 (w : ℝ) (ht : 20 - w ≠ 0) : (A1 (1 / 50000) w) * (20 - w) ^ 6 = P_N3a1 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N3a1]
  field_simp
  ring

lemma link_N3b1 (w : ℝ) (ht : 20 - w ≠ 0) : (A1 (1 / 50000) w + A2 w / 16) * (20 - w) ^ 6 = P_N3b1 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_N3b1]
  field_simp
  ring

lemma link_E3a1 (w : ℝ) (ht : 20 - w ≠ 0) : (B1 (1 / 50000) w) * (20 - w) ^ 6 = P_E3a1 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E3a1]
  field_simp
  ring

lemma link_E3b1 (w : ℝ) (ht : 20 - w ≠ 0) : (B1 (1 / 50000) w + B2 w / 16) * (20 - w) ^ 6 = P_E3b1 w := by
  simp only [A1, A2, B1, B2, a1f, a2f, b1f, b2f, X1, X2, X3, YY, T2, T4, T3m, P_E3b1]
  field_simp
  ring

/-! ### Region lemmas -/

lemma nn_of {a t : ℝ} {k : ℕ} (ht : 0 < t) (h : 0 ≤ a * t ^ k) : 0 ≤ a :=
  (mul_nonneg_iff_of_pos_right (pow_pos ht k)).mp h

lemma tt_w (w : ℝ) : tt (3 / 2 + w) = 20 - w := by unfold tt; ring

lemma Eloc_w {w : ℝ} (hw : w < 20) : Eloc (3 / 2 + w) = Real.exp (-YY w) := by
  unfold Eloc YY
  rw [tt_w]
  congr 1
  have : (20 - w) ≠ 0 := by linarith
  field_simp
  ring

lemma e_w (w : ℝ) : e1 (3 / 2 + w) = X1 w ∧ e2 (3 / 2 + w) = X2 w ∧ e3 (3 / 2 + w) = X3 w := by
  simp only [e1, e2, e3, X1, X2, X3, tt_w]
  exact ⟨trivial, trivial, trivial⟩

lemma YY_nonneg {w : ℝ} (h0 : 0 ≤ w) (h1 : w < 20) : 2 * w ≤ YY w := by
  unfold YY
  have : 0 < 20 - w := by linarith
  have : 0 ≤ w / (20 * (20 - w)) := by positivity
  linarith

lemma X1_le {w : ℝ} : X1 w ≤ -2 := by
  unfold X1; have := inv_nonneg.mpr (sq_nonneg (20 - w)); linarith

lemma exp_neg_mul_T_le {y T : ℝ} (hT : T ≤ Real.exp y) : Real.exp (-y) * T ≤ 1 := by
  have h := Real.exp_pos (-y)
  calc Real.exp (-y) * T ≤ Real.exp (-y) * Real.exp y := mul_le_mul_of_nonneg_left hT h.le
    _ = 1 := by rw [← Real.exp_add]; simp

lemma T2_le {y : ℝ} (hy : 0 ≤ y) : T2 y ≤ Real.exp y := by
  have := exp_ge_T4 hy; unfold T2; nlinarith [pow_nonneg hy 3, pow_nonneg hy 4]

lemma T4_le {y : ℝ} (hy : 0 ≤ y) : T4 y ≤ Real.exp y := by unfold T4; exact exp_ge_T4 hy

/-- `A1 0 w + S A2 w ≥ 0` (and the same for `B`) on `w ∈ [0, 1/2]`. -/
lemma R1_ok {w : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1 / 2) :
    0 ≤ A1 0 w + Real.exp (-YY w) * A2 w ∧ 0 ≤ B1 0 w + Real.exp (-YY w) * B2 w := by
  have ht : 0 < 20 - w := by linarith
  have hy : 0 ≤ YY w := le_trans (by linarith) (YY_nonneg h0 (by linarith))
  have hT : 0 < T4 (YY w) := by unfold T4; positivity
  have hlo : T3m (YY w) ≤ Real.exp (-YY w) := by unfold T3m; exact exp_neg_ge_T3 hy
  have hhi : Real.exp (-YY w) * T4 (YY w) ≤ 1 := exp_neg_mul_T_le (T4_le hy)
  constructor
  · refine interp2 hT hlo hhi ?_ ?_
    · exact nn_of ht (by rw [link_N1lo w ht.ne']; exact P_N1lo_nonneg w h0 h1)
    · exact nn_of ht (by rw [link_N1hi w ht.ne']; exact P_N1hi_nonneg w h0 h1)
  · refine interp2 hT hlo hhi ?_ ?_
    · exact nn_of ht (by rw [link_E1lo w ht.ne']; exact P_E1lo_nonneg w h0 h1)
    · exact nn_of ht (by rw [link_E1hi w ht.ne']; exact P_E1hi_nonneg w h0 h1)

/-- `A1 0 w + S A2 w ≥ 1` (and the same for `B`) on `w ∈ [1/2, 3/2]`. -/
lemma R2_ok {w : ℝ} (h0 : 1 / 2 ≤ w) (h1 : w ≤ 3 / 2) :
    1 ≤ A1 0 w + Real.exp (-YY w) * A2 w ∧ 1 ≤ B1 0 w + Real.exp (-YY w) * B2 w := by
  have ht : 0 < 20 - w := by linarith
  have hy : 0 ≤ YY w := le_trans (by linarith) (YY_nonneg (by linarith) (by linarith))
  have hT : 0 < T2 (YY w) := by unfold T2; positivity
  have hlo : (0:ℝ) ≤ Real.exp (-YY w) := (Real.exp_pos _).le
  have hhi : Real.exp (-YY w) * T2 (YY w) ≤ 1 := exp_neg_mul_T_le (T2_le hy)
  constructor
  · have h := interp2 (A := A1 0 w - 1) (B := A2 w) hT hlo hhi
      (by have := nn_of ht (by rw [link_N2a w ht.ne']; exact P_N2a_nonneg w h0 h1); linarith)
      (nn_of ht (by rw [link_N2b w ht.ne']; exact P_N2b_nonneg w h0 h1))
    linarith
  · have h := interp2 (A := B1 0 w - 1) (B := B2 w) hT hlo hhi
      (by have := nn_of ht (by rw [link_E2a w ht.ne']; exact P_E2a_nonneg w h0 h1); linarith)
      (nn_of ht (by rw [link_E2b w ht.ne']; exact P_E2b_nonneg w h0 h1))
    linarith

lemma a1f_aff (ε r z x1 x2 x3 : ℝ) :
    a1f ε r z x1 x2 x3 = (1 - 50000 * ε) * a1f 0 r z x1 x2 x3
      + (50000 * ε) * a1f (1 / 50000) r z x1 x2 x3 := by unfold a1f; ring

lemma b1f_aff (ε r z x1 x2 x3 : ℝ) :
    b1f ε r z x1 x2 x3 = (1 - 50000 * ε) * b1f 0 r z x1 x2 x3
      + (50000 * ε) * b1f (1 / 50000) r z x1 x2 x3 := by unfold b1f; ring

lemma exp_neg_le16 {y : ℝ} (hy : 3 ≤ y) : Real.exp (-y) * 16 ≤ 1 := by
  apply exp_neg_mul_T_le
  have h := exp_ge_T4 (by linarith : (0:ℝ) ≤ y)
  nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 3) hy 2,
    pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 3) hy 3, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 3) hy 4]

/-- `A1 ε w + S A2 w ≥ 0` (and `B`) on `w ∈ [3/2, 20)`, `0 ≤ ε ≤ 1/50000`. -/
lemma R3_ok {w ε : ℝ} (h0 : 3 / 2 ≤ w) (h1 : w < 20) (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1 / 50000) :
    0 ≤ A1 ε w + Real.exp (-YY w) * A2 w ∧ 0 ≤ B1 ε w + Real.exp (-YY w) * B2 w := by
  have ht : 0 < 20 - w := by linarith
  have h1' : w ≤ 20 := h1.le
  have hy : 3 ≤ YY w := le_trans (by linarith) (YY_nonneg (by linarith) h1)
  have hT : (0:ℝ) < 16 := by norm_num
  have hlo : (0:ℝ) ≤ Real.exp (-YY w) := (Real.exp_pos _).le
  have hhi : Real.exp (-YY w) * 16 ≤ 1 := exp_neg_le16 hy
  have hθ0 : 0 ≤ 50000 * ε := by linarith
  have hθ1 : 0 ≤ 1 - 50000 * ε := by linarith
  have c16 : ∀ a b : ℝ, (a + b / 16) * (20 - w) ^ 6 = (a + b / 16) * (20 - w) ^ 6 := fun _ _ => rfl
  have g : ∀ {A B : ℝ}, 0 ≤ A → 0 ≤ A + B / 16 → 0 ≤ A + Real.exp (-YY w) * B := fun hA hAB =>
    interp2 hT hlo hhi (by simpa using hA) (by linarith)
  constructor
  · have p0 := g (nn_of ht (by rw [link_N3a0 w ht.ne']; exact P_N3a0_nonneg w h0 h1'))
      (nn_of ht (by rw [link_N3b0 w ht.ne']; exact P_N3b0_nonneg w h0 h1'))
    have p1 := g (nn_of ht (by rw [link_N3a1 w ht.ne']; exact P_N3a1_nonneg w h0 h1'))
      (nn_of ht (by rw [link_N3b1 w ht.ne']; exact P_N3b1_nonneg w h0 h1'))
    have e : A1 ε w + Real.exp (-YY w) * A2 w = (1 - 50000 * ε) * (A1 0 w + Real.exp (-YY w) * A2 w)
        + (50000 * ε) * (A1 (1 / 50000) w + Real.exp (-YY w) * A2 w) := by
      unfold A1; rw [a1f_aff]; ring
    rw [e]; positivity
  · have p0 := g (nn_of ht (by rw [link_E3a0 w ht.ne']; exact P_E3a0_nonneg w h0 h1'))
      (nn_of ht (by rw [link_E3b0 w ht.ne']; exact P_E3b0_nonneg w h0 h1'))
    have p1 := g (nn_of ht (by rw [link_E3a1 w ht.ne']; exact P_E3a1_nonneg w h0 h1'))
      (nn_of ht (by rw [link_E3b1 w ht.ne']; exact P_E3b1_nonneg w h0 h1'))
    have e : B1 ε w + Real.exp (-YY w) * B2 w = (1 - 50000 * ε) * (B1 0 w + Real.exp (-YY w) * B2 w)
        + (50000 * ε) * (B1 (1 / 50000) w + Real.exp (-YY w) * B2 w) := by
      unfold B1; rw [b1f_aff]; ring
    rw [e]; positivity


/-! ### Assembly -/

lemma tube {Φ : ℝ → ℝ → ℝ} (hc : Continuous (fun p : ℝ × ℝ => Φ p.1 p.2))
    (h0 : ∀ z ∈ Set.Icc (2:ℝ) 3, 0 < Φ 0 z) :
    ∃ e > 0, ∀ ε, 0 ≤ ε → ε ≤ e → ∀ z ∈ Set.Icc (2:ℝ) 3, 0 < Φ ε z := by
  have hn : IsOpen {p : ℝ × ℝ | 0 < Φ p.1 p.2} := isOpen_lt continuous_const hc
  have hsub : ({0} : Set ℝ) ×ˢ Set.Icc (2:ℝ) 3 ⊆ {p : ℝ × ℝ | 0 < Φ p.1 p.2} := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    simp only [Set.mem_singleton_iff] at ha
    subst ha
    exact h0 b hb
  obtain ⟨u, v, hu, -, hsu, htv, huv⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_Icc hn hsub
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hu 0 (hsu rfl)
  refine ⟨δ / 2, by linarith, fun ε hε0 hε1 z hz => ?_⟩
  have hεu : ε ∈ u := hball (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg hε0]; linarith)
  exact huv (show (ε, z) ∈ u ×ˢ v from ⟨hεu, htv hz⟩)

lemma Sk_nonneg (z : ℝ) : 0 ≤ Sk z :=
  mul_nonneg (Real.exp_pos _).le (expNegInvGlue.nonneg _)

lemma gB_nonneg (z : ℝ) : 0 ≤ gB z :=
  mul_nonneg (sq_nonneg z) (Real.smoothTransition.nonneg _)

lemma JN_eval (ε r z : ℝ) :
    JN ε r z = PhiN r z (Sk z + ε * gB z) (deriv Sk z + ε * deriv gB z)
      (deriv (deriv Sk) z + ε * deriv (deriv gB) z)
      (deriv (deriv (deriv Sk)) z + ε * deriv (deriv (deriv gB)) z) := by
  obtain ⟨h1, h2, h3⟩ := Fbag_jets ε
  unfold JN; rw [h3, h2, h1]; rfl

lemma JE_eval (ε r z : ℝ) :
    JE ε r z = PhiE r z (Sk z + ε * gB z) (deriv Sk z + ε * deriv gB z)
      (deriv (deriv Sk) z + ε * deriv (deriv gB) z)
      (deriv (deriv (deriv Sk)) z + ε * deriv (deriv (deriv gB)) z) := by
  obtain ⟨h1, h2, h3⟩ := Fbag_jets ε
  unfold JE; rw [h3, h2, h1]; rfl

lemma JY_eval (ε z : ℝ) :
    JY ε z = PhiY z (Sk z + ε * gB z) (deriv Sk z + ε * deriv gB z) := by
  obtain ⟨h1, -, -⟩ := Fbag_jets ε
  unfold JY; rw [h1]; rfl

lemma PhiN_r (r z F0 F1 F2 F3 : ℝ) :
    PhiN r z F0 F1 F2 F3 = PhiN 1 z F0 F1 F2 F3 + (r - 1) * (32 * F0 * PhiY z F0 F1) := by
  unfold PhiN PhiY; ring

lemma PhiE_r (r z F0 F1 F2 F3 : ℝ) :
    PhiE r z F0 F1 F2 F3 = PhiE 1 z F0 F1 F2 F3 + (r - 1) * (8 * F0 * (F0 - 2 * z * F1)) := by
  unfold PhiE; ring

/-- Region 1: `z ∈ [3/2, 2)`. -/
lemma reg1 {ε r z : ℝ} (hr : 1 ≤ r) (h0 : 3 / 2 ≤ z) (h1 : z < 2) :
    0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 < JY ε z := by
  obtain ⟨w, rfl⟩ : ∃ w, z = 3 / 2 + w := ⟨z - 3 / 2, by ring⟩
  have hw0 : 0 ≤ w := by linarith
  have hw1 : w ≤ 1 / 2 := by linarith
  obtain ⟨s0, s1, s2, s3⟩ := Sk_jets (z := 3 / 2 + w) (by linarith)
  obtain ⟨g0, g1, g2, g3⟩ := gB_jets_lo (z := 3 / 2 + w) h1
  obtain ⟨x1, x2, x3⟩ := e_w w
  have hE := Eloc_w (w := w) (by linarith)
  set S := Real.exp (-YY w) with hS
  have hSpos : 0 < S := Real.exp_pos _
  obtain ⟨okN, okE⟩ := R1_ok hw0 hw1
  have hx := X1_le (w := w)
  refine ⟨?_, ?_, ?_⟩
  · rw [JN_eval, s0, s1, s2, s3, g0, g1, g2, g3, x1, x2, x3, hE]
    have e : PhiN r (3 / 2 + w) (S + ε * 0) (S * X1 w + ε * 0) (S * (X1 w ^ 2 + X2 w) + ε * 0)
        (S * (X1 w ^ 3 + 3 * X1 w * X2 w + X3 w) + ε * 0)
        = S ^ 2 * a2f r (3 / 2 + w) (X1 w) (X2 w) (X3 w)
          + S * a1f 0 r (3 / 2 + w) (X1 w) (X2 w) (X3 w) := by
      unfold PhiN a2f a1f; ring
    rw [e]
    exact aN_mono hSpos.le (by linarith) (by linarith) le_rfl hr okN
  · rw [JE_eval, s0, s1, s2, s3, g0, g1, g2, g3, x1, x2, x3, hE]
    have e : PhiE r (3 / 2 + w) (S + ε * 0) (S * X1 w + ε * 0) (S * (X1 w ^ 2 + X2 w) + ε * 0)
        (S * (X1 w ^ 3 + 3 * X1 w * X2 w + X3 w) + ε * 0)
        = S ^ 2 * b2f r (3 / 2 + w) (X1 w) (X2 w) (X3 w)
          + S * b1f 0 r (3 / 2 + w) (X1 w) (X2 w) (X3 w) + 3 * 0 * (3 / 2 + w) ^ 4
          - 24 * 0 ^ 2 * r * (3 / 2 + w) ^ 4 := by
      unfold PhiE b2f b1f; ring
    rw [e]
    exact bE_mono hSpos.le hx (by linarith) le_rfl hr (by norm_num) okE
  · rw [JY_eval, s0, s1, g0, g1, x1, hE]
    unfold PhiY
    have : 0 < 1 - (3 / 2 + w) * X1 w / 2 := by nlinarith
    nlinarith

/-- Region 3: `z ∈ (3, 43/2)`. -/
lemma reg3 {ε r z : ℝ} (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1 / 50000) (hr : 1 ≤ r) (hεr : ε * r ≤ 1 / 8)
    (h0 : 3 < z) (h1 : z < 43 / 2) :
    0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 < JY ε z := by
  obtain ⟨w, rfl⟩ : ∃ w, z = 3 / 2 + w := ⟨z - 3 / 2, by ring⟩
  have hw0 : 3 / 2 ≤ w := by linarith
  have hw1 : w < 20 := by linarith
  obtain ⟨s0, s1, s2, s3⟩ := Sk_jets (z := 3 / 2 + w) h1
  obtain ⟨g0, g1, g2, g3⟩ := gB_jets_hi (z := 3 / 2 + w) h0
  obtain ⟨x1, x2, x3⟩ := e_w w
  have hE := Eloc_w hw1
  set S := Real.exp (-YY w) with hS
  have hSpos : 0 < S := Real.exp_pos _
  obtain ⟨okN, okE⟩ := R3_ok hw0 hw1 hε0 hε1
  have hx := X1_le (w := w)
  refine ⟨?_, ?_, ?_⟩
  · rw [JN_eval, s0, s1, s2, s3, g0, g1, g2, g3, x1, x2, x3, hE, PhiN_S]
    exact aN_mono hSpos.le (by linarith) (by linarith) hε0 hr okN
  · rw [JE_eval, s0, s1, s2, s3, g0, g1, g2, g3, x1, x2, x3, hE, PhiE_S]
    exact bE_mono hSpos.le hx (by linarith) hε0 hr hεr okE
  · rw [JY_eval, s0, s1, g0, g1, x1, hE]
    unfold PhiY
    have : 0 < 1 - (3 / 2 + w) * X1 w / 2 := by nlinarith
    nlinarith

/-- de Sitter region: `z > 43/2`. -/
lemma regdS {ε r z : ℝ} (hε0 : 0 ≤ ε) (hεr : ε * r ≤ 1 / 8) (h0 : 43 / 2 < z) :
    0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 ≤ JY ε z := by
  obtain ⟨s0, s1, s2, s3⟩ := Sk_jets_zero h0
  obtain ⟨g0, g1, g2, g3⟩ := gB_jets_hi (z := z) (by linarith)
  refine ⟨?_, ?_, ?_⟩
  · rw [JN_eval, s0, s1, s2, s3, g0, g1, g2, g3]
    have e : PhiN r z (0 + ε * z ^ 2) (0 + ε * (2 * z)) (0 + ε * 2) (0 + ε * 0) = 0 := by
      unfold PhiN; ring
    rw [e]
  · rw [JE_eval, s0, s1, s2, s3, g0, g1, g2, g3]
    have e : PhiE r z (0 + ε * z ^ 2) (0 + ε * (2 * z)) (0 + ε * 2) (0 + ε * 0)
        = 3 * ε * z ^ 4 * (1 - 8 * (ε * r)) := by
      unfold PhiE; ring
    rw [e]
    have : 0 ≤ 1 - 8 * (ε * r) := by linarith
    positivity
  · rw [JY_eval, s0, s1, g0, g1]
    unfold PhiY; nlinarith

lemma jets_cont : Continuous Sk ∧ Continuous (deriv Sk) ∧ Continuous (deriv (deriv Sk)) ∧
    Continuous (deriv (deriv (deriv Sk))) ∧ Continuous gB ∧ Continuous (deriv gB) ∧
    Continuous (deriv (deriv gB)) ∧ Continuous (deriv (deriv (deriv gB))) :=
  ⟨Sk_contDiff.continuous, (cdd Sk_contDiff).continuous, (cdd (cdd Sk_contDiff)).continuous,
    (cdd (cdd (cdd Sk_contDiff))).continuous, gB_contDiff.continuous,
    (cdd gB_contDiff).continuous, (cdd (cdd gB_contDiff)).continuous,
    (cdd (cdd (cdd gB_contDiff))).continuous⟩

/-- Step region `z ∈ [2, 3]`: positivity for all small `ε` (non-explicit threshold). -/
lemma reg2 : ∃ e > 0, ∀ ε r z, 0 ≤ ε → ε ≤ e → 1 ≤ r → 2 ≤ z → z ≤ 3 →
    0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 < JY ε z := by
  obtain ⟨c0, c1, c2, c3, d0, d1, d2, d3⟩ := jets_cont
  -- positivity at `ε = 0`
  have base : ∀ z ∈ Set.Icc (2:ℝ) 3, 0 < PhiN 1 z (Sk z + 0 * gB z) (deriv Sk z + 0 * deriv gB z)
        (deriv (deriv Sk) z + 0 * deriv (deriv gB) z)
        (deriv (deriv (deriv Sk)) z + 0 * deriv (deriv (deriv gB)) z) ∧
      0 < PhiE 1 z (Sk z + 0 * gB z) (deriv Sk z + 0 * deriv gB z)
        (deriv (deriv Sk) z + 0 * deriv (deriv gB) z)
        (deriv (deriv (deriv Sk)) z + 0 * deriv (deriv (deriv gB)) z) ∧
      0 < PhiY z (Sk z + 0 * gB z) (deriv Sk z + 0 * deriv gB z) ∧
      0 < (Sk z + 0 * gB z) - 2 * z * (deriv Sk z + 0 * deriv gB z) := by
    intro z hz
    obtain ⟨w, rfl⟩ : ∃ w, z = 3 / 2 + w := ⟨z - 3 / 2, by ring⟩
    have hw0 : 1 / 2 ≤ w := by linarith [hz.1]
    have hw1 : w ≤ 3 / 2 := by linarith [hz.2]
    obtain ⟨s0, s1, s2, s3⟩ := Sk_jets (z := 3 / 2 + w) (by linarith)
    obtain ⟨x1, x2, x3⟩ := e_w w
    have hE := Eloc_w (w := w) (by linarith)
    obtain ⟨okN, okE⟩ := R2_ok hw0 hw1
    have hx := X1_le (w := w)
    rw [s0, s1, s2, s3, x1, x2, x3, hE]
    set S := Real.exp (-YY w) with hS
    have hSpos : 0 < S := Real.exp_pos _
    refine ⟨?_, ?_, ?_, ?_⟩
    · have e : PhiN 1 (3 / 2 + w) (S + 0 * gB (3 / 2 + w)) (S * X1 w + 0 * deriv gB (3 / 2 + w))
          (S * (X1 w ^ 2 + X2 w) + 0 * deriv (deriv gB) (3 / 2 + w))
          (S * (X1 w ^ 3 + 3 * X1 w * X2 w + X3 w) + 0 * deriv (deriv (deriv gB)) (3 / 2 + w))
          = S * (A1 0 w + S * A2 w) := by
        unfold PhiN A1 A2 a1f a2f; ring
      rw [e]; nlinarith
    · have e : PhiE 1 (3 / 2 + w) (S + 0 * gB (3 / 2 + w)) (S * X1 w + 0 * deriv gB (3 / 2 + w))
          (S * (X1 w ^ 2 + X2 w) + 0 * deriv (deriv gB) (3 / 2 + w))
          (S * (X1 w ^ 3 + 3 * X1 w * X2 w + X3 w) + 0 * deriv (deriv (deriv gB)) (3 / 2 + w))
          = S * (B1 0 w + S * B2 w) := by
        unfold PhiE B1 B2 b1f b2f; ring
      rw [e]; nlinarith
    · unfold PhiY
      have : 0 < 1 - (3 / 2 + w) * X1 w / 2 := by nlinarith
      nlinarith
    · have : 0 < 1 - 2 * (3 / 2 + w) * X1 w := by nlinarith
      nlinarith
  obtain ⟨eN, heN, hN⟩ := tube (Φ := fun ε z => PhiN 1 z (Sk z + ε * gB z)
      (deriv Sk z + ε * deriv gB z) (deriv (deriv Sk) z + ε * deriv (deriv gB) z)
      (deriv (deriv (deriv Sk)) z + ε * deriv (deriv (deriv gB)) z))
    (by unfold PhiN; fun_prop) (fun z hz => (base z hz).1)
  obtain ⟨eE, heE, hE⟩ := tube (Φ := fun ε z => PhiE 1 z (Sk z + ε * gB z)
      (deriv Sk z + ε * deriv gB z) (deriv (deriv Sk) z + ε * deriv (deriv gB) z)
      (deriv (deriv (deriv Sk)) z + ε * deriv (deriv (deriv gB)) z))
    (by unfold PhiE; fun_prop) (fun z hz => (base z hz).2.1)
  obtain ⟨eY, heY, hY⟩ := tube (Φ := fun ε z => PhiY z (Sk z + ε * gB z)
      (deriv Sk z + ε * deriv gB z)) (by unfold PhiY; fun_prop) (fun z hz => (base z hz).2.2.1)
  obtain ⟨eW, heW, hW⟩ := tube (Φ := fun ε z => (Sk z + ε * gB z) - 2 * z *
      (deriv Sk z + ε * deriv gB z)) (by fun_prop) (fun z hz => (base z hz).2.2.2)
  refine ⟨min (min eN eE) (min eY eW), by positivity, fun ε r z hε0 hε hr hz0 hz1 => ?_⟩
  have hz : z ∈ Set.Icc (2:ℝ) 3 := ⟨hz0, hz1⟩
  have a1 := hN ε hε0 (le_trans hε (le_trans (min_le_left _ _) (min_le_left _ _))) z hz
  have a2 := hE ε hε0 (le_trans hε (le_trans (min_le_left _ _) (min_le_right _ _))) z hz
  have a3 := hY ε hε0 (le_trans hε (le_trans (min_le_right _ _) (min_le_left _ _))) z hz
  have a4 := hW ε hε0 (le_trans hε (le_trans (min_le_right _ _) (min_le_right _ _))) z hz
  have hF0 : 0 ≤ Sk z + ε * gB z := add_nonneg (Sk_nonneg z) (mul_nonneg hε0 (gB_nonneg z))
  have hr1 : 0 ≤ r - 1 := by linarith
  refine ⟨?_, ?_, ?_⟩
  · rw [JN_eval, PhiN_r]
    have : 0 ≤ (r - 1) * (32 * (Sk z + ε * gB z) * PhiY z (Sk z + ε * gB z)
        (deriv Sk z + ε * deriv gB z)) := by positivity
    linarith
  · rw [JE_eval, PhiE_r]
    have : 0 ≤ (r - 1) * (8 * (Sk z + ε * gB z) * ((Sk z + ε * gB z) - 2 * z *
        (deriv Sk z + ε * deriv gB z))) := by
      positivity
    linarith
  · rw [JY_eval]; exact a3

lemma JN_cont (ε r : ℝ) : Continuous (fun z => JN ε r z) := by
  obtain ⟨c0, c1, c2, c3, d0, d1, d2, d3⟩ := jets_cont
  have e : (fun z => JN ε r z) = fun z => PhiN r z (Sk z + ε * gB z) (deriv Sk z + ε * deriv gB z)
      (deriv (deriv Sk) z + ε * deriv (deriv gB) z)
      (deriv (deriv (deriv Sk)) z + ε * deriv (deriv (deriv gB)) z) := funext (JN_eval ε r)
  rw [e]; unfold PhiN; fun_prop

lemma JE_cont (ε r : ℝ) : Continuous (fun z => JE ε r z) := by
  obtain ⟨c0, c1, c2, c3, d0, d1, d2, d3⟩ := jets_cont
  have e : (fun z => JE ε r z) = fun z => PhiE r z (Sk z + ε * gB z) (deriv Sk z + ε * deriv gB z)
      (deriv (deriv Sk) z + ε * deriv (deriv gB) z)
      (deriv (deriv (deriv Sk)) z + ε * deriv (deriv (deriv gB)) z) := funext (JE_eval ε r)
  rw [e]; unfold PhiE; fun_prop

lemma JY_cont (ε : ℝ) : Continuous (fun z => JY ε z) := by
  obtain ⟨c0, c1, -, -, d0, d1, -, -⟩ := jets_cont
  have e : (fun z => JY ε z) = fun z => PhiY z (Sk z + ε * gB z) (deriv Sk z + ε * deriv gB z) :=
    funext (JY_eval ε)
  rw [e]; unfold PhiY; fun_prop

lemma lim_right {f : ℝ → ℝ} (hf : Continuous f) {a : ℝ} (h : ∀ z, a < z → 0 ≤ f z) : 0 ≤ f a :=
  ge_of_tendsto ((hf.tendsto a).mono_left (nhdsWithin_le_nhds (s := Set.Ioi a)))
    (eventually_nhdsWithin_of_forall fun z hz => h z hz)

/-- **Bag kernel (K1): the WEC sign conditions on the whole bag profile.**
Units `μ = 1` (`α = -8`, `β = 8r`, `r = β/|α|`). A dS₃-sliced metric `g = dx² + b(x)² g_{dS₃}` with
`z = b` (throat at `z = 3/2`) is described by its potential `F(z) = 1 - b'(x)²` as a function of `z`
(`b'² = 1 - F(b)`, `b'' = -F'(b)/2`). For the mirror quantities of the anomaly model,
`z⁴ N_F = PhiN r z F F' F'' F'''`, `z⁴ E = PhiE r z F F' F'' F'''`, `z² Y = PhiY z F F'`
(`N_F ≥ 0`, `E ≥ 0`: WEC of the classical part; `Y ≥ 0`: `R_kk ≤ 0`).
The bag potential `F_ε = Sk + ε z² cstep` is: the wormhole throat `F = 1` at `z = 3/2`;
`exp(1/20 - 2(z - 3/2) - 1/(43/2 - z))` until `z = 2`; exactly flat (`F = 0`) for `z ≥ 43/2` when `ε = 0`;
exactly de Sitter of radius `ε^{-1/2}` (`F = εz²`) for `z ≥ 43/2` when `ε > 0`.
(1) There is `ε₀ ∈ (0, 1/50000]` such that for every `ε ∈ [0, ε₀]`, every `r ≥ 1` with `εr ≤ 1/8`
and every `z ≥ 3/2`: `N_F ≥ 0`, `E ≥ 0`, `Y ≥ 0`, and `Y > 0` for `z < 43/2`.
(2) Shape: `F_ε` is smooth, `F_ε(3/2) = 1`, `F_ε(z) = εz²` for `z ≥ 43/2`, `0 ≤ F_ε`.
(3) The exact de Sitter potential `F = εz²` (the branch from the maximum `z = ε^{-1/2}` of `b` to the
regular centre `z = 0`): `N_F = 0`, `Y = 0`, and `E ≥ 0` when `εr ≤ 1/8`, at every `z`. -/
theorem bag_kernel :
    (∃ ε₀ : ℝ, 0 < ε₀ ∧ ε₀ ≤ 1 / 50000 ∧ ∀ ε r z : ℝ, 0 ≤ ε → ε ≤ ε₀ → 1 ≤ r → ε * r ≤ 1 / 8 →
      3 / 2 ≤ z → 0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 ≤ JY ε z ∧ (z < 43 / 2 → 0 < JY ε z)) ∧
    (∀ ε : ℝ, ContDiff ℝ ∞ (Fbag ε) ∧ Fbag ε (3 / 2) = 1 ∧
      (∀ z, 43 / 2 ≤ z → Fbag ε z = ε * z ^ 2) ∧ (0 ≤ ε → ∀ z, 0 ≤ Fbag ε z)) ∧
    (∀ ε r z : ℝ, 0 ≤ ε → ε * r ≤ 1 / 8 →
      PhiN r z (ε * z ^ 2) (2 * ε * z) (2 * ε) 0 = 0 ∧ PhiY z (ε * z ^ 2) (2 * ε * z) = 0 ∧
      0 ≤ PhiE r z (ε * z ^ 2) (2 * ε * z) (2 * ε) 0) := by
  refine ⟨?_, fun ε => ⟨Fbag_contDiff ε, ?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨e2, he2, h2⟩ := reg2
    refine ⟨min e2 (1 / 50000), by positivity, min_le_right _ _,
      fun ε r z hε0 hε hr hεr hz => ?_⟩
    have hεa : ε ≤ e2 := le_trans hε (min_le_left _ _)
    have hεb : ε ≤ 1 / 50000 := le_trans hε (min_le_right _ _)
    have main : ∀ z, 3 / 2 ≤ z → z ≠ 3 → z ≠ 43 / 2 →
        0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 ≤ JY ε z ∧ (z < 43 / 2 → 0 < JY ε z) := by
      intro z hz h3 h43
      rcases lt_or_ge z 2 with h | h
      · obtain ⟨a, b, c⟩ := reg1 (ε := ε) hr hz h
        exact ⟨a, b, c.le, fun _ => c⟩
      rcases lt_or_ge z 3 with h' | h'
      · obtain ⟨a, b, c⟩ := h2 ε r z hε0 hεa hr h h'.le
        exact ⟨a, b, c.le, fun _ => c⟩
      have h3' : 3 < z := lt_of_le_of_ne h' (Ne.symm h3)
      rcases lt_or_gt_of_ne h43 with h'' | h''
      · obtain ⟨a, b, c⟩ := reg3 hε0 hεb hr hεr h3' h''
        exact ⟨a, b, c.le, fun _ => c⟩
      · obtain ⟨a, b, c⟩ := regdS (r := r) hε0 hεr h''
        exact ⟨a, b, c, fun h => absurd h (not_lt.mpr h''.le)⟩
    by_cases h3 : z = 3
    · subst h3
      obtain ⟨a, b, c⟩ := h2 ε r 3 hε0 hεa hr (by norm_num) le_rfl
      exact ⟨a, b, c.le, fun _ => c⟩
    by_cases h43 : z = 43 / 2
    · subst h43
      have hgt : ∀ z : ℝ, 43 / 2 < z → 0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 ≤ JY ε z :=
        fun z hz => regdS hε0 hεr hz
      exact ⟨lim_right (JN_cont ε r) fun z hz => (hgt z hz).1,
        lim_right (JE_cont ε r) fun z hz => (hgt z hz).2.1,
        lim_right (JY_cont ε) fun z hz => (hgt z hz).2.2, fun h => absurd h (lt_irrefl _)⟩
    exact main z hz h3 h43
  · unfold Fbag Sk gB cstep
    rw [Real.smoothTransition.zero_of_nonpos (by norm_num)]
    simp [expNegInvGlue, show ¬ ((43:ℝ) / 2 - 3 / 2 ≤ 0) by norm_num]
    rw [← Real.exp_add]; norm_num
  · intro z hz
    unfold Fbag Sk gB cstep
    rw [Real.smoothTransition.one_of_one_le (by linarith),
      expNegInvGlue.zero_of_nonpos (by linarith)]
    ring
  · intro hε z
    exact add_nonneg (Sk_nonneg z) (mul_nonneg hε (gB_nonneg z))
  · intro ε r z hε hεr
    refine ⟨by unfold PhiN; ring, by unfold PhiY; ring, ?_⟩
    have e : PhiE r z (ε * z ^ 2) (2 * ε * z) (2 * ε) 0 = 3 * ε * z ^ 4 * (1 - 8 * (ε * r)) := by
      unfold PhiE; ring
    rw [e]
    have : 0 ≤ 1 - 8 * (ε * r) := by linarith
    positivity

end BagKernel
