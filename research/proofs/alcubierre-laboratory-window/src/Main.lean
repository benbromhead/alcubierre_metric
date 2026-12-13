import Mathlib

noncomputable section
open Set
namespace LabWindow

-- Dimensionless variables x = mL, t = T/L. R z y is L² Ric(K,K) at normal
-- displacement Ly. The index input is on the clipped chord, not an extension.
def taperSq (x z : ℝ) := (1 - x * z / 2) ^ 2

def Index (R : ℝ → ℝ → ℝ) (x t : ℝ) : Prop :=
  0 < x ∧ 0 < t ∧ x * t ≤ 2 ∧ ContinuousOn (fun z => R z 0) (Icc 0 t) ∧
  x ≤ ∫ z in (0 : ℝ)..t, taperSq x z * (-R z 0)

-- Only the density w = χ² on [-1,1] is used. No truncated moments are assumed.
def Density (w : ℝ → ℝ) : Prop :=
  ContinuousOn w (Icc (-1) 1) ∧ (∀ r ∈ Icc (-1) 1, 0 ≤ w r) ∧
  (∫ r in (-1 : ℝ)..1, w r) = 1

def Centered (w : ℝ → ℝ) : Prop := (∫ r in (-1 : ℝ)..1, w r * r) = 0

def moment (w : ℝ → ℝ) := ∫ r in (-1 : ℝ)..1, w r * r ^ 2

def UpperSecond (f : ℝ → ℝ) (d B : ℝ) : Prop :=
  ∀ s ∈ Icc (-d) d, DifferentiableAt ℝ f s ∧ DifferentiableAt ℝ (deriv f) s ∧
    deriv (deriv f) s ≤ B

-- U z s is the point sampler's dimensionless Ricci projection at proper time Ls.
def Points (w : ℝ → ℝ) (R U : ℝ → ℝ → ℝ) (t q h A : ℝ) : Prop :=
  ∀ z ∈ Icc 0 t, U z 0 = R z 0 ∧ UpperSecond (U z) 1 A ∧
    ∀ ρ ∈ Ioc (0 : ℝ) 1,
      (∫ r in (-1 : ℝ)..1, w r * (-U z (ρ * r))) ≤ h + q / ρ ^ 4

def Normal (R : ℝ → ℝ → ℝ) (t δ D₁ D₂ : ℝ) : Prop :=
  ContinuousOn (Function.uncurry R) (Icc 0 t ×ˢ Icc (-δ) δ) ∧
  ContinuousOn (fun z => deriv (R z) 0) (Icc 0 t) ∧
  ∀ z ∈ Icc 0 t, |deriv (R z) 0| ≤ D₁ ∧ UpperSecond (R z) δ D₂

def Windows (w : ℝ → ℝ) (R : ℝ → ℝ → ℝ) (x t q h δ : ℝ) : Prop :=
  ∀ ε ∈ Ioc (0 : ℝ) δ, ∀ c ∈ Icc 1 (t - 1),
    (∫ r in (-1 : ℝ)..1, w r * taperSq x (c + r) * (-R (c + r) (ε * r))) ≤
      q / ε + h * (∫ r in (-1 : ℝ)..1, w r * taperSq x (c + r))

-- Positive small-q arm of (8), δ = ε₀, a₀ = moment w * A / 2. No upper bound
-- on h. Conditional only: no derivation of the optical index, either timelike
-- sampling inequality, or the geometric constants. No windows for t ≤ 2.
def SlidingWindowBound : Prop :=
  ∀ (w : ℝ → ℝ) (R U : ℝ → ℝ → ℝ) (x t q h δ A D₁ D₂ : ℝ),
    0 < δ → δ ≤ 1 → 0 < q → q ≤ δ ^ 3 → 0 ≤ h → 0 ≤ A → 0 ≤ D₁ → 0 ≤ D₂ →
    Density w → Centered w → Index R x t → Points w R U t q h A →
    (2 < t → Normal R t δ D₁ D₂ ∧ Windows w R x t q h δ) →
    x ≤ (2 * (1 + moment w * A / 2 + D₁) + Real.sqrt (2 + moment w * D₂ / 3)) *
      q ^ (1 / 3 : ℝ) + Real.sqrt (2 * h / 3)

open MeasureTheory intervalIntegral

