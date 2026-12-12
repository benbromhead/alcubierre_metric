import Mathlib

open Real MeasureTheory

noncomputable section
namespace WeightedHyperplane

/-- Points `(s, x, y)` of a null hyperplane `N = {u = u₀}` of Minkowski space with
`η = -2 ds du + dx² + dy²`: `s` is the affine parameter of the null generators, `(x, y)` are the
transverse coordinates. -/
abbrev N3 := ℝ × ℝ × ℝ

/-- The coordinate directions `∂_s`, `∂_x`, `∂_y` of the hyperplane. -/
def es : N3 := (1, 0, 0)
def ex : N3 := (0, 1, 0)
def ey : N3 := (0, 0, 1)

/-- `LD w f f'`: at every point of the hyperplane, `f'` is the derivative of `f` in the direction
`w`. -/
def LD (w : N3) (f f' : N3 → ℝ) : Prop := ∀ z, HasLineDerivAt ℝ f (f' z) z w

/-- `g` is a bounded function on the hyperplane. -/
def Bd (g : N3 → ℝ) : Prop := ∃ C : ℝ, ∀ z, |g z| ≤ C

/-- The jet on `N` of a conformal factor `ψ` (`g = ψ⁻² η`) and of a function `f`
(for the anomaly model `f = 1 - (α/3) R`):
`p = ψ`, `v = ψ_s`, `vs = ψ_ss`, `q = ψ_u`, `qs = ψ_us`, `px = ψ_x`, `py = ψ_y`, `pxx = ψ_xx`,
`pyy = ψ_yy`, `vx = ψ_sx`, `vy = ψ_sy`, `vxx = ψ_sxx`, `vyy = ψ_syy`, `f`, `fs = f_s`, `fss = f_ss`,
all restricted to `N`. -/
structure Jet where
  p : N3 → ℝ
  v : N3 → ℝ
  vs : N3 → ℝ
  q : N3 → ℝ
  qs : N3 → ℝ
  px : N3 → ℝ
  py : N3 → ℝ
  pxx : N3 → ℝ
  pyy : N3 → ℝ
  vx : N3 → ℝ
  vy : N3 → ℝ
  vxx : N3 → ℝ
  vyy : N3 → ℝ
  f : N3 → ℝ
  fs : N3 → ℝ
  fss : N3 → ℝ

/-- The sixteen functions of a jet. -/
def Jet.all (J : Jet) : List (N3 → ℝ) :=
  [J.p, J.v, J.vs, J.q, J.qs, J.px, J.py, J.pxx, J.pyy, J.vx, J.vy, J.vxx, J.vyy, J.f, J.fs, J.fss]

/-- The differential relations between the functions of a jet (those of the restriction to `N` of
a `C³` function `ψ` and a `C²` function `f` on Minkowski space; mixed partials commute). -/
structure IsJet (J : Jet) : Prop where
  p_s : LD es J.p J.v
  v_s : LD es J.v J.vs
  q_s : LD es J.q J.qs
  px_s : LD es J.px J.vx
  py_s : LD es J.py J.vy
  pxx_s : LD es J.pxx J.vxx
  pyy_s : LD es J.pyy J.vyy
  f_s : LD es J.f J.fs
  fs_s : LD es J.fs J.fss
  p_x : LD ex J.p J.px
  px_x : LD ex J.px J.pxx
  v_x : LD ex J.v J.vx
  vx_x : LD ex J.vx J.vxx
  p_y : LD ey J.p J.py
  py_y : LD ey J.py J.pyy
  v_y : LD ey J.v J.vy
  vy_y : LD ey J.vy J.vyy

/-- Transverse Laplacian `Δ⊥ψ`. -/
def lapq (J : Jet) (z : N3) : ℝ := J.pxx z + J.pyy z

/-- `h = |∇⊥ψ|²`. -/
def hq (J : Jet) (z : N3) : ℝ := J.px z ^ 2 + J.py z ^ 2

/-- `τ = ψ Δ⊥ψ + 2 ψ_s ψ_u - |∇⊥ψ|²` (screen trace of the Schouten tensor of `ψ⁻² η`). -/
def tauq (J : Jet) (z : N3) : ℝ := J.p z * lapq J z + 2 * J.v z * J.q z - hq J z

