import Mathlib

open Real MeasureTheory

noncomputable section
namespace XiComplete

/-! ### Null geodesic completeness of `g = (R - ρ)⁻² η` on `D_ρ = {X > 0, X² - T² > ρ²}`
Cartesian Minkowski coordinates `x = (T, X, Y, Z)`, `η = diag(-1, 1, 1, 1)`, Rindler radius
`R = √(X² - T²)`. The metric `g = Ω² η`, `Ω = 1/(R - ρ)`, is (up to a constant factor, which does
not change geodesics) the chart metric `c[-(1 + ρ e^ξ)² dt² + dξ² + e^{2ξ}(dy² + dz²)]` of task #117
(`T = (e^{-ξ} + ρ) sinh t`, `X = (e^{-ξ} + ρ) cosh t`, `Y = y`, `Z = z`). -/

abbrev Pt := Fin 4 → ℝ

/-- Minkowski product `η(v, w) = -v⁰w⁰ + v¹w¹ + v²w² + v³w³`. -/
def eta (v w : Pt) : ℝ := -(v 0 * w 0) + v 1 * w 1 + v 2 * w 2 + v 3 * w 3

/-- Rindler radius `R = √(X² - T²)`. -/
def Rr (p : Pt) : ℝ := Real.sqrt (p 1 ^ 2 - p 0 ^ 2)

/-- The region `D_ρ = {X > 0, X² - T² > ρ²}`. -/
def Dom (ρ : ℝ) : Set Pt := {p | 0 < p 1 ∧ ρ ^ 2 < p 1 ^ 2 - p 0 ^ 2}

/-- `φ_a = ∂_a ln Ω` for `Ω = 1/(R - ρ)`: `φ_T = T/(R(R - ρ))`, `φ_X = -X/(R(R - ρ))`, `φ_Y = φ_Z = 0`. -/
def dphi (ρ : ℝ) (p : Pt) : Pt :=
  ![p 0 / (Rr p * (Rr p - ρ)), -(p 1 / (Rr p * (Rr p - ρ))), 0, 0]

/-- `η^{ab} φ_b`. -/
def raise (φ : Pt) : Pt := ![-(φ 0), φ 1, φ 2, φ 3]

/-- `x` (with velocity `V`) is a geodesic of `Ω² η` inside `D_ρ`, defined for every real value of the
affine parameter: `ẍ^a = -Γ^a_{bc} ẋ^b ẋ^c` with the conformally flat Christoffel symbols
`Γ^a_{bc} = δ^a_b φ_c + δ^a_c φ_b - η_{bc} η^{ad} φ_d`, i.e.
`ẍ^a = -2 (φ_b ẋ^b) ẋ^a + η(ẋ, ẋ) η^{ad} φ_d`. -/
def IsCompleteGeod (ρ : ℝ) (x V : ℝ → Pt) : Prop :=
  ∀ l : ℝ, x l ∈ Dom ρ ∧ ∀ a : Fin 4,
    HasDerivAt (fun s => x s a) (V l a) l ∧
    HasDerivAt (fun s => V s a)
      (-2 * (∑ b, dphi ρ (x l) b * V l b) * V l a + eta (V l) (V l) * raise (dphi ρ (x l)) a) l

/-- The witness profile along the null line `T = s, X = X₀, Y = s, Z = 0`: `u(s) = √(X₀² - s²) - ρ`
(`= R - ρ`), on `|s| < √(X₀² - ρ²)`. -/
def uW (ρ X₀ : ℝ) (s : ℝ) : ℝ := Real.sqrt (X₀ ^ 2 - s ^ 2) - ρ


/-! ### Proof -/

/-- `X² - T²` along the line `p + s w`. -/
def qf (p w : Pt) (s : ℝ) : ℝ := (p 1 + s * w 1) ^ 2 - (p 0 + s * w 0) ^ 2

/-- `u = R - ρ` along the line. -/
def uf (ρ : ℝ) (p w : Pt) (s : ℝ) : ℝ := Real.sqrt (qf p w s) - ρ

/-- The affine-length density `1/u²`. -/
def ff (ρ : ℝ) (p w : Pt) (s : ℝ) : ℝ := 1 / uf ρ p w s ^ 2

/-- Parameters of the line inside `D_ρ`. -/
def Iset (ρ : ℝ) (p w : Pt) : Set ℝ := {s | ρ ^ 2 < qf p w s}

lemma qf_eq (p w : Pt) (s : ℝ) : qf p w s = (p 1 ^ 2 - p 0 ^ 2) + 2 * (p 1 * w 1 - p 0 * w 0) * s
    - (w 0 ^ 2 - w 1 ^ 2) * s ^ 2 := by unfold qf; ring

lemma C_nonneg {w : Pt} (hw : eta w w = 0) : 0 ≤ w 0 ^ 2 - w 1 ^ 2 := by
  unfold eta at hw; nlinarith [sq_nonneg (w 2), sq_nonneg (w 3)]

lemma qf_neg (p w : Pt) (s : ℝ) : qf p (-w) s = qf p w (-s) := by
  unfold qf; simp only [Pi.neg_apply]; ring

/-- Concavity of `q` along the line. -/
lemma qf_concave (p w : Pt) {s r t : ℝ} :
    (t - s) * qf p w r = (t - r) * qf p w s + (r - s) * qf p w t
      + (w 0 ^ 2 - w 1 ^ 2) * (r - s) * (t - r) * (t - s) := by
  simp only [qf_eq]; ring

