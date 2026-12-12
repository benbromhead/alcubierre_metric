import Mathlib

open Real MeasureTheory Filter Topology

noncomputable section
namespace WghKernel

/-! ### RefD's globally hyperbolic small-curvature witness `W_GH` (audit-D.md §3.7)
Minkowski space in null coordinates `p = (s, u, x, y)` (`p 0 = s`, `p 1 = u`, `p 2 = x`,
`p 3 = y`), `η = −2 ds du + dx² + dy²`. The witness is `g = e^{2w} η`, `w = G_γ(F)`,
`G_γ(F) = F + γF²`, `F = ε f(s) eˣ`, `f(s) = exp(−s²/(2ℓ²))`, anomaly coefficients `α = −1`, `β`.
By exact computer algebra (NOT Lean; RefD script f, re-run RefB3 #502, brackets GH2/RefD #574):
for every `η`-null `n`, `(Ein − T^Q[−1, β])(n,n) = ξ² P + (ln f)'' n_s² Q`, `ξ = n_s f'/f + n_x`,
`P = 2F e^{−2G} Pbr`, `Q = −2F e^{−2G} Qbr`, with the brackets below (verbatim from the locked
`anec-m2-gh-3`; jets `g₀ = G(F), …, g₄ = G''''(F)`). -/

/-- The bracket `Pbr` (with `g₀ = G(F)`, …, `g₄ = G''''(F)`). -/
def Pbr (β F g0 g1 g2 g3 g4 : ℝ) : ℝ :=
  2*β*F^3*g1^4 - 2*β*F^3*g1^2*g2 - 2*β*F^2*g1^3 + 6*F^3*g1^4 - 6*F^3*g1^2*g2 - 4*F^3*g1*g3
    + 2*F^3*g2^2 + F^3*g4 - 6*F^2*g1^3 - 8*F^2*g1*g2 + 6*F^2*g3 + F*g1^2*Real.exp (2*g0)
    - 2*F*g1^2 - F*g2*Real.exp (2*g0) + 7*F*g2 - g1*Real.exp (2*g0) + g1

/-- The bracket `Qbr`. -/
def Qbr (β F g0 g1 g2 g3 : ℝ) : ℝ :=
  2*β*F^2*g1*g2 + 2*β*F*g1^2 - 2*F^2*g1*g2 - F^2*g3 - 2*F*g1^2 - 3*F*g2
    + g1*Real.exp (2*g0) - g1

/-- The profile `G_γ(F) = F + γ F²`. -/
def Gg (γ F : ℝ) : ℝ := F + γ * F ^ 2

/-- `P(F) = 2F e^{−2G} Pbr` for `G = G_γ` (`G' = 1 + 2γF`, `G'' = 2γ`, `G''' = G'''' = 0`). -/
def Pc (β γ F : ℝ) : ℝ :=
  2 * F * Real.exp (-2 * Gg γ F) * Pbr β F (Gg γ F) (1 + 2 * γ * F) (2 * γ) 0 0

/-- `Q(F) = −2F e^{−2G} Qbr` for `G = G_γ`. -/
def Qc (β γ F : ℝ) : ℝ :=
  -(2 * F * Real.exp (-2 * Gg γ F) * Qbr β F (Gg γ F) (1 + 2 * γ * F) (2 * γ) 0)

/-- Chronological relation of Minkowski space: `q − p` is future timelike
(`Δs > 0`, `Δu > 0`, `Δx² + Δy² < 2 Δs Δu`), i.e. `q ∈ I⁺(p)`. -/
def Chr (p q : Fin 4 → ℝ) : Prop :=
  0 < q 0 - p 0 ∧ 0 < q 1 - p 1 ∧
    (q 2 - p 2) ^ 2 + (q 3 - p 3) ^ 2 < 2 * (q 0 - p 0) * (q 1 - p 1)

/-- Causal relation of Minkowski space: `q − p` is future causal or zero, i.e. `q ∈ J⁺(p)`. -/
def Cau (p q : Fin 4 → ℝ) : Prop :=
  0 ≤ q 0 - p 0 ∧ 0 ≤ q 1 - p 1 ∧
    (q 2 - p 2) ^ 2 + (q 3 - p 3) ^ 2 ≤ 2 * (q 0 - p 0) * (q 1 - p 1)

/-- `e(σ) = d₀/(1 + σ²)`; `e(σ)(∂_s + ∂_u) = d(σ) ∂_t` with `d(σ) = √2 d₀/(1 + σ²)`. -/
def eD (d0 σ : ℝ) : ℝ := d0 / (1 + σ ^ 2)

/-- The point `(s, 0, 0, 0)` of the null line `Γ₀ = {u = x = y = 0}`. -/
def axisPt (s : ℝ) : Fin 4 → ℝ := ![s, 0, 0, 0]

/-- RefD's pinched neighbourhood `U_d = I⁺({Γ₀(σ) − d(σ)∂_t}) ∩ I⁻({Γ₀(σ) + d(σ)∂_t})`. -/
def Ud (d0 : ℝ) : Set (Fin 4 → ℝ) :=
  {p | (∃ σ : ℝ, Chr ![σ - eD d0 σ, -eD d0 σ, 0, 0] p) ∧
    ∃ σ : ℝ, Chr p ![σ + eD d0 σ, eD d0 σ, 0, 0]}

/-- `F/ε = f(s) eˣ` for the Gaussian profile `f(s) = exp(−s²/(2ℓ²))`. -/
def Fhat (ℓ : ℝ) (p : Fin 4 → ℝ) : ℝ :=
  Real.exp (-(p 0) ^ 2 / (2 * ℓ ^ 2)) * Real.exp (p 2)

/-- `w = G_γ(F)` on the axis `Γ₀` (`x = 0`), as a function of `s`. -/
def wAx (γ ε ℓ s : ℝ) : ℝ := Gg γ (ε * Real.exp (-s ^ 2 / (2 * ℓ ^ 2)))

/-- `ψ = e^{−w}` on the axis. -/
def psiAx (γ ε ℓ s : ℝ) : ℝ := Real.exp (-wAx γ ε ℓ s)

/-- Affine parameter of `Γ₀` for `e^{2w} η`: `λ(s) = ∫₀ˢ e^{2w}`. -/
def lamAx (γ ε ℓ s : ℝ) : ℝ := ∫ σ in (0 : ℝ)..s, Real.exp (2 * wAx γ ε ℓ σ)

/-- The `ħ`-family (RO4 §3): `α = ε α̂`, `a = |α̂|`, length `λ = √(ε a)`,
`F_ε = δ(ε) f(s/λ) e^{x/λ}` with the flat amplitude `δ(ε) = expNegInvGlue ε = e^{−1/ε}`. -/
def Feps (a ℓ ε : ℝ) (p : Fin 4 → ℝ) : ℝ :=
  expNegInvGlue ε * Real.exp (-(p 0) ^ 2 / (2 * ℓ ^ 2 * (ε * a))) *
    Real.exp (p 2 / Real.sqrt (ε * a))

/-- The null quadratic form of RO4 §2 (family F on the half-line `u = u₁`), in the null
components `n^u = nu ≥ 0`, `n^v = nv ≥ 0`: `(q″u²/2) nv² + q nu² + 2 (q′u + κ) nu nv`. -/
def Hq (q0 q1 q2 u κ nu nv : ℝ) : ℝ :=
  q2 * u ^ 2 / 2 * nv ^ 2 + q0 * nu ^ 2 + 2 * (q1 * u + κ) * nu * nv


/-! ### Proofs: sign kernel (clauses 1, 2) -/

lemma slope_lim (c1 γ : ℝ) (A2 B f : ℝ → ℝ) (hA : Continuous A2) (hB : Continuous B)
    (hf : ∀ F, f F = F * c1 + F ^ 2 * A2 F
      + B F * (Real.exp (2 * F + 2 * γ * F ^ 2) - 1 - (2 * F + 2 * γ * F ^ 2))) :
    Tendsto (fun F => f F / F) (𝓝[>] 0) (𝓝 c1) := by
  set r : ℝ → ℝ := fun F =>
    (Real.exp (2 * F + 2 * γ * F ^ 2) - 1 - (2 * F + 2 * γ * F ^ 2)) / F with hr
  have hy : Continuous (fun F : ℝ => 2 * F + 2 * γ * F ^ 2) := by fun_prop
  have hr0 : Tendsto r (𝓝[>] 0) (𝓝 0) := by
    have hev : ∀ᶠ F in 𝓝[>] (0 : ℝ), |2 * F + 2 * γ * F ^ 2| ≤ 1 := by
      have : Tendsto (fun F : ℝ => 2 * F + 2 * γ * F ^ 2) (𝓝 0) (𝓝 0) := by
        have := hy.tendsto 0; simpa using this
      have h2 := this.eventually (Metric.closedBall_mem_nhds (0 : ℝ) one_pos)
      have h3 : ∀ᶠ F in 𝓝[>] (0 : ℝ), 2 * F + 2 * γ * F ^ 2 ∈ Metric.closedBall (0 : ℝ) 1 :=
        nhdsWithin_le_nhds h2
      filter_upwards [h3] with F hF
      simpa [Metric.mem_closedBall, Real.dist_eq] using hF
    have hg : Tendsto (fun F : ℝ => |F| * (2 + 2 * γ * F) ^ 2) (𝓝[>] 0) (𝓝 0) := by
      have hc : Continuous (fun F : ℝ => |F| * (2 + 2 * γ * F) ^ 2) := by fun_prop
      have := hc.tendsto 0
      simp only [abs_zero, zero_mul] at this
      exact this.mono_left nhdsWithin_le_nhds
    apply squeeze_zero_norm' _ hg
    filter_upwards [hev, self_mem_nhdsWithin] with F hF hF0
    have hF0' : (0 : ℝ) < F := hF0
    have hb := Real.abs_exp_sub_one_sub_id_le hF
    rw [Real.norm_eq_abs, hr]
    simp only
    rw [abs_div, div_le_iff₀ (abs_pos.mpr hF0'.ne')]
    calc |Real.exp (2 * F + 2 * γ * F ^ 2) - 1 - (2 * F + 2 * γ * F ^ 2)|
        ≤ (2 * F + 2 * γ * F ^ 2) ^ 2 := hb
      _ = |F| * (2 + 2 * γ * F) ^ 2 * |F| := by
        rw [abs_of_pos hF0']; ring
  have hmain : Tendsto (fun F => c1 + F * A2 F + B F * r F) (𝓝[>] 0) (𝓝 c1) := by
    have h1 : Tendsto (fun F : ℝ => c1 + F * A2 F) (𝓝[>] 0) (𝓝 c1) := by
      have hc : Continuous (fun F : ℝ => c1 + F * A2 F) := by fun_prop
      have := hc.tendsto 0
      simp only [zero_mul, add_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    have h2 : Tendsto (fun F => B F * r F) (𝓝[>] 0) (𝓝 0) := by
      have hB0 : Tendsto B (𝓝[>] 0) (𝓝 (B 0)) := (hB.tendsto 0).mono_left nhdsWithin_le_nhds
      simpa using hB0.mul hr0
    simpa using h1.add h2
  apply hmain.congr'
  filter_upwards [self_mem_nhdsWithin] with F hF0
  have hF : (F : ℝ) ≠ 0 := ne_of_gt hF0
  rw [hf F, hr]
  field_simp

lemma pos_of_slope (f : ℝ → ℝ) (c : ℝ) (h : Tendsto (fun F => f F / F) (𝓝[>] 0) (𝓝 c))
    (hc : 0 < c) : ∃ F0 : ℝ, 0 < F0 ∧ ∀ F, 0 < F → F ≤ F0 → 0 < f F := by
  have hev : ∀ᶠ F in 𝓝[>] (0 : ℝ), 0 < f F / F := h.eventually (lt_mem_nhds hc)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hev
  obtain ⟨δ, hδ, hδP⟩ := hev
  refine ⟨δ / 2, by linarith, fun F hF hFle => ?_⟩
  have hd : dist F 0 < δ := by rw [Real.dist_eq, sub_zero, abs_of_pos hF]; linarith
  have := hδP hd hF
  exact (div_pos_iff_of_pos_right hF).mp this

lemma neg_of_slope (f : ℝ → ℝ) (c : ℝ) (h : Tendsto (fun F => f F / F) (𝓝[>] 0) (𝓝 c))
    (hc : c < 0) (F0 : ℝ) (hF0 : 0 < F0) : ∃ F, 0 < F ∧ F ≤ F0 ∧ f F < 0 := by
  have hev : ∀ᶠ F in 𝓝[>] (0 : ℝ), f F / F < 0 := h.eventually (gt_mem_nhds hc)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hev
  obtain ⟨δ, hδ, hδP⟩ := hev
  set F := min F0 (δ / 2) with hFdef
  have hF : 0 < F := lt_min hF0 (by linarith)
  have hd : dist F 0 < δ := by
    rw [Real.dist_eq, sub_zero, abs_of_pos hF]
    have := min_le_right F0 (δ / 2); linarith
  refine ⟨F, hF, min_le_left _ _, ?_⟩
  have := hδP hd hF
  exact (div_neg_iff.mp this).elim (fun h => absurd h.2 (not_lt.mpr hF.le)) (fun h => h.1)

/-- `Pbr` along `G_γ` as a function of `F`. -/
def pbF (β γ F : ℝ) : ℝ := Pbr β F (Gg γ F) (1 + 2 * γ * F) (2 * γ) 0 0
/-- `Qbr` along `G_γ` as a function of `F`. -/
def qbF (β γ F : ℝ) : ℝ := Qbr β F (Gg γ F) (1 + 2 * γ * F) (2 * γ) 0

lemma pb_slope (β γ : ℝ) : Tendsto (fun F => pbF β γ F / F) (𝓝[>] 0) (𝓝 (3 * (4 * γ - 1))) := by
  apply slope_lim (3 * (4 * γ - 1)) γ
    (fun F => 32*F^5*β*γ^4 + 96*F^5*γ^4 + 64*F^4*β*γ^3 + 192*F^4*γ^3 - 32*F^3*β*γ^3
      + 48*F^3*β*γ^2 - 88*F^3*γ^3 + 144*F^3*γ^2 - 40*F^2*β*γ^2 + 16*F^2*β*γ - 104*F^2*γ^2
      + 48*F^2*γ - 16*F*β*γ + 2*F*β - 36*F*γ^2 - 38*F*γ + 6*F - 2*β - 30*γ - 4)
    (fun F => 4*F^3*γ^2 + 4*F^2*γ - 4*F*γ + F - 1) _ (by fun_prop) (by fun_prop)
  intro F
  simp only [pbF, Pbr, Gg]
  have : 2 * (F + γ * F ^ 2) = 2 * F + 2 * γ * F ^ 2 := by ring
  rw [this]
  ring

lemma qb_slope (β γ : ℝ) : Tendsto (fun F => qbF β γ F / F) (𝓝[>] 0) (𝓝 (2 * (β - 3 * γ))) := by
  apply slope_lim (2 * (β - 3 * γ)) γ (fun F => 16*F*β*γ^2 - 12*F*γ^2 + 12*β*γ - 6*γ)
    (fun F => 2*F*γ + 1) _ (by fun_prop) (by fun_prop)
  intro F
  simp only [qbF, Qbr, Gg]
  have : 2 * (F + γ * F ^ 2) = 2 * F + 2 * γ * F ^ 2 := by ring
  rw [this]
  ring

lemma Pc_eq (β γ F : ℝ) : Pc β γ F = 2 * F * Real.exp (-2 * Gg γ F) * pbF β γ F := rfl
lemma Qc_eq (β γ F : ℝ) : Qc β γ F = -(2 * F * Real.exp (-2 * Gg γ F) * qbF β γ F) := rfl

theorem clause1 : ∀ β γ : ℝ, 1 / 4 < γ → γ < β / 3 → ∃ F0 : ℝ, 0 < F0 ∧ ∀ F : ℝ, 0 < F → F ≤ F0 →
      0 ≤ Pc β γ F ∧ Qc β γ F ≤ 0 ∧
      ∀ ξ ns L : ℝ, L ≤ 0 → 0 ≤ ξ ^ 2 * Pc β γ F + L * ns ^ 2 * Qc β γ F := by
  intro β γ hγ1 hγ2
  obtain ⟨F1, hF1, hP⟩ := pos_of_slope _ _ (pb_slope β γ) (by linarith)
  obtain ⟨F2, hF2, hQ⟩ := pos_of_slope _ _ (qb_slope β γ) (by linarith)
  refine ⟨min F1 F2, lt_min hF1 hF2, fun F hF hFle => ?_⟩
  have hp := hP F hF (le_trans hFle (min_le_left _ _))
  have hq := hQ F hF (le_trans hFle (min_le_right _ _))
  have hk : 0 < 2 * F * Real.exp (-2 * Gg γ F) := by positivity
  have hPc : 0 ≤ Pc β γ F := by rw [Pc_eq]; positivity
  have hQc : Qc β γ F ≤ 0 := by rw [Qc_eq]; have := mul_pos hk hq; linarith
  refine ⟨hPc, hQc, fun ξ ns L hL => ?_⟩
  have h1 : 0 ≤ ξ ^ 2 * Pc β γ F := mul_nonneg (sq_nonneg ξ) hPc
  have h2 : 0 ≤ L * ns ^ 2 * Qc β γ F := by
    have : 0 ≤ (-L) * ns ^ 2 * (-Qc β γ F) :=
      mul_nonneg (mul_nonneg (by linarith) (sq_nonneg ns)) (by linarith)
    linarith [show (-L) * ns ^ 2 * (-Qc β γ F) = L * ns ^ 2 * Qc β γ F by ring]
  linarith

theorem clause2 : ∀ β γ F0 : ℝ, 0 < F0 → (∀ F : ℝ, 0 < F → F ≤ F0 → 0 ≤ Pc β γ F ∧ Qc β γ F ≤ 0) →
      1 / 4 ≤ γ ∧ γ ≤ β / 3 ∧ 3 / 4 ≤ β := by
  intro β γ F0 hF0 h
  have hγ1 : 1 / 4 ≤ γ := by
    by_contra hc
    obtain ⟨F, hF, hFle, hneg⟩ := neg_of_slope _ _ (pb_slope β γ) (by linarith) F0 hF0
    have hk : 0 < 2 * F * Real.exp (-2 * Gg γ F) := by positivity
    have := (h F hF hFle).1
    rw [Pc_eq] at this
    have := mul_neg_of_pos_of_neg hk hneg
    linarith
  have hγ2 : γ ≤ β / 3 := by
    by_contra hc
    obtain ⟨F, hF, hFle, hneg⟩ := neg_of_slope _ _ (qb_slope β γ) (by linarith) F0 hF0
    have hk : 0 < 2 * F * Real.exp (-2 * Gg γ F) := by positivity
    have := (h F hF hFle).2
    rw [Qc_eq] at this
    have := mul_neg_of_pos_of_neg hk hneg
    linarith
  exact ⟨hγ1, hγ2, by linarith⟩

/-! ### Proofs: the domain `U_d` (clauses 3, 4) -/

lemma cone_add (A1 B1 X1 Y1 A2 B2 X2 Y2 : ℝ) (h1 : 0 < A1) (h2 : 0 < B1)
    (h3 : X1 ^ 2 + Y1 ^ 2 < 2 * A1 * B1) (h4 : 0 ≤ A2) (h5 : 0 ≤ B2)
    (h6 : X2 ^ 2 + Y2 ^ 2 ≤ 2 * A2 * B2) :
    (X1 + X2) ^ 2 + (Y1 + Y2) ^ 2 < 2 * (A1 + A2) * (B1 + B2) := by
  have hT : 0 ≤ A1 * B2 + A2 * B1 := by positivity
  have hcs : (X1 * X2 + Y1 * Y2) ^ 2 ≤ (X1 ^ 2 + Y1 ^ 2) * (X2 ^ 2 + Y2 ^ 2) := by
    nlinarith [sq_nonneg (X1 * Y2 - X2 * Y1)]
  have hp : (X1 ^ 2 + Y1 ^ 2) * (X2 ^ 2 + Y2 ^ 2) ≤ (2 * A1 * B1) * (2 * A2 * B2) :=
    mul_le_mul h3.le h6 (by positivity) (by positivity)
  have hamgm : (2 * A1 * B1) * (2 * A2 * B2) ≤ (A1 * B2 + A2 * B1) ^ 2 := by
    nlinarith [sq_nonneg (A1 * B2 - A2 * B1)]
  have hS : X1 * X2 + Y1 * Y2 ≤ A1 * B2 + A2 * B1 := by
    nlinarith
  nlinarith

lemma chr_cau {a b c : Fin 4 → ℝ} (h1 : Chr a b) (h2 : Cau b c) : Chr a c := by
  obtain ⟨h1a, h1b, h1c⟩ := h1
  obtain ⟨h2a, h2b, h2c⟩ := h2
  have := cone_add _ _ _ _ _ _ _ _ h1a h1b h1c h2a h2b h2c
  refine ⟨by linarith, by linarith, ?_⟩
  have e1 : (c 2 - a 2) ^ 2 + (c 3 - a 3) ^ 2
      = (b 2 - a 2 + (c 2 - b 2)) ^ 2 + (b 3 - a 3 + (c 3 - b 3)) ^ 2 := by ring
  have e2 : 2 * (c 0 - a 0) * (c 1 - a 1)
      = 2 * (b 0 - a 0 + (c 0 - b 0)) * (b 1 - a 1 + (c 1 - b 1)) := by ring
  rw [e1, e2]; exact this

lemma cau_chr {a b c : Fin 4 → ℝ} (h1 : Cau a b) (h2 : Chr b c) : Chr a c := by
  obtain ⟨h1a, h1b, h1c⟩ := h1
  obtain ⟨h2a, h2b, h2c⟩ := h2
  have := cone_add _ _ _ _ _ _ _ _ h2a h2b h2c h1a h1b h1c
  refine ⟨by linarith, by linarith, ?_⟩
  have e1 : (c 2 - a 2) ^ 2 + (c 3 - a 3) ^ 2
      = (c 2 - b 2 + (b 2 - a 2)) ^ 2 + (c 3 - b 3 + (b 3 - a 3)) ^ 2 := by ring
  have e2 : 2 * (c 0 - a 0) * (c 1 - a 1)
      = 2 * (c 0 - b 0 + (b 0 - a 0)) * (c 1 - b 1 + (b 1 - a 1)) := by ring
  rw [e1, e2]; exact this

lemma isOpen_chr_right (r : Fin 4 → ℝ) : IsOpen {p : Fin 4 → ℝ | Chr r p} := by
  show IsOpen ({p : Fin 4 → ℝ | 0 < p 0 - r 0} ∩ ({p | 0 < p 1 - r 1} ∩
    {p | (p 2 - r 2) ^ 2 + (p 3 - r 3) ^ 2 < 2 * (p 0 - r 0) * (p 1 - r 1)}))
  refine IsOpen.inter ?_ (IsOpen.inter ?_ ?_) <;> exact isOpen_lt (by fun_prop) (by fun_prop)

lemma isOpen_chr_left (r : Fin 4 → ℝ) : IsOpen {p : Fin 4 → ℝ | Chr p r} := by
  show IsOpen ({p : Fin 4 → ℝ | 0 < r 0 - p 0} ∩ ({p | 0 < r 1 - p 1} ∩
    {p | (r 2 - p 2) ^ 2 + (r 3 - p 3) ^ 2 < 2 * (r 0 - p 0) * (r 1 - p 1)}))
  refine IsOpen.inter ?_ (IsOpen.inter ?_ ?_) <;> exact isOpen_lt (by fun_prop) (by fun_prop)

lemma eD_pos {d0 : ℝ} (hd : 0 < d0) (σ : ℝ) : 0 < eD d0 σ := by unfold eD; positivity

lemma eD_le {d0 : ℝ} (hd : 0 < d0) (σ : ℝ) : eD d0 σ ≤ d0 := by
  unfold eD; rw [div_le_iff₀ (by positivity)]; nlinarith [sq_nonneg σ]

lemma eD_mul (d0 σ : ℝ) : eD d0 σ * (1 + σ ^ 2) = d0 := by
  unfold eD; field_simp

lemma Ud_open {d0 : ℝ} : IsOpen (Ud d0) := by
  have : Ud d0 = (⋃ σ : ℝ, {p | Chr ![σ - eD d0 σ, -eD d0 σ, 0, 0] p}) ∩
      (⋃ σ : ℝ, {p | Chr p ![σ + eD d0 σ, eD d0 σ, 0, 0]}) := by
    ext p; simp [Ud]
  rw [this]
  exact (isOpen_iUnion fun σ => isOpen_chr_right _).inter
    (isOpen_iUnion fun σ => isOpen_chr_left _)

lemma axis_mem {d0 : ℝ} (hd : 0 < d0) (s : ℝ) : axisPt s ∈ Ud d0 := by
  have he := eD_pos hd s
  refine ⟨⟨s, ?_⟩, ⟨s, ?_⟩⟩ <;>
  · simp only [Chr, axisPt, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
      Matrix.cons_val_two, Matrix.tail_cons, Matrix.cons_val_three]
    refine ⟨by linarith, by linarith, by nlinarith⟩

lemma Ud_convex {d0 : ℝ} (p q z : Fin 4 → ℝ) (hp : p ∈ Ud d0) (hq : q ∈ Ud d0)
    (h1 : Cau p z) (h2 : Cau z q) : z ∈ Ud d0 := by
  obtain ⟨⟨σ, hp1⟩, -⟩ := hp
  obtain ⟨-, ⟨τ, hq2⟩⟩ := hq
  exact ⟨⟨σ, chr_cau hp1 h1⟩, ⟨τ, cau_chr h2 hq2⟩⟩

lemma bound_real (d0 s u X σ τ : ℝ) (hd : 0 < d0)
    (h1a : 0 < s - (σ - eD d0 σ)) (h1b : 0 < u - -eD d0 σ)
    (h1c : X < 2 * (s - (σ - eD d0 σ)) * (u - -eD d0 σ))
    (h2a : 0 < τ + eD d0 τ - s) (h2b : 0 < eD d0 τ - u)
    (h2c : X < 2 * (τ + eD d0 τ - s) * (eD d0 τ - u)) :
    X < 2 * d0 * (Real.sqrt (1 + s ^ 2) + 2 * d0) := by
  have hr0 : 0 ≤ Real.sqrt (1 + s ^ 2) := Real.sqrt_nonneg _
  have hr2 : Real.sqrt (1 + s ^ 2) ^ 2 = 1 + s ^ 2 := Real.sq_sqrt (by positivity)
  have hsl : |s| < Real.sqrt (1 + s ^ 2) := by
    rw [Real.lt_sqrt (abs_nonneg s), sq_abs]; linarith
  generalize Real.sqrt (1 + s ^ 2) = r at hr0 hr2 hsl ⊢
  obtain ⟨hsl1, hsl2⟩ := abs_lt.mp hsl
  have hsr : 0 < s + r := by linarith
  have hrs : 0 < r - s := by linarith
  have hprod : (s + r) * (r - s) = 1 := by linear_combination hr2
  have he := eD_pos hd σ
  have he' := eD_pos hd τ
  have hel := eD_le hd σ
  have hel' := eD_le hd τ
  have hm := eD_mul d0 σ
  have hm' := eD_mul d0 τ
  generalize eD d0 σ = e at he hel hm h1a h1b h1c
  generalize eD d0 τ = e' at he' hel' hm' h2a h2b h2c
  have k1 : 2 * (s - σ) ≤ (s + r) * (1 + σ ^ 2) := by
    have hq : 0 ≤ (s + r) * ((s + r) * σ ^ 2 + 2 * σ + (r - s)) := by
      have : (s + r) * ((s + r) * σ ^ 2 + 2 * σ + (r - s)) = ((s + r) * σ + 1) ^ 2 := by
        linear_combination hprod
      rw [this]; positivity
    have : 0 ≤ (s + r) * σ ^ 2 + 2 * σ + (r - s) := by
      by_contra hc; push_neg at hc; nlinarith
    nlinarith
  have k2 : 2 * (τ - s) ≤ (r - s) * (1 + τ ^ 2) := by
    have hq : 0 ≤ (r - s) * ((r - s) * τ ^ 2 - 2 * τ + (s + r)) := by
      have : (r - s) * ((r - s) * τ ^ 2 - 2 * τ + (s + r)) = ((r - s) * τ - 1) ^ 2 := by
        linear_combination hprod
      rw [this]; positivity
    have : 0 ≤ (r - s) * τ ^ 2 - 2 * τ + (s + r) := by
      by_contra hc; push_neg at hc; nlinarith
    nlinarith
  have k1' : 2 * (s - σ) * e ≤ (s + r) * d0 := by
    calc 2 * (s - σ) * e ≤ ((s + r) * (1 + σ ^ 2)) * e := mul_le_mul_of_nonneg_right k1 he.le
      _ = (s + r) * (e * (1 + σ ^ 2)) := by ring
      _ = (s + r) * d0 := by rw [hm]
  have k2' : 2 * (τ - s) * e' ≤ (r - s) * d0 := by
    calc 2 * (τ - s) * e' ≤ ((r - s) * (1 + τ ^ 2)) * e' := mul_le_mul_of_nonneg_right k2 he'.le
      _ = (r - s) * (e' * (1 + τ ^ 2)) := by ring
      _ = (r - s) * d0 := by rw [hm']
  have hee : e * e ≤ d0 * d0 := mul_le_mul hel hel he.le hd.le
  have hee' : e' * e' ≤ d0 * d0 := mul_le_mul hel' hel' he'.le hd.le
  have hsd : s * d0 ≤ r * d0 := mul_le_mul_of_nonneg_right (by linarith) hd.le
  have hsd' : -s * d0 ≤ r * d0 := mul_le_mul_of_nonneg_right (by linarith) hd.le
  rcases le_total u 0 with hu | hu
  · have : 2 * (s - (σ - e)) * (u - -e) ≤ 2 * (s - (σ - e)) * e := by
      have := mul_le_mul_of_nonneg_left (show u - -e ≤ e by linarith) h1a.le; linarith
    nlinarith
  · have : 2 * (τ + e' - s) * (e' - u) ≤ 2 * (τ + e' - s) * e' := by
      have := mul_le_mul_of_nonneg_left (show e' - u ≤ e' by linarith) h2a.le; linarith
    nlinarith

lemma Ud_bound {d0 : ℝ} (hd : 0 < d0) (p : Fin 4 → ℝ) (hp : p ∈ Ud d0) :
    p 2 ^ 2 + p 3 ^ 2 < 2 * d0 * (Real.sqrt (1 + p 0 ^ 2) + 2 * d0) := by
  obtain ⟨⟨σ, h1⟩, ⟨τ, h2⟩⟩ := hp
  simp only [Chr, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    Matrix.cons_val_two, Matrix.tail_cons, Matrix.cons_val_three, sub_zero, zero_sub,
    neg_sq] at h1 h2
  obtain ⟨h1a, h1b, h1c⟩ := h1
  obtain ⟨h2a, h2b, h2c⟩ := h2
  exact bound_real d0 (p 0) (p 1) _ σ τ hd h1a h1b h1c h2a h2b h2c

lemma axis_achronal (s₁ s₂ : ℝ) : ¬ Chr (axisPt s₁) (axisPt s₂) := by
  simp [Chr, axisPt]

/-- `x ≤ d₀|s| + K` on `U_d`. -/
lemma Ud_x {d0 : ℝ} (hd : 0 < d0) (p : Fin 4 → ℝ) (hp : p ∈ Ud d0) :
    p 2 ≤ d0 * |p 0| + (d0 * (1 + 2 * d0) + 1 / 2) := by
  have hb := Ud_bound hd p hp
  have hr : Real.sqrt (1 + p 0 ^ 2) ≤ 1 + |p 0| := by
    rw [Real.sqrt_le_left (by positivity)]
    nlinarith [sq_abs (p 0), abs_nonneg (p 0)]
  nlinarith [sq_nonneg (p 2 - 1), sq_nonneg (p 3)]

/-- `−t²/(4ℓ²) + d₀ t ≤ d₀² ℓ²`. -/
lemma sq_complete (d0 ℓ t : ℝ) (hℓ : 0 < ℓ) : -t ^ 2 / (4 * ℓ ^ 2) + d0 * t ≤ d0 ^ 2 * ℓ ^ 2 := by
  have h4 : 0 < 4 * ℓ ^ 2 := by positivity
  have : t ^ 2 / (4 * ℓ ^ 2) ≥ d0 * t - d0 ^ 2 * ℓ ^ 2 := by
    rw [ge_iff_le, le_div_iff₀ h4]; nlinarith [sq_nonneg (t - 2 * ℓ ^ 2 * d0)]
  have e : -t ^ 2 / (4 * ℓ ^ 2) = -(t ^ 2 / (4 * ℓ ^ 2)) := by ring
  linarith

/-- `1 + t ≤ (1 + 4ℓ²) e^{t/(4ℓ²)}` for `t ≥ 0`. -/
lemma weight_le (ℓ t : ℝ) (hℓ : 0 < ℓ) (ht : 0 ≤ t) :
    1 + t ≤ (1 + 4 * ℓ ^ 2) * Real.exp (t / (4 * ℓ ^ 2)) := by
  have h4 : 0 < 4 * ℓ ^ 2 := by positivity
  have he := Real.add_one_le_exp (t / (4 * ℓ ^ 2))
  have hq : 0 ≤ t / (4 * ℓ ^ 2) := by positivity
  have : (1 + 4 * ℓ ^ 2) * (t / (4 * ℓ ^ 2) + 1) = 1 + 4 * ℓ ^ 2 + t / (4 * ℓ ^ 2) + t := by
    field_simp; ring
  nlinarith [mul_le_mul_of_nonneg_left he (show (0 : ℝ) ≤ 1 + 4 * ℓ ^ 2 by positivity)]

theorem clause4 : ∀ d0 ℓ : ℝ, 0 < d0 → 0 < ℓ → ∃ C : ℝ, ∀ p ∈ Ud d0,
    Fhat ℓ p * (1 + p 0 ^ 2) ≤ C := by
  intro d0 ℓ hd hℓ
  set K := d0 * (1 + 2 * d0) + 1 / 2 with hK
  refine ⟨(1 + 4 * ℓ ^ 2) * Real.exp (d0 ^ 2 * ℓ ^ 2 + K), fun p hp => ?_⟩
  have hx := Ud_x hd p hp
  rw [← hK] at hx
  have hw := weight_le ℓ (p 0 ^ 2) hℓ (sq_nonneg _)
  have hsq := sq_complete d0 ℓ |p 0| hℓ
  rw [sq_abs] at hsq
  have h2 : 0 < 2 * ℓ ^ 2 := by positivity
  have h4 : 0 < 4 * ℓ ^ 2 := by positivity
  have hexp : -(p 0) ^ 2 / (2 * ℓ ^ 2) + p 2 + p 0 ^ 2 / (4 * ℓ ^ 2) ≤ d0 ^ 2 * ℓ ^ 2 + K := by
    have e : -(p 0) ^ 2 / (2 * ℓ ^ 2) + p 0 ^ 2 / (4 * ℓ ^ 2) = -(p 0) ^ 2 / (4 * ℓ ^ 2) := by
      field_simp; ring
    have e2 : -(p 0) ^ 2 / (4 * ℓ ^ 2) = -(p 0 ^ 2) / (4 * ℓ ^ 2) := by ring
    linarith
  calc Fhat ℓ p * (1 + p 0 ^ 2)
      ≤ Fhat ℓ p * ((1 + 4 * ℓ ^ 2) * Real.exp (p 0 ^ 2 / (4 * ℓ ^ 2))) :=
        mul_le_mul_of_nonneg_left hw (by unfold Fhat; positivity)
    _ = (1 + 4 * ℓ ^ 2) *
          Real.exp (-(p 0) ^ 2 / (2 * ℓ ^ 2) + p 2 + p 0 ^ 2 / (4 * ℓ ^ 2)) := by
        unfold Fhat; rw [Real.exp_add, Real.exp_add]; ring
    _ ≤ (1 + 4 * ℓ ^ 2) * Real.exp (d0 ^ 2 * ℓ ^ 2 + K) :=
        mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hexp) (by positivity)

theorem clause3 : ∀ d0 : ℝ, 0 < d0 →
      IsOpen (Ud d0) ∧ (∀ s : ℝ, axisPt s ∈ Ud d0) ∧
      (∀ p q z : Fin 4 → ℝ, p ∈ Ud d0 → q ∈ Ud d0 → Cau p z → Cau z q → z ∈ Ud d0) ∧
      (∀ p ∈ Ud d0, p 2 ^ 2 + p 3 ^ 2 < 2 * d0 * (Real.sqrt (1 + p 0 ^ 2) + 2 * d0)) ∧
      (∀ s₁ s₂ : ℝ, ¬ Chr (axisPt s₁) (axisPt s₂)) :=
  fun d0 hd => ⟨Ud_open, axis_mem hd, Ud_convex, Ud_bound hd, axis_achronal⟩

/-! ### Proofs: the `ħ`-family (clauses 6, 7) and the ratio lemma (clause 8) -/

lemma glue_eq {ε : ℝ} (hε : 0 < ε) : expNegInvGlue ε = Real.exp (-(1 / ε)) := by
  simp [expNegInvGlue, not_le.mpr hε]

lemma exp_neg_half_le {ε : ℝ} (hε : 0 < ε) : Real.exp (-(1 / (2 * ε))) ≤ 2 * ε := by
  have h := Real.add_one_le_exp (1 / (2 * ε))
  have hp : (0 : ℝ) < 1 / (2 * ε) := by positivity
  rw [Real.exp_neg]
  have hE : 0 < Real.exp (1 / (2 * ε)) := Real.exp_pos _
  rw [inv_le_iff_one_le_mul₀ hE]
  have : 1 / (2 * ε) * (2 * ε) = 1 := by field_simp
  nlinarith

theorem clause6 : ∀ a d0 ℓ F0 : ℝ, 0 < a → 0 < d0 → 0 < ℓ → 0 < F0 → ∃ ε₁ : ℝ, 0 < ε₁ ∧
      ∀ ε : ℝ, 0 < ε → ε < ε₁ → ∀ p ∈ Ud d0,
        Feps a ℓ ε p * (1 + p 0 ^ 2 / (ε * a)) ≤ F0 := by
  intro a d0 ℓ F0 ha hd hℓ hF0
  set K := d0 * (1 + 2 * d0) + 1 / 2 with hK
  have hK0 : 0 < K := by positivity
  set M := (1 + 4 * ℓ ^ 2) * Real.exp (d0 ^ 2 * ℓ ^ 2) with hM
  have hM0 : 0 < M := by positivity
  refine ⟨min (a / (4 * K ^ 2)) (F0 / (2 * M)), lt_min (by positivity) (by positivity), ?_⟩
  intro ε hε hε1 p hp
  have hε1a : ε < a / (4 * K ^ 2) := lt_of_lt_of_le hε1 (min_le_left _ _)
  have hε1b : ε < F0 / (2 * M) := lt_of_lt_of_le hε1 (min_le_right _ _)
  have hea : 0 < ε * a := mul_pos hε ha
  set lam := Real.sqrt (ε * a) with hlam
  have hl0 : 0 < lam := Real.sqrt_pos.mpr hea
  have hl2 : lam ^ 2 = ε * a := Real.sq_sqrt hea.le
  have hx := Ud_x hd p hp
  rw [← hK] at hx
  have hKl : 2 * K * ε ≤ lam := by
    have h4 : 4 * K ^ 2 * ε < a := by
      rw [lt_div_iff₀ (by positivity)] at hε1a; linarith
    have hsq : (2 * K * ε) ^ 2 ≤ lam ^ 2 := by rw [hl2]; nlinarith
    by_contra hc; push_neg at hc; nlinarith
  have hKl' : K / lam ≤ 1 / (2 * ε) := by
    rw [div_le_div_iff₀ hl0 (by positivity)]; nlinarith
  set t := |p 0| / lam with ht
  have ht2 : t ^ 2 = p 0 ^ 2 / (ε * a) := by rw [ht, div_pow, sq_abs, hl2]
  have hsq := sq_complete d0 ℓ t hℓ
  have hp2 : p 2 / lam ≤ d0 * t + K / lam := by
    have : d0 * t + K / lam = (d0 * |p 0| + K) / lam := by rw [ht]; field_simp
    rw [this]
    exact div_le_div_of_nonneg_right hx hl0.le
  have hw := weight_le ℓ (p 0 ^ 2 / (ε * a)) hℓ (by positivity)
  have hglue := glue_eq hε
  have hexp : -(1 / ε) + -(p 0) ^ 2 / (2 * ℓ ^ 2 * (ε * a)) + p 2 / lam
      + p 0 ^ 2 / (ε * a) / (4 * ℓ ^ 2) ≤ -(1 / (2 * ε)) + d0 ^ 2 * ℓ ^ 2 := by
    have e1 : -(p 0) ^ 2 / (2 * ℓ ^ 2 * (ε * a)) + p 0 ^ 2 / (ε * a) / (4 * ℓ ^ 2)
        = -t ^ 2 / (4 * ℓ ^ 2) := by
      rw [ht2]; field_simp; ring
    have e2 : 1 / ε = 1 / (2 * ε) + 1 / (2 * ε) := by field_simp; ring
    linarith
  have hsmall := exp_neg_half_le hε
  have hFn : 0 ≤ Feps a ℓ ε p := by unfold Feps; rw [hglue]; positivity
  calc Feps a ℓ ε p * (1 + p 0 ^ 2 / (ε * a))
      ≤ Feps a ℓ ε p * ((1 + 4 * ℓ ^ 2) * Real.exp (p 0 ^ 2 / (ε * a) / (4 * ℓ ^ 2))) :=
        mul_le_mul_of_nonneg_left hw hFn
    _ = (1 + 4 * ℓ ^ 2) * Real.exp (-(1 / ε) + -(p 0) ^ 2 / (2 * ℓ ^ 2 * (ε * a)) + p 2 / lam
          + p 0 ^ 2 / (ε * a) / (4 * ℓ ^ 2)) := by
        unfold Feps; rw [hglue, ← hlam]; simp only [Real.exp_add]; ring
    _ ≤ (1 + 4 * ℓ ^ 2) * Real.exp (-(1 / (2 * ε)) + d0 ^ 2 * ℓ ^ 2) :=
        mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hexp) (by positivity)
    _ = M * Real.exp (-(1 / (2 * ε))) := by rw [hM, Real.exp_add]; ring
    _ ≤ M * (2 * ε) := mul_le_mul_of_nonneg_left hsmall hM0.le
    _ ≤ F0 := by
        rw [lt_div_iff₀ (by positivity)] at hε1b; nlinarith

lemma Gg_abs_le (γ F : ℝ) (h0 : 0 ≤ F) (h1 : F ≤ 1) : |Gg γ F| ≤ (1 + |γ|) * F := by
  unfold Gg
  calc |F + γ * F ^ 2| ≤ |F| + |γ * F ^ 2| := abs_add_le _ _
    _ = F + |γ| * F ^ 2 := by rw [abs_of_nonneg h0, abs_mul, abs_of_nonneg (sq_nonneg F)]
    _ ≤ F + |γ| * F := by
        have : F ^ 2 ≤ F := by nlinarith
        have := mul_le_mul_of_nonneg_left this (abs_nonneg γ); linarith
    _ = (1 + |γ|) * F := by ring

lemma flat_lim (N : ℕ) :
    Tendsto (fun ε : ℝ => Real.exp (-(1 / (2 * ε))) / ε ^ N) (𝓝[>] 0) (𝓝 0) := by
  have hx : Tendsto (fun ε : ℝ => (2 * ε)⁻¹) (𝓝[>] 0) atTop := by
    have := tendsto_inv_nhdsGT_zero.atTop_mul_const (show (0 : ℝ) < 1 / 2 by norm_num)
    refine this.congr (fun ε => ?_)
    ring
  have hlim := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero N).comp hx).const_mul (2 ^ N)
  rw [mul_zero] at hlim
  refine hlim.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with ε hε
  have hε' : (0 : ℝ) < ε := hε
  simp only [Function.comp]
  rw [inv_pow, mul_pow, one_div]
  field_simp

theorem clause7 : ∀ a ℓ γ : ℝ, 0 < a → 0 < ℓ →
      (∀ (p : Fin 4 → ℝ) (N : ℕ),
        Tendsto (fun ε => Gg γ (Feps a ℓ ε p) / ε ^ N) (𝓝[>] 0) (𝓝 0)) ∧
      ∀ ε : ℝ, 0 < ε → 0 < expNegInvGlue ε ∧ ∀ s : ℝ,
        Feps a ℓ ε (axisPt s) =
          expNegInvGlue ε * Real.exp (-s ^ 2 / (2 * (ℓ * Real.sqrt (ε * a)) ^ 2)) := by
  intro a ℓ γ ha hℓ
  refine ⟨fun p N => ?_, fun ε hε => ⟨expNegInvGlue.pos_of_pos hε, fun s => ?_⟩⟩
  · set ε2 := a / (4 * p 2 ^ 2 + 1) with hε2
    have hε20 : 0 < ε2 := by positivity
    have hbound : ∀ ε, 0 < ε → ε < ε2 →
        0 ≤ Feps a ℓ ε p ∧ Feps a ℓ ε p ≤ Real.exp (-(1 / (2 * ε))) := by
      intro ε hε hεl
      have hea : 0 < ε * a := mul_pos hε ha
      have hl0 : 0 < Real.sqrt (ε * a) := Real.sqrt_pos.mpr hea
      have hl2 : Real.sqrt (ε * a) ^ 2 = ε * a := Real.sq_sqrt hea.le
      have hglue := glue_eq hε
      refine ⟨by unfold Feps; rw [hglue]; positivity, ?_⟩
      have h1 : Real.exp (-(p 0) ^ 2 / (2 * ℓ ^ 2 * (ε * a))) ≤ 1 := by
        rw [Real.exp_le_one_iff]
        apply div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg (p 0)]) (by positivity)
      have h2 : p 2 / Real.sqrt (ε * a) ≤ 1 / (2 * ε) := by
        rw [div_le_div_iff₀ hl0 (by positivity)]
        have h4 : (4 * p 2 ^ 2 + 1) * ε < a := by
          rw [lt_div_iff₀ (by positivity)] at hεl; linarith
        have hsq : (p 2 * (2 * ε)) ^ 2 ≤ Real.sqrt (ε * a) ^ 2 := by
          rw [hl2]; nlinarith [sq_nonneg (p 2), sq_nonneg ε]
        by_contra hc; push_neg at hc; nlinarith
      have e2 : 1 / ε = 1 / (2 * ε) + 1 / (2 * ε) := by field_simp; ring
      unfold Feps
      rw [hglue]
      calc Real.exp (-(1 / ε)) * Real.exp (-(p 0) ^ 2 / (2 * ℓ ^ 2 * (ε * a))) *
            Real.exp (p 2 / Real.sqrt (ε * a))
          ≤ Real.exp (-(1 / ε)) * 1 * Real.exp (p 2 / Real.sqrt (ε * a)) := by
            gcongr
        _ = Real.exp (-(1 / ε) + p 2 / Real.sqrt (ε * a)) := by rw [Real.exp_add]; ring
        _ ≤ Real.exp (-(1 / (2 * ε))) := Real.exp_le_exp.mpr (by linarith)
    have hlim := (flat_lim N).const_mul (1 + |γ|)
    rw [mul_zero] at hlim
    apply squeeze_zero_norm' _ hlim
    filter_upwards [Ioo_mem_nhdsGT hε20] with ε hε
    obtain ⟨hε0, hεl⟩ := hε
    obtain ⟨hF0, hF1⟩ := hbound ε hε0 hεl
    have hF1' : Feps a ℓ ε p ≤ 1 := le_trans hF1 (Real.exp_le_one_iff.mpr (by
      have : (0 : ℝ) < 1 / (2 * ε) := by positivity
      linarith))
    have hg := Gg_abs_le γ _ hF0 hF1'
    have hpow : 0 < ε ^ N := pow_pos hε0 N
    rw [Real.norm_eq_abs, abs_div, abs_of_pos hpow, mul_div_assoc']
    apply div_le_div_of_nonneg_right _ hpow.le
    calc |Gg γ (Feps a ℓ ε p)| ≤ (1 + |γ|) * Feps a ℓ ε p := hg
      _ ≤ (1 + |γ|) * Real.exp (-(1 / (2 * ε))) :=
        mul_le_mul_of_nonneg_left hF1 (by positivity)
  · have hea : 0 ≤ ε * a := (mul_pos hε ha).le
    simp only [Feps, axisPt, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons,
      Matrix.head_cons, Matrix.cons_val_one, zero_div, Real.exp_zero, mul_one]
    rw [mul_pow, Real.sq_sqrt hea]
    ring_nf

theorem clause8 : ∀ (q0 q1 q2 : ℝ → ℝ) (Q u κ : ℝ), 0 < Q → 0 < u →
      Tendsto q2 atBot (𝓝 Q) → Tendsto (fun v => q1 v / v) atBot (𝓝 Q) →
      Tendsto (fun v => q0 v / v ^ 2) atBot (𝓝 (Q / 2)) →
      ∀ᶠ v in atBot, ∃ nu nv : ℝ, 0 ≤ nu ∧ 0 ≤ nv ∧
        Hq (q0 v) (q1 v) (q2 v) u κ nu nv < 0 := by
  intro q0 q1 q2 Q u κ hQ hu h2 h1 h0
  have hB : Tendsto (fun v => (q1 v * u + κ) / v) atBot (𝓝 (Q * u)) := by
    have hk : Tendsto (fun v : ℝ => κ / v) atBot (𝓝 0) :=
      tendsto_const_nhds.div_atBot tendsto_id
    have := (h1.mul_const u).add hk
    rw [add_zero] at this
    refine this.congr (fun v => ?_)
    ring
  have hD : Tendsto (fun v => ((q1 v * u + κ) / v) ^ 2 - q2 v * u ^ 2 / 2 * (q0 v / v ^ 2))
      atBot (𝓝 ((Q * u) ^ 2 - Q * u ^ 2 / 2 * (Q / 2))) :=
    (hB.pow 2).sub (((h2.mul_const (u ^ 2)).div_const 2).mul h0)
  have hDpos : 0 < (Q * u) ^ 2 - Q * u ^ 2 / 2 * (Q / 2) := by
    have : (Q * u) ^ 2 - Q * u ^ 2 / 2 * (Q / 2) = 3 / 4 * (Q * u) ^ 2 := by ring
    rw [this]; positivity
  filter_upwards [hD.eventually (lt_mem_nhds hDpos), hB.eventually (lt_mem_nhds (by positivity)),
    h0.eventually (lt_mem_nhds (by positivity)), eventually_lt_atBot 0] with v hDv hBv hCv hv
  set b := (q1 v * u + κ) / v
  set c := q0 v / v ^ 2
  have hv0 : v ≠ 0 := hv.ne
  have eB : q1 v * u + κ = v * b := by simp only [b]; field_simp
  have eC : q0 v = v ^ 2 * c := by simp only [c]; field_simp
  have hBneg : q1 v * u + κ < 0 := by rw [eB]; exact mul_neg_of_neg_of_pos hv hBv
  have hC : 0 < q0 v := by rw [eC]; positivity
  refine ⟨-(q1 v * u + κ), q0 v, by linarith, hC.le, ?_⟩
  have : Hq (q0 v) (q1 v) (q2 v) u κ (-(q1 v * u + κ)) (q0 v)
      = -(q0 v * (v ^ 2 * (b ^ 2 - q2 v * u ^ 2 / 2 * c))) := by
    unfold Hq; rw [eB, eC]; ring
  rw [this]
  have : 0 < q0 v * (v ^ 2 * (b ^ 2 - q2 v * u ^ 2 / 2 * c)) := by
    have hv2 : 0 < v ^ 2 := by positivity
    exact mul_pos hC (mul_pos hv2 hDv)
  linarith

/-! ### Proofs: completeness of the axis and the negative ANEC integral (clause 5) -/

/-- `F(s) = ε exp(−s²/(2ℓ²))` on the axis. -/
def Fs (ε ℓ s : ℝ) : ℝ := ε * Real.exp (-s ^ 2 / (2 * ℓ ^ 2))

/-- `ψ'`. -/
def d1 (γ ε ℓ s : ℝ) : ℝ := s / ℓ ^ 2 * (1 + 2 * γ * Fs ε ℓ s) * Fs ε ℓ s * psiAx γ ε ℓ s

/-- `ψ''`. -/
def d2 (γ ε ℓ s : ℝ) : ℝ :=
  ((s / ℓ ^ 2) ^ 2 * (1 + 2 * γ * Fs ε ℓ s) ^ 2 * Fs ε ℓ s ^ 2
    - Fs ε ℓ s * (-(1 + 2 * γ * Fs ε ℓ s) / ℓ ^ 2 + s ^ 2 / ℓ ^ 4 * (1 + 4 * γ * Fs ε ℓ s)))
    * psiAx γ ε ℓ s

lemma psiAx_eq (γ ε ℓ s : ℝ) :
    psiAx γ ε ℓ s = Real.exp (-(Fs ε ℓ s + γ * Fs ε ℓ s ^ 2)) := rfl

lemma hasDerivAt_Fs (ε ℓ s : ℝ) (hℓ : 0 < ℓ) :
    HasDerivAt (Fs ε ℓ) (-(s / ℓ ^ 2) * Fs ε ℓ s) s := by
  have h := (((hasDerivAt_pow 2 s).neg).div_const (2 * ℓ ^ 2)).exp.const_mul ε
  refine h.congr_deriv ?_
  simp only [Pi.neg_apply, Pi.add_apply, Pi.mul_apply, Pi.pow_apply]
  push_cast
  try simp only [show (2:ℕ) - 1 = 1 from rfl, pow_one]
  unfold Fs
  have : ℓ ≠ 0 := hℓ.ne'
  field_simp

lemma hasDerivAt_psi (γ ε ℓ s : ℝ) (hℓ : 0 < ℓ) :
    HasDerivAt (psiAx γ ε ℓ) (d1 γ ε ℓ s) s := by
  have hF := hasDerivAt_Fs ε ℓ s hℓ
  have h := ((hF.add ((hF.pow 2).const_mul γ)).neg).exp
  have hfun : psiAx γ ε ℓ = fun x => Real.exp (-(Fs ε ℓ x + γ * Fs ε ℓ x ^ 2)) := rfl
  rw [hfun]
  refine h.congr_deriv ?_
  simp only [Pi.neg_apply, Pi.add_apply, Pi.mul_apply, Pi.pow_apply]
  push_cast
  try simp only [show (2:ℕ) - 1 = 1 from rfl, pow_one]
  unfold d1
  rw [psiAx_eq]
  ring

lemma hasDerivAt_d1 (γ ε ℓ s : ℝ) (hℓ : 0 < ℓ) :
    HasDerivAt (d1 γ ε ℓ) (d2 γ ε ℓ s) s := by
  have hF := hasDerivAt_Fs ε ℓ s hℓ
  have hψ := hasDerivAt_psi γ ε ℓ s hℓ
  have h := ((((hasDerivAt_id' s).div_const (ℓ ^ 2)).mul
    ((hF.const_mul (2 * γ)).const_add 1)).mul hF).mul hψ
  have hfun : d1 γ ε ℓ = fun x => x / ℓ ^ 2 * (1 + 2 * γ * Fs ε ℓ x) * Fs ε ℓ x * psiAx γ ε ℓ x :=
    rfl
  rw [hfun]
  refine h.congr_deriv ?_
  simp only [Pi.neg_apply, Pi.add_apply, Pi.mul_apply, Pi.pow_apply]
  push_cast
  try simp only [show (2:ℕ) - 1 = 1 from rfl, pow_one]
  unfold d2 d1
  have : ℓ ≠ 0 := hℓ.ne'
  field_simp
  ring

lemma deriv_psi (γ ε ℓ : ℝ) (hℓ : 0 < ℓ) : deriv (psiAx γ ε ℓ) = d1 γ ε ℓ :=
  funext fun s => (hasDerivAt_psi γ ε ℓ s hℓ).deriv

lemma deriv_d1 (γ ε ℓ : ℝ) (hℓ : 0 < ℓ) : deriv (d1 γ ε ℓ) = d2 γ ε ℓ :=
  funext fun s => (hasDerivAt_d1 γ ε ℓ s hℓ).deriv

lemma Fs_pos (ε ℓ s : ℝ) (hε : 0 < ε) : 0 < Fs ε ℓ s := by unfold Fs; positivity

lemma Fs_le (ε ℓ s : ℝ) (hε : 0 < ε) (hℓ : 0 < ℓ) : Fs ε ℓ s ≤ ε * Real.exp (-s ^ 2 / (2 * ℓ ^ 2)) ∧
    Real.exp (-s ^ 2 / (2 * ℓ ^ 2)) ≤ 1 := by
  refine ⟨le_rfl, ?_⟩
  rw [Real.exp_le_one_iff]
  apply div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg s]) (by positivity)

lemma psi_bounds (γ ε ℓ s : ℝ) (hγ : 0 ≤ γ) (hε : 0 < ε) :
    0 < psiAx γ ε ℓ s ∧ psiAx γ ε ℓ s ≤ 1 := by
  refine ⟨Real.exp_pos _, ?_⟩
  rw [psiAx_eq, Real.exp_le_one_iff]
  have := Fs_pos ε ℓ s hε
  have : 0 ≤ γ * Fs ε ℓ s ^ 2 := by positivity
  linarith

lemma abs_q (q u v : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    |q * (u - v)| ≤ u + v := by
  rw [abs_le]
  constructor <;> nlinarith [mul_nonneg hq0 hu, mul_nonneg hq0 hv,
    mul_nonneg (sub_nonneg.mpr hq1) hu, mul_nonneg (sub_nonneg.mpr hq1) hv]

/-- Dominating function: `(1 + s²) e^{−s²/(2ℓ²)} ≤ (1 + 4ℓ²) e^{−s²/(4ℓ²)}`. -/
lemma dom_le (ℓ s : ℝ) (hℓ : 0 < ℓ) :
    (1 + s ^ 2) * Real.exp (-s ^ 2 / (2 * ℓ ^ 2))
      ≤ (1 + 4 * ℓ ^ 2) * Real.exp (-(1 / (4 * ℓ ^ 2)) * s ^ 2) := by
  have hw := weight_le ℓ (s ^ 2) hℓ (sq_nonneg s)
  have hg : 0 ≤ Real.exp (-s ^ 2 / (2 * ℓ ^ 2)) := (Real.exp_pos _).le
  calc (1 + s ^ 2) * Real.exp (-s ^ 2 / (2 * ℓ ^ 2))
      ≤ (1 + 4 * ℓ ^ 2) * Real.exp (s ^ 2 / (4 * ℓ ^ 2)) * Real.exp (-s ^ 2 / (2 * ℓ ^ 2)) :=
        mul_le_mul_of_nonneg_right hw hg
    _ = (1 + 4 * ℓ ^ 2) * Real.exp (-(1 / (4 * ℓ ^ 2)) * s ^ 2) := by
        rw [mul_assoc, ← Real.exp_add]
        congr 2
        have : ℓ ≠ 0 := hℓ.ne'
        field_simp
        ring

section bounds
variable (γ ε ℓ : ℝ) (hγ : 0 ≤ γ) (hε : 0 < ε) (hℓ : 0 < ℓ)
include hγ hε hℓ

/-- The three pointwise bounds by `(1 + s²) e^{−s²/(2ℓ²)}`. -/
lemma pt_bounds (s : ℝ) :
    |psiAx γ ε ℓ s * d1 γ ε ℓ s| ≤ ((ℓ ^ 2)⁻¹ * (1 + 2 * γ * ε) * ε) *
        ((1 + s ^ 2) * Real.exp (-s ^ 2 / (2 * ℓ ^ 2))) ∧
    d1 γ ε ℓ s ^ 2 ≤ (((ℓ ^ 2)⁻¹) ^ 2 * (1 + 2 * γ * ε) ^ 2 * ε ^ 2) *
        ((1 + s ^ 2) * Real.exp (-s ^ 2 / (2 * ℓ ^ 2))) ∧
    |psiAx γ ε ℓ s * d2 γ ε ℓ s| ≤ (ε * (((ℓ ^ 2)⁻¹) ^ 2 * (1 + 2 * γ * ε) ^ 2 * ε
        + (1 + 2 * γ * ε) * (ℓ ^ 2)⁻¹ + ((ℓ ^ 2)⁻¹) ^ 2 * (1 + 4 * γ * ε))) *
        ((1 + s ^ 2) * Real.exp (-s ^ 2 / (2 * ℓ ^ 2))) := by
  set g := Real.exp (-s ^ 2 / (2 * ℓ ^ 2)) with hg
  set P := (ℓ ^ 2)⁻¹ with hP
  set F := Fs ε ℓ s with hF
  set ψ := psiAx γ ε ℓ s with hψ
  have hg0 : 0 < g := Real.exp_pos _
  have hg1 : g ≤ 1 := (Fs_le ε ℓ s hε hℓ).2
  have hFg : F = ε * g := rfl
  have hF0 : 0 < F := Fs_pos ε ℓ s hε
  have hFe : F ≤ ε := by rw [hFg]; nlinarith
  have hP0 : 0 < P := by positivity
  obtain ⟨hψ0, hψ1⟩ := psi_bounds γ ε ℓ s hγ hε
  have hsP : s / ℓ ^ 2 = s * P := div_eq_mul_inv _ _
  have hs4 : s ^ 2 / ℓ ^ 4 = s ^ 2 * P ^ 2 := by rw [hP]; field_simp
  have hA : 1 + 2 * γ * F ≤ 1 + 2 * γ * ε := by nlinarith
  have hA1 : 1 ≤ 1 + 2 * γ * F := by nlinarith
  have hB : 1 + 4 * γ * F ≤ 1 + 4 * γ * ε := by nlinarith
  have hB1 : 1 ≤ 1 + 4 * γ * F := by nlinarith
  have habs : |s| ≤ 1 + s ^ 2 := by nlinarith [sq_abs s, abs_nonneg s, sq_nonneg (|s| - 1)]
  have hs2 : s ^ 2 ≤ 1 + s ^ 2 := by linarith
  set A := 1 + 2 * γ * ε
  set B := 1 + 4 * γ * ε
  have hAF2 : (1 + 2 * γ * F) ^ 2 ≤ A ^ 2 := pow_le_pow_left₀ (by linarith) hA 2
  have hF2 : F ^ 2 ≤ ε ^ 2 * g := by rw [hFg]; nlinarith [sq_nonneg ε]
  refine ⟨?_, ?_, ?_⟩
  · -- `|ψ ψ'| ≤ P A ε (1 + s²) g`
    have e : ψ * d1 γ ε ℓ s = s * (P * (1 + 2 * γ * F) * F * ψ ^ 2) := by
      simp only [d1, ← hF, ← hψ, hsP]; ring
    rw [e, abs_mul]
    have h0 : 0 ≤ P * (1 + 2 * γ * F) * F * ψ ^ 2 := by positivity
    rw [abs_of_nonneg h0]
    have h1 : P * (1 + 2 * γ * F) * F * ψ ^ 2 ≤ P * A * ε * g := by
      have hψ2 : ψ ^ 2 ≤ 1 := by nlinarith
      calc P * (1 + 2 * γ * F) * F * ψ ^ 2 ≤ P * A * (ε * g) * 1 := by
            rw [← hFg]; gcongr
        _ = P * A * ε * g := by ring
    calc |s| * (P * (1 + 2 * γ * F) * F * ψ ^ 2) ≤ (1 + s ^ 2) * (P * A * ε * g) :=
          mul_le_mul habs h1 h0 (by positivity)
      _ = P * A * ε * ((1 + s ^ 2) * g) := by ring
  · -- `ψ'² ≤ P² A² ε² (1 + s²) g`
    have e : d1 γ ε ℓ s ^ 2 = s ^ 2 * (P ^ 2 * (1 + 2 * γ * F) ^ 2 * F ^ 2 * ψ ^ 2) := by
      simp only [d1, ← hF, ← hψ, hsP]; ring
    rw [e]
    have hψ2 : ψ ^ 2 ≤ 1 := by nlinarith
    have h1 : P ^ 2 * (1 + 2 * γ * F) ^ 2 * F ^ 2 * ψ ^ 2 ≤ P ^ 2 * A ^ 2 * ε ^ 2 * g := by
      calc P ^ 2 * (1 + 2 * γ * F) ^ 2 * F ^ 2 * ψ ^ 2 ≤ P ^ 2 * A ^ 2 * (ε ^ 2 * g) * 1 := by
            gcongr
        _ = P ^ 2 * A ^ 2 * ε ^ 2 * g := by ring
    have h0 : 0 ≤ P ^ 2 * (1 + 2 * γ * F) ^ 2 * F ^ 2 * ψ ^ 2 := by positivity
    calc s ^ 2 * (P ^ 2 * (1 + 2 * γ * F) ^ 2 * F ^ 2 * ψ ^ 2)
        ≤ (1 + s ^ 2) * (P ^ 2 * A ^ 2 * ε ^ 2 * g) := mul_le_mul hs2 h1 h0 (by positivity)
      _ = P ^ 2 * A ^ 2 * ε ^ 2 * ((1 + s ^ 2) * g) := by ring
  · -- `|ψ ψ''| ≤ ε (P²A²ε + AP + P²B) (1 + s²) g`
    set u := s ^ 2 * P ^ 2 * (1 + 2 * γ * F) ^ 2 * F ^ 2 + F * (1 + 2 * γ * F) * P
    set v := F * (s ^ 2 * P ^ 2) * (1 + 4 * γ * F)
    have e : ψ * d2 γ ε ℓ s = ψ ^ 2 * (u - v) := by
      simp only [d2, ← hF, ← hψ, hsP, hs4, u, v]
      rw [hP]; field_simp; ring
    have hu : 0 ≤ u := by positivity
    have hv : 0 ≤ v := by positivity
    rw [e]
    refine le_trans (abs_q _ u v (by positivity) (by nlinarith) hu hv) ?_
    have t1 : s ^ 2 * P ^ 2 * (1 + 2 * γ * F) ^ 2 * F ^ 2 ≤ s ^ 2 * P ^ 2 * A ^ 2 * (ε ^ 2 * g) := by
      gcongr
    have t2 : F * (1 + 2 * γ * F) * P ≤ (ε * g) * A * P := by rw [← hFg]; gcongr
    have t3 : F * (s ^ 2 * P ^ 2) * (1 + 4 * γ * F) ≤ (ε * g) * (s ^ 2 * P ^ 2) * B := by
      rw [← hFg]; gcongr
    have n1 : 0 ≤ ε * (P ^ 2 * A ^ 2 * ε) * g := by positivity
    have n2 : 0 ≤ ε * (A * P) * g * s ^ 2 := by positivity
    have n3 : 0 ≤ ε * (P ^ 2 * B) * g := by positivity
    have : u + v ≤ ε * (P ^ 2 * A ^ 2 * ε + A * P + P ^ 2 * B) * ((1 + s ^ 2) * g) := by
      simp only [u, v]; linarith
    exact this

end bounds

lemma cont_psi (γ ε ℓ : ℝ) : Continuous (psiAx γ ε ℓ) := by
  unfold psiAx wAx Gg; fun_prop

lemma cont_d1 (γ ε ℓ : ℝ) : Continuous (d1 γ ε ℓ) := by
  unfold d1 Fs; exact (by fun_prop : Continuous fun s : ℝ => s / ℓ ^ 2 *
    (1 + 2 * γ * (ε * Real.exp (-s ^ 2 / (2 * ℓ ^ 2)))) * (ε * Real.exp (-s ^ 2 / (2 * ℓ ^ 2)))).mul
    (cont_psi γ ε ℓ)

lemma cont_d2 (γ ε ℓ : ℝ) : Continuous (d2 γ ε ℓ) := by
  unfold d2 Fs
  refine Continuous.mul ?_ (cont_psi γ ε ℓ)
  fun_prop

lemma exp_sq_tendsto (b : ℝ) (hb : 0 < b) :
    Tendsto (fun s : ℝ => Real.exp (-b * s ^ 2)) atTop (𝓝 0) ∧
    Tendsto (fun s : ℝ => Real.exp (-b * s ^ 2)) atBot (𝓝 0) := by
  have hT : Tendsto (fun s : ℝ => s ^ 2) atTop atTop := tendsto_pow_atTop two_ne_zero
  have hB : Tendsto (fun s : ℝ => s ^ 2) atBot atTop := by
    have := (tendsto_pow_atTop (α := ℝ) (two_ne_zero)).comp tendsto_neg_atBot_atTop
    refine this.congr (fun s => ?_)
    simp [neg_sq]
  have key : ∀ {l : Filter ℝ}, Tendsto (fun s : ℝ => s ^ 2) l atTop →
      Tendsto (fun s : ℝ => Real.exp (-b * s ^ 2)) l (𝓝 0) := by
    intro l h
    have := Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp (h.const_mul_atTop hb))
    refine this.congr (fun s => ?_)
    simp [neg_mul]
  exact ⟨key hT, key hB⟩

theorem clause5 : ∀ γ ε ℓ : ℝ, 0 ≤ γ → 0 < ε → 0 < ℓ →
      Function.Bijective (lamAx γ ε ℓ) ∧
      Integrable (fun s => 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s) ∧
      Integrable (fun s => deriv (psiAx γ ε ℓ) s ^ 2) ∧
      ∫ s, 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s
        = -2 * ∫ s, deriv (psiAx γ ε ℓ) s ^ 2 ∧
      ∫ s, 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s < 0 := by
  intro γ ε ℓ hγ hε hℓ
  rw [deriv_psi γ ε ℓ hℓ, deriv_d1 γ ε ℓ hℓ]
  set b := 1 / (4 * ℓ ^ 2) with hb
  have hb0 : 0 < b := by positivity
  have hdom : Integrable (fun s : ℝ => Real.exp (-b * s ^ 2)) := integrable_exp_neg_mul_sq hb0
  have hdl := fun s => dom_le ℓ s hℓ
  -- integrability
  have hI1 : Integrable (fun s => d1 γ ε ℓ s ^ 2) := by
    refine Integrable.mono' (hdom.const_mul (((ℓ ^ 2)⁻¹) ^ 2 * (1 + 2 * γ * ε) ^ 2 * ε ^ 2 *
      (1 + 4 * ℓ ^ 2))) ((cont_d1 γ ε ℓ).pow 2).aestronglyMeasurable (ae_of_all _ fun s => ?_)
    have h := (pt_bounds γ ε ℓ hγ hε hℓ s).2.1
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    have hC : 0 ≤ ((ℓ ^ 2)⁻¹) ^ 2 * (1 + 2 * γ * ε) ^ 2 * ε ^ 2 := by positivity
    calc d1 γ ε ℓ s ^ 2 ≤ _ := h
      _ ≤ ((ℓ ^ 2)⁻¹) ^ 2 * (1 + 2 * γ * ε) ^ 2 * ε ^ 2 *
          ((1 + 4 * ℓ ^ 2) * Real.exp (-b * s ^ 2)) := mul_le_mul_of_nonneg_left (hdl s) hC
      _ = _ := by ring
  have hI2 : Integrable (fun s => psiAx γ ε ℓ s * d2 γ ε ℓ s) := by
    set C := ε * (((ℓ ^ 2)⁻¹) ^ 2 * (1 + 2 * γ * ε) ^ 2 * ε
        + (1 + 2 * γ * ε) * (ℓ ^ 2)⁻¹ + ((ℓ ^ 2)⁻¹) ^ 2 * (1 + 4 * γ * ε))
    refine Integrable.mono' (hdom.const_mul (C * (1 + 4 * ℓ ^ 2)))
      ((cont_psi γ ε ℓ).mul (cont_d2 γ ε ℓ)).aestronglyMeasurable (ae_of_all _ fun s => ?_)
    have h := (pt_bounds γ ε ℓ hγ hε hℓ s).2.2
    rw [Real.norm_eq_abs]
    have hC : 0 ≤ C := by positivity
    calc |psiAx γ ε ℓ s * d2 γ ε ℓ s| ≤ _ := h
      _ ≤ C * ((1 + 4 * ℓ ^ 2) * Real.exp (-b * s ^ 2)) := mul_le_mul_of_nonneg_left (hdl s) hC
      _ = _ := by ring
  have hI2' : Integrable (fun s => 2 * psiAx γ ε ℓ s * d2 γ ε ℓ s) := by
    refine (hI2.const_mul 2).congr (ae_of_all _ fun s => ?_)
    simp only; ring
  -- boundary terms
  have hlim : ∀ {l : Filter ℝ}, Tendsto (fun s : ℝ => Real.exp (-b * s ^ 2)) l (𝓝 0) →
      Tendsto (fun s => psiAx γ ε ℓ s * d1 γ ε ℓ s) l (𝓝 0) := by
    intro l h
    have hK := h.const_mul ((ℓ ^ 2)⁻¹ * (1 + 2 * γ * ε) * ε * (1 + 4 * ℓ ^ 2))
    rw [mul_zero] at hK
    refine squeeze_zero_norm (fun s => ?_) hK
    have hp := (pt_bounds γ ε ℓ hγ hε hℓ s).1
    rw [Real.norm_eq_abs]
    have hC : 0 ≤ (ℓ ^ 2)⁻¹ * (1 + 2 * γ * ε) * ε := by positivity
    calc |psiAx γ ε ℓ s * d1 γ ε ℓ s| ≤ _ := hp
      _ ≤ (ℓ ^ 2)⁻¹ * (1 + 2 * γ * ε) * ε * ((1 + 4 * ℓ ^ 2) * Real.exp (-b * s ^ 2)) :=
          mul_le_mul_of_nonneg_left (hdl s) hC
      _ = _ := by ring
  obtain ⟨hT, hB⟩ := exp_sq_tendsto b hb0
  have hFTC := integral_of_hasDerivAt_of_tendsto
    (f := fun s => psiAx γ ε ℓ s * d1 γ ε ℓ s)
    (f' := fun s => d1 γ ε ℓ s * d1 γ ε ℓ s + psiAx γ ε ℓ s * d2 γ ε ℓ s)
    (fun s => (hasDerivAt_psi γ ε ℓ s hℓ).mul (hasDerivAt_d1 γ ε ℓ s hℓ))
    ((hI1.congr (ae_of_all _ fun s => by simp only; ring)).add hI2) (hlim hB) (hlim hT)
  rw [sub_zero, integral_add (hI1.congr (ae_of_all _ fun s => by simp only; ring)) hI2] at hFTC
  have hsq : ∫ s, d1 γ ε ℓ s * d1 γ ε ℓ s = ∫ s, d1 γ ε ℓ s ^ 2 := by
    congr 1; funext s; ring
  rw [hsq] at hFTC
  have hEq : ∫ s, 2 * psiAx γ ε ℓ s * d2 γ ε ℓ s = -2 * ∫ s, d1 γ ε ℓ s ^ 2 := by
    have : ∫ s, 2 * psiAx γ ε ℓ s * d2 γ ε ℓ s = 2 * ∫ s, psiAx γ ε ℓ s * d2 γ ε ℓ s := by
      rw [← integral_const_mul]; congr 1; funext s; ring
    rw [this]; linarith
  -- positivity of `∫ ψ'²`
  have hpos : 0 < ∫ s, d1 γ ε ℓ s ^ 2 := by
    rw [integral_pos_iff_support_of_nonneg (fun s => sq_nonneg _) hI1]
    have hsub : Set.Ioi (0 : ℝ) ⊆ Function.support (fun s => d1 γ ε ℓ s ^ 2) := by
      intro s hs
      have hs0 : (0 : ℝ) < s := hs
      have hF0 := Fs_pos ε ℓ s hε
      have hψ0 := (psi_bounds γ ε ℓ s hγ hε).1
      have : 0 < d1 γ ε ℓ s := by unfold d1; positivity
      simp only [Function.mem_support]; positivity
    exact lt_of_lt_of_le (by simp [Real.volume_Ioi]) (measure_mono hsub)
  -- completeness: `λ` is a bijection
  have hEc : Continuous (fun σ => Real.exp (2 * wAx γ ε ℓ σ)) := by
    unfold wAx Gg; fun_prop
  have hE1 : ∀ σ, 1 ≤ Real.exp (2 * wAx γ ε ℓ σ) := by
    intro σ
    apply Real.one_le_exp
    have := Fs_pos ε ℓ σ hε
    have h2 : 0 ≤ γ * Fs ε ℓ σ ^ 2 := by positivity
    show 0 ≤ 2 * (Fs ε ℓ σ + γ * Fs ε ℓ σ ^ 2)
    linarith
  have hII : ∀ a c : ℝ, IntervalIntegrable (fun σ => Real.exp (2 * wAx γ ε ℓ σ)) volume a c :=
    fun a c => hEc.intervalIntegrable a c
  have hmono : StrictMono (lamAx γ ε ℓ) := by
    intro a c hac
    have hadd := intervalIntegral.integral_add_adjacent_intervals (hII 0 a) (hII a c)
    have hp := intervalIntegral.intervalIntegral_pos_of_pos_on (hII a c)
      (fun x _ => Real.exp_pos _) hac
    unfold lamAx; linarith
  have hcont : Continuous (lamAx γ ε ℓ) := intervalIntegral.continuous_primitive hII 0
  have hge : ∀ s, 0 ≤ s → s ≤ lamAx γ ε ℓ s := by
    intro s hs
    have := intervalIntegral.integral_mono_on hs intervalIntegrable_const (hII 0 s)
      (fun x _ => hE1 x)
    simpa [lamAx] using this
  have hle : ∀ s, s ≤ 0 → lamAx γ ε ℓ s ≤ s := by
    intro s hs
    have := intervalIntegral.integral_mono_on hs intervalIntegrable_const (hII s 0)
      (fun x _ => hE1 x)
    unfold lamAx
    rw [intervalIntegral.integral_symm]
    simp at this
    linarith
  have hbij : Function.Bijective (lamAx γ ε ℓ) := by
    refine ⟨hmono.injective, fun y => ?_⟩
    have ha := hle (-|y|) (by linarith [abs_nonneg y])
    have hc := hge |y| (abs_nonneg y)
    have hy : y ∈ Set.Icc (lamAx γ ε ℓ (-|y|)) (lamAx γ ε ℓ |y|) :=
      ⟨by linarith [neg_abs_le y], by linarith [le_abs_self y]⟩
    obtain ⟨c, -, hc⟩ := intermediate_value_Icc (by linarith [abs_nonneg y])
      hcont.continuousOn hy
    exact ⟨c, hc⟩
  exact ⟨hbij, hI2', hI1, hEq, by rw [hEq]; linarith⟩

/-- **Kernel of the globally hyperbolic small-curvature witness `W_GH` (RefD, audit-D.md §3.7).**
(1) Sign kernel (whole wedge): if `1/4 < γ < β/3` there is `F₀ > 0` with `P ≥ 0`, `Q ≤ 0` on
`(0, F₀]`, hence `ξ² P + L n_s² Q ≥ 0` for every `L ≤ 0` (`L = (ln f)''`, log-concave `f`).
(2) Sharpness: if `P ≥ 0`, `Q ≤ 0` on some `(0, F₀]`, then `1/4 ≤ γ ≤ β/3`, so `β ≥ 3/4`.
(3) `U_d` (`d₀ > 0`) is open, contains `Γ₀`, is causally convex in Minkowski space, satisfies
`x² + y² < 2d₀(√(1+s²) + 2d₀)`, and no two points of `Γ₀` are chronologically related.
(4) `f(s) eˣ (1 + s²)` is bounded on `U_d` (Gaussian `f`).
(5) On `Γ₀` (`γ ≥ 0`, `ε > 0`): the affine parameter `λ(s) = ∫₀ˢ e^{2w}` is a bijection
`ℝ → ℝ`; `2ψψ''` and `ψ'²` are integrable; `∫ 2ψψ'' = −2∫ψ'² < 0`.
(6) `ħ`-family: for every `F₀ > 0` and small `ε > 0`, `F_ε (1 + (s/λ)²) ≤ F₀` on all of `U_d`.
(7) `ħ`-family: `G_γ(F_ε(p)) = o(εᴺ)` as `ε → 0⁺` for every point `p` and every `N`; for `ε > 0`
the amplitude is positive and on `Γ₀` `F_ε = δ(ε) exp(−s²/(2(ℓλ)²))` (the form of (5)).
(8) Ratio lemma (RO4 §2, family F): if `q″ → Q > 0`, `q′/v → Q`, `q/v² → Q/2` as `v → −∞`
and `u > 0`, then for all sufficiently negative `v` the null form `Hq` is negative at some
`nu, nv ≥ 0`. -/
theorem wgh_kernel :
    -- (1) sign kernel on the whole wedge
    (∀ β γ : ℝ, 1 / 4 < γ → γ < β / 3 → ∃ F0 : ℝ, 0 < F0 ∧ ∀ F : ℝ, 0 < F → F ≤ F0 →
      0 ≤ Pc β γ F ∧ Qc β γ F ≤ 0 ∧
      ∀ ξ ns L : ℝ, L ≤ 0 → 0 ≤ ξ ^ 2 * Pc β γ F + L * ns ^ 2 * Qc β γ F) ∧
    -- (2) sharpness
    (∀ β γ F0 : ℝ, 0 < F0 → (∀ F : ℝ, 0 < F → F ≤ F0 → 0 ≤ Pc β γ F ∧ Qc β γ F ≤ 0) →
      1 / 4 ≤ γ ∧ γ ≤ β / 3 ∧ 3 / 4 ≤ β) ∧
    -- (3) the domain `U_d`
    (∀ d0 : ℝ, 0 < d0 →
      IsOpen (Ud d0) ∧ (∀ s : ℝ, axisPt s ∈ Ud d0) ∧
      (∀ p q z : Fin 4 → ℝ, p ∈ Ud d0 → q ∈ Ud d0 → Cau p z → Cau z q → z ∈ Ud d0) ∧
      (∀ p ∈ Ud d0, p 2 ^ 2 + p 3 ^ 2 < 2 * d0 * (Real.sqrt (1 + p 0 ^ 2) + 2 * d0)) ∧
      (∀ s₁ s₂ : ℝ, ¬ Chr (axisPt s₁) (axisPt s₂))) ∧
    -- (4) amplitude bound on `U_d`
    (∀ d0 ℓ : ℝ, 0 < d0 → 0 < ℓ → ∃ C : ℝ, ∀ p ∈ Ud d0, Fhat ℓ p * (1 + p 0 ^ 2) ≤ C) ∧
    -- (5) completeness of the axis and the negative ANEC integral
    (∀ γ ε ℓ : ℝ, 0 ≤ γ → 0 < ε → 0 < ℓ →
      Function.Bijective (lamAx γ ε ℓ) ∧
      Integrable (fun s => 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s) ∧
      Integrable (fun s => deriv (psiAx γ ε ℓ) s ^ 2) ∧
      ∫ s, 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s
        = -2 * ∫ s, deriv (psiAx γ ε ℓ) s ^ 2 ∧
      ∫ s, 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s < 0) ∧
    -- (6) the `ħ`-family stays in the sign region on all of `U_d`
    (∀ a d0 ℓ F0 : ℝ, 0 < a → 0 < d0 → 0 < ℓ → 0 < F0 → ∃ ε₁ : ℝ, 0 < ε₁ ∧
      ∀ ε : ℝ, 0 < ε → ε < ε₁ → ∀ p ∈ Ud d0,
        Feps a ℓ ε p * (1 + p 0 ^ 2 / (ε * a)) ≤ F0) ∧
    -- (7) the `ħ`-family is flat at `ε = 0` (all Taylor coefficients vanish)
    (∀ a ℓ γ : ℝ, 0 < a → 0 < ℓ →
      (∀ (p : Fin 4 → ℝ) (N : ℕ),
        Tendsto (fun ε => Gg γ (Feps a ℓ ε p) / ε ^ N) (𝓝[>] 0) (𝓝 0)) ∧
      ∀ ε : ℝ, 0 < ε → 0 < expNegInvGlue ε ∧ ∀ s : ℝ,
        Feps a ℓ ε (axisPt s) =
          expNegInvGlue ε * Real.exp (-s ^ 2 / (2 * (ℓ * Real.sqrt (ε * a)) ^ 2))) ∧
    -- (8) ratio lemma for family F
    (∀ (q0 q1 q2 : ℝ → ℝ) (Q u κ : ℝ), 0 < Q → 0 < u →
      Tendsto q2 atBot (𝓝 Q) → Tendsto (fun v => q1 v / v) atBot (𝓝 Q) →
      Tendsto (fun v => q0 v / v ^ 2) atBot (𝓝 (Q / 2)) →
      ∀ᶠ v in atBot, ∃ nu nv : ℝ, 0 ≤ nu ∧ 0 ≤ nv ∧
        Hq (q0 v) (q1 v) (q2 v) u κ nu nv < 0) := by
  exact ⟨clause1, clause2, clause3, clause4, clause5, clause6, clause7, clause8⟩

end WghKernel
