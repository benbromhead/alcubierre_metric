import Mathlib

open Set Filter Topology

namespace AnomTensorModes

/-! FRW metric `g = -dt² + a(t)² γ_K` (spatial curvature `K ∈ {0, 1, -1}`), units `8πG = 1`,
`H = ȧ/a`. Local model of the anomaly-induced stress tensor continued off conformal flatness:
`T^Q = -(α/6)·⁽¹⁾H - β·(⁽³⁾H + 2 C_acbd R^cd)` (Starobinsky 1981, eq. (6), with the non-local Weyl
term dropped). All objects below are explicit functions of `a`, `H` (model definitions, not quantum
field theory). At `K = 0` the functions `FK`, `NK` are `Feff`, `Ncl` of project `anom-stability`. -/

/-- Coefficient of `g̈` in the tensor-mode equation of the local model:
`F = 1 - 2β(H² + K/a²) - (α/3)R`, `R = 6(Ḣ + 2H² + K/a²)`. -/
noncomputable def FK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + K / a t ^ 2) - 2 * α * (deriv H t + 2 * H t ^ 2 + K / a t ^ 2)

/-- Coefficient of the gradient term of the tensor-mode equation: `Q = F - 4β(Ḣ - K/a²)`. -/
noncomputable def QK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  FK α β K a H t - 4 * β * (deriv H t - K / a t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on FRW with spatial curvature `K`;
`S_cl` obeys the null energy condition iff `0 ≤ NK`. -/
noncomputable def NK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * (deriv H t - K / a t ^ 2) * (1 - 2 * β * (H t ^ 2 + K / a t ^ 2))
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t
      - 4 * (K / a t ^ 2) * (deriv H t - H t ^ 2) - 4 * (K / a t ^ 2) ^ 2)

/-- Tensor mode `g(t)·(TT harmonic)` of the local model: `d/dt (a³ F ġ) + κ a Q g = 0`, where
`κ = k² + 2K` for a harmonic with `∇²h = -k² h` (`κ = k²` on flat slices; `κ = n² - 1`, `n ≥ 3`,
on `S³`; `κ = 0` is the homogeneous shear mode). -/
def TensorEq (α β K : ℝ) (a H : ℝ → ℝ) (κ : ℝ) (g : ℝ → ℝ) : Prop :=
  Differentiable ℝ g ∧ ∀ t, HasDerivAt (fun s => a s ^ 3 * FK α β K a H s * deriv g s)
    (-(κ * a t * QK α β K a H t * g t)) t

/-- Hubble function `H = h·tanh(ht)` of a cosh bounce. -/
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)
/-- Flat witness `W`: `a = cosh(ht)`, with `α = 3/(5h²)`, `β = 2α`. -/
noncomputable def aW (h : ℝ) (t : ℝ) : ℝ := Real.cosh (h * t)
noncomputable def αW (h : ℝ) : ℝ := 3 / (5 * h ^ 2)
/-- Closed (`K = 1`) bounce: `a = a₀·cosh(ct)` with `c² = 2/a₀²`. -/
noncomputable def aB (c : ℝ) (t : ℝ) : ℝ := Real.sqrt 2 / c * Real.cosh (c * t)

theorem hasDerivAt_tanh_mul (h t : ℝ) :
    HasDerivAt (fun s => Real.tanh (h * s)) (h * (1 - Real.tanh (h * t) ^ 2)) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
  have hs : HasDerivAt (fun s => Real.sinh (h * s)) (Real.cosh (h * t) * h) t :=
    (Real.hasDerivAt_sinh _).comp t h1
  have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
    (Real.hasDerivAt_cosh _).comp t h1
  have hq := hs.div hcs hc
  have e : (fun s => Real.tanh (h * s)) = fun s => Real.sinh (h * s) / Real.cosh (h * s) := by
    funext s; exact Real.tanh_eq_sinh_div_cosh _
  rw [e]
  convert hq using 1
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp

theorem deriv_HW (h : ℝ) : deriv (HW h) = fun t => h ^ 2 * (1 - Real.tanh (h * t) ^ 2) := by
  funext t
  have := (hasDerivAt_tanh_mul h t).const_mul h
  have h2 : HasDerivAt (HW h) (h ^ 2 * (1 - Real.tanh (h * t) ^ 2)) t := by
    have e : HW h = fun y => h * Real.tanh (h * y) := rfl
    rw [e]
    convert this using 1; ring
  exact h2.deriv

theorem deriv2_HW (h : ℝ) : deriv (deriv (HW h)) = fun t =>
    -2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2) := by
  rw [deriv_HW]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := (((hT.pow 2).const_sub 1).const_mul (h ^ 2))
  have h2 : HasDerivAt (fun t => h ^ 2 * (1 - Real.tanh (h * t) ^ 2))
      (-2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2)) t := by
    convert this using 1; ring
  exact h2.deriv

theorem deriv3_HW (h : ℝ) : deriv (deriv (deriv (HW h))) = fun t =>
    -2 * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2) := by
  rw [deriv2_HW]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := ((hT.mul ((hT.pow 2).const_sub 1)).const_mul (-2 * h ^ 3))
  have h2 : HasDerivAt (fun t => -2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2))
      (-2 * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2)) t := by
    convert this using 1
    · funext s; simp only [Pi.mul_apply, Pi.pow_apply]; ring
    · simp only [Pi.pow_apply]; ring
  exact h2.deriv

theorem one_sub_tanh_sq (x : ℝ) : 1 - Real.tanh x ^ 2 = 1 / Real.cosh x ^ 2 := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos _).ne'
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp
  have := Real.cosh_sq x
  linarith

theorem cosh_sq_mul_tanh_sq (x : ℝ) : Real.cosh x ^ 2 * Real.tanh x ^ 2 = Real.cosh x ^ 2 - 1 := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos _).ne'
  have := one_sub_tanh_sq x
  field_simp at this
  linarith

theorem hasDerivAt_cosh_sq (h t : ℝ) :
    HasDerivAt (fun s => Real.cosh (h * s) ^ 2)
      (2 * h * Real.cosh (h * t) * Real.sinh (h * t)) t := by
  have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
  have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
    (Real.hasDerivAt_cosh _).comp t h1
  convert hcs.pow 2 using 1
  ring

theorem mul_sinh_nonneg {h : ℝ} (hh : 0 < h) (t : ℝ) : 0 ≤ t * Real.sinh (h * t) := by
  rcases le_total 0 t with ht | ht
  · exact mul_nonneg ht (Real.sinh_nonneg_iff.2 (mul_nonneg hh.le ht))
  · exact mul_nonneg_of_nonpos_of_nonpos ht (Real.sinh_nonpos_iff.2 (mul_nonpos_of_nonneg_of_nonpos hh.le ht))