lemma iset_ordConnected {ρ : ℝ} {p w : Pt} (hw : eta w w = 0) : (Iset ρ p w).OrdConnected := by
  refine ⟨fun s hs t ht r hr => ?_⟩
  simp only [Iset, Set.mem_ofPred_eq] at hs ht ⊢
  rcases hr with ⟨h1, h2⟩
  rcases eq_or_lt_of_le h1 with h | h1
  · subst h; exact hs
  have hC := C_nonneg hw
  have key := qf_concave p w (s := s) (r := r) (t := t)
  have hts : 0 < t - s := by linarith [h2]
  have : 0 ≤ (w 0 ^ 2 - w 1 ^ 2) * (r - s) * (t - r) * (t - s) := by
    apply mul_nonneg; apply mul_nonneg; apply mul_nonneg hC; linarith; linarith; linarith
  nlinarith [mul_le_mul_of_nonneg_left hs.le (show 0 ≤ t - r by linarith),
    mul_le_mul_of_nonneg_left ht.le (show 0 ≤ r - s by linarith)]

lemma qf_cont (p w : Pt) : Continuous (qf p w) := by unfold qf; fun_prop

lemma iset_open (ρ : ℝ) (p w : Pt) : IsOpen (Iset ρ p w) :=
  isOpen_lt continuous_const (qf_cont p w)

lemma zero_mem_iset {ρ : ℝ} {p w : Pt} (hp : p ∈ Dom ρ) : (0 : ℝ) ∈ Iset ρ p w := by
  simp only [Iset, Set.mem_ofPred_eq, qf]; simp only [zero_mul, add_zero]; exact hp.2

lemma sqrt_gt {ρ q : ℝ} (hρ : 0 < ρ) (hq : ρ ^ 2 < q) : ρ < Real.sqrt q := by
  rw [show ρ = Real.sqrt (ρ ^ 2) by rw [Real.sqrt_sq hρ.le]]
  exact Real.sqrt_lt_sqrt (by positivity) hq

lemma uf_pos {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} {s : ℝ} (hs : s ∈ Iset ρ p w) : 0 < uf ρ p w s := by
  unfold uf; linarith [sqrt_gt hρ hs]

/-- `u ≤ (q - ρ²)/(2ρ)` and `u² ≤ q`. -/
lemma uf_le {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} {s : ℝ} (hs : s ∈ Iset ρ p w) :
    uf ρ p w s ≤ (qf p w s - ρ ^ 2) / (2 * ρ) ∧ uf ρ p w s ^ 2 ≤ qf p w s := by
  have h1 := sqrt_gt hρ hs
  have hq : 0 ≤ qf p w s := by
    have h := hs; simp only [Iset, Set.mem_ofPred_eq] at h; nlinarith [sq_nonneg ρ]
  have h2 := Real.sq_sqrt hq
  unfold uf
  constructor
  · rw [le_div_iff₀ (by positivity)]; nlinarith
  · nlinarith

/-- The `X`-coordinate stays positive on the parameter interval. -/
lemma X_pos {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hp : p ∈ Dom ρ) (hw : eta w w = 0) {s : ℝ}
    (hs : s ∈ Iset ρ p w) : 0 < p 1 + s * w 1 := by
  by_contra hneg
  push_neg at hneg
  have hc : Continuous (fun t : ℝ => p 1 + t * w 1) := by fun_prop
  have hconn := iset_ordConnected (ρ := ρ) (p := p) hw
  have h0 := zero_mem_iset (w := w) hp
  have hne : ∀ t ∈ Set.uIcc 0 s, p 1 + t * w 1 ≠ 0 := by
    intro t ht heq
    have htI : t ∈ Iset ρ p w := Set.OrdConnected.uIcc_subset hconn h0 hs ht
    simp only [Iset, Set.mem_ofPred_eq, qf] at htI
    rw [heq] at htI; nlinarith [sq_nonneg (p 0 + t * w 0)]
  have := intermediate_value_uIcc (a := (0:ℝ)) (b := s) hc.continuousOn
  have hmem : (0 : ℝ) ∈ Set.uIcc (p 1 + 0 * w 1) (p 1 + s * w 1) := by
    simp only [zero_mul, add_zero]; rw [Set.mem_uIcc]; right; exact ⟨hneg, hp.1.le⟩
  obtain ⟨t, ht, hteq⟩ := this hmem
  exact hne t ht hteq


lemma uf_cont (ρ : ℝ) (p w : Pt) : Continuous (uf ρ p w) := by
  unfold uf; exact (Real.continuous_sqrt.comp (qf_cont p w)).sub continuous_const

lemma ff_contOn {ρ : ℝ} (hρ : 0 < ρ) (p w : Pt) : ContinuousOn (ff ρ p w) (Iset ρ p w) := by
  unfold ff
  apply ContinuousOn.div continuousOn_const ((uf_cont ρ p w).pow 2).continuousOn
  intro s hs; exact (pow_pos (uf_pos hρ hs) 2).ne'

lemma ff_pos {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} {s : ℝ} (hs : s ∈ Iset ρ p w) : 0 < ff ρ p w s := by
  unfold ff; have := uf_pos hρ hs; positivity

/-- Affine length from parameter `0` to `s`. -/
def FF (ρ : ℝ) (p w : Pt) (s : ℝ) : ℝ := ∫ t in (0:ℝ)..s, ff ρ p w t

