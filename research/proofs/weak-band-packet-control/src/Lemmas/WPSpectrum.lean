import Lemmas.WPBase
open NormedSpace ContinuousMap Filter Set Topology
open WeakPackets
open scoped RealInnerProductSpace ComplexConjugate
noncomputable section
variable {X : Type} [TopologicalSpace X] [CompactSpace X]
private theorem line_mem (W : Submodule ℂ C(X, ℂ)) [hW : IsClosed (W : Set C(X, ℂ))]
    (A B : C(X, ℂ)) (h : ∀ᶠ t : ℝ in 𝓝 0, exp (A + t • B) ∈ W) : exp (A + B) ∈ W := by
  let q := W.mkQL.restrictScalars ℝ
  let f : ℝ → C(X, ℂ) := fun t => A + t • B
  have ha : AnalyticOnNhd ℝ (q ∘ exp ∘ f) univ := by
    intro t _
    have hf : AnalyticAt ℝ f t := analyticAt_const.add (analyticAt_id.smul analyticAt_const)
    have he : AnalyticAt ℝ exp (f t) := analyticAt_exp_of_mem_ball _ (by simp [expSeries_radius_eq_top])
    exact (q.analyticAt _).comp (he.comp hf)
  have hh : (q ∘ exp ∘ f) =ᶠ[𝓝 (0 : ℝ)] (fun _ => 0) := by
    filter_upwards [h] with t ht using (Submodule.Quotient.mk_eq_zero W).mpr ht
  have eq := congrFun (ha.eq_of_eventuallyEq (fun _ _ => analyticAt_const) hh) 1
  change Submodule.Quotient.mk (exp (A + (1 : ℝ) • B)) = 0 at eq
  simpa using (Submodule.Quotient.mk_eq_zero W).mp eq

private theorem eval_exp (A : C(X, ℂ)) (x : X) : exp A x = Complex.exp (A x) := by
  rw [Complex.exp_eq_exp_ℂ]
  exact map_exp (evalAlgHom ℂ ℂ x) (continuous_eval_const x) A
private theorem dense_char (W : Submodule ℂ C(X, ℂ)) [hW : IsClosed (W : Set C(X, ℂ))]
    (M : Submonoid C(X, ℂ)) (hm : ∀ f ∈ M, f ∈ W) (hs : ∀ f ∈ M, star f ∈ M)
    (hp : ∀ x y : X, x ≠ y → ∃ f ∈ M, f x ≠ f y) (g : C(X, ℂ)) : g ∈ W := by
  let D := StarAlgebra.adjoin ℂ (M : Set C(X, ℂ))
  have hD : D.toSubalgebra.SeparatesPoints := by
    intro x y hxy
    obtain ⟨f,hf,hne⟩ := hp x y hxy
    exact ⟨f, ⟨f, StarAlgebra.subset_adjoin ℂ _ hf, rfl⟩, hne⟩
  have hle : D.toSubalgebra.toSubmodule ≤ W := by
    unfold D
    rw [StarAlgebra.adjoin_toSubalgebra, Algebra.adjoin_eq_span, Submodule.span_le]
    have hsub : Submonoid.closure ((M : Set C(X, ℂ)) ∪ star (M : Set C(X, ℂ))) ≤ M := by
      apply Submonoid.closure_le.mpr
      rintro f (hf|hf)
      · exact hf
      · simpa using hs _ (Set.mem_star.mp hf)
    exact fun f hf => hm f (hsub hf)
  have hg : g ∈ closure (D : Set C(X, ℂ)) := by
    rw [← StarSubalgebra.topologicalClosure_coe, starSubalgebra_topologicalClosure_eq_top_of_separatesPoints D hD]
    trivial
  exact closure_minimal (show (D : Set C(X, ℂ)) ⊆ W from fun _ h => hle h) hW hg

private def phase (K : Set Event) : Event →ₗ[ℝ] C(K, ℂ) where
  toFun P := ⟨fun x => Complex.I * ((⟪P.2, x.val.2⟫ - P.1 * x.val.1 : ℝ) : ℂ), by fun_prop⟩
  map_add' P Q := by
    ext x : 1
    simp [inner_add_left]
    ring
  map_smul' t P := by
    ext x : 1
    simp [real_inner_smul_left, Complex.real_smul]
    ring

