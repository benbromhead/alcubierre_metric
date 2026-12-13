import Mathlib

/-- Areal parametrization of the spherical optical equations: L=ds/dr, b=dm/dr,
u=dL/dr, W=N²/r², X=1/q, J=r⁴ dW/ds and j=dJ/dr. -/
structure DecArealData (R M : ℝ) (m b L u X W J j : ℝ → ℝ) : Prop where
  hM : 0 < M
  outside : 2 * M < R
  center : m 0 = 0
  fluxCenter : J 0 = 0
  mass : m R = M
  slope : L R = 1
  anchor : X R = 1 / R
  potential : W R = 1 / R ^ 2 - 2 * M / R ^ 3
  flux : J R = -2 * R + 6 * M
  positive : ∀ r ∈ Set.Icc 0 R, 0 < L r
  dm : ∀ r ∈ Set.Icc 0 R, HasDerivAt m (b r) r
  dL : ∀ r ∈ Set.Icc 0 R, HasDerivAt L (u r) r
  dJ : ∀ r ∈ Set.Icc 0 R, HasDerivAt J (j r) r
  dX : ∀ r ∈ Set.Ioc 0 R, HasDerivAt X (-L r / r ^ 2) r
  dW : ∀ r ∈ Set.Ioc 0 R, HasDerivAt W (L r * J r / r ^ 4) r
  closure : ∀ r ∈ Set.Ioo 0 R,
    J r = 2 * L r * (3 * m r - r) + 2 * r * (r - 2 * m r) * u r - 2 * r * L r * b r
  density : ∀ r ∈ Set.Ioo 0 R, 0 ≤ b r
  radial : ∀ r ∈ Set.Ioo 0 R, 0 ≤ u r
  angular : ∀ r ∈ Set.Ioo 0 R, -2 * L r ≤ j r

private lemma rise {D : Set ℝ} (c : Convex ℝ D) {f g : ℝ → ℝ}
    (d : ∀ x ∈ D, HasDerivAt f (g x) x) (sg : ∀ x ∈ interior D, 0 ≤ g x) : MonotoneOn f D :=
  monotoneOn_of_hasDerivWithinAt_nonneg c
    (fun x hx => (d x hx).continuousAt.continuousWithinAt)
    (fun x hx => (d x (interior_subset hx)).hasDerivWithinAt) sg

private lemma fall {D : Set ℝ} (c : Convex ℝ D) {f g : ℝ → ℝ}
    (d : ∀ x ∈ D, HasDerivAt f (g x) x) (sg : ∀ x ∈ interior D, g x ≤ 0) : AntitoneOn f D :=
  antitoneOn_of_hasDerivWithinAt_nonpos c
    (fun x hx => (d x hx).continuousAt.continuousWithinAt)
    (fun x hx => (d x (interior_subset hx)).hasDerivWithinAt) sg

private lemma barrierSign (R M r m b L u J j : ℝ) (hr : 0 < r) (hrR : r ≤ R)
    (hm : 0 ≤ m) (hmM : m ≤ M) (hL : 0 < L) (hu : 0 ≤ u)
    (ha : 0 ≤ J + 2 * r * L)
    (hc : J = 2 * L * (3*m - r) + 2*r*(r - 2*m)*u - 2*r*L*b)
    (hj : j ≤ L * (8*b - 2)) :
    j + 2 * L + 2 * r * u + 10 * R ^ 2 * (-u / r) + 24 * M * R * (-L / r ^ 2) ≤ 0 := by
  have h1 : 2*r*L*b ≤ 6*L*M + 2*r^2*u := by
    linarith only [hc, ha, mul_le_mul_of_nonneg_left hmM hL.le,
      mul_nonneg (mul_nonneg hr.le hm) hu]
  have h2 : r * (j + 2 * L + 2 * r * u) ≤ 24*M*L + 10*r^2*u := by
    linarith only [h1, mul_le_mul_of_nonneg_left hj hr.le]
  have h3 := mul_le_mul_of_nonneg_right hrR (mul_nonneg (hm.trans hmM) hL.le)
  have h4 := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hr.le hrR 2) (mul_nonneg hr.le hu)
  field_simp
  linarith only [mul_le_mul_of_nonneg_left h2 hr.le, h3, h4]

