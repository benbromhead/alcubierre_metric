import Mathlib

open scoped ContDiff

namespace Mission

/-- Cumulative monotone longitudinal translation and stationary spatial cutoff. -/
structure Pulse (I f : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ I
  mono : Monotone I
  early : ∀ u ≤ (100 : ℝ), I u = 0
  late : ∀ u ≥ (101 : ℝ), I u = 1
  radial : ContDiff ℝ ∞ f
  range : ∀ r ≥ (0 : ℝ), f r ∈ Set.Icc (0 : ℝ) 1
  core : ∀ r ∈ Set.Icc (0 : ℝ) 17, f r = 1
  exterior : ∀ r ≥ (18 : ℝ), f r = 0

/-- Projected causal envelope including arbitrary concatenations of uniform and
cutoff segments. x is longitudinal position, y the norm of the two transverse
coordinates, and J the integrated longitudinal drift. Launch is in the closed
radius-R ball about (−100,0,0); reception is at (20,0,0). -/
structure Mixed (I : ℝ → ℝ) (m R t : ℝ) (x y J : ℝ → ℝ) : Prop where
  time : 0 ≤ t
  cx : ContinuousOn x (Set.Icc 0 t)
  cy : ContinuousOn y (Set.Icc 0 t)
  cJ : ContinuousOn J (Set.Icc 0 t)
  nonneg : ∀ u ∈ Set.Icc (0 : ℝ) t, 0 ≤ y u
  launch : (x 0 + 100)^2 + y 0 ^ 2 ≤ R^2
  start : J 0 = 0
  finish : x t = 20 ∧ y t = 0
  arc : ∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ t →
    0 ≤ J b - J a ∧ J b - J a ≤ m * (I b - I a) ∧
    (x b - x a - (J b - J a))^2 + (y b - y a)^2 ≤ (b - a)^2
  plateau : ∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ t →
    (∀ u ∈ Set.Icc a b, x u ^ 2 + y u ^ 2 ≤ 17^2) →
    J b - J a = m * (I b - I a)

/-- For the actual cutoff pulse the instantaneous drift, not merely its
upper bound, is prescribed. Radius zero specifies a point launch. -/
def arrivals (I f : ℝ → ℝ) (m R : ℝ) : Set ℝ :=
  {t | ∃ x y J : ℝ → ℝ, Mixed I m R t x y J ∧
    ∀ u ∈ Set.Ioo (0 : ℝ) t,
      HasDerivAt J (m * deriv I u * f (Real.sqrt (x u ^ 2 + y u ^ 2))) u}

/-- Radial Kirchhoff expression in three space dimensions for zero displacement
and initial velocity e*v, at translated separation r and time t. -/
noncomputable def sample (v : ℝ → ℝ) (e r t : ℝ) : ℝ :=
  e * (t / (2 * r * t)) * ∫ s in |r - t|..(r + t), s * v s

noncomputable section

abbrev Ix := Fin 4
abbrev Point := Ix → ℝ
abbrev Scalar := Point → ℝ
abbrev Tensor := Point → Ix → Ix → ℝ
abbrev Material := Point → ℝ → Ix → Ix → ℝ

def coordD (i : Ix) (z : Scalar) (p : Point) : ℝ :=
  deriv (fun r : ℝ => z (p + r • Pi.single i (1 : ℝ))) 0

def mark (x t : ℝ) : Point := ![t, x, 0, 0]

def rad (p : Point) : ℝ := Real.sqrt (p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2)
def distA (p : Point) : ℝ := Real.sqrt ((p 1 + 100)^2 + p 2 ^ 2 + p 3 ^ 2)
def slab (p : Point) : Prop := p 0 ∈ Set.Ioo (-1 : ℝ) 121

def sgn (s : Bool) : ℝ := if s then 1 else -1
def drift (μ : ℝ) (s : Bool) : ℝ := if s then μ else 0

def beta (I f : ℝ → ℝ) (m : ℝ) (p : Point) : ℝ := m * deriv I (p 0) * f (rad p)
def minkShift (b : ℝ) : Ix → Ix → ℝ :=
  ![![b^2 - 1, -b, 0, 0], ![-b, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]
def jordan (I f : ℝ → ℝ) (m : ℝ) : Tensor := fun p => minkShift (beta I f m p)
def jInv (I f : ℝ → ℝ) (m : ℝ) : Tensor := fun p =>
  let b := beta I f m p
  ![![-1, -b, 0, 0], ![-b, 1 - b^2, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]

def factor (Ω : ℝ → ℝ) (p : Point) : ℝ := (Ω (p 0) ^ 2)⁻¹
def ein (I f Ω : ℝ → ℝ) (m : ℝ) : Tensor :=
  fun p i j => Ω (p 0) ^ 2 * jordan I f m p i j
def einInv (I f Ω : ℝ → ℝ) (m : ℝ) : Tensor :=
  fun p i j => factor Ω p * jInv I f m p i j

/-- Connection Γ^k_ij and coordinate Ricci, with all four indices summed where indicated. -/
def conn (g gi : Tensor) (k i j : Ix) (p : Point) : ℝ :=
  (∑ l : Ix, gi p k l * (coordD i (fun z => g z j l) p +
    coordD j (fun z => g z i l) p - coordD l (fun z => g z i j) p)) / 2

def ric (g gi : Tensor) : Tensor := fun p i j =>
  ∑ k : Ix, (coordD k (conn g gi k i j) p - coordD j (conn g gi k i k) p +
    ∑ l : Ix, (conn g gi k i j p * conn g gi l k l p -
      conn g gi k i l p * conn g gi l j k p))

def curvature (I f Ω : ℝ → ℝ) (m : ℝ) : Tensor := ric (ein I f Ω m) (einInv I f Ω m)

/-- Divergence in coordinate density form. For j, √(-det j)=1; for G, Ω⁴. -/
def divWave (A : Tensor) (z : Scalar) (p : Point) : ℝ :=
  ∑ i : Ix, coordD i (fun r => ∑ j : Ix, A r i j * coordD j z r) p

def flux (I f Ω : ℝ → ℝ) (m : ℝ) (w : Scalar) : Tensor :=
  fun p i j => Ω (p 0) ^ 4 * w p * einInv I f Ω m p i j

def gate (c : ℝ) : ℝ := Real.smoothTransition (c + 1/2)
def band (t : ℝ) : ℝ := Real.smoothTransition (t + 2) * Real.smoothTransition (122 - t)
def rankOne (z : Scalar) : Tensor := fun p i j => coordD i z p * coordD j z p

def base (a : ℝ) (Ω : ℝ → ℝ) : Tensor := fun p i j =>
  a^2 * factor Ω p * (if i = j then (if i = 0 then 3 else 1) else 0)

/-- The material kinetic block of ONE law, written before choosing either sign.
The two other blocks are h and factor Ω. The material coordinates are Φ=id. -/
def law (I f Ω : ℝ → ℝ) (a μ h ε : ℝ) (q : Scalar) (u : Bool → Scalar) : Material :=
  fun p c i j =>
    let b := base a Ω p i j
    let R := curvature I f Ω 0 p i j
    let V := rankOne (u false) p i j
    b + band (p 0) * (R + gate c * (curvature I f Ω μ p i j - R) - b) -
      h * rankOne q p i j - ε^2 * factor Ω p *
        (V + gate c * (rankOne (u true) p i j - V))

def selector (q : Scalar) (s : Bool) : Scalar := fun p => sgn s * q p
def probe (u : Bool → Scalar) (ε : ℝ) (s σ : Bool) : Scalar :=
  fun p => (sgn σ * ε) * u s p

/-- Trace-reversed kinetic source in the identity material chart: dΦ is the
identity, while χ and ψ are actual coordinate functions with their own gradients. -/
def pull (H : Material) (Ω : ℝ → ℝ) (h : ℝ) (χ ψ : Scalar) : Tensor :=
  fun p i j => H p (χ p) i j + h * rankOne χ p i j + factor Ω p * rankOne ψ p i j

/-- The uniform drift changes only the longitudinal argument of a flat wave. -/
def trans (I : ℝ → ℝ) (m : ℝ) (p : Point) : Point :=
  ![p 0, p 1 - m * I (p 0), p 2, p 3]

def translated (I : ℝ → ℝ) (m : ℝ) (U : Scalar) : Scalar :=
  fun p => U (trans I m p)

/-- Finite propagation for arbitrary smooth scalar pairs with equal Cauchy
data, not tied to any packet, emitter, receiver or desired wave value.
The projected cone contains the chronological past in the cutoff metric. -/
def Comparison (I f : ℝ → ℝ) (m : ℝ) : Prop :=
  ∀ z w : Scalar, ContDiff ℝ ∞ z → ContDiff ℝ ∞ w →
    (∀ r : Point, r 0 = 0 → z r = w r ∧ coordD 0 z r = coordD 0 w r) →
    ∀ p : Point, p 0 ∈ Set.Ioc (0 : ℝ) 120 → z p ≠ w p →
      ∃ q : Point, 0 < q 0 ∧ q 0 < p 0 ∧
        divWave (jInv I f m) z q ≠ divWave (jInv I f m) w q ∧
        ∃ J : ℝ, 0 ≤ J ∧ J ≤ m * (I (p 0) - I (q 0)) ∧
          (p 1 - q 1 - J)^2 + (p 2 - q 2)^2 + (p 3 - q 3)^2 ≤ (p 0 - q 0)^2

/-- Unsigned data. U is a separate Minkowski wave, not the cutoff solution.
The translated wave solves the spatially uniform problem. Comparison is an
external all-point support theorem for the cutoff operator. -/
structure Inputs (I f v Ω : ℝ → ℝ) (a μ ρ : ℝ) (q U : Scalar) (u : Bool → Scalar) : Prop where
  pulse : Pulse I f
  scale : 0 < a ∧ 123 * a < 1/4
  conformal : ContDiff ℝ ∞ Ω
  positive : ∀ t, 0 < Ω t
  affine : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t
  size : 0 < μ ∧ μ ≤ 1 ∧ 0 < ρ ∧ ρ < μ / 2
  speed : ∀ t, μ * deriv I t < 1
  packet : ContDiff ℝ ∞ v
  nonneg : ∀ r : ℝ, 0 ≤ v r
  center : 0 < v 0
  support : ∀ r : ℝ, ρ ≤ |r| → v r = 0
  qsmooth : ContDiff ℝ ∞ q
  usmooth : ∀ s, ContDiff ℝ ∞ (u s)
  qzero : ∀ p : Point, p 0 = 0 → q p = 0
  seed : ∀ p : Point, p 0 = 0 → (|p 2| < 10 ∨ 190 < rad p) → coordD 0 q p = 0
  active : ∃ p : Point, p 0 = 0 ∧ coordD 0 q p ≠ 0
  data : ∀ s (p : Point), p 0 = 0 → u s p = 0 ∧ coordD 0 (u s) p = v (distA p)
  plateau : ∀ p : Point, 99 < p 0 → p 0 < 122 → rad p < 43 → q p = 1
  common : ∀ p : Point, p 0 < 100 ∨ 41 < rad p → u true p = u false p
  freeSeed : ∀ p, slab p → divWave (flux I f Ω 0 (fun _ => 1)) q p = 0
  freeWave : ∀ s p, slab p → divWave (jInv I f (drift μ s)) (u s) p = 0
  uniformSmooth : ContDiff ℝ ∞ U
  uniformData : ∀ p : Point, p 0 = 0 → U p = 0 ∧ coordD 0 U p = v (distA p)
  minkowski : ∀ p, slab p → divWave (fun _ => minkShift 0) U p = 0
  kirchhoff : ∀ p : Point, p 0 ∈ Set.Ioc (0 : ℝ) 120 → 0 < distA p →
    U p = sample v 1 (distA p) (p 0)
  translatedSmooth : ∀ s, ContDiff ℝ ∞ (translated I (drift μ s) U)
  translatedData : ∀ s (p : Point), p 0 = 0 →
    translated I (drift μ s) U p = 0 ∧
    coordD 0 (translated I (drift μ s) U) p = v (distA p)
  translatedWave : ∀ s p, slab p →
    divWave (jInv I (fun _ => 1) (drift μ s)) (translated I (drift μ s) U) p = 0
  comparison : ∀ s, Comparison I f (drift μ s)

/-- All dynamical statements use the same material block H. The selector force
is zero componentwise, stronger than vanishing after contraction. -/
structure Loaded (I f Ω : ℝ → ℝ) (m h : ℝ) (H : Material) (χ ψ : Scalar) : Prop where
  source : ∀ p, slab p → pull H Ω h χ ψ p = curvature I f Ω m p
  force : ∀ p, slab p → ∀ i j, deriv (fun c => H p c i j) (χ p) = 0
  selectorEq : ∀ p, slab p → divWave (flux I f Ω m (fun _ => h)) χ p = 0
  probeEq : ∀ p, slab p → divWave (flux I f Ω m (factor Ω)) ψ p = 0

open Filter Topology

private def bg_η (i j : Ix) : ℤ := if i = j then (if i = 0 then -1 else 1) else 0
private def bg_t (i : Ix) : ℤ := if i = 0 then 1 else 0

/-- Coefficients of Γ after factoring out Ω'/Ω. -/
private def bg_c (k i j : Ix) : ℤ :=
  if i = 0 then (if k = j then 1 else 0)
  else if j = 0 then (if k = i then 1 else 0)
  else if k = 0 ∧ i = j then 1 else 0

private theorem bg_conn_coeff (k i j : Ix) :
    (∑ l : Ix, bg_η k l * (bg_t i * bg_η j l + bg_t j * bg_η i l - bg_t l * bg_η i j)) =
    bg_c k i j := by
  rw [Fin.sum_univ_four]
  fin_cases k <;> fin_cases i <;> fin_cases j <;> decide

/-- In the affine slab (Ω'/Ω)' = −(Ω'/Ω)². -/
private theorem bg_ric_coeff (i j : Ix) :
    (∑ k : Ix, (-bg_t k * bg_c k i j - -bg_t j * bg_c k i k +
      ∑ l : Ix, (bg_c k i j * bg_c l k l - bg_c k i l * bg_c l j k))) =
    (if i = j then (if i = 0 then 3 else 1) else 0) := by
  simp only [Fin.sum_univ_four]
  fin_cases i <;> fin_cases j <;> decide

private theorem bg_diag (i j : Ix) : minkShift 0 i j = (bg_η i j : ℝ) := by
  fin_cases i <;> fin_cases j <;> norm_num [bg_η, minkShift]

private theorem bg_inv (I f : ℝ → ℝ) (p : Point) (i j : Ix) :
    jInv I f 0 p i j = (bg_η i j : ℝ) := by
  rw [← bg_diag]
  simp [jInv, minkShift, beta]

private theorem bg_near {p : Point} (hp : slab p) (i : Ix) :
    ∀ᶠ r : ℝ in 𝓝 0, slab (p + r • Pi.single i (1 : ℝ)) := by
  have hc : Continuous (fun r : ℝ => (p + r • Pi.single i (1 : ℝ) : Point) 0) := by fun_prop
  exact hc.continuousAt.eventually (Ioo_mem_nhds (by simpa using hp.1) (by simpa using hp.2))

private theorem bg_dΩ {Ω : ℝ → ℝ} {a : ℝ}
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (i : Ix) :
    HasDerivAt (fun r : ℝ => Ω ((p + r • Pi.single i (1 : ℝ) : Point) 0))
      (-(a * bg_t i)) 0 := by
  have ht : HasDerivAt (fun r : ℝ => (p + r • Pi.single i (1 : ℝ) : Point) 0)
      (bg_t i : ℝ) 0 := by
    simpa [Pi.single_apply, bg_t, eq_comm] using
      (((hasDerivAt_id (0 : ℝ)).mul_const ((Pi.single i (1 : ℝ) : Point) 0)).const_add (p 0))
  apply ((ht.const_mul a).const_sub 1).congr_of_eventuallyEq
  filter_upwards [bg_near hp i] with r hr
  exact aff _ ⟨(by norm_num : (-3:ℝ) ≤ -1).trans hr.1.le,
    hr.2.le.trans (by norm_num : (121:ℝ) ≤ 123)⟩

private theorem bg_dmetric {I f Ω : ℝ → ℝ} {a : ℝ}
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (i j l : Ix) :
    coordD i (fun z => ein I f Ω 0 z j l) p =
      2 * Ω (p 0) * (-(a * bg_t i)) * bg_η j l := by
  have h := (((bg_dΩ aff p hp i).pow 2).mul_const (bg_η j l : ℝ)).deriv
  simpa [coordD, ein, jordan, beta, bg_diag] using h

private theorem bg_conn {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t)
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (k i j : Ix) :
    conn (ein I f Ω 0) (einInv I f Ω 0) k i j p =
      (-a * (Ω (p 0))⁻¹) * bg_c k i j := by
  have hΩ := (pos (p 0)).ne'
  rw [← bg_conn_coeff, conn]
  simp only [einInv, factor, bg_inv, bg_dmetric aff p hp, Int.cast_sum, Int.cast_mul,
    Int.cast_sub, Int.cast_add]
  rw [div_eq_iff (by norm_num : (2:ℝ) ≠ 0), Finset.mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro l _
  field_simp
  ring

private theorem bg_dconn {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t)
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (d k i j : Ix) :
    coordD d (conn (ein I f Ω 0) (einInv I f Ω 0) k i j) p =
      a^2 * factor Ω p * (-(bg_t d : ℝ) * bg_c k i j) := by
  have hi := (bg_dΩ aff p hp d).inv (pos _).ne'
  have hc := (hi.const_mul (-a)).mul_const (bg_c k i j : ℝ)
  have hd := hc.congr_of_eventuallyEq (f₁ := fun r : ℝ =>
    conn (ein I f Ω 0) (einInv I f Ω 0) k i j (p + r • Pi.single d (1 : ℝ))) (by
      filter_upwards [bg_near hp d] with r hr
      exact bg_conn pos aff _ hr k i j)
  rw [coordD, hd.deriv]
  simp only [zero_smul, add_zero, factor, div_eq_mul_inv]
  ring

theorem base_actual {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t) (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) : curvature I f Ω 0 p = base a Ω p := by
  funext i j
  have hs := congrArg (fun z : ℤ => (z : ℝ)) (bg_ric_coeff i j)
  push_cast at hs
  unfold curvature ric base
  simp only [bg_dconn pos aff p hp, bg_conn pos aff p hp]
  rw [← hs, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  rw [mul_add, mul_sub, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro l _
  unfold factor
  rw [← inv_pow]
  ring

section
open Filter Topology

theorem ld_scale (c : ℝ) (z : Scalar) (i : Ix) (p : Point) :
    coordD i (fun x => c*z x) p = c*coordD i z p := by
  unfold coordD
  exact deriv_const_mul_field c

private theorem ld_local {p : Point} {z w : Scalar} (h : z =ᶠ[𝓝 p] w) (i : Ix) :
    coordD i z p = coordD i w p := by
  let l := fun r : ℝ => p + r • Pi.single i (1 : ℝ)
  have hc : Continuous l := by unfold l; fun_prop
  have ht : Tendsto l (𝓝 0) (𝓝 p) := by simpa [l] using (hc.tendsto 0)
  exact (h.comp_tendsto ht).deriv_eq

private theorem ld_conn {g gi g' gi' : Tensor} {p : Point}
    (a : g =ᶠ[𝓝 p] g') (b : gi =ᶠ[𝓝 p] gi') (k i j : Ix) :
    conn g gi k i j p = conn g' gi' k i j p := by
  have d (m n l : Ix) : coordD m (fun q => g q n l) p = coordD m (fun q => g' q n l) p := by
    apply ld_local
    filter_upwards [a] with q hq using congrArg (fun z => z n l) hq
  unfold conn
  simp only [b.eq_of_nhds, d]

private theorem ld_ric {g gi g' gi' : Tensor} {p : Point}
    (a : g =ᶠ[𝓝 p] g') (b : gi =ᶠ[𝓝 p] gi') : ric g gi p = ric g' gi' p := by
  have d (m k i j : Ix) : coordD m (conn g gi k i j) p = coordD m (conn g' gi' k i j) p := by
    apply ld_local
    filter_upwards [a.eventuallyEq_nhds, b.eventuallyEq_nhds] with q hq hq' using ld_conn hq hq' k i j
  funext i j
  simp only [ric, d, ld_conn a b]

private theorem ld_wave_local {p : Point} {A B : Tensor} {z w : Scalar}
    (hA : A =ᶠ[𝓝 p] B) (hz : z =ᶠ[𝓝 p] w) : divWave A z p = divWave B w p := by
  apply Finset.sum_congr rfl
  intro i _
  apply ld_local
  filter_upwards [hA, hz.eventuallyEq_nhds] with r hr he
  simp only [hr, ld_local he]

private theorem ld_wave_scale (C c : ℝ) (A : Tensor) (z : Scalar) (p : Point) :
    divWave (fun r i j => C * A r i j) (fun x => c * z x) p = C*c*divWave A z p := by
  unfold divWave
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [← ld_scale]
  congr 1
  funext r
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [ld_scale]
  ring

variable {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}

private theorem ld_split (L : Inputs I f v Ω a μ ρ q U u) {p : Point} (hp : slab p) :
    (q =ᶠ[𝓝 p] fun _ => 1) ∨
    ((∀ᶠ z in 𝓝 p, ∀ m : ℝ, beta I f m z = 0) ∧ u true =ᶠ[𝓝 p] u false) := by
  have cr : Continuous rad := by unfold rad; fun_prop
  have ct : Continuous (fun z : Point => z 0) := continuous_apply _
  by_cases h : 99 < p 0 ∧ rad p < 43
  · left
    have ht : p 0 < 122 := hp.2.trans (by norm_num)
    filter_upwards [ct.continuousAt.eventually (lt_mem_nhds h.1),
      ct.continuousAt.eventually (gt_mem_nhds ht), cr.continuousAt.eventually (gt_mem_nhds h.2)]
      with z hz hz' hz'' using L.plateau z hz hz' hz''
  right
  have e : ∀ᶠ z in 𝓝 p, z 0 < 100 ∨ 41 < rad z := by
    by_cases ht : p 0 < 100
    · filter_upwards [ct.continuousAt.eventually (gt_mem_nhds ht)] with z hz using Or.inl hz
    have hr : 41 < rad p := by push Not at h; linarith [h (by linarith)]
    filter_upwards [cr.continuousAt.eventually (lt_mem_nhds hr)] with z hz using Or.inr hz
  refine ⟨?_, e.mono L.common⟩
  filter_upwards [e] with z hz
  intro m
  rcases hz with ht|hr
  · have hI : I =ᶠ[𝓝 (z 0)] fun _ => 0 := by
      filter_upwards [gt_mem_nhds ht] with t ht using L.pulse.early t ht.le
    simp only [beta, hI.deriv_eq, deriv_const, mul_zero, zero_mul]
  · rw [beta, L.pulse.exterior _ (by linarith), mul_zero]

private theorem ld_law (L : Inputs I f v Ω a μ ρ q U u) (h ε : ℝ) (s : Bool)
    {p : Point} (hp : slab p) (i j : Ix) :
    (fun c => law I f Ω a μ h ε q u p c i j) =ᶠ[𝓝 (selector q s p)]
      fun _ => curvature I f Ω (drift μ s) p i j - h * rankOne q p i j -
        ε^2 * factor Ω p * rankOne (u s) p i j := by
  have hb : band (p 0) = 1 := by
    rw [band, Real.smoothTransition.one_of_one_le (by linarith [hp.1] : 1 ≤ p 0 + 2),
      Real.smoothTransition.one_of_one_le (by linarith [hp.2] : 1 ≤ 122 - p 0), one_mul]
  rcases ld_split L hp with hq|⟨hm,hu⟩
  · cases s
    · have hc : selector q false p < -1/2 := by norm_num [selector,sgn,hq.eq_of_nhds]
      filter_upwards [gt_mem_nhds hc] with c hc
      have hg : gate c = 0 := Real.smoothTransition.zero_of_nonpos (by linarith)
      simp only [law, hb, hg, drift, Bool.false_eq_true, ite_false, zero_mul, add_zero, one_mul]
      ring
    · have hc : 1/2 < selector q true p := by norm_num [selector,sgn,hq.eq_of_nhds]
      filter_upwards [lt_mem_nhds hc] with c hc
      have hg : gate c = 1 := Real.smoothTransition.one_of_one_le (by linarith)
      simp only [law, hb, hg, drift, ite_true, one_mul]
      ring
  have hc (m : ℝ) : curvature I f Ω m p = curvature I f Ω 0 p := by
    apply ld_ric
    · filter_upwards [hm] with z hz
      funext b c
      simp only [ein, jordan, hz]
    · filter_upwards [hm] with z hz
      funext b c
      simp only [einInv, jInv, hz]
  have hr : rankOne (u true) p i j = rankOne (u false) p i j := by
    simp only [rankOne, ld_local hu]
  filter_upwards with c
  cases s <;> simp only [law, hb, hc μ, hc (drift μ _), hr, sub_self, mul_zero, add_zero, one_mul] <;> ring

private theorem ld_seed (L : Inputs I f v Ω a μ ρ q U u) (m : ℝ) {p : Point} (hp : slab p) :
    divWave (flux I f Ω m (fun _ => 1)) q p = 0 := by
  rcases ld_split L hp with hq|⟨hm,_⟩
  · rw [ld_wave_local (EventuallyEq.rfl) hq]
    simp [divWave, coordD]
  · have hA : flux I f Ω m (fun _ => 1) =ᶠ[𝓝 p] flux I f Ω 0 (fun _ => 1) := by
      filter_upwards [hm] with z hz
      funext i j
      simp only [flux, einInv, jInv, hz]
    rw [ld_wave_local hA EventuallyEq.rfl, L.freeSeed p hp]

private theorem ld_rank (z : Scalar) (c : ℝ) (p : Point) (i j : Ix) :
    rankOne (fun x => c * z x) p i j = c^2 * rankOne z p i j := by
  rw [rankOne, ld_scale, ld_scale, rankOne]
  ring

theorem loaded_all (L : Inputs I f v Ω a μ ρ q U u) (h ε : ℝ) :
    ∀ s σ : Bool, Loaded I f Ω (drift μ s) h (law I f Ω a μ h ε q u)
      (selector q s) (probe u ε s σ) := by
  intro s σ
  constructor
  · intro p hp
    funext i j
    have hs (t : Bool) : sgn t ^ 2 = 1 := by cases t <;> norm_num [sgn]
    rw [pull, (ld_law L h ε s hp i j).eq_of_nhds]
    unfold selector probe
    rw [ld_rank, ld_rank, mul_pow, hs s, hs σ]
    ring
  · intro p hp i j
    rw [(ld_law L h ε s hp i j).deriv_eq, deriv_const]
  · intro p hp
    have hA : flux I f Ω (drift μ s) (fun _ => h) =
        fun r i j => h * flux I f Ω (drift μ s) (fun _ => 1) r i j := by
      funext r i j; unfold flux; ring
    unfold selector
    rw [hA, ld_wave_scale, ld_seed L _ hp, mul_zero]
  · intro p hp
    have hA : flux I f Ω (drift μ s) (factor Ω) =
        fun r i j => 1 * jInv I f (drift μ s) r i j := by
      funext r i j
      unfold flux einInv factor
      have hΩ := L.positive (r 0)
      field_simp
    unfold probe
    rw [hA, ld_wave_scale, L.freeWave s p hp, mul_zero]

end


open Filter Topology in
private theorem tr_coordD {p : Point} {z w : Scalar} (i : Ix) (hz : z =ᶠ[𝓝 p] w) :
    coordD i z p = coordD i w p := by
  have hc : Continuous (fun r : ℝ => p + r • Pi.single i (1 : ℝ)) := by fun_prop
  have ht : Tendsto (fun r : ℝ => p + r • Pi.single i (1 : ℝ)) (𝓝 0) (𝓝 p) := by
    simpa using hc.tendsto 0
  exact (hz.comp_tendsto ht).deriv_eq

open Filter Topology in
private theorem tr_wave {p : Point} {A B : Tensor} {z w : Scalar}
    (ha : A =ᶠ[𝓝 p] B) (hz : z =ᶠ[𝓝 p] w) : divWave A z p = divWave B w p := by
  unfold divWave
  refine Finset.sum_congr rfl fun i _ => tr_coordD i ?_
  filter_upwards [ha, hz.eventuallyEq_nhds] with r hr he
  exact Finset.sum_congr rfl fun j _ => by rw [hr, tr_coordD j he]

open Filter Topology in
/-- A nonzero residual for the cutoff operator acting on a uniform solution
requires a point in the pulse interval and outside the open plateau. -/
private theorem tr_rim {I f : ℝ → ℝ} {m : ℝ} {z : Scalar} {p : Point}
    (P : Pulse I f) (h : divWave (jInv I f m) z p ≠ 0)
    (hu : divWave (jInv I (fun _ => 1) m) z p = 0) :
    p 0 ∈ Set.Icc (100 : ℝ) 101 ∧ 17 ≤ rad p := by
  have bad : ¬ beta I f m =ᶠ[𝓝 p] beta I (fun _ => 1) m := by
    intro hb
    apply h
    refine Eq.trans (tr_wave ?_ EventuallyEq.rfl) hu
    filter_upwards [hb] with r hr
    simp only [jInv, hr]
  constructor
  · by_contra hn
    have hd : ∀ᶠ t in 𝓝 (p 0), deriv I t = 0 := by
      rcases lt_or_ge (p 0) 100 with he | he
      · have hI : I =ᶠ[𝓝 (p 0)] fun _ => 0 := (gt_mem_nhds he).mono fun t ht => P.early t ht.le
        filter_upwards [hI.deriv] with t ht using ht.trans (deriv_const t _)
      · have hl : 101 < p 0 := lt_of_not_ge fun hle => hn ⟨he, hle⟩
        have hI : I =ᶠ[𝓝 (p 0)] fun _ => 1 := (lt_mem_nhds hl).mono fun t ht => P.late t ht.le
        filter_upwards [hI.deriv] with t ht using ht.trans (deriv_const t _)
    apply bad
    have hc : Continuous (fun r : Point => r 0) := continuous_apply _
    filter_upwards [(hc.tendsto p).eventually hd] with r hr
    simp [beta, hr]
  · by_contra! hr
    apply bad
    have hc : Continuous rad := by unfold rad; fun_prop
    filter_upwards [(hc.tendsto p).eventually (gt_mem_nhds hr)] with r hlt
    simp [beta, P.core (rad r) ⟨Real.sqrt_nonneg _, hlt.le⟩]

open Filter Topology in
/-- Outside the translated forward ball, Kirchhoff vanishes on a neighborhood.
Thus no cutoff wave operator, even with different coefficients, can see a source. -/
private theorem tr_forward {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) {m : ℝ} {p : Point}
    (ht : p 0 ∈ Set.Ioo (0 : ℝ) 120)
    (h : divWave (jInv I f m) (translated I m U) p ≠ 0) :
    distA (trans I m p) ≤ p 0 + ρ := by
  by_contra! hfar
  have hI := L.pulse.smooth.continuous
  have hc : Continuous (fun r : Point => distA (trans I m r)) := by
    change Continuous (fun r : Point => Real.sqrt ((r 1 - m * I (r 0) + 100)^2 + r 2^2 + r 3^2))
    fun_prop
  have hc' : Continuous (fun r : Point => r 0 + ρ) := by fun_prop
  have htime : Continuous (fun r : Point => r 0) := continuous_apply _
  have hz : translated I m U =ᶠ[𝓝 p] fun _ => 0 := by
    filter_upwards [hc'.continuousAt.eventually_lt hc.continuousAt hfar,
      (htime.tendsto p).eventually (Ioo_mem_nhds ht.1 ht.2)] with r hr hrT
    have hpos : 0 < distA (trans I m r) := by linarith [hrT.1, L.size.2.2.1]
    have he : Set.EqOn (fun x : ℝ => x * v x) (fun _ => 0)
        (Set.uIcc |distA (trans I m r) - r 0| (distA (trans I m r) + r 0)) := by
      rw [abs_of_nonneg (by linarith [L.size.2.2.1] : 0 ≤ distA (trans I m r) - r 0),
        Set.uIcc_of_le (by linarith [hrT.1])]
      intro x hx
      change x * v x = 0
      rw [L.support x (by linarith [hx.1, le_abs_self x]), mul_zero]
    change U (trans I m r) = 0
    rw [L.kirchhoff (trans I m r) ⟨hrT.1, hrT.2.le⟩ hpos]
    change sample v 1 (distA (trans I m r)) (r 0) = 0
    unfold sample
    rw [intervalIntegral.integral_congr he]
    simp
  apply h
  rw [tr_wave EventuallyEq.rfl hz]
  simp [divWave, coordD]

private theorem tr_no_source (x y z w t d J ρ : ℝ)
    (hw : w ∈ Set.Icc (100 : ℝ) 101) (ht : w ≤ t) (htc : t ≤ 120)
    (hd : d ≤ 1) (hj : J ≤ 1) (hr : ρ ∈ Set.Icc (0:ℝ) (1/2))
    (incoming : (x+100-d)^2+y^2+z^2 ≤ (w+ρ)^2)
    (outgoing : (20-x-J)^2+y^2+z^2 ≤ (t-w)^2) : x^2+y^2+z^2 < 17^2 := by
  have h : x+100-d ≤ w+ρ := by nlinarith [sq_nonneg y,sq_nonneg z,hw.1,hr.1]
  have hx : x ≤ 5/2 := by linarith [hw.2,hr.2]
  have ht2 : (t-w)^2 ≤ 400 := by nlinarith [hw.1]
  have dx : 33/2 ≤ 20-x-J := by linarith
  have xl : -1 ≤ x := by nlinarith [sq_nonneg y,sq_nonneg z]
  have ht3 : y^2+z^2 ≤ 400-(33/2)^2 := by nlinarith
  nlinarith

/-- Exact receiver transfer from generic two-field forcing support and the
flat radial integral. No receiver-specific propagation premise is used. -/
theorem transfer {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) (s : Bool) (t : ℝ) (ht : t ∈ Set.Ioc (0 : ℝ) 120) :
    u s (mark 20 t) = translated I (drift μ s) U (mark 20 t) := by
  by_contra hne
  obtain ⟨p, hp0, hpt, hdiff, J, _, hJ, hout⟩ := L.comparison s _ _
    (L.usmooth s) (L.translatedSmooth s) (fun r hr => by
      obtain ⟨hz, hd⟩ := L.data s r hr
      obtain ⟨hw, he⟩ := L.translatedData s r hr
      exact ⟨hz.trans hw.symm, hd.trans he.symm⟩) (mark 20 t) ht hne
  change p 0 < t at hpt
  change J ≤ drift μ s * (I t - I (p 0)) at hJ
  change (20 - p 1 - J)^2 + (0 - p 2)^2 + (0 - p 3)^2 ≤ (t - p 0)^2 at hout
  rw [zero_sub, zero_sub, neg_sq, neg_sq] at hout
  have hp : slab p := ⟨by linarith, by linarith [ht.2]⟩
  rw [L.freeWave s p hp, ne_comm] at hdiff
  obtain ⟨hwhen, hwall⟩ := tr_rim L.pulse hdiff (L.translatedWave s p hp)
  have hf := tr_forward L ⟨hp0, hpt.trans_le ht.2⟩ hdiff
  change Real.sqrt ((p 1 - drift μ s * I (p 0) + 100)^2 + p 2^2 + p 3^2) ≤ p 0 + ρ at hf
  rw [sub_add_eq_add_sub] at hf
  obtain ⟨hμ, hmax, hρ, hsmall⟩ := L.size
  have hm : 0 ≤ drift μ s ∧ drift μ s ≤ 1 := by cases s <;> simp [drift, hμ.le, hmax]
  have hI (r : ℝ) : I r ≤ 1 := by
    rcases le_total r 101 with hr | hr
    · exact (L.pulse.mono hr).trans_eq (L.pulse.late 101 le_rfl)
    · exact (L.pulse.late r hr).le
  have hi0 : 0 ≤ I (p 0) := (L.pulse.early 100 le_rfl).symm.le.trans (L.pulse.mono hwhen.1)
  have hd := (mul_le_of_le_one_right hm.1 (hI (p 0))).trans hm.2
  have hj := hJ.trans ((mul_le_of_le_one_right hm.1
    ((sub_le_self _ hi0).trans (hI t))).trans hm.2)
  exact (not_lt_of_ge hwall) ((Real.sqrt_lt' (by norm_num : (0 : ℝ) < 17)).mpr
    (tr_no_source _ _ _ _ _ _ _ _ hwhen hpt.le ht.2 hd hj ⟨hρ.le, by linarith⟩
      (Real.sqrt_le_iff.mp hf).2 hout))


open Filter Topology

/-- The comparison of PDE solutions to these integrals via finite propagation,
and the realization of the pulse by a matter system, are external bridges. -/
theorem co_channel (I f v : ℝ → ℝ) (μ ρ ε : ℝ) (P : Pulse I f)
    (hμ : 0 < μ) (hmax : μ ≤ 1) (hρ : 0 < ρ) (hsmall : ρ < μ / 2)
    (hε : 0 < ε) (hv : Continuous v) (hn : ∀ s : ℝ, 0 ≤ v s)
    (hpos : 0 < v 0) (hsupp : ∀ s : ℝ, ρ ≤ |s| → v s = 0) :
    IsLeast (arrivals I f μ 0) (120 - μ) ∧
    IsLeast (arrivals I f 0 0) 120 ∧
    120 - μ < 120 - μ / 2 ∧ 120 - μ / 2 < 120 - ρ ∧
    (∀ t : ℝ, t ≤ 120 - μ / 2 → t ∉ arrivals I f 0 ρ) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ u ∈ Set.Icc (100 : ℝ) 101, x u ^ 2 + y u ^ 2 < 17^2) ∧
    0 < sample v ε (120 - μ) (120 - μ) ∧
    sample v (-ε) (120 - μ) (120 - μ) < 0 ∧
    (∀ (e t : ℝ), 0 ≤ t → t ≤ 120 - μ / 2 → sample v e 120 t = 0) := by
  have hI (u : ℝ) : 0 ≤ I u ∧ I u ≤ 1 := by
    constructor
    · by_cases h : u ≤ 100
      · rw [P.early u h]
      · exact (P.early 100 le_rfl) ▸ P.mono (le_of_not_ge h)
    · by_cases h : 101 ≤ u
      · rw [P.late u h]
      · exact (P.late 101 le_rfl) ▸ P.mono (le_of_not_ge h)
  have speed (a b X Y : ℝ) (hab : a ≤ b) (h : X^2 + Y^2 ≤ (b-a)^2) : X ≤ b-a := by
    have hs : X^2 ≤ (b-a)^2 := by linarith [sq_nonneg Y]
    exact (le_abs_self X).trans ((sq_le_sq.mp hs).trans_eq (abs_of_nonneg (sub_nonneg.mpr hab)))
  have lead {m R t : ℝ} {x y J : ℝ → ℝ} (hm : m ∈ Set.Icc (0 : ℝ) μ)
      (hr : 0 ≤ R) (H : Mixed I m R t x y J) (u : ℝ) (hu : u ∈ Set.Icc (0 : ℝ) t) :
      x u ≤ -100 + R + u + m := by
    have hs := speed 0 R (x 0 + 100) (y 0) hr (by simpa using H.launch)
    obtain ⟨_, hj, ha⟩ := H.arc 0 u le_rfl hu.1 hu.2
    rw [P.early 0 (by norm_num), sub_zero] at hj
    have hju := hj.trans (mul_le_of_le_one_right hm.1 (hI u).2)
    linarith [speed _ _ _ _ hu.1 ha]
  have bound : ∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t := by
    intro m hm R t x y J hr H
    have hp := lead hm hr H t ⟨H.time, le_rfl⟩
    rw [H.finish.1] at hp
    linarith
  have aperture : ∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ u ∈ Set.Icc (100 : ℝ) 101, x u ^ 2 + y u ^ 2 < 17^2 := by
    intro m hm t x y J H ht
    have hlate : 101 ≤ t := by linarith [bound m hm ρ t x y J hρ.le H, hm.2]
    refine ⟨hlate, ?_⟩
    rintro u ⟨hlo, hhi⟩
    have hut := hhi.trans hlate
    have hxu : x u ≤ 5/2 := by
      linarith [lead hm hρ.le H u ⟨by linarith, hut⟩, hm.2]
    obtain ⟨_, hj, ha⟩ := H.arc u t (by linarith) hut le_rfl
    have hj1 : J t - J u ≤ 1 := hj.trans ((mul_le_of_le_one_right hm.1
      (show I t - I u ≤ 1 by linarith [(hI t).2, (hI u).1])).trans (hm.2.trans hmax))
    rw [H.finish.1, H.finish.2, zero_sub, neg_sq] at ha
    have hxl : -1 ≤ x u := by linarith [speed _ _ _ _ hut ha]
    have hx : x u ^2 ≤ (5/2:ℝ)^2 := by nlinarith
    have hy : (33/2:ℝ)^2 ≤ (20 - x u - (J t - J u))^2 := by
      exact pow_le_pow_left₀ (by norm_num) (by linarith) 2
    have hb : (t-u)^2 ≤ (20:ℝ)^2 := pow_le_pow_left₀ (sub_nonneg.mpr hut) (by linarith) 2
    linarith
  have least (m : ℝ) (hm : m ∈ Set.Icc (0 : ℝ) μ) : IsLeast (arrivals I f m 0) (120 - m) := by
    let x : ℝ → ℝ := fun u => -100 + u + m * I u
    have hc := P.smooth.continuous
    have h0 := P.early 0 (by norm_num)
    have hm1 := hm.2.trans hmax
    have H : Mixed I m 0 (120-m) x (fun _ => 0) (fun u => m * I u) := by
      refine ⟨by linarith, ?_, continuousOn_const, (continuous_const.mul hc).continuousOn,
        fun _ _ => le_rfl, ?_, ?_, ?_, ?_, ?_⟩
      · exact ((continuous_const.add continuous_id).add (continuous_const.mul hc)).continuousOn
      · simp only [x, h0]; linarith
      · rw [h0, mul_zero]
      · exact ⟨by unfold x; rw [P.late _ (by linarith)]; ring, rfl⟩
      · intro a b _ hab _
        refine ⟨sub_nonneg.mpr (mul_le_mul_of_nonneg_left (P.mono hab) hm.1),
          le_of_eq (mul_sub _ _ _).symm, le_of_eq ?_⟩
        unfold x; ring
      · intros; ring
    refine ⟨⟨x, fun _ => 0, fun u => m * I u, H, ?_⟩, ?_⟩
    · intro u _
      have hd := ((P.smooth.differentiable (by simp)) u).hasDerivAt.const_mul m
      suffices h : deriv I u = 0 ∨ f (Real.sqrt (x u ^ 2 + (0:ℝ)^2)) = 1 by
        rcases h with h|h
        · simpa [h] using hd
        · rw [h, mul_one]; exact hd
      by_cases he : u < 100
      · left
        have hl : I =ᶠ[𝓝 u] fun _ => 0 := (gt_mem_nhds he).mono fun v hv => P.early v hv.le
        exact hl.deriv_eq.trans (deriv_const u _)
      by_cases hl : 101 < u
      · left
        have hh : I =ᶠ[𝓝 u] fun _ => 1 := (lt_mem_nhds hl).mono fun v hv => P.late v hv.le
        exact hh.deriv_eq.trans (deriv_const u _)
      right
      apply P.core
      refine ⟨Real.sqrt_nonneg _, Real.sqrt_le_iff.mpr ⟨by norm_num, ?_⟩⟩
      have ha : 0 ≤ x u := by unfold x; linarith [mul_nonneg hm.1 (hI u).1]
      have hb : x u ≤ 2 := by unfold x; linarith [mul_le_of_le_one_right hm.1 (hI u).2]
      nlinarith
    · rintro t ⟨X, Y, J, HX, _⟩
      simpa using bound m hm 0 t X Y J le_rfl HX
  have hr : 0 < 120 - μ := by linarith
  have hp : 0 < ∫ s in |(120 - μ) - (120 - μ)|..((120 - μ) + (120 - μ)), s * v s := by
    rw [sub_self, abs_zero]
    have hb := add_pos hr hr
    apply intervalIntegral.integral_pos hb (continuous_id.mul hv).continuousOn
    · exact fun s hs => mul_nonneg hs.1.le (hn s)
    · have hev : ∀ᶠ s in 𝓝[>] (0:ℝ), 0 < v s :=
        (hv.continuousWithinAt.eventually (lt_mem_nhds hpos))
      obtain ⟨s, hs, hs'⟩ := ((show ∀ᶠ s in 𝓝[>] (0:ℝ), s ∈ Set.Ioo 0 _ from Ioo_mem_nhdsGT hb).and hev).exists
      exact ⟨s, ⟨hs.1.le,hs.2.le⟩, mul_pos hs.1 hs'⟩
  refine ⟨least μ ⟨hμ.le, le_rfl⟩, by simpa using least 0 ⟨le_rfl,hμ.le⟩,
    by linarith, by linarith, ?_, bound, aperture, ?_, ?_, ?_⟩
  · rintro t ht ⟨x,y,J,H,_⟩
    linarith [bound 0 ⟨le_rfl,hμ.le⟩ ρ t x y J hρ.le H]
  · exact mul_pos (mul_pos hε (by positivity)) hp
  · exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (neg_lt_zero.mpr hε) (by positivity)) hp
  · intro e t ht hmaxT
    have hz : Set.EqOn (fun s : ℝ => s * v s) (fun _ => 0) (Set.uIcc |120 - t| (120 + t)) := by
      rw [abs_of_nonneg (by linarith : 0 ≤ 120 - t), Set.uIcc_of_le (by linarith)]
      intro s hs
      change s * v s = 0
      rw [hsupp s (by linarith [hs.1, le_abs_self s]), mul_zero]
    unfold sample
    rw [intervalIntegral.integral_congr hz]
    simp

theorem co_initial {I f : ℝ → ℝ} (P : Pulse I f) (m : ℝ) (p : Point) (h : p 0 = 0) :
    jordan I f m p = minkShift 0 := by
  have he : I =ᶠ[𝓝 (p 0)] fun _ => 0 :=
    (gt_mem_nhds (show p 0 < 100 by linarith)).mono fun t ht => P.early _ ht.le
  have hd : deriv I (p 0) = 0 := he.deriv_eq.trans (deriv_const _ _)
  simp [jordan, beta, hd]

theorem co_station {I f : ℝ → ℝ} (P : Pulse I f) (m x t : ℝ) (hx : 18 ≤ |x|) :
    jordan I f m (mark x t) = minkShift 0 := by
  have hr : rad (mark x t) = |x| := by simp [rad, mark, Real.sqrt_sq_eq_abs]
  simp [jordan, beta, hr, P.exterior _ hx]

theorem co_radius {I f : ℝ → ℝ} (P : Pulse I f) {μ : ℝ} (hμ : 0 < μ) (hmax : μ ≤ 1)
    (s : Bool) (t : ℝ) :
    distA (mark (20 - drift μ s * I t) t) = 120 - drift μ s * I t ∧
    0 < 120 - drift μ s * I t := by
  have hI : I t ≤ 1 := by
    by_cases h : 101 ≤ t
    · exact (P.late t h).le
    · exact (P.mono (le_of_not_ge h)).trans_eq (P.late 101 le_rfl)
  have ha : 0 < 120 - drift μ s * I t := by
    cases s
    · norm_num [drift]
    · simp only [drift, ite_true]
      linarith [mul_le_of_le_one_right hμ.le hI]
  refine ⟨?_, ha⟩
  have hx : 20 - drift μ s * I t + 100 = 120 - drift μ s * I t := by ring
  simp [distA, mark, Real.sqrt_sq_eq_abs, hx, abs_of_pos ha]

/- Analytical consistency control, not a formal existence premise in disguise.
Choose a=1/1000, μ=1/4, ρ=μ/10000 for the reduced inputs only. Use a smooth
positive Ω extending 1-at from [-3,123]. Let I' be twice the indicator of
[100.25,100.75] convolved with a nonnegative unit mollifier of radius 1/8,
I its primitive from the past, f(r)=1-I(83+r). Then μ sup I' ≤ 1/2.
Take v(r)=exp(-1/(1-(r/ρ)^2)) for |r|<ρ, zero elsewhere. Its radial
extension is smooth. For q solve the flat wave for Ωq with zero displacement
and velocity B(y) times a radial cutoff equal to 1 through 180, 0 from 190.
Choose B smooth, zero for |y|≤10, equal to -a on 55≤|y|≤170, and integral
2-110a on [-55,55] (add a bump near 40). On the requested tube the spherical
mean reduces to half the integral from y-t to y+t: the endpoints have
opposite signs and absolute values between 56 and 165. This gives Ωq=1-at
and the freeSeed equation follows from Ω''=0. Keep the seed q uncut on
[-2,122], through the full transition of both probe cutoffs.

Use smooth linear wave evolution for U and both u, with the same radial
velocity. Keep U unchanged, cut both u by one time factor equal to 1 through
[-1,121] and zero off (-2,121.5). Their difference propagates from the
pulse support, radius ≤ 18+(121.5-100)+μ ≤ 40.5 < 41, and vanishes before
100. The common time cutoff preserves this difference-support bound globally.
Translation is a smooth diffeomorphism with unit Jacobian, the identity
near t=0. Pulling back Minkowski space gives the shift with f identically
one. This yields translatedSmooth, translatedData and translatedWave.

Analytical input Comparison (not proved here): each cutoff metric has Cauchy
time t by complete Euclidean slices and bounded causal speeds. For arbitrary
smooth z,w set b=z-w, N=∂t+β∂₁, v=N b and z_i=∂ᵢ b. With F=□_j b, the
unit-volume wave identity and its first-order reduction read
  N v − Σᵢ ∂ᵢ z_i = −(∂₁β)v − F,
  N z_i − ∂ᵢ v = −(∂ᵢβ) z_1,       N b = v.
The system is symmetric hyperbolic: its principal symbol has eigenvalues
ξ(N), ξ(N)±|ξ_sp|, positive for timelike covectors oriented as dt.
Equality of smooth initial data gives zero data for the entire system.

If b(p)≠0 choose p' slightly earlier on the same vertical line with
positive time and b(p')≠0. This line is timelike since |β|<1. Suppose F
vanishes at every positive-time point chronologically before p. Then F
vanishes on J⁻(p') at positive times by push-up. Apply Bär, Theorem 5.3
(https://arxiv.org/pdf/1310.0738, §5.2), directly on this backward cone
from 0 to each time t₁ strictly between 0 and t(p'). The estimate applies
to arbitrary smooth sections, without compact spatial support. Its initial
term and its spacetime source integral both vanish. Values of F on t=0
alone have zero integration measure; a nonzero value there in the strict
past of p would in any event persist to positive times by continuity.
No inference from a closed support merely touching t=0 from below is used.
Thus the section vanishes in each slice interior, giving b(p')=0 by
continuity along the vertical line, a contradiction. Hence some q at
strictly positive time before p has actual nonzero source. Integrate the
longitudinal shift along a causal arc from q to p to obtain J; monotonicity
of I and 0≤f≤1 give the two bounds on J. Integrating the residual spatial
velocity of norm at most one gives the projected cone inequality. This
argument specifies neither a receiver nor a packet.

For the actual pair, a forcing point must lie where the two metrics can
differ: they agree on open sets before 100, after 101 and inside radius 17.
Outside the forward reach of the data the translated field vanishes on a
neighborhood by the flat Kirchhoff formula. Both facts are consequences to
be proved, not supplied aperture or support hypotheses. At t=0 use the
displacement data, not division by zero in the radial representation.

Physical positive definiteness needs stricter choices, not these illustrative
numbers: fix the smooth templates first, then take a small, h=a^32, μ=a^431,
ρ=μ/10000 and ε sufficiently small after the profile derivative bounds.
The same support controls persist. This is an auxiliary all-space slab
theorem. Apply the physical program only on the strict interior diamond
−1<t<121, |x|+2|t|<600 within the initial plateaus. Outside it the local
formulas are not a proposed asymptotically flat solution. No global
material chart is required. -/

/-- Conditional 3+1 mission. The first conjunct computes the unshifted Ricci
tensor directly. The single inverse-design law encodes both Ricci branches,
the unsigned selector and probe profiles, and the fixed loading magnitudes
before the two signs are chosen. It does not solve for general Cauchy data.
Neither a signed wave equation, a switched seed equation, Einstein's equation
nor a signed reading is supplied as a hypothesis.
External: existence and stated properties of the unsigned linear solutions,
the uniform pullback equation, the all-point comparison principle, validity
of inverse/density formulas, the coordinate action interpretation, target
positivity, Bianchi for the remaining material equations, Cauchy extension,
physical geodesic clock calibration and comparison of arbitrary altered
developments. The formal result does not certify a complete four-dimensional
history, global stability, or a physical detector. -/
theorem one (I f v Ω : ℝ → ℝ) (a μ ρ h ε : ℝ) (q U : Scalar) (u : Bool → Scalar)
    (L : Inputs I f v Ω a μ ρ q U u) (hh : 0 < h) (hε : 0 < ε) :
    (∀ p : Point, slab p → curvature I f Ω 0 p = base a Ω p) ∧
    (∀ s σ : Bool, Loaded I f Ω (drift μ s) h (law I f Ω a μ h ε q u)
      (selector q s) (probe u ε s σ)) ∧
    (∀ s σ : Bool, ∀ p : Point, p 0 = 0 →
      selector q s p = 0 ∧ probe u ε s σ p = 0 ∧
      coordD 0 (selector q s) p = sgn s * coordD 0 q p ∧
      coordD 0 (probe u ε s σ) p = (sgn σ * ε) * v (distA p) ∧
      ((|p 2| < 10 ∨ 190 < rad p) → coordD 0 (selector q s) p = 0) ∧
      (ρ ≤ distA p → coordD 0 (probe u ε s σ) p = 0) ∧
      jordan I f (drift μ s) p = minkShift 0) ∧
    (∃ p : Point, p 0 = 0 ∧ 0 < h * coordD 0 (selector q true) p ^ 2 ∧
      coordD 0 (selector q true) p ≠ coordD 0 (selector q false) p) ∧
    (∀ s : Bool, coordD 0 (probe u ε s false) (mark (-100) 0) < 0 ∧
      0 < coordD 0 (probe u ε s true) (mark (-100) 0)) ∧
    (∀ s : Bool, ∀ t : ℝ, jordan I f (drift μ s) (mark (-100) t) = minkShift 0 ∧
      jordan I f (drift μ s) (mark 20 t) = minkShift 0) ∧
    IsLeast (arrivals I f μ 0) (120 - μ) ∧
    IsLeast (arrivals I f 0 0) 120 ∧
    120 - μ < 120 - μ / 2 ∧ 120 - μ / 2 < 120 - ρ ∧
    (∀ t : ℝ, t ≤ 120 - μ / 2 → t ∉ arrivals I f 0 ρ) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ w ∈ Set.Icc (100 : ℝ) 101, x w ^ 2 + y w ^ 2 < 17^2) ∧
    (∀ s σ : Bool, ∀ t ∈ Set.Ioc (0 : ℝ) 120,
      probe u ε s σ (mark 20 t) = sample v (sgn σ * ε) (120 - drift μ s * I t) t) ∧
    0 < probe u ε true true (mark 20 (120 - μ)) ∧
    probe u ε true false (mark 20 (120 - μ)) < 0 ∧
    (∀ σ : Bool, ∀ t : ℝ, 0 ≤ t → t ≤ 120 - μ / 2 →
      probe u ε false σ (mark 20 t) = 0) := by
  refine ⟨fun p hp => base_actual L.positive L.affine p hp, ?_⟩
  obtain ⟨hμ, hmax, hρ, hsmall⟩ := L.size
  obtain ⟨hon, hoff, hgap, hmargin, hno, hbound, hap, hp, hn, hz⟩ :=
    co_channel I f v μ ρ ε L.pulse hμ hmax hρ hsmall hε L.packet.continuous
      L.nonneg L.center L.support
  have initialProbe (s σ : Bool) (p : Point) (h0 : p 0 = 0) :
      coordD 0 (probe u ε s σ) p = (sgn σ * ε) * v (distA p) := by
    unfold probe
    rw [ld_scale, (L.data s p h0).2]
  have reading : ∀ s σ : Bool, ∀ t ∈ Set.Ioc (0 : ℝ) 120,
      probe u ε s σ (mark 20 t) = sample v (sgn σ * ε) (120 - drift μ s * I t) t := by
    intro s σ t ht
    obtain ⟨hr, hrpos⟩ := co_radius L.pulse hμ hmax s t
    have hd : 0 < distA (mark (20 - drift μ s * I t) t) := hr.symm ▸ hrpos
    have hU := L.kirchhoff (mark (20 - drift μ s * I t) t) ht hd
    rw [hr] at hU
    unfold probe
    rw [transfer L s t ht]
    change (sgn σ * ε) * U (mark (20 - drift μ s * I t) t) = _
    rw [hU]
    change (sgn σ * ε) * sample v 1 (120 - drift μ s * I t) t = _
    unfold sample
    ring
  have first (σ : Bool) :
      probe u ε true σ (mark 20 (120 - μ)) = sample v (sgn σ * ε) (120 - μ) (120 - μ) := by
    rw [reading true σ _ ⟨by linarith, by linarith⟩, L.pulse.late _ (by linarith)]
    simp [drift]
  refine ⟨loaded_all L h ε, ?_, ?_, ?_, ?_, hon, hoff, hgap, hmargin, hno, hbound, hap,
    reading, ?_, ?_, ?_⟩
  · intro s σ p h0
    refine ⟨?_, ?_, ld_scale _ _ _ _, initialProbe s σ p h0, ?_, ?_,
      co_initial L.pulse _ p h0⟩
    · simp [selector, L.qzero p h0]
    · simp [probe, (L.data s p h0).1]
    · intro hseed
      unfold selector
      rw [ld_scale, L.seed p h0 hseed, mul_zero]
    · intro hs
      rw [initialProbe s σ p h0, L.support _ (hs.trans (le_abs_self _)), mul_zero]
  · obtain ⟨p, h0, hact⟩ := L.active
    refine ⟨p, h0, ?_, ?_⟩
    · unfold selector
      rw [ld_scale]
      simpa [sgn] using mul_pos hh (sq_pos_of_ne_zero hact)
    · unfold selector
      rw [ld_scale, ld_scale]
      simp only [sgn, ite_true, Bool.false_eq_true, ite_false, one_mul, neg_mul]
      exact fun hx => hact (by linarith)
  · intro s
    rw [initialProbe s false _ rfl, initialProbe s true _ rfl]
    have hA : distA (mark (-100) 0) = 0 := by norm_num [distA, mark]
    rw [hA]
    simpa [sgn] using And.intro (mul_neg_of_neg_of_pos (neg_lt_zero.mpr hε) L.center)
      (mul_pos hε L.center)
  · intro s t
    exact ⟨co_station L.pulse _ _ _ (by norm_num), co_station L.pulse _ _ _ (by norm_num)⟩
  · rw [first]
    simpa [sgn] using hp
  · rw [first]
    simpa [sgn] using hn
  · intro σ t ht htime
    rcases ht.eq_or_lt with he | hlt
    · subst t
      simp [probe, (L.data false (mark 20 0) rfl).1]
    · rw [reading false σ t ⟨hlt, by linarith⟩]
      simpa [drift] using hz (sgn σ * ε) t ht htime


end
end Mission