/-- Energy identity for `(P ġ)˙ + V g = 0`: `L = g² + (P ġ)²/(P V)` has `L̇ = -(P ġ)² (PV)˙/(PV)²`. -/
theorem energy_bound (P V D' g : ℝ → ℝ) (hg : Differentiable ℝ g)
    (heq : ∀ t, HasDerivAt (fun s => P s * deriv g s) (-(V t * g t)) t)
    (hD : ∀ t, HasDerivAt (fun s => P s * V s) (D' t) t)
    (hpos : ∀ t, 0 < P t * V t) (hmono : ∀ t, 0 ≤ t * D' t) :
    ∀ t, g t ^ 2 + (P t * deriv g t) ^ 2 / (P t * V t)
      ≤ g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0) := by
  set L : ℝ → ℝ := fun t => g t ^ 2 + (P t * deriv g t) ^ 2 / (P t * V t) with hL
  have dL : ∀ t, HasDerivAt L (-((P t * deriv g t) ^ 2 * D' t) / (P t * V t) ^ 2) t := by
    intro t
    have h1 : HasDerivAt g (deriv g t) t := (hg t).hasDerivAt
    have h2 := (h1.pow 2).add (((heq t).pow 2).div (hD t) (hpos t).ne')
    refine (show HasDerivAt L _ t from h2).congr_deriv ?_
    have hP : P t ≠ 0 := left_ne_zero_of_mul (hpos t).ne'
    have hV : V t ≠ 0 := right_ne_zero_of_mul (hpos t).ne'
    have e2 : (2 : ℕ) - 1 = 1 := rfl
    simp only [e2, pow_one, Nat.cast_ofNat, Pi.pow_apply]
    field_simp
    ring
  have hcont : Continuous L := continuous_iff_continuousAt.2 fun t => (dL t).continuousAt
  intro t
  rcases le_total 0 t with ht | ht
  · have hanti : AntitoneOn L (Ici 0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici 0) hcont.continuousOn
        (fun x _ => (dL x).differentiableAt.differentiableWithinAt)
      intro x hx
      rw [interior_Ici] at hx
      rw [(dL x).deriv]
      have hx' : 0 < x := hx
      have h3 : 0 ≤ D' x := by
        by_contra hneg
        push Not at hneg
        have := mul_neg_of_pos_of_neg hx' hneg
        linarith [hmono x]
      apply div_nonpos_of_nonpos_of_nonneg
      · have := mul_nonneg (sq_nonneg (P x * deriv g x)) h3; linarith
      · positivity
    exact hanti (mem_Ici.2 le_rfl) (mem_Ici.2 ht) ht
  · have hmon : MonotoneOn L (Iic 0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic 0) hcont.continuousOn
        (fun x _ => (dL x).differentiableAt.differentiableWithinAt)
      intro x hx
      rw [interior_Iic] at hx
      rw [(dL x).deriv]
      have hx' : x < 0 := hx
      have h3 : D' x ≤ 0 := by
        by_contra hneg
        push Not at hneg
        have := mul_neg_of_neg_of_pos hx' hneg
        linarith [hmono x]
      apply div_nonneg
      · have := mul_nonneg (sq_nonneg (P x * deriv g x)) (neg_nonneg.2 h3); linarith
      · positivity
    exact hmon (mem_Iic.2 ht) (mem_Iic.2 le_rfl) ht

theorem αW_sq {h : ℝ} (hh : 0 < h) : αW h * h ^ 2 = 3 / 5 := by
  unfold αW; field_simp

theorem FK_W {h : ℝ} (hh : 0 < h) (t : ℝ) :
    FK (αW h) (2 * αW h) 0 (aW h) (HW h) t = -(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 := by
  have e := αW_sq hh
  unfold FK
  rw [deriv_HW]
  simp only [HW]
  linear_combination (-2 - 6 * Real.tanh (h * t) ^ 2) * e

theorem QK_W {h : ℝ} (hh : 0 < h) (t : ℝ) :
    QK (αW h) (2 * αW h) 0 (aW h) (HW h) t = 6 / 5 * Real.tanh (h * t) ^ 2 - 5 := by
  have e := αW_sq hh
  unfold QK
  rw [FK_W hh, deriv_HW]
  simp only
  linear_combination (-8 * (1 - Real.tanh (h * t) ^ 2)) * e

theorem NK_W {h : ℝ} (hh : 0 < h) (t : ℝ) :
    NK (αW h) (2 * αW h) 0 (aW h) (HW h) t
      = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (14 / 5 - 12 / 5 * Real.tanh (h * t) ^ 2) := by
  have e := αW_sq hh
  unfold NK
  rw [deriv3_HW, deriv2_HW, deriv_HW]
  simp only [HW]
  linear_combination (h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (8 - 4 * Real.tanh (h * t) ^ 2)) * e

/-- `a⁴ F Q` on `W` in closed form. -/
theorem PV_W {h : ℝ} (hh : 0 < h) (κ s : ℝ) :
    aW h s ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) s
        * (κ * aW h s * QK (αW h) (2 * αW h) 0 (aW h) (HW h) s)
      = κ / 25 * ((19 * Real.cosh (h * s) ^ 2 - 18) * (19 * Real.cosh (h * s) ^ 2 + 6)) := by
  rw [FK_W hh, QK_W hh]
  have key := cosh_sq_mul_tanh_sq (h * s)
  simp only [aW]
  linear_combination (κ * (444 / 25 * Real.cosh (h * s) ^ 2
    - 108 / 25 * (Real.cosh (h * s) ^ 2 * Real.tanh (h * s) ^ 2 + Real.cosh (h * s) ^ 2 - 1))) * key

theorem tensor_W {h : ℝ} (hh : 0 < h) {κ : ℝ} (hκ : 0 < κ) (g : ℝ → ℝ)
    (hT : TensorEq (αW h) (2 * αW h) 0 (aW h) (HW h) κ g) (t : ℝ) :
    g t ^ 2 ≤ g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ) ∧
      deriv g t ^ 2 ≤ 25 * κ * g 0 ^ 2 + deriv g 0 ^ 2 := by
  obtain ⟨hg, heq⟩ := hT
  set P : ℝ → ℝ := fun s => aW h s ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) s with hP
  set V : ℝ → ℝ := fun s => κ * aW h s * QK (αW h) (2 * αW h) 0 (aW h) (HW h) s with hV
  set D' : ℝ → ℝ := fun s => κ / 25 * (38 * h * Real.cosh (h * s) * Real.sinh (h * s))
    * (38 * Real.cosh (h * s) ^ 2 - 12) with hD'
  have hPV : ∀ s, P s * V s
      = κ / 25 * ((19 * Real.cosh (h * s) ^ 2 - 18) * (19 * Real.cosh (h * s) ^ 2 + 6)) :=
    fun s => PV_W hh κ s
  have hC1 : ∀ s, 1 ≤ Real.cosh (h * s) ^ 2 := fun s => one_le_pow₀ (Real.one_le_cosh _)
  have hpos : ∀ s, 0 < P s * V s := by
    intro s
    rw [hPV]
    have := hC1 s
    have h1 : 0 < κ / 25 := by positivity
    exact mul_pos h1 (mul_pos (by linarith) (by linarith))
  have hD : ∀ s, HasDerivAt (fun r => P r * V r) (D' s) s := by
    intro s
    have e : (fun r => P r * V r) = fun r =>
        κ / 25 * ((19 * Real.cosh (h * r) ^ 2 - 18) * (19 * Real.cosh (h * r) ^ 2 + 6)) :=
      funext hPV
    rw [e]
    have hc := hasDerivAt_cosh_sq h s
    have := ((((hc.const_mul 19).sub_const 18).mul ((hc.const_mul 19).add_const 6))).const_mul (κ / 25)
    convert this using 1
    simp only [hD']
    ring
  have hmono : ∀ s, 0 ≤ s * D' s := by
    intro s
    have h1 := mul_sinh_nonneg hh s
    have h2 := hC1 s
    have h3 : 0 < Real.cosh (h * s) := Real.cosh_pos _
    have e : s * D' s = (s * Real.sinh (h * s)) * (κ / 25 * (38 * h * Real.cosh (h * s))
        * (38 * Real.cosh (h * s) ^ 2 - 12)) := by simp only [hD']; ring
    rw [e]
    exact mul_nonneg h1 (mul_nonneg (by positivity) (by linarith))
  have hE := energy_bound P V D' g hg heq hD hpos hmono t
  have hP0 : P 0 = -(1 / 5) := by
    simp only [hP, FK_W hh, aW]; simp
  have hV0 : V 0 = -(5 * κ) := by
    simp only [hV, QK_W hh, aW]; simp; ring
  have hL0 : g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0) = g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ) := by
    rw [hP0, hV0]; field_simp; ring
  rw [hL0] at hE
  have hterm : 0 ≤ (P t * deriv g t) ^ 2 / (P t * V t) := div_nonneg (sq_nonneg _) (hpos t).le
  refine ⟨by linarith, ?_⟩
  -- velocity bound
  have hL0nn : 0 ≤ g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ) := by positivity
  have h1 : (P t * deriv g t) ^ 2 ≤ (g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ)) * (P t * V t) := by
    have : (P t * deriv g t) ^ 2 / (P t * V t) ≤ g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ) := by
      linarith [sq_nonneg (g t)]
    exact (div_le_iff₀ (hpos t)).1 this
  -- P V ≤ 25 κ P²
  have hx0 : 0 ≤ Real.tanh (h * t) ^ 2 := sq_nonneg _
  have hx1 : Real.tanh (h * t) ^ 2 ≤ 1 := by
    have := one_sub_tanh_sq (h * t)
    have hc : 0 < 1 / Real.cosh (h * t) ^ 2 := by positivity
    linarith
  have hc1 : 1 ≤ aW h t ^ 2 := hC1 t
  have hapos : 0 < aW h t := Real.cosh_pos _
  have h2 : P t * V t ≤ 25 * κ * P t ^ 2 := by
    simp only [hP, hV, FK_W hh, QK_W hh]
    have hF : 0 < 1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2 := by linarith
    have e : 25 * κ * (aW h t ^ 3 * (-(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2)) ^ 2
        - aW h t ^ 3 * (-(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2)
          * (κ * aW h t * (6 / 5 * Real.tanh (h * t) ^ 2 - 5))
        = κ * aW h t ^ 4 * (1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2)
          * (25 * aW h t ^ 2 * (1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2)
            - (5 - 6 / 5 * Real.tanh (h * t) ^ 2)) := by ring
    have h3 : 0 ≤ 25 * aW h t ^ 2 * (1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2)
        - (5 - 6 / 5 * Real.tanh (h * t) ^ 2) := by nlinarith
    have h4 : 0 ≤ κ * aW h t ^ 4 * (1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2)
          * (25 * aW h t ^ 2 * (1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2)
            - (5 - 6 / 5 * Real.tanh (h * t) ^ 2)) := mul_nonneg (by positivity) h3
    linarith
  have hPne : P t ≠ 0 := left_ne_zero_of_mul (hpos t).ne'
  have hP2 : 0 < P t ^ 2 := by positivity
  have h5 : P t ^ 2 * deriv g t ^ 2 ≤ P t ^ 2 * (25 * κ * g 0 ^ 2 + deriv g 0 ^ 2) := by
    have e1 : P t ^ 2 * deriv g t ^ 2 = (P t * deriv g t) ^ 2 := by ring
    have e2 : P t ^ 2 * (25 * κ * g 0 ^ 2 + deriv g 0 ^ 2)
        = (g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ)) * (25 * κ * P t ^ 2) := by field_simp
    rw [e1, e2]
    exact h1.trans (mul_le_mul_of_nonneg_left h2 hL0nn)
  exact le_of_mul_le_mul_left h5 hP2


/-- Corollary of the energy identity: amplitude and velocity bounds. -/
theorem energy_bound_vel (P V D' g : ℝ → ℝ) (M0 : ℝ) (hg : Differentiable ℝ g)
    (heq : ∀ t, HasDerivAt (fun s => P s * deriv g s) (-(V t * g t)) t)
    (hD : ∀ t, HasDerivAt (fun s => P s * V s) (D' t) t)
    (hpos : ∀ t, 0 < P t * V t) (hmono : ∀ t, 0 ≤ t * D' t)
    (hM : ∀ t, P t * V t ≤ M0 * P t ^ 2) :
    ∀ t, g t ^ 2 ≤ g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0) ∧
      deriv g t ^ 2 ≤ M0 * (g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0)) := by
  intro t
  have hE := energy_bound P V D' g hg heq hD hpos hmono t
  set L0 := g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0) with hL0
  have hterm : 0 ≤ (P t * deriv g t) ^ 2 / (P t * V t) := div_nonneg (sq_nonneg _) (hpos t).le
  have hL0nn : 0 ≤ L0 := by have := sq_nonneg (g t); linarith
  refine ⟨by linarith, ?_⟩
  have h1 : (P t * deriv g t) ^ 2 ≤ L0 * (P t * V t) := by
    have : (P t * deriv g t) ^ 2 / (P t * V t) ≤ L0 := by linarith [sq_nonneg (g t)]
    exact (div_le_iff₀ (hpos t)).1 this
  have hPne : P t ≠ 0 := left_ne_zero_of_mul (hpos t).ne'
  have hP2 : 0 < P t ^ 2 := by positivity
  have h5 : P t ^ 2 * deriv g t ^ 2 ≤ P t ^ 2 * (M0 * L0) := by
    have e1 : P t ^ 2 * deriv g t ^ 2 = (P t * deriv g t) ^ 2 := by ring
    have e2 : P t ^ 2 * (M0 * L0) = L0 * (M0 * P t ^ 2) := by ring
    rw [e1, e2]
    exact h1.trans (mul_le_mul_of_nonneg_left (hM t) hL0nn)
  exact le_of_mul_le_mul_left h5 hP2

/-- Unbounded shear amplification on `W` from early times to the bounce (`a³|F|` is unbounded). -/
theorem amp_W {h : ℝ} (hh : 0 < h) (M : ℝ) :
    ∃ s : ℝ, s < 0 ∧ M * |aW h 0 ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) 0|
      < |aW h s ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) s| := by
  have hM0 := abs_nonneg M
  refine ⟨-(2 * |M| + 1) / h, div_neg_of_neg_of_pos (by linarith) hh, ?_⟩
  rw [FK_W hh, FK_W hh]
  set s := -(2 * |M| + 1) / h with hs
  have hx : h * s = -(2 * |M| + 1) := by rw [hs]; field_simp
  have h0 : aW h 0 ^ 3 * (-(1 / 5) - 18 / 5 * Real.tanh (h * 0) ^ 2) = -(1 / 5) := by simp [aW]
  rw [h0]
  have hc : |M| + 1 < Real.cosh (h * s) := by
    rw [hx, Real.cosh_neg, Real.cosh_eq]
    have h1 := Real.add_one_le_exp (2 * |M| + 1)
    have h2 := Real.exp_pos (-(2 * |M| + 1))
    linarith
  have hC1 : 1 ≤ Real.cosh (h * s) := Real.one_le_cosh _
  have hT : 0 ≤ Real.tanh (h * s) ^ 2 := sq_nonneg _
  have hapos : 0 < aW h s ^ 3 := by simp only [aW]; positivity
  have hneg : aW h s ^ 3 * (-(1 / 5) - 18 / 5 * Real.tanh (h * s) ^ 2) < 0 :=
    mul_neg_of_pos_of_neg hapos (by linarith)
  rw [abs_of_neg hneg, abs_of_neg (by norm_num : (-(1 / 5) : ℝ) < 0)]
  have hC3 : Real.cosh (h * s) ≤ aW h s ^ 3 := le_self_pow₀ hC1 (by norm_num)
  have h6 : 0 ≤ aW h s ^ 3 * Real.tanh (h * s) ^ 2 := mul_nonneg hapos.le hT
  linarith [le_abs_self M]

/-! ### The closed bounce `a = (√2/c)·cosh(ct)`, `K = 1` -/

theorem aB_pos {c : ℝ} (hc : 0 < c) (t : ℝ) : 0 < aB c t := by
  unfold aB; have := Real.cosh_pos (c * t); positivity

theorem inv_aB_sq {c : ℝ} (hc : 0 < c) (t : ℝ) :
    1 / aB c t ^ 2 = c ^ 2 / 2 * (1 - Real.tanh (c * t) ^ 2) := by
  have hC : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
  rw [one_sub_tanh_sq]
  unfold aB
  rw [mul_pow, div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  field_simp

theorem hasDerivAt_aB {c : ℝ} (hc : 0 < c) (t : ℝ) : HasDerivAt (aB c) (HW c t * aB c t) t := by
  have h1 : HasDerivAt (fun s => c * s) c t := by simpa using (hasDerivAt_id t).const_mul c
  have hcs : HasDerivAt (fun s => Real.cosh (c * s)) (Real.sinh (c * t) * c) t :=
    (Real.hasDerivAt_cosh _).comp t h1
  have := hcs.const_mul (Real.sqrt 2 / c)
  have e : HW c t * aB c t = Real.sqrt 2 / c * (Real.sinh (c * t) * c) := by
    have hC : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
    simp only [HW, aB]
    rw [Real.tanh_eq_sinh_div_cosh]
    field_simp
  rw [e]
  exact this

theorem FK_B (α β : ℝ) {c : ℝ} (hc : 0 < c) (t : ℝ) :
    FK α β 1 (aB c) (HW c) t
      = 1 - c ^ 2 * (β + 3 * α) - c ^ 2 * (β + α) * Real.tanh (c * t) ^ 2 := by
  unfold FK
  rw [inv_aB_sq hc, deriv_HW]
  simp only [HW]
  ring

theorem QK_B (α β : ℝ) {c : ℝ} (hc : 0 < c) (t : ℝ) :
    QK α β 1 (aB c) (HW c) t
      = FK α β 1 (aB c) (HW c) t - 2 * β * c ^ 2 * (1 - Real.tanh (c * t) ^ 2) := by
  unfold QK
  rw [inv_aB_sq hc, deriv_HW]
  beta_reduce
  ring

theorem NK_B (α β : ℝ) {c : ℝ} (hc : 0 < c) (t : ℝ) :
    NK α β 1 (aB c) (HW c) t
      = c ^ 2 * (1 - Real.tanh (c * t) ^ 2)
        * (c ^ 2 * (β + 5 * α) - 1 + c ^ 2 * (β - 7 * α) * Real.tanh (c * t) ^ 2) := by
  unfold NK
  rw [inv_aB_sq hc, deriv3_HW, deriv2_HW, deriv_HW]
  simp only [HW]
  ring

theorem tanh_sq_lt_one (x : ℝ) : Real.tanh x ^ 2 < 1 := by
  have := one_sub_tanh_sq x
  have hc : 0 < 1 / Real.cosh x ^ 2 := by have := Real.cosh_pos x; positivity
  linarith

/-- `cosh² · F` and `cosh² · Q` on the closed bounce. -/
theorem cF_B (α β : ℝ) {c : ℝ} (hc : 0 < c) (s : ℝ) :
    Real.cosh (c * s) ^ 2 * FK α β 1 (aB c) (HW c) s
      = -((c ^ 2 * (2 * β + 4 * α) - 1) * Real.cosh (c * s) ^ 2 - c ^ 2 * (β + α)) := by
  rw [FK_B α β hc]
  linear_combination (-(c ^ 2 * (β + α))) * cosh_sq_mul_tanh_sq (c * s)

theorem cQ_B (α β : ℝ) {c : ℝ} (hc : 0 < c) (s : ℝ) :
    Real.cosh (c * s) ^ 2 * QK α β 1 (aB c) (HW c) s
      = -((c ^ 2 * (2 * β + 4 * α) - 1) * Real.cosh (c * s) ^ 2 - c ^ 2 * (β + α)
          + 2 * β * c ^ 2) := by
  rw [QK_B α β hc]
  linear_combination cF_B α β hc s + (2 * β * c ^ 2) * cosh_sq_mul_tanh_sq (c * s)

theorem sqrt2_pow4 : Real.sqrt 2 ^ 4 = 4 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have : Real.sqrt 2 ^ 4 = (Real.sqrt 2 ^ 2) ^ 2 := by ring
  rw [this, h2]; norm_num

theorem tensor_B (α β : ℝ) {c : ℝ} (hc : 0 < c) (h1 : 1 ≤ c ^ 2 * (β + 5 * α))
    (h2 : 1 ≤ 2 * c ^ 2 * (β - α)) (h3 : 1 < c ^ 2 * (β + 3 * α)) {κ : ℝ} (hκ : 0 < κ)
    (g : ℝ → ℝ) (hT : TensorEq α β 1 (aB c) (HW c) κ g) :
    ∃ C : ℝ, ∀ t, g t ^ 2 ≤ C ∧ deriv g t ^ 2 ≤ C := by
  obtain ⟨hg, heq⟩ := hT
  have hc2 : 0 < c ^ 2 := by positivity
  have hβ : 0 < β * c ^ 2 := by nlinarith
  set A : ℝ := c ^ 2 * (β + 3 * α) - 1 with hA
  set AB : ℝ := c ^ 2 * (2 * β + 4 * α) - 1 with hAB
  set B : ℝ := c ^ 2 * (β + α) with hB
  have hApos : 0 < A := by rw [hA]; linarith
  have hABpos : 0 < AB := by rw [hAB]; nlinarith
  have hABeq : AB - B = A := by rw [hAB, hB, hA]; ring
  set P : ℝ → ℝ := fun s => aB c s ^ 3 * FK α β 1 (aB c) (HW c) s with hP
  set V : ℝ → ℝ := fun s => κ * aB c s * QK α β 1 (aB c) (HW c) s with hV
  set φ : ℝ → ℝ := fun s => AB * Real.cosh (c * s) ^ 2 - B with hφ
  set D' : ℝ → ℝ := fun s => κ * (4 / c ^ 4) * (AB * (2 * c * Real.cosh (c * s) * Real.sinh (c * s)))
    * (2 * φ s + 2 * β * c ^ 2) with hD'
  have hC1 : ∀ s, 1 ≤ Real.cosh (c * s) ^ 2 := fun s => one_le_pow₀ (Real.one_le_cosh _)
  have hφA : ∀ s, A ≤ φ s := by
    intro s
    have := hC1 s
    simp only [hφ]
    nlinarith
  have hPV : ∀ s, P s * V s = κ * (4 / c ^ 4) * (φ s * (φ s + 2 * β * c ^ 2)) := by
    intro s
    have e1 := cF_B α β hc s
    have e2 := cQ_B α β hc s
    have hCne : Real.cosh (c * s) ≠ 0 := (Real.cosh_pos _).ne'
    calc P s * V s = κ * (Real.sqrt 2 ^ 4 / c ^ 4)
          * ((Real.cosh (c * s) ^ 2 * FK α β 1 (aB c) (HW c) s)
            * (Real.cosh (c * s) ^ 2 * QK α β 1 (aB c) (HW c) s)) := by
          simp only [hP, hV, aB]; ring
      _ = κ * (4 / c ^ 4) * (φ s * (φ s + 2 * β * c ^ 2)) := by
          rw [sqrt2_pow4, e1, e2]; simp only [hφ, hAB, hB]; ring
  have hpos : ∀ s, 0 < P s * V s := by
    intro s
    rw [hPV]
    have := hφA s
    have h4 : 0 < κ * (4 / c ^ 4) := by positivity
    exact mul_pos h4 (mul_pos (by linarith) (by linarith))
  have hD : ∀ s, HasDerivAt (fun r => P r * V r) (D' s) s := by
    intro s
    have e : (fun r => P r * V r) = fun r => κ * (4 / c ^ 4) * (φ r * (φ r + 2 * β * c ^ 2)) :=
      funext hPV
    rw [e]
    have hcs := hasDerivAt_cosh_sq c s
    have hφd : HasDerivAt φ (AB * (2 * c * Real.cosh (c * s) * Real.sinh (c * s))) s :=
      (hcs.const_mul AB).sub_const B
    have := (hφd.mul (hφd.add_const (2 * β * c ^ 2))).const_mul (κ * (4 / c ^ 4))
    convert this using 1
    simp only [hD']
    ring
  have hmono : ∀ s, 0 ≤ s * D' s := by
    intro s
    have hs1 := mul_sinh_nonneg hc s
    have hs2 := hφA s
    have hs3 : 0 < Real.cosh (c * s) := Real.cosh_pos _
    have e : s * D' s = (s * Real.sinh (c * s)) * (κ * (4 / c ^ 4) * (AB * (2 * c * Real.cosh (c * s)))
        * (2 * φ s + 2 * β * c ^ 2)) := by simp only [hD']; ring
    rw [e]
    exact mul_nonneg hs1 (mul_nonneg (by positivity) (by linarith))
  -- velocity comparison `P V ≤ M0 P²`
  set M0 : ℝ := κ * c ^ 2 * (A + 2 * β * c ^ 2) / (2 * A) with hM0
  have hM : ∀ s, P s * V s ≤ M0 * P s ^ 2 := by
    intro s
    have e1 := cF_B α β hc s
    have hP2 : P s ^ 2 = Real.sqrt 2 ^ 4 * Real.sqrt 2 ^ 2 / c ^ 6
        * (Real.cosh (c * s) ^ 2 * (Real.cosh (c * s) ^ 2 * FK α β 1 (aB c) (HW c) s) ^ 2) := by
      simp only [hP, aB]; ring
    rw [hPV, hP2, sqrt2_pow4, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2), e1]
    have hφs : (AB * Real.cosh (c * s) ^ 2 - B) = φ s := rfl
    rw [show (c ^ 2 * (2 * β + 4 * α) - 1) * Real.cosh (c * s) ^ 2 - c ^ 2 * (β + α) = φ s from rfl]
    have hφpos : 0 < φ s := lt_of_lt_of_le hApos (hφA s)
    have hCs := hC1 s
    have key : φ s * (φ s + 2 * β * c ^ 2) * A ≤ (A + 2 * β * c ^ 2) * (Real.cosh (c * s) ^ 2 * φ s ^ 2) := by
      have k1 : (φ s + 2 * β * c ^ 2) * A ≤ (A + 2 * β * c ^ 2) * φ s := by nlinarith [hφA s]
      have k2 : (A + 2 * β * c ^ 2) * φ s ≤ (A + 2 * β * c ^ 2) * (Real.cosh (c * s) ^ 2 * φ s) := by
        apply mul_le_mul_of_nonneg_left _ (by linarith)
        nlinarith
      nlinarith [mul_le_mul_of_nonneg_left (k1.trans k2) hφpos.le]
    have e3 : M0 * (4 * 2 / c ^ 6 * (Real.cosh (c * s) ^ 2 * (-φ s) ^ 2))
        = κ * (4 / c ^ 4) * ((A + 2 * β * c ^ 2) * (Real.cosh (c * s) ^ 2 * φ s ^ 2) / A) := by
      rw [hM0]; field_simp
    rw [e3]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    rw [le_div_iff₀ hApos]
    exact key
  have hE := energy_bound_vel P V D' g M0 hg heq hD hpos hmono hM
  refine ⟨(g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0))
    + M0 * (g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0)), fun t => ?_⟩
  have hL0nn : 0 ≤ g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0) :=
    add_nonneg (sq_nonneg _) (div_nonneg (sq_nonneg _) (hpos 0).le)
  have hM0nn : 0 ≤ M0 := by
    rw [hM0]
    exact div_nonneg (mul_nonneg (mul_nonneg hκ.le hc2.le) (by linarith)) (by linarith)
  have := hE t
  constructor
  · linarith [this.1, mul_nonneg hM0nn hL0nn]
  · linarith [this.2]