/-- A deficit at least M/(15 R³) on the full inner optical region. -/
theorem staticDecOpticalDeficitStrong (R M : ℝ) (m b L u X W J j : ℝ → ℝ)
    (h : DecArealData R M m b L u X W J j)
    (tangentialUpper : ∀ r ∈ Set.Ioo 0 R, j r ≤ L r * (8 * b r - 2)) :
    (∃ r ∈ Set.Ioc 0 R, 7 ≤ 6 * R * X r) ∧
    (∀ r ∈ Set.Ioc 0 R, 1 / R ≤ X r ∧
      (7 ≤ 6 * R * X r → M / (15 * R ^ 3) ≤ X r ^ 2 - 2 * M / R ^ 3 - W r)) := by
  have hM := h.hM
  have hR : 0 < R := by linarith [h.outside]
  have left : (0:ℝ) ∈ Set.Icc 0 R := ⟨le_rfl, hR.le⟩
  have right : R ∈ Set.Ioc 0 R := ⟨hR, le_rfl⟩
  have right' := Set.Ioc_subset_Icc_self right
  have mm := rise (convex_Icc 0 R) h.dm (by rw [interior_Icc]; exact h.density)
  have lm := rise (convex_Icc 0 R) h.dL (by rw [interior_Icc]; exact h.radial)
  have xneg (r) (hr : r ∈ Set.Ioc 0 R) : -L r / r ^ 2 ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (h.positive r (Set.Ioc_subset_Icc_self hr)).le)
      (sq_nonneg r)
  have xm := fall (convex_Ioc 0 R) h.dX (fun r hr => xneg r (interior_subset hr))
  let A := fun r => J r + 2 * r * L r
  let Z := fun r => X r - L r / r
  have da (r) (hr : r ∈ Set.Icc 0 R) : HasDerivAt A (j r + 2 * L r + 2*r*u r) r := by
    convert (h.dJ r hr).fun_add (((hasDerivAt_id' r).const_mul 2).fun_mul (h.dL r hr)) using 1
    ring
  have am : MonotoneOn A (Set.Icc 0 R) := by
    apply rise (convex_Icc 0 R) (g := fun r => j r + 2 * L r + 2*r*u r) da
    rw [interior_Icc]; intro r hr
    linarith only [h.angular r hr, mul_nonneg hr.1.le (h.radial r hr)]
  have ann (r) (hr : r ∈ Set.Icc 0 R) : 0 ≤ A r := by
    have z : A 0 = 0 := by simp [A, h.fluxCenter]
    exact z ▸ am left hr hr.1
  have dz (r) (hr : r ∈ Set.Ioc 0 R) : HasDerivAt Z (-u r / r) r := by
    have hd := h.dL r (Set.Ioc_subset_Icc_self hr)
    have hn := hr.1.ne'
    convert (h.dX r hr).fun_sub (hd.fun_div (hasDerivAt_id' r) hn) using 1
    field_simp; ring
  have zm : AntitoneOn Z (Set.Ioc 0 R) := by
    apply fall (convex_Ioc 0 R) (g := fun r => -u r / r) dz
    rw [interior_Ioc]; intro r hr
    exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (h.radial r hr)) hr.1.le
  have zr : Z R = 0 := by simp [Z, h.anchor, h.slope]
  have znn (r) (hr : r ∈ Set.Ioc 0 R) : 0 ≤ Z r := zr ▸ zm hr right hr.2
  let F := fun r => A r + 10 * R^2 * Z r + 24 * M * R * (X r - 1/R)
  have fm : AntitoneOn F (Set.Ioc 0 R) := by
    apply fall (convex_Ioc 0 R) (g := fun r => j r + 2 * L r + 2 * r * u r +
      10 * R^2 * (-u r / r) + 24 * M * R * (-L r / r ^ 2))
    · intro r hr
      exact ((da r (Set.Ioc_subset_Icc_self hr)).fun_add ((dz r hr).const_mul (10*R^2))).fun_add
        (((h.dX r hr).sub_const (1/R)).const_mul (24*M*R))
    · rw [interior_Ioc]; intro r hr
      have hc : r ∈ Set.Icc 0 R := ⟨hr.1.le, hr.2.le⟩
      have m0 : 0 ≤ m r := by rw [← h.center]; exact mm left hc hc.1
      have m1 : m r ≤ M := by rw [← h.mass]; exact mm hc right' hc.2
      exact barrierSign R M r (m r) (b r) (L r) (u r) (J r) (j r) hr.1 hr.2.le
        m0 m1 (h.positive r hc) (h.radial r hr) (ann r hc) (h.closure r hr) (tangentialUpper r hr)
  have fr : F R = 6*M := by
    dsimp [F]; rw [zr, h.anchor]; dsimp [A]; rw [h.flux, h.slope]; ring
  let P := fun r => A r / r^2 + 2 * Z r
  let K := 2*M / (5*R^2)
  have zone (r) (hr : r ∈ Set.Ioc 0 R) (hx : 6*R*X r ≤ 7) : K ≤ P r := by
    have fa := fm hr right hr.2
    rw [fr] at fa
    change 6*M ≤ A r + 10 * R^2 * Z r + 24 * M * R * (X r - 1/R) at fa
    have cut : 24 * M * R * (X r - 1/R) ≤ 4*M := by
      field_simp
      linarith only [hx]
    have ha := ann r (Set.Ioc_subset_Icc_self hr)
    have hrs := hr.1
    have aa : A r ≤ 5 * R^2 * (A r / r^2) := by
      field_simp
      nlinarith [pow_le_pow_left₀ hrs.le hr.2 2]
    dsimp [K, P]
    apply (div_le_iff₀ (by positivity : 0 < 5*R^2)).mpr
    linarith only [aa, cut, fa]
  let D := fun r => X r ^ 2 - 2*M/R^3 - W r
  have dd (r) (hr : r ∈ Set.Ioc 0 R) : HasDerivAt D ((-L r / r^2) * P r) r := by
    have hn := hr.1.ne'
    convert (((h.dX r hr).fun_pow 2).sub_const (2*M/R^3)).fun_sub (h.dW r hr) using 1
    dsimp [P, A, Z]
    norm_num
    field_simp; ring
  have dm : AntitoneOn D (Set.Ioc 0 R) := by
    apply fall (convex_Ioc 0 R) (g := fun r => (-L r / r^2) * P r) dd
    intro r hi
    have hr := interior_subset hi
    apply mul_nonpos_of_nonpos_of_nonneg (xneg r hr)
    exact add_nonneg (div_nonneg (ann r (Set.Ioc_subset_Icc_self hr)) (sq_nonneg _))
      (mul_nonneg (by norm_num) (znn r hr))
  constructor
  · have l0 := h.positive 0 left
    have l1 := lm left right' hR.le
    rw [h.slope] at l1
    let t := R * L 0 / 2
    have ht : t ∈ Set.Ioc 0 R := ⟨by dsimp [t]; positivity,
      by dsimp [t]; nlinarith [mul_le_mul_of_nonneg_left l1 hR.le]⟩
    refine ⟨t, ht, ?_⟩
    have low : L 0 / t ≤ X t := by
      have zz := znn t ht
      exact (div_le_div_of_nonneg_right (lm left (Set.Ioc_subset_Icc_self ht) ht.1.le) ht.1.le).trans
        (sub_nonneg.mp zz)
    have e : 6*R*(L 0/t) = 12 := by dsimp [t]; field_simp; ring
    linarith only [e, mul_le_mul_of_nonneg_left low (show 0 ≤ 6*R by positivity)]
  intro r hr
  refine ⟨by rw [← h.anchor]; exact xm hr right hr.2, ?_⟩
  intro hx
  have cont : ContinuousOn (fun t => 6*R*X t) (Set.Icc r R) := by
    intro t ht
    exact ((h.dX t (Set.Icc_subset_Ioc_left hr.1 ht)).const_mul (6*R)).continuousAt.continuousWithinAt
  have xR : 6*R*X R ≤ 7 := by rw [h.anchor]; field_simp; norm_num
  obtain ⟨c, hc, eq⟩ := intermediate_value_Icc' hr.2 cont (show 7 ∈ Set.Icc (6*R*X R) (6*R*X r) from ⟨xR, hx⟩)
  have cp : 0 < c := hr.1.trans_le hc.1
  have co : c ∈ Set.Ioc 0 R := ⟨cp, hc.2⟩
  have adj : AntitoneOn (fun t => D t - K * X t) (Set.Icc c R) := by
    apply fall (convex_Icc c R) (g := fun t => (-L t / t^2) * P t - K * (-L t / t^2))
    · intro t ht
      have ho := Set.Icc_subset_Ioc_left cp ht
      exact (dd t ho).fun_sub ((h.dX t ho).const_mul K)
    · intro t hi
      have ht := interior_subset hi
      have ho := Set.Icc_subset_Ioc_left cp ht
      have near : 6*R*X t ≤ 7 := by
        rw [← eq]; exact mul_le_mul_of_nonneg_left (xm co ho ht.1) (by positivity)
      linarith only [mul_le_mul_of_nonpos_left (zone t ho near) (xneg t ho)]
  have edge : D R = 0 := by dsimp [D]; rw [h.anchor, h.potential]; ring
  have step := adj (show c ∈ Set.Icc c R from ⟨le_rfl, hc.2⟩) ⟨hc.2, le_rfl⟩ hc.2
  change D R - K * X R ≤ D c - K * X c at step
  rw [edge, h.anchor] at step
  have ce : X c = 7 / (6*R) := by
    apply (eq_div_iff (by positivity : (6*R:ℝ) ≠ 0)).mpr
    exact (mul_comm _ _).trans eq
  rw [ce] at step
  have exactGap : K * (7 / (6*R)) - K * (1/R) = M / (15*R^3) := by
    dsimp [K]; field_simp; ring
  exact (show M / (15*R^3) ≤ D c by linarith only [step, exactGap]).trans (dm hr co hc.1)

theorem staticDecOpticalDeficit (R M : ℝ) (m b L u X W J j : ℝ → ℝ)
    (h : DecArealData R M m b L u X W J j)
    (tangentialUpper : ∀ r ∈ Set.Ioo 0 R, j r ≤ L r * (8 * b r - 2)) :
    (∃ r ∈ Set.Ioc 0 R, 7 ≤ 6 * R * X r) ∧
    (∀ r ∈ Set.Ioc 0 R, 1 / R ≤ X r ∧
      (7 ≤ 6 * R * X r → 2 * M / (77 * R ^ 3) ≤ X r ^ 2 - 2 * M / R ^ 3 - W r)) := by
  obtain ⟨nonempty, strong⟩ := staticDecOpticalDeficitStrong R M m b L u X W J j h tangentialUpper
  refine ⟨nonempty, fun r hr => ⟨(strong r hr).1, fun hx => ?_⟩⟩
  have hM := h.hM
  have hR : 0 < R := by linarith [h.outside]
  apply le_trans _ ((strong r hr).2 hx)
  field_simp
  norm_num
