import Mathlib

open Real Set

noncomputable section
namespace U3Ode

/-! ### The vacuum + Λ bounce equation of the anomaly model on open FRW (`α = -1`, `β = -r`)

Variables: `h = H = ȧ/a`, `p = Ḣ`, `q = Ḧ`, `u = 1/a² = exp (-2 la)`, `la = ln a`.
`ρ_cl + p_cl = 0` on the open FRW chart is the third-order equation `d³H/dt³ = F r H Ḣ Ḧ u`. -/

/-- Right-hand side of `d³H/dt³ = F` (the equation `ρ_cl + p_cl = 0`, `α = -1`, `β = -r`, `k = -1`). -/
def F (r h p q u : ℝ) : ℝ :=
  -2 * h ^ 2 * p * r - 2 * h ^ 2 * r * u + 2 * h ^ 2 * u - 3 * h * q - 6 * p ^ 2 + 2 * p * r * u
    - 2 * p * u - p + 2 * r * u ^ 2 + 2 * u ^ 2 - u

/-- The first integral `ρ_cl / 3` (with `X = H² - u`): `X + r X² + u² + 2uH² + 6H²Ḣ + 2HḦ - Ḣ²`. -/
def Lf (r h p q u : ℝ) : ℝ :=
  (h ^ 2 - u) + r * (h ^ 2 - u) ^ 2 + u ^ 2 + 2 * u * h ^ 2 + 6 * h ^ 2 * p + 2 * h * q - p ^ 2

/-- The Lyapunov-type quantity `V = 2Ḧ + 6HḢ + (2 - 2(r-1)u)H + (4r/3)H³`. -/
def Vf (r h p q u : ℝ) : ℝ := 2 * q + 6 * (h * p) + (2 - 2 * (r - 1) * u) * h + 4 * r / 3 * h ^ 3

/-- The constant `C(r) = (r-1)²/6 + 4(r+1)`. -/
def Cc (r : ℝ) : ℝ := (r - 1) ^ 2 / 6 + 4 * (r + 1)

/-- `u = 1/a² = exp (-2 ln a)`. -/
def uf (la : ℝ → ℝ) (t : ℝ) : ℝ := Real.exp (-2 * la t)

/-- `V` along a curve `(h, p, q, la)`. -/
def Vs (r : ℝ) (h p q la : ℝ → ℝ) (t : ℝ) : ℝ := Vf r (h t) (p t) (q t) (uf la t)

/-- The bound `V(t₀) · exp (C u(t₀) / (2 r (1 - u(t₀))))`. -/
def Vmax (r : ℝ) (h p q la : ℝ → ℝ) (t0 : ℝ) : ℝ :=
  Vs r h p q la t0 * Real.exp (Cc r / (2 * (r * (1 - uf la t0))) * uf la t0)

/-- `(h, p, q, la)` solves the bounce problem on `[0, T)`: `ln a` has derivative `H`, `H' = p`,
`p' = q`, `q' = F r h p q u`, with the time-symmetric bounce data `H = Ḣ = Ḧ = 0`, `a = 1` at
`t = 0`. -/
structure IsSol (r T : ℝ) (h p q la : ℝ → ℝ) : Prop where
  h0 : h 0 = 0
  p0 : p 0 = 0
  q0 : q 0 = 0
  la0 : la 0 = 0
  dh : ∀ t, 0 ≤ t → t < T → HasDerivAt h (p t) t
  dp : ∀ t, 0 ≤ t → t < T → HasDerivAt p (q t) t
  dq : ∀ t, 0 ≤ t → t < T → HasDerivAt q (F r (h t) (p t) (q t) (uf la t)) t
  dla : ∀ t, 0 ≤ t → t < T → HasDerivAt la (h t) t