theorem R3_nonempty (α β : ℝ) (h1 : α < β) (h2 : 0 < β + 5 * α) :
    ∃ c : ℝ, 0 < c ∧ 1 ≤ c ^ 2 * (β + 5 * α) ∧ 1 ≤ 2 * c ^ 2 * (β - α) ∧
      1 < c ^ 2 * (β + 3 * α) := by
  have h3 : 0 < β - α := by linarith
  have h4 : 0 < β + 3 * α := by linarith
  set s : ℝ := 1 / (β + 5 * α) + 1 / (β - α) + 2 / (β + 3 * α) with hs
  have hs0 : 0 < s := by positivity
  have ea : 1 / (β + 5 * α) * (β + 5 * α) = 1 := by field_simp
  have eb : 1 / (β - α) * (β - α) = 1 := by field_simp
  have ec : 2 / (β + 3 * α) * (β + 3 * α) = 2 := by field_simp
  have p1 : 0 < 1 / (β + 5 * α) := by positivity
  have p2 : 0 < 1 / (β - α) := by positivity
  have p3 : 0 < 2 / (β + 3 * α) := by positivity
  refine ⟨Real.sqrt s, Real.sqrt_pos.2 hs0, ?_, ?_, ?_⟩
  all_goals rw [Real.sq_sqrt hs0.le, hs]
  · nlinarith [mul_pos p2 h2, mul_pos p3 h2]
  · nlinarith [mul_pos p1 h3, mul_pos p3 h3]
  · nlinarith [mul_pos p1 h4, mul_pos p2 h4]

