import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityUniform

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)` (the case `K = 0` of the definitions below,
which are those of project `anom-tensor-modes`), units `8πG = 1`, `H = ȧ/a`. Local model of the
anomaly-induced stress tensor: `T^Q = -(α/6)·⁽¹⁾H - β·(⁽³⁾H + 2 C_acbd R^cd)` (Starobinsky 1981,
eq. (6), non-local Weyl term dropped). Model definitions, not quantum field theory.
Witness `U`: `a = e^{ht/2}·cosh(ht)^{3/5}`, `H = h(1/2 + (3/5)·tanh(ht))`, `α = 6/h²`, `β = 38/h²`. -/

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

/-- Null completeness of flat FRW: the affine parameter `λ = ∫ a dt` diverges at both ends. -/
def NullComplete (a : ℝ → ℝ) : Prop := ¬ IntegrableOn a (Ioi 0) ∧ ¬ IntegrableOn a (Iio 0)

/-- Witness `U`: `a = e^{ht/2}·cosh(ht)^{3/5}`. -/
noncomputable def aU (h : ℝ) (t : ℝ) : ℝ :=
  Real.exp (h * t / 2 + 3 / 5 * Real.log (Real.cosh (h * t)))
noncomputable def HU (h : ℝ) (t : ℝ) : ℝ := h * (1 / 2 + 3 / 5 * Real.tanh (h * t))
noncomputable def αU (h : ℝ) : ℝ := 6 / h ^ 2
noncomputable def βU (h : ℝ) : ℝ := 38 / h ^ 2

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

theorem one_sub_tanh_sq (x : ℝ) : 1 - Real.tanh x ^ 2 = 1 / Real.cosh x ^ 2 := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos _).ne'
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp
  have := Real.cosh_sq x
  linarith

theorem tanh_sq_lt_one (x : ℝ) : Real.tanh x ^ 2 < 1 := by
  have := one_sub_tanh_sq x
  have hc : 0 < 1 / Real.cosh x ^ 2 := by have := Real.cosh_pos x; positivity
  linarith

theorem tanh_lt_one' (x : ℝ) : Real.tanh x < 1 := by
  have := tanh_sq_lt_one x
  by_contra hge
  push Not at hge
  nlinarith

theorem neg_one_lt_tanh' (x : ℝ) : -1 < Real.tanh x := by
  have := tanh_sq_lt_one x
  by_contra hge
  push Not at hge
  nlinarith

theorem deriv_HU (h : ℝ) : deriv (HU h) = fun t => 3 / 5 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2) := by
  funext t
  have := (((hasDerivAt_tanh_mul h t).const_mul (3 / 5)).const_add (1 / 2)).const_mul h
  have h2 : HasDerivAt (HU h) (3 / 5 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2)) t := by
    have e : HU h = fun y => h * (1 / 2 + 3 / 5 * Real.tanh (h * y)) := rfl
    rw [e]
    convert this using 1; ring
  exact h2.deriv

theorem deriv2_HU (h : ℝ) : deriv (deriv (HU h)) = fun t =>
    -(6 / 5) * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2) := by
  rw [deriv_HU]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := (((hT.pow 2).const_sub 1).const_mul (3 / 5 * h ^ 2))
  have h2 : HasDerivAt (fun t => 3 / 5 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2))
      (-(6 / 5) * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2)) t := by
    convert this using 1; ring
  exact h2.deriv

theorem deriv3_HU (h : ℝ) : deriv (deriv (deriv (HU h))) = fun t =>
    -(6 / 5) * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2) := by
  rw [deriv2_HU]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := ((hT.mul ((hT.pow 2).const_sub 1)).const_mul (-(6 / 5) * h ^ 3))
  have h2 : HasDerivAt (fun t => -(6 / 5) * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2))
      (-(6 / 5) * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2)) t := by
    convert this using 1
    · funext s; simp only [Pi.mul_apply, Pi.pow_apply]; ring
    · simp only [Pi.pow_apply]; ring
  exact h2.deriv

theorem aU_pos (h t : ℝ) : 0 < aU h t := Real.exp_pos _

theorem hasDerivAt_aU (h t : ℝ) : HasDerivAt (aU h) (HU h t * aU h t) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
  have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
    (Real.hasDerivAt_cosh _).comp t h1
  have hE := ((h1.div_const 2).add ((hcs.log hc).const_mul (3 / 5))).exp
  have e : HU h t * aU h t = Real.exp (h * t / 2 + 3 / 5 * Real.log (Real.cosh (h * t)))
      * (h / 2 + 3 / 5 * (Real.sinh (h * t) * h / Real.cosh (h * t))) := by
    simp only [HU, aU]
    rw [Real.tanh_eq_sinh_div_cosh]
    ring
  rw [e]
  exact hE

theorem αU_sq {h : ℝ} (hh : 0 < h) : αU h * h ^ 2 = 6 := by
  unfold αU; field_simp

theorem βU_sq {h : ℝ} (hh : 0 < h) : βU h * h ^ 2 = 38 := by
  unfold βU; field_simp

theorem FK_U {h : ℝ} (hh : 0 < h) (t : ℝ) :
    FK (αU h) (βU h) 0 (aU h) (HU h) t
      = -(12 / 5) * (1 + Real.tanh (h * t)) * (13 + 12 * Real.tanh (h * t)) := by
  have e1 := αU_sq hh
  have e2 := βU_sq hh
  unfold FK
  rw [deriv_HU]
  simp only [HU]
  linear_combination (-2 * (1 / 2 + 3 / 5 * Real.tanh (h * t)) ^ 2) * e2
    + (-2 * (3 / 5 * (1 - Real.tanh (h * t) ^ 2) + 2 * (1 / 2 + 3 / 5 * Real.tanh (h * t)) ^ 2)) * e1

theorem QK_U {h : ℝ} (hh : 0 < h) (t : ℝ) :
    QK (αU h) (βU h) 0 (aU h) (HU h) t
      = -(12 / 5) * (1 + Real.tanh (h * t)) * (51 - 26 * Real.tanh (h * t)) := by
  have e2 := βU_sq hh
  unfold QK
  rw [FK_U hh, deriv_HU]
  beta_reduce
  linear_combination (-4 * (3 / 5 * (1 - Real.tanh (h * t) ^ 2))) * e2

theorem NK_U {h : ℝ} (hh : 0 < h) (t : ℝ) :
    NK (αU h) (βU h) 0 (aU h) (HU h) t
      = 36 / 125 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
        * (84 * Real.tanh (h * t) ^ 2 + 115 * Real.tanh (h * t) + 115) := by
  have e1 := αU_sq hh
  have e2 := βU_sq hh
  unfold NK
  rw [deriv3_HU, deriv2_HU, deriv_HU]
  simp only [HU]
  linear_combination
    (4 * h ^ 2 * (1 / 2 + 3 / 5 * Real.tanh (h * t)) ^ 2 * (3 / 5 * (1 - Real.tanh (h * t) ^ 2))) * e2
    + (h ^ 2 * (12 * (3 / 5 * (1 - Real.tanh (h * t) ^ 2)) ^ 2
        + 6 * (1 / 2 + 3 / 5 * Real.tanh (h * t))
          * (-(6 / 5) * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2))
        + 2 * (-(6 / 5) * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2)))) * e1

theorem aU_ge (h t : ℝ) : 1 / 2 ≤ aU h t := by
  have hL0 : 0 ≤ Real.log (Real.cosh (h * t)) := Real.log_nonneg (Real.one_le_cosh _)
  have hL1 : -(h * t) - Real.log 2 ≤ Real.log (Real.cosh (h * t)) := by
    have e : -(h * t) - Real.log 2 = Real.log (Real.exp (-(h * t)) / 2) := by
      rw [Real.log_div (Real.exp_pos _).ne' (by norm_num), Real.log_exp]
    rw [e]
    apply Real.log_le_log (by positivity)
    rw [Real.cosh_eq]
    have := Real.exp_pos (h * t)
    linarith
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hexp : -Real.log 2 ≤ h * t / 2 + 3 / 5 * Real.log (Real.cosh (h * t)) := by
    rcases le_total 0 (h * t) with hx | hx
    · linarith
    · linarith
  have := Real.exp_le_exp.2 hexp
  rw [Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 2)] at this
  unfold aU
  linarith

theorem not_integrableOn_aU (h : ℝ) {s : Set ℝ} (hs : volume s = ⊤) : ¬ IntegrableOn (aU h) s := by
  intro hint
  have hc : IntegrableOn (fun _ : ℝ => (1 / 2 : ℝ)) s := by
    refine Integrable.mono' hint aestronglyMeasurable_const (ae_of_all _ fun t => ?_)
    rw [Real.norm_of_nonneg (by norm_num)]
    exact aU_ge h t
  rw [integrableOn_const_iff] at hc
  rcases hc with hc | hc
  · norm_num at hc
  · rw [hs] at hc; exact lt_irrefl _ hc

/-- Energy identity for `(P ġ)˙ + V g = 0` with `P V > 0` non-decreasing: `g² + (P ġ)²/(P V)` is
non-increasing. -/
theorem energy_antitone (P V D' g : ℝ → ℝ) (hg : Differentiable ℝ g)
    (heq : ∀ t, HasDerivAt (fun s => P s * deriv g s) (-(V t * g t)) t)
    (hD : ∀ t, HasDerivAt (fun s => P s * V s) (D' t) t)
    (hpos : ∀ t, 0 < P t * V t) (hmono : ∀ t, 0 ≤ D' t) :
    Antitone (fun t => g t ^ 2 + (P t * deriv g t) ^ 2 / (P t * V t)) := by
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
  apply antitone_of_deriv_nonpos (fun t => (dL t).differentiableAt)
  intro t
  rw [(dL t).deriv]
  apply div_nonpos_of_nonpos_of_nonneg
  · have := mul_nonneg (sq_nonneg (P t * deriv g t)) (hmono t); linarith
  · positivity

theorem shear_U {h : ℝ} (hh : 0 < h) (g : ℝ → ℝ)
    (hT : TensorEq (αU h) (βU h) 0 (aU h) (HU h) 0 g) (t0 t : ℝ) (ht : t0 ≤ t) :
    |deriv g t| ≤ |deriv g t0| := by
  obtain ⟨_, heq⟩ := hT
  set S : ℝ → ℝ := fun s => aU h s ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) s with hS
  have hSeq : S = fun s => aU h s ^ 3
      * (-(12 / 5) * (1 + Real.tanh (h * s)) * (13 + 12 * Real.tanh (h * s))) := by
    funext s; simp only [hS, FK_U hh]
  have hTb : ∀ s, -1 < Real.tanh (h * s) ∧ Real.tanh (h * s) < 1 ∧ Real.tanh (h * s) ^ 2 < 1 :=
    fun s => ⟨neg_one_lt_tanh' _, tanh_lt_one' _, tanh_sq_lt_one _⟩
  have dS : ∀ s, HasDerivAt S (aU h s ^ 3 * (6 / 25 * h * (1 + Real.tanh (h * s))
      * (24 * Real.tanh (h * s) ^ 2 - 404 * Real.tanh (h * s) - 445))) s := by
    intro s
    rw [hSeq]
    have hTs := hasDerivAt_tanh_mul h s
    have hp := (((hTs.const_add 1).mul ((hTs.const_mul 12).const_add 13)).const_mul (-(12 / 5)))
    have := ((hasDerivAt_aU h s).pow 3).mul hp
    convert this using 1
    · funext x; simp only [Pi.mul_apply, Pi.pow_apply]; ring
    · have e3 : (3 : ℕ) - 1 = 2 := rfl
      simp only [HU, Pi.pow_apply, Pi.mul_apply, Nat.cast_ofNat, e3]; ring
  have hSneg : ∀ s, S s < 0 := by
    intro s
    obtain ⟨h1, h2, _⟩ := hTb s
    rw [hSeq]
    have ha : 0 < aU h s ^ 3 := pow_pos (aU_pos h s) 3
    have : 0 < (1 + Real.tanh (h * s)) * (13 + 12 * Real.tanh (h * s)) :=
      mul_pos (by linarith) (by linarith)
    nlinarith
  have hSanti : Antitone S := by
    apply antitone_of_deriv_nonpos (fun s => (dS s).differentiableAt)
    intro s
    rw [(dS s).deriv]
    obtain ⟨h1, h2, h3⟩ := hTb s
    have ha : 0 < aU h s ^ 3 := pow_pos (aU_pos h s) 3
    have hq : 24 * Real.tanh (h * s) ^ 2 - 404 * Real.tanh (h * s) - 445 < 0 := by linarith
    have hpp : 0 < 6 / 25 * h * (1 + Real.tanh (h * s)) := by
      have : 0 < 1 + Real.tanh (h * s) := by linarith
      positivity
    exact (mul_neg_of_pos_of_neg ha (mul_neg_of_pos_of_neg hpp hq)).le
  have hconst : ∀ s, S s * deriv g s = S t0 * deriv g t0 := by
    intro s
    have hz : ∀ x, HasDerivAt (fun r => S r * deriv g r) 0 x := by
      intro x
      have := heq x
      simpa using this
    exact is_const_of_deriv_eq_zero (fun x => (hz x).differentiableAt) (fun x => (hz x).deriv) s t0
  have h1 := hconst t
  have h2 : S t ≤ S t0 := hSanti ht
  have h3 := hSneg t
  have h4 := hSneg t0
  have habs : |S t| * |deriv g t| = |S t0| * |deriv g t0| := by
    rw [← abs_mul, ← abs_mul, h1]
  rw [abs_of_neg h3, abs_of_neg h4] at habs
  have h5 : 0 ≤ |deriv g t| := abs_nonneg _
  have h6 : 0 ≤ |deriv g t0| := abs_nonneg _
  by_contra hcon
  push Not at hcon
  nlinarith [mul_lt_mul_of_pos_left hcon (neg_pos.2 h4), mul_le_mul_of_nonneg_right (neg_le_neg h2) h5]

theorem PVpos_U {h : ℝ} (hh : 0 < h) (κ s : ℝ) :
    aU h s ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) s
        * (κ * aU h s * QK (αU h) (βU h) 0 (aU h) (HU h) s)
      = κ * aU h s ^ 4 * (144 / 25 * (1 + Real.tanh (h * s)) ^ 2
          * (13 + 12 * Real.tanh (h * s)) * (51 - 26 * Real.tanh (h * s))) := by
  rw [FK_U hh, QK_U hh]; ring

theorem tensor_U {h : ℝ} (hh : 0 < h) {κ : ℝ} (hκ : 0 < κ) :
    (∀ t : ℝ, 0 < aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
      * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t)) ∧
    ∀ g : ℝ → ℝ, TensorEq (αU h) (βU h) 0 (aU h) (HU h) κ g →
      ∀ t0 t : ℝ, t0 ≤ t →
        g t ^ 2 + (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t * deriv g t) ^ 2
            / (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
              * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t))
          ≤ g t0 ^ 2 + (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0 * deriv g t0) ^ 2
            / (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0
              * (κ * aU h t0 * QK (αU h) (βU h) 0 (aU h) (HU h) t0)) := by
  have hTb : ∀ s, -1 < Real.tanh (h * s) ∧ Real.tanh (h * s) < 1 :=
    fun s => ⟨neg_one_lt_tanh' _, tanh_lt_one' _⟩
  have hpos : ∀ s : ℝ, 0 < aU h s ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) s
      * (κ * aU h s * QK (αU h) (βU h) 0 (aU h) (HU h) s) := by
    intro s
    rw [PVpos_U hh κ]
    obtain ⟨h1, h2⟩ := hTb s
    have ha : 0 < aU h s ^ 4 := pow_pos (aU_pos h s) 4
    have hp1 : 0 < 1 + Real.tanh (h * s) := by linarith
    have hp2 : 0 < 13 + 12 * Real.tanh (h * s) := by linarith
    have hp3 : 0 < 51 - 26 * Real.tanh (h * s) := by linarith
    positivity
  refine ⟨hpos, fun g hT t0 t ht => ?_⟩
  obtain ⟨hg, heq⟩ := hT
  set P : ℝ → ℝ := fun s => aU h s ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) s with hP
  set V : ℝ → ℝ := fun s => κ * aU h s * QK (αU h) (βU h) 0 (aU h) (HU h) s with hV
  set D' : ℝ → ℝ := fun s => κ * (aU h s ^ 4 * (288 / 125 * h * (1 + Real.tanh (h * s)) ^ 2
    * (1248 * Real.tanh (h * s) ^ 3 - 3531 * Real.tanh (h * s) ^ 2 + 1843 * Real.tanh (h * s)
      + 7315))) with hD'
  have hD : ∀ s, HasDerivAt (fun r => P r * V r) (D' s) s := by
    intro s
    have e : (fun r => P r * V r) = fun r => κ * (aU h r ^ 4
        * (144 / 25 * ((1 + Real.tanh (h * r)) ^ 2
          * ((13 + 12 * Real.tanh (h * r)) * (51 - 26 * Real.tanh (h * r)))))) := by
      funext r
      have := PVpos_U hh κ r
      simp only [hP, hV]
      rw [this]; ring
    rw [e]
    have hTs := hasDerivAt_tanh_mul h s
    have hp := ((((hTs.const_add 1).pow 2).mul (((hTs.const_mul 12).const_add 13).mul
      ((hTs.const_mul 26).const_sub 51))).const_mul (144 / 25))
    have := (((hasDerivAt_aU h s).pow 4).mul hp).const_mul κ
    convert this using 1
    have e4 : (4 : ℕ) - 1 = 3 := rfl
    have e2 : (2 : ℕ) - 1 = 1 := rfl
    simp only [hD', HU, Pi.pow_apply, Pi.mul_apply, Nat.cast_ofNat, e4, e2, pow_one]; ring
  have hmono : ∀ s, 0 ≤ D' s := by
    intro s
    obtain ⟨h1, h2⟩ := hTb s
    have ha : 0 < aU h s ^ 4 := pow_pos (aU_pos h s) 4
    have hp1 : 0 < 1 + Real.tanh (h * s) := by linarith
    have hq : 0 < 1248 * Real.tanh (h * s) ^ 2 - 4779 * Real.tanh (h * s) + 6622 := by
      nlinarith [sq_nonneg (Real.tanh (h * s) - 2)]
    have hc : 0 < 1248 * Real.tanh (h * s) ^ 3 - 3531 * Real.tanh (h * s) ^ 2
        + 1843 * Real.tanh (h * s) + 7315 := by
      nlinarith [mul_pos hp1 hq]
    simp only [hD']
    positivity
  have hanti := energy_antitone P V D' g hg heq hD hpos hmono
  exact hanti ht

/-- **An ANEC-violating flat FRW member of the anomaly model whose tensor sector (local model) has
no growing mode at all.** For every `h > 0`, with `a = e^{ht/2} cosh(ht)^{3/5}`, `α = 6/h²`,
`β = 38/h²`:
(a) `a > 0`, `ȧ = H a`; `F = -(12/5)(1+T)(13+12T) < 0` and `Q = -(12/5)(1+T)(51-26T) < 0`
(`T = tanh(ht)`); the classical source `Ein - T^Q` has `ρ + p = (36/125)h²(1-T²)(84T²+115T+115) > 0`
(null energy condition, strictly); `Ḣ > 0` (so `R_kk < 0` at every point);
(b) the spacetime is null complete at both ends;
(c) the homogeneous shear of every solution never grows: `|ġ(t)| ≤ |ġ(t₀)|` for all `t₀ ≤ t`;
(d) for every wave number `κ = k² > 0` the positive-definite energy
`g² + (a³Fġ)²/(κ a⁴ F Q)` of every tensor mode is non-increasing in time. -/
theorem anom_stability_uniform :
    ∀ h : ℝ, 0 < h →
      -- (a) background
      (∀ t : ℝ, 0 < aU h t ∧ HasDerivAt (aU h) (HU h t * aU h t) t ∧
        FK (αU h) (βU h) 0 (aU h) (HU h) t
          = -(12 / 5) * (1 + Real.tanh (h * t)) * (13 + 12 * Real.tanh (h * t)) ∧
        FK (αU h) (βU h) 0 (aU h) (HU h) t < 0 ∧
        QK (αU h) (βU h) 0 (aU h) (HU h) t
          = -(12 / 5) * (1 + Real.tanh (h * t)) * (51 - 26 * Real.tanh (h * t)) ∧
        QK (αU h) (βU h) 0 (aU h) (HU h) t < 0 ∧
        NK (αU h) (βU h) 0 (aU h) (HU h) t
          = 36 / 125 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
            * (84 * Real.tanh (h * t) ^ 2 + 115 * Real.tanh (h * t) + 115) ∧
        0 < NK (αU h) (βU h) 0 (aU h) (HU h) t ∧ 0 < deriv (HU h) t) ∧
      -- (b) null completeness
      NullComplete (aU h) ∧
      -- (c) the homogeneous shear never grows
      (∀ g : ℝ → ℝ, TensorEq (αU h) (βU h) 0 (aU h) (HU h) 0 g →
        ∀ t0 t : ℝ, t0 ≤ t → |deriv g t| ≤ |deriv g t0|) ∧
      -- (d) tensor modes of every wave number: positive-definite, non-increasing energy
      (∀ κ : ℝ, 0 < κ →
        (∀ t : ℝ, 0 < aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
          * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t)) ∧
        ∀ g : ℝ → ℝ, TensorEq (αU h) (βU h) 0 (aU h) (HU h) κ g →
          ∀ t0 t : ℝ, t0 ≤ t →
            g t ^ 2 + (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t * deriv g t) ^ 2
                / (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
                  * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t))
              ≤ g t0 ^ 2 + (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0 * deriv g t0) ^ 2
                / (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0
                  * (κ * aU h t0 * QK (αU h) (βU h) 0 (aU h) (HU h) t0))) := by
  intro h hh
  refine ⟨fun t => ?_, ⟨not_integrableOn_aU h Real.volume_Ioi, not_integrableOn_aU h Real.volume_Iio⟩,
    fun g hT t0 t ht => shear_U hh g hT t0 t ht, fun κ hκ => tensor_U hh hκ⟩
  have h1 := neg_one_lt_tanh' (h * t)
  have h2 := tanh_lt_one' (h * t)
  have h3 := tanh_sq_lt_one (h * t)
  have hp1 : 0 < 1 + Real.tanh (h * t) := by linarith
  have hF : FK (αU h) (βU h) 0 (aU h) (HU h) t < 0 := by
    rw [FK_U hh]
    have : 0 < (1 + Real.tanh (h * t)) * (13 + 12 * Real.tanh (h * t)) :=
      mul_pos hp1 (by linarith)
    linarith
  have hQ : QK (αU h) (βU h) 0 (aU h) (HU h) t < 0 := by
    rw [QK_U hh]
    have : 0 < (1 + Real.tanh (h * t)) * (51 - 26 * Real.tanh (h * t)) :=
      mul_pos hp1 (by linarith)
    linarith
  have hN : 0 < NK (αU h) (βU h) 0 (aU h) (HU h) t := by
    rw [NK_U hh]
    have hq : 0 < 84 * Real.tanh (h * t) ^ 2 + 115 * Real.tanh (h * t) + 115 := by
      nlinarith [sq_nonneg (Real.tanh (h * t))]
    have h4 : 0 < 1 - Real.tanh (h * t) ^ 2 := by linarith
    have h5 : 0 < h ^ 2 := by positivity
    positivity
  refine ⟨aU_pos h t, hasDerivAt_aU h t, FK_U hh t, hF, QK_U hh t, hQ, NK_U hh t, hN, ?_⟩
  rw [deriv_HU]
  have h4 : 0 < 1 - Real.tanh (h * t) ^ 2 := by linarith
  have h5 : 0 < h ^ 2 := by positivity
  positivity

end AnomStabilityUniform
