import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# Ray drift lemma (task #467, smallgen.md sec. 6): a spherically symmetric conformally flat member
`g = psi^-2 eta`, `psi = psi(t, r)`, along a future-outgoing radial null ray (q = t - r fixed),
affine parameter `t` here (proportional to the physical affine parameter, d lam = psi^-2 dr):
* `r`   chart radius,              r' = psi^2 = Phi^2 D^2,
* `κ`   = 2 psi_q / psi (transverse), κ' = -m1,       m1 = R/3 - lam_ang,
* `Φ`   = psi / D, D = 1 + r κ,     Φ' = Φ (r R6 / D), R6 = R/6 = m1 + m2,
with |m1|, |R6| <= Λ (literal A_small bounds the real Ricci eigenvalue lam_ang and R).
Statement: if κ(0) > 0 and psi0^2 κ0^2 >= 32 Λ (1 + D0) (psi0 = Φ0 D0), the ray cannot be
continued over the affine window 0 <= t <= κ0/(8Λ) (on it κ >= 7κ0/8 > 0, so D >= 1 and Φ is
defined for any ray that reaches the end of the window): it reaches r = +infinity inside the window,
so it is null-incomplete. The hypotheses are only required on the window.
-/

theorem ray_drift_window (Λ : ℝ) (r κ Φ m1 R6 : ℝ → ℝ)
    (hΛ : 0 < Λ)
    (hr : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → HasDerivAt r (Φ t ^ 2 * (1 + r t * κ t) ^ 2) t)
    (hκ : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → HasDerivAt κ (-m1 t) t)
    (hΦ : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → HasDerivAt Φ (Φ t * (r t * R6 t / (1 + r t * κ t))) t)
    (hm1 : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → |m1 t| ≤ Λ)
    (hR6 : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → |R6 t| ≤ Λ)
    (hΦpos : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → 0 < Φ t)
    (hr0 : 0 ≤ r 0) (hκ0 : 0 < κ 0)
    (hbig : 32 * Λ * (2 + r 0 * κ 0) ≤ Φ 0 ^ 2 * (1 + r 0 * κ 0) ^ 2 * κ 0 ^ 2) :
    False := by
  have mono : ∀ (f f' : ℝ → ℝ) (a b : ℝ), a ≤ b →
      (∀ t ∈ Set.Icc a b, HasDerivAt f (f' t) t) → (∀ t ∈ Set.Icc a b, 0 ≤ f' t) →
      f a ≤ f b := by
    intro f f' a b hab hd hnn
    have hmo : MonotoneOn f (Set.Icc a b) :=
      monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc a b)
        (fun x hx => (hd x hx).continuousAt.continuousWithinAt)
        (fun x hx => (hd x (interior_subset hx)).hasDerivWithinAt)
        (fun x hx => hnn x (interior_subset hx))
    exact hmo ⟨le_refl a, hab⟩ ⟨hab, le_refl b⟩ hab
  set D0 := 1 + r 0 * κ 0 with hD0def
  set P0 := Φ 0 with hP0def
  have hP0 : 0 < P0 := hΦpos 0 le_rfl (by rw [mul_zero]; positivity)
  have hrk0 : 0 ≤ r 0 * κ 0 := mul_nonneg hr0 hκ0.le
  have hD0 : 1 ≤ D0 := by linarith
  have hD0pos : 0 < D0 := by linarith
  have hkey : 32 * Λ ≤ P0 ^ 2 * D0 * κ 0 ^ 2 := by
    have h1 : 32 * Λ * D0 ≤ 32 * Λ * (2 + r 0 * κ 0) := by
      apply mul_le_mul_of_nonneg_left _ (by linarith); linarith
    have h2 : P0 ^ 2 * D0 ^ 2 * κ 0 ^ 2 = (P0 ^ 2 * D0 * κ 0 ^ 2) * D0 := by ring
    have h3 : 32 * Λ * D0 ≤ (P0 ^ 2 * D0 * κ 0 ^ 2) * D0 := by linarith
    exact le_of_mul_le_mul_right h3 hD0pos
  set T := 4 / (D0 * P0 ^ 2 * κ 0) with hTdef
  have hden : 0 < D0 * P0 ^ 2 * κ 0 := by positivity
  have hTpos : 0 < T := by positivity
  have hΛT : Λ * T ≤ κ 0 / 8 := by
    rw [hTdef, mul_div_assoc', div_le_div_iff₀ hden (by norm_num)]
    have : κ 0 * (D0 * P0 ^ 2 * κ 0) = P0 ^ 2 * D0 * κ 0 ^ 2 := by ring
    nlinarith
  have hW : ∀ s, s ≤ T → Λ * s ≤ κ 0 / 8 :=
    fun s hs => le_trans (mul_le_mul_of_nonneg_left hs hΛ.le) hΛT
  -- lower bound on κ on [0, T]
  have hκlow : ∀ t ∈ Set.Icc (0:ℝ) T, 7 * κ 0 / 8 ≤ κ t := by
    intro t ht
    have h := mono (fun s => κ s + Λ * s) (fun s => -m1 s + Λ * 1) 0 t ht.1
      (fun s hs => (hκ s hs.1 (hW s (hs.2.trans ht.2))).add ((hasDerivAt_id' s).const_mul Λ))
      (fun s hs => by have := hm1 s hs.1 (hW s (hs.2.trans ht.2)); linarith [le_abs_self (m1 s)])
    simp only [mul_zero, add_zero] at h
    have : Λ * t ≤ Λ * T := mul_le_mul_of_nonneg_left ht.2 hΛ.le
    linarith
  -- r is nondecreasing, so r ≥ 0
  have hrnn : ∀ t ∈ Set.Icc (0:ℝ) T, 0 ≤ r t := by
    intro t ht
    have h := mono r (fun s => Φ s ^ 2 * (1 + r s * κ s) ^ 2) 0 t ht.1
      (fun s hs => hr s hs.1 (hW s (hs.2.trans ht.2))) (fun s _ => by positivity)
    linarith
  set c := 8 * Λ / (7 * κ 0) with hcdef
  have hcpos : 0 < c := by positivity
  have hcT : c * T ≤ 1 / 7 := by
    have e1 : c * T = 8 / (7 * κ 0) * (Λ * T) := by rw [hcdef]; ring
    rw [e1]
    calc 8 / (7 * κ 0) * (Λ * T) ≤ 8 / (7 * κ 0) * (κ 0 / 8) :=
          mul_le_mul_of_nonneg_left hΛT (by positivity)
      _ = 1 / 7 := by field_simp
  -- D ≥ 1 and the drift ratio bound on [0, T]
  have hrat : ∀ s ∈ Set.Icc (0:ℝ) T,
      1 ≤ 1 + r s * κ s ∧ r s * Λ ≤ c * (1 + r s * κ s) := by
    intro s hs
    have hks := hκlow s hs
    have hrs := hrnn s hs
    have hk0 : 0 < κ s := by linarith
    have hDs : 1 ≤ 1 + r s * κ s := by nlinarith
    refine ⟨hDs, ?_⟩
    have h2 : r s * Λ = c * (r s * (7 * κ 0 / 8)) := by rw [hcdef]; field_simp
    have h3 : c * (r s * (7 * κ 0 / 8)) ≤ c * (1 + r s * κ s) := by
      apply mul_le_mul_of_nonneg_left _ hcpos.le; nlinarith
    linarith
  -- lower bound on Φ on [0, T]
  have hΦlow : ∀ t ∈ Set.Icc (0:ℝ) T, 6 / 7 * P0 ≤ Φ t := by
    intro t ht
    have h := mono (fun s => Φ s * Real.exp (c * s))
      (fun s => Φ s * (r s * R6 s / (1 + r s * κ s)) * Real.exp (c * s) +
        Φ s * (Real.exp (c * s) * (c * 1))) 0 t ht.1
      (fun s hs => (hΦ s hs.1 (hW s (hs.2.trans ht.2))).mul ((hasDerivAt_id' s).const_mul c).exp)
      (fun s hs => by
        have hsT : s ∈ Set.Icc (0:ℝ) T := ⟨hs.1, hs.2.trans ht.2⟩
        obtain ⟨hDs, hb⟩ := hrat s hsT
        have hrs := hrnn s hsT
        have hR := hR6 s hs.1 (hW s hsT.2)
        have hq : -c ≤ r s * R6 s / (1 + r s * κ s) := by
          rw [le_div_iff₀ (by linarith)]
          have : -(r s * Λ) ≤ r s * R6 s := by
            have := neg_abs_le (R6 s)
            nlinarith
          nlinarith
        have hΦs := hΦpos s hs.1 (hW s hsT.2)
        have : Φ s * (r s * R6 s / (1 + r s * κ s)) * Real.exp (c * s) +
            Φ s * (Real.exp (c * s) * (c * 1)) =
            Φ s * Real.exp (c * s) * (r s * R6 s / (1 + r s * κ s) + c) := by ring
        rw [this]
        exact mul_nonneg (mul_nonneg hΦs.le (Real.exp_pos _).le) (by linarith))
    simp only [mul_zero, Real.exp_zero, mul_one] at h
    -- P0 ≤ Φ t * exp(c t), exp(c t) ≤ 7/6
    have hct : c * t ≤ 1 / 7 := le_trans (mul_le_mul_of_nonneg_left ht.2 hcpos.le) hcT
    have hE : Real.exp (-(c * t)) * Real.exp (c * t) = 1 := by
      rw [← Real.exp_add]; simp
    have hE1 : -(c * t) + 1 ≤ Real.exp (-(c * t)) := Real.add_one_le_exp _
    have hΦt := hΦpos t ht.1 (hW t ht.2)
    have hEp : 0 < Real.exp (c * t) := Real.exp_pos _
    -- Φ t ≥ P0 * exp(-ct) ≥ P0 (1 - ct)
    have h4 : P0 * Real.exp (-(c * t)) ≤ Φ t := by
      have := mul_le_mul_of_nonneg_left h (Real.exp_pos (-(c * t))).le
      calc P0 * Real.exp (-(c * t)) = Real.exp (-(c * t)) * P0 := by ring
        _ ≤ Real.exp (-(c * t)) * (Φ t * Real.exp (c * t)) := this
        _ = Φ t * (Real.exp (-(c * t)) * Real.exp (c * t)) := by ring
        _ = Φ t := by rw [hE, mul_one]
    have h5 : P0 * (6 / 7) ≤ P0 * Real.exp (-(c * t)) :=
      mul_le_mul_of_nonneg_left (by linarith) hP0.le
    linarith
  -- Gronwall step for Q = 1/D
  set a := 9 / 14 * P0 ^ 2 * κ 0 with hadef
  have hapos : 0 < a := by positivity
  set A := a / c with hAdef
  have hApos : 0 < A := by positivity
  have hAc : c * A = a := by rw [hAdef]; field_simp
  have hg := mono
    (fun s => -(Real.exp (-c * s) * ((1 + r s * κ s)⁻¹ - A)))
    (fun s => -(Real.exp (-c * s) * (-c * 1) * ((1 + r s * κ s)⁻¹ - A) +
      Real.exp (-c * s) * (-(Φ s ^ 2 * (1 + r s * κ s) ^ 2 * κ s + r s * -m1 s) /
        (1 + r s * κ s) ^ 2)))
    0 T hTpos.le
    (fun s hs => by
      have hDs := (hrat s hs).1
      have hD : HasDerivAt (fun y => 1 + r y * κ y)
          (Φ s ^ 2 * (1 + r s * κ s) ^ 2 * κ s + r s * -m1 s) s :=
        ((hr s hs.1 (hW s hs.2)).mul (hκ s hs.1 (hW s hs.2))).const_add 1
      have hQ := hD.inv (by linarith : (1 + r s * κ s) ≠ 0)
      have hEx : HasDerivAt (fun y => Real.exp (-c * y)) (Real.exp (-c * s) * (-c * 1)) s :=
        ((hasDerivAt_id' s).const_mul (-c)).exp
      exact (hEx.mul (hQ.sub_const A)).neg)
    (fun s hs => by
      obtain ⟨hDs, hb⟩ := hrat s hs
      have hks := hκlow s hs
      have hrs := hrnn s hs
      have hm := hm1 s hs.1 (hW s hs.2)
      have hΦs := hΦlow s hs
      have hΦ2 : (6 / 7 * P0) ^ 2 ≤ Φ s ^ 2 := by
        have : 0 ≤ 6 / 7 * P0 := by positivity
        nlinarith
      have hEp := Real.exp_pos (-c * s)
      set Ds := 1 + r s * κ s with hDsdef
      have hDpos : 0 < Ds := by linarith
      have hrm : r s * m1 s ≤ c * Ds := by
        have : r s * m1 s ≤ r s * Λ :=
          mul_le_mul_of_nonneg_left (le_trans (le_abs_self _) hm) hrs
        linarith
      have hak : a ≤ Φ s ^ 2 * κ s := by
        rw [hadef]
        have h0 : 0 ≤ κ 0 := hκ0.le
        have h1 : (6 / 7 * P0) ^ 2 * (7 * κ 0 / 8) ≤ Φ s ^ 2 * κ s :=
          mul_le_mul hΦ2 hks (by positivity) (by positivity)
        nlinarith
      have h1 : c * (Ds⁻¹ - A) = c * Ds⁻¹ - a := by rw [mul_sub, hAc]
      have h2 : (Φ s ^ 2 * Ds ^ 2 * κ s + r s * -m1 s) / Ds ^ 2 =
          Φ s ^ 2 * κ s - r s * m1 s / Ds ^ 2 := by
        field_simp; ring
      have h3 : r s * m1 s / Ds ^ 2 ≤ c * Ds⁻¹ := by
        rw [div_le_iff₀ (by positivity)]
        have : c * Ds⁻¹ * Ds ^ 2 = c * Ds := by field_simp
        rw [this]; exact hrm
      have e : -(Real.exp (-c * s) * (-c * 1) * (Ds⁻¹ - A) +
          Real.exp (-c * s) * (-(Φ s ^ 2 * Ds ^ 2 * κ s + r s * -m1 s) / Ds ^ 2)) =
          Real.exp (-c * s) * (c * (Ds⁻¹ - A) +
            (Φ s ^ 2 * Ds ^ 2 * κ s + r s * -m1 s) / Ds ^ 2) := by ring
      rw [e, h1, h2]
      exact mul_nonneg hEp.le (by linarith))
  simp only [mul_zero, Real.exp_zero, one_mul, neg_mul] at hg
  -- final contradiction
  have hTT : T ∈ Set.Icc (0:ℝ) T := ⟨hTpos.le, le_refl T⟩
  have hDT := (hrat T hTT).1
  have hQT : 0 < (1 + r T * κ T)⁻¹ := by positivity
  set E := Real.exp (-(c * T)) with hEdef
  have hEpos : 0 < E := Real.exp_pos _
  have hE1 : -(c * T) + 1 ≤ E := Real.add_one_le_exp _
  have hE2 : E * Real.exp (c * T) = 1 := by rw [hEdef, ← Real.exp_add]; simp only [neg_add_cancel, Real.exp_zero]
  have hE3 : c * T + 1 ≤ Real.exp (c * T) := Real.add_one_le_exp _
  have hE4 : E * (1 + c * T) ≤ 1 := by
    have := mul_le_mul_of_nonneg_left hE3 hEpos.le
    linarith
  have hcTnn : 0 ≤ c * T := by positivity
  have hx1 : 6 / 7 * (c * T) ≤ 1 - E := by nlinarith
  have hx2 : A * (6 / 7 * (c * T)) ≤ A * (1 - E) := mul_le_mul_of_nonneg_left hx1 hApos.le
  have haT : A * (c * T) = 18 / 7 * D0⁻¹ := by
    rw [← mul_assoc, mul_comm A c, hAc, hadef, hTdef]
    field_simp; ring
  have hDinv : 0 < D0⁻¹ := by positivity
  have hmain : E * ((1 + r T * κ T)⁻¹ - A) ≤ D0⁻¹ - A := by
    have := hg
    rw [← hD0def] at this
    linarith
  have hEQ : 0 < E * (1 + r T * κ T)⁻¹ := mul_pos hEpos hQT
  have hm2 : E * (1 + r T * κ T)⁻¹ - E * A ≤ D0⁻¹ - A := by rw [← mul_sub]; exact hmain
  have hx3 : A * (6 / 7 * (c * T)) = 108 / 49 * D0⁻¹ := by
    rw [show A * (6 / 7 * (c * T)) = 6 / 7 * (A * (c * T)) by ring, haT]; ring
  have hx4 : A * (1 - E) = A - E * A := by ring
  linarith