lemma ff_ii {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hw : eta w w = 0) {a b : ℝ} (ha : a ∈ Iset ρ p w)
    (hb : b ∈ Iset ρ p w) : IntervalIntegrable (ff ρ p w) MeasureTheory.volume a b :=
  ((ff_contOn hρ p w).mono (Set.OrdConnected.uIcc_subset (iset_ordConnected hw) ha hb)).intervalIntegrable

lemma FF_hasDerivAt {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hp : p ∈ Dom ρ) (hw : eta w w = 0) {s : ℝ}
    (hs : s ∈ Iset ρ p w) : HasDerivAt (FF ρ p w) (ff ρ p w s) s := by
  unfold FF
  apply intervalIntegral.integral_hasDerivAt_right (ff_ii hρ hw (zero_mem_iset hp) hs)
  · exact (ff_contOn hρ p w).stronglyMeasurableAtFilter (iset_open ρ p w) s hs
  · exact (ff_contOn hρ p w).continuousAt ((iset_open ρ p w).mem_nhds hs)

lemma FF_strictMonoOn {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hp : p ∈ Dom ρ) (hw : eta w w = 0) :
    StrictMonoOn (FF ρ p w) (Iset ρ p w) := by
  intro a ha b hb hab
  have h0 := zero_mem_iset (w := w) hp
  unfold FF
  rw [← intervalIntegral.integral_add_adjacent_intervals (ff_ii hρ hw h0 ha) (ff_ii hρ hw ha hb)]
  have : 0 < ∫ t in a..b, ff ρ p w t := by
    apply intervalIntegral.intervalIntegral_pos_of_pos_on (ff_ii hρ hw ha hb) _ hab
    intro x hx
    exact ff_pos hρ (Set.OrdConnected.out (iset_ordConnected hw) ha hb (Set.Ioo_subset_Icc_self hx))
  linarith

/-- Comparison: if `g ≤ 1/u²` on `[0, s] ⊆ I` and `G' = g`, then `G s - G 0 ≤ FF s`. -/
lemma FF_ge {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hp : p ∈ Dom ρ) (hw : eta w w = 0) {s : ℝ}
    (hs0 : 0 ≤ s) (hs : s ∈ Iset ρ p w) (G g : ℝ → ℝ) (hG : ∀ t ∈ Set.Icc 0 s, HasDerivAt G (g t) t)
    (hg : ContinuousOn g (Set.Icc 0 s)) (hle : ∀ t ∈ Set.Icc 0 s, g t ≤ ff ρ p w t) :
    G s - G 0 ≤ FF ρ p w s := by
  have hgi : IntervalIntegrable g MeasureTheory.volume 0 s := by
    apply ContinuousOn.intervalIntegrable; rw [Set.uIcc_of_le hs0]; exact hg
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (by rw [Set.uIcc_of_le hs0]; exact hG) hgi]
  exact intervalIntegral.integral_mono_on hs0 hgi (ff_ii hρ hw (zero_mem_iset hp) hs) hle


lemma ff_ge_of_u2 {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} {t : ℝ} (ht : t ∈ Iset ρ p w) {b : ℝ}
    (hb : uf ρ p w t ^ 2 ≤ b) : 1 / b ≤ ff ρ p w t := by
  unfold ff
  exact one_div_le_one_div_of_le (pow_pos (uf_pos hρ ht) 2) hb

