import Lemmas.ExtSplice
import Lemmas.ExtTailPhase
open MetricExteriorBridge Set Filter Topology MeasureTheory
set_option maxHeartbeats 1000000 in
theorem ExtBypass {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) (compactK : IsCompact K) {n : Space} (hn : ‖n‖ = 1) (a : ℝ) : IsLeast {u | ∃ c, Route g U n a u c ∧ ∀ r, c r ∉ K} a := by

  constructor
  · obtain ⟨R,hR⟩ := compactK.exists_bound_of_continuousOn (f := fun p : Event => p.2) continuous_snd.continuousOn
    haveI : Fact (Module.finrank ℝ Space = 2+1) := ⟨by simp [Space]⟩
    have nz : n ≠ 0 := by intro hz; simp [hz] at hn
    let O := (Submodule.span ℝ ({n} : Set Space))ᗮ
    have dimO : Module.finrank ℝ O = 2 := Submodule.finrank_orthogonal_span_singleton (𝕜 := ℝ) (n := 2) nz
    obtain ⟨v,hv⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := ℝ) (M := O)).mp (by omega)
    have hnv : ‖(v : Space)‖ ≠ 0 := norm_ne_zero_iff.mpr (fun h => hv (Subtype.ext h))
    let X : Space := ((|R|+1) / ‖(v : Space)‖) • (v : Space)
    have hX : ‖X‖ = |R|+1 := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity : 0 ≤ (|R|+1) / ‖(v : Space)‖)]
      field_simp
    have perp : inner ℝ n X = 0 := by
      simp [X,real_inner_smul_right,Submodule.mem_orthogonal_singleton_iff_inner_right.mp v.property]
    let c := fun r : ℝ => ((a+r, X+r • n) : Event)
    have avoid (r : ℝ) : c r ∉ K := by
      intro hk
      have bound := hR (c r) hk
      change ‖X+r • n‖ ≤ R at bound
      have sq := norm_add_sq_real X (r • n)
      rw [real_inner_smul_right, real_inner_comm n X, perp, hX] at sq
      have low : |R|+1 ≤ ‖X+r • n‖ := by
        apply (sq_le_sq₀ (by positivity) (norm_nonneg _)).1
        nlinarith only [sq, sq_nonneg ‖r • n‖]
      linarith only [low,bound,le_abs_self R]
    refine ⟨c,?_,avoid⟩
    have ph : phase n (a,X) = a := by simp [phase,perp]
    rw [← ph]
    apply extRouteOfEnds hn (p := (a,X)) (q := (a,X)) (b := 0) (e := 0)
    · intro s t hst
      have hA := (LipschitzWith.const a).add (LipschitzWith.id (α := ℝ))
      let N := (ContinuousLinearMap.id ℝ ℝ).smulRight n
      have hB := (LipschitzWith.const X).add N.lipschitzWith
      refine ⟨hst, (hA.prodMk hB).lipschitzOnWith.absolutelyContinuousOnInterval,?_⟩
      filter_upwards with r
      change ∃ v, HasDerivAt c v r ∧ _
      refine ⟨(1,n), ?_, extFlatVelocity K met flat (avoid r) n hn.le⟩
      simpa [c] using ((hasDerivAt_id r).const_add a).prodMk (((hasDerivAt_id r).smul_const n).const_add X)
    · intro r hr; simp [c]
    · intro r hr; simp [c]
  · rintro u ⟨c,hr,hout⟩
    have h := ExtTailPhase K met flat hn hr 0
    exact (h.1 (fun r _ => hout r)).trans (h.2 (fun r _ => hout r))
