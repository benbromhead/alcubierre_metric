import Mathlib

/-!
# Static members with alpha != 0: NEC under a scalaron-scale smoothness condition gives a Pucci inequality;
# Pucci subsolutions with growth below the critical exponent are constant (task #663)

Physics reading (hand bridge in local://swarm/r2/pulse.md sec. 7, not certified here):
static g = psi^-2 eta, H = psi(2 - e), T = D^2 H = 2 S - U with S = D^2 psi, U = D^2(psi e). tau1..tau3 are the eigenvalues
of T, M the spectral radius of S. NEC + literal A_small give tau_i >= -A M with A = 43c/3; the smoothness condition
||U|| <= kappa M (curvature varies slowly on the scalaron length) gives M <= max|tau_i| / (2 - kappa).

Clause PUC: then 0 <= tr T and every tau_i >= -eps' tr T, eps' = eps/(1 - 2 eps), eps = A/(2 - kappa) < 1/2.
Clause BAR: the radial barrier B r^alpha (B > 0) is a strict supersolution of lambda_min + eps' tr when
(alpha - 1) + eps'(alpha + 1) < 0 (radial eigenvalue B alpha(alpha-1) r^(alpha-2), tangential B alpha r^(alpha-2) twice).
Clause HAD: the Hadamard step. If m is nondecreasing on [r1, inf), and for every r2 > r >= r1
m r <= m r1 + max 0 (m r2 - m r1) * (r^alpha - r1^alpha)/(r2^alpha - r1^alpha), with m r2 <= C r2^beta, 0 < beta < alpha,
then m r = m r1 for r >= r1.
-/

namespace StaticPucci

def ClausePUC : Prop :=
  ∀ (t1 t2 t3 M A κ : ℝ), 0 ≤ A → 0 ≤ κ → κ < 1 → 0 ≤ M → A / (2 - κ) < 1 / 2 →
    -(A * M) ≤ t1 → -(A * M) ≤ t2 → -(A * M) ≤ t3 →
    (2 - κ) * M ≤ max |t1| (max |t2| |t3|) →
    0 ≤ t1 + t2 + t3 ∧
      (∀ t ∈ ({t1, t2, t3} : Set ℝ),
        -((A / (2 - κ)) / (1 - 2 * (A / (2 - κ)))) * (t1 + t2 + t3) ≤ t)

def ClauseBAR : Prop :=
  ∀ (α ε B r : ℝ), 0 ≤ ε → 0 < α → 0 < B → 0 < r → (α - 1) + ε * (α + 1) < 0 →
    B * α * (α - 1) * r ^ (α - 2) + ε * (B * α * (α - 1) * r ^ (α - 2) + 2 * (B * α * r ^ (α - 2))) < 0

def ClauseHAD : Prop :=
  ∀ (m : ℝ → ℝ) (r1 C α β : ℝ), 0 < r1 → 0 < β → β < α →
    (∀ x y, r1 ≤ x → x ≤ y → m x ≤ m y) →
    (∀ r2, r1 ≤ r2 → m r2 ≤ C * r2 ^ β) →
    (∀ r r2, r1 ≤ r → r < r2 →
      m r ≤ m r1 + max 0 (m r2 - m r1) * ((r ^ α - r1 ^ α) / (r2 ^ α - r1 ^ α))) →
    ∀ r, r1 ≤ r → m r = m r1

theorem clausePUC : ClausePUC := by
  intro t1 t2 t3 M A κ hA hκ hκ1 hM hε h1 h2 h3 hmax
  set ε := A / (2 - κ) with hεdef
  have h2k : 0 < 2 - κ := by linarith
  have hε0 : 0 ≤ ε := div_nonneg hA h2k.le
  set Ts := max |t1| (max |t2| |t3|) with hTs
  have hT1 : |t1| ≤ Ts := le_max_left _ _
  have hT2 : |t2| ≤ Ts := le_trans (le_max_left _ _) (le_max_right _ _)
  have hT3 : |t3| ≤ Ts := le_trans (le_max_right _ _) (le_max_right _ _)
  have hTs0 : 0 ≤ Ts := le_trans (abs_nonneg _) hT1
  have hAM : A * M ≤ ε * Ts := by
    have : M ≤ Ts / (2 - κ) := by rw [le_div_iff₀ h2k]; linarith
    calc A * M ≤ A * (Ts / (2 - κ)) := mul_le_mul_of_nonneg_left this hA
      _ = ε * Ts := by rw [hεdef]; ring
  have hlow1 : -(ε * Ts) ≤ t1 := by linarith
  have hlow2 : -(ε * Ts) ≤ t2 := by linarith
  have hlow3 : -(ε * Ts) ≤ t3 := by linarith
  have hεTs : ε * Ts ≤ Ts / 2 := by nlinarith
  -- trace bound
  have htr : (1 - 2 * ε) * Ts ≤ t1 + t2 + t3 := by
    have hcases : Ts = |t1| ∨ Ts = |t2| ∨ Ts = |t3| := by
      rcases max_choice |t1| (max |t2| |t3|) with h | h
      · left; rw [hTs, h]
      · right
        rcases max_choice |t2| |t3| with h' | h'
        · left; rw [hTs, h, h']
        · right; rw [hTs, h, h']
    rcases hcases with h | h | h
    · rcases le_or_gt 0 t1 with hp | hn
      · rw [abs_of_nonneg hp] at h; nlinarith [abs_le.mp hT2, abs_le.mp hT3]
      · rw [abs_of_neg hn] at h
        have : Ts = 0 := by nlinarith
        have := abs_le.mp hT1; have := abs_le.mp hT2; have := abs_le.mp hT3
        nlinarith
    · rcases le_or_gt 0 t2 with hp | hn
      · rw [abs_of_nonneg hp] at h; nlinarith [abs_le.mp hT1, abs_le.mp hT3]
      · rw [abs_of_neg hn] at h
        have : Ts = 0 := by nlinarith
        have := abs_le.mp hT1; have := abs_le.mp hT2; have := abs_le.mp hT3
        nlinarith
    · rcases le_or_gt 0 t3 with hp | hn
      · rw [abs_of_nonneg hp] at h; nlinarith [abs_le.mp hT1, abs_le.mp hT2]
      · rw [abs_of_neg hn] at h
        have : Ts = 0 := by nlinarith
        have := abs_le.mp hT1; have := abs_le.mp hT2; have := abs_le.mp hT3
        nlinarith
  have h12 : 0 < 1 - 2 * ε := by linarith
  refine ⟨by nlinarith, ?_⟩
  intro t ht
  have hlow : -(ε * Ts) ≤ t := by
    rcases ht with h | h | h
    · rw [h]; exact hlow1
    · rw [h]; exact hlow2
    · simp only [Set.mem_singleton_iff] at h; rw [h]; exact hlow3
  have hTsle : Ts ≤ (t1 + t2 + t3) / (1 - 2 * ε) := by
    rw [le_div_iff₀ h12]; linarith
  have : ε * Ts ≤ ε * ((t1 + t2 + t3) / (1 - 2 * ε)) := mul_le_mul_of_nonneg_left hTsle hε0
  have heq : ε * ((t1 + t2 + t3) / (1 - 2 * ε)) = (ε / (1 - 2 * ε)) * (t1 + t2 + t3) := by ring
  linarith

theorem clauseBAR : ClauseBAR := by
  intro α ε B r hε hα hB hr hcond
  have hp : 0 < B * α * r ^ (α - 2) := by positivity
  have heq : B * α * (α - 1) * r ^ (α - 2) + ε * (B * α * (α - 1) * r ^ (α - 2) + 2 * (B * α * r ^ (α - 2)))
      = (B * α * r ^ (α - 2)) * ((α - 1) + ε * (α + 1)) := by ring
  rw [heq]
  exact mul_neg_of_pos_of_neg hp hcond

theorem clauseHAD : ClauseHAD := by
  intro m r1 C α β hr1 hβ hβα hmono hgrow hbar r hr
  have hα : 0 < α := by linarith
  apply le_antisymm _ (hmono r1 r le_rfl hr)
  rcases eq_or_lt_of_le hr with h | h
  · rw [h]
  set D := r ^ α - r1 ^ α with hD
  have hD0 : 0 < D := by
    have := Real.rpow_lt_rpow hr1.le h hα
    linarith
  set K := |m r1| with hK
  set g : ℝ → ℝ := fun x => 2 * D * (|C| * x ^ (β - α) + K * x ^ (-α)) with hg
  have hgt : Filter.Tendsto g Filter.atTop (nhds 0) := by
    have e1 : Filter.Tendsto (fun x : ℝ => x ^ (β - α)) Filter.atTop (nhds 0) := by
      have := tendsto_rpow_neg_atTop (show 0 < α - β by linarith)
      simpa [neg_sub] using this
    have e2 : Filter.Tendsto (fun x : ℝ => x ^ (-α)) Filter.atTop (nhds 0) :=
      tendsto_rpow_neg_atTop hα
    have := ((e1.const_mul |C|).add (e2.const_mul K)).const_mul (2 * D)
    simpa [hg] using this
  have hev : ∀ᶠ x in Filter.atTop, m r - m r1 ≤ g x := by
    have hbig : ∀ᶠ x in Filter.atTop, 2 * r1 ^ α ≤ x ^ α :=
      (tendsto_rpow_atTop hα).eventually_ge_atTop (2 * r1 ^ α)
    filter_upwards [hbig, Filter.eventually_gt_atTop r] with x hx hxr
    have hx0 : 0 < x := by linarith
    have hxa : 0 < x ^ α := Real.rpow_pos_of_pos hx0 α
    have hr1a : 0 < r1 ^ α := Real.rpow_pos_of_pos hr1 α
    have hden : x ^ α / 2 ≤ x ^ α - r1 ^ α := by linarith
    have hdenpos : 0 < x ^ α - r1 ^ α := by linarith
    have hb := hbar r x hr hxr
    have hmx : m x ≤ C * x ^ β := hgrow x (by linarith)
    have hxb : 0 ≤ x ^ β := (Real.rpow_pos_of_pos hx0 β).le
    have hmax : max 0 (m x - m r1) ≤ |C| * x ^ β + K := by
      apply max_le
      · positivity
      · have : C * x ^ β ≤ |C| * x ^ β := mul_le_mul_of_nonneg_right (le_abs_self C) hxb
        have : -m r1 ≤ K := by rw [hK]; exact neg_le_abs _
        linarith
    have hfrac : D / (x ^ α - r1 ^ α) ≤ 2 * D / x ^ α := by
      rw [div_le_div_iff₀ hdenpos hxa]; nlinarith
    have hfrac0 : 0 ≤ D / (x ^ α - r1 ^ α) := div_nonneg hD0.le hdenpos.le
    have hprod : max 0 (m x - m r1) * (D / (x ^ α - r1 ^ α)) ≤ (|C| * x ^ β + K) * (2 * D / x ^ α) := by
      have hm0 : 0 ≤ max 0 (m x - m r1) := le_max_left _ _
      calc max 0 (m x - m r1) * (D / (x ^ α - r1 ^ α)) ≤ (|C| * x ^ β + K) * (D / (x ^ α - r1 ^ α)) :=
            mul_le_mul_of_nonneg_right hmax hfrac0
        _ ≤ (|C| * x ^ β + K) * (2 * D / x ^ α) := by
            apply mul_le_mul_of_nonneg_left hfrac; positivity
    have hgx : (|C| * x ^ β + K) * (2 * D / x ^ α) = g x := by
      simp only [hg]
      rw [Real.rpow_sub hx0, Real.rpow_neg hx0.le]
      field_simp
    linarith
  have hle : m r - m r1 ≤ 0 := ge_of_tendsto hgt hev
  linarith

theorem static_pucci : ClausePUC ∧ ClauseBAR ∧ ClauseHAD := ⟨clausePUC, clauseBAR, clauseHAD⟩

end StaticPucci