/-- The null-null component `S_cl(k, k)`, `k = ψ² ∂_s`, of `S_cl = Ein - T^Q[α, β]` on `g = ψ⁻² η`
(with `f = 1 - (α/3) R`):
`S_cl(k,k) = 2 (f - 2βτ) ψ³ ψ_ss - (ψ⁴ f_ss + 2 ψ³ ψ_s f_s) + 4β ψ⁴ |∇⊥ψ_s|²`. -/
def Sk (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  2 * (J.f z - 2 * β * tauq J z) * J.p z ^ 3 * J.vs z - J.p z ^ 4 * J.fss z
    - 2 * J.p z ^ 3 * J.v z * J.fs z + 4 * β * J.p z ^ 4 * (J.vx z ^ 2 + J.vy z ^ 2)

/-- `G = ψ³ ψ_s (6 f - 4β (ψ Δ⊥ψ - |∇⊥ψ|² + ψ_s ψ_u))`. -/
def Gq (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  J.p z ^ 3 * J.v z * (6 * J.f z - 4 * β * (J.p z * lapq J z - hq J z + J.v z * J.q z))

/-- `U = ψ⁴ f`. -/
def Uq (J : Jet) (z : N3) : ℝ := J.p z ^ 4 * J.f z

/-- The components of `J = 2β ∇⊥(ψ⁴ ψ_s²) - 20β ψ³ ψ_s² ∇⊥ψ = 4β ψ⁴ ψ_s ∇⊥ψ_s - 12β ψ³ ψ_s² ∇⊥ψ`. -/
def J1q (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  4 * β * J.p z ^ 4 * J.v z * J.vx z - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.px z
def J2q (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  4 * β * J.p z ^ 4 * J.v z * J.vy z - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.py z

/-- `B = 7 ψ Δ⊥ψ + 6 |∇⊥ψ|² + 3 ψ_u ψ_s + ψ ψ_us`. -/
def Bq (J : Jet) (z : N3) : ℝ :=
  7 * J.p z * lapq J z + 6 * hq J z + 3 * J.q z * J.v z + J.p z * J.qs z

/-! ### Proof infrastructure -/

/-- The weight profile `c(t) = 1/(1+t²)` and its first two derivatives. -/
def cw (t : ℝ) : ℝ := (1 + t ^ 2)⁻¹
def cw1 (t : ℝ) : ℝ := -2 * t * cw t ^ 2
def cw2 (t : ℝ) : ℝ := cw t ^ 2 * (-2 + 8 * t ^ 2 * cw t)

lemma cw_pos (t : ℝ) : 0 < cw t := by unfold cw; positivity

lemma cw_mul (t : ℝ) : cw t * (1 + t ^ 2) = 1 := by
  unfold cw; field_simp

lemma cw_le_one (t : ℝ) : cw t ≤ 1 := by
  have h := cw_mul t; have hp := cw_pos t
  nlinarith [sq_nonneg t]

lemma hasDerivAt_cw (t : ℝ) : HasDerivAt cw (cw1 t) t := by
  have h1 : HasDerivAt (fun t : ℝ => 1 + t ^ 2) (2 * t) t := by
    simpa using ((hasDerivAt_id t).pow 2).const_add 1
  have h2 := h1.inv (by positivity : (1 + t ^ 2) ≠ 0)
  have e : cw1 t = -(2 * t) / (1 + t ^ 2) ^ 2 := by
    unfold cw1 cw; field_simp
  rw [e]; exact h2

lemma hasDerivAt_cw1 (t : ℝ) : HasDerivAt cw1 (cw2 t) t := by
  have h1 : HasDerivAt (fun t : ℝ => -2 * t) (-2) t := by
    simpa using (hasDerivAt_id' t).const_mul (-2 : ℝ)
  have h2 := h1.mul ((hasDerivAt_cw t).pow 2)
  have e : cw2 t = -2 * cw t ^ 2 + -2 * t * (↑(2 : ℕ) * cw t ^ (2 - 1) * cw1 t) := by
    unfold cw2 cw1; push_cast; ring
  rw [e]; exact h2

lemma abs_cw1_le (t : ℝ) : |cw1 t| ≤ cw t := by
  have h := cw_mul t; have hp := cw_pos t
  have h2 : |2 * t| * cw t ≤ 1 := by
    have : |2 * t| ≤ 1 + t ^ 2 := by
      rw [abs_le]; constructor <;> nlinarith [sq_nonneg (t - 1), sq_nonneg (t + 1)]
    calc |2 * t| * cw t ≤ (1 + t ^ 2) * cw t := mul_le_mul_of_nonneg_right this hp.le
      _ = 1 := by linarith
  unfold cw1
  have e : -2 * t * cw t ^ 2 = -((2 * t) * cw t ^ 2) := by ring
  rw [e, abs_neg, abs_mul, abs_of_nonneg (sq_nonneg (cw t))]
  nlinarith [abs_nonneg (2 * t)]

lemma abs_cw2_le (t : ℝ) : |cw2 t| ≤ 6 * cw t := by
  have h := cw_mul t; have hp := cw_pos t; have h1 := cw_le_one t
  have h3 : 0 ≤ t ^ 2 * cw t := by positivity
  have h4 : t ^ 2 * cw t ≤ 1 := by nlinarith
  unfold cw2
  rw [abs_mul, abs_of_nonneg (sq_nonneg (cw t))]
  have h5 : |(-2 + 8 * t ^ 2 * cw t)| ≤ 6 := by rw [abs_le]; constructor <;> nlinarith
  have h6 : cw t ^ 2 ≤ cw t := by nlinarith
  calc cw t ^ 2 * |(-2 + 8 * t ^ 2 * cw t)| ≤ cw t * 6 :=
        mul_le_mul h6 h5 (abs_nonneg _) hp.le
    _ = 6 * cw t := by ring

lemma cw_cont : Continuous cw := by
  unfold cw; exact Continuous.inv₀ (by fun_prop) (fun t => by positivity)
lemma cw1_cont : Continuous cw1 := by
  unfold cw1; exact (by fun_prop : Continuous fun t : ℝ => -2 * t).mul (cw_cont.pow 2)
lemma cw2_cont : Continuous cw2 := by
  unfold cw2
  exact (cw_cont.pow 2).mul (continuous_const.add ((by fun_prop : Continuous fun t : ℝ => 8 * t ^ 2).mul cw_cont))

lemma cw_integrable : Integrable cw := by
  unfold cw; exact integrable_inv_one_add_sq

/-- Product functions `a(s) b(x) d(y)` on the hyperplane. -/
def W3 (a b d : ℝ → ℝ) : N3 → ℝ := fun z => a z.1 * (b z.2.1 * d z.2.2)

lemma W3_ld_s {a a' : ℝ → ℝ} (b d : ℝ → ℝ) (ha : ∀ t, HasDerivAt a (a' t) t) :
    LD es (W3 a b d) (W3 a' b d) := by
  intro z
  have h : HasDerivAt (fun t : ℝ => a (z.1 + t)) (a' z.1) 0 :=
    HasDerivAt.comp_const_add z.1 0 (by simpa using ha z.1)
  have h2 := h.mul_const (b z.2.1 * d z.2.2)
  simpa [HasLineDerivAt, W3, es] using h2

lemma W3_ld_x {b b' : ℝ → ℝ} (a d : ℝ → ℝ) (hb : ∀ t, HasDerivAt b (b' t) t) :
    LD ex (W3 a b d) (W3 a b' d) := by
  intro z
  have h : HasDerivAt (fun t : ℝ => b (z.2.1 + t)) (b' z.2.1) 0 :=
    HasDerivAt.comp_const_add z.2.1 0 (by simpa using hb z.2.1)
  have h2 := ((h.mul_const (d z.2.2)).const_mul (a z.1))
  simpa [HasLineDerivAt, W3, ex] using h2

lemma W3_ld_y {d d' : ℝ → ℝ} (a b : ℝ → ℝ) (hd : ∀ t, HasDerivAt d (d' t) t) :
    LD ey (W3 a b d) (W3 a b d') := by
  intro z
  have h : HasDerivAt (fun t : ℝ => d (z.2.2 + t)) (d' z.2.2) 0 :=
    HasDerivAt.comp_const_add z.2.2 0 (by simpa using hd z.2.2)
  have h2 := ((h.const_mul (b z.2.1)).const_mul (a z.1))
  simpa [HasLineDerivAt, W3, ey] using h2

lemma W3_cont {a b d : ℝ → ℝ} (ha : Continuous a) (hb : Continuous b) (hd : Continuous d) :
    Continuous (W3 a b d) := by
  unfold W3; fun_prop

lemma W3_integrable {a b d : ℝ → ℝ} (ha : Integrable a) (hb : Integrable b) (hd : Integrable d) :
    Integrable (W3 a b d) := by
  have h1 : Integrable (fun w : ℝ × ℝ => b w.1 * d w.2) (volume.prod volume) := hb.mul_prod hd
  exact Integrable.mul_prod (μ := (volume : Measure ℝ)) (ν := (volume : Measure (ℝ × ℝ))) ha h1

lemma W3_integral (a b d : ℝ → ℝ) :
    ∫ z, W3 a b d z = (∫ s, a s) * ((∫ x, b x) * ∫ y, d y) := by
  have h1 : ∫ w : ℝ × ℝ, b w.1 * d w.2 = (∫ x, b x) * ∫ y, d y :=
    integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ)) b d
  have h2 := integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure (ℝ × ℝ))) a
    (fun w : ℝ × ℝ => b w.1 * d w.2)
  rw [← h1]; exact h2

/-- Integration by parts on the hyperplane in a coordinate direction. -/
lemma ibp {w : N3} {f f' g g' : N3 → ℝ} (hf : LD w f f') (hg : LD w g g')
    (h1 : Integrable (fun z => f' z * g z)) (h2 : Integrable (fun z => f z * g' z))
    (h3 : Integrable (fun z => f z * g z)) :
    ∫ z, f z * g' z = - ∫ z, f' z * g z := by
  haveI : (volume : Measure N3).IsAddHaarMeasure := by
    show ((volume : Measure ℝ).prod ((volume : Measure ℝ).prod volume)).IsAddHaarMeasure
    infer_instance
  have := integral_bilinear_hasLineDerivAt_right_eq_neg_left_of_integrable
    (μ := (volume : Measure N3)) (B := ContinuousLinearMap.mul ℝ ℝ) (f := f) (f' := f')
    (g := g) (g' := g') (v := w) (by simpa using h1) (by simpa using h2) (by simpa using h3)
    (fun x _ => hf x) (fun x _ => hg x)
  simpa using this

/-- Continuous and bounded. -/
def CB (g : N3 → ℝ) : Prop := Continuous g ∧ Bd g

lemma CB.const (c : ℝ) : CB (fun _ => c) := ⟨continuous_const, |c|, fun _ => le_rfl⟩
lemma CB.add {f g : N3 → ℝ} (hf : CB f) (hg : CB g) : CB (fun z => f z + g z) := by
  obtain ⟨hf1, Cf, hf2⟩ := hf; obtain ⟨hg1, Cg, hg2⟩ := hg
  exact ⟨hf1.add hg1, Cf + Cg, fun z => (abs_add_le _ _).trans (add_le_add (hf2 z) (hg2 z))⟩
lemma CB.neg {f : N3 → ℝ} (hf : CB f) : CB (fun z => -f z) := by
  obtain ⟨hf1, Cf, hf2⟩ := hf
  exact ⟨hf1.neg, Cf, fun z => by rw [abs_neg]; exact hf2 z⟩
lemma CB.sub {f g : N3 → ℝ} (hf : CB f) (hg : CB g) : CB (fun z => f z - g z) := by
  obtain ⟨hf1, Cf, hf2⟩ := hf; obtain ⟨hg1, Cg, hg2⟩ := hg
  exact ⟨hf1.sub hg1, Cf + Cg, fun z => (abs_sub _ _).trans (add_le_add (hf2 z) (hg2 z))⟩
lemma CB.mul {f g : N3 → ℝ} (hf : CB f) (hg : CB g) : CB (fun z => f z * g z) := by
  obtain ⟨hf1, Cf, hf2⟩ := hf; obtain ⟨hg1, Cg, hg2⟩ := hg
  refine ⟨hf1.mul hg1, Cf * Cg, fun z => ?_⟩
  rw [abs_mul]
  exact mul_le_mul (hf2 z) (hg2 z) (abs_nonneg _) ((abs_nonneg _).trans (hf2 z))
lemma CB.pow {f : N3 → ℝ} (hf : CB f) (n : ℕ) : CB (fun z => f z ^ n) := by
  induction n with
  | zero => simpa using CB.const 1
  | succ n ih => simpa [pow_succ] using ih.mul hf

/-- A continuous function dominated by an integrable weight, times a continuous bounded function,
is integrable. -/
lemma intg {ω w g : N3 → ℝ} (hω : Integrable ω) (hw : Continuous w) {C : ℝ}
    (hwb : ∀ z, |w z| ≤ C * ω z) (hg : CB g) : Integrable (fun z => w z * g z) := by
  obtain ⟨hg1, Cg, hg2⟩ := hg
  refine Integrable.mono' (g := fun z => Cg * C * ω z) (hω.const_mul _)
    (hw.mul hg1).aestronglyMeasurable (Filter.Eventually.of_forall fun z => ?_)
  rw [Real.norm_eq_abs, abs_mul]
  have h0 : 0 ≤ Cg := (abs_nonneg _).trans (hg2 z)
  calc |w z| * |g z| ≤ (C * ω z) * Cg :=
        mul_le_mul (hwb z) (hg2 z) (abs_nonneg _) ((abs_nonneg _).trans (hwb z))
    _ = Cg * C * ω z := by ring

lemma LD.mul {w : N3} {f f' g g' : N3 → ℝ} (hf : LD w f f') (hg : LD w g g') :
    LD w (fun z => f z * g z) (fun z => f' z * g z + f z * g' z) := by
  intro z
  have h1 : HasDerivAt (fun t : ℝ => f (z + t • w)) (f' z) 0 := hf z
  have h2 : HasDerivAt (fun t : ℝ => g (z + t • w)) (g' z) 0 := hg z
  have h := h1.mul h2
  simp only [zero_smul, add_zero] at h
  exact h
lemma LD.add {w : N3} {f f' g g' : N3 → ℝ} (hf : LD w f f') (hg : LD w g g') :
    LD w (fun z => f z + g z) (fun z => f' z + g' z) := by
  intro z
  have h1 : HasDerivAt (fun t : ℝ => f (z + t • w)) (f' z) 0 := hf z
  have h2 : HasDerivAt (fun t : ℝ => g (z + t • w)) (g' z) 0 := hg z
  exact h1.add h2
lemma LD.sub {w : N3} {f f' g g' : N3 → ℝ} (hf : LD w f f') (hg : LD w g g') :
    LD w (fun z => f z - g z) (fun z => f' z - g' z) := by
  intro z
  have h1 : HasDerivAt (fun t : ℝ => f (z + t • w)) (f' z) 0 := hf z
  have h2 : HasDerivAt (fun t : ℝ => g (z + t • w)) (g' z) 0 := hg z
  exact h1.sub h2
lemma LD.const (w : N3) (c : ℝ) : LD w (fun _ => c) (fun _ => 0) := by
  intro z
  exact hasDerivAt_const (0 : ℝ) c
lemma LD.pow {w : N3} {f f' : N3 → ℝ} (hf : LD w f f') (n : ℕ) :
    LD w (fun z => f z ^ n) (fun z => (n : ℝ) * f z ^ (n - 1) * f' z) := by
  intro z
  have h1 : HasDerivAt (fun t : ℝ => f (z + t • w)) (f' z) 0 := hf z
  have h := h1.pow n
  simp only [zero_smul, add_zero] at h
  exact h
lemma LD.congr {w : N3} {f g g' : N3 → ℝ} (h : LD w f g) (he : ∀ z, g z = g' z) : LD w f g' := by
  intro z; rw [← he z]; exact h z

/-- Rescaled weight profile `c(k t)` and its first two derivatives. -/
def sc0 (k : ℝ) : ℝ → ℝ := fun t => cw (k * t)
def sc1 (k : ℝ) : ℝ → ℝ := fun t => k * cw1 (k * t)
def sc2 (k : ℝ) : ℝ → ℝ := fun t => k * (k * cw2 (k * t))

lemma sc0_pos (k t : ℝ) : 0 < sc0 k t := cw_pos _

lemma sc0_hd (k t : ℝ) : HasDerivAt (sc0 k) (sc1 k t) t := by
  have h1 : HasDerivAt (fun t : ℝ => k * t) k t := by simpa using (hasDerivAt_id' t).const_mul k
  exact ((hasDerivAt_cw (k * t)).comp t h1).congr_deriv (by unfold sc1; ring)

lemma sc1_hd (k t : ℝ) : HasDerivAt (sc1 k) (sc2 k t) t := by
  have h1 : HasDerivAt (fun t : ℝ => k * t) k t := by simpa using (hasDerivAt_id' t).const_mul k
  exact (((hasDerivAt_cw1 (k * t)).comp t h1).const_mul k).congr_deriv (by unfold sc2; ring)

lemma sc1_le {k : ℝ} (hk : 0 ≤ k) (t : ℝ) : |sc1 k t| ≤ k * sc0 k t := by
  unfold sc1 sc0; rw [abs_mul, abs_of_nonneg hk]
  exact mul_le_mul_of_nonneg_left (abs_cw1_le _) hk

lemma sc2_le (k t : ℝ) : |sc2 k t| ≤ 6 * k ^ 2 * sc0 k t := by
  unfold sc2 sc0
  have h := abs_cw2_le (k * t)
  have e : k * (k * cw2 (k * t)) = k ^ 2 * cw2 (k * t) := by ring
  rw [e, abs_mul, abs_of_nonneg (sq_nonneg k)]
  nlinarith [sq_nonneg k]

lemma sc0_cont (k : ℝ) : Continuous (sc0 k) := cw_cont.comp (by fun_prop)
lemma sc1_cont (k : ℝ) : Continuous (sc1 k) := continuous_const.mul (cw1_cont.comp (by fun_prop))
lemma sc2_cont (k : ℝ) : Continuous (sc2 k) :=
  continuous_const.mul (continuous_const.mul (cw2_cont.comp (by fun_prop)))

lemma sc0_integrable {k : ℝ} (hk : k ≠ 0) : Integrable (sc0 k) := cw_integrable.comp_mul_left' hk

lemma sc0_integral (k : ℝ) : ∫ t, sc0 k t = |k⁻¹| * ∫ t, cw t := by
  have := Measure.integral_comp_mul_left cw k
  simpa [sc0] using this

lemma sc0_mono {k : ℝ} (hk0 : 0 ≤ k) (hk1 : k ≤ 1) (t : ℝ) : sc0 1 t ≤ sc0 k t := by
  unfold sc0 cw
  rw [one_mul]
  apply inv_anti₀ (by positivity)
  have hk2 : k ^ 2 ≤ 1 := by nlinarith
  have : (k * t) ^ 2 ≤ t ^ 2 := by
    rw [mul_pow]; nlinarith [mul_le_mul_of_nonneg_right hk2 (sq_nonneg t)]
  linarith

lemma W3_pos {a b d : ℝ → ℝ} (ha : ∀ t, 0 < a t) (hb : ∀ t, 0 < b t) (hd : ∀ t, 0 < d t) (z : N3) :
    0 < W3 a b d z := mul_pos (ha _) (mul_pos (hb _) (hd _))

lemma W3_le_s {a a' b d : ℝ → ℝ} {c : ℝ} (h : ∀ t, |a' t| ≤ c * a t) (hb : ∀ t, 0 < b t)
    (hd : ∀ t, 0 < d t) (z : N3) : |W3 a' b d z| ≤ c * W3 a b d z := by
  unfold W3
  have h0 : 0 < b z.2.1 * d z.2.2 := mul_pos (hb _) (hd _)
  rw [abs_mul, abs_of_pos h0]
  calc |a' z.1| * (b z.2.1 * d z.2.2) ≤ (c * a z.1) * (b z.2.1 * d z.2.2) :=
        mul_le_mul_of_nonneg_right (h _) h0.le
    _ = _ := by ring

lemma W3_le_x {a b b' d : ℝ → ℝ} {c : ℝ} (h : ∀ t, |b' t| ≤ c * b t) (ha : ∀ t, 0 < a t)
    (hd : ∀ t, 0 < d t) (z : N3) : |W3 a b' d z| ≤ c * W3 a b d z := by
  unfold W3
  rw [abs_mul, abs_mul, abs_of_pos (ha _), abs_of_pos (hd _)]
  calc a z.1 * (|b' z.2.1| * d z.2.2) ≤ a z.1 * ((c * b z.2.1) * d z.2.2) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (h _) (hd _).le) (ha _).le
    _ = _ := by ring

lemma W3_le_y {a b d d' : ℝ → ℝ} {c : ℝ} (h : ∀ t, |d' t| ≤ c * d t) (ha : ∀ t, 0 < a t)
    (hb : ∀ t, 0 < b t) (z : N3) : |W3 a b d' z| ≤ c * W3 a b d z := by
  unfold W3
  rw [abs_mul, abs_mul, abs_of_pos (ha _), abs_of_pos (hb _)]
  calc a z.1 * (b z.2.1 * |d' z.2.2|) ≤ a z.1 * (b z.2.1 * (c * d z.2.2)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (h _) (hb _).le) (ha _).le
    _ = _ := by ring

lemma int5 {f1 f2 f3 f4 f5 : N3 → ℝ} (h1 : Integrable f1) (h2 : Integrable f2)
    (h3 : Integrable f3) (h4 : Integrable f4) (h5 : Integrable f5) (c : ℝ) :
    ∫ z, (f1 z - f2 z + f3 z + f4 z - c * f5 z)
      = (∫ z, f1 z) - (∫ z, f2 z) + (∫ z, f3 z) + (∫ z, f4 z) - c * ∫ z, f5 z := by
  have hA : Integrable (fun z => f1 z - f2 z) := h1.sub h2
  have hB : Integrable (fun z => f1 z - f2 z + f3 z) := hA.add h3
  have hC : Integrable (fun z => f1 z - f2 z + f3 z + f4 z) := hB.add h4
  have hE : Integrable (fun z => c * f5 z) := h5.const_mul c
  rw [integral_sub hC hE, integral_add hB h4, integral_add hA h3, integral_sub h1 h2,
    integral_const_mul]

lemma int2 {f1 f2 : N3 → ℝ} (h1 : Integrable f1) (h2 : Integrable f2) (c : ℝ) :
    ∫ z, (c * f1 z - f2 z) = c * (∫ z, f1 z) - ∫ z, f2 z := by
  have hE : Integrable (fun z => c * f1 z) := h1.const_mul c
  rw [integral_sub hE h2, integral_const_mul]

lemma int_abs_le {f ω D : N3 → ℝ} (hf : Integrable f) (hω : Integrable ω)
    (hωD : Integrable (fun z => ω z * D z)) (c1 c2 : ℝ)
    (h : ∀ z, |f z| ≤ c1 * (ω z * D z) + c2 * ω z) :
    |∫ z, f z| ≤ c1 * (∫ z, ω z * D z) + c2 * ∫ z, ω z := by
  have hA : Integrable (fun z => c1 * (ω z * D z)) := hωD.const_mul c1
  have hB : Integrable (fun z => c2 * ω z) := hω.const_mul c2
  have hC : Integrable (fun z => c1 * (ω z * D z) + c2 * ω z) := hA.add hB
  calc |∫ z, f z| ≤ ∫ z, |f z| := abs_integral_le_integral_abs
    _ ≤ ∫ z, (c1 * (ω z * D z) + c2 * ω z) := integral_mono hf.abs hC h
    _ = _ := by rw [integral_add hA hB, integral_const_mul, integral_const_mul]

lemma arith_final {a A b1 b2 b3 b4 b5 b6 I1 I2 I3 I4 X1 X3 Y1 X4 Y2 β δ K k U0 ε M mm : ℝ}
    (e0 : 0 ≤ I1 - I2 + I3 + I4 - δ * a)
    (e1 : I1 = -b1) (e2 : I2 = -X1) (e3 : X1 = -b2)
    (e4 : I3 = -X3) (e8 : X3 = 2 * β * Y1 - b5) (e5 : Y1 = -b3)
    (e6 : I4 = -X4) (e9 : X4 = 2 * β * Y2 - b6) (e7 : Y2 = -b4)
    (q1 : |b1| ≤ δ / 4 * a + K ^ 2 * k ^ 2 / δ * A)
    (q2 : |b2| ≤ 0 * a + 6 * k ^ 2 * U0 * A)
    (q3 : |b3| ≤ 6 * ε ^ 2 * M * a + 0 * A)
    (q4 : |b4| ≤ 6 * ε ^ 2 * M * a + 0 * A)
    (q5 : |b5| ≤ ε * mm * a + 0 * A)
    (q6 : |b6| ≤ ε * mm * a + 0 * A)
    (a5 : 0 ≤ a) (hεs : 24 * |β| * M * ε ^ 2 + 2 * ε * mm ≤ δ / 4) :
    δ / 2 * a ≤ (K ^ 2 / δ + 6 * U0) * k ^ 2 * A := by
  subst e1 e3 e2 e5 e8 e4 e7 e9 e6
  have t3 : |2 * β * b3| ≤ 2 * |β| * (6 * ε ^ 2 * M * a) := by
    rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    exact mul_le_mul_of_nonneg_left (by linarith [q3]) (by positivity)
  have t4 : |2 * β * b4| ≤ 2 * |β| * (6 * ε ^ 2 * M * a) := by
    rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    exact mul_le_mul_of_nonneg_left (by linarith [q4]) (by positivity)
  have hεs' : (24 * |β| * M * ε ^ 2 + 2 * ε * mm) * a ≤ δ / 4 * a :=
    mul_le_mul_of_nonneg_right hεs a5
  have r1 := abs_le.1 q1
  have r2 := abs_le.1 q2
  have r3 := abs_le.1 t3
  have r4 := abs_le.1 t4
  have r5 := abs_le.1 q5
  have r6 := abs_le.1 q6
  have hC : (K ^ 2 / δ + 6 * U0) * k ^ 2 * A = K ^ 2 * k ^ 2 / δ * A + 6 * k ^ 2 * U0 * A := by
    ring
  rw [hC]
  linarith [r1.1, r1.2, r2.1, r2.2, r3.1, r3.2, r4.1, r4.2, r5.1, r5.2, r6.1, r6.2]

/-- The weighted energy inequality for one weight `ω = c(k s) c(ε x) c(ε y)`. -/
lemma energy_step (D G Gs U Us Uss J1 J1x J2 J2y F Fx Fy m1 m2 : N3 → ℝ) (β δ K M2 : ℝ)
    (hδ : 0 < δ)
    (hG : LD es G Gs) (hU : LD es U Us) (hUs : LD es Us Uss) (hJ1 : LD ex J1 J1x)
    (hJ2 : LD ey J2 J2y) (hFx : LD ex F Fx) (hFy : LD ey F Fy)
    (cD : CB D) (cG : CB G) (cGs : CB Gs) (cU : CB U) (cUs : CB Us) (cUss : CB Uss)
    (cJ1 : CB J1) (cJ1x : CB J1x) (cJ2 : CB J2) (cJ2y : CB J2y) (cF : CB F) (cFx : CB Fx)
    (cFy : CB Fy) (cm1 : CB m1) (cm2 : CB m2)
    (hJ1e : ∀ z, J1 z = 2 * β * Fx z - D z * m1 z) (hJ2e : ∀ z, J2 z = 2 * β * Fy z - D z * m2 z)
    (hD0 : ∀ z, 0 ≤ D z) (hGK : ∀ z, G z ^ 2 ≤ K ^ 2 * D z) (hFM : ∀ z, |F z| ≤ M2 * D z)
    (hineq : ∀ z, δ * D z ≤ Gs z - Uss z + J1x z + J2y z)
    (ε k U0 mm : ℝ) (hε : 0 < ε) (hk : 0 < k)
    (hU0 : ∀ z, |U z| ≤ U0) (hm1 : ∀ z, |m1 z| ≤ mm) (hm2 : ∀ z, |m2 z| ≤ mm)
    (hεs : 24 * |β| * |M2| * ε ^ 2 + 2 * ε * mm ≤ δ / 4) :
    δ / 2 * ∫ z, W3 (sc0 k) (sc0 ε) (sc0 ε) z * D z
      ≤ (K ^ 2 / δ + 6 * U0) * k ^ 2 * ∫ z, W3 (sc0 k) (sc0 ε) (sc0 ε) z := by
  set ω := W3 (sc0 k) (sc0 ε) (sc0 ε) with hω
  set ωs := W3 (sc1 k) (sc0 ε) (sc0 ε) with hωs
  set ωss := W3 (sc2 k) (sc0 ε) (sc0 ε) with hωss
  set ωx := W3 (sc0 k) (sc1 ε) (sc0 ε) with hωx
  set ωxx := W3 (sc0 k) (sc2 ε) (sc0 ε) with hωxx
  set ωy := W3 (sc0 k) (sc0 ε) (sc1 ε) with hωy
  set ωyy := W3 (sc0 k) (sc0 ε) (sc2 ε) with hωyy
  have pω : ∀ z, 0 < ω z := W3_pos (sc0_pos k) (sc0_pos ε) (sc0_pos ε)
  have iω : Integrable ω :=
    W3_integrable (sc0_integrable hk.ne') (sc0_integrable hε.ne') (sc0_integrable hε.ne')
  -- line derivatives of the weights
  have dω_s : LD es ω ωs := W3_ld_s _ _ (sc0_hd k)
  have dωs_s : LD es ωs ωss := W3_ld_s _ _ (sc1_hd k)
  have dω_x : LD ex ω ωx := W3_ld_x _ _ (sc0_hd ε)
  have dωx_x : LD ex ωx ωxx := W3_ld_x _ _ (sc1_hd ε)
  have dω_y : LD ey ω ωy := W3_ld_y _ _ (sc0_hd ε)
  have dωy_y : LD ey ωy ωyy := W3_ld_y _ _ (sc1_hd ε)
  -- continuity and domination of the weights
  have kω : Continuous ω := W3_cont (sc0_cont k) (sc0_cont ε) (sc0_cont ε)
  have kωs : Continuous ωs := W3_cont (sc1_cont k) (sc0_cont ε) (sc0_cont ε)
  have kωss : Continuous ωss := W3_cont (sc2_cont k) (sc0_cont ε) (sc0_cont ε)
  have kωx : Continuous ωx := W3_cont (sc0_cont k) (sc1_cont ε) (sc0_cont ε)
  have kωxx : Continuous ωxx := W3_cont (sc0_cont k) (sc2_cont ε) (sc0_cont ε)
  have kωy : Continuous ωy := W3_cont (sc0_cont k) (sc0_cont ε) (sc1_cont ε)
  have kωyy : Continuous ωyy := W3_cont (sc0_cont k) (sc0_cont ε) (sc2_cont ε)
  have bω : ∀ z, |ω z| ≤ 1 * ω z := fun z => by rw [abs_of_pos (pω z), one_mul]
  have bωs : ∀ z, |ωs z| ≤ k * ω z := W3_le_s (sc1_le hk.le) (sc0_pos ε) (sc0_pos ε)
  have bωss : ∀ z, |ωss z| ≤ 6 * k ^ 2 * ω z := W3_le_s (sc2_le k) (sc0_pos ε) (sc0_pos ε)
  have bωx : ∀ z, |ωx z| ≤ ε * ω z := W3_le_x (sc1_le hε.le) (sc0_pos k) (sc0_pos ε)
  have bωxx : ∀ z, |ωxx z| ≤ 6 * ε ^ 2 * ω z := W3_le_x (sc2_le ε) (sc0_pos k) (sc0_pos ε)
  have bωy : ∀ z, |ωy z| ≤ ε * ω z := W3_le_y (sc1_le hε.le) (sc0_pos k) (sc0_pos ε)
  have bωyy : ∀ z, |ωyy z| ≤ 6 * ε ^ 2 * ω z := W3_le_y (sc2_le ε) (sc0_pos k) (sc0_pos ε)
  have cDm1 : CB (fun z => D z * m1 z) := cD.mul cm1
  have cDm2 : CB (fun z => D z * m2 z) := cD.mul cm2
  -- integrals
  have iD := intg iω kω bω cD
  have e1 : ∫ z, ω z * Gs z = - ∫ z, ωs z * G z :=
    ibp dω_s hG (intg iω kωs bωs cG) (intg iω kω bω cGs) (intg iω kω bω cG)
  have e2 : ∫ z, ω z * Uss z = - ∫ z, ωs z * Us z :=
    ibp dω_s hUs (intg iω kωs bωs cUs) (intg iω kω bω cUss) (intg iω kω bω cUs)
  have e3 : ∫ z, ωs z * Us z = - ∫ z, ωss z * U z :=
    ibp dωs_s hU (intg iω kωss bωss cU) (intg iω kωs bωs cUs) (intg iω kωs bωs cU)
  have e4 : ∫ z, ω z * J1x z = - ∫ z, ωx z * J1 z :=
    ibp dω_x hJ1 (intg iω kωx bωx cJ1) (intg iω kω bω cJ1x) (intg iω kω bω cJ1)
  have e5 : ∫ z, ωx z * Fx z = - ∫ z, ωxx z * F z :=
    ibp dωx_x hFx (intg iω kωxx bωxx cF) (intg iω kωx bωx cFx) (intg iω kωx bωx cF)
  have e6 : ∫ z, ω z * J2y z = - ∫ z, ωy z * J2 z :=
    ibp dω_y hJ2 (intg iω kωy bωy cJ2) (intg iω kω bω cJ2y) (intg iω kω bω cJ2)
  have e7 : ∫ z, ωy z * Fy z = - ∫ z, ωyy z * F z :=
    ibp dωy_y hFy (intg iω kωyy bωyy cF) (intg iω kωy bωy cFy) (intg iω kωy bωy cF)
  have e8 : ∫ z, ωx z * J1 z = 2 * β * (∫ z, ωx z * Fx z) - ∫ z, ωx z * (D z * m1 z) := by
    rw [← int2 (intg iω kωx bωx cFx) (intg iω kωx bωx cDm1)]
    exact integral_congr_ae (Filter.Eventually.of_forall fun z => by
      show ωx z * J1 z = 2 * β * (ωx z * Fx z) - ωx z * (D z * m1 z)
      rw [hJ1e z]; ring)
  have e9 : ∫ z, ωy z * J2 z = 2 * β * (∫ z, ωy z * Fy z) - ∫ z, ωy z * (D z * m2 z) := by
    rw [← int2 (intg iω kωy bωy cFy) (intg iω kωy bωy cDm2)]
    exact integral_congr_ae (Filter.Eventually.of_forall fun z => by
      show ωy z * J2 z = 2 * β * (ωy z * Fy z) - ωy z * (D z * m2 z)
      rw [hJ2e z]; ring)
  -- positivity of the weighted inequality
  have e0 : 0 ≤ (∫ z, ω z * Gs z) - (∫ z, ω z * Uss z) + (∫ z, ω z * J1x z)
      + (∫ z, ω z * J2y z) - δ * ∫ z, ω z * D z := by
    rw [← int5 (intg iω kω bω cGs) (intg iω kω bω cUss) (intg iω kω bω cJ1x)
      (intg iω kω bω cJ2y) iD δ]
    apply integral_nonneg
    intro z
    have h1 := hineq z
    have h2 : 0 ≤ ω z * (Gs z - Uss z + J1x z + J2y z - δ * D z) :=
      mul_nonneg (pω z).le (by linarith)
    show 0 ≤ ω z * Gs z - ω z * Uss z + ω z * J1x z + ω z * J2y z - δ * (ω z * D z)
    linarith [h2]
  -- pointwise bounds
  have a5 : 0 ≤ ∫ z, ω z * D z := integral_nonneg fun z => mul_nonneg (pω z).le (hD0 z)
  have q1 : |∫ z, ωs z * G z| ≤ δ / 4 * (∫ z, ω z * D z) + K ^ 2 * k ^ 2 / δ * ∫ z, ω z := by
    refine int_abs_le (intg iω kωs bωs cG) iω iD _ _ fun z => ?_
    have hX : 0 ≤ δ / 4 * D z + K ^ 2 * k ^ 2 / δ := by
      have := hD0 z; positivity
    have hkG : |k * G z| ≤ δ / 4 * D z + K ^ 2 * k ^ 2 / δ := by
      apply abs_le_of_sq_le_sq _ hX
      have hxy : (δ / 4 * D z) * (K ^ 2 * k ^ 2 / δ) = K ^ 2 * k ^ 2 * D z / 4 := by
        field_simp
      have h4 : 4 * ((δ / 4 * D z) * (K ^ 2 * k ^ 2 / δ)) ≤ (δ / 4 * D z + K ^ 2 * k ^ 2 / δ) ^ 2 := by
        nlinarith [sq_nonneg (δ / 4 * D z - K ^ 2 * k ^ 2 / δ)]
      have h5 : (k * G z) ^ 2 ≤ k ^ 2 * (K ^ 2 * D z) := by
        rw [mul_pow]; exact mul_le_mul_of_nonneg_left (hGK z) (sq_nonneg k)
      nlinarith
    rw [abs_mul]
    rw [abs_mul, abs_of_pos hk] at hkG
    calc |ωs z| * |G z| ≤ (k * ω z) * |G z| := mul_le_mul_of_nonneg_right (bωs z) (abs_nonneg _)
      _ = ω z * (k * |G z|) := by ring
      _ ≤ ω z * (δ / 4 * D z + K ^ 2 * k ^ 2 / δ) := mul_le_mul_of_nonneg_left hkG (pω z).le
      _ = _ := by ring
  have q2 : |∫ z, ωss z * U z| ≤ 0 * (∫ z, ω z * D z) + 6 * k ^ 2 * U0 * ∫ z, ω z := by
    refine int_abs_le (intg iω kωss bωss cU) iω iD _ _ fun z => ?_
    rw [abs_mul]
    have hU0' : 0 ≤ U0 := (abs_nonneg _).trans (hU0 z)
    calc |ωss z| * |U z| ≤ (6 * k ^ 2 * ω z) * U0 :=
          mul_le_mul (bωss z) (hU0 z) (abs_nonneg _) ((abs_nonneg _).trans (bωss z))
      _ = _ := by ring
  have hFM' : ∀ z, |F z| ≤ |M2| * D z := fun z =>
    (hFM z).trans (mul_le_mul_of_nonneg_right (le_abs_self _) (hD0 z))
  have q3 : |∫ z, ωxx z * F z| ≤ 6 * ε ^ 2 * |M2| * (∫ z, ω z * D z) + 0 * ∫ z, ω z := by
    refine int_abs_le (intg iω kωxx bωxx cF) iω iD _ _ fun z => ?_
    rw [abs_mul]
    calc |ωxx z| * |F z| ≤ (6 * ε ^ 2 * ω z) * (|M2| * D z) :=
          mul_le_mul (bωxx z) (hFM' z) (abs_nonneg _) ((abs_nonneg _).trans (bωxx z))
      _ = _ := by ring
  have q4 : |∫ z, ωyy z * F z| ≤ 6 * ε ^ 2 * |M2| * (∫ z, ω z * D z) + 0 * ∫ z, ω z := by
    refine int_abs_le (intg iω kωyy bωyy cF) iω iD _ _ fun z => ?_
    rw [abs_mul]
    calc |ωyy z| * |F z| ≤ (6 * ε ^ 2 * ω z) * (|M2| * D z) :=
          mul_le_mul (bωyy z) (hFM' z) (abs_nonneg _) ((abs_nonneg _).trans (bωyy z))
      _ = _ := by ring
  have q5 : |∫ z, ωx z * (D z * m1 z)| ≤ ε * mm * (∫ z, ω z * D z) + 0 * ∫ z, ω z := by
    refine int_abs_le (intg iω kωx bωx cDm1) iω iD _ _ fun z => ?_
    rw [abs_mul, abs_mul, abs_of_nonneg (hD0 z)]
    calc |ωx z| * (D z * |m1 z|) ≤ (ε * ω z) * (D z * mm) :=
          mul_le_mul (bωx z) (mul_le_mul_of_nonneg_left (hm1 z) (hD0 z))
            (mul_nonneg (hD0 z) (abs_nonneg _)) ((abs_nonneg _).trans (bωx z))
      _ = _ := by ring
  have q6 : |∫ z, ωy z * (D z * m2 z)| ≤ ε * mm * (∫ z, ω z * D z) + 0 * ∫ z, ω z := by
    refine int_abs_le (intg iω kωy bωy cDm2) iω iD _ _ fun z => ?_
    rw [abs_mul, abs_mul, abs_of_nonneg (hD0 z)]
    calc |ωy z| * (D z * |m2 z|) ≤ (ε * ω z) * (D z * mm) :=
          mul_le_mul (bωy z) (mul_le_mul_of_nonneg_left (hm2 z) (hD0 z))
            (mul_nonneg (hD0 z) (abs_nonneg _)) ((abs_nonneg _).trans (bωy z))
      _ = _ := by ring
  exact arith_final e0 e1 e2 e3 e4 e8 e5 e6 e9 e7 q1 q2 q3 q4 q5 q6 a5 hεs

lemma wD_integrable {k ε : ℝ} (hk : k ≠ 0) (hε : ε ≠ 0) {D : N3 → ℝ} (cD : CB D) :
    Integrable (fun z => W3 (sc0 k) (sc0 ε) (sc0 ε) z * D z) :=
  intg (W3_integrable (sc0_integrable hk) (sc0_integrable hε) (sc0_integrable hε))
    (W3_cont (sc0_cont k) (sc0_cont ε) (sc0_cont ε)) (C := 1)
    (fun z => by rw [abs_of_pos (W3_pos (sc0_pos k) (sc0_pos ε) (sc0_pos ε) z), one_mul]) cD

/-- Divergence-form Liouville theorem on the hyperplane. -/
lemma liouville_cb (D G Gs U Us Uss J1 J1x J2 J2y F Fx Fy m1 m2 : N3 → ℝ) (β δ K M2 : ℝ)
    (hδ : 0 < δ)
    (hG : LD es G Gs) (hU : LD es U Us) (hUs : LD es Us Uss) (hJ1 : LD ex J1 J1x)
    (hJ2 : LD ey J2 J2y) (hFx : LD ex F Fx) (hFy : LD ey F Fy)
    (cD : CB D) (cG : CB G) (cGs : CB Gs) (cU : CB U) (cUs : CB Us) (cUss : CB Uss)
    (cJ1 : CB J1) (cJ1x : CB J1x) (cJ2 : CB J2) (cJ2y : CB J2y) (cF : CB F) (cFx : CB Fx)
    (cFy : CB Fy) (cm1 : CB m1) (cm2 : CB m2)
    (hJ1e : ∀ z, J1 z = 2 * β * Fx z - D z * m1 z) (hJ2e : ∀ z, J2 z = 2 * β * Fy z - D z * m2 z)
    (hD0 : ∀ z, 0 ≤ D z) (hGK : ∀ z, G z ^ 2 ≤ K ^ 2 * D z) (hFM : ∀ z, |F z| ≤ M2 * D z)
    (hineq : ∀ z, δ * D z ≤ Gs z - Uss z + J1x z + J2y z) :
    ∀ z, D z = 0 := by
  obtain ⟨U0, hU0⟩ := cU.2
  obtain ⟨ma, hma⟩ := cm1.2
  obtain ⟨mb, hmb⟩ := cm2.2
  obtain ⟨mm, hmm⟩ : ∃ mm : ℝ, mm = |ma| + |mb| := ⟨_, rfl⟩
  have hm1 : ∀ z, |m1 z| ≤ mm := fun z =>
    (hma z).trans (by rw [hmm]; linarith [le_abs_self ma, abs_nonneg mb])
  have hm2 : ∀ z, |m2 z| ≤ mm := fun z =>
    (hmb z).trans (by rw [hmm]; linarith [le_abs_self mb, abs_nonneg ma])
  have hmm0 : 0 ≤ mm := by rw [hmm]; positivity
  obtain ⟨Q, hQe⟩ : ∃ Q : ℝ, Q = 24 * |β| * |M2| + 2 * mm + 1 := ⟨_, rfl⟩
  have hQ : 0 < Q := by rw [hQe]; positivity
  obtain ⟨ε, hεe⟩ : ∃ ε : ℝ, ε = min 1 (δ / (4 * Q)) := ⟨_, rfl⟩
  have hε : 0 < ε := by rw [hεe]; exact lt_min one_pos (by positivity)
  have hε1 : ε ≤ 1 := by rw [hεe]; exact min_le_left _ _
  have hε2 : ε ≤ δ / (4 * Q) := by rw [hεe]; exact min_le_right _ _
  have hεs : 24 * |β| * |M2| * ε ^ 2 + 2 * ε * mm ≤ δ / 4 := by
    have h1 : ε * Q ≤ δ / 4 := by
      have h := mul_le_mul_of_nonneg_right hε2 hQ.le
      have e : δ / (4 * Q) * Q = δ / 4 := by field_simp
      linarith
    have h2 : ε ^ 2 ≤ ε := by nlinarith
    have h3 : 24 * |β| * |M2| * ε ^ 2 ≤ 24 * |β| * |M2| * ε :=
      mul_le_mul_of_nonneg_left h2 (by positivity)
    have h4 : ε * Q = 24 * |β| * |M2| * ε + 2 * ε * mm + ε := by rw [hQe]; ring
    linarith
  have pω1 : ∀ z, 0 < W3 (sc0 1) (sc0 ε) (sc0 ε) z := W3_pos (sc0_pos 1) (sc0_pos ε) (sc0_pos ε)
  obtain ⟨R, hRe⟩ : ∃ R : ℝ,
      R = (K ^ 2 / δ + 6 * U0) * ((∫ t, cw t) * ((∫ x, sc0 ε x) * ∫ y, sc0 ε y)) := ⟨_, rfl⟩
  obtain ⟨I1, hI1e⟩ : ∃ I1 : ℝ, I1 = ∫ z, W3 (sc0 1) (sc0 ε) (sc0 ε) z * D z := ⟨_, rfl⟩
  have key : ∀ k : ℝ, 0 < k → k ≤ 1 → δ / 2 * I1 ≤ R * k := by
    intro k hk hk1
    have h := energy_step D G Gs U Us Uss J1 J1x J2 J2y F Fx Fy m1 m2 β δ K M2 hδ hG hU hUs hJ1
      hJ2 hFx hFy cD cG cGs cU cUs cUss cJ1 cJ1x cJ2 cJ2y cF cFx cFy cm1 cm2 hJ1e hJ2e hD0 hGK
      hFM hineq ε k U0 mm hε hk hU0 hm1 hm2 hεs
    rw [W3_integral, sc0_integral k, abs_of_pos (inv_pos.2 hk)] at h
    have hmono : I1 ≤ ∫ z, W3 (sc0 k) (sc0 ε) (sc0 ε) z * D z := by
      rw [hI1e]
      apply integral_mono (wD_integrable one_ne_zero hε.ne' cD) (wD_integrable hk.ne' hε.ne' cD)
      intro z
      apply mul_le_mul_of_nonneg_right _ (hD0 z)
      unfold W3
      exact mul_le_mul_of_nonneg_right (sc0_mono hk.le hk1 _) (mul_pos (sc0_pos _ _) (sc0_pos _ _)).le
    have e : (K ^ 2 / δ + 6 * U0) * k ^ 2 * (k⁻¹ * (∫ t, cw t) * ((∫ x, sc0 ε x) * ∫ y, sc0 ε y))
        = R * k := by
      rw [hRe]; field_simp
    rw [e] at h
    have := mul_le_mul_of_nonneg_left hmono (by positivity : (0:ℝ) ≤ δ / 2)
    linarith
  have hI0 : 0 ≤ I1 := by
    rw [hI1e]; exact integral_nonneg fun z => mul_nonneg (pω1 z).le (hD0 z)
  have hI : I1 ≤ 0 := by
    by_contra hpos
    push_neg at hpos
    obtain ⟨k, hke⟩ : ∃ k : ℝ, k = min 1 (δ / 2 * I1 / (2 * (|R| + 1))) := ⟨_, rfl⟩
    have hk : 0 < k := by rw [hke]; exact lt_min one_pos (by positivity)
    have hk1 : k ≤ 1 := by rw [hke]; exact min_le_left _ _
    have hk2 : k ≤ δ / 2 * I1 / (2 * (|R| + 1)) := by rw [hke]; exact min_le_right _ _
    have h := key k hk hk1
    have h1 : R * k ≤ |R| * k := mul_le_mul_of_nonneg_right (le_abs_self R) hk.le
    have h2 : (|R| + 1) * k ≤ (|R| + 1) * (δ / 2 * I1 / (2 * (|R| + 1))) :=
      mul_le_mul_of_nonneg_left hk2 (by positivity)
    have e : (|R| + 1) * (δ / 2 * I1 / (2 * (|R| + 1))) = δ / 2 * I1 / 2 := by
      field_simp
    have h3 : 0 < δ * I1 := mul_pos hδ hpos
    nlinarith
  have hz : ∫ z, W3 (sc0 1) (sc0 ε) (sc0 ε) z * D z = 0 := by
    rw [← hI1e]; exact le_antisymm hI hI0
  have hae := (integral_eq_zero_iff_of_nonneg
    (fun z => mul_nonneg (pω1 z).le (hD0 z)) (wD_integrable one_ne_zero hε.ne' cD)).1 hz
  have hcont : Continuous (fun z => W3 (sc0 1) (sc0 ε) (sc0 ε) z * D z) :=
    (W3_cont (sc0_cont 1) (sc0_cont ε) (sc0_cont ε)).mul cD.1
  haveI : (volume : Measure N3).IsOpenPosMeasure := by
    show ((volume : Measure ℝ).prod ((volume : Measure ℝ).prod volume)).IsOpenPosMeasure
    infer_instance
  have hfun := (Continuous.ae_eq_iff_eq (volume : Measure N3) hcont continuous_zero).1 hae
  intro z
  have hz' : W3 (sc0 1) (sc0 ε) (sc0 ε) z * D z = 0 := congrFun hfun z
  exact (mul_eq_zero.1 hz').resolve_left (pω1 z).ne'

lemma LD.pow2 {w : N3} {f f' : N3 → ℝ} (hf : LD w f f') :
    LD w (fun z => f z ^ 2) (fun z => 2 * f z * f' z) :=
  (hf.pow 2).congr fun z => by norm_num
lemma LD.pow3 {w : N3} {f f' : N3 → ℝ} (hf : LD w f f') :
    LD w (fun z => f z ^ 3) (fun z => 3 * f z ^ 2 * f' z) :=
  (hf.pow 3).congr fun z => by norm_num
lemma LD.pow4 {w : N3} {f f' : N3 → ℝ} (hf : LD w f f') :
    LD w (fun z => f z ^ 4) (fun z => 4 * f z ^ 3 * f' z) :=
  (hf.pow 4).congr fun z => by norm_num

macro "ld" : tactic => `(tactic| repeat' (first | assumption | exact LD.const _ _ | with_reducible apply LD.sub | with_reducible apply LD.add | with_reducible apply LD.pow2 | with_reducible apply LD.pow3 | with_reducible apply LD.pow4 | with_reducible apply LD.mul))

macro "cb" : tactic => `(tactic| repeat' (first | assumption | exact CB.const _ | with_reducible apply CB.sub | with_reducible apply CB.add | with_reducible apply CB.pow | with_reducible apply CB.mul))

/-- `D = ψ² ψ_s²` and `F = ψ⁴ ψ_s²`. -/
def Dq (J : Jet) (z : N3) : ℝ := J.p z ^ 2 * J.v z ^ 2
def Fq (J : Jet) (z : N3) : ℝ := J.p z ^ 4 * J.v z ^ 2

lemma jet_core (β : ℝ) (J : Jet) (hJ : IsJet J) :
    ∃ Gs Us Uss J1x J2y Fx Fy : N3 → ℝ,
      LD es (Gq β J) Gs ∧ LD es (Uq J) Us ∧ LD es Us Uss ∧
      LD ex (J1q β J) J1x ∧ LD ey (J2q β J) J2y ∧ LD ex (Fq J) Fx ∧ LD ey (Fq J) Fy ∧
      (∀ z, Sk β J z = Gs z - Uss z + J1x z + J2y z
          - (6 * J.f z - 4 * β * Bq J z) * J.p z ^ 2 * J.v z ^ 2) ∧
      (∀ z, J1q β J z = 2 * β * Fx z - Dq J z * (20 * β * J.p z * J.px z)) ∧
      (∀ z, J2q β J z = 2 * β * Fy z - Dq J z * (20 * β * J.p z * J.py z)) ∧
      ((∀ g ∈ J.all, CB g) → CB Gs ∧ CB Us ∧ CB Uss ∧ CB J1x ∧ CB J2y ∧ CB Fx ∧ CB Fy) := by
  obtain ⟨p_s, v_s, q_s, px_s, py_s, pxx_s, pyy_s, f_s, fs_s, p_x, px_x, v_x, vx_x, p_y, py_y,
    v_y, vy_y⟩ := hJ
  refine ⟨_, _, _, _, _, _, _,
    (by
      show LD es (fun z => J.p z ^ 3 * J.v z * (6 * J.f z - 4 * β *
        (J.p z * (J.pxx z + J.pyy z) - (J.px z ^ 2 + J.py z ^ 2) + J.v z * J.q z))) _
      ld),
    (by
      show LD es (fun z => J.p z ^ 4 * J.f z) _
      ld),
    (by ld),
    (by
      show LD ex (fun z => 4 * β * J.p z ^ 4 * J.v z * J.vx z
        - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.px z) _
      ld),
    (by
      show LD ey (fun z => 4 * β * J.p z ^ 4 * J.v z * J.vy z
        - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.py z) _
      ld),
    (by
      show LD ex (fun z => J.p z ^ 4 * J.v z ^ 2) _
      ld),
    (by
      show LD ey (fun z => J.p z ^ 4 * J.v z ^ 2) _
      ld), ?hid, ?h1, ?h2, ?hcb⟩
  case hid =>
    intro z
    simp only [Sk, tauq, lapq, hq, Bq]
    ring
  case h1 =>
    intro z
    simp only [J1q, Dq]
    ring
  case h2 =>
    intro z
    simp only [J2q, Dq]
    ring
  case hcb =>
    intro h
    have cp : CB J.p := h _ (by simp [Jet.all])
    have cv : CB J.v := h _ (by simp [Jet.all])
    have cvs : CB J.vs := h _ (by simp [Jet.all])
    have cq : CB J.q := h _ (by simp [Jet.all])
    have cqs : CB J.qs := h _ (by simp [Jet.all])
    have cpx : CB J.px := h _ (by simp [Jet.all])
    have cpy : CB J.py := h _ (by simp [Jet.all])
    have cpxx : CB J.pxx := h _ (by simp [Jet.all])
    have cpyy : CB J.pyy := h _ (by simp [Jet.all])
    have cvx : CB J.vx := h _ (by simp [Jet.all])
    have cvy : CB J.vy := h _ (by simp [Jet.all])
    have cvxx : CB J.vxx := h _ (by simp [Jet.all])
    have cvyy : CB J.vyy := h _ (by simp [Jet.all])
    have cf : CB J.f := h _ (by simp [Jet.all])
    have cfs : CB J.fs := h _ (by simp [Jet.all])
    have cfss : CB J.fss := h _ (by simp [Jet.all])
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> cb

/-- **Weighted null-energy identity, hyperplane Liouville theorem, and Theorem B.**
(1) Weighted identity: for every jet, `G`, `U`, `J₁`, `J₂` are differentiable in the directions
`∂_s` (`U` twice), `∂_x`, `∂_y` and
`S_cl(k,k) = ∂_s G - ∂_s² U + ∂_x J₁ + ∂_y J₂ - (6 f - 4β B) ψ² ψ_s²`.
(2) Divergence-form Liouville theorem on `ℝ³`: if `δ D ≤ ∂_s G - ∂_s² U + ∂_x J₁ + ∂_y J₂` with
`δ > 0`, `D ≥ 0`, `G² ≤ K² D`, `J_i = 2β ∂_i F - D m_i`, `|F| ≤ M₂ D`, and all the functions
involved are continuous and bounded, then `D = 0` everywhere.
(3) Theorem B: a jet with all sixteen functions continuous and bounded by `C`, `ψ > 0`,
`S_cl(k,k) ≥ 0` and `6 f - 4β B ≥ δ > 0` everywhere on the hyperplane has `ψ_s = 0` on it. -/
theorem weighted_hyperplane :
    -- (1) weighted identity
    (∀ (J : Jet) (β : ℝ), IsJet J →
      ∃ Gs Us Uss J1x J2y : N3 → ℝ,
        LD es (Gq β J) Gs ∧ LD es (Uq J) Us ∧ LD es Us Uss ∧
        LD ex (J1q β J) J1x ∧ LD ey (J2q β J) J2y ∧
        ∀ z, Sk β J z = Gs z - Uss z + J1x z + J2y z
          - (6 * J.f z - 4 * β * Bq J z) * J.p z ^ 2 * J.v z ^ 2) ∧
    -- (2) divergence-form Liouville theorem with a bounded transverse flux
    (∀ (D G Gs U Us Uss J1 J1x J2 J2y F Fx Fy m1 m2 : N3 → ℝ) (β δ K M2 : ℝ),
      0 < δ →
      LD es G Gs → LD es U Us → LD es Us Uss → LD ex J1 J1x → LD ey J2 J2y →
      LD ex F Fx → LD ey F Fy →
      (∀ g ∈ [D, G, Gs, U, Us, Uss, J1, J1x, J2, J2y, F, Fx, Fy, m1, m2], Continuous g ∧ Bd g) →
      (∀ z, J1 z = 2 * β * Fx z - D z * m1 z) → (∀ z, J2 z = 2 * β * Fy z - D z * m2 z) →
      (∀ z, 0 ≤ D z) → (∀ z, G z ^ 2 ≤ K ^ 2 * D z) → (∀ z, |F z| ≤ M2 * D z) →
      (∀ z, δ * D z ≤ Gs z - Uss z + J1x z + J2y z) →
      ∀ z, D z = 0) ∧
    -- (3) Theorem B
    (∀ (J : Jet) (β δ C : ℝ), IsJet J → 0 < δ →
      (∀ g ∈ J.all, Continuous g ∧ ∀ z, |g z| ≤ C) →
      (∀ z, 0 < J.p z) →
      (∀ z, 0 ≤ Sk β J z) →
      (∀ z, δ ≤ 6 * J.f z - 4 * β * Bq J z) →
      ∀ z, J.v z = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro J β hJ
    obtain ⟨Gs, Us, Uss, J1x, J2y, Fx, Fy, hG, hU, hUs, hJ1, hJ2, -, -, hid, -, -, -⟩ :=
      jet_core β J hJ
    exact ⟨Gs, Us, Uss, J1x, J2y, hG, hU, hUs, hJ1, hJ2, hid⟩
  · intro D G Gs U Us Uss J1 J1x J2 J2y F Fx Fy m1 m2 β δ K M2 hδ hG hU hUs hJ1 hJ2 hFx hFy hcb
      hJ1e hJ2e hD0 hGK hFM hineq
    exact liouville_cb D G Gs U Us Uss J1 J1x J2 J2y F Fx Fy m1 m2 β δ K M2 hδ hG hU hUs hJ1 hJ2
      hFx hFy (hcb D (by simp)) (hcb G (by simp)) (hcb Gs (by simp)) (hcb U (by simp))
      (hcb Us (by simp)) (hcb Uss (by simp)) (hcb J1 (by simp)) (hcb J1x (by simp))
      (hcb J2 (by simp)) (hcb J2y (by simp)) (hcb F (by simp)) (hcb Fx (by simp))
      (hcb Fy (by simp)) (hcb m1 (by simp)) (hcb m2 (by simp)) hJ1e hJ2e hD0 hGK hFM hineq
  · intro J β δ C hJ hδ hcb hp hS hB
    have h16 : ∀ g ∈ J.all, CB g := fun g hg => ⟨(hcb g hg).1, C, (hcb g hg).2⟩
    obtain ⟨Gs, Us, Uss, J1x, J2y, Fx, Fy, hG, hU, hUs, hJ1, hJ2, hFx, hFy, hid, h1, h2, hc⟩ :=
      jet_core β J hJ
    obtain ⟨cGs, cUs, cUss, cJ1x, cJ2y, cFx, cFy⟩ := hc h16
    have cp : CB J.p := h16 _ (by simp [Jet.all])
    have cv : CB J.v := h16 _ (by simp [Jet.all])
    have cq : CB J.q := h16 _ (by simp [Jet.all])
    have cpx : CB J.px := h16 _ (by simp [Jet.all])
    have cpy : CB J.py := h16 _ (by simp [Jet.all])
    have cpxx : CB J.pxx := h16 _ (by simp [Jet.all])
    have cpyy : CB J.pyy := h16 _ (by simp [Jet.all])
    have cvx : CB J.vx := h16 _ (by simp [Jet.all])
    have cvy : CB J.vy := h16 _ (by simp [Jet.all])
    have cf : CB J.f := h16 _ (by simp [Jet.all])
    have cD : CB (Dq J) := by
      show CB (fun z => J.p z ^ 2 * J.v z ^ 2)
      cb
    have cG : CB (Gq β J) := by
      show CB (fun z => J.p z ^ 3 * J.v z * (6 * J.f z - 4 * β *
        (J.p z * (J.pxx z + J.pyy z) - (J.px z ^ 2 + J.py z ^ 2) + J.v z * J.q z)))
      cb
    have cU : CB (Uq J) := by
      show CB (fun z => J.p z ^ 4 * J.f z)
      cb
    have cJ1 : CB (J1q β J) := by
      show CB (fun z => 4 * β * J.p z ^ 4 * J.v z * J.vx z
        - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.px z)
      cb
    have cJ2 : CB (J2q β J) := by
      show CB (fun z => 4 * β * J.p z ^ 4 * J.v z * J.vy z
        - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.py z)
      cb
    have cF : CB (Fq J) := by
      show CB (fun z => J.p z ^ 4 * J.v z ^ 2)
      cb
    have cm1 : CB (fun z => 20 * β * J.p z * J.px z) := by cb
    have cm2 : CB (fun z => 20 * β * J.p z * J.py z) := by cb
    have cKg : CB (fun z => J.p z ^ 2 * (6 * J.f z - 4 * β *
        (J.p z * (J.pxx z + J.pyy z) - (J.px z ^ 2 + J.py z ^ 2) + J.v z * J.q z))) := by cb
    obtain ⟨Kc, hKc⟩ := cKg.2
    have hD0 : ∀ z, 0 ≤ Dq J z := fun z => by unfold Dq; positivity
    have hD : ∀ z, Dq J z = 0 := by
      refine liouville_cb (Dq J) (Gq β J) Gs (Uq J) Us Uss (J1q β J) J1x (J2q β J) J2y (Fq J) Fx Fy
        (fun z => 20 * β * J.p z * J.px z) (fun z => 20 * β * J.p z * J.py z) β δ Kc (C ^ 2) hδ
        hG hU hUs hJ1 hJ2 hFx hFy cD cG cGs cU cUs cUss cJ1 cJ1x cJ2 cJ2y cF cFx cFy cm1 cm2
        h1 h2 hD0 ?_ ?_ ?_
      · intro z
        have e : Gq β J z = (J.p z * J.v z) * (J.p z ^ 2 * (6 * J.f z - 4 * β *
            (J.p z * (J.pxx z + J.pyy z) - (J.px z ^ 2 + J.py z ^ 2) + J.v z * J.q z))) := by
          simp only [Gq, lapq, hq]; ring
        have h3 : (J.p z * J.v z) ^ 2 = Dq J z := by unfold Dq; ring
        have h4 : (J.p z ^ 2 * (6 * J.f z - 4 * β *
            (J.p z * (J.pxx z + J.pyy z) - (J.px z ^ 2 + J.py z ^ 2) + J.v z * J.q z))) ^ 2
            ≤ Kc ^ 2 := by
          rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) (hKc z) 2
        rw [e, mul_pow, h3, mul_comm]
        exact mul_le_mul_of_nonneg_right h4 (hD0 z)
      · intro z
        have hpC : J.p z ^ 2 ≤ C ^ 2 := by
          rw [← sq_abs]
          exact pow_le_pow_left₀ (abs_nonneg _) ((hcb J.p (by simp [Jet.all])).2 z) 2
        have e : Fq J z = J.p z ^ 2 * Dq J z := by unfold Fq Dq; ring
        rw [e, abs_of_nonneg (mul_nonneg (sq_nonneg _) (hD0 z))]
        exact mul_le_mul_of_nonneg_right hpC (hD0 z)
      · intro z
        have h5 := hid z
        have h6 := hS z
        have h7 := mul_le_mul_of_nonneg_right (hB z) (hD0 z)
        have e : (6 * J.f z - 4 * β * Bq J z) * J.p z ^ 2 * J.v z ^ 2
            = (6 * J.f z - 4 * β * Bq J z) * Dq J z := by unfold Dq; ring
        linarith
    intro z
    have h := hD z
    unfold Dq at h
    rcases mul_eq_zero.1 h with h' | h'
    · exact absurd h' (pow_ne_zero 2 (hp z).ne')
    · exact pow_eq_zero_iff (two_ne_zero) |>.1 h'

end WeightedHyperplane
