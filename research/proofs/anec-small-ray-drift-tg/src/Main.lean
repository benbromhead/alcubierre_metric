import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# Ray drift lemma, trapped case (task #533, smallgen.md sec. 7): spherically symmetric conformally flat
member `g = psi^-2 eta`, `psi = psi(t, r)`, future-outgoing radial null ray (q = t - r fixed), affine
parameter `t` (proportional to the physical one, d lam = psi^-2 dr):
* `r`   chart radius,                 r' = psi^2 = Phi^2 D^2,
* `κ`   = 2 psi_q / psi (transverse),   κ' = -m1,          m1 = R/3 - lam_ang,
* `Φ`   = psi / |D| = -psi / D, D = 1 + r κ < 0 (trapped sphere),   Φ' = Φ (r R6 / D),  R6 = R/6,
with |m1|, |R6| <= Λ (literal A_small bounds the real Ricci eigenvalue lam_ang and R).
Statement: if κ(0) < 0, D(0) < 0 and psi0^2 κ0^2 >= 32 Λ (1 + |D0|) = 32 Λ (-r0 κ0) (psi0 = Φ0 |D0|),
the ray cannot be continued over the affine window 0 <= t, Λ t <= |κ0|/8, r0 Λ t <= |D0|/8 (there
κ <= 7κ0/8 < 0, r is nondecreasing and D <= 7 D0/8 < 0, so every hypothesis holds for any ray reaching the end of the window):
it reaches r = +infinity inside the window, so it is null-incomplete.
-/