/-- Divergence of the affine length at the upper end of the parameter interval. -/
lemma FF_upper {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hp : p ∈ Dom ρ) (hw : eta w w = 0) (M : ℝ) :
    ∃ s, 0 ≤ s ∧ s ∈ Iset ρ p w ∧ M ≤ FF ρ p w s := by
  have hC := C_nonneg hw
  have hQ := hp.2
  set Q0 := p 1 ^ 2 - p 0 ^ 2 with hQ0
  set B := p 1 * w 1 - p 0 * w 0 with hB
  set C := w 0 ^ 2 - w 1 ^ 2 with hCdef
  have hq : ∀ s, qf p w s = Q0 + 2 * B * s - C * s ^ 2 := fun s => qf_eq p w s
  by_cases hcase : C = 0 ∧ 0 ≤ B
  · -- the line runs to infinity inside `D_ρ`: `u² ≤ q ≤ K (1 + s)`
    obtain ⟨hC0, hB0⟩ := hcase
    set K := Q0 + 2 * B with hK
    have hKpos : 0 < K := by nlinarith [sq_nonneg ρ]
    have hmem : ∀ s, 0 ≤ s → s ∈ Iset ρ p w := by
      intro s hs; simp only [Iset, Set.mem_ofPred_eq, hq, hC0]; nlinarith
    set s := Real.exp (K * (|M| + 1)) - 1 with hs
    have hs0 : 0 ≤ s := by
      have : 1 ≤ Real.exp (K * (|M| + 1)) := Real.one_le_exp (by positivity)
      linarith
    refine ⟨s, hs0, hmem s hs0, ?_⟩
    have key := FF_ge hρ hp hw hs0 (hmem s hs0) (fun t => Real.log (1 + t) / K)
      (fun t => 1 / (K * (1 + t))) ?_ ?_ ?_
    · have : Real.log (1 + s) / K - Real.log (1 + 0) / K = |M| + 1 := by
        rw [hs, show 1 + (Real.exp (K * (|M| + 1)) - 1) = Real.exp (K * (|M| + 1)) by ring,
          Real.log_exp]
        simp; field_simp
      linarith [le_abs_self M]
    · intro t ht
      have h1 : HasDerivAt (fun t => 1 + t) 1 t := by
        simpa using (hasDerivAt_id t).const_add 1
      have h2 := (h1.log (by linarith [ht.1])).div_const K
      convert h2 using 1; field_simp
    · apply ContinuousOn.div continuousOn_const (by fun_prop)
      intro t ht; have := ht.1; positivity
    · intro t ht
      apply ff_ge_of_u2 hρ (hmem t ht.1)
      calc uf ρ p w t ^ 2 ≤ qf p w t := (uf_le hρ (hmem t ht.1)).2
        _ ≤ K * (1 + t) := by rw [hq, hC0]; nlinarith [ht.1]
  · -- the line leaves `D_ρ` at a finite parameter `sp`, where `u` vanishes linearly
    have hCB : 0 < C ∨ B < 0 := by
      by_contra hh; push_neg at hh
      exact hcase ⟨le_antisymm hh.1 hC, hh.2⟩
    set h0 := Q0 - ρ ^ 2 with hh0def
    have hh0 : 0 < h0 := by rw [hh0def]; linarith
    obtain ⟨S, hS0, hSneg⟩ : ∃ S, 0 < S ∧ qf p w S - ρ ^ 2 < 0 := by
      by_cases hBn : B < 0
      · refine ⟨h0 / (-B), div_pos hh0 (by linarith), ?_⟩
        have hBne : B ≠ 0 := by linarith
        have hBS : B * (h0 / (-B)) = -h0 := by field_simp
        rw [hq]; nlinarith [mul_nonneg hC (sq_nonneg (h0 / (-B)))]
      · push_neg at hBn
        have hCp : 0 < C := lt_of_le_of_ne hC (fun h => hcase ⟨h.symm, hBn⟩)
        refine ⟨1 + (2 * B + h0) / C, by positivity, ?_⟩
        set S := 1 + (2 * B + h0) / C with hSdef
        have hCS : C * S = C + 2 * B + h0 := by rw [hSdef]; field_simp; ring
        have hS1 : 1 ≤ S := by
          have : 0 ≤ (2 * B + h0) / C := by positivity
          rw [hSdef]; linarith
        rw [hq]
        have : C * S ^ 2 = (C + 2 * B + h0) * S := by rw [← hCS]; ring
        nlinarith
    -- first exit parameter
    have hcont : ContinuousOn (fun s => qf p w s - ρ ^ 2) (Set.Icc 0 S) :=
      ((qf_cont p w).sub continuous_const).continuousOn
    have h00 : qf p w 0 - ρ ^ 2 = h0 := by rw [hq]; ring
    obtain ⟨sp, hspI, hsp⟩ : ∃ sp ∈ Set.Icc 0 S, qf p w sp - ρ ^ 2 = 0 := by
      have := intermediate_value_Icc' hS0.le hcont
      obtain ⟨sp, h1, h2⟩ := this ⟨hSneg.le, by rw [h00]; exact hh0.le⟩
      exact ⟨sp, h1, by simpa using h2⟩
    have hsp0 : 0 < sp := by
      rcases eq_or_lt_of_le hspI.1 with h | h
      · rw [← h, h00] at hsp; linarith
      · exact h
    -- positivity of `q - ρ²` before `sp` and the linear bound
    have hconc : ∀ t, sp * (qf p w t - ρ ^ 2) = (sp - t) * h0 + C * t * (sp - t) * sp := by
      intro t
      have h1 := qf_concave p w (s := 0) (r := t) (t := sp)
      have hq0 : qf p w 0 = Q0 := by rw [hq]; ring
      have h2 : qf p w sp = ρ ^ 2 := by linarith
      rw [hq0, h2] at h1
      rw [hh0def]; linear_combination h1
    have hmemI : ∀ t, 0 ≤ t → t < sp → t ∈ Iset ρ p w := by
      intro t ht0 htsp
      have h1 := hconc t
      have h2 : 0 < (sp - t) * h0 + C * t * (sp - t) * sp := by
        have : 0 ≤ C * t * (sp - t) * sp := by
          apply mul_nonneg; apply mul_nonneg; apply mul_nonneg hC ht0; linarith; linarith
        nlinarith [mul_pos (show 0 < sp - t by linarith) hh0]
      simp only [Iset, Set.mem_ofPred_eq]
      by_contra hc; push_neg at hc
      nlinarith
    set D := 2 * C * sp + 2 * |B| + 1 with hD
    have hDpos : 0 < D := by rw [hD]; positivity
    have hlin : ∀ t, 0 ≤ t → t ≤ sp → qf p w t - ρ ^ 2 ≤ D * (sp - t) := by
      intro t ht0 htsp
      have e : qf p w t - ρ ^ 2 = (sp - t) * (C * (t + sp) - 2 * B) := by
        have : qf p w sp = ρ ^ 2 := by linarith
        rw [← sub_zero (qf p w t - ρ ^ 2), ← sub_self (ρ ^ 2)]
        nth_rewrite 2 [← this]
        rw [hq, hq]; ring
      rw [e]
      have : C * (t + sp) - 2 * B ≤ D := by
        rw [hD]; nlinarith [neg_le_abs B, mul_le_mul_of_nonneg_left htsp hC]
      have h3 := mul_le_mul_of_nonneg_left this (show (0:ℝ) ≤ sp - t by linarith)
      linarith [mul_comm D (sp - t)]
    set K := 4 * ρ ^ 2 / D ^ 2 with hK
    have hKpos : 0 < K := by rw [hK]; positivity
    set M' := |M| + K / sp + 1 with hM'
    have hM'pos : 0 < M' := by rw [hM']; positivity
    set s := sp - K / M' with hs
    have hKM : K / M' < sp := by
      rw [div_lt_iff₀ hM'pos, hM']
      have : K = K / sp * sp := by field_simp
      nlinarith [abs_nonneg M]
    have hs0 : 0 ≤ s := by rw [hs]; linarith
    have hssp : s < sp := by rw [hs]; have := div_pos hKpos hM'pos; linarith
    refine ⟨s, hs0, hmemI s hs0 hssp, ?_⟩
    have key := FF_ge hρ hp hw hs0 (hmemI s hs0 hssp) (fun t => K / (sp - t))
      (fun t => K / (sp - t) ^ 2) ?_ ?_ ?_
    · have : K / (sp - s) - K / (sp - 0) = |M| + 1 := by
        rw [hs, show sp - (sp - K / M') = K / M' by ring, sub_zero, hM']
        field_simp; ring
      linarith [le_abs_self M]
    · intro t ht
      have htsp : t < sp := lt_of_le_of_lt ht.2 hssp
      have h1 : HasDerivAt (fun t => sp - t) (-1) t := by
        simpa using (hasDerivAt_id t).const_sub sp
      have h2 := h1.inv (by linarith)
      have h3 := h2.const_mul K
      convert h3 using 1
      · ext x; simp [div_eq_mul_inv]
      · field_simp
    · apply ContinuousOn.div continuousOn_const (by fun_prop)
      intro t ht; have : t < sp := lt_of_le_of_lt ht.2 hssp; positivity
    · intro t ht
      have htsp : t < sp := lt_of_le_of_lt ht.2 hssp
      have htI := hmemI t ht.1 htsp
      apply le_trans _ (ff_ge_of_u2 hρ htI (b := D ^ 2 * (sp - t) ^ 2 / (4 * ρ ^ 2)) ?_)
      · rw [hK]; apply le_of_eq; field_simp
      · have hu := (uf_le hρ htI).1
        have hu0 := (uf_pos hρ htI).le
        have hl := hlin t ht.1 htsp.le
        have : uf ρ p w t ≤ D * (sp - t) / (2 * ρ) := by
          apply le_trans hu; apply div_le_div_of_nonneg_right hl (by positivity)
        rw [show D ^ 2 * (sp - t) ^ 2 / (4 * ρ ^ 2) = (D * (sp - t) / (2 * ρ)) ^ 2 by
          field_simp; ring]
        exact pow_le_pow_left₀ hu0 this 2


lemma ff_neg (ρ : ℝ) (p w : Pt) (t : ℝ) : ff ρ p (-w) t = ff ρ p w (-t) := by
  unfold ff uf; rw [qf_neg]

lemma eta_neg (w : Pt) : eta (-w) (-w) = eta w w := by unfold eta; simp only [Pi.neg_apply]; ring

/-- Divergence of the affine length at the lower end (reflect the line). -/
lemma FF_lower {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hp : p ∈ Dom ρ) (hw : eta w w = 0) (M : ℝ) :
    ∃ s, s ≤ 0 ∧ s ∈ Iset ρ p w ∧ FF ρ p w s ≤ M := by
  obtain ⟨s, hs0, hsI, hsM⟩ := FF_upper hρ hp (w := -w) (by rw [eta_neg]; exact hw) (-M)
  refine ⟨-s, by linarith, ?_, ?_⟩
  · simp only [Iset, Set.mem_ofPred_eq] at hsI ⊢; rwa [← qf_neg]
  · have : FF ρ p (-w) s = -FF ρ p w (-s) := by
      unfold FF
      simp_rw [ff_neg]
      rw [intervalIntegral.integral_comp_neg (fun t => ff ρ p w t), neg_zero,
        intervalIntegral.integral_symm]
    linarith

/-- The affine parameter as a function of the line parameter can be inverted globally. -/
lemma exists_sigma {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} (hp : p ∈ Dom ρ) (hw : eta w w = 0) :
    ∃ σ : ℝ → ℝ, σ 0 = 0 ∧ ∀ μ, σ μ ∈ Iset ρ p w ∧
      HasDerivAt σ (uf ρ p w (σ μ) ^ 2) μ := by
  have hI := iset_ordConnected (ρ := ρ) (p := p) hw
  have hmono := FF_strictMonoOn hρ hp hw
  have hex : ∀ μ, ∃ s ∈ Iset ρ p w, FF ρ p w s = μ := by
    intro μ
    obtain ⟨s1, hs1, hs1I, hs1M⟩ := FF_lower hρ hp hw μ
    obtain ⟨s2, hs2, hs2I, hs2M⟩ := FF_upper hρ hp hw μ
    have hsub : Set.Icc s1 s2 ⊆ Iset ρ p w := hI.out hs1I hs2I
    have hcont : ContinuousOn (FF ρ p w) (Set.Icc s1 s2) := fun s hs =>
      (FF_hasDerivAt hρ hp hw (hsub hs)).continuousAt.continuousWithinAt
    obtain ⟨s, hs, hsμ⟩ := intermediate_value_Icc (by linarith) hcont ⟨hs1M, hs2M⟩
    exact ⟨s, hsub hs, hsμ⟩
  choose σ hσI hσF using hex
  have h0 : (0:ℝ) ∈ Iset ρ p w := zero_mem_iset hp
  have hFF0 : FF ρ p w 0 = 0 := by simp [FF]
  have hinj : ∀ s ∈ Iset ρ p w, σ (FF ρ p w s) = s := fun s hs =>
    hmono.injOn (hσI _) hs (hσF _)
  refine ⟨σ, by have := hinj 0 h0; rwa [hFF0] at this, fun μ => ⟨hσI μ, ?_⟩⟩
  have hσmono : Monotone σ := by
    intro a b hab
    by_contra hlt; push_neg at hlt
    have := hmono (hσI b) (hσI a) hlt
    rw [hσF, hσF] at this; linarith
  have hcont : ContinuousAt σ μ := by
    apply continuousAt_of_monotoneOn_of_image_mem_nhds (s := Set.univ) (hσmono.monotoneOn _)
      Filter.univ_mem
    have : σ '' Set.univ = Iset ρ p w := by
      ext s; constructor
      · rintro ⟨μ', -, rfl⟩; exact hσI μ'
      · intro hs; exact ⟨FF ρ p w s, trivial, hinj s hs⟩
    rw [this]; exact (iset_open ρ p w).mem_nhds (hσI μ)
  have hd := HasDerivAt.of_local_left_inverse hcont (FF_hasDerivAt hρ hp hw (hσI μ))
    (ff_pos hρ (hσI μ)).ne' (Filter.Eventually.of_forall hσF)
  convert hd using 1
  have := (uf_pos hρ (hσI μ)).ne'
  unfold ff; field_simp


lemma qf_hasDerivAt (p w : Pt) (s : ℝ) :
    HasDerivAt (qf p w) (2 * ((p 1 + s * w 1) * w 1 - (p 0 + s * w 0) * w 0)) s := by
  have h1 : HasDerivAt (fun s => p 1 + s * w 1) (w 1) s := by
    simpa using ((hasDerivAt_id s).mul_const (w 1)).const_add (p 1)
  have h0 : HasDerivAt (fun s => p 0 + s * w 0) (w 0) s := by
    simpa using ((hasDerivAt_id s).mul_const (w 0)).const_add (p 0)
  have := (h1.pow 2).sub (h0.pow 2)
  convert this using 1
  · funext t; simp [qf]
  · push_cast; ring

lemma uf_hasDerivAt {ρ : ℝ} (hρ : 0 < ρ) {p w : Pt} {s : ℝ} (hs : s ∈ Iset ρ p w) :
    HasDerivAt (uf ρ p w)
      (((p 1 + s * w 1) * w 1 - (p 0 + s * w 0) * w 0) / Real.sqrt (qf p w s)) s := by
  have hq : qf p w s ≠ 0 := by
    have := hs; simp only [Iset, Set.mem_ofPred_eq] at this; nlinarith [sq_nonneg ρ]
  have := ((qf_hasDerivAt p w s).sqrt hq).sub_const ρ
  have hsq : 0 < Real.sqrt (qf p w s) := lt_trans hρ (sqrt_gt hρ hs)
  convert this using 1
  · rfl
  · rw [mul_div_mul_left _ _ two_ne_zero]

/-- Clause (1): every null datum in `D_ρ` extends to a complete geodesic. -/
lemma complete_part {ρ : ℝ} (hρ : 0 < ρ) (p : Pt) (hp : p ∈ Dom ρ) (w : Pt) (hw : eta w w = 0) :
    ∃ x V : ℝ → Pt, x 0 = p ∧ V 0 = w ∧ IsCompleteGeod ρ x V := by
  obtain ⟨σ, hσ0, hσ⟩ := exists_sigma hρ hp hw
  have hu0 : 0 < uf ρ p w 0 := uf_pos hρ (zero_mem_iset hp)
  set κ := 1 / uf ρ p w 0 ^ 2 with hκ
  refine ⟨fun l a => p a + σ (κ * l) * w a,
    fun l a => κ * uf ρ p w (σ (κ * l)) ^ 2 * w a, ?_, ?_, ?_⟩
  · ext a; simp [hσ0]
  · ext a; simp only [mul_zero, hσ0, hκ]; field_simp
  intro l
  set s := σ (κ * l) with hs
  have hsI : s ∈ Iset ρ p w := (hσ (κ * l)).1
  have hσd : HasDerivAt (fun l => σ (κ * l)) (uf ρ p w s ^ 2 * κ) l := by
    have h := (hσ (κ * l)).2
    have hk : HasDerivAt (fun l => κ * l) κ l := by simpa using (hasDerivAt_id l).const_mul κ
    exact h.comp l hk
  have hX := X_pos hρ hp hw hsI
  have hq := hsI
  simp only [Iset, Set.mem_ofPred_eq] at hq
  have hRr : Rr (fun a => p a + s * w a) = Real.sqrt (qf p w s) := by
    unfold Rr qf; ring_nf
  have hsq : ρ < Real.sqrt (qf p w s) := sqrt_gt hρ hsI
  have hupos := uf_pos hρ hsI
  refine ⟨⟨by simpa [qf] using hX, by simpa [qf] using hq⟩, fun a => ⟨?_, ?_⟩⟩
  · have := (hσd.mul_const (w a)).const_add (p a)
    convert this using 1; ring
  · have hud := (uf_hasDerivAt hρ hsI).comp l hσd
    have := ((hud.pow 2).const_mul κ).mul_const (w a)
    convert this using 1
    · funext y; simp only [Function.comp_apply, Pi.pow_apply]
    simp only [Function.comp_apply, ← hs]
    have heta : eta (fun a => κ * uf ρ p w s ^ 2 * w a) (fun a => κ * uf ρ p w s ^ 2 * w a) = 0 := by
      unfold eta at hw ⊢; linear_combination (κ * uf ρ p w s ^ 2) ^ 2 * hw
    rw [heta, zero_mul, add_zero]
    simp [Fin.sum_univ_four, dphi, hRr]
    have hu : uf ρ p w s = Real.sqrt (qf p w s) - ρ := rfl
    have hne : Real.sqrt (qf p w s) - ρ ≠ 0 := by linarith
    have hne2 : Real.sqrt (qf p w s) ≠ 0 := by linarith
    rw [hu]; field_simp; ring


/-- Clause (3): the witness ANEC density. -/
lemma anec_part {ρ X₀ : ℝ} (hρ : 0 < ρ) (hX : ρ < X₀) :
    IntegrableOn (fun s => uW ρ X₀ s * deriv (deriv (uW ρ X₀)) s)
        (Set.Ioo (-Real.sqrt (X₀ ^ 2 - ρ ^ 2)) (Real.sqrt (X₀ ^ 2 - ρ ^ 2))) ∧
      ∫ s in Set.Ioo (-Real.sqrt (X₀ ^ 2 - ρ ^ 2)) (Real.sqrt (X₀ ^ 2 - ρ ^ 2)),
        uW ρ X₀ s * deriv (deriv (uW ρ X₀)) s < 0 := by
  set m := Real.sqrt (X₀ ^ 2 - ρ ^ 2) with hm
  have hd : 0 < X₀ ^ 2 - ρ ^ 2 := by nlinarith
  have hm0 : 0 < m := Real.sqrt_pos.2 hd
  have hm2 : m ^ 2 = X₀ ^ 2 - ρ ^ 2 := Real.sq_sqrt hd.le
  -- inside `|s| ≤ m`: `X₀² - s² ≥ ρ²`
  have hin : ∀ s, s ^ 2 ≤ m ^ 2 → ρ ^ 2 ≤ X₀ ^ 2 - s ^ 2 := by intro s hs; linarith
  set g : ℝ → ℝ := fun s => -s / Real.sqrt (X₀ ^ 2 - s ^ 2) with hg
  set h2 : ℝ → ℝ := fun s => -X₀ ^ 2 / ((X₀ ^ 2 - s ^ 2) * Real.sqrt (X₀ ^ 2 - s ^ 2)) with hh2
  have hA : ∀ s, s ^ 2 < X₀ ^ 2 → HasDerivAt (uW ρ X₀) (g s) s := by
    intro s hs
    have hq : X₀ ^ 2 - s ^ 2 ≠ 0 := by linarith
    have h1 : HasDerivAt (fun s => X₀ ^ 2 - s ^ 2) (-(2 * s)) s := by
      simpa using ((hasDerivAt_id s).pow 2).const_sub (X₀ ^ 2)
    have := (h1.sqrt hq).sub_const ρ
    have hsq : 0 < Real.sqrt (X₀ ^ 2 - s ^ 2) := Real.sqrt_pos.2 (by linarith)
    convert this using 1
    · rfl
    · simp only [hg]; field_simp
  have hB : ∀ s, s ^ 2 < X₀ ^ 2 → HasDerivAt g (h2 s) s := by
    intro s hs
    have hq : X₀ ^ 2 - s ^ 2 ≠ 0 := by linarith
    have h1 : HasDerivAt (fun s => X₀ ^ 2 - s ^ 2) (-(2 * s)) s := by
      simpa using ((hasDerivAt_id s).pow 2).const_sub (X₀ ^ 2)
    have hsq : 0 < Real.sqrt (X₀ ^ 2 - s ^ 2) := Real.sqrt_pos.2 (by linarith)
    have := ((hasDerivAt_id s).neg).div (h1.sqrt hq) hsq.ne'
    have hsq2 := Real.sq_sqrt (show 0 ≤ X₀ ^ 2 - s ^ 2 by linarith)
    convert this using 1
    · funext y; simp only [hg, Pi.div_apply, Pi.neg_apply, id]
    · simp only [hh2, Pi.neg_apply, id]; field_simp; rw [hsq2]; ring
  have hopen : IsOpen {s : ℝ | s ^ 2 < X₀ ^ 2} := isOpen_lt (by fun_prop) continuous_const
  have hdd : ∀ s, s ^ 2 < X₀ ^ 2 → deriv (deriv (uW ρ X₀)) s = h2 s := by
    intro s hs
    have hev : deriv (uW ρ X₀) =ᶠ[nhds s] g := by
      filter_upwards [hopen.mem_nhds hs] with t ht using (hA t ht).deriv
    rw [hev.deriv_eq]; exact (hB s hs).deriv
  set F : ℝ → ℝ := fun s => (Real.sqrt (X₀ ^ 2 - s ^ 2) - ρ) * h2 s with hF
  have hsm : ∀ s ∈ Set.Icc (-m) m, s ^ 2 ≤ m ^ 2 := by
    intro s hs; nlinarith [hs.1, hs.2]
  have hlt : ∀ s, s ^ 2 ≤ m ^ 2 → s ^ 2 < X₀ ^ 2 := by intro s hs; nlinarith
  have heq : Set.EqOn (fun s => uW ρ X₀ s * deriv (deriv (uW ρ X₀)) s) F (Set.Ioo (-m) m) := by
    intro s hs
    simp only [hF, uW]; rw [hdd s (hlt s (hsm s (Set.Ioo_subset_Icc_self hs)))]
  have hcont : ContinuousOn F (Set.Icc (-m) m) := by
    apply ContinuousOn.mul (by fun_prop)
    apply ContinuousOn.div continuousOn_const (by fun_prop)
    intro s hs
    have := hin s (hsm s hs)
    have : 0 < Real.sqrt (X₀ ^ 2 - s ^ 2) := Real.sqrt_pos.2 (by nlinarith)
    have : 0 < X₀ ^ 2 - s ^ 2 := by nlinarith
    positivity
  have hneg : ∀ s ∈ Set.Ioo (-m) m, F s < 0 := by
    intro s hs
    have hs2 : s ^ 2 < m ^ 2 := by nlinarith [hs.1, hs.2]
    have hpos : 0 < X₀ ^ 2 - s ^ 2 := by nlinarith
    have hsq : 0 < Real.sqrt (X₀ ^ 2 - s ^ 2) := Real.sqrt_pos.2 hpos
    have hgt : ρ < Real.sqrt (X₀ ^ 2 - s ^ 2) := sqrt_gt hρ (by nlinarith)
    have : h2 s < 0 := by
      simp only [hh2]; apply div_neg_of_neg_of_pos (by nlinarith) (by positivity)
    simp only [hF]; nlinarith
  have hint : IntegrableOn F (Set.Ioo (-m) m) :=
    (hcont.integrableOn_Icc).mono_set Set.Ioo_subset_Icc_self
  refine ⟨hint.congr_fun heq.symm measurableSet_Ioo, ?_⟩
  rw [MeasureTheory.setIntegral_congr_fun measurableSet_Ioo heq,
    ← MeasureTheory.integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le (by linarith)]
  have hpos : 0 < ∫ s in (-m)..m, -F s := by
    apply intervalIntegral.intervalIntegral_pos_of_pos_on _ (fun s hs => by linarith [hneg s hs])
      (by linarith)
    apply ContinuousOn.intervalIntegrable
    rw [Set.uIcc_of_le (by linarith)]; exact hcont.neg
  rw [intervalIntegral.integral_neg] at hpos; linarith

/-- **Kernel of task #117 (M2 at α = 0, β < 0 under A_complete).**
(1) Null geodesic completeness: for `ρ > 0`, through every point of `D_ρ` and every non-zero
`η`-null vector there is a geodesic of `(R - ρ)⁻² η` defined for all affine parameters and staying in
`D_ρ`.
(2) Sign kernel of the classical part (formulas from computer algebra on the chart metric, `q = ρ e^ξ ≥ 0`,
`α = 0`): for `β < 0` and `0 < c ≤ -β` the energy density `-3(β + c)(1 + q)³ / (c²(1 + q)³)` and the
null combinations `-2(2β + c)(1 + q)² / (c²(1 + q)³)` are non-negative.
(3) ANEC density of the witness: for `0 < ρ < X₀`, `s ↦ u u''` is integrable on `|s| < √(X₀² - ρ²)`
with negative integral (the ANEC integral is `(2/c) ∫ u u'' ds`). -/
theorem xi_complete_kernel :
    (∀ ρ : ℝ, 0 < ρ → ∀ p ∈ Dom ρ, ∀ w : Pt, w ≠ 0 → eta w w = 0 →
      ∃ x V : ℝ → Pt, x 0 = p ∧ V 0 = w ∧ IsCompleteGeod ρ x V) ∧
    (∀ β c q : ℝ, β < 0 → 0 < c → c ≤ -β → 0 ≤ q →
      0 ≤ -(3 * (β + c) * (1 + q) ^ 3) / (c ^ 2 * (1 + q) ^ 3) ∧
      0 ≤ -(2 * (2 * β + c) * (1 + q) ^ 2) / (c ^ 2 * (1 + q) ^ 3)) ∧
    (∀ ρ X₀ : ℝ, 0 < ρ → ρ < X₀ →
      IntegrableOn (fun s => uW ρ X₀ s * deriv (deriv (uW ρ X₀)) s)
        (Set.Ioo (-Real.sqrt (X₀ ^ 2 - ρ ^ 2)) (Real.sqrt (X₀ ^ 2 - ρ ^ 2))) ∧
      ∫ s in Set.Ioo (-Real.sqrt (X₀ ^ 2 - ρ ^ 2)) (Real.sqrt (X₀ ^ 2 - ρ ^ 2)),
        uW ρ X₀ s * deriv (deriv (uW ρ X₀)) s < 0) := by
  refine ⟨fun ρ hρ p hp w _ hw => complete_part hρ p hp w hw, ?_,
    fun ρ X₀ hρ hX => anec_part hρ hX⟩
  intro β c q hβ hc hcβ hq
  have h1 : 0 < (1 + q) ^ 2 := by positivity
  have h3 : 0 < (1 + q) ^ 3 := by positivity
  constructor
  · apply div_nonneg _ (by positivity); nlinarith
  · apply div_nonneg _ (by positivity); nlinarith

end XiComplete
