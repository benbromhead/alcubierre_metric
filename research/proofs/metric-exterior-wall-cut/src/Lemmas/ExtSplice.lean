import Lemmas.ExtCone
open MetricExteriorBridge Set Filter Topology MeasureTheory
private def clampR (s t r : ℝ) := max s (min t r)
private theorem clampLip (s t : ℝ) : LipschitzWith 1 (clampR s t) := by
  simpa only [LipschitzWith, clampR, id_eq, Function.const_apply, zero_le, max_eq_right, max_self] using (LipschitzWith.const s).max ((LipschitzWith.const t).min (LipschitzWith.id (α := ℝ)))
private theorem clampAC {c : ℝ → Event} {s t : ℝ} (hst : s ≤ t) (h : AbsolutelyContinuousOnInterval c s t) (a b : ℝ) : AbsolutelyContinuousOnInterval (fun r => c (clampR s t r)) a b := by
  rw [absolutelyContinuousOnInterval_iff] at h ⊢
  intro ε hε
  obtain ⟨δ,hδ,H⟩ := h ε hε
  refine ⟨δ,hδ,?_⟩
  rintro ⟨k,E⟩ hE hsum
  let F : ℕ → ℝ × ℝ := fun i => (clampR s t (E i).1, clampR s t (E i).2)
  apply H (k,F)
  · refine ⟨?_,hE.2.mono ?_⟩
    · intro i hi
      simp [F, clampR, uIcc_of_le hst,hst]
    · intro i z hz
      change min (clampR s t (E i).1) (clampR s t (E i).2) < z ∧ z ≤ max (clampR s t (E i).1) (clampR s t (E i).2) at hz
      change min (E i).1 (E i).2 < z ∧ z ≤ max (E i).1 (E i).2
      unfold clampR at hz
      grind [le_min_iff, max_le_iff, min_lt_iff, lt_max_iff]
  · apply lt_of_le_of_lt _ hsum
    apply Finset.sum_le_sum
    intro i hi
    simpa [F] using (clampLip s t).dist_le_mul (E i).1 (E i).2