private lemma upper_quad {f : ℝ → ℝ} {d B s : ℝ} (hf : UpperSecond f d B)
    (hs : s ∈ Icc (-d) d) :
    f s ≤ f 0 + deriv f 0 * s + B / 2 * s ^ 2 := by
  have h0 : (0:ℝ) ∈ Icc (-d) d := by constructor <;> linarith [hs.1, hs.2]
  let g := fun y : ℝ => deriv f y - B * y
  have dg (y : ℝ) (hy : y ∈ Icc (-d) d) : HasDerivAt g (deriv (deriv f) y - B) y := by
    have h := (hf y hy).2.1.hasDerivAt.sub ((hasDerivAt_id' y).const_mul B)
    rw [mul_one] at h
    exact h
  have hg : AntitoneOn g (Icc (-d) d) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · exact fun y hy => (dg y hy).continuousAt.continuousWithinAt
    · exact fun y hy => (dg y (interior_subset hy)).differentiableAt.differentiableWithinAt
    · intro y hy
      rw [(dg y (interior_subset hy)).deriv]
      exact sub_nonpos.mpr (hf y (interior_subset hy)).2.2
  let F := fun y : ℝ => f y - B / 2 * y ^ 2
  have dF (y : ℝ) (hy : y ∈ Icc (-d) d) : HasDerivAt F (g y) y := by
    convert (hf y hy).1.hasDerivAt.sub (((hasDerivAt_id' y).pow 2).const_mul (B/2)) using 1
    unfold g; norm_num; ring
  have hF : ContinuousOn F (Icc (-d) d) := fun y hy => (dF y hy).continuousAt.continuousWithinAt
  rcases lt_trichotomy s 0 with h | h | h
  · have sub := Icc_subset_Icc hs.1 h0.2
    obtain ⟨y, hy, e⟩ := exists_hasDerivAt_eq_slope F g h (hF.mono sub)
      (fun y hy => dF y (sub (Ioo_subset_Icc_self hy)))
    have bd := hg (sub (Ioo_subset_Icc_self hy)) h0 hy.2.le
    rw [e, le_div_iff₀ (sub_pos.mpr h)] at bd
    dsimp [F,g] at bd; linarith
  · simp [h]
  · have sub := Icc_subset_Icc h0.1 hs.2
    obtain ⟨y, hy, e⟩ := exists_hasDerivAt_eq_slope F g h (hF.mono sub)
      (fun y hy => dF y (sub (Ioo_subset_Icc_self hy)))
    have bd := hg h0 (sub (Ioo_subset_Icc_self hy)) hy.1.le
    rw [e, div_le_iff₀ (sub_pos.mpr h)] at bd
    dsimp [F,g] at bd; linarith

private lemma scaled_mem {a d r : ℝ} (ha : a ∈ Ioc 0 d) (hr : r ∈ Icc (-1) 1) :
    a*r ∈ Icc (-d) d := by
  constructor <;> nlinarith [ha.1,ha.2, hr.1, hr.2]

private lemma avg_quad {w : ℝ → ℝ} (hw : Density w) (hc : Centered w) (a b d : ℝ) :
    (∫ r in (-1:ℝ)..1, w r * (a + b*r + d*r^2)) = a + d * moment w := by
  have hi (g : ℝ → ℝ) (hg : Continuous g) : IntervalIntegrable (fun r => w r * g r) volume (-1) 1 :=
    ContinuousOn.intervalIntegrable_of_Icc (by norm_num) (hw.1.mul hg.continuousOn)
  have e : (fun r => w r * (a + b*r + d*r^2)) =
      (fun r => a * w r + b * (w r * r) + d * (w r * r^2)) := by funext r; ring
  have i₀ := (ContinuousOn.intervalIntegrable_of_Icc (μ := volume) (by norm_num) hw.1).const_mul a
  have i₁ := (hi (fun r => r) continuous_id).const_mul b
  have i₂ := (hi (fun r => r^2) (by fun_prop)).const_mul d
  rw [e, intervalIntegral.integral_add (i₀.add i₁) i₂, intervalIntegral.integral_add i₀ i₁,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, hw.2.2, show (∫ r in (-1:ℝ)..1, w r * r) = 0 from hc]
  simp [moment]

private lemma point_bound {w : ℝ → ℝ} {R U : ℝ → ℝ → ℝ} {t q h A ρ z : ℝ}
    (hw : Density w) (hc : Centered w) (hp : Points w R U t q h A)
    (hρ : ρ ∈ Ioc 0 1) (hz : z ∈ Icc 0 t) :
    (-R z 0) - h ≤ q / ρ ^ 4 + moment w * A / 2 * ρ ^ 2 := by
  obtain ⟨he, hU, hav⟩ := hp z hz
  let b := -deriv (U z) 0 * ρ
  let d := -A / 2 * ρ ^ 2
  let p := fun r : ℝ => -R z 0 + b*r + d*r^2
  have hl := show (-1:ℝ) ≤ 1 by norm_num
  have ic : IntervalIntegrable (fun r => w r * p r) volume (-1) 1 :=
    ContinuousOn.intervalIntegrable_of_Icc hl (hw.1.mul (by unfold p; fun_prop : ContinuousOn p _))
  have cu : ContinuousOn (U z) (Icc (-1) 1) :=
    fun y hy => (hU y hy).1.continuousAt.continuousWithinAt
  have cr : ContinuousOn (fun r => U z (ρ*r)) (Icc (-1) 1) :=
    cu.comp' (by fun_prop : ContinuousOn (fun r : ℝ => ρ*r) _) (fun _ hr => scaled_mem hρ hr)
  have ir : IntervalIntegrable (fun r => w r * (-U z (ρ*r))) volume (-1) 1 :=
    ContinuousOn.intervalIntegrable_of_Icc hl (hw.1.mul cr.neg)
  have hb := (intervalIntegral.integral_mono_on hl ic ir (by
    intro r hr
    apply mul_le_mul_of_nonneg_left _ (hw.2.1 r hr)
    have := upper_quad hU (scaled_mem hρ hr)
    dsimp [p,b,d]; rw [he] at this; linarith)).trans (hav ρ hρ)
  unfold p at hb
  rw [avg_quad hw hc] at hb
  dsimp [d] at hb; linarith

-- Fubini on a closed rectangle, retaining both marginal integrability witnesses.
private lemma rectangle {f : ℝ → ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    (hf : ContinuousOn (Function.uncurry f) (Icc a b ×ˢ Icc c d)) :
    IntervalIntegrable (fun x => ∫ y in c..d, f x y) volume a b ∧
    IntervalIntegrable (fun y => ∫ x in a..b, f x y) volume c d ∧
    (∫ x in a..b, ∫ y in c..d, f x y) = ∫ y in c..d, ∫ x in a..b, f x y := by
  have hi : Integrable (Function.uncurry f)
      ((volume.restrict (Ioc a b)).prod (volume.restrict (Ioc c d))) := by
    rw [Measure.prod_restrict]
    exact (hf.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
      (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
  simp only [intervalIntegrable_iff_integrableOn_Ioc_of_le hab,
    intervalIntegrable_iff_integrableOn_Ioc_of_le hcd, intervalIntegral.integral_of_le hab,
    intervalIntegral.integral_of_le hcd]
  exact ⟨hi.integral_prod_left, hi.integral_prod_right, integral_integral_swap hi⟩

private lemma edge_split {g : ℝ → ℝ} {a b t P : ℝ}
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ t)
    (hg : ContinuousOn g (Icc 0 t)) (hp : ∀ z ∈ Icc 0 t, g z ≤ P) :
    (∫ z in (0:ℝ)..t, g z) ≤ (∫ z in a..b, g z) + (a + t - b) * P := by
  have i {u v : ℝ} (hu : 0 ≤ u) (hv : v ≤ t) (huv : u ≤ v) : IntervalIntegrable g volume u v :=
    ContinuousOn.intervalIntegrable_of_Icc huv (hg.mono (Icc_subset_Icc hu hv))
  have e {u v : ℝ} (hu : 0 ≤ u) (hv : v ≤ t) (huv : u ≤ v) : (∫ z in u..v, g z) ≤ (v-u)*P := by
    have h := intervalIntegral.integral_mono_on huv (i hu hv huv) (intervalIntegrable_const (c := P))
      (fun z hz => hp z (Icc_subset_Icc hu hv hz))
    rwa [intervalIntegral.integral_const, smul_eq_mul] at h
  have h₁ := i le_rfl (hab.trans hb) ha
  have h₂ := i ha hb hab
  have h₃ := i (ha.trans hab) le_rfl hb
  rw [← integral_add_adjacent_intervals (h₁.trans h₂) h₃, ← integral_add_adjacent_intervals h₁ h₂]
  linarith [e le_rfl (hab.trans hb) ha, e (ha.trans hab) le_rfl hb]

private lemma shift_mem {c r t : ℝ} (hc : c ∈ Icc 1 (t - 1)) (hr : r ∈ Icc (-1) 1) :
    c+r ∈ Icc 0 t := by
  constructor <;> linarith [hc.1,hc.2,hr.1,hr.2]

-- For each fixed offset r, [1+r,t-1+r] misses length exactly 2, even for t<4.
private lemma slide {w : ℝ → ℝ} {f : ℝ → ℝ → ℝ} {t P B : ℝ}
    (hw : Density w) (ht : 2 < t)
    (hf : ContinuousOn (Function.uncurry f) (Icc 0 t ×ˢ Icc (-1) 1))
    (he : ∀ z ∈ Icc 0 t, ∀ r ∈ Icc (-1) 1, f z r ≤ w r * P)
    (hi : ∀ c ∈ Icc 1 (t-1), (∫ r in (-1:ℝ)..1, f (c+r) r) ≤ B) :
    (∫ z in (0:ℝ)..t, ∫ r in (-1:ℝ)..1, f z r) ≤ (t-2)*B + 2*P := by
  have h₁ : (1:ℝ) ≤ t-1 := by linarith
  have h₂ : (-1:ℝ) ≤ 1 := by norm_num
  let g := fun c r : ℝ => f (c+r) r
  have hg : ContinuousOn (Function.uncurry g) (Icc 1 (t-1) ×ˢ Icc (-1) 1) :=
    hf.comp' (by fun_prop : ContinuousOn (fun p : ℝ × ℝ => (p.1+p.2,p.2)) _)
      (fun _ hp => ⟨shift_mem hp.1 hp.2,hp.2⟩)
  obtain ⟨_,ifr,ef⟩ := rectangle (by linarith : 0 ≤ t) h₂ hf
  obtain ⟨igc,igr,eg⟩ := rectangle h₁ h₂ hg
  have iw := (ContinuousOn.intervalIntegrable_of_Icc (μ := volume) h₂ hw.1).const_mul (2*P)
  have hmain := intervalIntegral.integral_mono_on h₁ igc (intervalIntegrable_const (c := B)) hi
  rw [eg, intervalIntegral.integral_const, smul_eq_mul] at hmain
  have htotal := intervalIntegral.integral_mono_on h₂ ifr (igr.add iw) (by
    intro r hr
    have cfr : ContinuousOn (fun z => f z r) (Icc 0 t) :=
      hf.comp' (by fun_prop : ContinuousOn (fun z : ℝ => (z,r)) _) (fun _ hz => ⟨hz,hr⟩)
    have e := edge_split (a := 1+r) (b := t-1+r) (by linarith [hr.1]) (by linarith)
      (by linarith [hr.2]) cfr (fun z hz => he z hz r hr)
    change (∫ z in (0:ℝ)..t, f z r) ≤ (∫ c in (1:ℝ)..t-1, f (c+r) r) + 2*P*w r
    rw [integral_comp_add_right (fun z => f z r) r]
    linarith)
  rw [intervalIntegral.integral_add igr iw, intervalIntegral.integral_const_mul, hw.2.2] at htotal
  rw [ef]; linarith

private def mass (x t : ℝ) := ∫ z in (0:ℝ)..t, taperSq x z

private lemma taper_cont (x : ℝ) : Continuous (taperSq x) := by unfold taperSq; fun_prop

private lemma taper_le {R : ℝ → ℝ → ℝ} {x t z : ℝ} (idx : Index R x t) (hz : z ∈ Icc 0 t) :
    taperSq x z ≤ 1 := by
  have hz₀ := mul_nonneg idx.1.le hz.1
  have hz₁ := (mul_le_mul_of_nonneg_left hz.2 idx.1.le).trans idx.2.2.1
  unfold taperSq; nlinarith

private lemma mass_bound {R : ℝ → ℝ → ℝ} {x t : ℝ} (idx : Index R x t) :
    x * mass x t ≤ 2 / 3 := by
  have hd (z : ℝ) : HasDerivAt (fun y => y - x*y^2/2 + x^2*y^3/12) (taperSq x z) z := by
    unfold taperSq
    convert (((hasDerivAt_id' z).sub ((((hasDerivAt_id' z).pow 2).const_mul x).div_const 2)).add
      ((((hasDerivAt_id' z).pow 3).const_mul (x^2)).div_const 12)) using 1; norm_num; ring
  unfold mass
  rw [integral_eq_sub_of_hasDerivAt (fun z _ => hd z) ((taper_cont x).intervalIntegrable _ _)]
  have h := pow_nonneg (sub_nonneg.mpr idx.2.2.1) 3
  linarith

private lemma residual {R : ℝ → ℝ → ℝ} {x t k B : ℝ} (idx : Index R x t)
    (h : (∫ z in (0:ℝ)..t, taperSq x z * (-R z 0 - k)) ≤ B) :
    x ≤ B + mass x t * k := by
  have i₁ : IntervalIntegrable (fun z => taperSq x z * (-R z 0)) volume 0 t :=
    ContinuousOn.intervalIntegrable_of_Icc idx.2.1.le
      ((taper_cont x).continuousOn.mul idx.2.2.2.1.neg)
  have i₂ := ((taper_cont x).intervalIntegrable 0 t (μ := volume)).mul_const k
  simp only [mul_sub, intervalIntegral.integral_sub i₁ i₂, intervalIntegral.integral_mul_const] at h
  unfold mass; linarith [idx.2.2.2.2]

private lemma short_chord {R : ℝ → ℝ → ℝ} {x t P h : ℝ} (idx : Index R x t) (ht : t ≤ 2)
    (hp : 0 ≤ P) (point : ∀ z ∈ Icc 0 t, (-R z 0) - h ≤ P) :
    x ≤ 2*P + mass x t * h := by
  apply residual idx
  have i : IntervalIntegrable (fun z => taperSq x z * (-R z 0 - h)) volume 0 t :=
    ContinuousOn.intervalIntegrable_of_Icc idx.2.1.le
      ((taper_cont x).continuousOn.mul (idx.2.2.2.1.neg.sub continuousOn_const))
  have b := intervalIntegral.integral_mono_on idx.2.1.le i (intervalIntegrable_const (c := P)) (by
    intro z hz
    exact (mul_le_mul_of_nonneg_left (point z hz) (sq_nonneg _)).trans
      (mul_le_of_le_one_left hp (taper_le idx hz)))
  rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero] at b
  exact b.trans (mul_le_mul_of_nonneg_right ht hp)

-- Subtract the full linear Taylor term before clipping. Its full-r average
-- vanishes; only the omitted intervals in `slide` are charged the D₁ cost.
private lemma long_chord {w : ℝ → ℝ} {R : ℝ → ℝ → ℝ} {x t q h δ D₁ D₂ ε P : ℝ}
    (hw : Density w) (hc : Centered w) (idx : Index R x t) (ht : 2 < t)
    (hn : Normal R t δ D₁ D₂) (hwin : Windows w R x t q h δ)
    (he : ε ∈ Ioc 0 δ) (hd₁ : 0 ≤ D₁) (hd₂ : 0 ≤ D₂)
    (hp : 0 ≤ P) (point : ∀ z ∈ Icc 0 t, (-R z 0) - h ≤ P) :
    x ≤ (t-2)*(q/ε) + 2*(P+D₁*ε) + mass x t * (h + moment w * D₂ / 2 * ε^2) := by
  let b := fun z => -deriv (R z) 0 * ε
  let d := -D₂ / 2 * ε^2
  let p := fun z r : ℝ => -R z 0 - h + b z * r + d*r^2
  let f := fun z r : ℝ => taperSq x z * (w r * p z r)
  let S := Icc (0:ℝ) t ×ˢ Icc (-1:ℝ) 1
  have hf : ContinuousOn (Function.uncurry f) S := by
    have cw : ContinuousOn (fun u : ℝ × ℝ => w u.2) S :=
      hw.1.comp' continuous_snd.continuousOn (fun _ hu => hu.2)
    have cr : ContinuousOn (fun u : ℝ × ℝ => R u.1 0) S :=
      idx.2.2.2.1.comp' continuous_fst.continuousOn (fun _ hu => hu.1)
    have cb : ContinuousOn (fun u : ℝ × ℝ => b u.1) S :=
      (hn.2.1.comp' continuous_fst.continuousOn (fun _ hu => hu.1)).neg.mul continuousOn_const
    exact ((taper_cont x).comp continuous_fst).continuousOn.mul
      (cw.mul (((cr.neg.sub continuousOn_const).add (cb.mul continuous_snd.continuousOn)).add
        (continuousOn_const.mul (continuous_snd.continuousOn.pow 2))))
  have hε := he.1
  have edge : ∀ z ∈ Icc 0 t, ∀ r ∈ Icc (-1) 1, f z r ≤ w r * (P+D₁*ε) := by
    intro z hz r hr
    have lin : b z * r ≤ D₁*ε := by
      apply (le_abs_self _).trans
      unfold b
      rw [abs_mul, abs_mul, abs_neg, abs_of_pos hε]
      exact (mul_le_of_le_one_right (by positivity) (abs_le.mpr hr)).trans
        (mul_le_mul_of_nonneg_right (hn.2.2 z hz).1 hε.le)
    have quad : d*r^2 ≤ 0 := by
      unfold d
      exact mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonpos_of_nonneg (by linarith) (sq_nonneg _)) (sq_nonneg _)
    have hpz : p z r ≤ P+D₁*ε := by unfold p; linarith [point z hz]
    have hwr := hw.2.1 r hr
    exact (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hpz hwr) (sq_nonneg _)).trans
      (mul_le_of_le_one_left (by positivity) (taper_le idx hz))
  have interior : ∀ c ∈ Icc 1 (t-1), (∫ r in (-1:ℝ)..1, f (c+r) r) ≤ q/ε := by
    intro c hcent
    have hl : (-1:ℝ) ≤ 1 := by norm_num
    have cf : ContinuousOn (fun r => f (c+r) r) (Icc (-1) 1) :=
      hf.comp' (f := fun r : ℝ => (c+r,r)) (s := Icc (-1) 1) (by fun_prop)
        (fun _ hr => ⟨shift_mem hcent hr,hr⟩)
    have cp : ContinuousOn (fun r => R (c+r) (ε*r)) (Icc (-1) 1) :=
      hn.1.comp' (f := fun r : ℝ => (c+r,ε*r)) (s := Icc (-1) 1) (by fun_prop)
        (fun _ hr => ⟨shift_mem hcent hr,scaled_mem he hr⟩)
    have cw : ContinuousOn (fun r => w r * taperSq x (c+r)) (Icc (-1) 1) :=
      hw.1.mul ((taper_cont x).comp (continuous_const.add continuous_id)).continuousOn
    have i₁ := ContinuousOn.intervalIntegrable_of_Icc (μ := volume) hl cf
    have i₂ := (ContinuousOn.intervalIntegrable_of_Icc (μ := volume) hl cw).const_mul h
    have i₃ : IntervalIntegrable (fun r => w r * taperSq x (c+r) * (-R (c+r) (ε*r))) volume (-1) 1 :=
      ContinuousOn.intervalIntegrable_of_Icc hl (cw.mul cp.neg)
    have hi := (intervalIntegral.integral_mono_on hl (i₁.add i₂) i₃ (by
      intro r hr
      have tq := upper_quad (hn.2.2 (c+r) (shift_mem hcent hr)).2 (scaled_mem he hr)
      have aux : p (c+r) r + h ≤ -R (c+r) (ε*r) := by dsimp [p,b,d]; linarith
      have nn : 0 ≤ w r * taperSq x (c+r) := mul_nonneg (hw.2.1 r hr) (sq_nonneg _)
      have := mul_le_mul_of_nonneg_left aux nn
      change f (c+r) r + h * (w r * taperSq x (c+r)) ≤ _
      unfold f; linarith)).trans (hwin ε he c hcent)
    rw [intervalIntegral.integral_add i₁ i₂, intervalIntegral.integral_const_mul] at hi
    exact le_of_add_le_add_right hi
  apply residual idx
  have eq (z : ℝ) : (∫ r in (-1:ℝ)..1, f z r) =
      taperSq x z * (-R z 0 - (h + moment w * D₂ / 2 * ε^2)) := by
    unfold f p
    rw [intervalIntegral.integral_const_mul, avg_quad hw hc]
    unfold d; ring
  have main := slide hw ht hf edge interior
  simp only [eq] at main
  exact main

private lemma quadratic_scale {x y a B h : ℝ} (hx : 0 < x) (hy : 0 ≤ y)
    (ha : 0 ≤ a) (hB : 0 ≤ B) (hh : 0 ≤ h)
    (hineq : x^2 ≤ 2*a*y*x + B*y^2 + 2*h/3) :
    x ≤ (2*a + Real.sqrt B)*y + Real.sqrt (2*h/3) := by
  let v := Real.sqrt B*y + Real.sqrt (2*h/3)
  have hv : 0 ≤ v := by unfold v; positivity
  have hsq : B*y^2 + 2*h/3 ≤ v^2 := by
    unfold v
    rw [add_sq, mul_pow, Real.sq_sqrt hB, Real.sq_sqrt (by positivity)]
    exact add_le_add_left (le_add_of_nonneg_right (by positivity)) _
  by_contra! hn
  have hl : v < x - 2*a*y := by unfold v; linarith only [hn]
  have hl' : v ≤ x := by linarith [mul_nonneg ha hy]
  have ht := mul_lt_mul_of_pos_right hl hx
  linarith only [ht, mul_le_mul_of_nonneg_left hl' hv, hineq, hsq]

theorem sliding_window_bound : SlidingWindowBound := by
  intro w R U x t q h δ A D₁ D₂ hδ hδ₁ hq hqδ hh hA hd₁ hd₂ hw hc idx hp hwin
  have hx := idx.1
  have hm : 0 ≤ moment w := intervalIntegral.integral_nonneg (by norm_num)
    (fun r hr => mul_nonneg (hw.2.1 r hr) (sq_nonneg _))
  let y := q ^ (1 / 3 : ℝ)
  have hy : 0 < y := by unfold y; positivity
  have hyq : y ^ 3 = q := by
    simpa [y, one_div] using Real.rpow_inv_natCast_pow hq.le (by decide : (3:ℕ) ≠ 0)
  have hyδ : y ≤ δ := (pow_le_pow_iff_left₀ hy.le hδ.le (by decide : (3:ℕ) ≠ 0)).mp
    (hyq.le.trans hqδ)
  let ρ := Real.sqrt y
  have hρ : ρ ∈ Ioc 0 1 :=
    ⟨Real.sqrt_pos.mpr hy, Real.sqrt_le_one.mpr (hyδ.trans hδ₁)⟩
  have hρ₂ : ρ^2 = y := Real.sq_sqrt hy.le
  have hcost : q / ρ^4 = y := by
    rw [div_eq_iff (pow_ne_zero 4 hρ.1.ne'), show ρ^4 = (ρ^2)^2 by ring, hρ₂, ← hyq]; ring
  let P := (1 + moment w * A / 2)*y
  have hP : 0 ≤ P := by unfold P; positivity
  have point (z : ℝ) (hz : z ∈ Icc 0 t) : (-R z 0) - h ≤ P := by
    have hpt := point_bound hw hc hp hρ hz
    rw [hcost, hρ₂] at hpt
    unfold P; linarith only [hpt]
  apply quadratic_scale hx hy.le (by positivity) (by positivity) hh
  have hm₀ := mass_bound idx
  rcases le_or_gt t 2 with ht | ht
  · have hshort := mul_le_mul_of_nonneg_left (short_chord idx ht hP point) hx.le
    unfold P at hshort
    linarith only [hshort, mul_le_mul_of_nonneg_right hm₀ hh,
      show 0 ≤ D₁*y*x by positivity, show 0 ≤ (2 + moment w * D₂ / 3)*y^2 by positivity]
  · obtain ⟨hn, hwindows⟩ := hwin ht
    have he : y ∈ Ioc 0 δ := ⟨hy,hyδ⟩
    have hlong := long_chord hw hc idx ht hn hwindows he hd₁ hd₂ hP point
    have hε : q / y = y^2 := by rw [div_eq_iff hy.ne', ← hyq]; ring
    rw [hε] at hlong
    unfold P at hlong
    have hm₁ := mul_le_mul_of_nonneg_right hm₀
      (show 0 ≤ h + moment w * D₂ / 2 * y^2 by positivity)
    have ht₁ := mul_le_mul_of_nonneg_right idx.2.2.1 (sq_nonneg y)
    linarith only [mul_le_mul_of_nonneg_left hlong hx.le, hm₁, ht₁,
      show 0 ≤ x*y^2 by positivity]
end LabWindow
end
