import Mathlib

open Real Filter Topology

noncomputable section
namespace SmallComplete

lemma deriv_nonneg_of_left_max {g : ℝ → ℝ} {d a r : ℝ} (hr : 0 < r) (hg : HasDerivAt g d a)
    (hmax : ∀ t, a - r ≤ t → t ≤ a → g t ≤ g a) : 0 ≤ d := by
  have h1 : Tendsto (slope g a) (𝓝[≠] a) (𝓝 d) := hasDerivAt_iff_tendsto_slope.mp hg
  have h2 : Tendsto (slope g a) (𝓝[<] a) (𝓝 d) :=
    h1.mono_left (nhdsWithin_mono _ (fun t ht => ne_of_lt ht))
  refine ge_of_tendsto h2 ?_
  have hmem : Set.Ioo (a - r) a ∈ 𝓝[<] a := Ioo_mem_nhdsLT (by linarith)
  filter_upwards [hmem] with t ht
  rw [slope_def_field]
  have hta : t - a < 0 := by linarith [ht.2]
  have hg' : g t - g a ≤ 0 := by linarith [hmax t (le_of_lt ht.1) (le_of_lt ht.2)]
  exact div_nonneg_of_nonpos hg' (le_of_lt hta)

lemma final_alg (c C B a hv χ0 χs0 ε S : ℝ) (hc : 0 < c) (hC : 0 ≤ C) (ha : 0 < a)
    (hB : 0 ≤ B) (hε : ε = c * a ^ 2 / (16 * (C + 1) * (B + 1))) (hhva : a ≤ hv)
    (hχ : hv + ε * S ≤ χ0) (hχB : χ0 ≤ B) (hS : 0 ≤ S)
    (hds : -(c / 2 * hv ^ 2) ≤ χs0) (hHJ : χs0 ≤ -c * χ0 ^ 2 + C * (4 * ε * (ε * S))) :
    False := by
  have hεpos : 0 < ε := by rw [hε]; positivity
  have hv0 : 0 ≤ hv := le_trans (le_of_lt ha) hhva
  have hεS0 : 0 ≤ ε * S := mul_nonneg (le_of_lt hεpos) hS
  have hχv : hv ≤ χ0 := by linarith
  have hεS : ε * S ≤ B := by linarith
  have hsq : hv ^ 2 ≤ χ0 ^ 2 := pow_le_pow_left₀ hv0 hχv 2
  have h2 : C * (4 * ε * (ε * S)) ≤ C * (4 * ε * B) := by
    apply mul_le_mul_of_nonneg_left _ hC
    exact mul_le_mul_of_nonneg_left hεS (by positivity)
  have h3 := mul_le_mul_of_nonneg_left hsq (le_of_lt hc)
  have key : c / 2 * hv ^ 2 ≤ C * (4 * ε * B) := by linarith
  have ha2 : c / 2 * a ^ 2 ≤ c / 2 * hv ^ 2 := by
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact pow_le_pow_left₀ (le_of_lt ha) hhva 2
  have hfin : C * (4 * ε * B) ≤ c * a ^ 2 / 4 := by
    rw [hε]
    have hCB : C * B ≤ (C + 1) * (B + 1) := by nlinarith
    rw [show C * (4 * (c * a ^ 2 / (16 * (C + 1) * (B + 1))) * B)
        = (c * a ^ 2 / 4) * (C * B / ((C + 1) * (B + 1))) by field_simp; ring]
    have : C * B / ((C + 1) * (B + 1)) ≤ 1 := by
      rw [div_le_one (by positivity)]; exact hCB
    have hca : 0 ≤ c * a ^ 2 / 4 := by positivity
    exact mul_le_of_le_one_right hca this
  have hca : 0 < c * a ^ 2 := by positivity
  linarith