lemma le_of_hasDerivAt_nonneg {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hd : ∀ x, a ≤ x → x ≤ b → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → x < b → 0 ≤ f' x) : f a ≤ f b := by
  have hc : ContinuousOn f (Icc a b) := fun x hx =>
    (hd x hx.1 hx.2).continuousAt.continuousWithinAt
  refine monotoneOn_of_deriv_nonneg (convex_Icc a b) hc ?_ ?_ (left_mem_Icc.2 hab)
    (right_mem_Icc.2 hab) hab
  · intro x hx
    rw [interior_Icc] at hx
    exact (hd x hx.1.le hx.2.le).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Icc] at hx
    rw [(hd x hx.1.le hx.2.le).deriv]
    exact h0 x hx.1 hx.2

lemma ge_of_hasDerivAt_nonpos {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hd : ∀ x, a ≤ x → x ≤ b → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → x < b → f' x ≤ 0) : f b ≤ f a := by
  have hc : ContinuousOn f (Icc a b) := fun x hx =>
    (hd x hx.1 hx.2).continuousAt.continuousWithinAt
  refine antitoneOn_of_deriv_nonpos (convex_Icc a b) hc ?_ ?_ (left_mem_Icc.2 hab)
    (right_mem_Icc.2 hab) hab
  · intro x hx
    rw [interior_Icc] at hx
    exact (hd x hx.1.le hx.2.le).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Icc] at hx
    rw [(hd x hx.1.le hx.2.le).deriv]
    exact h0 x hx.1 hx.2