private theorem wave_eq (K : Set Event) [CompactSpace K] (P : Event) :
    wave K P = exp (phase K P) := by
  ext x : 1
  rw [eval_exp]
  rfl

private def waves (K : Set Event) [CompactSpace K] : Submonoid C(K, ℂ) where
  carrier := Set.range (wave K)
  one_mem' := ⟨0, by rw [wave_eq, map_zero, exp_zero]⟩
  mul_mem' := by
    rintro _ _ ⟨P, rfl⟩ ⟨Q, rfl⟩
    exact ⟨P + Q, by rw [wave_eq, map_add, exp_add_of_commute (Commute.all _ _), wave_eq, wave_eq]⟩

private theorem wave_star (K : Set Event) (P : Event) : wave K (-P) = star (wave K P) := by
  ext x : 1
  change carrier (-P) x.val = conj (carrier P x.val)
  simp [carrier, ← Complex.exp_conj]
  congr 1
  ring

private theorem wave_sep (x y : Event) (hxy : x ≠ y) : ∃ P, carrier P x ≠ carrier P y := by
  let d := x - y
  let b := ⟪d.2,d.2⟫ + d.1 ^ 2
  have hb : b ≠ 0 := by
    unfold b
    rw [real_inner_self_eq_norm_sq]
    intro h
    apply hxy
    apply sub_eq_zero.mp
    have h₁ : d.1 = 0 := by nlinarith [sq_nonneg ‖d.2‖]
    have h₂ : ‖d.2‖ = 0 := by nlinarith [sq_nonneg d.1]
    exact Prod.ext h₁ (norm_eq_zero.mp h₂)
  let P : Event := (Real.pi / b) • (-d.1, d.2)
  have hd : (⟪P.2, x.2⟫ - P.1 * x.1) - (⟪P.2, y.2⟫ - P.1 * y.1) = Real.pi := by
    calc
      _ = Real.pi / b * (⟪d.2,d.2⟫ + d.1 ^ 2) := by
        simp only [P, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, real_inner_smul_left,
          d, Prod.fst_sub, Prod.snd_sub, inner_sub_right]
        ring
      _ = _ := div_mul_cancel₀ _ hb
  refine ⟨P, fun he => ?_⟩
  have hr : carrier P x / carrier P y = -1 := by
    unfold carrier
    rw [← Complex.exp_sub, ← mul_sub, ← Complex.ofReal_sub, hd, mul_comm, Complex.exp_pi_mul_I]
  rw [he, div_self (show carrier P y ≠ 0 from Complex.exp_ne_zero _)] at hr
  norm_num at hr

theorem wpSpectrum (K S : Set Event) [CompactSpace K] (hS : IsOpen S) (hs : S.Nonempty)
    (W : Submodule ℂ C(K, ℂ)) (hc : IsClosed (W : Set C(K, ℂ)))
    (hw : ∀ P ∈ S, wave K P ∈ W) (f : C(K, ℂ)) : f ∈ W := by
  letI := hc
  obtain ⟨P, hP⟩ := hs
  apply dense_char W (waves K) _ _ _ f
  · rintro _ ⟨R, rfl⟩
    have hn : ∀ᶠ t : ℝ in 𝓝 0, P + t • (R - P) ∈ S := by
      have h : Continuous (fun t : ℝ => P + t • (R - P)) := by fun_prop
      exact (h.tendsto 0).eventually (hS.mem_nhds (by simpa using hP))
    have ha : ∀ᶠ t : ℝ in 𝓝 0, exp (phase K P + t • phase K (R - P)) ∈ W := by
      filter_upwards [hn] with t ht
      simpa only [wave_eq, map_add, map_smul] using hw _ ht
    simpa only [← map_add, add_sub_cancel, wave_eq] using line_mem W _ _ ha
  · rintro _ ⟨Q, rfl⟩
    exact ⟨-Q, wave_star K Q⟩
  · intro x y hxy
    obtain ⟨Q, hQ⟩ := wave_sep x.val y.val (mt Subtype.ext hxy)
    exact ⟨wave K Q, ⟨Q, rfl⟩, hQ⟩

end