private theorem radialLim (n X : Space) (hn : ‖n‖ = 1) :
    Tendsto (fun r : ℝ => ‖X + r • n‖ - r) atTop (𝓝 (inner ℝ n X)) ∧
    Tendsto (fun r : ℝ => ‖X + r • n‖⁻¹ • (X + r • n)) atTop (𝓝 n) := by
  let f := fun r : ℝ => n + r • X
  have df : HasDerivAt f X 0 := by simpa [f] using ((hasDerivAt_id (0:ℝ)).smul_const X).const_add n
  have f0 : f 0 = n := by simp [f]
  have dn : HasDerivAt (fun r => ‖f r‖) (inner ℝ n X) 0 := by
    have hsq := df.norm_sq
    have hs := hsq.sqrt (by simp [f0,hn])
    simpa [Real.sqrt_sq (norm_nonneg _), f0, hn] using hs
  have hinv : Tendsto (fun r : ℝ => r⁻¹) atTop (𝓝[≠] 0) :=
    tendsto_inv_atTop_nhdsGT_zero.mono_right (nhdsWithin_mono _ (by intro x hx; exact ne_of_gt hx))
  have scaled (r : ℝ) (hr : 0 < r) : X + r • n = r • f r⁻¹ := by
    simp [f, smul_add, smul_smul, hr.ne', add_comm]
  constructor
  · apply (dn.tendsto_slope.comp hinv).congr'
    filter_upwards [eventually_gt_atTop (0:ℝ)] with r hr
    simp only [Function.comp_apply, slope_def_field, sub_zero, div_inv_eq_mul, f0, hn]
    rw [scaled r hr, norm_smul_of_nonneg hr.le]; ring
  · have hf : Tendsto (fun r : ℝ => f r⁻¹) atTop (𝓝 n) := by
      simpa only [Function.comp_def, f0] using df.continuousAt.tendsto.comp (tendsto_inv_atTop_zero (𝕜 := ℝ))
    have hnorm := (hf.norm.inv₀ (by rw [hn]; norm_num)).smul hf
    simp only [hn, inv_one, one_smul] at hnorm
    apply hnorm.congr'
    filter_upwards [eventually_gt_atTop (0:ℝ)] with r hr
    rw [scaled r hr, norm_smul_of_nonneg hr.le, mul_inv_rev, smul_smul]
    congr 1
    field_simp

theorem extRouteOfEnds {g : Tensor} {U : Event → Event} {c : ℝ → Event} {n : Space} (hn : ‖n‖ = 1)
    (hseg : ∀ a b, a ≤ b → Segment g U false c a b) (p q : Event) (b e : ℝ)
    (left : ∀ r ≤ b, c r = (p.1 - (b-r), p.2 + (b-r) • (-n)))
    (right : ∀ r ≥ e, c r = (q.1 + (r-e), q.2 + (r-e) • n)) : Route g U n (phase n p) (phase n q) c := by
  have L : Tendsto (fun r : ℝ => b-r) atBot atTop := by
    simpa [sub_eq_add_neg,add_comm] using (tendsto_neg_atBot_atTop (G := ℝ)).atTop_add (tendsto_const_nhds (x := b))
  have R : Tendsto (fun r : ℝ => r-e) atTop atTop := by
    simpa [sub_eq_add_neg] using (tendsto_id : Tendsto id atTop (atTop : Filter ℝ)).atTop_add (tendsto_const_nhds (x := -e))
  obtain ⟨lp,ld⟩ := radialLim (-n) p.2 (by simpa using hn)
  obtain ⟨rp,rd⟩ := radialLim n q.2 hn
  refine ⟨hseg, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply (tendsto_id.atBot_add (tendsto_const_nhds (x := p.1-b))).congr'
    filter_upwards [eventually_le_atBot b] with r hr
    rw [left r hr]; dsimp; ring
  · have h := (tendsto_const_nhds (x := p.1)).add (lp.comp L)
    rw [inner_neg_left, ← sub_eq_add_neg] at h
    apply h.congr'
    filter_upwards [eventually_le_atBot b] with r hr
    rw [left r hr]; dsimp; ring
  · apply (ld.comp L).congr'
    filter_upwards [eventually_le_atBot b] with r hr
    rw [left r hr]; rfl
  · apply (tendsto_id.atTop_add (tendsto_const_nhds (x := q.1-e))).congr'
    filter_upwards [eventually_ge_atTop e] with r hr
    rw [right r hr]; dsimp; ring
  · apply ((tendsto_const_nhds (x := q.1)).sub (rp.comp R)).congr'
    filter_upwards [eventually_ge_atTop e] with r hr
    rw [right r hr]; dsimp; ring
  · apply (rd.comp R).congr'
    filter_upwards [eventually_ge_atTop e] with r hr
    rw [right r hr]; rfl

theorem extFlatVelocity {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U)
    (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) {p : Event} (hp : p ∉ K) (n : Space) (hn : ‖n‖ ≤ 1) :
    g p (1,n) (1,n) ≤ 0 ∧ g p (1,n) (U p) ≤ 0 := by
  obtain ⟨he,hu⟩ := flat p hp
  have hm := met.timelike p
  rw [he] at hm
  simp only [eta, real_inner_self_eq_norm_sq] at hm
  have ht : ‖(U p).2‖ ≤ (U p).1 := by nlinarith [norm_nonneg (U p).2]
  rw [he,he]; simp only [eta, one_mul, real_inner_self_eq_norm_sq]
  constructor
  · nlinarith [sq_nonneg (‖n‖-1), mul_nonneg (sub_nonneg.mpr hn) (show 0 ≤ 1+‖n‖ by positivity)]
  · linarith [(real_inner_le_norm n (U p).2).trans (mul_le_of_le_one_left (norm_nonneg _) hn)]

theorem extWaitSplice {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U)
    (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) {n : Space} (hn : ‖n‖ = 1)
    {p q : Event} (hJ : J g U p q) (w : ℝ) (hw : 0 ≤ w)
    (hin : ∀ z ≤ p.1-w, ray n (p.1-w,p.2) z ∉ K)
    (hwait : ∀ z, p.1-w < z → z < p.1 → (z,p.2) ∉ K)
    (hout : ∀ z ≥ q.1, ray n q z ∉ K) : ∃ d, Route g U n (phase n (p.1-w,p.2)) (phase n q) d := by
  obtain ⟨c,s,t,h,hp,hq⟩ := hJ
  let A := fun r : ℝ => min (r-s) 0 + max (r-t) 0
  let B := fun r : ℝ => min (r-s+w) 0 + max (r-t) 0
  let d := fun r : ℝ => c (clampR s t r) + ((A r, B r • n) : Event)
  let inc := fun r : ℝ => (p.1 + (r-s), p.2 + (r-s+w) • n)
  let vert := fun r : ℝ => (p.1 + (r-s), p.2)
  let out := fun r : ℝ => (q.1 + (r-t), q.2 + (r-t) • n)
  have hst := h.1
  have li {r} (hr : r ≤ s-w) : d r = inc r := by
    have rs : r ≤ s := by linarith
    apply Prod.ext <;>
    simp [d, inc, A, B, clampR, min_eq_right (rs.trans hst), max_eq_left rs, hp, min_eq_left (sub_nonpos.mpr rs), min_eq_left (show r-s+w ≤ 0 by linarith), max_eq_right (sub_nonpos.mpr (rs.trans hst))]
  have lv {r} (hr : s-w ≤ r) (hr' : r ≤ s) : d r = vert r := by
    apply Prod.ext <;>
    simp [d, vert, A, B, clampR, min_eq_right (hr'.trans hst), max_eq_left hr', hp, min_eq_left (sub_nonpos.mpr hr'), min_eq_right (show 0 ≤ r-s+w by linarith), max_eq_right (sub_nonpos.mpr (hr'.trans hst))]
  have mid {r} (rs : s ≤ r) (rt : r ≤ t) : d r = c r := by
    simp [d,A,B,clampR,min_eq_right rt,max_eq_right rs,min_eq_right (sub_nonneg.mpr rs),min_eq_right (show 0 ≤ r-s+w by linarith),max_eq_right (sub_nonpos.mpr rt)]
  have ro {r} (rt : t ≤ r) : d r = out r := by
    apply Prod.ext <;>
    simp [d,out,A,B,clampR,min_eq_left rt,max_eq_right hst,hq,min_eq_right (sub_nonneg.mpr (hst.trans rt)),min_eq_right (show 0 ≤ r-s+w by linarith),max_eq_left (sub_nonneg.mpr rt)]
  refine ⟨d,extRouteOfEnds hn ?_ (p.1-w,p.2) q (s-w) t ?_ ?_⟩
  · intro a b hab
    refine ⟨hab,?_,?_⟩
    · have lip (u : ℝ) : LipschitzWith 1 (fun r : ℝ => r-u) := by
        simpa [id_def,Function.const_def] using (LipschitzWith.id (α := ℝ)).sub (LipschitzWith.const u)
      have lipB : LipschitzWith (1+1) B := by
        simpa [B,sub_eq_add_neg,add_assoc,add_comm,add_left_comm,Function.const_def] using ((lip (s-w)).min (LipschitzWith.const 0)).add ((lip t).max (LipschitzWith.const 0))
      have lipA : LipschitzWith (1+1) A := by
        simpa [A,Function.const_def] using ((lip s).min (LipschitzWith.const 0)).add ((lip t).max (LipschitzWith.const 0))
      let N := (ContinuousLinearMap.id ℝ ℝ).smulRight n
      have lipN := N.lipschitzWith.comp lipB
      exact (clampAC hst h.2.1 a b).add ((lipA.prodMk lipN).lipschitzOnWith.absolutelyContinuousOnInterval)
    · apply (ae_restrict_iff' measurableSet_Ioo).2
      have aeH := (ae_restrict_iff' measurableSet_Ioo).1 h.2.2
      filter_upwards [aeH,volume.ae_ne (s-w), volume.ae_ne s, volume.ae_ne t] with r hder h₁ h₂ h₃
      intro _
      rcases lt_or_gt_of_ne h₁ with rl|rl
      · have eq : d =ᶠ[𝓝 r] inc := (eventually_lt_nhds rl).mono (fun _ z => li z.le)
        have drv : HasDerivAt inc (1,n) r := by
          dsimp [inc]; convert (((hasDerivAt_id r).sub_const s).const_add p.1).prodMk (((((hasDerivAt_id r).sub_const s).add_const w).smul_const n).const_add p.2) using 1 <;> simp
        have outside := hin (p.1+(r-s)) (by linarith)
        have eqp : d r = ray n (p.1-w,p.2) (p.1+(r-s)) := by rw [eq.eq_of_nhds]; simp [inc,ray]
        exact ⟨_,eq.hasDerivAt_iff.2 drv,extFlatVelocity K met flat (eqp ▸ outside) n hn.le⟩
      · rcases lt_or_gt_of_ne h₂ with rs|rs
        · have eq : d =ᶠ[𝓝 r] vert := ((eventually_gt_nhds rl).and (eventually_lt_nhds rs)).mono (fun _ z => lv z.1.le z.2.le)
          have drv : HasDerivAt vert (1,0) r := (((hasDerivAt_id r).sub_const s).const_add p.1).prodMk (hasDerivAt_const r p.2)
          have outside : vert r ∉ K := hwait (p.1+(r-s)) (by linarith) (by linarith)
          exact ⟨_,eq.hasDerivAt_iff.2 drv, extFlatVelocity K met flat (eq.eq_of_nhds ▸ outside) 0 (by simp)⟩
        · rcases lt_or_gt_of_ne h₃ with rt|rt
          · have eq : d =ᶠ[𝓝 r] c := ((eventually_gt_nhds rs).and (eventually_lt_nhds rt)).mono (fun _ z => mid z.1.le z.2.le)
            obtain ⟨v,hv,hc⟩ := hder ⟨rs,rt⟩
            exact ⟨v,eq.hasDerivAt_iff.2 hv,eq.eq_of_nhds ▸ hc⟩
          · have eq : d =ᶠ[𝓝 r] out := (eventually_gt_nhds rt).mono (fun _ z => ro z.le)
            have drv : HasDerivAt out (1,n) r := by
              dsimp [out]; convert (((hasDerivAt_id r).sub_const t).const_add q.1).prodMk ((((hasDerivAt_id r).sub_const t).smul_const n).const_add q.2) using 1 <;> simp
            have outside := hout (q.1+(r-t)) (by linarith)
            have eqp : d r = ray n q (q.1+(r-t)) := by rw [eq.eq_of_nhds]; simp [out,ray]
            exact ⟨_,eq.hasDerivAt_iff.2 drv,extFlatVelocity K met flat (eqp ▸ outside) n hn.le⟩
  · intro r hr; rw [li hr]; dsimp [inc]; congr 1
    · ring
    · rw [smul_neg,← neg_smul]; congr 2 <;> ring
  · exact fun r hr => ro hr
theorem ExtSplice {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) {n : Space} (hn : ‖n‖ = 1) {p q : Event} (hJ : J g U p q) (hin : ∀ t ≤ p.1, ray n p t ∉ K) (hout : ∀ t ≥ q.1, ray n q t ∉ K) : ∃ c, Route g U n (phase n p) (phase n q) c := by

  simpa using extWaitSplice K met flat hn hJ 0 le_rfl (by simpa using hin) (by intros; linarith) hout