lemma hj_upper (c C B : ℝ) (χ χs χx χy : ℝ → ℝ → ℝ → ℝ) (hc : 0 < c) (hC : 0 ≤ C)
    (hcont : Continuous (fun p : ℝ × ℝ × ℝ => χ p.1 p.2.1 p.2.2))
    (hs : ∀ s x y, HasDerivAt (fun t => χ t x y) (χs s x y) s)
    (hx : ∀ s x y, HasDerivAt (fun t => χ s t y) (χx s x y) x)
    (hy : ∀ s x y, HasDerivAt (fun t => χ s x t) (χy s x y) y)
    (hB : ∀ s x y, |χ s x y| ≤ B)
    (hHJ : ∀ s x y, χs s x y ≤ -c * χ s x y ^ 2 + C * (χx s x y ^ 2 + χy s x y ^ 2)) :
    ∀ s x y, χ s x y ≤ 0 := by
  intro s1 x1 y1
  by_contra hneg
  push_neg at hneg
  set a := χ s1 x1 y1 with ha_def
  have hB0 : 0 ≤ B := le_trans (abs_nonneg _) (hB s1 x1 y1)
  have hχB : ∀ s x y, χ s x y ≤ B := fun s x y => le_trans (le_abs_self _) (hB s x y)
  have haB : a ≤ B := hχB s1 x1 y1
  set ε : ℝ := c * a ^ 2 / (16 * (C + 1) * (B + 1)) with hε
  have hεpos : 0 < ε := by positivity
  set q : ℝ := c * a / 2 with hq
  have hqpos : 0 < q := by positivity
  set slo : ℝ := s1 - (1 - a / (a + B + 1)) / q with hslo
  have hD0 : 1 + q * (slo - s1) = a / (a + B + 1) := by
    rw [hslo]; field_simp; ring
  have hD0pos : 0 < a / (a + B + 1) := by positivity
  have hDpos : ∀ s, slo ≤ s → 0 < 1 + q * (s - s1) := by
    intro s hs'
    have : 1 + q * (slo - s1) ≤ 1 + q * (s - s1) := by nlinarith
    linarith
  have hslo_lt : slo < s1 := by
    have h1 : a / (a + B + 1) < 1 := by
      rw [div_lt_one (by positivity)]; linarith
    have : 0 < (1 - a / (a + B + 1)) / q := div_pos (by linarith) hqpos
    linarith
  set R : ℝ := Real.sqrt ((2 * B + 1) / ε) with hR
  have hR2 : ε * R ^ 2 = 2 * B + 1 := by
    rw [hR, Real.sq_sqrt (by positivity)]; field_simp
  have hR0 : 0 ≤ R := Real.sqrt_nonneg _
  set Φ : ℝ × ℝ × ℝ → ℝ := fun p => χ p.1 p.2.1 p.2.2 - a / (1 + q * (p.1 - s1))
      - ε * ((p.2.1 - x1) ^ 2 + (p.2.2 - y1) ^ 2) with hΦ
  set K : Set (ℝ × ℝ × ℝ) :=
    Set.Icc slo s1 ×ˢ (Set.Icc (x1 - R) (x1 + R) ×ˢ Set.Icc (y1 - R) (y1 + R)) with hK
  have hKc : IsCompact K := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  have h0K : (s1, x1, y1) ∈ K := by
    refine ⟨⟨le_of_lt hslo_lt, le_refl _⟩, ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩⟩
  have hΦcont : ContinuousOn Φ K := by
    have hden : ContinuousOn (fun p : ℝ × ℝ × ℝ => a / (1 + q * (p.1 - s1))) K := by
      apply ContinuousOn.div continuousOn_const (by fun_prop)
      intro p hp
      exact (hDpos p.1 hp.1.1).ne'
    exact (hcont.continuousOn.sub hden).sub (by fun_prop)
  obtain ⟨p, hpK, hpmax⟩ := hKc.exists_isMaxOn ⟨_, h0K⟩ hΦcont
  have hΦ0 : Φ (s1, x1, y1) = 0 := by
    simp only [hΦ]; rw [← ha_def]; simp
  have hΦp : 0 ≤ Φ p := by
    have := hpmax h0K; simp only [Set.mem_setOf_eq] at this; linarith
  obtain ⟨s', x', y'⟩ := p
  obtain ⟨⟨hs'lo, hs'hi⟩, ⟨hx'lo, hx'hi⟩, ⟨hy'lo, hy'hi⟩⟩ := hpK
  have hD' : 0 < 1 + q * (s' - s1) := hDpos s' hs'lo
  have hD'le : 1 + q * (s' - s1) ≤ 1 := by nlinarith
  set D := 1 + q * (s' - s1) with hDdef
  set hv := a / D with hhv
  have hhva : a ≤ hv := by
    rw [hhv, le_div_iff₀ hD']; nlinarith
  -- transverse global maximality at time s'
  have htrans : ∀ x y, Φ (s', x, y) ≤ Φ (s', x', y') := by
    intro x y
    by_cases hin : (x1 - R ≤ x ∧ x ≤ x1 + R) ∧ (y1 - R ≤ y ∧ y ≤ y1 + R)
    · exact hpmax ⟨⟨hs'lo, hs'hi⟩, ⟨hin.1.1, hin.1.2⟩, ⟨hin.2.1, hin.2.2⟩⟩
    · have hbig : R ^ 2 ≤ (x - x1) ^ 2 + (y - y1) ^ 2 := by
        rcases not_and_or.mp hin with h | h
        · have : R ≤ |x - x1| := by
            rcases not_and_or.mp h with h' | h'
            · push_neg at h'; rw [abs_of_neg (by linarith)]; linarith
            · push_neg at h'; rw [abs_of_pos (by linarith)]; linarith
          have := mul_self_le_mul_self hR0 this
          rw [← sq, ← sq, sq_abs] at this
          nlinarith [sq_nonneg (y - y1)]
        · have : R ≤ |y - y1| := by
            rcases not_and_or.mp h with h' | h'
            · push_neg at h'; rw [abs_of_neg (by linarith)]; linarith
            · push_neg at h'; rw [abs_of_pos (by linarith)]; linarith
          have := mul_self_le_mul_self hR0 this
          rw [← sq, ← sq, sq_abs] at this
          nlinarith [sq_nonneg (x - x1)]
      have hpen : 2 * B + 1 ≤ ε * ((x - x1) ^ 2 + (y - y1) ^ 2) := by
        rw [← hR2]; exact mul_le_mul_of_nonneg_left hbig (le_of_lt hεpos)
      have hhv0 : 0 ≤ a / (1 + q * (s' - s1)) := le_of_lt (div_pos hneg hD')
      have : Φ (s', x, y) < 0 := by
        simp only [hΦ]
        linarith [hχB s' x y]
      linarith
  -- time slice: maximality on [slo, s']
  have htime : ∀ t, slo ≤ t → t ≤ s' → Φ (t, x', y') ≤ Φ (s', x', y') := by
    intro t ht1 ht2
    exact hpmax ⟨⟨ht1, le_trans ht2 hs'hi⟩, ⟨hx'lo, hx'hi⟩, ⟨hy'lo, hy'hi⟩⟩
  -- s' > slo
  have hs'gt : slo < s' := by
    rcases lt_or_eq_of_le hs'lo with h | h
    · exact h
    · exfalso
      have h2 : s' = slo := h.symm
      have hval : a / (1 + q * (s' - s1)) = a + B + 1 := by
        rw [h2, hD0]; field_simp
      have hεS0 : 0 ≤ ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2) := by positivity
      have hlt : Φ (s', x', y') < 0 := by
        have e : Φ (s', x', y') = χ s' x' y' - a / (1 + q * (s' - s1))
            - ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2) := rfl
        rw [e, hval]
        linarith [hχB s' x' y']
      linarith
  -- derivative in x
  have hdx : χx s' x' y' = 2 * ε * (x' - x1) := by
    have hd : HasDerivAt (fun t => Φ (s', t, y'))
        (χx s' x' y' - 0 - ε * (2 * (x' - x1))) x' := by
      have h1 := (hx s' x' y').sub (hasDerivAt_const x' (a / (1 + q * (s' - s1))))
      have h2 : HasDerivAt (fun t : ℝ => ε * ((t - x1) ^ 2 + (y' - y1) ^ 2))
          (ε * (2 * (x' - x1))) x' := by
        have := (((hasDerivAt_id x').sub_const x1).pow 2).add_const ((y' - y1) ^ 2)
        have := this.const_mul ε
        simpa using this
      exact h1.sub h2
    have hmax : IsLocalMax (fun t => Φ (s', t, y')) x' :=
      Filter.Eventually.of_forall (fun t => htrans t y')
    have := hmax.hasDerivAt_eq_zero hd
    linarith
  have hdy : χy s' x' y' = 2 * ε * (y' - y1) := by
    have hd : HasDerivAt (fun t => Φ (s', x', t))
        (χy s' x' y' - 0 - ε * (2 * (y' - y1))) y' := by
      have h1 := (hy s' x' y').sub (hasDerivAt_const y' (a / (1 + q * (s' - s1))))
      have h2 : HasDerivAt (fun t : ℝ => ε * ((x' - x1) ^ 2 + (t - y1) ^ 2))
          (ε * (2 * (y' - y1))) y' := by
        have := (((hasDerivAt_id y').sub_const y1).pow 2).const_add ((x' - x1) ^ 2)
        have := this.const_mul ε
        simpa using this
      exact h1.sub h2
    have hmax : IsLocalMax (fun t => Φ (s', x', t)) y' :=
      Filter.Eventually.of_forall (fun t => htrans x' t)
    have := hmax.hasDerivAt_eq_zero hd
    linarith
  -- derivative in s (left maximum)
  have hds : -(a * q) / D ^ 2 ≤ χs s' x' y' := by
    have hh : HasDerivAt (fun t : ℝ => a / (1 + q * (t - s1))) (-(a * q) / D ^ 2) s' := by
      have hlin : HasDerivAt (fun t : ℝ => 1 + q * (t - s1)) q s' := by
        simpa using (((hasDerivAt_id s').sub_const s1).const_mul q).const_add 1
      have := (hasDerivAt_const s' a).div hlin hD'.ne'
      have e : (fun t : ℝ => a / (1 + q * (t - s1)))
          = ((fun _ : ℝ => a) / fun t : ℝ => 1 + q * (t - s1)) := by
        funext t; simp
      rw [e]
      convert this using 1
      rw [hDdef]; ring
    have hd : HasDerivAt (fun t => χ t x' y' - a / (1 + q * (t - s1))
        - ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2))
        (χs s' x' y' - (-(a * q) / D ^ 2) - 0) s' :=
      ((hs s' x' y').sub hh).sub (hasDerivAt_const s' _)
    have := deriv_nonneg_of_left_max (sub_pos.mpr hs'gt) hd
      (fun t ht1 ht2 => htime t (by linarith) ht2)
    linarith
  -- algebra
  have hΦp' : hv + ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2) ≤ χ s' x' y' := by
    have e : Φ (s', x', y') = χ s' x' y' - hv - ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2) := rfl
    have := hΦp; rw [e] at this; linarith
  have hS0' : 0 ≤ (x' - x1) ^ 2 + (y' - y1) ^ 2 := by positivity
  have hεS0 : 0 ≤ ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2) := by positivity
  have hχpos : hv ≤ χ s' x' y' := by linarith
  have hv0' : 0 ≤ hv := le_trans (le_of_lt hneg) hhva
  have hεS : ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2) ≤ B := by
    linarith [hχB s' x' y']
  have hHJ' := hHJ s' x' y'
  rw [hdx, hdy] at hHJ'
  have hgrad : (2 * ε * (x' - x1)) ^ 2 + (2 * ε * (y' - y1)) ^ 2
      = 4 * ε * (ε * ((x' - x1) ^ 2 + (y' - y1) ^ 2)) := by ring
  rw [hgrad] at hHJ'
  have hq' : a * q / D ^ 2 = c / 2 * hv ^ 2 := by
    rw [hhv, hq]; field_simp
  have hds' : -(c / 2 * hv ^ 2) ≤ χs s' x' y' := by
    rw [← hq', ← neg_div]; exact hds
  clear_value Φ K R slo q ε D hv
  exact final_alg c C B a hv (χ s' x' y') (χs s' x' y') ε ((x' - x1) ^ 2 + (y' - y1) ^ 2)
    hc hC hneg hB0 hε hhva hΦp' (hχB s' x' y') hS0' hds' hHJ'

lemma hj_rigid (c C B : ℝ) (χ χs χx χy : ℝ → ℝ → ℝ → ℝ) (hc : 0 < c) (hC : 0 ≤ C)
    (hcont : Continuous (fun p : ℝ × ℝ × ℝ => χ p.1 p.2.1 p.2.2))
    (hs : ∀ s x y, HasDerivAt (fun t => χ t x y) (χs s x y) s)
    (hx : ∀ s x y, HasDerivAt (fun t => χ s t y) (χx s x y) x)
    (hy : ∀ s x y, HasDerivAt (fun t => χ s x t) (χy s x y) y)
    (hB : ∀ s x y, |χ s x y| ≤ B)
    (hHJ : ∀ s x y, χs s x y ≤ -c * χ s x y ^ 2 + C * (χx s x y ^ 2 + χy s x y ^ 2)) :
    ∀ s x y, χ s x y = 0 := by
  intro s x y
  have h1 := hj_upper c C B χ χs χx χy hc hC hcont hs hx hy hB hHJ s x y
  have hcont' : Continuous (fun p : ℝ × ℝ × ℝ => -χ (-p.1) p.2.1 p.2.2) := by
    have hm : Continuous (fun p : ℝ × ℝ × ℝ => ((-p.1, p.2.1, p.2.2) : ℝ × ℝ × ℝ)) := by
      fun_prop
    exact (hcont.comp hm).neg
  have h2 := hj_upper c C B (fun s x y => -χ (-s) x y) (fun s x y => χs (-s) x y)
    (fun s x y => -χx (-s) x y) (fun s x y => -χy (-s) x y) hc hC hcont'
    (by
      intro s x y
      have h := ((hs (-s) x y).comp s (hasDerivAt_neg s)).neg
      exact h.congr_deriv (by ring))
    (fun s x y => (hx (-s) x y).neg)
    (fun s x y => (hy (-s) x y).neg)
    (fun s x y => by simpa [abs_neg] using hB (-s) x y)
    (fun s x y => by
      have := hHJ (-s) x y
      simp only [neg_sq]
      exact this)
    (-s) x y
  simp only [neg_neg] at h2
  linarith

lemma grad_bound (w p ψx ψs ψsx K : ℝ) (hw : 1 ≤ w) (hK : |ψx| ≤ K) :
    ψsx ^ 2 ≤ 2 * (p * ψx * -ψs + w * -ψsx) ^ 2 + 2 * (p ^ 2 * K ^ 2) * ψs ^ 2 := by
  have hw2 : 1 ≤ w ^ 2 := by nlinarith
  have e1 : ψsx ^ 2 ≤ (w * ψsx) ^ 2 := by
    rw [mul_pow]
    nlinarith [sq_nonneg ψsx]
  have e2 : w * ψsx = -(p * ψx * -ψs + w * -ψsx) - p * ψx * ψs := by ring
  have hx2 : ψx ^ 2 ≤ K ^ 2 := sq_le_sq' (abs_le.mp hK).1 (abs_le.mp hK).2
  have hb : (p * ψx * ψs) ^ 2 ≤ p ^ 2 * K ^ 2 * ψs ^ 2 := by
    rw [mul_pow, mul_pow]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hx2 (sq_nonneg p))
      (sq_nonneg ψs)
  rw [e2] at e1
  set A := p * ψx * -ψs + w * -ψsx
  set Bv := p * ψx * ψs
  nlinarith [sq_nonneg (A - Bv)]

lemma final_pw (p w ψs ψss Γ Q X K : ℝ) (hp : 0 < p) (hw1 : 1 ≤ w) (hw2 : w ≤ 2)
    (hΓ : 0 ≤ Γ) (hQ0 : 0 ≤ Q) (hss : -(Γ * Q) ≤ ψss)
    (hQb : Q ≤ 2 * X + 4 * (p ^ 2 * K ^ 2) * ψs ^ 2) (hpK : 16 * Γ * K ^ 2 * p ≤ 1) :
    p * ψs * -ψs + w * -ψss ≤ -(p / 8) * (w * -ψs) ^ 2 + 4 * Γ * X := by
  have h1 : w * -ψss ≤ w * (Γ * Q) := mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  have h2 : w * (Γ * Q) ≤ 2 * (Γ * Q) := mul_le_mul_of_nonneg_right hw2 (mul_nonneg hΓ hQ0)
  have h3 : Γ * Q ≤ Γ * (2 * X + 4 * (p ^ 2 * K ^ 2) * ψs ^ 2) :=
    mul_le_mul_of_nonneg_left hQb hΓ
  have h3' : Γ * (2 * X + 4 * (p ^ 2 * K ^ 2) * ψs ^ 2)
      = 2 * (Γ * X) + (8 * Γ * K ^ 2 * p) * (p * ψs ^ 2) / 2 := by ring
  have h4 : (8 * Γ * K ^ 2 * p) * (p * ψs ^ 2) ≤ (1 / 2) * (p * ψs ^ 2) :=
    mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  have h5 : (w * -ψs) ^ 2 ≤ 4 * ψs ^ 2 := by
    rw [mul_pow, neg_sq]
    have : w ^ 2 ≤ 4 := by nlinarith
    exact mul_le_mul_of_nonneg_right this (sq_nonneg ψs)
  have h6 : p * ψs * -ψs = -(p * ψs ^ 2) := by ring
  have h7 : (p / 8) * (w * -ψs) ^ 2 ≤ (p / 8) * (4 * ψs ^ 2) :=
    mul_le_mul_of_nonneg_left h5 (by positivity)
  have h8 : -(p / 8) * (w * -ψs) ^ 2 = -((p / 8) * (w * -ψs) ^ 2) := by ring
  have h9 : (p / 8) * (4 * ψs ^ 2) = (1 / 2) * (p * ψs ^ 2) := by ring
  rw [h6, h8]
  rw [h3'] at h3
  rw [h9] at h7
  linarith

lemma pointwise_hj (β M K F0 F ψ ψs ψss ψx ψy ψsx ψsy p : ℝ) (hψ : 0 < ψ) (hψM : ψ ≤ M)
    (hF : F0 ≤ F) (hF0 : 0 < F0) (hxK : |ψx| ≤ K) (hyK : |ψy| ≤ K) (hp : 0 < p)
    (hpM : p * M ≤ 1) (hpK : 16 * (2 * |β| * M / F0) * K ^ 2 * p ≤ 1)
    (hT : 0 ≤ 2 * F * ψ ^ 3 * ψss + 4 * β * ψ ^ 4 * (ψsx ^ 2 + ψsy ^ 2)) :
    p * ψs * -ψs + (1 + p * ψ) * -ψss ≤
      -(p / 8) * ((1 + p * ψ) * -ψs) ^ 2
        + 4 * (2 * |β| * M / F0) * ((p * ψx * -ψs + (1 + p * ψ) * -ψsx) ^ 2
          + (p * ψy * -ψs + (1 + p * ψ) * -ψsy) ^ 2) := by
  obtain ⟨Γ, hΓ⟩ : ∃ Γ, Γ = 2 * |β| * M / F0 := ⟨_, rfl⟩
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = ψsx ^ 2 + ψsy ^ 2 := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, w = 1 + p * ψ := ⟨_, rfl⟩
  rw [← hΓ, ← hw]
  rw [← hΓ] at hpK
  rw [← hQ] at hT
  have hFpos : 0 < F := lt_of_lt_of_le hF0 hF
  have hQ0 : 0 ≤ Q := by rw [hQ]; positivity
  have hM0 : 0 < M := lt_of_lt_of_le hψ hψM
  have hΓ0 : 0 ≤ Γ := by
    rw [hΓ]
    exact div_nonneg (mul_nonneg (mul_nonneg (by norm_num) (abs_nonneg β)) hM0.le) hF0.le
  have hw1 : 1 ≤ w := by rw [hw]; nlinarith
  have hw2 : w ≤ 2 := by rw [hw]; nlinarith
  have hss : -(Γ * Q) ≤ ψss := by
    have h1 : -(4 * |β| * ψ ^ 4 * Q) ≤ 2 * F * ψ ^ 3 * ψss := by
      have : 4 * β * ψ ^ 4 * Q ≤ 4 * |β| * ψ ^ 4 * Q := by
        have hb : β ≤ |β| := le_abs_self β
        have : 0 ≤ 4 * ψ ^ 4 * Q := by positivity
        nlinarith
      linarith
    have h2 : -(2 * |β| * ψ * Q / F) ≤ ψss := by
      rw [neg_le, le_div_iff₀ hFpos]
      have hψ3' : 0 < 2 * ψ ^ 3 := by positivity
      refine le_of_mul_le_mul_right ?_ hψ3'
      nlinarith [h1]
    have h3 : 2 * |β| * ψ * Q / F ≤ Γ * Q := by
      rw [hΓ, div_le_iff₀ hFpos]
      have e : 2 * |β| * M / F0 * Q * F = (2 * |β| * Q) * (M * F / F0) := by ring
      rw [e]
      have hMF : ψ ≤ M * F / F0 := by
        rw [le_div_iff₀ hF0]
        nlinarith
      have h0 : 0 ≤ 2 * |β| * Q := by positivity
      have := mul_le_mul_of_nonneg_left hMF h0
      linarith
    linarith
  have hgx := grad_bound w p ψx ψs ψsx K hw1 hxK
  have hgy := grad_bound w p ψy ψs ψsy K hw1 hyK
  have hQb : Q ≤ 2 * ((p * ψx * -ψs + w * -ψsx) ^ 2 + (p * ψy * -ψs + w * -ψsy) ^ 2)
      + 4 * (p ^ 2 * K ^ 2) * ψs ^ 2 := by
    rw [hQ]; linarith
  exact final_pw p w ψs ψss Γ Q _ K hp hw1 hw2 hΓ0 hQ0 hss hQb hpK

/-- **Small curvature on a full null hyperplane: Riccati–Hamilton–Jacobi rigidity, and achronal ANEC
for the conformal-anomaly model with `α = 0`.**
Setting (bridge by hand + computer algebra, not certified here): `g = ψ⁻² η` with
`η = -2 ds du + dx² + dy²` on all of `ℝ⁴`, the null hyperplane `u = const` with coordinates
`(s, x, y)`, its generators `x, y = const` with affinely parametrised tangent `k = ψ² ∂_s`.
For every conformally flat metric of this form and every `α, β` the exact identity
`S_cl(k, k) = (f - 2βτ) κ - f'' + 4 β ψ⁴ (ψ_sx² + ψ_sy²)` holds, where `S_cl = G - T^Q[α, β]`,
`κ = R_kk = 2 ψ³ ψ_ss`, `f = 1 - (α/3) R`, `' = ψ² ∂_s`, `τ` the screen trace of the Schouten
tensor. For `α = 0` the null energy condition of the classical part in the direction `k` reads
`0 ≤ 2 F ψ³ ψ_ss + 4 β ψ⁴ (ψ_sx² + ψ_sy²)` with `F = 1 - 2βτ` (the hypothesis of (2)).
(1) Rigidity: a bounded, jointly continuous function `χ` on `ℝ × ℝ²` with partial derivatives
`χs, χx, χy` that satisfies `χs ≤ -c χ² + C (χx² + χy²)` everywhere (`c > 0`, `C ≥ 0`) vanishes
identically.
(2) `α = 0`, every `β`: if `m ≤ ψ ≤ M` (`m > 0`), `|ψ_s|, |ψ_x|, |ψ_y| ≤ K`, `F ≥ F0 > 0` and the
null energy condition of the classical part holds in the direction `k` at every point of the
hyperplane, then `ψ_s = ψ_ss = 0` on the whole hyperplane: `R_kk = 0` on every generator, so the
ANEC integral of every generator vanishes.
(3) The boundedness in (1) cannot be dropped: `χ = eˣ` satisfies the inequality with `c = 1`,
`C = 2` (transverse exponential growth, the mechanism of the tube and pinched-region witnesses). -/
theorem small_complete_alpha_zero :
    -- (1) Riccati–Hamilton–Jacobi rigidity on a full null hyperplane
    (∀ (c C B : ℝ) (χ χs χx χy : ℝ → ℝ → ℝ → ℝ), 0 < c → 0 ≤ C →
      Continuous (fun p : ℝ × ℝ × ℝ => χ p.1 p.2.1 p.2.2) →
      (∀ s x y, HasDerivAt (fun t => χ t x y) (χs s x y) s) →
      (∀ s x y, HasDerivAt (fun t => χ s t y) (χx s x y) x) →
      (∀ s x y, HasDerivAt (fun t => χ s x t) (χy s x y) y) →
      (∀ s x y, |χ s x y| ≤ B) →
      (∀ s x y, χs s x y ≤ -c * χ s x y ^ 2 + C * (χx s x y ^ 2 + χy s x y ^ 2)) →
      ∀ s x y, χ s x y = 0) ∧
    -- (2) α = 0: the conformal factor is constant along every generator of the hyperplane
    (∀ (β m M K F0 : ℝ) (ψ ψs ψss ψx ψy ψsx ψsy F : ℝ → ℝ → ℝ → ℝ), 0 < m → 0 < F0 →
      Continuous (fun p : ℝ × ℝ × ℝ => ψ p.1 p.2.1 p.2.2) →
      Continuous (fun p : ℝ × ℝ × ℝ => ψs p.1 p.2.1 p.2.2) →
      (∀ s x y, HasDerivAt (fun t => ψ t x y) (ψs s x y) s) →
      (∀ s x y, HasDerivAt (fun t => ψs t x y) (ψss s x y) s) →
      (∀ s x y, HasDerivAt (fun t => ψ s t y) (ψx s x y) x) →
      (∀ s x y, HasDerivAt (fun t => ψ s x t) (ψy s x y) y) →
      (∀ s x y, HasDerivAt (fun t => ψs s t y) (ψsx s x y) x) →
      (∀ s x y, HasDerivAt (fun t => ψs s x t) (ψsy s x y) y) →
      (∀ s x y, m ≤ ψ s x y ∧ ψ s x y ≤ M) →
      (∀ s x y, |ψs s x y| ≤ K ∧ |ψx s x y| ≤ K ∧ |ψy s x y| ≤ K) →
      (∀ s x y, F0 ≤ F s x y) →
      (∀ s x y, 0 ≤ 2 * F s x y * ψ s x y ^ 3 * ψss s x y
          + 4 * β * ψ s x y ^ 4 * (ψsx s x y ^ 2 + ψsy s x y ^ 2)) →
      ∀ s x y, ψs s x y = 0 ∧ ψss s x y = 0) ∧
    -- (3) boundedness is necessary in (1)
    (∃ χ χs χx χy : ℝ → ℝ → ℝ → ℝ,
      Continuous (fun p : ℝ × ℝ × ℝ => χ p.1 p.2.1 p.2.2) ∧
      (∀ s x y, HasDerivAt (fun t => χ t x y) (χs s x y) s) ∧
      (∀ s x y, HasDerivAt (fun t => χ s t y) (χx s x y) x) ∧
      (∀ s x y, HasDerivAt (fun t => χ s x t) (χy s x y) y) ∧
      (∀ s x y, χs s x y ≤ -1 * χ s x y ^ 2 + 2 * (χx s x y ^ 2 + χy s x y ^ 2)) ∧
      χ 0 0 0 ≠ 0) := by
  refine ⟨?_, ?_, ?_⟩
  · exact hj_rigid
  · intro β m M K F0 ψ ψs ψss ψx ψy ψsx ψsy F hm hF0 hψc hψsc hψs hψss hψx hψy hψsx hψsy
      hbd hK hFF hT
    have hM : 0 < M := lt_of_lt_of_le hm (le_trans (hbd 0 0 0).1 (hbd 0 0 0).2)
    have hK0 : 0 ≤ K := le_trans (abs_nonneg _) (hK 0 0 0).1
    set Γ := 2 * |β| * M / F0 with hΓ
    have hΓ0 : 0 ≤ Γ := by positivity
    set p : ℝ := 1 / (M + 16 * Γ * K ^ 2 + 1) with hp
    have hden : 0 < M + 16 * Γ * K ^ 2 + 1 := by positivity
    have hp0 : 0 < p := by positivity
    have hpM : p * M ≤ 1 := by
      rw [hp, one_div, inv_mul_le_iff₀ hden]; nlinarith [sq_nonneg K]
    have hpK : 16 * Γ * K ^ 2 * p ≤ 1 := by
      rw [hp, one_div, mul_inv_le_iff₀ hden]; nlinarith
    have hrig := hj_rigid (p / 8) (4 * Γ) ((1 + p * M) * K)
      (fun s x y => (1 + p * ψ s x y) * -ψs s x y)
      (fun s x y => p * ψs s x y * -ψs s x y + (1 + p * ψ s x y) * -ψss s x y)
      (fun s x y => p * ψx s x y * -ψs s x y + (1 + p * ψ s x y) * -ψsx s x y)
      (fun s x y => p * ψy s x y * -ψs s x y + (1 + p * ψ s x y) * -ψsy s x y)
      (by positivity) (by positivity)
      (by
        have h1 : Continuous fun q : ℝ × ℝ × ℝ =>
            (1 + p * ψ q.1 q.2.1 q.2.2) * -ψs q.1 q.2.1 q.2.2 :=
          (continuous_const.add (continuous_const.mul hψc)).mul hψsc.neg
        exact h1)
      (fun s x y => (((hψs s x y).const_mul p).const_add 1).mul (hψss s x y).neg)
      (fun s x y => (((hψx s x y).const_mul p).const_add 1).mul (hψsx s x y).neg)
      (fun s x y => (((hψy s x y).const_mul p).const_add 1).mul (hψsy s x y).neg)
      (fun s x y => by
        have h1 := (hbd s x y)
        have h2 := (hK s x y).1
        rw [abs_mul, abs_neg]
        have hw0 : 0 ≤ 1 + p * ψ s x y := by nlinarith
        rw [abs_of_nonneg hw0]
        have : 1 + p * ψ s x y ≤ 1 + p * M := by nlinarith
        exact mul_le_mul this h2 (abs_nonneg _) (by nlinarith))
      (fun s x y => pointwise_hj β M K F0 (F s x y) (ψ s x y) (ψs s x y) (ψss s x y)
        (ψx s x y) (ψy s x y) (ψsx s x y) (ψsy s x y) p (lt_of_lt_of_le hm (hbd s x y).1)
        (hbd s x y).2 (hFF s x y) hF0 (hK s x y).2.1 (hK s x y).2.2 hp0 hpM hpK (hT s x y))
    have hzero : ∀ s x y, ψs s x y = 0 := by
      intro s x y
      have h := hrig s x y
      have hw : 0 < 1 + p * ψ s x y := by
        have := lt_of_lt_of_le hm (hbd s x y).1
        positivity
      have : -ψs s x y = 0 := by
        rcases mul_eq_zero.mp h with h' | h'
        · linarith
        · exact h'
      linarith
    intro s x y
    refine ⟨hzero s x y, ?_⟩
    have hfun : (fun t => ψs t x y) = fun _ => (0 : ℝ) := funext (fun t => hzero t x y)
    have h := hψss s x y
    rw [hfun] at h
    exact h.unique (hasDerivAt_const s 0)
  · refine ⟨fun _ x _ => Real.exp x, fun _ _ _ => 0, fun _ x _ => Real.exp x, fun _ _ _ => 0,
      ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact Real.continuous_exp.comp (continuous_fst.comp continuous_snd)
    · intro s x y; exact hasDerivAt_const s _
    · intro s x y; exact Real.hasDerivAt_exp x
    · intro s x y; exact hasDerivAt_const y _
    · intro s x y; nlinarith [sq_nonneg (Real.exp x)]
    · simp

end SmallComplete