/-! ### Flat space: the dispersion relation of the full non-local tensor equation -/

theorem lambert_neg (c0 : ℝ) (hc0 : 0 < c0) :
    ∃ w : ℂ, 0 ≤ w.im ∧ w.im < Real.pi ∧ w * Complex.exp w = -(c0 : ℂ) := by
  rcases le_or_gt c0 (Real.exp (-1)) with hle | hgt
  · have hcont : ContinuousOn (fun u : ℝ => u * Real.exp u) (Icc (-1) 0) :=
      (continuous_id.mul Real.continuous_exp).continuousOn
    have hmem : -c0 ∈ Icc ((fun u : ℝ => u * Real.exp u) (-1)) ((fun u : ℝ => u * Real.exp u) 0) := by
      constructor
      · simp only; linarith
      · simp only [zero_mul]; linarith
    obtain ⟨u, _, hu⟩ := intermediate_value_Icc (by norm_num : (-1 : ℝ) ≤ 0) hcont hmem
    refine ⟨(u : ℂ), by simp, by simp [Real.pi_pos], ?_⟩
    have hu' : u * Real.exp u = -c0 := hu
    rw [← Complex.ofReal_exp, ← Complex.ofReal_mul, hu', Complex.ofReal_neg]
  · set hf : ℝ → ℝ := fun v => Real.exp (-(Real.cos v / Real.sinc v)) / Real.sinc v with hhf
    set ε : ℝ := min (Real.pi / 2) (Real.pi / (2 * c0)) with hε
    have hπ := Real.pi_pos
    have hε0 : 0 < ε := lt_min (by positivity) (by positivity)
    have hε1 : ε ≤ Real.pi / 2 := min_le_left _ _
    have hε2 : ε ≤ Real.pi / (2 * c0) := min_le_right _ _
    set v1 : ℝ := Real.pi - ε with hv1
    have hv1a : Real.pi / 2 ≤ v1 := by rw [hv1]; linarith
    have hv1b : v1 < Real.pi := by rw [hv1]; linarith
    have hsinc : ∀ v ∈ Icc (0 : ℝ) v1, 0 < Real.sinc v := by
      intro v hv
      rcases eq_or_lt_of_le hv.1 with h0 | h0
      · rw [← h0, Real.sinc_zero]; exact one_pos
      · rw [Real.sinc_of_ne_zero h0.ne']
        exact div_pos (Real.sin_pos_of_pos_of_lt_pi h0 (lt_of_le_of_lt hv.2 hv1b)) h0
    have hcont : ContinuousOn hf (Icc 0 v1) := by
      have hne : ∀ v ∈ Icc (0 : ℝ) v1, Real.sinc v ≠ 0 := fun v hv => (hsinc v hv).ne'
      exact (Real.continuous_exp.comp_continuousOn
        ((Real.continuous_cos.continuousOn.div Real.continuous_sinc.continuousOn hne).neg)).div
        Real.continuous_sinc.continuousOn hne
    have hf0 : hf 0 = Real.exp (-1) := by simp [hhf, Real.sinc_zero]
    have hsinε : Real.sin v1 = Real.sin ε := by rw [hv1, Real.sin_pi_sub]
    have hsinpos : 0 < Real.sin ε := Real.sin_pos_of_pos_of_lt_pi hε0 (by linarith)
    have hsinle : Real.sin ε ≤ ε := Real.sin_le hε0.le
    have hcos : Real.cos v1 ≤ 0 := by
      rw [hv1, Real.cos_pi_sub]
      have := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith : -(Real.pi / 2) ≤ ε) hε1
      linarith
    have hv1pos : 0 < v1 := by linarith
    have hf1 : c0 ≤ hf v1 := by
      have hs1 : Real.sinc v1 = Real.sin ε / v1 := by rw [Real.sinc_of_ne_zero hv1pos.ne', hsinε]
      have hs1pos : 0 < Real.sinc v1 := by rw [hs1]; positivity
      have hexp : 1 ≤ Real.exp (-(Real.cos v1 / Real.sinc v1)) := by
        apply Real.one_le_exp
        have : Real.cos v1 / Real.sinc v1 ≤ 0 := div_nonpos_of_nonpos_of_nonneg hcos hs1pos.le
        linarith
      have h5 : c0 ≤ 1 / Real.sinc v1 := by
        rw [hs1, one_div_div, le_div_iff₀ hsinpos]
        have h6 : c0 * ε ≤ Real.pi / 2 := by
          have := mul_le_mul_of_nonneg_left hε2 hc0.le
          have e : c0 * (Real.pi / (2 * c0)) = Real.pi / 2 := by field_simp
          linarith
        nlinarith [mul_le_mul_of_nonneg_left hsinle hc0.le]
      calc c0 ≤ 1 / Real.sinc v1 := h5
        _ ≤ Real.exp (-(Real.cos v1 / Real.sinc v1)) / Real.sinc v1 :=
          div_le_div_of_nonneg_right hexp hs1pos.le
    have hmem : c0 ∈ Icc (hf 0) (hf v1) := ⟨by rw [hf0]; exact hgt.le, hf1⟩
    obtain ⟨v, hvI, hv⟩ := intermediate_value_Icc hv1pos.le hcont hmem
    have hvne : v ≠ 0 := by
      rintro rfl
      rw [hf0] at hv
      linarith
    have hv0 : 0 < v := lt_of_le_of_ne hvI.1 (Ne.symm hvne)
    have hvpi : v < Real.pi := lt_of_le_of_lt hvI.2 hv1b
    have hsv : 0 < Real.sin v := Real.sin_pos_of_pos_of_lt_pi hv0 hvpi
    set u : ℝ := -(v * Real.cos v / Real.sin v) with hu
    have hv' : Real.exp u * v / Real.sin v = c0 := by
      rw [← hv]
      simp only [hhf, Real.sinc_of_ne_zero hvne, hu]
      have e : Real.cos v / (Real.sin v / v) = v * Real.cos v / Real.sin v := by field_simp
      rw [e]
      field_simp
    have hs2 := Real.sin_sq_add_cos_sq v
    refine ⟨⟨u, v⟩, hv0.le, hvpi, ?_⟩
    apply Complex.ext
    · simp only [Complex.mul_re, Complex.exp_re, Complex.exp_im, Complex.neg_re, Complex.ofReal_re]
      rw [← hv']
      set E := Real.exp u with hE
      have e : u * (E * Real.cos v) - v * (E * Real.sin v) = -(E * v / Real.sin v) := by
        rw [hu]; field_simp; linear_combination (-E) * hs2
      exact e
    · simp only [Complex.mul_im, Complex.exp_re, Complex.exp_im, Complex.neg_im, Complex.ofReal_im]
      set E := Real.exp u with hE
      have e : u * (E * Real.sin v) + v * (E * Real.cos v) = -0 := by
        rw [hu]; field_simp; ring
      exact e

/-- For every `γ > 0` and every renormalisation scale `m > 0` the flat-space dispersion relation
`1 + 6γ s² log(s/m) = 0` of the mode `e^{st}` (`k = 0`) has a root with `Re s > 0`. -/
theorem flat_dispersion (γ m : ℝ) (hγ : 0 < γ) (hm : 0 < m) :
    ∃ s : ℂ, 0 < s.re ∧ 1 + 6 * (γ : ℂ) * s ^ 2 * Complex.log (s / (m : ℂ)) = 0 := by
  obtain ⟨w, hw0, hwpi, hw⟩ := lambert_neg (1 / (3 * γ * m ^ 2)) (by positivity)
  have him : (w / 2).im = w.im / 2 := by simp
  have hπ := Real.pi_pos
  refine ⟨(m : ℂ) * Complex.exp (w / 2), ?_, ?_⟩
  · rw [Complex.re_ofReal_mul, Complex.exp_re, him]
    refine mul_pos hm (mul_pos (Real.exp_pos _) (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩))
  · have hm' : (m : ℂ) ≠ 0 := by exact_mod_cast hm.ne'
    rw [mul_div_cancel_left₀ _ hm', Complex.log_exp (by rw [him]; linarith) (by rw [him]; linarith)]
    have e : ((m : ℂ) * Complex.exp (w / 2)) ^ 2 = (m : ℂ) ^ 2 * Complex.exp w := by
      rw [mul_pow, ← Complex.exp_nat_mul]
      congr 2
      push_cast
      ring
    rw [e]
    have e2 : 1 + 6 * (γ : ℂ) * ((m : ℂ) ^ 2 * Complex.exp w) * (w / 2)
        = 1 + 3 * (γ : ℂ) * (m : ℂ) ^ 2 * (w * Complex.exp w) := by ring
    rw [e2, hw]
    have hγ' : (γ : ℂ) ≠ 0 := by exact_mod_cast hγ.ne'
    push_cast
    field_simp
    ring

/-- **Tensor modes of the local anomaly model on ANEC-violating bounces, and the flat-space
runaway of the full non-local equation.**
(1) Energy identity: if `(P ġ)˙ + V g = 0` with `P V > 0` and `P V` non-increasing for `t ≤ 0`,
non-decreasing for `t ≥ 0`, then `g² + (P ġ)²/(P V)` is bounded by its value at `t = 0`.
(2) Flat witness `W` (`a = cosh(ht)`, `α = 3/(5h²)`, `β = 2α`): closed forms of `F`, `Q`, `ρ + p`;
every tensor mode of every wave number `κ = k² > 0` is bounded together with its velocity, with
explicit constants; and the homogeneous shear amplification `a³|F|(s) / a³|F|(0)` from an early time
`s < 0` to the bounce is unbounded.
(3) Closed bounce (`K = 1`, `a = (√2/c)·cosh(ct)`), for all `α, β, c` with `c²(β+5α) ≥ 1`,
`2c²(β-α) ≥ 1`, `c²(β+3α) > 1`: `ȧ = H a`, `F < 0`, `Q < 0`, `ρ + p ≥ 0` for the classical source,
`Ḣ - 1/a² > 0`, and every tensor mode (`κ = n² - 1 > 0`) is bounded together with its velocity.
(3') Such `c` exists for every `(α, β)` with `β > α` and `β + 5α > 0`.
(4) Flat space: for every `γ > 0` and every renormalisation scale `m > 0` the dispersion relation
`1 + 6γ s² log(s/m) = 0` of the mode `e^{st}` (`k = 0`) of the full non-local tensor equation has a
root with `Re s > 0`. -/
theorem anom_tensor_modes :
    -- (1) energy identity
    (∀ (P V D' g : ℝ → ℝ), Differentiable ℝ g →
      (∀ t, HasDerivAt (fun s => P s * deriv g s) (-(V t * g t)) t) →
      (∀ t, HasDerivAt (fun s => P s * V s) (D' t) t) →
      (∀ t, 0 < P t * V t) → (∀ t, 0 ≤ t * D' t) →
      ∀ t, g t ^ 2 + (P t * deriv g t) ^ 2 / (P t * V t)
        ≤ g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0)) ∧
    -- (2) the flat witness W, all wave numbers
    (∀ h : ℝ, 0 < h →
      (∀ t : ℝ,
        FK (αW h) (2 * αW h) 0 (aW h) (HW h) t = -(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 ∧
        QK (αW h) (2 * αW h) 0 (aW h) (HW h) t = 6 / 5 * Real.tanh (h * t) ^ 2 - 5 ∧
        NK (αW h) (2 * αW h) 0 (aW h) (HW h) t
          = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (14 / 5 - 12 / 5 * Real.tanh (h * t) ^ 2)) ∧
      (∀ κ : ℝ, 0 < κ → ∀ g : ℝ → ℝ, TensorEq (αW h) (2 * αW h) 0 (aW h) (HW h) κ g →
        ∀ t : ℝ, g t ^ 2 ≤ g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ) ∧
          deriv g t ^ 2 ≤ 25 * κ * g 0 ^ 2 + deriv g 0 ^ 2) ∧
      (∀ M : ℝ, ∃ s : ℝ, s < 0 ∧
        M * |aW h 0 ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) 0|
          < |aW h s ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) s|)) ∧
    -- (3) the closed bounce, K = 1
    (∀ α β c : ℝ, 0 < c → 1 ≤ c ^ 2 * (β + 5 * α) → 1 ≤ 2 * c ^ 2 * (β - α) →
        1 < c ^ 2 * (β + 3 * α) →
      (∀ t : ℝ, 0 < aB c t ∧ HasDerivAt (aB c) (HW c t * aB c t) t ∧
        FK α β 1 (aB c) (HW c) t
          = 1 - c ^ 2 * (β + 3 * α) - c ^ 2 * (β + α) * Real.tanh (c * t) ^ 2 ∧
        FK α β 1 (aB c) (HW c) t < 0 ∧ QK α β 1 (aB c) (HW c) t < 0 ∧
        NK α β 1 (aB c) (HW c) t
          = c ^ 2 * (1 - Real.tanh (c * t) ^ 2)
            * (c ^ 2 * (β + 5 * α) - 1 + c ^ 2 * (β - 7 * α) * Real.tanh (c * t) ^ 2) ∧
        0 ≤ NK α β 1 (aB c) (HW c) t ∧
        0 < deriv (HW c) t - 1 / aB c t ^ 2) ∧
      (∀ κ : ℝ, 0 < κ → ∀ g : ℝ → ℝ, TensorEq α β 1 (aB c) (HW c) κ g →
        ∃ C : ℝ, ∀ t : ℝ, g t ^ 2 ≤ C ∧ deriv g t ^ 2 ≤ C)) ∧
    -- (3') the hypotheses of (3) are satisfiable on the region β > α, β + 5α > 0
    (∀ α β : ℝ, α < β → 0 < β + 5 * α →
      ∃ c : ℝ, 0 < c ∧ 1 ≤ c ^ 2 * (β + 5 * α) ∧ 1 ≤ 2 * c ^ 2 * (β - α) ∧
        1 < c ^ 2 * (β + 3 * α)) ∧
    -- (4) flat space: a growing mode for every renormalisation scale
    (∀ γ m : ℝ, 0 < γ → 0 < m →
      ∃ s : ℂ, 0 < s.re ∧ 1 + 6 * (γ : ℂ) * s ^ 2 * Complex.log (s / (m : ℂ)) = 0) := by
  refine ⟨energy_bound, fun h hh => ⟨fun t => ⟨FK_W hh t, QK_W hh t, NK_W hh t⟩,
      fun κ hκ g hT t => tensor_W hh hκ g hT t, amp_W hh⟩, ?_, R3_nonempty, flat_dispersion⟩
  intro α β c hc h1 h2 h3
  refine ⟨fun t => ?_, fun κ hκ g hT => tensor_B α β hc h1 h2 h3 hκ g hT⟩
  have hc2 : 0 < c ^ 2 := by positivity
  have hx0 : 0 ≤ Real.tanh (c * t) ^ 2 := sq_nonneg _
  have hx1 := tanh_sq_lt_one (c * t)
  have hβ : 0 < β * c ^ 2 := by nlinarith
  have hA : 0 < c ^ 2 * (β + 3 * α) - 1 := by linarith
  have hAB : 0 < c ^ 2 * (2 * β + 4 * α) - 1 := by nlinarith
  have hF : FK α β 1 (aB c) (HW c) t < 0 := by
    rw [FK_B α β hc]
    nlinarith [mul_nonneg hA.le (sub_nonneg.2 hx1.le), mul_nonneg hAB.le hx0]
  refine ⟨aB_pos hc t, hasDerivAt_aB hc t, FK_B α β hc t, hF, ?_, NK_B α β hc t, ?_, ?_⟩
  · rw [QK_B α β hc]
    nlinarith [mul_pos hβ (sub_pos.2 hx1)]
  · rw [NK_B α β hc]
    apply mul_nonneg (mul_nonneg hc2.le (sub_nonneg.2 hx1.le))
    nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 hx1.le), mul_nonneg (sub_nonneg.2 h2) hx0]
  · rw [inv_aB_sq hc, deriv_HW]
    beta_reduce
    nlinarith [mul_pos hc2 (sub_pos.2 hx1)]

end AnomTensorModes