lemma lt_of_hasDerivAt_pos {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b)
    (hd : ∀ x, a ≤ x → x ≤ b → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → x < b → 0 < f' x) : f a < f b := by
  have hc : ContinuousOn f (Icc a b) := fun x hx =>
    (hd x hx.1 hx.2).continuousAt.continuousWithinAt
  refine strictMonoOn_of_deriv_pos (convex_Icc a b) hc ?_ (left_mem_Icc.2 hab.le)
    (right_mem_Icc.2 hab.le) hab
  intro x hx
  rw [interior_Icc] at hx
  rw [(hd x hx.1.le hx.2.le).deriv]
  exact h0 x hx.1 hx.2

lemma hV_id (r h p q u : ℝ) : h * Vf r h p q u
    = p ^ 2 + Lf r h p q u + u - (r + 1) * u ^ 2 + h ^ 2 + r * h ^ 4 / 3 := by
  unfold Vf Lf; ring

lemma P_pos {r u : ℝ} (hr : 0 < r) (hu0 : 0 < u) (hu1 : u < 1) :
    0 < r + u - (r + 1) * u ^ 2 := by
  have e : r + u - (r + 1) * u ^ 2 = (1 - u) * (r + (r + 1) * u) := by ring
  rw [e]
  exact mul_pos (sub_pos.2 hu1) (by positivity)

/-- **A priori estimates for the vacuum + Λ bounce of the anomaly model (`α < 0`, `β = rα`, `r > 0`).**
For every `r > 0`, every `T` and every solution on `[0, T)` of the bounce problem:
(1) the first integral is constant, `Lf = r` (so `ρ_cl = 3r > 0`);
(2) for `0 < t < T`: `H > 0`, `ln a > 0` (so `u < 1`) and `V > 0`;
(3) for `0 < t < T`: `V ≤ C t`, `r H³ ≤ 3 C t`, `Ḣ² ≤ H C t` (bounds depending only on `r` and `t`:
no blow-up in finite time);
(4) for `0 < t₀ ≤ t < T`: `V(t) ≤ Vmax(t₀)`, `r (1 - u(t₀)) ≤ H(t) Vmax(t₀)` (a positive lower bound for
`H` that does not depend on `t` or `T`), `Ḣ² ≤ H Vmax(t₀)`, `r H³ ≤ 3 Vmax(t₀)`. -/
theorem u3_ode_estimates (r T : ℝ) (hr : 0 < r) (h p q la : ℝ → ℝ) (hs : IsSol r T h p q la) :
    (∀ t, 0 ≤ t → t < T → Lf r (h t) (p t) (q t) (uf la t) = r) ∧
    (∀ t, 0 < t → t < T → 0 < h t ∧ 0 < la t ∧ 0 < Vs r h p q la t) ∧
    (∀ t, 0 < t → t < T → Vs r h p q la t ≤ Cc r * t ∧ r * h t ^ 3 ≤ 3 * (Cc r * t) ∧
      p t ^ 2 ≤ h t * (Cc r * t)) ∧
    (∀ t0 t, 0 < t0 → t0 ≤ t → t < T →
      Vs r h p q la t ≤ Vmax r h p q la t0 ∧
      r * (1 - uf la t0) ≤ h t * Vmax r h p q la t0 ∧
      p t ^ 2 ≤ h t * Vmax r h p q la t0 ∧
      r * h t ^ 3 ≤ 3 * Vmax r h p q la t0) := by
  rcases le_or_gt T 0 with hT | hT
  · exact ⟨fun t a b => by exfalso; linarith, fun t a b => by exfalso; linarith,
      fun t a b => by exfalso; linarith, fun t0 t a b c => by exfalso; linarith⟩
  have e0 : uf la 0 = 1 := by simp [uf, hs.la0]
  have upos : ∀ t, 0 < uf la t := fun t => Real.exp_pos _
  have Cpos : 0 < Cc r := by unfold Cc; positivity
  have hu : ∀ t, 0 ≤ t → t < T → HasDerivAt (uf la) (-2 * h t * uf la t) t := by
    intro t h1 h2
    have := ((hs.dla t h1 h2).const_mul (-2)).exp
    exact this.congr_deriv (by simp only [uf]; ring)
  -- the first integral
  have hL : ∀ t, 0 ≤ t → t < T →
      HasDerivAt (fun s => Lf r (h s) (p s) (q s) (uf la s)) ((fun _ => (0:ℝ)) t) t := by
    intro t h1 h2
    have dh := hs.dh t h1 h2
    have dp := hs.dp t h1 h2
    have dq := hs.dq t h1 h2
    have du := hu t h1 h2
    have dX := (dh.mul dh).sub du
    have tot := ((((((dX.add ((dX.mul dX).const_mul r)).add (du.mul du)).add
      ((du.mul (dh.mul dh)).const_mul 2)).add (((dh.mul dh).mul dp).const_mul 6)).add
      ((dh.mul dq).const_mul 2)).sub (dp.mul dp))
    have e : (fun s => Lf r (h s) (p s) (q s) (uf la s)) = fun s =>
        (h s * h s - uf la s) + r * ((h s * h s - uf la s) * (h s * h s - uf la s))
          + uf la s * uf la s + 2 * (uf la s * (h s * h s)) + 6 * (h s * h s * p s)
          + 2 * (h s * q s) - p s * p s := by
      funext s; simp only [Lf]; ring
    rw [e]
    exact tot.congr_deriv (by simp only [F, Pi.add_apply, Pi.mul_apply, Pi.sub_apply]; ring)
  have hLr : ∀ t, 0 ≤ t → t < T → Lf r (h t) (p t) (q t) (uf la t) = r := by
    intro t h1 h2
    have hd : ∀ x, 0 ≤ x → x ≤ t →
        HasDerivAt (fun s => Lf r (h s) (p s) (q s) (uf la s)) ((fun _ => (0:ℝ)) x) x :=
      fun x a b => hL x a (lt_of_le_of_lt b h2)
    have a1 := le_of_hasDerivAt_nonneg h1 hd (fun _ _ _ => le_rfl)
    have a2 := ge_of_hasDerivAt_nonpos h1 hd (fun _ _ _ => le_rfl)
    have z : Lf r (h 0) (p 0) (q 0) (uf la 0) = r := by
      rw [hs.h0, hs.p0, hs.q0, e0]; unfold Lf; ring
    linarith
  have hVid : ∀ t, 0 ≤ t → t < T → h t * Vs r h p q la t
      = p t ^ 2 + r + uf la t - (r + 1) * uf la t ^ 2 + h t ^ 2 + r * h t ^ 4 / 3 := by
    intro t h1 h2
    show h t * Vf r (h t) (p t) (q t) (uf la t) = _
    rw [hV_id, hLr t h1 h2]
  -- positivity of `H` just after the bounce
  have hc : F r (h 0) (p 0) (q 0) (uf la 0) = 2 * r + 1 := by
    rw [hs.h0, hs.p0, hs.q0, e0]; unfold F; ring
  have hq0 := hs.dq 0 le_rfl hT
  rw [hc] at hq0
  have ev := (hasDerivAt_iff_tendsto_slope.1 hq0).eventually
    (lt_mem_nhds (by linarith : (0:ℝ) < 2 * r + 1))
  rw [eventually_nhdsWithin_iff] at ev
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.1 ev
  have qpos : ∀ t, 0 < t → t < δ → 0 < q t := by
    intro t h1 h2
    have := hball (y := t) (by rw [Real.dist_eq, sub_zero, abs_of_pos h1]; exact h2)
      (by simp [h1.ne'])
    rw [slope_def_field, hs.q0, sub_zero, sub_zero] at this
    have := mul_pos this h1
    rwa [div_mul_cancel₀ _ h1.ne'] at this
  obtain ⟨ε, hε0, hεδ, hεT⟩ : ∃ ε, 0 < ε ∧ ε < δ ∧ ε < T :=
    ⟨min δ T / 2, half_pos (lt_min hδ hT),
      lt_of_lt_of_le (half_lt_self (lt_min hδ hT)) (min_le_left _ _),
      lt_of_lt_of_le (half_lt_self (lt_min hδ hT)) (min_le_right _ _)⟩
  have ppos : ∀ t, 0 < t → t ≤ ε → 0 < p t := by
    intro t h1 h2
    have := lt_of_hasDerivAt_pos h1 (f := p) (f' := q)
      (fun x a b => hs.dp x a (by linarith)) (fun x a b => qpos x a (by linarith))
    rwa [hs.p0] at this
  have hpos1 : ∀ t, 0 < t → t ≤ ε → 0 < h t := by
    intro t h1 h2
    have := lt_of_hasDerivAt_pos h1 (f := h) (f' := p)
      (fun x a b => hs.dh x a (by linarith)) (fun x a b => ppos x a (by linarith))
    rwa [hs.h0] at this
  have hcont : ∀ a b, 0 ≤ a → b < T → ContinuousOn h (Icc a b) := fun a b ha hb x hx =>
    (hs.dh x (ha.trans hx.1) (lt_of_le_of_lt hx.2 hb)).continuousAt.continuousWithinAt
  -- `H` has no zero after the bounce
  have hpos : ∀ t, 0 < t → t < T → 0 < h t := by
    intro t1 h1 h2
    by_contra hneg
    push_neg at hneg
    rcases le_or_gt t1 ε with hle | hgt
    · linarith [hpos1 t1 h1 hle]
    have hc1 := hcont ε t1 hε0.le h2
    have hSc : IsCompact (Icc ε t1 ∩ h ⁻¹' Iic 0) :=
      isCompact_Icc.of_isClosed_subset
        (hc1.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Iic) inter_subset_left
    obtain ⟨s, hsS, hsmin⟩ := hSc.exists_isLeast ⟨t1, ⟨hgt.le, le_rfl⟩, hneg⟩
    have hs1 : ε ≤ s := hsS.1.1
    have hs2 : s ≤ t1 := hsS.1.2
    have hsle : h s ≤ 0 := hsS.2
    have hsT : s < T := lt_of_le_of_lt hs2 h2
    have hnn : ∀ x, 0 ≤ x → x < s → 0 ≤ h x := by
      intro x a b
      rcases le_or_gt x ε with c | c
      · rcases eq_or_lt_of_le a with e | e
        · rw [← e, hs.h0]
        · exact (hpos1 x e c).le
      · by_contra hx
        push_neg at hx
        have := hsmin ⟨⟨c.le, b.le.trans hs2⟩, hx.le⟩
        linarith
    have hs0 : h s = 0 := by
      by_contra hne
      have hlt : h s < 0 := lt_of_le_of_ne hsle hne
      obtain ⟨x, hx, hx0⟩ := intermediate_value_Icc' hs1 (hcont ε s hε0.le hsT)
        ⟨hlt.le, (hpos1 ε hε0 le_rfl).le⟩
      have h3 := hsmin ⟨⟨hx.1, hx.2.trans hs2⟩, hx0.le⟩
      have h4 : x = s := le_antisymm hx.2 h3
      rw [h4] at hx0
      exact hne hx0
    have hla_ε : 0 < la ε := by
      have := lt_of_hasDerivAt_pos hε0 (f := la) (f' := h)
        (fun x a b => hs.dla x a (by linarith)) (fun x a b => hpos1 x a b.le)
      rwa [hs.la0] at this
    have hla_s : la ε ≤ la s := le_of_hasDerivAt_nonneg hs1 (f := la) (f' := h)
      (fun x a b => hs.dla x (by linarith) (by linarith)) (fun x a b => hnn x (by linarith) b)
    have hus : uf la s < 1 := by
      simp only [uf]
      calc Real.exp (-2 * la s) < Real.exp 0 := Real.exp_lt_exp.2 (by linarith)
        _ = 1 := Real.exp_zero
    have hid := hVid s (by linarith) hsT
    rw [hs0] at hid
    have := P_pos hr (upos s) hus
    nlinarith [sq_nonneg (p s)]
  have lapos : ∀ t, 0 < t → t < T → 0 < la t := by
    intro t h1 h2
    have := lt_of_hasDerivAt_pos h1 (f := la) (f' := h)
      (fun x a b => hs.dla x a (by linarith)) (fun x a b => hpos x a (by linarith))
    rwa [hs.la0] at this
  have ult : ∀ t, 0 < t → t < T → uf la t < 1 := fun t h1 h2 => by
    have := lapos t h1 h2
    simp only [uf]
    calc Real.exp (-2 * la t) < Real.exp 0 := Real.exp_lt_exp.2 (by linarith)
      _ = 1 := Real.exp_zero
  have Vpos : ∀ t, 0 < t → t < T → 0 < Vs r h p q la t := by
    intro t h1 h2
    have hid := hVid t h1.le h2
    have hP := P_pos hr (upos t) (ult t h1 h2)
    have hh := hpos t h1 h2
    have a4 : 0 ≤ r * h t ^ 4 / 3 := by positivity
    have : 0 < h t * Vs r h p q la t := by
      rw [hid]; linarith [sq_nonneg (p t), sq_nonneg (h t)]
    exact (pos_iff_pos_of_mul_pos this).1 hh
  -- derivative of `V`
  have hVd : ∀ t, 0 ≤ t → t < T → HasDerivAt (Vs r h p q la)
      (4 * (r + 1) * uf la t ^ 2 + 2 * (r - 1) * uf la t * p t - 2 * uf la t - 6 * p t ^ 2) t := by
    intro t h1 h2
    have dh := hs.dh t h1 h2
    have dp := hs.dp t h1 h2
    have dq := hs.dq t h1 h2
    have du := hu t h1 h2
    have tot := (((dq.const_mul 2).add ((dh.mul dp).const_mul 6)).add
      (((du.const_mul (2 * (r - 1))).const_sub 2).mul dh)).add
      (((dh.mul dh).mul dh).const_mul (4 * r / 3))
    have e : Vs r h p q la = fun s => 2 * q s + 6 * (h s * p s)
        + (2 - 2 * (r - 1) * uf la s) * h s + 4 * r / 3 * (h s * h s * h s) := by
      funext s; simp only [Vs, Vf]; ring
    rw [e]
    exact tot.congr_deriv (by simp only [F, Pi.add_apply, Pi.mul_apply, Pi.sub_apply]; ring)
  have Vd_le : ∀ (u pp : ℝ), 4 * (r + 1) * u ^ 2 + 2 * (r - 1) * u * pp - 2 * u - 6 * pp ^ 2
      ≤ Cc r * u ^ 2 - 2 * u := by
    intro u pp; unfold Cc; nlinarith [sq_nonneg (pp - (r - 1) * u / 6)]
  have V0 : Vs r h p q la 0 = 0 := by
    simp only [Vs]; rw [hs.h0, hs.p0, hs.q0]; unfold Vf; ring
  have VleCt : ∀ t, 0 < t → t < T → Vs r h p q la t ≤ Cc r * t := by
    intro t h1 h2
    have := le_of_hasDerivAt_nonneg h1.le (f := fun s => Cc r * s - Vs r h p q la s)
      (f' := fun x => Cc r - (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x
        - 2 * uf la x - 6 * p x ^ 2))
      (fun x a b => (((hasDerivAt_id x).const_mul (Cc r)).sub
        (hVd x a (by linarith))).congr_deriv (by ring))
      (fun x a b => by
        have h3 := Vd_le (uf la x) (p x)
        have hu1 := ult x a (by linarith)
        have hu0 := upos x
        have hu2 : uf la x ^ 2 ≤ 1 := by nlinarith
        nlinarith [mul_nonneg Cpos.le (sub_nonneg.2 hu2)])
    rw [V0] at this
    linarith
  have hB : ∀ t, 0 < t → t < T → ∀ W, Vs r h p q la t ≤ W →
      r * h t ^ 3 ≤ 3 * W ∧ p t ^ 2 ≤ h t * W := by
    intro t h1 h2 W hW
    have hid := hVid t h1.le h2
    have hP := P_pos hr (upos t) (ult t h1 h2)
    have hh := hpos t h1 h2
    have hW' : h t * Vs r h p q la t ≤ h t * W := mul_le_mul_of_nonneg_left hW hh.le
    have a4 : 0 ≤ r * h t ^ 4 / 3 := by positivity
    constructor
    · have : h t * (r * h t ^ 3) ≤ h t * (3 * W) := by
        nlinarith [hid, hP, hW', sq_nonneg (p t), sq_nonneg (h t)]
      exact le_of_mul_le_mul_left this hh
    · nlinarith [hid, hP, hW', sq_nonneg (h t), a4]
  -- the uniform bounds after a time `t₀ > 0`
  have tail : ∀ t0 t, 0 < t0 → t0 ≤ t → t < T →
      Vs r h p q la t ≤ Vmax r h p q la t0 ∧
      r * (1 - uf la t0) ≤ h t * Vs r h p q la t := by
    intro t0 t h0 h01 h2
    have hu0 := ult t0 h0 (by linarith)
    obtain ⟨m, hm⟩ : ∃ m, m = r * (1 - uf la t0) := ⟨_, rfl⟩
    have hmpos : 0 < m := by rw [hm]; exact mul_pos hr (sub_pos.2 hu0)
    have umono : ∀ x, t0 ≤ x → x < T → uf la x ≤ uf la t0 := by
      intro x a b
      have := le_of_hasDerivAt_nonneg a (f := la) (f' := h)
        (fun y c d => hs.dla y (by linarith) (by linarith))
        (fun y c d => (hpos y (by linarith) (by linarith)).le)
      simp only [uf]; exact Real.exp_le_exp.2 (by linarith)
    have hmV : ∀ x, t0 ≤ x → x < T → m ≤ h x * Vs r h p q la x := by
      intro x a b
      have hx0 : 0 < x := by linarith
      rw [hVid x hx0.le b, hm]
      have h1 := umono x a b
      have h3 := upos x
      have h4 := ult x hx0 b
      have h5 : 0 ≤ (1 - uf la x) * ((r + 1) * uf la x) :=
        mul_nonneg (by linarith) (mul_nonneg (by linarith) h3.le)
      have a4 : 0 ≤ r * h x ^ 4 / 3 := by positivity
      nlinarith [sq_nonneg (p x), sq_nonneg (h x), mul_nonneg hr.le (sub_nonneg.2 h1)]
    have Φanti := ge_of_hasDerivAt_nonpos h01
      (f := fun s => Vs r h p q la s * Real.exp (Cc r / (2 * m) * uf la s))
      (f' := fun x => (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
          - 6 * p x ^ 2) * Real.exp (Cc r / (2 * m) * uf la x)
        + Vs r h p q la x * (Real.exp (Cc r / (2 * m) * uf la x)
          * (Cc r / (2 * m) * (-2 * h x * uf la x))))
      (fun x a b => (hVd x (by linarith) (by linarith)).mul
        (((hu x (by linarith) (by linarith)).const_mul (Cc r / (2 * m))).exp))
      (fun x a b => by
        have hx0 : 0 < x := by linarith
        have hxT : x < T := by linarith
        have hE := Real.exp_pos (Cc r / (2 * m) * uf la x)
        have h1 := Vd_le (uf la x) (p x)
        have h3 := hmV x a.le hxT
        have h4 : Cc r ≤ Cc r / m * (h x * Vs r h p q la x) := by
          rw [div_mul_eq_mul_div, le_div_iff₀ hmpos]
          exact mul_le_mul_of_nonneg_left h3 Cpos.le
        have hu1 := ult x hx0 hxT
        have hu0' := upos x
        have h5 : (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
            - 6 * p x ^ 2) - Cc r / m * (h x * Vs r h p q la x) * uf la x ≤ 0 := by
          nlinarith [mul_le_mul_of_nonneg_right h4 hu0'.le,
            mul_nonneg Cpos.le (mul_nonneg hu0'.le (sub_nonneg.2 hu1.le))]
        have e : (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
              - 6 * p x ^ 2) * Real.exp (Cc r / (2 * m) * uf la x)
            + Vs r h p q la x * (Real.exp (Cc r / (2 * m) * uf la x)
              * (Cc r / (2 * m) * (-2 * h x * uf la x)))
            = Real.exp (Cc r / (2 * m) * uf la x)
              * ((4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
                - 6 * p x ^ 2) - Cc r / m * (h x * Vs r h p q la x) * uf la x) := by ring
        rw [e]
        exact mul_nonpos_of_nonneg_of_nonpos hE.le h5)
    have hE1 : 1 ≤ Real.exp (Cc r / (2 * m) * uf la t) :=
      Real.one_le_exp (mul_nonneg (div_nonneg Cpos.le (by linarith)) (upos t).le)
    have hVt := Vpos t (by linarith) h2
    have h6 : Vs r h p q la t ≤ Vs r h p q la t * Real.exp (Cc r / (2 * m) * uf la t) :=
      le_mul_of_one_le_right hVt.le hE1
    have h7 := hmV t h01 h2
    subst hm
    exact ⟨le_trans h6 Φanti, h7⟩
  refine ⟨hLr, fun t h1 h2 => ⟨hpos t h1 h2, lapos t h1 h2, Vpos t h1 h2⟩,
    fun t h1 h2 => ⟨VleCt t h1 h2, hB t h1 h2 _ (VleCt t h1 h2)⟩, ?_⟩
  intro t0 t h0 h01 h2
  obtain ⟨a, b⟩ := tail t0 t h0 h01 h2
  have ht : 0 < t := by linarith
  have hh := hpos t ht h2
  obtain ⟨c, d⟩ := hB t ht h2 _ a
  exact ⟨a, le_trans b (mul_le_mul_of_nonneg_left a hh.le), d, c⟩

end U3Ode
