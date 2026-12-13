import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.Linear
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

open Filter Set Topology

theorem compact_launch_pole_endpoint
    (D : ℂ × ℂ → ℂ) (hD : AnalyticOnNhd ℂ D univ)
    (z : ℂ) (hz : z ≠ 0) (p : ℝ → ℂ) (x₀ : ℝ) (hp : ContinuousAt p x₀)
    (hband : ∀ᶠ x in 𝓝 x₀, p x ^ 2 + (x : ℂ) ^ 2 = z ∧ D (p x, (x : ℂ)) = 0) :
    (∀ a b : ℂ, a ^ 2 + b ^ 2 = z → D (a, b) = 0) ∧
    (∀ r : ℂ, r ^ 2 = z → D (0, r) = 0) := by
  let chart : ℂ → ℂ × ℂ := fun q => ((q + z / q) / 2, (q - z / q) / (2 * Complex.I))
  have recover (a b : ℂ) (h : a ^ 2 + b ^ 2 = z) :
      a + Complex.I * b ≠ 0 ∧ chart (a + Complex.I * b) = (a, b) := by
    have he : (a - Complex.I * b) * (a + Complex.I * b) = z := by
      linear_combination h - b ^ 2 * Complex.I_sq
    have hn : a + Complex.I * b ≠ 0 := by
      intro hq
      rw [hq, mul_zero] at he
      exact hz he.symm
    refine ⟨hn, ?_⟩
    dsimp only [chart]
    rw [(div_eq_iff hn).mpr he.symm]
    apply Prod.ext
    · dsimp; ring
    · dsimp; field_simp [Complex.I_ne_zero]; ring
  have ha : AnalyticOnNhd ℂ (D ∘ chart) {0}ᶜ := by
    intro q hq
    have hq' : q ≠ 0 := hq
    have hi : AnalyticAt ℂ (fun u : ℂ => u) q := analyticAt_id
    have hzq : AnalyticAt ℂ (fun u : ℂ => z / u) q := analyticAt_const.div hi hq'
    have hc : AnalyticAt ℂ chart q := by
      exact ((hi.add hzq).div analyticAt_const (by norm_num : (2 : ℂ) ≠ 0)).prod
        ((hi.sub hzq).div analyticAt_const (mul_ne_zero (by norm_num) Complex.I_ne_zero))
    exact (hD _ (mem_univ _)).comp hc
  let arc : ℝ → ℂ := fun x => p x + Complex.I * (x : ℂ)
  have hc : ContinuousAt arc x₀ := hp.add (continuousAt_const.mul Complex.continuous_ofReal.continuousAt)
  have h0 := recover _ _ hband.self_of_nhds.1
  have ht : Tendsto arc (𝓝[≠] x₀) (𝓝[≠] (arc x₀)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨hc.tendsto.mono_left nhdsWithin_le_nhds, ?_⟩
    filter_upwards [self_mem_nhdsWithin, hband.filter_mono nhdsWithin_le_nhds] with x hx he
    change arc x ≠ arc x₀
    intro heq
    have hh : (p x, (x : ℂ)) = (p x₀, (x₀ : ℂ)) :=
      (recover _ _ he.1).2.symm.trans ((congrArg chart heq).trans h0.2)
    exact hx (Complex.ofReal_injective (congrArg Prod.snd hh))
  have hf : ∃ᶠ q in 𝓝[≠] (arc x₀), (D ∘ chart) q = 0 := by
    apply ht.frequently
    apply Eventually.frequently
    filter_upwards [hband.filter_mono nhdsWithin_le_nhds] with x he
    change D (chart (p x + Complex.I * (x : ℂ))) = 0
    rw [(recover _ _ he.1).2, he.2]
  have hrank : 1 < Module.rank ℝ ℂ :=
    Module.one_lt_rank_of_one_lt_finrank (by rw [Complex.finrank_real_complex]; decide)
  have hu : IsPreconnected ({0}ᶜ : Set ℂ) :=
    (isConnected_compl_singleton_of_one_lt_rank hrank (0 : ℂ)).isPreconnected
  have hall := ha.eqOn_of_preconnected_of_frequently_eq analyticOnNhd_const hu h0.1 hf
  have main (a b : ℂ) (hab : a ^ 2 + b ^ 2 = z) : D (a,b) = 0 := by
    obtain ⟨hne, heq⟩ := recover a b hab
    exact (congrArg D heq).symm.trans (hall hne)
  exact ⟨main, fun r hr => main 0 r (by simpa using hr)⟩