set_option maxHeartbeats 1000000 in
theorem ray_drift_window_trapped_g_aux (Λ : ℝ) (r κ Φ m1 R6 : ℝ → ℝ)
    (hΛ : 0 < Λ)
    (hr : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → HasDerivAt r (Φ t ^ 2 * (1 + r t * κ t) ^ 2) t)
    (hκ : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → HasDerivAt κ (-m1 t) t)
    (hΦ : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 →
      HasDerivAt Φ (Φ t * (r t * R6 t / (1 + r t * κ t))) t)
    (hm1 : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → |m1 t| ≤ Λ)
    (hR6 : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → |R6 t| ≤ Λ)
    (hΦpos : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → 0 < Φ t)
    (hκ0 : κ 0 < 0) (hD0 : 1 + r 0 * κ 0 < 0)
    (hbig : 32 * Λ * (-(r 0 * κ 0)) ≤ Φ 0 ^ 2 * (1 + r 0 * κ 0) ^ 2 * κ 0 ^ 2) :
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
  set k0 := -κ 0 with hk0def
  set Dh0 := -(1 + r 0 * κ 0) with hDh0def
  set P0 := Φ 0 with hP0def
  have hk0 : 0 < k0 := by linarith
  have hDh0 : 0 < Dh0 := by linarith
  have hP0 : 0 < P0 := hΦpos 0 le_rfl (by rw [mul_zero]; linarith) (by rw [mul_zero]; linarith)
  have hrk : r 0 * k0 = 1 + Dh0 := by rw [hk0def, hDh0def]; ring
  have hr0pos : 0 < r 0 := by
    by_contra h
    have h := not_lt.mp h
    have : r 0 * k0 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hk0.le
    linarith
  have hkey : 32 * Λ * (1 + Dh0) ≤ P0 ^ 2 * Dh0 ^ 2 * k0 ^ 2 := by
    have e1 : -(r 0 * κ 0) = 1 + Dh0 := by rw [hDh0def]; ring
    have e2 : Φ 0 ^ 2 * (1 + r 0 * κ 0) ^ 2 * κ 0 ^ 2 = P0 ^ 2 * Dh0 ^ 2 * k0 ^ 2 := by
      rw [hP0def, hDh0def, hk0def]; ring
    rw [e1, e2] at hbig; exact hbig
  set T := 4 / (Dh0 * P0 ^ 2 * k0) with hTdef
  have hden : 0 < Dh0 * P0 ^ 2 * k0 := by positivity
  have hTpos : 0 < T := by positivity
  have hΛT : Λ * T ≤ k0 / 8 := by
    rw [hTdef, mul_div_assoc', div_le_div_iff₀ hden (by norm_num)]
    have : k0 * (Dh0 * P0 ^ 2 * k0) = P0 ^ 2 * Dh0 * k0 ^ 2 := by ring
    have h2 : 32 * Λ * Dh0 ≤ (P0 ^ 2 * Dh0 * k0 ^ 2) * Dh0 := by nlinarith
    have h3 : 32 * Λ ≤ P0 ^ 2 * Dh0 * k0 ^ 2 := le_of_mul_le_mul_right h2 hDh0
    nlinarith
  have hrΛT : r 0 * (Λ * T) ≤ Dh0 / 8 := by
    have e : r 0 * (Λ * T) = (r 0 * k0) * (4 * Λ) / (Dh0 * P0 ^ 2 * k0 ^ 2) := by
      rw [hTdef]; field_simp
    rw [e, hrk, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hW : ∀ s, s ≤ T → Λ * s ≤ -κ 0 / 8 := fun s hs => by
    have := le_trans (mul_le_mul_of_nonneg_left hs hΛ.le) hΛT
    rw [hk0def] at this; linarith
  have hW2 : ∀ s, s ≤ T → r 0 * Λ * s ≤ -(1 + r 0 * κ 0) / 8 := fun s hs => by
    have h1 : r 0 * (Λ * s) ≤ r 0 * (Λ * T) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hs hΛ.le) hr0pos.le
    have e : r 0 * Λ * s = r 0 * (Λ * s) := by ring
    rw [e]; rw [hDh0def] at hrΛT; linarith
  -- κ stays below κ0 + Λ t
  have hκup : ∀ t ∈ Set.Icc (0:ℝ) T, k0 - Λ * t ≤ -κ t := by
    intro t ht
    have h := mono (fun s => Λ * s - κ s) (fun s => Λ * 1 - -m1 s) 0 t ht.1
      (fun s hs => ((hasDerivAt_id' s).const_mul Λ).sub (hκ s hs.1 (hW s (hs.2.trans ht.2)) (hW2 s (hs.2.trans ht.2))))
      (fun s hs => by
        have := hm1 s hs.1 (hW s (hs.2.trans ht.2)) (hW2 s (hs.2.trans ht.2)); linarith [neg_abs_le (m1 s)])
    simp only [mul_zero, zero_sub] at h
    rw [hk0def]; linarith
  have hrmono : ∀ t ∈ Set.Icc (0:ℝ) T, r 0 ≤ r t := by
    intro t ht
    exact mono r (fun s => Φ s ^ 2 * (1 + r s * κ s) ^ 2) 0 t ht.1
      (fun s hs => hr s hs.1 (hW s (hs.2.trans ht.2)) (hW2 s (hs.2.trans ht.2))) (fun s _ => by positivity)
  -- Dh = -(1 + r κ) stays >= 7 Dh0 / 8
  have hDh : ∀ t ∈ Set.Icc (0:ℝ) T, 7 * Dh0 / 8 ≤ -(1 + r t * κ t) := by
    intro t ht
    have h1 := hκup t ht
    have h2 := hrmono t ht
    have hΛt : Λ * t ≤ Λ * T := mul_le_mul_of_nonneg_left ht.2 hΛ.le
    have hpos : 0 ≤ k0 - Λ * t := by linarith
    have h3 : r 0 * (k0 - Λ * t) ≤ r t * -κ t :=
      mul_le_mul h2 h1 hpos (by linarith)
    have h4 : r 0 * (Λ * t) ≤ r 0 * (Λ * T) := mul_le_mul_of_nonneg_left hΛt hr0pos.le
    have h5 : r 0 * (k0 - Λ * t) = 1 + Dh0 - r 0 * (Λ * t) := by rw [mul_sub, hrk]
    nlinarith
  set c := 8 * Λ * (7 * Dh0 + 8) / (49 * Dh0 * k0) with hcdef
  have hcpos : 0 < c := by positivity
  have hcT : c * T ≤ 8 / 49 := by
    have e : c * T = 32 * Λ * (7 * Dh0 + 8) / (49 * (P0 ^ 2 * Dh0 ^ 2 * k0 ^ 2)) := by
      rw [hcdef, hTdef]; field_simp; ring
    rw [e, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hrat : ∀ s ∈ Set.Icc (0:ℝ) T, Λ * r s ≤ c * -(1 + r s * κ s) := by
    intro s hs
    have hks := hκup s hs
    have hDs := hDh s hs
    have hrs : 0 < r s := lt_of_lt_of_le hr0pos (hrmono s hs)
    have hΛs : Λ * s ≤ Λ * T := mul_le_mul_of_nonneg_left hs.2 hΛ.le
    have hk7 : 7 * k0 / 8 ≤ -κ s := by linarith
    -- Λ r (7k0/8) ≤ Λ r (-κ) = Λ (1 + Dh)
    have h1 : Λ * r s * (7 * k0 / 8) ≤ Λ * (1 + -(1 + r s * κ s)) := by
      have : Λ * r s * (7 * k0 / 8) ≤ Λ * r s * -κ s :=
        mul_le_mul_of_nonneg_left hk7 (by positivity)
      nlinarith
    -- Λ (1 + Dh) ≤ c Dh (7k0/8)
    have hc7 : c * (7 * k0 / 8) = Λ * (7 * Dh0 + 8) / (7 * Dh0) := by
      rw [hcdef]; field_simp; ring
    have h2 : Λ * (1 + -(1 + r s * κ s)) ≤ c * -(1 + r s * κ s) * (7 * k0 / 8) := by
      rw [show c * -(1 + r s * κ s) * (7 * k0 / 8) = c * (7 * k0 / 8) * -(1 + r s * κ s) by ring,
        hc7, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
      nlinarith
    have h3 : Λ * r s * (7 * k0 / 8) ≤ c * -(1 + r s * κ s) * (7 * k0 / 8) := le_trans h1 h2
    exact le_of_mul_le_mul_right h3 (by positivity)
  -- lower bound on Φ
  have hΦlow : ∀ t ∈ Set.Icc (0:ℝ) T, 5 / 6 * P0 ≤ Φ t := by
    intro t ht
    have h := mono (fun s => Φ s * Real.exp (c * s))
      (fun s => Φ s * (r s * R6 s / (1 + r s * κ s)) * Real.exp (c * s) +
        Φ s * (Real.exp (c * s) * (c * 1))) 0 t ht.1
      (fun s hs => (hΦ s hs.1 (hW s (hs.2.trans ht.2)) (hW2 s (hs.2.trans ht.2))).mul ((hasDerivAt_id' s).const_mul c).exp)
      (fun s hs => by
        have hsT : s ∈ Set.Icc (0:ℝ) T := ⟨hs.1, hs.2.trans ht.2⟩
        have hb := hrat s hsT
        have hDs := hDh s hsT
        have hrs : 0 < r s := lt_of_lt_of_le hr0pos (hrmono s hsT)
        have hR := hR6 s hs.1 (hW s hsT.2) (hW2 s hsT.2)
        have hneg : 1 + r s * κ s < 0 := by linarith
        have hq : -c ≤ r s * R6 s / (1 + r s * κ s) := by
          rw [le_div_iff_of_neg hneg]
          have : r s * R6 s ≤ r s * Λ :=
            mul_le_mul_of_nonneg_left (le_trans (le_abs_self _) hR) hrs.le
          nlinarith
        have hΦs := hΦpos s hs.1 (hW s hsT.2) (hW2 s hsT.2)
        have : Φ s * (r s * R6 s / (1 + r s * κ s)) * Real.exp (c * s) +
            Φ s * (Real.exp (c * s) * (c * 1)) =
            Φ s * Real.exp (c * s) * (r s * R6 s / (1 + r s * κ s) + c) := by ring
        rw [this]
        exact mul_nonneg (mul_nonneg hΦs.le (Real.exp_pos _).le) (by linarith))
    simp only [mul_zero, Real.exp_zero, mul_one] at h
    have hct : c * t ≤ 8 / 49 := le_trans (mul_le_mul_of_nonneg_left ht.2 hcpos.le) hcT
    have hE : Real.exp (-(c * t)) * Real.exp (c * t) = 1 := by
      rw [← Real.exp_add]; simp only [neg_add_cancel, Real.exp_zero]
    have hE1 : -(c * t) + 1 ≤ Real.exp (-(c * t)) := Real.add_one_le_exp _
    have h4 : P0 * Real.exp (-(c * t)) ≤ Φ t := by
      have := mul_le_mul_of_nonneg_left h (Real.exp_pos (-(c * t))).le
      calc P0 * Real.exp (-(c * t)) = Real.exp (-(c * t)) * P0 := by ring
        _ ≤ Real.exp (-(c * t)) * (Φ t * Real.exp (c * t)) := this
        _ = Φ t * (Real.exp (-(c * t)) * Real.exp (c * t)) := by ring
        _ = Φ t := by rw [hE, mul_one]
    have h5 : P0 * (5 / 6) ≤ P0 * Real.exp (-(c * t)) :=
      mul_le_mul_of_nonneg_left (by linarith) hP0.le
    linarith
  -- Gronwall step for Q = 1 / Dh = -(1 + r κ)⁻¹
  set a := 3 / 5 * P0 ^ 2 * k0 with hadef
  have hapos : 0 < a := by positivity
  set A := a / c with hAdef
  have hApos : 0 < A := by positivity
  have hAc : c * A = a := by rw [hAdef]; field_simp
  have hg := mono
    (fun s => -(Real.exp (-c * s) * (-(1 + r s * κ s)⁻¹ - A)))
    (fun s => -(Real.exp (-c * s) * (-c * 1) * (-(1 + r s * κ s)⁻¹ - A) +
      Real.exp (-c * s) * (-(-(Φ s ^ 2 * (1 + r s * κ s) ^ 2 * κ s + r s * -m1 s) /
        (1 + r s * κ s) ^ 2))))
    0 T hTpos.le
    (fun s hs => by
      have hDs := hDh s hs
      have hD : HasDerivAt (fun y => 1 + r y * κ y)
          (Φ s ^ 2 * (1 + r s * κ s) ^ 2 * κ s + r s * -m1 s) s :=
        ((hr s hs.1 (hW s hs.2) (hW2 s hs.2)).mul (hκ s hs.1 (hW s hs.2) (hW2 s hs.2))).const_add 1
      have hQ := (hD.inv (by linarith : (1 + r s * κ s) ≠ 0)).neg
      have hEx : HasDerivAt (fun y => Real.exp (-c * y)) (Real.exp (-c * s) * (-c * 1)) s :=
        ((hasDerivAt_id' s).const_mul (-c)).exp
      exact (hEx.mul (hQ.sub_const A)).neg)
    (fun s hs => by
      have hb := hrat s hs
      have hks := hκup s hs
      have hDs := hDh s hs
      have hm := hm1 s hs.1 (hW s hs.2) (hW2 s hs.2)
      have hΦs := hΦlow s hs
      have hΛs : Λ * s ≤ Λ * T := mul_le_mul_of_nonneg_left hs.2 hΛ.le
      have hk7 : 7 * k0 / 8 ≤ -κ s := by linarith
      have hΦ2 : (5 / 6 * P0) ^ 2 ≤ Φ s ^ 2 := by
        have : 0 ≤ 5 / 6 * P0 := by positivity
        nlinarith
      have hEp := Real.exp_pos (-c * s)
      have hrs : 0 < r s := lt_of_lt_of_le hr0pos (hrmono s hs)
      set Dh := -(1 + r s * κ s) with hDhdef
      have hDpos : 0 < Dh := by linarith
      have hD' : 1 + r s * κ s = -Dh := by rw [hDhdef]; ring
      have hrm : -(r s * m1 s) ≤ c * Dh := by
        have h0 : -(m1 s) ≤ Λ := by linarith [neg_abs_le (m1 s)]
        have : r s * -(m1 s) ≤ r s * Λ := mul_le_mul_of_nonneg_left h0 hrs.le
        have e : -(r s * m1 s) = r s * -(m1 s) := by ring
        linarith
      have hak : a ≤ Φ s ^ 2 * -κ s := by
        rw [hadef]
        have h1 : (5 / 6 * P0) ^ 2 * (7 * k0 / 8) ≤ Φ s ^ 2 * -κ s :=
          mul_le_mul hΦ2 hk7 (by positivity) (by positivity)
        have e : (5 / 6 * P0) ^ 2 * (7 * k0 / 8) = 175 / 288 * (P0 ^ 2 * k0) := by ring
        have hpk : 0 ≤ P0 ^ 2 * k0 := by positivity
        have e2 : 3 / 5 * P0 ^ 2 * k0 = 3 / 5 * (P0 ^ 2 * k0) := by ring
        linarith
      rw [hD']
      have h1 : c * (-(-Dh)⁻¹ - A) = c * Dh⁻¹ - a := by
        rw [neg_inv, neg_neg, mul_sub, hAc]
      have h2 : -(-(Φ s ^ 2 * (-Dh) ^ 2 * κ s + r s * -m1 s) / (-Dh) ^ 2) =
          -(Φ s ^ 2 * -κ s) + -(r s * m1 s) / Dh ^ 2 := by
        field_simp
      have h3 : -(r s * m1 s) / Dh ^ 2 ≤ c * Dh⁻¹ := by
        rw [div_le_iff₀ (by positivity)]
        have : c * Dh⁻¹ * Dh ^ 2 = c * Dh := by field_simp
        rw [this]; exact hrm
      have e : -(Real.exp (-c * s) * (-c * 1) * (-(-Dh)⁻¹ - A) +
          Real.exp (-c * s) * (-(-(Φ s ^ 2 * (-Dh) ^ 2 * κ s + r s * -m1 s) / (-Dh) ^ 2))) =
          -(Real.exp (-c * s) * (-(c * (-(-Dh)⁻¹ - A)) +
            -(-(Φ s ^ 2 * (-Dh) ^ 2 * κ s + r s * -m1 s) / (-Dh) ^ 2))) := by ring
      rw [e, h1, h2]
      have hX : -(c * Dh⁻¹ - a) + (-(Φ s ^ 2 * -κ s) + -(r s * m1 s) / Dh ^ 2) ≤ 0 := by linarith
      have hP := mul_nonpos_of_nonneg_of_nonpos hEp.le hX
      linarith)
  simp only [mul_zero, Real.exp_zero, one_mul, neg_mul] at hg
  have hTT : T ∈ Set.Icc (0:ℝ) T := ⟨hTpos.le, le_refl T⟩
  have hDT := hDh T hTT
  have hQT : 0 < -(1 + r T * κ T)⁻¹ := by
    rw [neg_inv]; apply inv_pos.mpr; linarith
  set E := Real.exp (-(c * T)) with hEdef
  have hEpos : 0 < E := Real.exp_pos _
  have hE2 : E * Real.exp (c * T) = 1 := by
    rw [hEdef, ← Real.exp_add]; simp only [neg_add_cancel, Real.exp_zero]
  have hE3 : c * T + 1 ≤ Real.exp (c * T) := Real.add_one_le_exp _
  have hE1 : -(c * T) + 1 ≤ E := Real.add_one_le_exp _
  have hE4 : E * (1 + c * T) ≤ 1 := by
    have := mul_le_mul_of_nonneg_left hE3 hEpos.le
    linarith
  have hcTnn : 0 ≤ c * T := by positivity
  clear_value E A a c T P0 Dh0 k0
  have hx1 : 41 / 49 * (c * T) ≤ 1 - E := by
    have e : E * (1 + c * T) = E + E * (c * T) := by ring
    have h1 : E * (c * T) ≤ 1 - E := by linarith
    have h41 : 41 / 49 ≤ E := by linarith
    have h2 : 41 / 49 * (c * T) ≤ E * (c * T) := mul_le_mul_of_nonneg_right h41 hcTnn
    linarith
  have hx2 : A * (41 / 49 * (c * T)) ≤ A * (1 - E) := mul_le_mul_of_nonneg_left hx1 hApos.le
  have haT : A * (c * T) = 12 / 5 * Dh0⁻¹ := by
    rw [← mul_assoc, mul_comm A c, hAc, hadef, hTdef]
    field_simp; ring
  have hDinv : 0 < Dh0⁻¹ := by positivity
  have hQ0 : -(1 + r 0 * κ 0)⁻¹ = Dh0⁻¹ := by rw [hDh0def, neg_inv]
  have hmain : E * (-(1 + r T * κ T)⁻¹ - A) ≤ Dh0⁻¹ - A := by
    have := hg
    rw [hQ0] at this
    linarith
  have hEQ : 0 < E * -(1 + r T * κ T)⁻¹ := mul_pos hEpos hQT
  have hm2 : E * -(1 + r T * κ T)⁻¹ - E * A ≤ Dh0⁻¹ - A := by rw [← mul_sub]; exact hmain
  have hx3 : A * (41 / 49 * (c * T)) = 492 / 245 * Dh0⁻¹ := by
    rw [show A * (41 / 49 * (c * T)) = 41 / 49 * (A * (c * T)) by ring, haT]; ring
  have hx4 : A * (1 - E) = A - E * A := by ring
  linarith

theorem ray_drift_window_trapped_g (Λ : ℝ) (r κ Φ m1 R6 : ℝ → ℝ)
    (hΛ : 0 < Λ)
    (hr : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → HasDerivAt r (Φ t ^ 2 * (1 + r t * κ t) ^ 2) t)
    (hκ : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → HasDerivAt κ (-m1 t) t)
    (hΦ : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 →
      HasDerivAt Φ (Φ t * (r t * R6 t / (1 + r t * κ t))) t)
    (hm1 : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → |m1 t| ≤ Λ)
    (hR6 : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → |R6 t| ≤ Λ)
    (hΦpos : ∀ t, 0 ≤ t → Λ * t ≤ -κ 0 / 8 → r 0 * Λ * t ≤ -(1 + r 0 * κ 0) / 8 → 0 < Φ t)
    (hκ0 : κ 0 < 0) (hD0 : 1 + r 0 * κ 0 < 0)
    (hbig : 32 * Λ * (-(r 0 * κ 0)) ≤ Φ 0 ^ 2 * (1 + r 0 * κ 0) ^ 2 * κ 0 ^ 2) :
    False := by
  exact ray_drift_window_trapped_g_aux Λ r κ Φ m1 R6 hΛ hr hκ hΦ hm1 hR6 hΦpos hκ0 hD0 hbig
