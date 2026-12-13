import Mathlib

noncomputable section
open Set Filter Topology
open scoped ContDiff
namespace InverseWall

abbrev I := Fin 4
abbrev E := I → ℝ
abbrev Form := I → I → ℝ

def e (i : I) : E := Pi.single i 1
def d (i : I) (f : E → ℝ) (p : E) := fderiv ℝ f p (e i)
def jet : List I → (E → ℝ) → E → ℝ
  | [], f => f
  | i :: w, f => d i (jet w f)

def dot (v w : E) := ∑ i, v i * w i
def pair (M : Form) (v w : E) := ∑ i, ∑ j, M i j * v i * w j
def unitForm : Form := fun i j => e i j

def radiusSq (p : E) := p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2
def weight (μ : ℝ) (p : E) := Real.exp (-μ * Real.sqrt (1 + radiusSq p))
def slab (T : ℝ) : Set E := {p | |p 0| < T}

structure Wall (T μ : ℝ) (b : E → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ b
  off : ∀ p, p 0 ≤ 0 → b p = 0
  decay : ∀ w : List I, ∃ C : ℝ, ∀ p ∈ slab (T+1), |jet w b p| ≤ C * weight μ p

-- Coordinate metric u⁻² (−dt² + (dx¹−b dt)² + (dx²)² + (dx³)²) and inverse.
def g (u b : E → ℝ) (i j : I) (p : E) :=
  (-e i 0 * e j 0 + (e i 1 - b p * e i 0) * (e j 1 - b p * e j 0) +
    e i 2 * e j 2 + e i 3 * e j 3) / u p ^ 2

def gi (u b : E → ℝ) (i j : I) (p : E) :=
  u p ^ 2 * (-(e i 0 + b p * e i 1) * (e j 0 + b p * e j 1) +
    e i 1 * e j 1 + e i 2 * e j 2 + e i 3 * e j 3)

def gamma (u b : E → ℝ) (k i j : I) (p : E) :=
  (∑ l, gi u b k l p * (d i (g u b j l) p + d j (g u b i l) p - d l (g u b i j) p)) / 2

def ric (u b : E → ℝ) (i j : I) (p : E) :=
  ∑ k, (d k (gamma u b k i j) p - d j (gamma u b k i k) p +
    ∑ l, (gamma u b k k l p * gamma u b l i j p - gamma u b k j l p * gamma u b l i k p))

def c (T : ℝ) := (2*T + 3)^2 + 2
def den (T : ℝ) (p : E) (i : I) :=
  c T + radiusSq p - (p 0 + (T+2))^2 + if i = 0 then 0 else 1 - 2*p i

def fields (T ε : ℝ) (p : E) : E := fun i => ε / den T p i

def decode (T ε : ℝ) (y : E) : E :=
  let x : E := fun i => (1 + ε / y 0 - ε / y i) / 2
  fun i => if i = 0 then Real.sqrt (c T + radiusSq x - ε / y 0) - (T+2) else x i

def B (y : E) := 1 - dot y y / 6
def U₀ (y : E) := (Real.sqrt (B y))⁻¹
def P₀ (T ε : ℝ) (y : E) := -2 * c T * (∑ i, y i ^ 4) / (ε^2 * B y ^ 2)
def H₀ (y : E) : Form := fun i j => unitForm i j / B y + y i * y j / (6 * B y ^ 2)

def boost (τ L : ℝ) (t : ℝ) := Real.exp (L * (t-τ)) * expNegInvGlue (t-τ)
def scale (T ε μ τ A L : ℝ) (p : E) :=
  U₀ (fields T ε p) + A * boost τ L (p 0) * weight μ p

structure Regular (T ε : ℝ) (U P : E → ℝ) (H : E → Form) : Prop where
  smoothU : ContDiff ℝ ∞ U
  smoothP : ContDiff ℝ ∞ P
  smoothH : ContDiff ℝ ∞ H
  exterior : ∃ R : ℝ, ∀ y : E, R ≤ ‖y‖ → U y = 1 ∧ P y = 0 ∧ H y = unitForm
  positive : ∀ y, 1 ≤ U y
  symmetric : ∀ y i j, H y i j = H y j i
  elliptic : ∃ m M : ℝ, 0 < m ∧ ∀ y v, m * dot v v ≤ pair (H y) v v ∧ pair (H y) v v ≤ M * dot v v
  vacuum : ∀ᶠ y in 𝓝[≠] (0 : E), P y < 0
  jets : ∀ w, jet w U 0 = jet w U₀ 0 ∧ jet w P 0 = jet w (P₀ T ε) 0 ∧
    ∀ i j, jet w (fun y => H y i j) 0 = jet w (fun y => H₀ y i j) 0

structure Realizes (T ε μ τ A L : ℝ) (b U P : E → ℝ) (H : E → Form) (p : E) : Prop where
  smooth : ContDiffAt ℝ ∞ (fields T ε) p
  inverse : decode T ε (fields T ε p) = p
  smoothInverse : ContDiffAt ℝ ∞ (decode T ε) (fields T ε p)
  rank : Function.Bijective (fderiv ℝ (fields T ε) p)
  coupling : U (fields T ε p) = scale T ε μ τ A L p
  kinetic : ∀ v : E, v ≠ 0 →
    0 < pair (H (fields T ε p)) (fderiv ℝ (fields T ε) p v) (fderiv ℝ (fields T ε) p v)
  einstein : ∀ i j, let Y := fields T ε; let u := U ∘ Y
    ric u b i j p = pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e j)) + P (Y p) * g u b i j p

-- COMMON START
abbrev Fn := E → ℝ
abbrev Ten := E → Form
abbrev J (T : ℝ) := slab (T+1)
abbrev core (T : ℝ) := slab (T+1/2)
def Smooth (T : ℝ) (f : Fn) := ∀ p ∈ J T, ContDiffAt ℝ ∞ f p
def Bound (T : ℝ) (ρ f : Fn) := ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ J T, |f p| ≤ C * ρ p
abbrev Uniform (T : ℝ) (f : Fn) := Bound T (fun _ => 1) f
abbrev Sharp (T μ : ℝ) (f : Fn) := Bound T (weight μ) f
def Growth (T : ℝ) (ρ f : Fn) := Smooth T f ∧ ∀ w : List I,
  ∃ (n : ℕ) (C : ℝ), 0 ≤ C ∧ ∀ p ∈ J T, |jet w f p| ≤ C * (1 + radiusSq p)^n * |ρ p|
abbrev Poly (T : ℝ) (f : Fn) := Growth T (fun _ => 1) f
abbrev Rapid (T μ : ℝ) (f : Fn) := Growth T (weight μ) f

def radicand (T ε : ℝ) (y : E) :=
  c T + radiusSq (fun i => (1 + ε / y 0 - ε / y i) / 2) - ε / y 0
def chart (T ε : ℝ) : Set E := {y | (∀ i, 0 < y i) ∧ radicand T ε y ∈ Ioo 1 ((2*T+3)^2)}
def K (T ε : ℝ) (p : E) := fderiv ℝ (decode T ε) (fields T ε p)
def pull (M : Form) (D : E →L[ℝ] E) : Form := fun i j => pair M (D (e i)) (D (e j))
def seedU (T ε : ℝ) : Fn := U₀ ∘ fields T ε
def seedL (T ε : ℝ) (p : E) := (2/3) * seedU T ε p ^ 3 * ε^2 * ∑ i, (den T p i)⁻¹ ^ 3
def seedS (T ε : ℝ) (p : E) : Form :=
  pull (H₀ (fields T ε p)) (fderiv ℝ (fields T ε) p)

def met (b : Fn) (p : E) : Form := fun i j => g 1 b i j p
def curv (b : Fn) (p : E) : Form := fun i j => ric 1 b i j p
def hess (b u : Fn) (p : E) : Form := fun i j =>
  d i (d j u) p - ∑ k, gamma 1 b k i j p * d k u p
def box (b u : Fn) (p : E) := ∑ i, ∑ j, gi 1 b i j p * hess b u p i j
def gradSq (b u : Fn) (p : E) := ∑ i, ∑ j, gi 1 b i j p * d i u p * d j u p
def kineticForm (b u ℓ : Fn) (p : E) : Form := fun i j =>
  curv b p i j + (2 * hess b u p i j + ℓ p * met b p i j) / u p
def potential (b u ℓ : Fn) (p : E) := u p * box b u p - 3 * gradSq b u p - u p * ℓ p

def auxL (T ε μ τ A L : ℝ) (p : E) :=
  seedL T ε p + A * deriv (deriv (boost τ L)) (p 0) * weight μ p
def Sym (M : Form) := ∀ i j, M i j = M j i
def Strict (M : Form) := ∀ v : E, v ≠ 0 → 0 < pair M v v
-- COMMON END
structure ChartFacts (T ε : ℝ) : Prop where
  opened : IsOpen (chart T ε)
  source : ∀ p ∈ J T, fields T ε p ∈ chart T ε
  target : ∀ y ∈ chart T ε, decode T ε y ∈ J T
  left : ∀ p ∈ J T, decode T ε (fields T ε p) = p
  right : ∀ y ∈ chart T ε, fields T ε (decode T ε y) = y
  smooth : ∀ p ∈ J T, ContDiffAt ℝ ∞ (fields T ε) p
  inverseSmooth : ∀ y ∈ chart T ε, ContDiffAt ℝ ∞ (decode T ε) y
  inv : ∀ p ∈ J T, ∀ v, K T ε p (fderiv ℝ (fields T ε) p v) = v
  rev : ∀ p ∈ J T, ∀ v, fderiv ℝ (fields T ε) p (K T ε p v) = v
  denom : ∀ p ∈ J T, ∀ i, 2 < den T p i
  ratio : ∀ y ∈ chart T ε, ∀ i j, y i ≤ 3 * y j
  small : ∀ y ∈ chart T ε, dot y y < 1
  localB : ∀ p ∈ J T, 5/6 < B (fields T ε p)
  lower : ∀ p ∈ J T, 1 ≤ seedU T ε p

structure WallBounds (T μ : ℝ) (b : Fn) : Prop where
  shift : Sharp T μ b
  metric : ∀ i j, Sharp T μ (fun p => met b p i j - met 0 p i j)
  inverse : ∀ i j, Sharp T μ (fun p => gi 1 b i j p - gi 1 0 i j p)
  conn : ∀ k i j, Sharp T μ (gamma 1 b k i j)
  ricci : ∀ i j, Sharp T μ (ric 1 b i j)
  off : ∀ p : E, p 0 < 0 → ∀ i j, met b p i j = met 0 p i j ∧
    ric 1 b i j p = 0 ∧ ∀ k, gamma 1 b k i j p = 0

structure WallRapid (T μ : ℝ) (b : Fn) : Prop where
  shift : Rapid T μ b
  metric : ∀ i j, Rapid T μ (fun p => met b p i j - met 0 p i j)
  inverse : ∀ i j, Rapid T μ (fun p => gi 1 b i j p - gi 1 0 i j p)
  conn : ∀ k i j, Rapid T μ (gamma 1 b k i j)
  ricci : ∀ i j, Rapid T μ (ric 1 b i j)

-- PULL: finite-dimensional coordinate algebra.
theorem pull_pair (M : Form) (D : E →L[ℝ] E) (v w : E) :
    pair (pull M D) v w = pair M (D v) (D w) := by
  have hv (u : E) : D u = ∑ i, u i • D (e i) := by
    rw [← show D (∑ i, u i • e i) = ∑ i, u i • D (e i) by simp]
    congr 1
    funext i
    simp [e, Pi.single_apply]
  have swap (f : I → I → I → I → ℝ) :
      ∑ i, ∑ j, ∑ k, ∑ l, f i j k l = ∑ k, ∑ l, ∑ i, ∑ j, f i j k l := by
    simpa only [Fintype.sum_prod_type] using
      (Finset.sum_comm (s := Finset.univ) (t := Finset.univ)
        (f := fun (ij kl : I × I) => f ij.1 ij.2 kl.1 kl.2))
  rw [hv v, hv w]
  simp only [pair, pull, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.mul_sum]
  rw [swap]
  iterate 2 apply Finset.sum_congr rfl; intro _ _
  rw [Finset.sum_comm]
  iterate 2 apply Finset.sum_congr rfl; intro _ _
  ring

-- SEED-ALGEBRA: integration owner.
theorem seed_pair (y v w : E) :
    pair (H₀ y) v w = dot v w / B y + dot y v * dot y w / (6 * B y ^ 2) := by
  simp [pair, H₀, unitForm, e, dot, Fin.sum_univ_four, Pi.single_apply]
  ring

theorem seed_strict {T ε : ℝ} (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) :
    Strict (seedS T ε p) := by
  intro v hv
  let D := fderiv ℝ (fields T ε) p
  have hv' : D v ≠ 0 := fun h => hv (by
    rw [← hc.inv p hp v]
    change K T ε p (D v) = 0
    rw [h, map_zero])
  have hd : 0 < dot (D v) (D v) := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hv'
    exact Finset.sum_pos' (fun i _ => mul_self_nonneg (D v i))
      ⟨i, Finset.mem_univ _, mul_self_pos.mpr hi⟩
  have hB : 0 < B (fields T ε p) := lt_trans (by norm_num) (hc.localB p hp)
  change 0 < pair (pull (H₀ (fields T ε p)) D) v v
  rw [pull_pair, seed_pair]
  exact add_pos_of_pos_of_nonneg (div_pos hd hB)
    (div_nonneg (mul_self_nonneg _) (by positivity))

structure SeedId (T ε : ℝ) : Prop where
  spatial : ∀ p ∈ J T, ∀ i j, 2 * hess 0 (seedU T ε) p i j + seedL T ε p * met 0 p i j =
    seedU T ε p * seedS T ε p i j
  scalar : ∀ p ∈ J T, potential 0 (seedU T ε) (seedL T ε) p = P₀ T ε (fields T ε p)
  strict : ∀ p ∈ J T, Strict (seedS T ε p)

structure SeedBounds (T ε : ℝ) : Prop where
  u : Uniform T (seedU T ε)
  du : ∀ i, Uniform T (d i (seedU T ε))
  ell : Uniform T (seedL T ε)

structure ChartGrowth (T ε : ℝ) : Prop where
  u : Poly T (seedU T ε)
  ell : Poly T (seedL T ε)
  field : ∀ a, Poly T (fun p => fields T ε p a)
  jac : ∀ a i, Poly T (fun p => K T ε p (e i) a)

-- BOOST COMMON START
def Nform (b : Fn) (p : E) : Form := fun i j => 2 * e i 0 * e j 0 + met b p i j
def err (T ε : ℝ) (b : Fn) (p : E) : Form := fun i j =>
  seedU T ε p * curv b p i j +
  2 * (hess b (seedU T ε) p i j - hess 0 (seedU T ε) p i j) +
  seedL T ε p * (met b p i j - met 0 p i j)
def rem0 (μ : ℝ) (b : Fn) (p : E) : Form := fun i j =>
  weight μ p * curv b p i j + 2 * hess b (weight μ) p i j
def rem1 (μ : ℝ) (b : Fn) (p : E) : Form := fun i j =>
  2 * (-weight μ p * gamma 1 b 0 i j p + e i 0 * d j (weight μ) p + d i (weight μ) p * e j 0)
def QBound (T μ C : ℝ) (F : Ten) :=
  ∀ p ∈ J T, ∀ v, |pair (F p) v v| ≤ C * weight μ p * dot v v
-- BOOST COMMON END
structure Fits (T ε μ τ A L : ℝ) (b : Fn) : Prop where
  amplitude : 0 < A
  rate : 2 ≤ L
  lower : ∀ p ∈ J T, 1 ≤ scale T ε μ τ A L p
  strict : ∀ p ∈ J T, Strict (kineticForm b (scale T ε μ τ A L) (auxL T ε μ τ A L) p)

-- TARGET COMMON START
def timeCut (T t : ℝ) :=
  Real.smoothTransition (4 * (T + 3/4 + t)) * Real.smoothTransition (4 * (T + 3/4 - t))
def targetCut (y : E) := Real.smoothTransition (2 - dot y y)
def transport (T ε : ℝ) (f : Fn) : Fn :=
  (chart T ε).indicator (fun y => timeCut T (decode T ε y 0) * f (decode T ε y))
def extend (T ε a : ℝ) (s f : Fn) (y : E) :=
  a + targetCut y * (s y - a) + transport T ε f y

def diffU (T ε : ℝ) (u : Fn) (p : E) := u p - seedU T ε p
def diffP (T ε : ℝ) (V : Fn) (p : E) := V p - P₀ T ε (fields T ε p)
def diffH (T ε : ℝ) (M : Ten) (i j : I) (p : E) :=
  pull (M p) (K T ε p) i j - H₀ (fields T ε p) i j
def modelU (T ε : ℝ) (u : Fn) := extend T ε 1 U₀ (diffU T ε u)
def modelP (T ε : ℝ) (V : Fn) := extend T ε 0 (P₀ T ε) (diffP T ε V)
def modelH (T ε : ℝ) (M : Ten) (y : E) : Form := fun i j =>
  extend T ε (unitForm i j) (fun z => H₀ z i j) (diffH T ε M i j) y

structure Fast (T ε μ : ℝ) (u V : Fn) (M : Ten) : Prop where
  smooth : Smooth T u
  uDelta : Rapid T μ (diffU T ε u)
  pDelta : Rapid T μ (diffP T ε V)
  hDelta : ∀ i j, Rapid T μ (diffH T ε M i j)
-- TARGET COMMON END
structure AnalyticPart (T ε : ℝ) (U P : Fn) (H : Ten) : Prop where
  smoothU : ContDiff ℝ ∞ U
  smoothP : ContDiff ℝ ∞ P
  smoothH : ContDiff ℝ ∞ H
  exterior : ∃ R : ℝ, ∀ y : E, R ≤ ‖y‖ → U y = 1 ∧ P y = 0 ∧ H y = unitForm
  vacuum : ∀ᶠ y in 𝓝[≠] (0 : E), P y < 0
  jets : ∀ w, jet w U 0 = jet w U₀ 0 ∧ jet w P 0 = jet w (P₀ T ε) 0 ∧
    ∀ i j, jet w (fun y => H y i j) 0 = jet w (fun y => H₀ y i j) 0


section RemovableProof
open Set Filter Topology Asymptotics
open scoped ContDiff

-- The only possibly pinched end is zero. No derivative is assumed there.
theorem removable {Ω : Set E} (ho : IsOpen Ω) (hz : (0 : E) ∉ Ω) (f : E → ℝ)
    (hr : ∀ w y, y ∈ Ω → DifferentiableAt ℝ (jet w f) y)
    (hb : ∀ w, ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ Ω, |jet w f y| ≤ C * ‖y‖ ^ 2)
    (hface : ∀ y, y ∉ Ω → y ≠ 0 → ∀ᶠ x in 𝓝 y, Ω.indicator f x = 0) :
    ContDiff ℝ ∞ (Ω.indicator f) ∧ ∀ w, jet w (Ω.indicator f) = Ω.indicator (jet w f) := by
  have hloc : ∀ (w : List I) (y : E), y ∈ Ω →
      jet w (Ω.indicator f) =ᶠ[𝓝 y] jet w f := by
    intro w y hy
    induction w with
    | nil =>
      filter_upwards [ho.mem_nhds hy] with x hx using indicator_of_mem hx f
    | cons i w ih =>
      filter_upwards [eventually_eventually_nhds.mpr ih] with x hx
      exact congrArg (fun a : E →L[ℝ] ℝ => a (e i)) (EventuallyEq.fderiv_eq (𝕜 := ℝ) hx)
  have hout : ∀ (w : List I) (y : E), y ∉ Ω → y ≠ 0 →
      jet w (Ω.indicator f) =ᶠ[𝓝 y] (fun _ => (0 : ℝ)) := by
    intro w y hy hy0
    induction w with
    | nil => exact hface y hy hy0
    | cons i w ih =>
      filter_upwards [eventually_eventually_nhds.mpr ih] with x hx
      have he : fderiv ℝ (jet w (Ω.indicator f)) x = 0 :=
        ((hasFDerivAt_const (0 : ℝ) x).congr_of_eventuallyEq hx).fderiv
      simp [jet, d, he]
  have hzero : ∀ w, HasFDerivAt (Ω.indicator (jet w f)) (0 : E →L[ℝ] ℝ) 0 := by
      intro w
      rw [hasFDerivAt_iff_isLittleO_nhds_zero]
      simp only [indicator_of_notMem hz, zero_add, sub_zero, zero_apply]
      obtain ⟨C, hC, h⟩ := hb w
      have ho' : (fun y => Ω.indicator (jet w f) y) =O[𝓝 (0 : E)] fun y => ‖y‖ ^ 2 := by
        refine isBigO_iff.mpr ⟨C, Eventually.of_forall fun y => ?_⟩
        rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg ‖y‖)]
        by_cases hy : y ∈ Ω
        · rw [indicator_of_mem hy]; exact h y hy
        rw [indicator_of_notMem hy, abs_zero]; positivity
      exact ho'.trans_isLittleO ((isLittleO_norm_right).mp
        ((isLittleO_pow_id (𝕜 := ℝ) (by decide : 1 < (2 : ℕ))).comp_tendsto
          (show Tendsto (fun x : E => ‖x‖) (𝓝 0) (𝓝 0) by simpa using (continuous_norm.tendsto (0 : E)))))
  have hj : ∀ w, jet w (Ω.indicator f) = Ω.indicator (jet w f) := by
    intro w
    induction w with
    | nil => rfl
    | cons i w ih =>
      funext y
      by_cases hy : y ∈ Ω
      · rw [indicator_of_mem hy]
        exact (hloc (i :: w) y hy).eq_of_nhds
      rw [indicator_of_notMem hy]
      by_cases hy0 : y = 0
      · subst y
        simp [jet, d, ih, (hzero w).fderiv]
      exact (hout (i :: w) y hy hy0).eq_of_nhds
  have hd : ∀ w, Differentiable ℝ (jet w (Ω.indicator f)) := by
    intro w y
    by_cases hy : y ∈ Ω
    · exact (hr w y hy).congr_of_eventuallyEq (hloc w y hy)
    by_cases hy0 : y = 0
    · subst y; rw [hj w]; exact (hzero w).differentiableAt
    exact ((hasFDerivAt_const (0 : ℝ) y).congr_of_eventuallyEq (hout w y hy hy0)).differentiableAt
  refine ⟨?_, hj⟩
  suffices ∀ n : ℕ, ∀ w, ContDiff ℝ (n : ℕ∞ω) (jet w (Ω.indicator f)) from
    contDiff_infty.mpr fun n => this n []
  intro n
  induction n with
  | zero => intro w; simpa using (hd w).continuous
  | succ n ih =>
    intro w
    rw [Nat.cast_succ, contDiff_succ_iff_fderiv]
    refine ⟨hd w, by simp, ?_⟩
    let j : (E →L[ℝ] ℝ) ≃L[ℝ] E := ContinuousLinearEquiv.piRing I
    have hh : ContDiff ℝ (n : ℕ∞ω) (j ∘ fderiv ℝ (jet w (Ω.indicator f))) := by
      apply contDiff_pi.mpr
      intro i
      exact ih (i :: w)
    simpa [Function.comp_def] using j.symm.contDiff.comp hh


end RemovableProof

namespace ChartProof

variable {T ε : ℝ} {p y : E}

private theorem time_bounds (hp : p ∈ J T) :
    1 < p 0 + (T+2) ∧ p 0 + (T+2) < 2*T+3 := by
  obtain ⟨hl, hu⟩ := abs_lt.mp (show |p 0| < T+1 from hp)
  constructor <;> linarith

private theorem time_sq (hp : p ∈ J T) :
    (p 0 + (T+2)) ^ 2 ∈ Ioo (1 : ℝ) ((2*T+3)^2) := by
  obtain ⟨hl, hu⟩ := time_bounds hp
  constructor <;> nlinarith

private theorem den_gt (hp : p ∈ J T) (i : I) : 2 < den T p i := by
  have ht := (time_sq hp).2
  fin_cases i <;> norm_num [den, c, radiusSq] <;>
    linarith only [ht, sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3),
      sq_nonneg (p 1 - 1), sq_nonneg (p 2 - 1), sq_nonneg (p 3 - 1)]

private theorem den_pos (hp : p ∈ J T) (i : I) : 0 < den T p i :=
  lt_trans (by norm_num) (den_gt hp i)

private theorem den_ratio (hp : p ∈ J T) (i j : I) : den T p j ≤ 3 * den T p i := by
  have ht := (time_sq hp).2
  fin_cases i <;> fin_cases j <;> norm_num [den, c, radiusSq] <;>
    linarith only [ht, sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3),
      sq_nonneg (2*p 1 + 1), sq_nonneg (2*p 2 + 1), sq_nonneg (2*p 3 + 1),
      sq_nonneg (2*p 1 - 3), sq_nonneg (2*p 2 - 3), sq_nonneg (2*p 3 - 3)]

private def spatial (ε : ℝ) (y : E) : E := fun i => (1 + ε / y 0 - ε / y i) / 2

private theorem spatial_fields (hε : 0 < ε) (p : E) (i : I) (hi : i ≠ 0) :
    spatial ε (fields T ε p) i = p i := by
  simp only [spatial, fields, div_div_cancel₀ hε.ne', den, ite_true, ite_eq_right hi]
  ring

private theorem rad_fields (hε : 0 < ε) (p : E) :
    radicand T ε (fields T ε p) = (p 0 + (T+2))^2 := by
  change c T + radiusSq (spatial ε (fields T ε p)) - ε / (ε / den T p 0) = _
  rw [div_div_cancel₀ hε.ne']
  simp only [radiusSq, spatial_fields hε p 1 (by decide), spatial_fields hε p 2 (by decide),
    spatial_fields hε p 3 (by decide), den, ite_true]
  ring

private theorem source (hε : 0 < ε) (hp : p ∈ J T) : fields T ε p ∈ chart T ε := by
  refine ⟨fun i => div_pos hε (den_pos hp i), ?_⟩
  rw [rad_fields hε]
  exact time_sq hp

private theorem left (hε : 0 < ε) (hp : p ∈ J T) : decode T ε (fields T ε p) = p := by
  funext i
  by_cases hi : i = 0
  · subst i
    change (if (0 : I) = 0 then Real.sqrt (radicand T ε (fields T ε p)) - (T+2)
      else spatial ε (fields T ε p) 0) = _
    rw [ite_eq_left rfl, rad_fields hε, Real.sqrt_sq (by linarith [(time_bounds hp).1])]
    ring
  · simpa only [decode, spatial, ite_eq_right hi] using spatial_fields (T := T) hε p i hi

private theorem decode_time (T ε : ℝ) (y : E) :
    decode T ε y 0 = Real.sqrt (radicand T ε y) - (T+2) := by
  simp only [decode, ite_eq_left rfl, radicand]

private theorem target (hT : 0 < T) (hy : y ∈ chart T ε) : decode T ε y ∈ J T := by
  obtain ⟨hl, hu⟩ := hy.2
  have hlo : 1 < Real.sqrt (radicand T ε y) := (Real.lt_sqrt (by norm_num)).2 (by simpa using hl)
  have hup := (Real.sqrt_lt (by linarith : 0 ≤ radicand T ε y) (by linarith : 0 ≤ 2*T+3)).2 hu
  change |decode T ε y 0| < T+1
  rw [decode_time, abs_lt]
  constructor <;> linarith

private theorem right (hε : 0 < ε) (hy : y ∈ chart T ε) : fields T ε (decode T ε y) = y := by
  have hq : 0 ≤ radicand T ε y := le_trans zero_le_one hy.2.1.le
  have hr : radiusSq (decode T ε y) = radiusSq (spatial ε y) := by
    norm_num [radiusSq, decode, spatial]
  funext i
  have hd : den T (decode T ε y) i = ε / y i := by
    rw [den, hr, decode_time, sub_add_cancel, Real.sq_sqrt hq]
    change c T + radiusSq (spatial ε y) - (c T + radiusSq (spatial ε y) - ε / y 0) + _ = _
    by_cases hi : i = 0
    · subst i; rw [ite_eq_left rfl]; ring
    · simp only [decode, ite_eq_right hi]; ring
  rw [fields, hd, div_div_cancel₀ hε.ne']

private theorem field_smooth (ε : ℝ) (hp : p ∈ J T) : ContDiffAt ℝ ∞ (fields T ε) p := by
  apply contDiffAt_pi.mpr
  intro i
  change ContDiffAt ℝ ∞ (fun q => ε / den T q i) p
  refine contDiffAt_const.div ?_ (den_pos hp i).ne'
  by_cases hi : i = 0 <;> simp [den, radiusSq, hi] <;> fun_prop

private theorem rad_smooth (hy : y ∈ chart T ε) : ContDiffAt ℝ ∞ (radicand T ε) y := by
  have hy' (i : I) : y i ≠ 0 := (hy.1 i).ne'
  unfold radicand radiusSq
  fun_prop (disch := exact hy' _)

private theorem chart_open (T ε : ℝ) : IsOpen (chart T ε) := by
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  have hpos : ∀ᶠ z in 𝓝 y, ∀ i, 0 < z i := by
    apply eventually_all.mpr
    intro i
    exact (continuous_apply i).continuousAt.preimage_mem_nhds (isOpen_Ioi.mem_nhds (hy.1 i))
  exact hpos.and ((rad_smooth hy).continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hy.2))

private theorem dec_smooth (hy : y ∈ chart T ε) : ContDiffAt ℝ ∞ (decode T ε) y := by
  apply contDiffAt_pi.mpr
  intro i
  by_cases hi : i = 0
  · subst i
    simp only [decode_time]
    exact ((rad_smooth hy).sqrt (lt_trans zero_lt_one hy.2.1).ne').sub contDiffAt_const
  · have hy' (j : I) : y j ≠ 0 := (hy.1 j).ne'
    simp only [decode, ite_eq_right hi]
    fun_prop (disch := exact hy' _)

private theorem dinv {f g : E → E} (hf : ContDiffAt ℝ ∞ f p) (hg : ContDiffAt ℝ ∞ g (f p))
    (he : g ∘ f =ᶠ[𝓝 p] id) (v : E) : fderiv ℝ g (f p) (fderiv ℝ f p v) = v := by
  have h := he.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp p (hg.differentiableAt (by simp)) (hf.differentiableAt (by simp)),
    fderiv_id] at h
  exact DFunLike.congr_fun h v

private theorem norm_small (hε : ε ∈ Ioc (0 : ℝ) 1) (hp : p ∈ J T) :
    dot (fields T ε p) (fields T ε p) < 1 := by
  have hb (i : I) : fields T ε p i * fields T ε p i < 1 / 4 := by
    have ha : 0 < fields T ε p i := (source hε.1 hp).1 i
    have hc : fields T ε p i < 1 / 2 := by
      apply (div_lt_iff₀ (den_pos hp i)).2
      linarith [den_gt hp i, hε.2]
    nlinarith
  rw [dot, Fin.sum_univ_four]
  linarith [hb 0, hb 1, hb 2, hb 3]

end ChartProof

open ChartProof in
theorem chart_facts {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) :
    ChartFacts T ε := by
  have hB (p : E) (hp : p ∈ J T) : 5 / 6 < B (fields T ε p) := by
    unfold B
    linarith [norm_small hε hp]
  refine ⟨chart_open T ε, fun _ => source hε.1, fun _ => target hT, fun _ => left hε.1,
    fun _ => right hε.1, fun _ => field_smooth ε, fun _ => dec_smooth, ?_, ?_,
    fun _ => den_gt, ?_, ?_, hB, ?_⟩
  · intro p hp
    apply dinv (field_smooth ε hp) (dec_smooth (source hε.1 hp))
    have ho : IsOpen (J T) := isOpen_lt (continuous_apply (0 : I)).abs continuous_const
    filter_upwards [ho.mem_nhds hp] with q hq using left hε.1 hq
  · intro p hp v
    have hy := source hε.1 hp
    have he : fields T ε ∘ decode T ε =ᶠ[𝓝 (fields T ε p)] id := by
      filter_upwards [(chart_open T ε).mem_nhds hy] with z hz using right hε.1 hz
    have hv := dinv (dec_smooth hy) (field_smooth ε (target hT hy)) he v
    rw [left hε.1 hp] at hv
    exact hv
  · intro y hy i j
    have hp := target hT hy
    rw [← right hε.1 hy, fields, fields, ← mul_div_assoc]
    apply (div_le_div_iff₀ (den_pos hp i) (den_pos hp j)).2
    calc
      _ ≤ ε * (3 * den T (decode T ε y) i) := mul_le_mul_of_nonneg_left (den_ratio hp i j) hε.1.le
      _ = _ := by ring
  · intro y hy
    rw [← right hε.1 hy]
    exact norm_small hε (target hT hy)
  · intro p hp
    have hb : 0 < B (fields T ε p) := lt_trans (by norm_num) (hB p hp)
    apply (one_le_inv₀ (Real.sqrt_pos.mpr hb)).2
    apply Real.sqrt_le_one.mpr
    have hs : 0 ≤ dot (fields T ε p) (fields T ε p) := Finset.sum_nonneg fun i _ => mul_self_nonneg _
    unfold B
    linarith



section GrowthLemmas
variable {T μ : ℝ} {ρ f h : Fn}

namespace GrowthBase
private theorem smooth_d (hf : Smooth T f) (i : I) : Smooth T (d i f) :=
  fun p hp => ((hf p hp).fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

private theorem smooth_jet (hf : Smooth T f) (w : List I) : Smooth T (jet w f) := by
  induction w with
  | nil => exact hf
  | cons i w ih => exact smooth_d ih i

private theorem append_one (w : List I) (i : I) : jet (w ++ [i]) f = jet w (d i f) := by
  induction w with
  | nil => rfl
  | cons j w ih => simp only [List.cons_append, jet, ih]

private theorem near (he : ∀ q ∈ J T, f q = h q) {p : E} (hp : p ∈ J T) :
    f =ᶠ[𝓝 p] h := by
  have hJ : IsOpen (J T) := isOpen_lt (continuous_apply (0 : I)).abs continuous_const
  exact (hJ.eventually_mem hp).mono he

private theorem time_jet {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (w : List I) :
    ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ jet w (fun p => a (p 0)) = fun p => b (p 0) := by
  induction w with
  | nil => exact ⟨a, ha, rfl⟩
  | cons i w ih =>
    obtain ⟨b, hb, he⟩ := ih
    obtain ⟨hd, hs⟩ := contDiff_infty_iff_deriv.mp hb
    refine ⟨fun t => deriv b t * e i 0, hs.mul contDiff_const, ?_⟩
    rw [jet, he]
    funext p
    change fderiv ℝ (b ∘ fun q : E => q 0) p (e i) = _
    rw [((hd (p 0)).hasDerivAt.comp_hasFDerivAt p (hasFDerivAt_apply 0 p)).fderiv]
    rfl
end GrowthBase
open GrowthBase

theorem poly_time (T : ℝ) {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) : Poly T (fun p => a (p 0)) := by
  refine ⟨fun _ _ => (ha.comp (contDiff_apply ℝ (fun _ : I => ℝ) 0)).contDiffAt, fun w => ?_⟩
  obtain ⟨b, hb, he⟩ := time_jet ha w
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := -(T+1)) (b := T+1)).exists_bound_of_continuousOn
    hb.continuous.continuousOn
  refine ⟨0, max C 0, le_max_right _ _, fun p hp => ?_⟩
  have ht : |p 0| < T+1 := hp
  simpa [he, Real.norm_eq_abs] using (hC (p 0) (abs_le.mp ht.le)).trans (le_max_left C 0)

theorem poly_const (T a : ℝ) : Poly T (fun _ => a) :=
  poly_time T (a := fun _ => a) contDiff_const

theorem poly_coord (T : ℝ) (i : I) : Poly T (fun p => p i) := by
  by_cases hi : i = 0
  · subst i
    exact poly_time T (a := id) contDiff_id
  refine ⟨fun _ _ => (contDiff_apply ℝ (fun _ : I => ℝ) i).contDiffAt, fun w => ?_⟩
  induction w using List.reverseRecOn with
  | nil =>
    refine ⟨1, 1, zero_le_one, fun p _ => ?_⟩
    simp only [jet, pow_one, one_mul, abs_one, mul_one]
    have h : |p i| ≤ 1 + p i ^ 2 := by nlinarith [sq_abs (p i), sq_nonneg (|p i| - 1)]
    apply h.trans
    unfold radiusSq
    have hi' : i = 1 ∨ i = 2 ∨ i = 3 := by fin_cases i <;> first | contradiction | decide
    rcases hi' with rfl | rfl | rfl <;>
      linarith [sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3)]
  | append_singleton w j _ =>
    have he : d j (fun p => p i) = fun _ => e j i := by
      funext p
      unfold d
      rw [(hasFDerivAt_apply i p).fderiv]
      rfl
    rw [append_one, he]
    exact (poly_const T (e j i)).2 w

theorem Growth.zero (T : ℝ) (ρ : Fn) : Growth T ρ (fun _ => 0) := by
  refine ⟨fun _ _ => contDiffAt_const, fun w => ?_⟩
  have he : jet w (fun _ => 0) = fun _ => 0 := by
    induction w with
    | nil => rfl
    | cons i w ih => funext p; simp [jet, ih, d, fderiv_fun_const]
  exact ⟨0, 0, le_rfl, fun p _ => by simp [he]⟩

theorem Growth.congr (hf : Growth T ρ f) (he : ∀ p ∈ J T, f p = h p) : Growth T ρ h := by
  refine ⟨fun p hp => (hf.1 p hp).congr_of_eventuallyEq (near he hp).symm, fun w => ?_⟩
  obtain ⟨n, C, hC, hB⟩ := hf.2 w
  refine ⟨n, C, hC, fun p hp => ?_⟩
  have hj : jet w f =ᶠ[𝓝 p] jet w h := by
    clear hB
    induction w with
    | nil => exact near he hp
    | cons i w ih =>
      filter_upwards [ih.fderiv (𝕜 := ℝ)] with q hq
      simp only [jet, d, hq]
  rw [← hj.eq_of_nhds]
  exact hB p hp

theorem Growth.add (hf : Growth T ρ f) (hh : Growth T ρ h) : Growth T ρ (fun p => f p + h p) := by
  refine ⟨fun p hp => (hf.1 p hp).add (hh.1 p hp), fun w => ?_⟩
  have he : ∀ p ∈ J T, jet w (fun q => f q + h q) p = jet w f p + jet w h p := by
    induction w with
    | nil => exact fun _ _ => rfl
    | cons i w ih =>
      intro p hp
      have hj : jet w (fun q => f q + h q) =ᶠ[𝓝 p] fun q => jet w f q + jet w h q := near ih hp
      simp only [jet, d, hj.fderiv_eq (𝕜 := ℝ), fderiv_fun_add
        ((smooth_jet hf.1 w p hp).differentiableAt (by simp))
        ((smooth_jet hh.1 w p hp).differentiableAt (by simp)), add_apply]
  obtain ⟨n, C, hC, hB⟩ := hf.2 w
  obtain ⟨m, D, hD, hA⟩ := hh.2 w
  refine ⟨max n m, C+D, add_nonneg hC hD, fun p hp => ?_⟩
  have hr : 1 ≤ 1 + radiusSq p := le_add_of_nonneg_right (by unfold radiusSq; positivity)
  rw [he p hp, add_mul, add_mul]
  apply (abs_add_le _ _).trans
  exact add_le_add ((hB p hp).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr (le_max_left n m)) hC) (abs_nonneg _)))
    ((hA p hp).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr (le_max_right n m)) hD) (abs_nonneg _)))

theorem Growth.sub (hf : Growth T ρ f) (hh : Growth T ρ h) : Growth T ρ (fun p => f p - h p) := by
  simp only [sub_eq_add_neg]
  apply hf.add
  refine ⟨fun p hp => (hh.1 p hp).neg, fun w => ?_⟩
  have he : jet w (fun q => -h q) = fun q => -jet w h q := by
    induction w with
    | nil => rfl
    | cons i w ih => funext p; simp [jet, d, ih, fderiv_fun_neg]
  simpa only [he, abs_neg] using hh.2 w

theorem Growth.d (hf : Growth T ρ f) (i : I) : Growth T ρ (InverseWall.d i f) := by
  refine ⟨smooth_d hf.1 i, fun w => ?_⟩
  rw [← append_one]
  exact hf.2 (w ++ [i])

theorem Growth.sum {α : Type} [Fintype α] {a : α → Fn} (ha : ∀ i, Growth T ρ (a i)) :
    Growth T ρ (fun p => ∑ i, a i p) := by
  classical
  suffices h : ∀ s : Finset α, Growth T ρ (fun p => ∑ i ∈ s, a i p) from h Finset.univ
  intro s
  induction s using Finset.induction_on with
  | empty => simpa using Growth.zero T ρ
  | @insert i s hi ih => simpa only [Finset.sum_insert hi] using (ha i).add ih

theorem Growth.poly (hf : Rapid T μ f) (hμ : 0 < μ) : Poly T f := by
  refine ⟨hf.1, fun w => ?_⟩
  obtain ⟨n, C, hC, hB⟩ := hf.2 w
  refine ⟨n, C, hC, fun p hp => ?_⟩
  apply (hB p hp).trans
  apply mul_le_mul_of_nonneg_left _ (by unfold radiusSq; positivity)
  rw [weight, abs_of_pos (Real.exp_pos _), abs_one, Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hμ.le) (Real.sqrt_nonneg _)
end GrowthLemmas


namespace GrowthJet

variable {T : ℝ} {ρ f h : Fn} {n : ℕ}

private def Val (T : ℝ) (ρ f : Fn) :=
  ∃ (m : ℕ) (C : ℝ), 0 ≤ C ∧ ∀ p ∈ J T, |f p| ≤ C * (1 + radiusSq p)^m * |ρ p|

private def Tr (T : ℝ) (ρ : Fn) (n : ℕ) (f : Fn) :=
  Smooth T f ∧ ∀ w : List I, w.length ≤ n → Val T ρ (jet w f)

private theorem trunc (hf : Growth T ρ f) (n : ℕ) : Tr T ρ n f :=
  ⟨hf.1, fun w _ => hf.2 w⟩

private theorem full (hf : ∀ n, Tr T ρ n f) : Growth T ρ f :=
  ⟨(hf 0).1, fun w => (hf w.length).2 w le_rfl⟩

private theorem lastD (w : List I) (i : I) : jet (w ++ [i]) f = jet w (d i f) := by
  induction w with
  | nil => rfl
  | cons j w ih => simp only [List.cons_append, jet, ih]

private theorem Tr.prev (hf : Tr T ρ (n+1) f) : Tr T ρ n f :=
  ⟨hf.1, fun w hw => hf.2 w (Nat.le_succ_of_le hw)⟩

private theorem Tr.diff (hf : Tr T ρ (n+1) f) (i : I) : Tr T ρ n (d i f) := by
  refine ⟨fun p hp => ((hf.1 p hp).fderiv_right (m := ∞) (by simp)).clm_apply
    contDiffAt_const, fun w hw => ?_⟩
  rw [← lastD]
  exact hf.2 _ (by simpa using hw)

private theorem Tr.val (hf : Tr T ρ n f) : Val T ρ f := hf.2 [] (Nat.zero_le _)

private theorem Tr.congr (hf : Tr T ρ n f) (he : ∀ p ∈ J T, f p = h p) : Tr T ρ n h := by
  have ho : IsOpen (J T) := isOpen_lt (continuous_apply 0).abs continuous_const
  have hj (w : List I) (p : E) (hp : p ∈ J T) : jet w h =ᶠ[𝓝 p] jet w f := by
    induction w with
    | nil => filter_upwards [ho.mem_nhds hp] with q hq using (he q hq).symm
    | cons i w ih =>
      filter_upwards [ih.fderiv (𝕜 := ℝ)] with q hq
      exact congrArg (fun L : E →L[ℝ] ℝ => L (e i)) hq
  refine ⟨fun p hp => (hf.1 p hp).congr_of_eventuallyEq (hj [] p hp), fun w hw => ?_⟩
  obtain ⟨k, C, hC, hbound⟩ := hf.2 w hw
  exact ⟨k, C, hC, fun p hp => (hj w p hp).eq_of_nhds.symm ▸ hbound p hp⟩

private theorem zero (hf : Smooth T f) (hv : Val T ρ f) : Tr T ρ 0 f := by
  refine ⟨hf, fun w hw => ?_⟩
  have : w = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hw)
  subst w
  exact hv

private theorem succ (hf : Tr T ρ n f) (hd : ∀ i, Tr T ρ n (d i f)) : Tr T ρ (n+1) f := by
  refine ⟨hf.1, fun w => ?_⟩
  induction w using List.reverseRecOn with
  | nil => exact fun _ => hf.val
  | append_singleton w i _ =>
    rw [lastD]
    exact fun hw => (hd i).2 w (by simpa using hw)

private theorem Val.add (hf : Val T ρ f) (hh : Val T ρ h) : Val T ρ (fun p => f p + h p) := by
  obtain ⟨m, C, hC, hf⟩ := hf
  obtain ⟨k, D, hD, hh⟩ := hh
  refine ⟨m+k, C+D, add_nonneg hC hD, fun p hp => ?_⟩
  have hr : 1 ≤ 1 + radiusSq p := le_add_of_nonneg_right (by unfold radiusSq; positivity)
  rw [add_mul, add_mul]
  refine (abs_add_le _ _).trans (add_le_add ((hf p hp).trans ?_) ((hh p hp).trans ?_))
  · gcongr; exact Nat.le_add_right _ _
  · gcongr; exact Nat.le_add_left _ _

private theorem Tr.add (hf : Tr T ρ n f) (hh : Tr T ρ n h) : Tr T ρ n (fun p => f p + h p) := by
  induction n generalizing f h with
  | zero => exact zero (fun p hp => (hf.1 p hp).add (hh.1 p hp)) (hf.val.add hh.val)
  | succ n ih =>
    refine succ (ih hf.prev hh.prev) fun i => (ih (hf.diff i) (hh.diff i)).congr ?_
    intro p hp
    rw [d, d, d, fderiv_fun_add ((hf.1 p hp).differentiableAt (by simp))
      ((hh.1 p hp).differentiableAt (by simp))]
    rfl

private theorem Tr.mul (hf : Tr T ρ n f) (hh : Tr T (fun _ => 1) n h) :
    Tr T ρ n (fun p => f p * h p) := by
  induction n generalizing f h with
  | zero =>
    refine zero (fun p hp => (hf.1 p hp).mul (hh.1 p hp)) ?_
    obtain ⟨m, C, hC, bf⟩ := hf.val
    obtain ⟨k, D, hD, bh⟩ := hh.val
    refine ⟨m+k, C*D, mul_nonneg hC hD, fun p hp => ?_⟩
    rw [abs_mul, pow_add]
    refine (mul_le_mul (bf p hp) (bh p hp) (abs_nonneg _) ((abs_nonneg _).trans (bf p hp))).trans ?_
    rw [abs_one]
    exact le_of_eq (by ring)
  | succ n ih =>
    refine succ (ih hf.prev hh.prev) fun i =>
      ((ih hf.prev (hh.diff i)).add (ih (hf.diff i) hh.prev)).congr ?_
    intro p hp
    rw [d, d, d, fderiv_fun_mul ((hf.1 p hp).differentiableAt (by simp))
      ((hh.1 p hp).differentiableAt (by simp))]
    simp only [add_apply, smul_apply, smul_eq_mul]
    ring

end GrowthJet

section GrowthLemmas
variable {T μ : ℝ} {ρ f h : Fn}
open GrowthJet

theorem Growth.mul (hf : Growth T ρ f) (hh : Poly T h) : Growth T ρ (fun p => f p * h p) := by
  exact full fun n => (trunc hf n).mul (trunc hh n)

theorem Growth.inv (hf : Poly T f) {a : ℝ} (ha : 0 < a) (hl : ∀ p ∈ J T, a ≤ f p) :
    Poly T (fun p => (f p)⁻¹) := by
  have pos : ∀ p ∈ J T, 0 < f p := fun p hp => ha.trans_le (hl p hp)
  apply full
  intro n
  induction n with
  | zero =>
    refine GrowthJet.zero (fun p hp => (hf.1 p hp).inv (pos p hp).ne')
      ⟨0, a⁻¹, by positivity, fun p hp => ?_⟩
    simpa only [pow_zero, abs_one, mul_one, abs_of_pos (inv_pos.mpr (pos p hp))] using
      inv_anti₀ ha (hl p hp)
  | succ n ih =>
    refine GrowthJet.succ ih fun i => ?_
    have hpoly := (poly_const T (-1)).mul (hf.d i)
    refine ((trunc hpoly n).mul (ih.mul ih)).congr ?_
    intro p hp
    have hd := (hasDerivAt_inv (pos p hp).ne').comp_hasFDerivAt p
      ((hf.1 p hp).differentiableAt (by simp)).hasFDerivAt
    change -1 * InverseWall.d i f p * ((f p)⁻¹ * (f p)⁻¹) =
      fderiv ℝ ((fun y : ℝ => y⁻¹) ∘ f) p (e i)
    rw [hd.fderiv, smul_apply, smul_eq_mul, ← inv_pow]
    unfold InverseWall.d
    ring

theorem Growth.sqrt (hf : Poly T f) {a : ℝ} (ha : 0 < a) (hl : ∀ p ∈ J T, a ≤ f p) :
    Poly T (fun p => Real.sqrt (f p)) := by
  have pos : ∀ p ∈ J T, 0 < f p := fun p hp => ha.trans_le (hl p hp)
  apply full
  intro n
  induction n with
  | zero =>
    refine GrowthJet.zero (fun p hp => (hf.1 p hp).sqrt (pos p hp).ne') ?_
    obtain ⟨k, C, hC, hb⟩ := (hf.add (poly_const T 1)).2 []
    refine ⟨k, C, hC, fun p hp => le_trans ?_ (hb p hp)⟩
    change |Real.sqrt (f p)| ≤ |f p + 1|
    have hx := pos p hp
    rw [abs_of_nonneg (Real.sqrt_nonneg _), abs_of_pos (by positivity : 0 < f p + 1)]
    exact Real.sqrt_le_iff.mpr ⟨by positivity, by nlinarith [sq_nonneg (f p)]⟩
  | succ n ih =>
    refine GrowthJet.succ ih fun i => ?_
    have hpoly := ((poly_const T (1/2)).mul (hf.d i)).mul (hf.inv ha hl)
    refine ((trunc hpoly n).mul ih).congr ?_
    intro p hp
    have hd := ((hf.1 p hp).differentiableAt (by simp)).hasFDerivAt.sqrt (pos p hp).ne'
    unfold InverseWall.d
    rw [hd.fderiv, smul_apply, smul_eq_mul]
    have hx := pos p hp
    have hs := Real.sqrt_pos.mpr hx
    field_simp
    rw [Real.sq_sqrt hx.le]

end GrowthLemmas


namespace KineticSym

private theorem mixed {u : Fn} {p : E} (hu : ContDiffAt ℝ ∞ u p) (i j : I) :
    d i (d j u) p = d j (d i u) p := by
  have h := ((hu.fderiv_right (m := 1) (by simp)).differentiableAt one_ne_zero).hasFDerivAt
  have hd (k l : I) : d k (d l u) p = fderiv ℝ (fderiv ℝ u) p (e k) (e l) := by
    unfold d
    rw [(h.clm_apply (hasFDerivAt_const (e l) p)).fderiv]
    simp
  rw [hd, hd]
  exact (hu.isSymmSndFDerivAt (by simp)).eq _ _

private theorem symG (b : Fn) (i j : I) : g 1 b i j = g 1 b j i := by
  funext p
  unfold g
  ring

private theorem symGi (b : Fn) (p : E) (i j : I) : gi 1 b i j p = gi 1 b j i p := by
  unfold gi
  ring

private theorem symGa (b : Fn) (k i j : I) : gamma 1 b k i j = gamma 1 b k j i := by
  funext p
  unfold gamma
  simp only [symG b i j, add_comm (d i (g 1 b j _) p)]

private theorem metricDeriv {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i k l : I) :
    d i (g 1 b k l) p = -(d i b p * e k 0) * (e l 1 - b p * e l 0) +
      (e k 1 - b p * e k 0) * -(d i b p * e l 0) := by
  have h (a : I) := (hasFDerivAt_const (𝕜 := ℝ) (e a 1) p).fun_sub
    (((hb.differentiable (by simp) p).hasFDerivAt).fun_mul (hasFDerivAt_const (e a 0) p))
  have H := (((hasFDerivAt_const (-e k 0 * e l 0) p).fun_add ((h k).fun_mul (h l))).fun_add
    (hasFDerivAt_const (e k 2 * e l 2) p)).fun_add (hasFDerivAt_const (e k 3 * e l 3) p)
  unfold d g
  simp only [ Pi.one_apply, one_pow, div_one, H.fderiv]
  simp
  ring

private theorem gaTrace {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i : I) :
    (∑ k, gamma 1 b k i k p) = 0 := by
  have h₁ : (∑ k, ∑ l, gi 1 b k l p * d i (g 1 b k l) p) = 0 := by
    simp [metricDeriv hb, gi, Fin.sum_univ_four, e, Pi.single_apply]
    ring
  have h₂ : (∑ k, ∑ l, gi 1 b k l p * d k (g 1 b i l) p) =
      ∑ k, ∑ l, gi 1 b k l p * d l (g 1 b i k) p := by
    rw [Finset.sum_comm]
    simp only [symGi b p]
  simp only [gamma, ← Finset.sum_div, mul_sub, mul_add, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, h₁, h₂, zero_add, sub_self, zero_div]

private theorem smoothGa {b : E → ℝ} (hb : ContDiff ℝ ∞ b) (k i j : I) :
    ContDiff ℝ ∞ (gamma 1 b k i j) := by
  have hg (a c : I) : ContDiff ℝ ∞ (g 1 b a c) := by
    unfold g
    simp only [Pi.one_apply, one_pow, div_one]
    fun_prop
  have hgi (a c : I) : ContDiff ℝ ∞ (gi 1 b a c) := by
    unfold gi
    simp only [Pi.one_apply]
    fun_prop
  have hdg (a c f : I) : ContDiff ℝ ∞ (d a (g 1 b c f)) :=
    ((hg c f).fderiv_right (by simp)).clm_apply contDiff_const
  unfold gamma
  fun_prop

private theorem dTrace {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i j : I) :
    (∑ k, d j (gamma 1 b k i k) p) = 0 := by
  have h : (fun q => ∑ k, gamma 1 b k i k q) = fun _ => (0 : ℝ) :=
    funext fun q => gaTrace hb q i
  have hh := congrArg (fun f : Fn => d j f p) h
  have hd (k : I) (_ : k ∈ Finset.univ) := (smoothGa hb k i k).differentiable (by simp) p
  simpa only [d, fderiv_fun_sum hd, sum_apply,
    (hasFDerivAt_const (𝕜 := ℝ) (0 : ℝ) p).fderiv, zero_apply] using hh

private theorem symRic {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i j : I) :
    ric 1 b i j p = ric 1 b j i p := by
  have h : (∑ k, ∑ l, gamma 1 b k j l p * gamma 1 b l i k p) =
      ∑ k, ∑ l, gamma 1 b k i l p * gamma 1 b l j k p := by
    rw [Finset.sum_comm]
    simp only [mul_comm]
  simp only [ric, Finset.sum_add_distrib, Finset.sum_sub_distrib, dTrace hb,
    symGa b _ i j, h]

end KineticSym

theorem kinetic_sym {b u : Fn} (hb : ContDiff ℝ ∞ b) (ℓ : Fn) (p : E)
    (hu : ContDiffAt ℝ ∞ u p) : Sym (kineticForm b u ℓ p) := by
  intro i j
  simp only [kineticForm, curv, met, hess, KineticSym.symRic hb p i j,
    KineticSym.mixed hu i j, KineticSym.symGa b _ i j, KineticSym.symG b i j]


theorem boost_smooth (τ L : ℝ) : ContDiff ℝ ∞ (boost τ L) := by
  have h : ContDiff ℝ ∞ (fun t : ℝ => t - τ) := contDiff_id.sub contDiff_const
  exact (contDiff_const.mul h).exp.mul (expNegInvGlue.contDiff.comp h)

namespace Trigger

private theorem deriv_off {f : ℝ → ℝ} {τ : ℝ} (hf : ∀ t ≤ τ, f t = 0) :
    ∀ t ≤ τ, deriv f t = 0 := by
  intro t ht
  by_cases hd : DifferentiableAt ℝ f t
  · rw [← hd.derivWithin (uniqueDiffWithinAt_Iic t)]
    exact ((hasDerivAt_const t (0 : ℝ)).hasDerivWithinAt.congr
      (fun s hs => hf s (le_trans hs ht)) (hf t ht)).derivWithin (uniqueDiffWithinAt_Iic t)
  · exact deriv_zero_of_not_differentiableAt hd

private theorem first {τ L t : ℝ} (ht : τ < t) :
    HasDerivAt (boost τ L) (boost τ L t * (L + (t-τ)⁻¹ ^ 2)) t := by
  have h := (hasDerivAt_id' t).sub_const τ
  have hexp : boost τ L =ᶠ[𝓝 t] fun s => Real.exp (L * (s-τ) - (s-τ)⁻¹) := by
    filter_upwards [lt_mem_nhds ht] with s hs
    rw [boost, expNegInvGlue, ite_eq_right (not_le.mpr (sub_pos.mpr hs)), sub_eq_add_neg (L * _), Real.exp_add]
  have hd := ((h.const_mul L).sub (h.fun_inv (sub_pos.mpr ht).ne')).exp.congr_of_eventuallyEq hexp
  simpa only [Pi.sub_apply, ← hexp.eq_of_nhds, mul_one, neg_div, one_div, ← inv_pow, sub_neg_eq_add] using hd

private theorem second {τ L t : ℝ} (ht : τ < t) :
    deriv (deriv (boost τ L)) t = boost τ L t * ((L + (t-τ)⁻¹ ^ 2)^2 - 2 * (t-τ)⁻¹ ^ 3) := by
  have h := ((hasDerivAt_id' t).sub_const τ).fun_inv (sub_pos.mpr ht).ne'
  have heq : deriv (boost τ L) =ᶠ[𝓝 t] fun s => boost τ L s * (L + (s-τ)⁻¹ ^ 2) := by
    filter_upwards [lt_mem_nhds ht] with s hs using (first hs).deriv
  rw [heq.deriv_eq, ((first ht).fun_mul ((h.fun_pow 2).const_add L)).deriv]
  simp only [neg_div, one_div, ← inv_pow]
  ring

end Trigger

theorem boost_est {τ L : ℝ} (hτ : τ < 0) (hL : 2 ≤ L) (t : ℝ) :
    let f := boost τ L
    0 ≤ f t ∧ 0 ≤ deriv f t ∧ L / 2 * (f t + deriv f t) ≤ deriv (deriv f) t ∧
      (0 ≤ t → Real.exp (1/τ) ≤ f t) := by
  dsimp only
  rcases le_or_gt t τ with ht | ht
  · have h : ∀ s ≤ τ, boost τ L s = 0 := by
      intro s hs
      rw [boost, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hs), mul_zero]
    have hd := Trigger.deriv_off h
    simp [h t ht, hd t ht, Trigger.deriv_off hd t ht, not_le.mpr (ht.trans_lt hτ)]
  have hL0 : 0 ≤ L := by linarith
  have hp := sub_pos.mpr ht
  have hb : 0 ≤ boost τ L t :=
    (mul_pos (Real.exp_pos _) (expNegInvGlue.pos_of_pos hp)).le
  rw [Trigger.second ht, (Trigger.first ht).deriv]
  refine ⟨hb, mul_nonneg hb (add_nonneg hL0 (sq_nonneg _)), ?_, ?_⟩
  · let q := (t-τ)⁻¹
    have hi : L / 2 * (1 + (L + q^2)) ≤ (L + q^2)^2 - 2*q^3 := by
      nlinarith only [sq_nonneg (q^2 - q), mul_nonneg hL0 (show 0 ≤ L - 1 by linarith),
        mul_nonneg (show 0 ≤ 3*L - 2 by linarith) (sq_nonneg q)]
    convert mul_le_mul_of_nonneg_left hi hb using 1
    ring
  · intro ht0
    have he : Real.exp (1/τ) = expNegInvGlue (-τ) := by
      rw [expNegInvGlue, ite_eq_right (by linarith : ¬ -τ ≤ 0), inv_neg, neg_neg, one_div]
    rw [he, boost]
    exact (expNegInvGlue.monotone (by linarith : -τ ≤ t-τ)).trans
      (le_mul_of_one_le_left (expNegInvGlue.pos_of_pos hp).le
        (Real.one_le_exp (mul_nonneg hL0 hp.le)))


namespace ChartJet

def baseRate (T : ℝ) (p v : E) : ℝ :=
  2 * p 1 * v 1 + 2 * p 2 * v 2 + 2 * p 3 * v 3 - 2 * (p 0 + (T+2)) * v 0

theorem denRate {T ε : ℝ} (hε : 0 < ε) (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T)
    (i j : I) :
    let v := K T ε p (e i)
    baseRate T p v + (if j = 0 then 0 else -(2 * v j)) =
      (-e i j) * den T p j ^ 2 / ε := by
  intro v
  let q : ℝ → E := fun t k => p k + t * v k
  have hq : q 0 = p := by ext k; simp [q]
  have ht (k : I) : HasDerivAt (fun t => q t k) (v k) 0 := by
    simpa [q] using (((hasDerivAt_id' (0 : ℝ)).mul_const (v k)).const_add (p k))
  have hq' : HasDerivAt q v 0 := hasDerivAt_pi.mpr ht
  have hY : HasFDerivAt (fields T ε) (fderiv ℝ (fields T ε) p) (q 0) := by
    rw [hq]
    exact ((hc.smooth p hp).differentiableAt (by simp)).hasFDerivAt
  have hv : fderiv ℝ (fields T ε) p v = e i := hc.rev p hp (e i)
  have hj := hY.comp_hasDerivAt (0 : ℝ) hq'
  rw [hv] at hj
  have hb : HasDerivAt (fun t => c T + radiusSq (q t) - (q t 0 + (T+2))^2)
      (baseRate T p v) 0 := by
    simpa [baseRate, radiusSq, hq] using!
      (((((ht 1).pow 2).add ((ht 2).pow 2)).add ((ht 3).pow 2)).const_add (c T)).sub
        (((ht 0).add_const (T+2)).pow 2)
  have hoff : HasDerivAt (fun t => if j = 0 then (0 : ℝ) else 1 - 2 * q t j)
      (if j = 0 then 0 else -(2 * v j)) 0 := by
    by_cases h : j = 0
    · simp only [h, ↓reduceIte]; exact hasDerivAt_const _ _
    · simp only [h, ↓reduceIte]; exact ((ht j).const_mul 2).const_sub 1
  have hD : HasDerivAt (fun t => den T (q t) j)
      (baseRate T p v + (if j = 0 then 0 else -(2 * v j))) 0 := hb.add hoff
  have hn : den T (q 0) j ≠ 0 := by rw [hq]; linarith [hc.denom p hp j]
  have heq := (hasDerivAt_pi.mp hj j).unique ((hasDerivAt_const (0 : ℝ) ε).div hD hn)
  rw [hq, zero_mul, zero_sub] at heq
  rw [eq_div_iff (by rw [hq] at hn; exact pow_ne_zero 2 hn)] at heq
  rw [eq_div_iff hε.ne']
  linear_combination heq

theorem jacPoly {T ε : ℝ} (hε : 0 < ε) (hc : ChartFacts T ε)
    (hD : ∀ j, Poly T (fun p => den T p j)) (i : I) :
    ∀ a, Poly T (fun p => K T ε p (e i) a) := by
  let V : E → E := fun p => K T ε p (e i)
  have hRate (j : I) : Poly T (fun p => baseRate T p (V p) +
      (if j = 0 then 0 else -(2 * V p j))) := by
    apply Growth.congr (((poly_const T (-e i j)).mul ((hD j).mul (hD j))).mul (poly_const T ε⁻¹))
    intro p hp
    simpa only [pow_two, div_eq_mul_inv] using (denRate hε hc p hp i j).symm
  have hbase : Poly T (fun p => baseRate T p (V p)) := by simpa using hRate 0
  have hspace (j : I) (hj : j ≠ 0) : Poly T (fun p => V p j) := by
    apply Growth.congr ((hbase.sub (hRate j)).mul (poly_const T (1/2)))
    intro p _
    simp only [hj, ↓reduceIte]
    ring
  have hterm (j : I) (hj : j ≠ 0) := ((poly_const T 2).mul (poly_coord T j)).mul (hspace j hj)
  have htime : Poly T (fun p => (2 * (p 0 + (T+2)))⁻¹) := by
    apply Growth.inv ((poly_const T 2).mul ((poly_coord T 0).add (poly_const T (T+2))))
      (show (0 : ℝ) < 2 by norm_num)
    intro p hp
    change |p 0| < T+1 at hp
    linarith [(abs_lt.mp hp).1]
  intro a
  by_cases ha : a = 0
  · subst a
    apply Growth.congr (((((hterm 1 (by decide)).add (hterm 2 (by decide))).add
        (hterm 3 (by decide))).sub hbase).mul htime)
    intro p hp
    change |p 0| < T+1 at hp
    have hne : 0 < p 0 + (T+2) := by linarith [(abs_lt.mp hp).1]
    change _ = V p 0
    unfold baseRate
    rw [sub_sub_cancel, mul_right_comm, mul_inv_cancel₀ (by positivity), one_mul]
  · exact hspace a ha

end ChartJet

theorem chart_growth {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hc : ChartFacts T ε) :
    ChartGrowth T ε := by
  have hsq {f : Fn} (hf : Poly T f) : Poly T (fun p => f p ^ 2) := by
    simpa only [pow_two] using hf.mul hf
  have hcube {f : Fn} (hf : Poly T f) : Poly T (fun p => f p ^ 3) := by
    simpa only [pow_succ, pow_zero, one_mul] using (hsq hf).mul hf
  have hr : Poly T radiusSq :=
    ((hsq (poly_coord T 1)).add (hsq (poly_coord T 2))).add (hsq (poly_coord T 3))
  have hD (i : I) : Poly T (fun p => den T p i) := by
    have hoff : Poly T (fun p => if i = 0 then 0 else 1 - 2 * p i) := by
      by_cases hi : i = 0
      · simpa only [hi, ↓reduceIte] using poly_const T 0
      · simpa only [hi, ↓reduceIte] using (poly_const T 1).sub ((poly_const T 2).mul (poly_coord T i))
    exact (((poly_const T (c T)).add hr).sub (hsq ((poly_coord T 0).add (poly_const T (T+2))))).add hoff
  have hInv (i : I) : Poly T (fun p => (den T p i)⁻¹) :=
    (hD i).inv (show (0 : ℝ) < 2 by norm_num) (fun p hp => (hc.denom p hp i).le)
  have hY (i : I) : Poly T (fun p => fields T ε p i) := by
    simpa only [fields, div_eq_mul_inv] using (poly_const T ε).mul (hInv i)
  have hdot : Poly T (fun p => dot (fields T ε p) (fields T ε p)) :=
    Growth.sum (a := fun i p => fields T ε p i * fields T ε p i) (fun i => (hY i).mul (hY i))
  have hB : Poly T (fun p => B (fields T ε p)) := by
    simpa only [B, div_eq_mul_inv] using (poly_const T 1).sub (hdot.mul (poly_const T (6⁻¹)))
  have hu : Poly T (seedU T ε) := by
    have hs := hB.sqrt (show (0 : ℝ) < 5/6 by norm_num) (fun p hp => (hc.localB p hp).le)
    apply hs.inv (show (0 : ℝ) < 1/2 by norm_num)
    intro p hp
    have hb := hc.localB p hp
    exact (Real.le_sqrt (by norm_num) (by linarith)).mpr (by linarith)
  refine ⟨hu, ?_, hY, fun a i => ChartJet.jacPoly hε.1 hc hD i a⟩
  exact (((poly_const T (2/3)).mul (hcube hu)).mul (poly_const T (ε^2))).mul
    (Growth.sum (a := fun i p => (den T p i)⁻¹ ^ 3) (fun i => hcube (hInv i)))


theorem uniform_elliptic {H : Ten} (hs : ContDiff ℝ ∞ H)
    (he : ∃ R : ℝ, ∀ y : E, R ≤ ‖y‖ → H y = unitForm)
    (hp : ∀ y, Strict (H y)) :
    ∃ m M : ℝ, 0 < m ∧ ∀ y v, m * dot v v ≤ pair (H y) v v ∧ pair (H y) v v ≤ M * dot v v := by
  obtain ⟨R, hR⟩ := he
  obtain ⟨z, hz⟩ := NormedSpace.sphere_nonempty (x := (0 : E)) |>.mpr (abs_nonneg R)
  rw [Metric.mem_sphere, dist_zero_right] at hz
  have rep (y : E) : ∃ x ∈ Metric.closedBall (0 : E) |R|, H x = H y := by
    rcases le_or_gt ‖y‖ |R| with hy | hy
    · exact ⟨y, by simpa [Metric.mem_closedBall] using hy, rfl⟩
    · exact ⟨z, by simp [Metric.mem_closedBall, hz],
        (hR z (hz.symm ▸ le_abs_self R)).trans (hR y ((le_abs_self R).trans hy.le)).symm⟩
  have hd (v : E) (hv : v ≠ 0) : 0 < dot v v := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
    exact Finset.sum_pos' (fun j _ => mul_self_nonneg (v j))
      ⟨i, Finset.mem_univ _, mul_self_pos.mpr hi⟩
  let S := Metric.closedBall (0 : E) |R| ×ˢ Metric.sphere (0 : E) 1
  have hS : IsCompact S := (isCompact_closedBall _ _).prod (isCompact_sphere _ _)
  have hne : S.Nonempty := (Metric.nonempty_closedBall.mpr (abs_nonneg R)).prod
    (NormedSpace.sphere_nonempty.mpr zero_le_one)
  have hn (p : E × E) (h : p ∈ S) : p.2 ≠ 0 := by
    have hv := h.2
    intro hz'
    simp [hz'] at hv
  let F := fun p : E × E => pair (H p.1) p.2 p.2 / dot p.2 p.2
  have hc : ContinuousOn F S := by
    have hH := hs.continuous
    have hpair : Continuous (fun p : E × E => pair (H p.1) p.2 p.2) := by
      unfold pair
      refine continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ => ?_
      exact ((((continuous_apply j).comp ((continuous_apply i).comp (hH.comp continuous_fst))).mul
        ((continuous_apply i).comp continuous_snd))).mul ((continuous_apply j).comp continuous_snd)
    exact hpair.continuousOn.div
      (show Continuous (fun p : E × E => dot p.2 p.2) by unfold dot; fun_prop).continuousOn
      (fun p h => (hd p.2 (hn p h)).ne')
  obtain ⟨a, ha, hmin⟩ := hS.exists_isMinOn hne hc
  obtain ⟨b, _, hmax⟩ := hS.exists_isMaxOn hne hc
  refine ⟨F a, F b, div_pos (hp a.1 a.2 (hn a ha)) (hd a.2 (hn a ha)), ?_⟩
  intro y v
  by_cases hv : v = 0
  · simp [hv, dot, pair]
  obtain ⟨x, hx, hxy⟩ := rep y
  let c := ‖v‖⁻¹
  have hc0 : c ≠ 0 := inv_ne_zero (norm_ne_zero_iff.mpr hv)
  have hm : (x, c • v) ∈ S := by
    refine ⟨hx, ?_⟩
    rw [Metric.mem_sphere, dist_zero_right]
    exact norm_smul_inv_norm (𝕜 := ℝ) hv
  have heq : F (x, c • v) = pair (H y) v v / dot v v := by
    have hq : pair (H y) (c • v) (c • v) = c ^ 2 * pair (H y) v v := by
      simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl; intro i _
      apply Finset.sum_congr rfl; intro j _
      ring
    have hd' : dot (c • v) (c • v) = c ^ 2 * dot v v := by
      simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl; intro i _
      ring
    dsimp only [F]
    rw [hxy, hq, hd', mul_div_mul_left _ _ (pow_ne_zero 2 hc0)]
  exact ⟨(le_div_iff₀ (hd v hv)).mp ((hmin hm).trans_eq heq),
    (div_le_iff₀ (hd v hv)).mp (heq.symm.trans_le (hmax hm))⟩


namespace RicShift

variable {b u : E → ℝ} {p : E}

private theorem ds (i : I) {f : I → Fn} (hf : ∀ k, DifferentiableAt ℝ (f k) p) :
    d i (fun x => ∑ k, f k x) p = ∑ k, d i (f k) p := by
  unfold d
  rw [fderiv_fun_sum (A := f) (fun k _ => hf k), sum_apply]

private theorem dm (i : I) {f h : Fn} (hf : DifferentiableAt ℝ f p)
    (hh : DifferentiableAt ℝ h p) :
    d i (fun x => f x * h x) p = d i f p * h p + f p * d i h p := by
  simp only [d, fderiv_fun_mul hf hh, add_apply,
    smul_apply, smul_eq_mul]
  ring

private theorem dq (i : I) {f h : Fn} (hf : DifferentiableAt ℝ f p)
    (hh : DifferentiableAt ℝ h p) (hn : h p ≠ 0) :
    d i (fun x => f x / h x) p = (d i f p * h p - f p * d i h p) / h p ^ 2 := by
  have he : (fun x => f x / h x * h x) =ᶠ[𝓝 p] f := by
    filter_upwards [hh.continuousAt.eventually_ne hn] with x hx using div_mul_cancel₀ _ hx
  have hd : DifferentiableAt ℝ (fun x => f x / h x) p := by
    simp only [div_eq_mul_inv]; exact hf.mul (hh.fun_inv hn)
  have hm := dm i hd hh
  change d i (fun x => f x / h x * h x) p = _ at hm
  rw [show d i (fun x => f x / h x * h x) p = d i f p from
    congrArg (fun L : E →L[ℝ] ℝ => L (e i)) he.fderiv_eq] at hm
  rw [hm]; field_simp; ring

private theorem dd (hu : ContDiffAt ℝ ∞ u p) (i : I) : ContDiffAt ℝ ∞ (d i u) p :=
  (hu.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

private theorem commute (hu : ContDiffAt ℝ ∞ u p) (i j : I) : d i (d j u) p = d j (d i u) p := by
  have hd := (hu.fderiv_right (m := ∞) (by simp)).differentiableAt (by simp)
  have h (i j : I) : d i (d j u) p = fderiv ℝ (fderiv ℝ u) p (e i) (e j) := by
    unfold d
    rw [fderiv_clm_apply hd (differentiableAt_const (e j))]
    simp
  rw [h, h]; exact hu.isSymmSndFDerivAt (by simp) _ _

private theorem gs (hb : ContDiff ℝ ∞ b) (i j : I) : ContDiff ℝ ∞ (g 1 b i j) := by
  unfold g; simp only [Pi.one_apply, one_pow, div_one]; fun_prop

private theorem gis (hb : ContDiff ℝ ∞ b) (i j : I) : ContDiff ℝ ∞ (gi 1 b i j) := by
  unfold gi; simp only [Pi.one_apply, one_pow, one_mul]; fun_prop

private theorem cs (hb : ContDiff ℝ ∞ b) (k i j : I) : ContDiffAt ℝ ∞ (gamma 1 b k i j) p := by
  have hd (i j k : I) := dd ((gs hb j k).contDiffAt (x := p)) i
  have hv (i j : I) := (gis hb i j).contDiffAt (x := p)
  unfold gamma
  apply ContDiffAt.div_const
  exact ContDiffAt.sum fun l _ => (hv k l).mul (((hd i j l).add (hd j i l)).sub (hd l i j))

private theorem sym (b : Fn) (i j : I) : g 1 b i j = g 1 b j i := by
  funext x; unfold g; ring

private theorem conn (b : Fn) (k i j : I) : gamma 1 b k i j = gamma 1 b k j i := by
  funext x; unfold gamma; rw [sym b i j]; simp only [add_comm]

private theorem del (i j : I) : e i j = if i = j then 1 else 0 := by
  simp [e, Pi.single_apply, eq_comm]

private theorem inv (b : Fn) (p : E) (i j : I) :
    ∑ k, gi 1 b i k p * g 1 b j k p = e i j := by
  fin_cases i <;> fin_cases j <;> norm_num [Fin.sum_univ_four, g, gi, e, Pi.single_apply]
  ring

private theorem flipInv (b : Fn) (p : E) (i j : I) :
    ∑ k, g 1 b i k p * gi 1 b k j p = e i j := by
  have hs (k : I) : gi 1 b k j p = gi 1 b j k p := by unfold gi; ring
  simp_rw [hs, mul_comm (g 1 b i _ p), inv, del, eq_comm]

private theorem cancel (A B : Form) (h : ∀ i j, ∑ k, A i k * B k j = e i j) (v : E) (i : I) :
    ∑ k, A i k * (∑ j, B k j * v j) = v i := by
  simp only [Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp [← Finset.sum_mul, h, del]

private theorem compat (b : Fn) (p : E) (k i j : I) :
    d k (g 1 b i j) p = ∑ l, (gamma 1 b l k i p * g 1 b j l p + gamma 1 b l k j p * g 1 b i l p) := by
  have lower (i j : I) : (∑ l, gamma 1 b l k i p * g 1 b j l p) =
      (d k (g 1 b i j) p + d i (g 1 b k j) p - d j (g 1 b k i) p) / 2 := by
    unfold gamma
    simp_rw [div_mul_eq_mul_div, mul_comm _ (g 1 b j _ p), ← Finset.sum_div]
    rw [cancel (fun j l => g 1 b j l p) (fun i l => gi 1 b i l p) (flipInv b p)
      (fun l => d k (g 1 b i l) p + d i (g 1 b k l) p - d l (g 1 b k i) p) j]
  rw [Finset.sum_add_distrib, lower, lower, sym b j i]; ring

private def F (u : Fn) (i : I) (p : E) := d i u p / u p
private def V (b u : Fn) (k : I) (p : E) := ∑ l, gi 1 b k l p * F u l p
private def C (G : Form) (f v : E) (k i j : I) := G i j * v k - e k i * f j - e k j * f i
private def shift (b u : Fn) (k i j : I) (p : E) :=
  C (met b p) (fun t => F u t p) (fun t => V b u t p) k i j

private theorem lowerV (b u : Fn) (p : E) (i : I) :
    ∑ k, g 1 b i k p * V b u k p = F u i p :=
  cancel (met b p) (fun k l => gi 1 b k l p) (flipInv b p) (fun t => F u t p) i

private theorem scaleG (b u : Fn) (i j : I) : g u b i j = fun x => g 1 b i j x / u x ^ 2 := by
  funext x; simp [g]

private theorem changeC (hb : ContDiff ℝ ∞ b) (hu : DifferentiableAt ℝ u p)
    (hp : u p ≠ 0) (k i j : I) : gamma u b k i j p = gamma 1 b k i j p + shift b u k i j p := by
  have hg (l : I) : gi u b k l p = u p ^ 2 * gi 1 b k l p := by simp [gi]
  have dg (i j l : I) : d i (g u b j l) p =
      (d i (g 1 b j l) p - 2 * g 1 b j l p * F u i p) / u p ^ 2 := by
    rw [scaleG, dq i ((gs hb j l).differentiable (by simp) p) (hu.fun_pow 2) (pow_ne_zero _ hp)]
    have h2 : d i (fun x => u x ^ 2) p = 2 * u p * d i u p := by
      simp only [sq, dm i hu hu]; ring
    rw [h2]; unfold F; field_simp
  unfold shift C met V gamma
  rw [← inv b p k i, ← inv b p k j]
  simp only [Finset.sum_div, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib,
    ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro l _
  rw [hg, dg, dg, dg]; field_simp; ring

private abbrev Conn := I → Form
private def Q (A B : Conn) (i j : I) := ∑ k, ∑ l, (A k k l * B l i j - A k j l * B l i k)

private theorem trC (G : Form) (f v : E) (h : ∀ i, ∑ k, G i k * v k = f i) (i : I) :
    ∑ k, C G f v k i k = -4 * f i := by
  simp [C, Finset.sum_sub_distrib, h, del, I]

set_option maxHeartbeats 800000 in
private theorem cross (G : Form) (f v : E) (h : ∀ i, ∑ k, G i k * v k = f i)
    (hg : Sym G) (A : Conn) (ha : ∀ k i j, A k i j = A k j i) (i j : I) :
    Q A (C G f v) i j + Q (C G f v) A i j =
      ∑ k, (G i j * (∑ l, A k k l * v l) - 2 * A k i j * f k -
        (∑ l, (A l k i * G j l + A l k j * G i l)) * v k) := by
  have first (k : I) : ∑ l, A k k l * C G f v l i j =
      G i j * (∑ l, A k k l * v l) - A k k i * f j - A k k j * f i := by
    simp [C, mul_sub, Finset.sum_sub_distrib, del, Finset.mul_sum, mul_left_comm (G i j)]
  have second (i j k : I) : ∑ l, A k j l * C G f v l i k =
      (∑ l, A k j l * G i k * v l) - A k j i * f k - A k j k * f i := by
    simp [C, mul_sub, Finset.sum_sub_distrib, del, mul_assoc]
  have third : ∑ k, ∑ l, C G f v k k l * A l i j = ∑ l, -4 * f l * A l i j := by
    rw [Finset.sum_comm]; apply Finset.sum_congr rfl; intro l _
    rw [← Finset.sum_mul]
    have hc (k : I) : C G f v k k l = C G f v k l k := by
      unfold C; rw [hg k l]; ring
    simp_rw [hc, trC G f v h]
  have fourth : ∑ k, ∑ l, C G f v k j l * A l i k = ∑ k, ∑ l, A k i l * C G f v l j k := by
    rw [Finset.sum_comm]; simp only [mul_comm]
  have last : ∑ k, (∑ l, (A l k i * G j l + A l k j * G i l)) * v k =
      ∑ k, ((∑ l, A k i l * G j k * v l) + (∑ l, A k j l * G i k * v l)) := by
    simp only [Finset.sum_mul, add_mul, ← Finset.sum_add_distrib]
    rw [Finset.sum_comm]; apply Finset.sum_congr rfl; intro k _
    apply Finset.sum_congr rfl; intro l _; rw [ha k l i, ha k l j]
  unfold Q
  simp only [Finset.sum_sub_distrib, third, fourth, last]
  simp only [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro k _
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, first, second, second, ha k j i, ha k i k, ha k j k]; ring

private theorem pureC (G : Form) (f v : E) (h : ∀ i, ∑ k, G i k * v k = f i)
    (hg : Sym G) (i j : I) : Q (C G f v) (C G f v) i j = 2 * f i * f j - 2 * G i j * dot f v := by
  have hs (k i j : I) : C G f v k i j = C G f v k j i := by unfold C; rw [hg i j]; ring
  have ht : ∑ k, ∑ l, C G f v k k l * v l = -4 * dot f v := by
    rw [Finset.sum_comm]; unfold dot; rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro l _
    rw [← Finset.sum_mul, show ∑ k, C G f v k k l = -4 * f l from by
      simp_rw [fun k => hs k k l]; exact trC G f v h l]; ring
  have hm (k : I) : ∑ l, (C G f v l k i * G j l + C G f v l k j * G i l) = -2 * G i j * f k := by
    have hh (i j : I) : ∑ l, C G f v l k i * G j l =
        G k i * f j - f i * G j k - f k * G j i := by
      unfold C
      simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, mul_comm (v _) (G j _),
        ← Finset.mul_sum, h]
      simp [del]
    rw [Finset.sum_add_distrib, hh, hh, hg k i, hg k j, hg j i]; ring
  have hf : ∑ k, C G f v k i j * f k = G i j * dot f v - 2 * f i * f j := by
    unfold C dot
    simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, mul_comm (v _) (f _), ← Finset.mul_sum]
    simp [del]; ring
  have hx := cross G f v h hg _ hs i j
  simp only [hm, Finset.sum_sub_distrib, mul_assoc (2 : ℝ), mul_assoc (-2 * G i j),
    ← Finset.mul_sum, ht, hf] at hx
  unfold dot at *; linarith only [hx]

private theorem expand (A B : Conn) (i j : I) :
    Q (A + B) (A + B) i j = Q A A i j + (Q A B i j + Q B A i j) + Q B B i j := by
  simp only [Q, Pi.add_apply, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro k _; apply Finset.sum_congr rfl; intro l _; ring

private theorem diffF (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (i : I) :
    DifferentiableAt ℝ (F u i) p :=
  ((dd hu i).div hu hp).differentiableAt (by simp)

private theorem diffV (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (k : I) :
    DifferentiableAt ℝ (V b u k) p :=
  DifferentiableAt.fun_sum fun l _ => ((gis hb k l).differentiable (by simp) p).mul (diffF hu hp l)

private theorem dlow (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (k i : I) :
    (∑ l, (d k (g 1 b i l) p * V b u l p + g 1 b i l p * d k (V b u l) p)) = d k (F u i) p := by
  have hd (l : I) := (gs hb i l).differentiable (by simp) p
  have he : (fun x => ∑ l, g 1 b i l x * V b u l x) = F u i := funext fun x => lowerV b u x i
  have hh := ds k (f := fun l x => g 1 b i l x * V b u l x) (fun l => (hd l).mul (diffV hb hu hp l))
  rw [he] at hh
  simp_rw [hh, dm k (hd _) (diffV hb hu hp _)]

private theorem dchange (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (n k i j : I) :
    d n (gamma u b k i j) p = d n (gamma 1 b k i j) p +
      (d n (g 1 b i j) p * V b u k p + g 1 b i j p * d n (V b u k) p -
        e k i * d n (F u j) p - e k j * d n (F u i) p) := by
  have he : gamma u b k i j =ᶠ[𝓝 p] (fun x => gamma 1 b k i j x + shift b u k i j x) := by
    filter_upwards [(hu.of_le (m := 1) (by simp)).eventually (by simp),
      hu.continuousAt.eventually_ne hp] with x hx hn using changeC hb hx.differentiableAt_one hn k i j
  have hg := (gs hb i j).differentiable (by simp) p
  have hv := diffV hb hu hp k
  have hf := diffF hu hp
  have h1 := (differentiableAt_const (𝕜 := ℝ) (x := p) (e k i)).fun_mul (hf j)
  have h2 := (differentiableAt_const (𝕜 := ℝ) (x := p) (e k j)).fun_mul (hf i)
  have hc := (cs (p := p) hb k i j).differentiableAt (by simp)
  unfold d
  rw [he.fderiv_eq]
  unfold shift C met
  rw [fderiv_fun_add hc (((hg.fun_mul hv).fun_sub h1).fun_sub h2),
    fderiv_fun_sub ((hg.fun_mul hv).fun_sub h1) h2, fderiv_fun_sub (hg.fun_mul hv) h1,
    fderiv_fun_mul hg hv, fderiv_fun_mul (differentiableAt_const _) (hf j),
    fderiv_fun_mul (differentiableAt_const _) (hf i)]
  simp; ring

private theorem raiseD (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (i k : I) :
    d i (V b u k) p + (∑ r, gamma 1 b k i r p * V b u r p) =
      ∑ j, gi 1 b k j p * (d i (F u j) p - ∑ r, gamma 1 b r i j p * F u r p) := by
  let v : E := fun k => d i (V b u k) p + (∑ r, gamma 1 b k i r p * V b u r p)
  have hv (j : I) : d i (F u j) p - (∑ r, gamma 1 b r i j p * F u r p) =
      ∑ l, g 1 b j l p * v l := by
    rw [← dlow hb hu hp, Finset.sum_add_distrib]
    have hh : ∑ l, d i (g 1 b j l) p * V b u l p =
        (∑ r, gamma 1 b r i j p * F u r p) +
        ∑ r, g 1 b j r p * (∑ l, gamma 1 b r i l p * V b u l p) := by
      simp only [compat b p i j, Finset.sum_mul]
      rw [Finset.sum_comm, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro r _
      rw [← lowerV b u p r]
      simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro l _; rw [sym b l r]; ring
    rw [hh]; unfold v; simp only [mul_add, Finset.sum_add_distrib]; ring
  simp_rw [hv]
  exact (cancel (fun k j => gi 1 b k j p) (fun j l => g 1 b j l p)
    (fun k j => by simp_rw [fun l => sym b l j]; exact inv b p k j) v k).symm

private def D (b u : Fn) (p : E) (i j : I) :=
  ∑ k, (d k (gamma u b k i j) p - d j (gamma u b k i k) p)

private theorem derivShift (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (i j : I) :
    D b u p i j = D b 1 p i j +
      (∑ k, (d k (g 1 b i j) p * V b u k p + g 1 b i j p * d k (V b u k) p)) +
      2 * d i (F u j) p := by
  have hs : d j (F u i) p = d i (F u j) p := by
    have hd := hu.differentiableAt (by simp)
    have hh (i : I) := (dd hu i).differentiableAt (by simp)
    unfold F
    rw [dq j (hh i) hd hp, dq i (hh j) hd hp, commute hu j i]; ring
  unfold D
  simp only [dchange hb hu hp, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  have hl := dlow hb hu hp j i
  rw [Finset.sum_add_distrib] at hl
  simp [del, I] at hl ⊢
  linarith only [hl, hs]

private def A (b : Fn) (p : E) : Conn := fun k i j => gamma 1 b k i j p
private def Z (b u : Fn) (p : E) : Conn := C (met b p) (fun t => F u t p) (fun t => V b u t p)
private def H (b u : Fn) (p : E) (i j : I) := d i (F u j) p - ∑ r, gamma 1 b r i j p * F u r p

private theorem mix (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (i j : I) :
    D b u p i j + (Q (A b p) (Z b u p) i j + Q (Z b u p) (A b p) i j) =
      D b 1 p i j + 2 * H b u p i j + g 1 b i j p * ∑ k, ∑ l, gi 1 b k l p * H b u p k l := by
  have ha (k i j : I) : A b p k i j = A b p k j i := congrFun (conn b k i j) p
  have hg : Sym (met b p) := fun i j => congrFun (sym b i j) p
  unfold Z
  rw [derivShift hb hu hp, cross (met b p) _ _ (lowerV b u p) hg _ ha]
  have hh (k : I) : ∑ l, gi 1 b k l p * H b u p k l =
      d k (V b u k) p + ∑ r, gamma 1 b k k r p * V b u r p := (raiseD hb hu hp k k).symm
  simp_rw [hh]
  unfold met A H
  simp_rw [← compat b p _ i j]
  simp only [ Finset.sum_sub_distrib, Finset.sum_add_distrib,
    ← Finset.mul_sum, mul_assoc (2 : ℝ)]
  ring

private theorem sqF (b u : Fn) (p : E) :
    (∑ i, ∑ j, gi 1 b i j p * (F u i p * F u j p)) = gradSq b u p / u p ^ 2 := by
  unfold gradSq F
  simp only [Finset.sum_div]
  apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _
  simp only [div_eq_mul_inv, sq, mul_inv]; ring

private theorem normF (b u : Fn) (p : E) :
    dot (fun i => F u i p) (fun k => V b u k p) = gradSq b u p / u p ^ 2 := by
  rw [← sqF]; unfold dot V
  simp only [Finset.mul_sum, mul_left_comm (F u _ p)]

private theorem Hval (b : Fn) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (i j : I) :
    H b u p i j = hess b u p i j / u p - F u i p * F u j p := by
  unfold H hess F
  rw [dq i ((dd hu j).differentiableAt (by simp)) (hu.differentiableAt (by simp)) hp]
  simp only [← mul_div_assoc, ← Finset.sum_div]; field_simp; ring

private theorem traceH (b : Fn) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) :
    (∑ k, ∑ l, gi 1 b k l p * H b u p k l) = box b u p / u p - gradSq b u p / u p ^ 2 := by
  simp only [Hval b hu hp, mul_sub, Finset.sum_sub_distrib, sqF, ← mul_div_assoc,
    ← Finset.sum_div, box]

private theorem splitRic (b u : Fn) (p : E) (i j : I) :
    ric u b i j p = D b u p i j + Q (fun k i j => gamma u b k i j p) (fun k i j => gamma u b k i j p) i j := by
  unfold ric D Q; rw [Finset.sum_add_distrib]

private theorem formula (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (i j : I) :
    ric u b i j p = ric 1 b i j p + 2 * (hess b u p i j / u p) +
      g 1 b i j p * (box b u p / u p - 3 * gradSq b u p / u p ^ 2) := by
  have hc : (fun k i j => gamma u b k i j p) = A b p + Z b u p := by
    funext k i j; exact changeC hb (hu.differentiableAt (by simp)) hp k i j
  have hg : Sym (met b p) := fun i j => congrFun (sym b i j) p
  have hq : Q (Z b u p) (Z b u p) i j =
      2 * F u i p * F u j p - 2 * g 1 b i j p * (gradSq b u p / u p ^ 2) := by
    unfold Z; rw [pureC (met b p) _ _ (lowerV b u p) hg, normF]; rfl
  rw [splitRic, hc, expand, hq, splitRic]
  change _ = (D b 1 p i j + Q (A b p) (A b p) i j) + _ + _
  have hx := mix hb hu hp i j
  rw [traceH b hu hp, Hval b hu hp] at hx
  linear_combination hx

end RicShift

theorem conformal_ric {b u : Fn} (hb : ContDiff ℝ ∞ b) (ℓ : Fn) (p : E)
    (hu : ContDiffAt ℝ ∞ u p) (hp : 0 < u p) (i j : I) :
    ric u b i j p = kineticForm b u ℓ p i j + potential b u ℓ p * g u b i j p := by
  rw [RicShift.formula hb hu hp.ne', RicShift.scaleG b u i j]
  unfold kineticForm potential curv met
  field_simp; ring



namespace SeedCalc
variable {T ε : ℝ} {p : E} {i : I} {f g' : Fn} {x y : ℝ}

def Der (p : E) (i : I) (f : Fn) (x : ℝ) : Prop :=
  ∃ A : E →L[ℝ] ℝ, HasFDerivAt f A p ∧ A (e i) = x

theorem Der.eq (h : Der p i f x) : d i f p = x := by
  obtain ⟨A,hA,rfl⟩ := h
  rw [d,hA.fderiv]

theorem con (z : ℝ) : Der p i (fun _ => z) 0 :=
  ⟨_, hasFDerivAt_const z p, rfl⟩

theorem coord (a : I) : Der p i (fun q => q a) (e i a) :=
  ⟨_, hasFDerivAt_apply a p, rfl⟩

theorem Der.add (h : Der p i f x) (l : Der p i g' y) :
    Der p i (fun q => f q + g' q) (x + y) := by
  obtain ⟨A,hA,rfl⟩ := h
  obtain ⟨C,hC,rfl⟩ := l
  exact ⟨_, hA.fun_add hC, rfl⟩

theorem Der.sub (h : Der p i f x) (l : Der p i g' y) :
    Der p i (fun q => f q - g' q) (x - y) := by
  obtain ⟨A,hA,rfl⟩ := h
  obtain ⟨C,hC,rfl⟩ := l
  exact ⟨_, hA.fun_sub hC, rfl⟩

theorem Der.mul (h : Der p i f x) (l : Der p i g' y) :
    Der p i (fun q => f q * g' q) (f p * y + g' p * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  obtain ⟨C,hC,rfl⟩ := l
  exact ⟨_, hA.fun_mul hC, rfl⟩

theorem Der.pow (h : Der p i f x) (n : ℕ) :
    Der p i (fun q => f q ^ n) (n * f p ^ (n-1) * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  exact ⟨_, hA.pow n, by simp [nsmul_eq_mul]⟩

theorem Der.inv (h : Der p i f x) (hn : f p ≠ 0) :
    Der p i (fun q => (f q)⁻¹) (- (f p)⁻¹ ^ 2 * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  exact ⟨_, (hasDerivAt_inv hn).comp_hasFDerivAt p hA, by simp [inv_pow]⟩

theorem Der.sqrt (h : Der p i f x) (hn : f p ≠ 0) :
    Der p i (fun q => Real.sqrt (f q)) (1 / (2 * Real.sqrt (f p)) * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  exact ⟨_, hA.sqrt hn, rfl⟩

theorem dsum {F : I → Fn} {X : E} (h : ∀ a, Der p i (F a) (X a)) :
    Der p i (fun q => ∑ a, F a q) (∑ a, X a) := by
  unfold Der at h
  choose A hA he using h
  refine ⟨_,HasFDerivAt.fun_sum (fun a _ => hA a), ?_⟩
  simp only [sum_apply, he]

def D (T : ℝ) (a i : I) (p : E) := 2 * (- (p 0 + (T+2)) * e i 0 + p 1 * e i 1 +
  p 2 * e i 2 + p 3 * e i 3 - if a = 0 then 0 else e i a)

theorem dd (T : ℝ) (a : I) : Der p i (fun q => den T q a) (D T a i p) := by
  have H : Der p i (fun q => if a = 0 then 0 else 1 - 2*q a)
      (if a = 0 then 0 else 0 - (2 * e i a + p a * 0)) := by
    by_cases h : a = 0
    · simp only [h, ite_true]; exact con 0
    · simp only [h, ite_false]; exact (con 1).sub ((con 2).mul (coord a))
  have R := (((con (c T)).add ((((coord 1).pow 2).add ((coord 2).pow 2)).add ((coord 3).pow 2))).sub
    (((coord 0).add (con (T+2))).pow 2)).add H
  convert R using 1 <;> try rfl
  unfold D
  split <;> norm_num <;> ring

theorem ddD (T : ℝ) (a j : I) : Der p i (D T a j) (2 * met 0 p i j) := by
  have R : Der p i _ _ := (con 2).mul (((((((con (-1)).mul ((coord 0).add (con (T+2)))).mul
    (con (e j 0))).add ((coord 1).mul (con (e j 1)))).add ((coord 2).mul (con (e j 2)))).add
    ((coord 3).mul (con (e j 3)))).sub (con (if a = 0 then 0 else e j a)))
  simp only [neg_one_mul] at R
  convert R using 1 <;> try rfl
  simp [met,g]; ring

theorem dfield (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i a : I) :
    fderiv ℝ (fields T ε) p (e i) a = -ε * (den T p a)⁻¹ ^ 2 * D T a i p := by
  have hn : den T p a ≠ 0 := by linarith [hc.denom p hp a]
  have R := ((con (p:=p) (i:=i) ε).mul ((dd T a).inv hn)).eq
  have F := (hasFDerivAt_apply (𝕜:=ℝ) a (fields T ε p)).comp p
    ((hc.smooth p hp).differentiableAt (by simp)).hasFDerivAt
  have he : d i (fun q => ε * (den T q a)⁻¹) p = fderiv ℝ (fields T ε) p (e i) a := by
    simp only [← div_eq_mul_inv]
    change d i ((fun y : E => y a) ∘ fields T ε) p = _
    rw [d,F.fderiv]; rfl
  rw [← he,R]; ring

abbrev Y (T ε : ℝ) (p : E) (i : I) := fderiv ℝ (fields T ε) p (e i)
def Q (T ε : ℝ) (i : I) (p : E) := dot (fields T ε p) (Y T ε p i)
def W (T ε : ℝ) (p : E) := ε ^ 2 * ∑ a, (den T p a)⁻¹ ^ 3

theorem derU (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i : I) :
    Der p i (seedU T ε) (seedU T ε p ^ 3 / 6 * Q T ε i p) := by
  have h (a : I) : Der p i (fun q => fields T ε q a) (Y T ε p i a) := by
    have F := (hasFDerivAt_apply (𝕜:=ℝ) a (fields T ε p)).comp p
      ((hc.smooth p hp).differentiableAt (by simp)).hasFDerivAt
    exact ⟨_, F, rfl⟩
  have Z : Der p i (fun q => dot (fields T ε q) (fields T ε q)) (2 * Q T ε i p) := by
    unfold Q dot
    rw [Finset.mul_sum]
    refine dsum (F:=fun a q => fields T ε q a * fields T ε q a)
      (X:=fun a => 2 * (fields T ε p a * Y T ε p i a)) (fun a => ?_)
    simpa only [two_mul] using (h a).mul (h a)
  have C : Der p i (fun q => B (fields T ε q)) (-(Q T ε i p)/3) := by
    unfold B
    simp only [div_eq_mul_inv]
    convert (con 1).sub (Z.mul (con (6:ℝ)⁻¹)) using 1 <;> ring
  have hb : 0 < B (fields T ε p) := by linarith [hc.localB p hp]
  have R := (C.sqrt hb.ne').inv (Real.sqrt_pos.2 hb).ne'
  convert R using 1 <;> try rfl
  simp only [seedU,Function.comp_apply,U₀,div_eq_mul_inv,mul_inv_rev]
  ring

theorem du (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i : I) :
    d i (seedU T ε) p = seedU T ε p ^ 3 / 6 * dot (fields T ε p) (fderiv ℝ (fields T ε) p (e i)) :=
  (derU hc p hp i).eq

theorem nearJ (hp : p ∈ J T) : ∀ᶠ q in 𝓝 p, q ∈ J T :=
  (isOpen_lt (continuous_apply (0:I) |>.abs) continuous_const).mem_nhds hp

theorem derQ (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    Der p i (Q T ε j) (3 * dot (Y T ε p i) (Y T ε p j) - 2 * W T ε p * met 0 p i j) := by
  let F := fun (a : I) (q : E) => -ε ^ 2 * (den T q a)⁻¹ ^ 3 * D T a j q
  have H : Q T ε j =ᶠ[𝓝 p] (fun q => ∑ a, F a q) := by
    filter_upwards [nearJ hp] with q hq
    unfold Q dot Y
    apply Finset.sum_congr rfl
    intro a _
    rw [dfield hc q hq]
    simp only [fields,F,div_eq_mul_inv]; ring
  let X := fun a => 3 * (Y T ε p i a * Y T ε p j a) -
    2 * (ε^2 * (den T p a)⁻¹ ^ 3) * met 0 p i j
  have R (a : I) : Der p i (F a) (X a) := by
    have hn : den T p a ≠ 0 := by linarith [hc.denom p hp a]
    convert ((con (-ε^2)).mul (((dd T a).inv hn).pow 3)).mul (ddD T a j) using 1
    unfold X Y
    rw [dfield hc p hp, dfield hc p hp]
    norm_num; ring
  obtain ⟨A,hA,he⟩ := dsum R
  refine ⟨A,hA.congr_of_eventuallyEq H, ?_⟩
  rw [he]
  simp only [X, W, dot, Finset.sum_sub_distrib, Finset.mul_sum, Finset.sum_mul]

theorem second (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    d i (d j (seedU T ε)) p = seedU T ε p ^ 5 / 12 * Q T ε i p * Q T ε j p +
      seedU T ε p ^ 3 / 6 * (3 * dot (Y T ε p i) (Y T ε p j) - 2 * W T ε p * met 0 p i j) := by
  have H : d j (seedU T ε) =ᶠ[𝓝 p] (fun q => seedU T ε q ^ 3 * (6:ℝ)⁻¹ * Q T ε j q) := by
    filter_upwards [nearJ hp] with q hq
    rw [(derU hc q hq j).eq, div_eq_mul_inv]
  have R := ((((derU hc p hp i).pow 3).mul (con (6:ℝ)⁻¹)).mul (derQ hc p hp i j)).eq
  unfold d at R
  rw [d]
  rw [H.fderiv_eq,R]
  norm_num; ring

theorem flat (u : Fn) (p : E) (i j : I) : hess 0 u p i j = d i (d j u) p := by
  have z (a b k : I) : d k (g 1 0 a b) p = 0 := by
    exact (con (g 1 0 a b p)).eq
  simp [hess,gamma,z]

theorem usq (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) :
    (B (fields T ε p))⁻¹ = seedU T ε p ^ 2 := by
  have hb : 0 < B (fields T ε p) := by linarith [hc.localB p hp]
  simp only [seedU, Function.comp_apply, U₀, inv_pow, Real.sq_sqrt hb.le]

theorem spatial (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    2 * hess 0 (seedU T ε) p i j + seedL T ε p * met 0 p i j =
    seedU T ε p * seedS T ε p i j := by
  rw [flat,second hc p hp,seedS,pull,seed_pair]
  simp only [Q,Y,seedL,W,div_eq_mul_inv,mul_inv_rev,← inv_pow,usq hc p hp]
  ring

theorem energy (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    seedU T ε p * hess 0 (seedU T ε) p i j - 3 * d i (seedU T ε) p * d j (seedU T ε) p =
    seedU T ε p ^ 4 / 2 * dot (Y T ε p i) (Y T ε p j) -
    seedU T ε p ^ 4 / 3 * W T ε p * met 0 p i j := by
  rw [flat,second hc p hp,(derU hc p hp i).eq,(derU hc p hp j).eq]
  ring

theorem tr (p : E) (M : Form) : (∑ i, ∑ j, gi 1 0 i j p * M i j) =
    -M 0 0 + M 1 1 + M 2 2 + M 3 3 := by
  norm_num [I,Fin.sum_univ_succ,gi,e,Pi.single_apply,add_assoc]

theorem normD (T : ℝ) (p : E) (a : I) :
    -(D T a 0 p)^2 + (D T a 1 p)^2 + (D T a 2 p)^2 + (D T a 3 p)^2 =
    4 * (den T p a - c T) := by
  fin_cases a <;> norm_num [D,e,Pi.single_apply,den,radiusSq] <;> ring

theorem traceY (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (hε : ε ≠ 0) :
    -dot (Y T ε p 0) (Y T ε p 0) + dot (Y T ε p 1) (Y T ε p 1) +
    dot (Y T ε p 2) (Y T ε p 2) + dot (Y T ε p 3) (Y T ε p 3) =
    4 * W T ε p - 4 * c T / ε^2 * ∑ a, fields T ε p a ^ 4 := by
  simp only [dot,W,← Finset.sum_neg_distrib,← Finset.sum_add_distrib,Finset.mul_sum,
    ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro a _
  have hn : den T p a ≠ 0 := by linarith [hc.denom p hp a]
  simp only [Y,dfield hc p hp,fields]
  field_simp
  linear_combination normD T p a

theorem scalar (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (hε : ε ≠ 0) :
    potential 0 (seedU T ε) (seedL T ε) p = P₀ T ε (fields T ε p) := by
  let u := seedU T ε
  let M : Form := fun i j => u p * hess 0 u p i j - 3 * d i u p * d j u p
  have identity : potential 0 u (seedL T ε) p =
      (∑ i, ∑ j, gi 1 0 i j p * M i j) - u p * seedL T ε p := by
    unfold potential box gradSq
    simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    unfold M; ring
  rw [identity,tr]
  simp only [M,u,energy hc p hp]
  have h0 : met 0 p 0 0 = -1 := by norm_num [met,g,e,Pi.single_apply]
  have h1 : met 0 p 1 1 = 1 := by norm_num [met,g,e,Pi.single_apply]
  have h2 : met 0 p 2 2 = 1 := by norm_num [met,g,e,Pi.single_apply]
  have h3 : met 0 p 3 3 = 1 := by norm_num [met,g,e,Pi.single_apply]
  rw [h0,h1,h2,h3,P₀]
  simp only [seedL,div_eq_mul_inv,mul_inv_rev,← inv_pow,usq hc p hp]
  have t := traceY hc p hp hε
  unfold W at t ⊢
  linear_combination (seedU T ε p ^ 4 / 2) * t

end SeedCalc

theorem seed_id {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hc : ChartFacts T ε) :
    SeedId T ε := by
  exact ⟨SeedCalc.spatial hc, fun p hp => SeedCalc.scalar hc p hp hε.1.ne', seed_strict hc⟩



section BoundLemmas
variable {T μ : ℝ} {ρ f h : Fn}
theorem uniform_const (T a : ℝ) : Uniform T (fun _ => a) := by
  exact ⟨|a|, abs_nonneg _, fun _ _ => by simp⟩
theorem Bound.congr (hf : Bound T ρ f) (he : ∀ p ∈ J T, f p = h p) : Bound T ρ h := by
  obtain ⟨C, hC, hCf⟩ := hf
  exact ⟨C, hC, fun p hp => (he p hp) ▸ hCf p hp⟩
theorem Bound.add (hf : Bound T ρ f) (hh : Bound T ρ h) : Bound T ρ (fun p => f p + h p) := by
  obtain ⟨C, hC, hCf⟩ := hf
  obtain ⟨D, hD, hDh⟩ := hh
  refine ⟨C + D, add_nonneg hC hD, fun p hp => ?_⟩
  rw [add_mul]
  exact (abs_add_le _ _).trans (add_le_add (hCf p hp) (hDh p hp))
theorem Bound.sub (hf : Bound T ρ f) (hh : Bound T ρ h) : Bound T ρ (fun p => f p - h p) := by
  obtain ⟨C, hC, hCf⟩ := hf
  obtain ⟨D, hD, hDh⟩ := hh
  refine ⟨C + D, add_nonneg hC hD, fun p hp => ?_⟩
  rw [add_mul]
  exact (abs_sub _ _).trans (add_le_add (hCf p hp) (hDh p hp))
theorem Bound.mul (hf : Bound T ρ f) (hh : Uniform T h) : Bound T ρ (fun p => f p * h p) := by
  obtain ⟨C, hC, hCf⟩ := hf
  obtain ⟨D, hD, hDh⟩ := hh
  refine ⟨C * D, mul_nonneg hC hD, fun p hp => ?_⟩
  rw [abs_mul, mul_right_comm C D]
  exact mul_le_mul (hCf p hp) (by simpa using hDh p hp) (abs_nonneg _)
    ((abs_nonneg _).trans (hCf p hp))
theorem Bound.sum {α : Type} [Fintype α] {a : α → Fn} (ha : ∀ i, Bound T ρ (a i)) :
    Bound T ρ (fun p => ∑ i, a i p) := by
  unfold Bound at ha
  choose C hC hm using ha
  refine ⟨∑ i, C i, Finset.sum_nonneg (fun i _ => hC i), fun p hp => ?_⟩
  rw [Finset.sum_mul]
  exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => hm i p hp)
theorem Bound.uniform (hf : Sharp T μ f) (hμ : 0 < μ) : Uniform T f := by
  obtain ⟨C, hC, hCf⟩ := hf
  refine ⟨C, hC, fun p hp => (hCf p hp).trans (mul_le_mul_of_nonneg_left ?_ hC)⟩
  exact Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hμ.le)
    (Real.sqrt_nonneg _))
end BoundLemmas

namespace SeedControl
open SeedCalc

theorem den_linear {T ε : ℝ} (hT : 0 < T) (hc : ChartFacts T ε)
    (p : E) (hp : p ∈ J T) (a i : I) : |D T a i p| ≤ (4*T+6) * den T p a := by
  have hd := hc.denom p hp a
  have hC : 1 ≤ 4*T+6 := by linarith
  by_cases hi : i = 0
  · subst i
    have h0 : D T a 0 p = -2 * (p 0 + (T+2)) := by
      by_cases ha : a = 0 <;> simp [D, e, ha] <;> ring
    rw [h0]
    apply le_trans (b := 4*T+6)
    · change |p 0| < T + 1 at hp
      obtain ⟨hl, hr⟩ := abs_lt.mp hp
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    · exact le_mul_of_one_le_right (by linarith) (by linarith)
  have h0 : e i 0 = 0 := by simp [e, Ne.symm hi]
  have hr : radiusSq (e i) = 1 := by
    fin_cases i <;> first | exact (hi rfl).elim | norm_num [radiusSq, e, Pi.single_apply]
  have ht (t : ℝ) (ht : t^2 = 1) : 2 < den T p a + t * D T a i p + 1 := by
    have hmem : p + t • e i ∈ J T := by
      change |(p + t • e i) 0| < T + 1
      simpa [h0] using (show |p 0| < T + 1 from hp)
    have h := hc.denom _ hmem a
    convert h using 1
    conv_lhs => rhs; rw [← ht, ← mul_one (t^2), ← hr]
    simp only [den, D, radiusSq, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h0]
    split <;> ring
  apply le_trans (b := den T p a)
  · exact abs_le.mpr ⟨by linarith [ht 1 (by norm_num)], by linarith [ht (-1) (by norm_num)]⟩
  · exact le_mul_of_one_le_left (by linarith) hC

end SeedControl

theorem seed_bounds {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hc : ChartFacts T ε) :
    SeedBounds T ε := by
  have hden (a : I) : Uniform T (fun p => (den T p a)⁻¹) := by
    refine ⟨1, by norm_num, fun p hp => ?_⟩
    have hd : 1 ≤ den T p a := by linarith [hc.denom p hp a]
    rw [one_mul, abs_of_pos (inv_pos.mpr (by linarith : 0 < den T p a))]
    exact inv_le_one_of_one_le₀ hd
  have hu : Uniform T (seedU T ε) := by
    refine ⟨2, by norm_num, fun p hp => ?_⟩
    rw [mul_one, abs_of_nonneg (le_trans zero_le_one (hc.lower p hp))]
    have hs : 1/2 ≤ Real.sqrt (B (fields T ε p)) :=
      Real.le_sqrt_of_sq_le (by linarith [hc.localB p hp])
    exact (inv_le_iff_one_le_mul₀ (by linarith : 0 < Real.sqrt (B (fields T ε p)))).mpr
      (by linarith)
  have cube {f : Fn} (h : Uniform T f) : Uniform T (fun p => f p ^ 3) :=
    ((h.mul h).mul h).congr (fun p _ => by ring)
  refine ⟨hu, fun i => ?_, ?_⟩
  · have hy (a : I) : Uniform T (fun p => fields T ε p a) := by
      simpa only [fields, div_eq_mul_inv] using (uniform_const T ε).mul (hden a)
    have hdy (a : I) : Uniform T (fun p => fderiv ℝ (fields T ε) p (e i) a) := by
      refine ⟨4*T+6, by positivity, fun p hp => ?_⟩
      have hd : 1 ≤ den T p a := by linarith [hc.denom p hp a]
      have hd' : 0 < den T p a := by linarith
      dsimp only
      rw [SeedCalc.dfield hc p hp i a, mul_one, abs_mul, abs_mul, abs_neg,
        abs_of_pos hε.1, abs_of_nonneg (sq_nonneg _), inv_pow, ← div_eq_mul_inv,
        div_mul_eq_mul_div, div_le_iff₀ (sq_pos_of_pos hd')]
      calc
        ε * |SeedCalc.D T a i p| ≤ |SeedCalc.D T a i p| :=
          mul_le_of_le_one_left (abs_nonneg _) hε.2
        _ ≤ (4*T+6) * den T p a := SeedControl.den_linear hT hc p hp a i
        _ ≤ (4*T+6) * den T p a ^ 2 :=
          mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)
    have hdot : Uniform T (fun p => dot (fields T ε p) (fderiv ℝ (fields T ε) p (e i))) :=
      Bound.sum (fun a => (hy a).mul (hdy a))
    exact (((cube hu).mul (uniform_const T (6:ℝ)⁻¹)).mul hdot).congr
      (fun p hp => by rw [SeedCalc.du hc p hp i, div_eq_mul_inv])
  · exact (((uniform_const T (2/3)).mul (cube hu)).mul (uniform_const T (ε^2))).mul
      (Bound.sum (fun a => cube (hden a)))



namespace WallJets

variable {T μ : ℝ} {b f h : Fn}

-- Polynomials in wall jets with no constant term.
inductive Term (b : Fn) : Fn → Prop
  | basic (w : List I) : Term b (jet w b)
  | add {f h : Fn} : Term b f → Term b h → Term b (fun p => f p + h p)
  | mul {f h : Fn} : Term b f → Term b h → Term b (fun p => f p * h p)
  | scale (a : ℝ) {f : Fn} : Term b f → Term b (fun p => a * f p)

theorem Term.sub (hf : Term b f) (hh : Term b h) : Term b (fun p => f p - h p) := by
  simpa only [neg_one_mul, sub_eq_add_neg] using hf.add (hh.scale (-1))

theorem Term.sum {a : I → Fn} (ha : ∀ i, Term b (a i)) : Term b (fun p => ∑ i, a i p) := by
  simpa only [Fin.sum_univ_four] using (((ha 0).add (ha 1)).add (ha 2)).add (ha 3)

theorem Term.smooth (hf : Term b f) (hb : ContDiff ℝ ∞ b) : ContDiff ℝ ∞ f := by
  induction hf with
  | basic w =>
    induction w with
    | nil => exact hb
    | cons i w ih => exact (ih.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const
  | add _ _ ih ik => exact ih.add ik
  | mul _ _ ih ik => exact ih.mul ik
  | scale a _ ih => exact contDiff_const.mul ih

theorem Term.dv (hf : Term b f) (hb : ContDiff ℝ ∞ b) (i : I) : Term b (d i f) := by
  induction hf with
  | basic w => exact Term.basic (i :: w)
  | @add f h hf hh ih ik =>
    convert ih.add ik using 1
    funext p
    change fderiv ℝ (f + h) p (e i) = _
    rw [fderiv_add ((hf.smooth hb).differentiable (by simp) p)
      ((hh.smooth hb).differentiable (by simp) p)]
    rfl
  | @mul f h hf hh ih ik =>
    convert (hf.mul ik).add (hh.mul ih) using 1
    funext p
    change fderiv ℝ (f * h) p (e i) = _
    rw [fderiv_mul ((hf.smooth hb).differentiable (by simp) p)
      ((hh.smooth hb).differentiable (by simp) p)]
    rfl
  | scale a hf ih =>
    convert ih.scale a using 1
    funext p
    unfold d
    rw [fderiv_const_mul ((hf.smooth hb).differentiable (by simp) p)]
    rfl

theorem Term.sharp (hf : Term b f) (hμ : 0 < μ) (hb : Wall T μ b) : Sharp T μ f := by
  induction hf with
  | basic w =>
    obtain ⟨C, hC⟩ := hb.decay w
    refine ⟨|C|, abs_nonneg _, fun p hp => (hC p hp).trans ?_⟩
    exact mul_le_mul_of_nonneg_right (le_abs_self _) (Real.exp_pos _).le
  | add _ _ ih ik => exact ih.add ik
  | mul _ _ ih ik => exact ih.mul (ik.uniform hμ)
  | scale a _ ih => simpa only [mul_comm _ a] using ih.mul (uniform_const T a)

theorem Term.rapid (hf : Term b f) (hμ : 0 < μ) (hb : Wall T μ b) : Rapid T μ f := by
  refine ⟨fun _ _ => (hf.smooth hb.smooth).contDiffAt, fun w => ?_⟩
  have hw : Term b (jet w f) := by
    induction w with
    | nil => exact hf
    | cons i w ih => exact ih.dv hb.smooth i
  obtain ⟨C, hC, h⟩ := hw.sharp hμ hb
  refine ⟨0, C, hC, fun p hp => ?_⟩
  simpa only [pow_zero, mul_one, abs_of_pos (show 0 < weight μ p from Real.exp_pos _)] using h p hp

theorem Term.off (hf : Term b f) (hb : Wall T μ b) : ∀ p : E, p 0 < 0 → f p = 0 := by
  induction hf with
  | basic w =>
    induction w with
    | nil => exact fun p hp => hb.off p hp.le
    | cons i w ih =>
      intro p hp
      have he : jet w b =ᶠ[𝓝 p] (fun _ => 0) := by
        filter_upwards [(isOpen_lt (continuous_apply (0 : I)) continuous_const).mem_nhds hp]
          with q hq using ih q hq
      rw [jet, d, he.fderiv_eq, fderiv_fun_const]
      rfl
  | add _ _ ih ik => intro p hp; simp [ih p hp, ik p hp]
  | mul _ _ ih ik => intro p hp; simp [ih p hp]
  | scale a _ ih => intro p hp; simp [ih p hp]

theorem shift (b : Fn) : Term b b := Term.basic []

theorem metric (b : Fn) (i j : I) : Term b (fun p => met b p i j - met 0 p i j) := by
  have hb := shift b
  convert (hb.scale (-(e i 1 * e j 0 + e i 0 * e j 1))).add
    ((hb.mul hb).scale (e i 0 * e j 0)) using 1
  funext p
  simp only [met, g, Pi.zero_apply, Pi.one_apply]
  ring

theorem inverse (b : Fn) (i j : I) : Term b (fun p => gi 1 b i j p - gi 1 0 i j p) := by
  have hb := shift b
  convert (hb.scale (-(e i 1 * e j 0 + e i 0 * e j 1))).sub
    ((hb.mul hb).scale (e i 1 * e j 1)) using 1
  funext p
  simp only [gi, Pi.zero_apply, Pi.one_apply]
  ring

theorem dg (hb : ContDiff ℝ ∞ b) (i j k : I) : Term b (d i (g 1 b j k)) := by
  convert (metric b j k).dv hb i using 1
  funext p
  unfold d met
  let a := g 1 0 j k p
  change _ = fderiv ℝ (fun y => g 1 b j k y - a) p (e i)
  rw [fderiv_sub_const]

theorem conn (hb : ContDiff ℝ ∞ b) (k i j : I) : Term b (gamma 1 b k i j) := by
  unfold gamma
  simp only [div_eq_inv_mul]
  apply Term.scale
  apply Term.sum
  intro l
  have hf := ((dg hb i j l).add (dg hb j i l)).sub (dg hb l i j)
  convert ((inverse b k l).mul hf).add (hf.scale (gi 1 0 k l 0)) using 1
  funext p
  change _ = (gi 1 b k l p - gi 1 0 k l p) * _ + gi 1 0 k l p * _
  ring

theorem ricci (hb : ContDiff ℝ ∞ b) (i j : I) : Term b (ric 1 b i j) := by
  unfold ric
  apply Term.sum
  intro k
  apply Term.add (((conn hb k i j).dv hb k).sub ((conn hb k i k).dv hb j))
  apply Term.sum
  intro l
  exact ((conn hb k k l).mul (conn hb l i j)).sub ((conn hb k j l).mul (conn hb l i k))

end WallJets

theorem wall_bounds {T μ : ℝ} {b : Fn} (hμ : 0 < μ) (hb : Wall T μ b) :
    WallBounds T μ b := by
  refine ⟨(WallJets.shift b).sharp hμ hb, fun i j => (WallJets.metric b i j).sharp hμ hb,
    fun i j => (WallJets.inverse b i j).sharp hμ hb,
    fun k i j => (WallJets.conn hb.smooth k i j).sharp hμ hb,
    fun i j => (WallJets.ricci hb.smooth i j).sharp hμ hb, ?_⟩
  exact fun p hp i j => ⟨sub_eq_zero.mp ((WallJets.metric b i j).off hb p hp),
    (WallJets.ricci hb.smooth i j).off hb p hp,
    fun k => (WallJets.conn hb.smooth k i j).off hb p hp⟩

theorem wall_rapid {T μ : ℝ} {b : Fn} (hμ : 0 < μ) (hb : Wall T μ b) :
    WallRapid T μ b := by
  exact ⟨(WallJets.shift b).rapid hμ hb, fun i j => (WallJets.metric b i j).rapid hμ hb,
    fun i j => (WallJets.inverse b i j).rapid hμ hb,
    fun k i j => (WallJets.conn hb.smooth k i j).rapid hμ hb,
    fun i j => (WallJets.ricci hb.smooth i j).rapid hμ hb⟩


namespace WeightCalc

def R (p : E) := Real.sqrt (1 + radiusSq p)

theorem radNN (p : E) : 0 ≤ radiusSq p := by
  unfold radiusSq
  positivity

theorem oneR (p : E) : 1 ≤ R p := Real.one_le_sqrt.mpr (le_add_of_nonneg_right (radNN p))

theorem posR (p : E) : 0 < R p := zero_lt_one.trans_le (oneR p)

theorem polyR (T : ℝ) : Poly T R := by
  have h (i : I) : Poly T (fun p => p i ^ 2) := by
    simpa only [pow_two] using (poly_coord T i).mul (poly_coord T i)
  exact ((poly_const T 1).add (((h 1).add (h 2)).add (h 3))).sqrt zero_lt_one
    (fun p _ => le_add_of_nonneg_right (radNN p))

theorem diffR (p : E) : DifferentiableAt ℝ R p := by
  have h : 0 < 1 + radiusSq p := zero_lt_one.trans_le (le_add_of_nonneg_right (radNN p))
  unfold R
  apply DifferentiableAt.sqrt (f := fun x => 1 + radiusSq x) _ h.ne'
  unfold radiusSq
  fun_prop

def M (μ : ℝ) (i : I) (p : E) := -μ * d i R p

theorem dW (μ : ℝ) (i : I) : d i (weight μ) = fun p => weight μ p * M μ i p := by
  funext p
  change fderiv ℝ (fun x => Real.exp (-μ * R x)) p (e i) = _
  rw [fderiv_exp ((diffR p).const_mul (-μ)), fderiv_const_mul (diffR p)]
  rfl

theorem smoothW (T μ : ℝ) : Smooth T (weight μ) := fun p hp =>
  (((poly_const T (-μ)).mul (polyR T)).1 p hp).exp

theorem polyM (T μ : ℝ) (i : I) : Poly T (M μ i) :=
  (poly_const T (-μ)).mul ((polyR T).d i)

theorem dprod {f g : Fn} {p : E} (hf : DifferentiableAt ℝ f p)
    (hg : DifferentiableAt ℝ g p) (i : I) :
    d i (fun x => f x * g x) p = f p * d i g p + g p * d i f p := by
  unfold d
  rw [fderiv_fun_mul hf hg]
  rfl

theorem factor (T μ : ℝ) (w : List I) :
    ∃ f, Poly T f ∧ ∀ p ∈ J T, jet w (weight μ) p = weight μ p * f p := by
  induction w with
  | nil => exact ⟨_, poly_const T 1, fun _ _ => (mul_one _).symm⟩
  | cons i w ih =>
    obtain ⟨f, hf, he⟩ := ih
    refine ⟨_, (hf.d i).add (hf.mul (polyM T μ i)), ?_⟩
    intro p hp
    have ho : IsOpen (J T) := isOpen_lt (continuous_apply (0 : I)).abs continuous_const
    have hl : jet w (weight μ) =ᶠ[𝓝 p] fun x => weight μ x * f x :=
      (ho.eventually_mem hp).mono he
    have hd : d i (jet w (weight μ)) p = d i (fun x => weight μ x * f x) p :=
      DFunLike.congr_fun (hl.fderiv_eq (𝕜 := ℝ)) (e i)
    rw [jet, hd, dprod ((smoothW T μ p hp).differentiableAt (by simp))
      ((hf.1 p hp).differentiableAt (by simp)), dW]
    ring

end WeightCalc

open WeightCalc in
theorem weight_rapid (T μ : ℝ) (hμ : 0 < μ) : Rapid T μ (weight μ) := by
  refine ⟨smoothW T μ, fun w => ?_⟩
  obtain ⟨f, hf, he⟩ := factor T μ w
  obtain ⟨n, C, hC, h⟩ := hf.2 []
  refine ⟨n, C, hC, fun p hp => ?_⟩
  rw [he p hp, abs_mul, mul_comm]
  exact mul_le_mul_of_nonneg_right (by simpa only [jet, abs_one, mul_one] using h p hp) (abs_nonneg _)

namespace WeightCalc

def radial (i : I) (p : E) := p 1 * e i 1 + p 2 * e i 2 + p 3 * e i 3

theorem dR_mul (i : I) : (fun p => R p * d i R p) = radial i := by
  funext p
  have h (j : I) := (hasFDerivAt_apply (𝕜 := ℝ) j p).pow 2
  have hpos : 0 < 1 + radiusSq p := zero_lt_one.trans_le (le_add_of_nonneg_right (radNN p))
  have hd := ((hasFDerivAt_const (𝕜 := ℝ) (1 : ℝ) p).add
    (((h 1).add (h 2)).add (h 3))).sqrt hpos.ne'
  have hp := posR p
  have he : fderiv ℝ R p = _ := hd.fderiv
  unfold d radial
  rw [he]
  unfold R at hp ⊢
  simp only [smul_apply, add_apply,
    ContinuousLinearMap.proj_apply, smul_eq_mul,
    nsmul_eq_mul, Nat.cast_ofNat, Nat.reduceSub, pow_one, zero_add, radiusSq, Pi.add_apply] at hp ⊢
  field_simp

theorem dR_uniform (T : ℝ) (i : I) : Uniform T (d i R) := by
  refine ⟨1, zero_le_one, fun p _ => ?_⟩
  have h : |radial i p| ≤ R p := by
    fin_cases i
    · simpa [radial, e, Pi.single_apply] using (posR p).le
    all_goals
      norm_num [radial, e, Pi.single_apply, R, radiusSq]
      apply Real.abs_le_sqrt
      nlinarith [sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3)]
  rw [← dR_mul, abs_mul, abs_of_pos (posR p)] at h
  exact (mul_le_mul_iff_right₀ (posR p)).mp (by simpa only [mul_one] using h)

theorem ddR_uniform (T : ℝ) (i j : I) : Uniform T (d i (d j R)) := by
  have hi : Uniform T (fun p => (R p)⁻¹) := by
    refine ⟨1, zero_le_one, fun p _ => ?_⟩
    rw [abs_of_pos (inv_pos.mpr (posR p)), mul_one]
    exact inv_le_one_of_one_le₀ (oneR p)
  apply (((uniform_const T (radial j (e i))).sub
    ((dR_uniform T j).mul (dR_uniform T i))).mul hi).congr
  intro p hp
  have h (k : I) := (hasFDerivAt_apply (𝕜 := ℝ) k p).mul_const (e j k)
  have hrad : d i (radial j) p = radial j (e i) := by
    have he : fderiv ℝ (radial j) p = _ := (((h 1).add (h 2)).add (h 3)).fderiv
    unfold d
    rw [he]
    unfold radial
    simp only [smul_apply, add_apply,
      ContinuousLinearMap.proj_apply, smul_eq_mul]
    ring
  nth_rw 1 [← dR_mul] at hrad
  rw [dprod (diffR p) ((((polyR T).d j).1 p hp).differentiableAt (by simp))] at hrad
  rw [← hrad, add_sub_cancel_right, mul_comm (R p), mul_assoc, mul_inv_cancel₀ (posR p).ne', mul_one]

end WeightCalc

open WeightCalc in
theorem weight_sharp (T μ : ℝ) (hμ : 0 < μ) (i j : I) :
    Sharp T μ (d i (weight μ)) ∧ Sharp T μ (d i (d j (weight μ))) := by
  have hw : Sharp T μ (weight μ) := by
    refine ⟨1, zero_le_one, fun p _ => ?_⟩
    rw [one_mul, weight, abs_of_pos (Real.exp_pos _)]
  have hm (k : I) : Uniform T (M μ k) := (uniform_const T (-μ)).mul (dR_uniform T k)
  have hd : Uniform T (d i (M μ j)) := by
    apply ((uniform_const T (-μ)).mul (ddR_uniform T i j)).congr
    intro p hp
    change _ = fderiv ℝ (fun x => -μ * d j R x) p (e i)
    rw [fderiv_const_mul ((((polyR T).d j).1 p hp).differentiableAt (by simp))]
    rfl
  have hdw : Sharp T μ (d i (weight μ)) := by rw [dW]; exact hw.mul (hm i)
  refine ⟨hdw, ((hw.mul hd).add (hdw.mul (hm j))).congr ?_⟩
  intro p hp
  rw [dW μ j, dprod ((smoothW T μ p hp).differentiableAt (by simp))
    (((polyM T μ j).1 p hp).differentiableAt (by simp)), mul_comm (M μ j p)]

namespace WeightCalc

theorem decay {μ : ℝ} (hμ : 0 < μ) (k : ℕ) :
    ∃ A : ℝ, 0 ≤ A ∧ ∀ p, (1 + radiusSq p)^k * weight μ p ≤ A := by
  refine ⟨((2*k).factorial : ℝ) / μ^(2*k), by positivity, fun p => ?_⟩
  have hq : 0 < 1 + radiusSq p := zero_lt_one.trans_le (le_add_of_nonneg_right (radNN p))
  have he := Real.pow_div_factorial_le_exp (μ * R p) (mul_pos hμ (posR p)).le (2*k)
  rw [mul_pow, pow_mul (R p), show R p ^ 2 = 1 + radiusSq p from Real.sq_sqrt hq.le,
    div_le_iff₀ (by positivity)] at he
  change _ * Real.exp (-μ * R p) ≤ _
  rw [neg_mul, Real.exp_neg, ← div_eq_mul_inv, div_le_div_iff₀ (Real.exp_pos _) (by positivity)]
  simpa only [mul_comm] using he

end WeightCalc

open WeightCalc in
theorem rapid_at_fields {T ε μ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1)
    (hμ : 0 < μ) (hc : ChartFacts T ε) {f : Fn} (hf : Rapid T μ f) (n : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ J T, |f p| ≤ C * ‖fields T ε p‖ ^ n := by
  obtain ⟨m, C, hC, hb⟩ := hf.2 []
  obtain ⟨A, hA, hdec⟩ := decay hμ (m+n)
  have hc1 : 1 ≤ c T := by unfold c; linarith [sq_nonneg (2*T + 3)]
  have hc0 := zero_lt_one.trans_le hc1
  have hε0 := hε.1
  refine ⟨C * A * (c T / ε)^n, by positivity, fun p hp => ?_⟩
  have hd : 0 < den T p 0 := lt_trans (by norm_num) (hc.denom p hp 0)
  have hu : den T p 0 ≤ c T * (1 + radiusSq p) := by
    simp only [den, ↓reduceIte, add_zero]
    nlinarith [sq_nonneg (p 0 + (T+2)), mul_nonneg (sub_nonneg.mpr hc1) (radNN p)]
  have h0 : fields T ε p 0 ≤ ‖fields T ε p‖ :=
    (le_abs_self _).trans (by simpa only [Real.norm_eq_abs] using norm_le_pi_norm (fields T ε p) 0)
  have h1 : 1 ≤ (c T / ε) * (1 + radiusSq p) * ‖fields T ε p‖ := by
    have h2 : ε ≤ ‖fields T ε p‖ * den T p 0 := (div_le_iff₀ hd).mp h0
    have h3 := h2.trans (mul_le_mul_of_nonneg_left hu (norm_nonneg _))
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ hε0, one_mul, mul_comm]
    exact h3
  have hw : 0 < weight μ p := Real.exp_pos _
  have hb' : |f p| ≤ C * (1 + radiusSq p)^m * weight μ p := by
    simpa only [jet, abs_of_pos hw] using hb p hp
  have hq : 0 ≤ 1 + radiusSq p := add_nonneg zero_le_one (radNN p)
  calc
    |f p| ≤ C * (1 + radiusSq p)^m * weight μ p *
        ((c T / ε) * (1 + radiusSq p) * ‖fields T ε p‖)^n :=
      hb'.trans (le_mul_of_one_le_right (by positivity) (one_le_pow₀ h1))
    _ = C * ((1 + radiusSq p)^(m+n) * weight μ p) * (c T / ε)^n * ‖fields T ε p‖^n := by
      rw [pow_add, mul_pow, mul_pow]
      ring
    _ ≤ _ := by gcongr; exact hdec p


namespace BoostEst

variable {T μ ε : ℝ} {b : Fn}

theorem dot_nonneg (v : E) : 0 ≤ dot v v :=
  Finset.sum_nonneg fun _ _ => mul_self_nonneg _

theorem quadratic {F : Ten} (hf : ∀ i j, Sharp T μ (fun p => F p i j)) :
    ∃ C : ℝ, 0 ≤ C ∧ QBound T μ C F := by
  unfold Sharp Bound at hf
  choose c hc he using hf
  refine ⟨∑ i, ∑ j, c i j, Finset.sum_nonneg fun i _ =>
    Finset.sum_nonneg fun j _ => hc i j, ?_⟩
  intro p hp v
  have hv (i : I) : |v i| ^ 2 ≤ dot v v := by
    rw [sq_abs, sq]
    exact Finset.single_le_sum (f := fun k => v k * v k)
      (fun _ _ => mul_self_nonneg _) (Finset.mem_univ i)
  have hprod (i j : I) : |v i| * |v j| ≤ dot v v := by
    linarith only [hv i, hv j, sq_nonneg (|v i| - |v j|)]
  have hw : 0 < weight μ p := Real.exp_pos _
  unfold pair
  simp only [Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul, abs_mul, mul_assoc]
  exact mul_le_mul (he i j p hp) (hprod i j) (mul_nonneg (abs_nonneg _) (abs_nonneg _))
    (mul_nonneg (hc i j) hw.le)

theorem enlarge {F : Ten} {C D : ℝ} (hf : QBound T μ C F) (h : C ≤ D) :
    QBound T μ D F := by
  intro p hp v
  exact (hf p hp v).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right h (Real.exp_pos _).le) (dot_nonneg v))

theorem lower (h : Uniform T b) :
    ∃ m : ℝ, 0 < m ∧ ∀ p ∈ J T, ∀ v, m * dot v v ≤ pair (Nform b p) v v := by
  obtain ⟨D, hD, hb⟩ := h
  have hpos : 0 < 2 + 2 * D ^ 2 := by positivity
  refine ⟨1 / (2 + 2 * D ^ 2), one_div_pos.mpr hpos, ?_⟩
  intro p hp v
  have hN : pair (Nform b p) v v =
      v 0 ^ 2 + (v 1 - b p * v 0) ^ 2 + v 2 ^ 2 + v 3 ^ 2 := by
    norm_num [pair, Nform, met, g, Fin.sum_univ_four, e, Pi.single_apply]
    ring
  have hbp : b p ^ 2 ≤ D ^ 2 := sq_le_sq.mpr (by simpa [abs_of_nonneg hD] using hb p hp)
  rw [hN, one_div_mul_eq_div, div_le_iff₀ hpos, dot, Fin.sum_univ_four]
  linarith only [mul_le_mul_of_nonneg_right hbp (sq_nonneg (v 0)),
    sq_nonneg (v 1 - 2 * b p * v 0), sq_nonneg (v 0), sq_nonneg (v 2), sq_nonneg (v 3),
    sq_nonneg (D * (v 1 - b p * v 0)), sq_nonneg (D * v 2), sq_nonneg (D * v 3)]

theorem hess_diff (u : Fn) (b : Fn) (p : E) (i j : I) :
    hess b u p i j - hess 0 u p i j = -(∑ k, gamma 1 b k i j p * d k u p) := by
  have flat (k : I) : gamma 1 0 k i j p = 0 := by
    unfold gamma d g
    simp
  simp [hess, flat]

theorem err_sharp (hw : WallBounds T μ b) (hs : SeedBounds T ε) (i j : I) :
    Sharp T μ (fun p => err T ε b p i j) := by
  have hΓ := Bound.sum (a := fun k p => gamma 1 b k i j p * d k (seedU T ε) p)
    (fun k => (hw.conn k i j).mul (hs.du k))
  refine ((((hw.ricci i j).mul hs.u).sub (hΓ.mul (uniform_const T 2))).add
    ((hw.metric i j).mul hs.ell)).congr ?_
  intro p _
  dsimp only [err, curv]
  rw [hess_diff]
  ring

theorem rem0_sharp (hμ : 0 < μ) (hw : WallBounds T μ b) (hW : Uniform T (weight μ))
    (i j : I) : Sharp T μ (fun p => rem0 μ b p i j) := by
  have hΓ := Bound.sum (a := fun k p => gamma 1 b k i j p * d k (weight μ) p)
    (fun k => (hw.conn k i j).mul ((weight_sharp T μ hμ k k).1.uniform hμ))
  have hH := (weight_sharp T μ hμ i j).2.sub hΓ
  refine (((hw.ricci i j).mul hW).add (hH.mul (uniform_const T 2))).congr ?_
  intro p _
  dsimp only [rem0, curv, hess]
  ring

theorem rem1_sharp (hμ : 0 < μ) (hw : WallBounds T μ b) (hW : Uniform T (weight μ))
    (i j : I) : Sharp T μ (fun p => rem1 μ b p i j) := by
  have hx := (weight_sharp T μ hμ j i).1.mul (uniform_const T (e i 0))
  have hy := (weight_sharp T μ hμ i j).1.mul (uniform_const T (e j 0))
  refine (((hx.add hy).sub ((hw.conn 0 i j).mul hW)).mul (uniform_const T 2)).congr ?_
  intro p _
  dsimp only [rem1]
  ring

end BoostEst

theorem boost_bounds {T ε μ : ℝ} {b : Fn} (hμ : 0 < μ) (hw : WallBounds T μ b)
    (hs : SeedBounds T ε) :
    ∃ C m : ℝ, 0 ≤ C ∧ 0 < m ∧
      (∀ p ∈ J T, ∀ v, m * dot v v ≤ pair (Nform b p) v v) ∧
      QBound T μ C (err T ε b) ∧ QBound T μ C (rem0 μ b) ∧ QBound T μ C (rem1 μ b) ∧
      (∀ p ∈ J T, p 0 < 0 → err T ε b p = 0) := by
  have hw' : Sharp T μ (weight μ) := by
    refine ⟨1, zero_le_one, fun p _ => ?_⟩
    rw [abs_of_pos (show 0 < weight μ p from Real.exp_pos _), one_mul]
  have hW := hw'.uniform hμ
  obtain ⟨m, hm, hN⟩ := BoostEst.lower (hw.shift.uniform hμ)
  obtain ⟨a, ha, hE⟩ := BoostEst.quadratic (F := err T ε b) (BoostEst.err_sharp hw hs)
  obtain ⟨c, hc, hR⟩ := BoostEst.quadratic (F := rem0 μ b) (BoostEst.rem0_sharp hμ hw hW)
  obtain ⟨d, hd, hS⟩ := BoostEst.quadratic (F := rem1 μ b) (BoostEst.rem1_sharp hμ hw hW)
  refine ⟨a + c + d, m, by positivity, hm, hN, BoostEst.enlarge hE (by linarith),
    BoostEst.enlarge hR (by linarith), BoostEst.enlarge hS (by linarith), ?_⟩
  intro p _ ht
  funext i j
  obtain ⟨hg, hr, hΓ⟩ := hw.off p ht i j
  simp [err, curv, BoostEst.hess_diff, hg, hr, hΓ]


namespace ExpandAux

private theorem addD {p : E} {u w : Fn} (i : I) (hu : ContDiffAt ℝ ∞ u p)
    (hw : ContDiffAt ℝ ∞ w p) : d i (fun q => u q + w q) p = d i u p + d i w p := by
  unfold d
  rw [fderiv_fun_add (hu.differentiableAt (by simp)) (hw.differentiableAt (by simp))]
  rfl

private theorem smoothD {p : E} {u : Fn} (i : I) (hu : ContDiffAt ℝ ∞ u p) :
    ContDiffAt ℝ ∞ (d i u) p :=
  (hu.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

private theorem smoothProd {f : ℝ → ℝ} {w : Fn} (A : ℝ) (hf : ContDiff ℝ ∞ f)
    (hw : ContDiff ℝ ∞ w) : ContDiff ℝ ∞ (fun q : E => A * f (q 0) * w q) := by
  exact (contDiff_const.mul (hf.comp (contDiff_apply ℝ (fun _ : I => ℝ) 0))).mul hw

private theorem prodD {f : ℝ → ℝ} {w : Fn} (A : ℝ) (hf : ContDiff ℝ ∞ f)
    (hw : ContDiff ℝ ∞ w) (i : I) (p : E) :
    d i (fun q : E => A * f (q 0) * w q) p =
      A * e i 0 * deriv f (p 0) * w p + A * f (p 0) * d i w p := by
  have ht := ((hf.differentiable (by simp) (p 0)).hasDerivAt.comp_hasFDerivAt p
    (hasFDerivAt_apply (𝕜 := ℝ) 0 p))
  have h := ((ht.const_mul A).mul (hw.differentiable (by simp) p).hasFDerivAt).fderiv
  unfold d
  have hh := congrArg (fun D : E →L[ℝ] ℝ => D (e i)) h
  simp only [add_apply, smul_apply,
    ContinuousLinearMap.proj_apply, smul_eq_mul, Function.comp_apply] at hh
  exact hh.trans (by ring)

private theorem hessProd {f : ℝ → ℝ} {w : Fn} (A : ℝ) (hf : ContDiff ℝ ∞ f)
    (hw : ContDiff ℝ ∞ w) (b : Fn) (i j : I) (p : E) :
    hess b (fun q : E => A * f (q 0) * w q) p i j = A *
      (deriv (deriv f) (p 0) * w p * e i 0 * e j 0 + deriv f (p 0) *
      (-w p * gamma 1 b 0 i j p + e i 0 * d j w p + d i w p * e j 0) +
      f (p 0) * hess b w p i j) := by
  have hf' : ContDiff ℝ ∞ (deriv f) :=
    (contDiff_succ_iff_deriv (n := ∞)).mp (by simpa using hf) |>.2.2
  have hw' : ContDiff ℝ ∞ (d j w) := contDiff_iff_contDiffAt.mpr fun _ => smoothD j hw.contDiffAt
  unfold hess
  rw [funext (prodD A hf hw j), addD i (smoothProd (A * e j 0) hf' hw).contDiffAt
    (smoothProd A hf hw').contDiffAt, prodD _ hf' hw, prodD A hf hw']
  simp only [prodD A hf hw, mul_add, Finset.sum_add_distrib]
  have hc : ∑ k, gamma 1 b k i j p * (A * e k 0 * deriv f (p 0) * w p) =
      gamma 1 b 0 i j p * (A * deriv f (p 0) * w p) := by
    rw [Finset.sum_eq_single 0]
    · simp [e]
    · intro k _ hk
      simp [e, Pi.single_eq_of_ne (Ne.symm hk)]
    · simp
  rw [hc]
  rw [show (∑ k, gamma 1 b k i j p * (A * f (p 0) * d k w p)) =
      A * f (p 0) * ∑ k, gamma 1 b k i j p * d k w p from by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intros; ring]
  ring

private theorem hessAdd {T : ℝ} {u w : Fn} (hu : Smooth T u) (hw : ContDiff ℝ ∞ w)
    (b : Fn) (i j : I) (p : E) (hp : p ∈ J T) :
    hess b (fun q => u q + w q) p i j = hess b u p i j + hess b w p i j := by
  have ho : IsOpen (J T) := isOpen_lt (continuous_apply 0).abs continuous_const
  have he : d j (fun q => u q + w q) =ᶠ[𝓝 p] fun q => d j u q + d j w q := by
    filter_upwards [ho.mem_nhds hp] with q hq using addD j (hu q hq) hw.contDiffAt
  have he' : d i (d j (fun q => u q + w q)) p = d i (fun q => d j u q + d j w q) p := by
    unfold d at *
    rw [he.fderiv_eq]
  unfold hess
  rw [he', addD i (smoothD j (hu p hp)) (smoothD j hw.contDiffAt)]
  simp only [addD _ (hu p hp) hw.contDiffAt, mul_add, Finset.sum_add_distrib]
  ring

end ExpandAux

open ExpandAux in
set_option maxHeartbeats 800000 in
theorem boost_expand {T ε μ τ A L : ℝ} (b : Fn) (hc : ChartGrowth T ε) (hs : SeedId T ε)
    (p : E) (hp : p ∈ J T) (hu : 0 < scale T ε μ τ A L p) (v : E) :
    let u := scale T ε μ τ A L
    let ℓ := auxL T ε μ τ A L
    let f := boost τ L
    u p * pair (kineticForm b u ℓ p) v v =
      seedU T ε p * pair (seedS T ε p) v v + pair (err T ε b p) v v +
      A * (deriv (deriv f) (p 0) * weight μ p * pair (Nform b p) v v +
        deriv f (p 0) * pair (rem1 μ b p) v v + f (p 0) * pair (rem0 μ b p) v v) := by
  let f := boost τ L
  have hf := boost_smooth τ L
  have hw : ContDiff ℝ ∞ (weight μ) := by
    have hr : ContDiff ℝ ∞ (fun p : E => 1 + radiusSq p) := by
      unfold radiusSq
      fun_prop
    exact (contDiff_const.mul (hr.sqrt (by intro p; unfold radiusSq; positivity))).exp
  have he (i j : I) : scale T ε μ τ A L p *
      kineticForm b (scale T ε μ τ A L) (auxL T ε μ τ A L) p i j =
      seedU T ε p * seedS T ε p i j + err T ε b p i j +
      A * (deriv (deriv f) (p 0) * weight μ p * Nform b p i j +
        deriv f (p 0) * rem1 μ b p i j + f (p 0) * rem0 μ b p i j) := by
    unfold kineticForm
    rw [mul_add, mul_div_cancel₀ _ hu.ne', ← hs.spatial p hp i j]
    rw [show scale T ε μ τ A L = (fun q => seedU T ε q + A * boost τ L (q 0) * weight μ q) from rfl,
      hessAdd hc.u.1 (smoothProd A hf hw) b i j p hp, hessProd A hf hw]
    unfold auxL err rem0 rem1 Nform f
    ring
  dsimp only
  simp only [pair, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  simpa only [mul_assoc, add_mul, mul_add, f] using congrArg (fun x : ℝ => x * v i * v j) (he i j)


theorem select_boost {τ m C : ℝ} (hτ : τ < 0) (hm : 0 < m) (hC : 0 ≤ C) :
    ∃ A L : ℝ, 0 < A ∧ 2 ≤ L ∧ ∀ t : ℝ, let f := boost τ L
      (if t < 0 then 0 else C) ≤
        A * (m * deriv (deriv f) t - C * (f t + deriv f t)) := by
  let L := 2 + 2 * (C + 1) / m
  let A := C / Real.exp (1/τ) + 1
  have hL : 2 ≤ L := le_add_of_nonneg_right (by positivity)
  have hA : 0 < A := by unfold A; positivity
  have hmL : C + 1 ≤ m * (L / 2) := by
    unfold L
    field_simp
    nlinarith
  refine ⟨A, L, hA, hL, ?_⟩
  intro t
  let f := boost τ L
  obtain ⟨hf, hd, hdd, hlow⟩ := boost_est hτ hL t
  have hb : (C + 1) * (f t + deriv f t) ≤ m * deriv (deriv f) t := by
    apply (mul_le_mul_of_nonneg_right hmL (add_nonneg hf hd)).trans
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hdd hm.le
  apply le_trans (b := A * f t) _ (mul_le_mul_of_nonneg_left (by linarith only [hb, hd]) hA.le)
  split_ifs with ht
  · exact mul_nonneg hA.le hf
  · apply le_trans _ (mul_le_mul_of_nonneg_left (hlow (le_of_not_gt ht)) hA.le)
    unfold A
    rw [add_mul, div_mul_cancel₀ _ (Real.exp_pos _).ne', one_mul]
    exact le_add_of_nonneg_right (Real.exp_pos _).le

theorem fit_boost {T ε μ τ : ℝ} {b : Fn} (hμ : 0 < μ) (hτ : τ < 0) (hc : ChartFacts T ε)
    (hg : ChartGrowth T ε) (hs : SeedId T ε) (hw : WallBounds T μ b) (hB : SeedBounds T ε) :
    ∃ A L, Fits T ε μ τ A L b := by
  obtain ⟨C, m, hC, hm, hN, he, h0, h1, hoff⟩ := boost_bounds hμ hw hB
  obtain ⟨A, L, hA, hL, hchoice⟩ := select_boost hτ hm hC
  have hlow : ∀ p ∈ J T, 1 ≤ scale T ε μ τ A L p := by
    intro p hp
    exact (hc.lower p hp).trans (le_add_of_nonneg_right
      (mul_nonneg (mul_nonneg hA.le (boost_est hτ hL (p 0)).1) (Real.exp_pos _).le))
  refine ⟨A, L, hA, hL, hlow, ?_⟩
  intro p hp v hv
  have hu := lt_of_lt_of_le zero_lt_one (hlow p hp)
  apply pos_of_mul_pos_right _ hu.le
  rw [boost_expand b hg hs p hp hu v]
  have hseed := mul_pos (lt_of_lt_of_le zero_lt_one (hc.lower p hp)) (hs.strict p hp v hv)
  have hw0 : 0 ≤ weight μ p := (Real.exp_pos _).le
  have hdot : 0 ≤ dot v v := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  have herr : -((if p 0 < 0 then 0 else C) * (weight μ p * dot v v)) ≤
      pair (err T ε b p) v v := by
    split_ifs with ht
    · simp [hoff p hp ht, pair]
    · rw [← mul_assoc]
      exact neg_le_of_abs_le (he p hp v)
  obtain ⟨hf, hd, hdd, _⟩ := boost_est hτ hL (p 0)
  have hdd0 := le_trans (mul_nonneg (show 0 ≤ L / 2 by linarith) (add_nonneg hf hd)) hdd
  have hn := mul_le_mul_of_nonneg_left (hN p hp v) (mul_nonneg hdd0 hw0)
  have hr0 := mul_le_mul_of_nonneg_left (neg_le_of_abs_le (h0 p hp v)) hf
  have hr1 := mul_le_mul_of_nonneg_left (neg_le_of_abs_le (h1 p hp v)) hd
  have hrem := mul_le_mul_of_nonneg_left (add_le_add (add_le_add hn hr1) hr0) hA.le
  have hsel := mul_le_mul_of_nonneg_right (hchoice (p 0)) (mul_nonneg hw0 hdot)
  linarith only [hseed, herr, hrem, hsel]



namespace Corrections

private def Delta (T μ : ℝ) (f g : Fn) :=
  Poly T g ∧ Rapid T μ (fun p => f p - g p)

variable {T μ : ℝ} {f g h k : Fn}

private theorem Delta.const (T μ a : ℝ) : Delta T μ (fun _ => a) (fun _ => a) :=
  ⟨poly_const T a, (Growth.zero T (weight μ)).congr (fun _ _ => (sub_self a).symm)⟩

private theorem Delta.poly (hf : Delta T μ f g) (hμ : 0 < μ) : Poly T f :=
  ((hf.2.poly hμ).add hf.1).congr (fun _ _ => sub_add_cancel _ _)

private theorem Delta.add (hf : Delta T μ f g) (hh : Delta T μ h k) :
    Delta T μ (fun p => f p + h p) (fun p => g p + k p) :=
  ⟨hf.1.add hh.1, (hf.2.add hh.2).congr (by intros; ring)⟩

private theorem Delta.sub (hf : Delta T μ f g) (hh : Delta T μ h k) :
    Delta T μ (fun p => f p - h p) (fun p => g p - k p) :=
  ⟨hf.1.sub hh.1, (hf.2.sub hh.2).congr (by intros; ring)⟩

private theorem Delta.mul (hf : Delta T μ f g) (hh : Delta T μ h k) (hμ : 0 < μ) :
    Delta T μ (fun p => f p * h p) (fun p => g p * k p) :=
  ⟨hf.1.mul hh.1,
    ((hf.2.mul (hh.poly hμ)).add (hh.2.mul hf.1)).congr (by intros; ring)⟩

private theorem Delta.inv (hf : Delta T μ f g) (hμ : 0 < μ)
    (hl : ∀ p ∈ J T, 1 ≤ f p) (hk : ∀ p ∈ J T, 1 ≤ g p) :
    Delta T μ (fun p => (f p)⁻¹) (fun p => (g p)⁻¹) := by
  have hi := hf.1.inv zero_lt_one hk
  refine ⟨hi, (hf.2.mul (((hf.poly hμ).inv zero_lt_one hl).mul hi |>.mul
    (poly_const T (-1)))).congr ?_⟩
  intro p hp
  have h1 := (zero_lt_one.trans_le (hl p hp)).ne'
  have h2 := (zero_lt_one.trans_le (hk p hp)).ne'
  field_simp
  ring

private theorem Delta.d (hf : Delta T μ f g) (hμ : 0 < μ) (i : I) :
    Delta T μ (d i f) (d i g) := by
  refine ⟨hf.1.d i, (hf.2.d i).congr ?_⟩
  intro p hp
  unfold InverseWall.d
  rw [fderiv_fun_sub (((hf.poly hμ).1 p hp).differentiableAt (by simp))
    ((hf.1.1 p hp).differentiableAt (by simp))]
  rfl

private theorem Delta.sum {a b : I → Fn} (ha : ∀ i, Delta T μ (a i) (b i)) :
    Delta T μ (fun p => ∑ i, a i p) (fun p => ∑ i, b i p) := by
  refine ⟨Growth.sum (fun i => (ha i).1), ?_⟩
  simp only [← Finset.sum_sub_distrib]
  exact Growth.sum (a := fun i p => a i p - b i p) (fun i => (ha i).2)

private theorem flat (i j k : I) (p : E) : gamma 1 0 k i j p = 0 := by
  unfold gamma d g
  simp [fderiv_fun_const]

variable {b : Fn}

private theorem conn (hw : WallRapid T μ b) (k i j : I) :
    Delta T μ (gamma 1 b k i j) (gamma 1 0 k i j) := by
  refine ⟨(poly_const T 0).congr (fun p _ => (flat i j k p).symm),
    (hw.conn k i j).congr ?_⟩
  intro p _
  rw [flat, sub_zero]

private theorem dhess (hw : WallRapid T μ b) (hμ : 0 < μ) (hf : Delta T μ f g) (i j : I) :
    Delta T μ (fun p => hess b f p i j) (fun p => hess 0 g p i j) :=
  ((hf.d hμ j).d hμ i).sub (Delta.sum fun k => (conn hw k i j).mul (hf.d hμ k) hμ)

private theorem dpotential {ε : ℝ} (hw : WallRapid T μ b) (hμ : 0 < μ)
    (hs : SeedId T ε) (hu : Delta T μ f (seedU T ε)) (hl : Delta T μ h (seedL T ε)) :
    Rapid T μ (diffP T ε (potential b f h)) := by
  have hi (i j : I) : Delta T μ (gi 1 b i j) (gi 1 0 i j) :=
    ⟨poly_const T (gi 1 0 i j 0), hw.inverse i j⟩
  have hb : Delta T μ (box b f) (box 0 (seedU T ε)) :=
    Delta.sum fun i => Delta.sum fun j => (hi i j).mul (dhess hw hμ hu i j) hμ
  have hg : Delta T μ (gradSq b f) (gradSq 0 (seedU T ε)) :=
    Delta.sum fun i => Delta.sum fun j =>
      ((hi i j).mul (hu.d hμ i) hμ).mul (hu.d hμ j) hμ
  have hv : Delta T μ (potential b f h) (potential 0 (seedU T ε) (seedL T ε)) :=
    ((hu.mul hb hμ).sub ((Delta.const T μ 3).mul hg hμ)).sub (hu.mul hl hμ)
  exact hv.2.congr fun p hp => congrArg (fun x => potential b f h p - x) (hs.scalar p hp)

private theorem dkinetic {ε : ℝ} (hw : WallRapid T μ b) (hμ : 0 < μ)
    (hc : ChartFacts T ε) (hs : SeedId T ε) (hu : Delta T μ f (seedU T ε))
    (hl : Delta T μ h (seedL T ε)) (hf : ∀ p ∈ J T, 1 ≤ f p) (i j : I) :
    Rapid T μ (fun p => kineticForm b f h p i j - seedS T ε p i j) := by
  have hm : Delta T μ (fun p => met b p i j) (fun p => met 0 p i j) :=
    ⟨poly_const T (met 0 0 i j), hw.metric i j⟩
  have hn := ((Delta.const T μ 2).mul (dhess hw hμ hu i j) hμ).add (hl.mul hm hμ)
  have hr := hn.mul (hu.inv hμ hf hc.lower) hμ
  refine ((hw.ricci i j).add hr.2).congr ?_
  intro p hp
  have h0 := (zero_lt_one.trans_le (hc.lower p hp)).ne'
  simp only [hs.spatial p hp i j]
  rw [mul_comm (seedU T ε p), mul_inv_cancel_right₀ h0]
  simp only [kineticForm, curv, div_eq_mul_inv, add_sub_assoc]

private theorem dpull {ε : ℝ} {M : Ten} (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hd : ∀ a c, Rapid T μ (fun p => M p a c - seedS T ε p a c)) (i j : I) :
    Rapid T μ (diffH T ε M i j) := by
  have hr : Rapid T μ (fun p => ∑ a, ∑ c, (M p a c - seedS T ε p a c) *
      K T ε p (e i) a * K T ε p (e j) c) :=
    Growth.sum fun a => Growth.sum fun c => ((hd a c).mul (hg.jac a i)).mul (hg.jac c j)
  refine hr.congr ?_
  intro p hp
  have he : pull (seedS T ε p) (K T ε p) i j = H₀ (fields T ε p) i j := by
    unfold seedS
    change pair (pull _ _) _ _ = _
    rw [pull_pair, hc.rev p hp, hc.rev p hp]
    simp [pair, e, Pi.single_apply]
  unfold diffH
  rw [← he]
  simp only [pull, pair, sub_mul, Finset.sum_sub_distrib]
end Corrections

open Corrections in
theorem corrections {T ε μ τ A L : ℝ} {b : Fn} (hμ : 0 < μ) (hc : ChartFacts T ε)
    (hg : ChartGrowth T ε) (hs : SeedId T ε) (hw : WallRapid T μ b)
    (hfit : Fits T ε μ τ A L b) :
    let u := scale T ε μ τ A L
    let ℓ := auxL T ε μ τ A L
    Fast T ε μ u (potential b u ℓ) (kineticForm b u ℓ) := by
  let u := scale T ε μ τ A L
  let ℓ := auxL T ε μ τ A L
  have ht (a : ℝ → ℝ) (ha : ContDiff ℝ ∞ a) :
      Rapid T μ (fun p => A * a (p 0) * weight μ p) :=
    ((weight_rapid T μ hμ).mul ((poly_const T A).mul (poly_time T ha))).congr
      (fun _ _ => mul_comm _ _)
  have hu : Delta T μ u (seedU T ε) := by
    refine ⟨hg.u, (ht _ (boost_smooth τ L)).congr ?_⟩
    intro p _
    change _ = seedU T ε p + _ - seedU T ε p
    rw [add_sub_cancel_left]
  have hl : Delta T μ ℓ (seedL T ε) := by
    have hb := (contDiff_infty_iff_deriv.mp (boost_smooth τ L)).2
    refine ⟨hg.ell, (ht _ (contDiff_infty_iff_deriv.mp hb).2).congr ?_⟩
    intro p _
    simp [ℓ, auxL]
  exact ⟨(hu.poly hμ).1, hu.2, dpotential hw hμ hs hu hl,
    dpull hc hg (dkinetic hw hμ hc hs hu hl hfit.lower)⟩


namespace TransportProof

variable {T ε μ : ℝ} {f : Fn}

private theorem face (hT : 0 < T) (hc : ChartFacts T ε) (f : Fn)
    (y : E) (hy : y ∉ chart T ε) (hy0 : y ≠ 0) :
    ∀ᶠ x in 𝓝 y, transport T ε f x = 0 := by
  by_contra hn
  have hnear : ∃ᶠ x in 𝓝 y, x ∈ chart T ε ∧ timeCut T (decode T ε x 0) ≠ 0 := by
    refine (not_eventually.mp hn).mono fun x hx => ?_
    unfold transport at hx
    by_cases h : x ∈ chart T ε
    · rw [indicator_of_mem h] at hx
      exact ⟨h, left_ne_zero_of_mul hx⟩
    exact (hx (indicator_of_notMem h _)).elim
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hy0
  have hiy : 0 < y i := lt_of_le_of_ne
    (ge_of_tendsto_of_frequently ((continuous_apply i).tendsto y)
      (hnear.mono fun _ hx => (hx.1.1 i).le)) (Ne.symm hi)
  have pos (j : I) : 0 < y j := by
    have h := le_of_tendsto_of_tendsto_of_frequently ((continuous_apply i).tendsto y)
      ((continuous_const.mul (continuous_apply j)).tendsto y)
      (hnear.mono fun x hx => hc.ratio x hx.1 i j)
    change y i ≤ 3 * y j at h
    linarith
  have hr : ContinuousAt (radicand T ε) y := by
    have hy' (j : I) : y j ≠ 0 := (pos j).ne'
    suffices ContDiffAt ℝ ∞ (radicand T ε) y from this.continuousAt
    unfold radicand radiusSq
    fun_prop (disch := exact hy' _)
  have hq : ∃ᶠ x in 𝓝 y, (5/4)^2 ≤ radicand T ε x ∧ radicand T ε x ≤ (2*T+11/4)^2 := by
    refine hnear.mono fun x hx => ?_
    have hcut := hx.2
    unfold timeCut at hcut
    have ha := mt Real.smoothTransition.zero_of_nonpos (left_ne_zero_of_mul hcut)
    have hb := mt Real.smoothTransition.zero_of_nonpos (right_ne_zero_of_mul hcut)
    have ht : decode T ε x 0 = Real.sqrt (radicand T ε x) - (T+2) := by
      simp [decode, radicand]
    have he := Real.sq_sqrt (le_trans zero_le_one hx.1.2.1.le)
    have hl : 5/4 ≤ Real.sqrt (radicand T ε x) := by linarith
    have hu : Real.sqrt (radicand T ε x) ≤ 2*T+11/4 := by linarith
    constructor <;> nlinarith
  apply hy
  refine ⟨pos, ?_, ?_⟩
  · linarith [ge_of_tendsto_of_frequently hr (hq.mono fun _ hx => hx.1)]
  · nlinarith [le_of_tendsto_of_frequently hr (hq.mono fun _ hx => hx.2)]

private theorem jet_step (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hf : Rapid T μ (f ∘ fields T ε)) :
    (∀ y ∈ chart T ε, DifferentiableAt ℝ f y) ∧
    ∀ i, Rapid T μ (d i f ∘ fields T ε) := by
  have hd (y : E) (hy : y ∈ chart T ε) : DifferentiableAt ℝ f y := by
    have hp := hf.1 _ (hc.target y hy)
    apply ((hp.comp y (hc.inverseSmooth y hy)).differentiableAt (by simp)).congr_of_eventuallyEq
    filter_upwards [hc.opened.mem_nhds hy] with z hz
    simp only [Function.comp_apply, hc.right z hz]
  refine ⟨hd, fun i => ?_⟩
  apply (Growth.sum (fun a => (hf.d a).mul (hg.jac a i))).congr
  intro p hp
  let v := K T ε p (e i)
  have hv : ∑ a, v a • e a = v := by
    funext a
    simp [e, Pi.single_apply]
  have he := congrArg (fderiv ℝ (f ∘ fields T ε) p) hv
  rw [map_sum] at he
  simp only [map_smul, smul_eq_mul, mul_comm (v _)] at he
  refine he.trans ?_
  rw [fderiv_comp p (hd _ (hc.source p hp)) ((hc.smooth p hp).differentiableAt (by simp)),
    ContinuousLinearMap.comp_apply, hc.rev p hp]
  rfl

private theorem jets_fast (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hf : Rapid T μ (f ∘ fields T ε)) (w : List I) : Rapid T μ (jet w f ∘ fields T ε) := by
  induction w with
  | nil => exact hf
  | cons i w ih => exact (jet_step hc hg ih).2 i

end TransportProof

open TransportProof in
theorem transport_smooth {T ε μ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hμ : 0 < μ)
    (hc : ChartFacts T ε) (hg : ChartGrowth T ε) {f : Fn} (hf : Rapid T μ f) :
    ContDiff ℝ ∞ (transport T ε f) ∧ (∀ w, jet w (transport T ε f) 0 = 0) ∧
    ∃ C : ℝ, 0 ≤ C ∧ ∀ y, |transport T ε f y| ≤ C * ‖y‖ ^ 5 := by
  let F : Fn := fun y => timeCut T (decode T ε y 0) * f (decode T ε y)
  have hcut : ContDiff ℝ ∞ (timeCut T) := by
    unfold timeCut
    exact (Real.smoothTransition.contDiff.comp (by fun_prop :
      ContDiff ℝ ∞ (fun t : ℝ => 4 * (T + 3 / 4 + t)))).mul
      (Real.smoothTransition.contDiff.comp (by fun_prop :
        ContDiff ℝ ∞ (fun t : ℝ => 4 * (T + 3 / 4 - t))))
  have hF : Rapid T μ (F ∘ fields T ε) := by
    apply (hf.mul (poly_time T hcut)).congr
    intro p hp
    simp only [F, Function.comp_apply, hc.left p hp, mul_comm]
  have hj (w : List I) := jets_fast hc hg hF w
  have hb (w : List I) (n : ℕ) :
      ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ chart T ε, |jet w F y| ≤ C * ‖y‖ ^ n := by
    obtain ⟨C, hC, h⟩ := rapid_at_fields hT hε hμ hc (hj w) n
    refine ⟨C, hC, fun y hy => ?_⟩
    simpa only [Function.comp_apply, hc.right y hy] using h _ (hc.target y hy)
  have hz : (0 : E) ∉ chart T ε := fun h => (lt_irrefl (0 : ℝ)) (h.1 0)
  obtain ⟨hs, he⟩ := removable hc.opened hz F (fun w => (jet_step hc hg (hj w)).1)
    (fun w => hb w 2) (face hT hc f)
  refine ⟨hs, fun w => ?_, ?_⟩
  · change jet w ((chart T ε).indicator F) 0 = 0
    rw [he, indicator_of_notMem hz]
  obtain ⟨C, hC, h⟩ := hb [] 5
  refine ⟨C, hC, fun y => ?_⟩
  change |(chart T ε).indicator F y| ≤ _
  by_cases hy : y ∈ chart T ε
  · rw [indicator_of_mem hy]
    exact h y hy
  rw [indicator_of_notMem hy, abs_zero]
  positivity


private theorem analytic_near : ∀ᶠ y in 𝓝 (0 : E), dot y y < 1 := by
  have h : Continuous (fun y : E => dot y y) := by unfold dot; fun_prop
  exact h.continuousAt.eventually (gt_mem_nhds (by simp [dot]))

private theorem analytic_jet {f g s : Fn} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (he : s =ᶠ[𝓝 (0 : E)] (fun y => f y - g y)) (w : List I) :
    ContDiff ℝ ∞ (jet w f) ∧ ContDiff ℝ ∞ (jet w g) ∧
    jet w s =ᶠ[𝓝 (0 : E)] (fun y => jet w f y - jet w g y) := by
  induction w with
  | nil => exact ⟨hf, hg, he⟩
  | cons i w ih =>
    obtain ⟨hF, hG, h⟩ := ih
    refine ⟨(hF.fderiv_right (by simp)).clm_apply contDiff_const,
      (hG.fderiv_right (by simp)).clm_apply contDiff_const, ?_⟩
    filter_upwards [h.fderiv (𝕜 := ℝ)] with y hy
    simp only [jet, d, hy, fderiv_fun_sub (hF.differentiable (by simp) y)
      (hG.differentiable (by simp) y), sub_apply]

private theorem analytic_extend {T ε : ℝ} (a : ℝ) {s f : Fn}
    (hs : ∀ y, 0 < B y → ContDiffAt ℝ ∞ s y)
    (ht : ContDiff ℝ ∞ (transport T ε f)) (hj : ∀ w, jet w (transport T ε f) 0 = 0) :
    ContDiff ℝ ∞ (extend T ε a s f) ∧ ∀ w, jet w (extend T ε a s f) 0 = jet w s 0 := by
  have hdot : ContDiff ℝ ∞ (fun y : E => dot y y) := by unfold dot; fun_prop
  have hcut : ContDiff ℝ ∞ targetCut :=
    Real.smoothTransition.contDiff.comp (contDiff_const.sub hdot)
  have he : ContDiff ℝ ∞ (extend T ε a s f) := by
    apply contDiff_iff_contDiffAt.mpr
    intro y
    by_cases h : 0 < B y
    · exact (contDiffAt_const.add (hcut.contDiffAt.mul ((hs y h).sub contDiffAt_const))).add
        ht.contDiffAt
    · have hy : 2 < dot y y := by unfold B at h; linarith
      refine (contDiffAt_const (c := a) |>.add (ht.contDiffAt (x := y))).congr_of_eventuallyEq ?_
      filter_upwards [hdot.continuous.continuousAt.eventually (lt_mem_nhds hy)] with z hz
      simp [extend, targetCut, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hz.le)]
  refine ⟨he, fun w => ?_⟩
  have h : s =ᶠ[𝓝 (0 : E)] (fun y => extend T ε a s f y - transport T ε f y) := by
    filter_upwards [analytic_near] with y hy
    rw [extend, targetCut, Real.smoothTransition.one_of_one_le (by linarith)]
    ring
  simpa only [hj w, sub_zero] using (analytic_jet he ht h w).2.2.eq_of_nhds.symm

private theorem analytic_norm (y : E) : ‖y‖ ^ 2 ≤ dot y y ∧ ‖y‖ ^ 4 ≤ ∑ i, y i ^ 4 := by
  obtain ⟨i, hi⟩ := Finite.exists_max (fun i => ‖y i‖)
  have h : ‖y‖ = |y i| := by
    rw [← Real.norm_eq_abs]
    exact le_antisymm ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr hi) (norm_le_pi_norm y i)
  rw [h, sq_abs, show |y i|^4 = y i^4 by rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul, sq_abs, pow_mul]]
  constructor
  · rw [sq]
    exact Finset.single_le_sum (f := fun j => y j * y j) (fun j _ => mul_self_nonneg _) (Finset.mem_univ i)
  · exact Finset.single_le_sum (f := fun j => y j ^ 4) (fun j _ => by positivity) (Finset.mem_univ i)

private theorem analytic_vacuum {T ε : ℝ} (hε : 0 < ε) {V : Fn} {C : ℝ}
    (hC : ∀ y, |transport T ε (diffP T ε V) y| ≤ C * ‖y‖ ^ 5) :
    ∀ᶠ y in 𝓝[≠] (0 : E), modelP T ε V y < 0 := by
  have hc : 0 < 2 * c T := by unfold c; positivity
  have hd : Continuous (fun y : E => C * ‖y‖ * (ε^2 * B y^2)) := by
    unfold B dot; fun_prop
  have hsmall : ∀ᶠ y in 𝓝 (0 : E), C * ‖y‖ * (ε^2 * B y^2) < 2 * c T :=
    hd.continuousAt.eventually (gt_mem_nhds (by simpa using hc))
  filter_upwards [self_mem_nhdsWithin, eventually_nhdsWithin_of_eventually_nhds analytic_near,
    eventually_nhdsWithin_of_eventually_nhds hsmall] with y hy hy1 hsm
  have hy0 : 0 < ‖y‖ := norm_pos_iff.mpr hy
  have hB : 0 < B y := by unfold B; linarith
  have hden : 0 < ε^2 * B y^2 := by positivity
  have hlt : C * ‖y‖^5 < (2 * c T * (∑ i, y i ^ 4)) / (ε^2 * B y^2) := by
    apply (lt_div_iff₀ hden).mpr
    calc
      _ = C * ‖y‖ * (ε^2 * B y^2) * ‖y‖^4 := by ring
      _ < 2 * c T * ‖y‖^4 := mul_lt_mul_of_pos_right hsm (by positivity)
      _ ≤ _ := mul_le_mul_of_nonneg_left (analytic_norm y).2 hc.le
  have ht := ((le_abs_self _).trans (hC y)).trans_lt hlt
  rw [modelP, extend, targetCut, Real.smoothTransition.one_of_one_le (by linarith), P₀]
  rw [neg_mul, neg_mul, neg_div]
  linarith only [ht]

theorem analytic_part {T ε μ : ℝ} {u V : Fn} {M : Ten} (hT : 0 < T)
    (hε : ε ∈ Ioc (0 : ℝ) 1) (hμ : 0 < μ) (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hf : Fast T ε μ u V M) :
    AnalyticPart T ε (modelU T ε u) (modelP T ε V) (modelH T ε M) := by
  have hB : ContDiff ℝ ∞ B := by unfold B dot; fun_prop
  have hε' := hε.1
  obtain ⟨tu, ju, _⟩ := transport_smooth hT hε hμ hc hg hf.uDelta
  obtain ⟨tp, jp, C, _, hC⟩ := transport_smooth hT hε hμ hc hg hf.pDelta
  have hu := analytic_extend 1 (s := U₀) (fun y hy =>
    (hB.contDiffAt.sqrt hy.ne').inv (Real.sqrt_pos.mpr hy).ne') tu ju
  have hp := analytic_extend 0 (s := P₀ T ε) (by
    intro y hy
    unfold P₀
    apply ContDiffAt.div
    · fun_prop
    · exact contDiffAt_const.mul (hB.contDiffAt.pow _)
    · positivity) tp jp
  have hh (i j : I) : ContDiff ℝ ∞ (fun y => modelH T ε M y i j) ∧
      ∀ w, jet w (fun y => modelH T ε M y i j) 0 = jet w (fun y => H₀ y i j) 0 := by
    obtain ⟨th, jh, _⟩ := transport_smooth hT hε hμ hc hg (hf.hDelta i j)
    refine analytic_extend (unitForm i j) (s := fun y => H₀ y i j) ?_ th jh
    intro y hy
    unfold H₀
    exact (contDiffAt_const.div hB.contDiffAt hy.ne').add
      (ContDiffAt.div (by fun_prop) (contDiffAt_const.mul (hB.contDiffAt.pow _)) (by positivity))
  refine ⟨hu.1, hp.1, contDiff_pi.mpr (fun i => contDiff_pi.mpr (fun j => (hh i j).1)),
    ⟨2, ?_⟩, analytic_vacuum hε' hC, fun w => ⟨hu.2 w, hp.2 w, fun i j => (hh i j).2 w⟩⟩
  intro y hy
  have hd : 2 ≤ dot y y := by nlinarith [(analytic_norm y).1]
  have hn : y ∉ chart T ε := fun h => by linarith [hc.small y h]
  have he (a : ℝ) (s f : Fn) : extend T ε a s f y = a := by
    simp [extend, targetCut, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hd),
      transport, Set.indicator_of_notMem hn]
  exact ⟨he _ _ _, he _ _ _, funext fun i => funext fun j => he _ _ _⟩


namespace WallBlend

private theorem dot_pos {v : E} (hv : v ≠ 0) : 0 < dot v v := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
  exact Finset.sum_pos' (fun j _ => mul_self_nonneg (v j))
    ⟨i, Finset.mem_univ _, mul_self_pos.mpr hi⟩

private theorem unit_sym (i j : I) : unitForm i j = unitForm j i := by
  simp [unitForm, e, Pi.single_apply, eq_comm]

private theorem unit_good : 1 ≤ (1 : ℝ) ∧ Sym unitForm ∧ Strict unitForm := by
  refine ⟨le_rfl, unit_sym, ?_⟩
  intro v hv
  simpa [pair, unitForm, e, Pi.single_apply, dot] using dot_pos hv

private theorem seed_good {y : E} (hy : dot y y < 2) :
    1 ≤ U₀ y ∧ Sym (H₀ y) ∧ Strict (H₀ y) := by
  have hB : 0 < B y := by unfold B; linarith
  have hn : 0 ≤ dot y y := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  refine ⟨(one_le_inv₀ (Real.sqrt_pos_of_pos hB)).2 (Real.sqrt_le_one.2 ?_), ?_, ?_⟩
  · unfold B
    linarith
  · intro i j
    simp only [H₀, unit_sym i j, mul_comm (y i) (y j)]
  · intro v hv
    have he : pair (H₀ y) v v = dot v v / B y + dot y v * dot y v / (6 * B y ^ 2) := by
      simp [pair, H₀, unitForm, e, dot, Fin.sum_univ_four, Pi.single_apply]
      ring
    rw [he]
    exact add_pos_of_pos_of_nonneg (div_pos (dot_pos hv) hB)
      (div_nonneg (mul_self_nonneg _) (by positivity))

private theorem mix {a b t : ℝ} {A B : Form}
    (ha : 1 ≤ a ∧ Sym A ∧ Strict A) (hb : 1 ≤ b ∧ Sym B ∧ Strict B)
    (ht : 0 ≤ t) (ht' : t ≤ 1) :
    1 ≤ a + t * (b - a) ∧ Sym (fun i j => A i j + t * (B i j - A i j)) ∧
      Strict (fun i j => A i j + t * (B i j - A i j)) := by
  refine ⟨?_, ?_, ?_⟩
  · nlinarith [mul_nonneg (sub_nonneg.mpr ht') (sub_nonneg.mpr ha.1),
      mul_nonneg ht (sub_nonneg.mpr hb.1)]
  · intro i j
    simp only [ha.2.1 i j, hb.2.1 i j]
  · intro v hv
    have he : pair (fun i j => A i j + t * (B i j - A i j)) v v =
        pair A v v + t * (pair B v v - pair A v v) := by
      simp only [pair, add_mul, mul_assoc, sub_mul, Finset.sum_add_distrib,
        Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [he]
    rcases ht'.eq_or_lt with ht1 | ht1
    · simpa [ht1] using hb.2.2 v hv
    · nlinarith [mul_pos (sub_pos.mpr ht1) (ha.2.2 v hv), mul_nonneg ht (hb.2.2 v hv).le]

private theorem pull_good {T ε : ℝ} (hc : ChartFacts T ε) {p : E} (hp : p ∈ J T)
    {M : Form} (hm : Sym M ∧ Strict M) :
    Sym (pull M (K T ε p)) ∧ Strict (pull M (K T ε p)) := by
  constructor
  · intro i j
    unfold pull pair
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [hm.1 b a]
    ring
  · intro v hv
    rw [pull_pair]
    apply hm.2
    intro he
    apply hv
    rw [← hc.rev p hp v, he, map_zero]

private theorem target_one {T ε : ℝ} (hc : ChartFacts T ε) {y : E} (hy : y ∈ chart T ε) :
    targetCut y = 1 := by
  apply Real.smoothTransition.one_of_one_le
  linarith [hc.small y hy]

end WallBlend

theorem blend_positive {T ε : ℝ} {u : Fn} {M : Ten} (hc : ChartFacts T ε)
    (hu : ∀ p ∈ J T, 1 ≤ u p) (hm : ∀ p ∈ J T, Sym (M p) ∧ Strict (M p)) :
    ∀ y, 1 ≤ modelU T ε u y ∧ Sym (modelH T ε M y) ∧ Strict (modelH T ε M y) := by
  intro y
  unfold modelH
  by_cases hy : y ∈ chart T ε
  · let p := decode T ε y
    have hp : p ∈ J T := hc.target y hy
    have ht : 0 ≤ timeCut T (p 0) :=
      mul_nonneg (Real.smoothTransition.nonneg _) (Real.smoothTransition.nonneg _)
    have ht' : timeCut T (p 0) ≤ 1 := by
      exact (mul_le_of_le_one_left (Real.smoothTransition.nonneg _)
        (Real.smoothTransition.le_one _)).trans (Real.smoothTransition.le_one _)
    have h := WallBlend.mix (WallBlend.seed_good (lt_trans (hc.small y hy) one_lt_two))
      ⟨hu p hp, WallBlend.pull_good hc hp (hm p hp)⟩ ht ht'
    simpa only [modelU, extend, transport, indicator_of_mem hy, diffU, seedU, Function.comp_apply,
      diffH, hc.right y hy, WallBlend.target_one hc hy, one_mul, add_sub_cancel, p] using h
  · simp only [modelU, extend, transport, indicator_of_notMem hy, add_zero]
    by_cases hs : dot y y < 2
    · exact WallBlend.mix (t := targetCut y) WallBlend.unit_good (WallBlend.seed_good hs)
        (Real.smoothTransition.nonneg _) (Real.smoothTransition.le_one _)
    · have ht : targetCut y = 0 := Real.smoothTransition.zero_of_nonpos (by linarith)
      simpa only [ht, zero_mul, add_zero] using WallBlend.unit_good

theorem restore {T ε : ℝ} (u V : Fn) (M : Ten) (hc : ChartFacts T ε) (p : E) (hp : p ∈ core T) :
    let Y := fields T ε
    modelU T ε u (Y p) = u p ∧ modelP T ε V (Y p) = V p ∧
      ∀ i j, pair (modelH T ε M (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e j)) = M p i j := by
  change |p 0| < T + 1/2 at hp
  have hp' : p ∈ J T := by change |p 0| < T + 1; linarith
  have hy := hc.source p hp'
  have ht : timeCut T (p 0) = 1 := by
    obtain ⟨h₁, h₂⟩ := abs_lt.mp hp
    unfold timeCut
    rw [Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ 4 * (T + 3/4 + p 0)),
      Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ 4 * (T + 3/4 - p 0)), one_mul]
  have hH : modelH T ε M (fields T ε p) = pull (M p) (K T ε p) := by
    funext i j
    simp only [modelH, extend, transport, indicator_of_mem hy, diffH, hc.left p hp',
      WallBlend.target_one hc hy, ht, one_mul, add_sub_cancel]
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · simp only [modelU, extend, transport, indicator_of_mem hy, diffU, seedU, Function.comp_apply, hc.left p hp',
      WallBlend.target_one hc hy, ht, one_mul, add_sub_cancel]
  · simp only [modelP, extend, transport, indicator_of_mem hy, diffP, hc.left p hp',
      WallBlend.target_one hc hy, ht, one_mul, add_sub_cancel]
  · intro i j
    rw [hH, pull_pair, hc.inv p hp', hc.inv p hp']
    simp [pair, e, Pi.single_apply]

-- ASSEMBLY
theorem finite_wall_realization {T ε μ τ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1)
    (hμ : 0 < μ) (hτ : τ ∈ Ioo (-T) 0) {b : E → ℝ} (hb : Wall T μ b) :
    ∃ (A L : ℝ) (U P : E → ℝ) (H : E → Form), 0 < A ∧ 0 < L ∧
      Regular T ε U P H ∧ ∀ p ∈ slab (T+1/2), Realizes T ε μ τ A L b U P H p := by
  have hc := chart_facts hT hε
  have hg := chart_growth hT hε hc
  have hs := seed_id hT hε hc
  obtain ⟨A, L, hfit⟩ := fit_boost hμ hτ.2 hc hg hs (wall_bounds hμ hb) (seed_bounds hT hε hc)
  let u := scale T ε μ τ A L
  let ℓ := auxL T ε μ τ A L
  let V := potential b u ℓ
  let M := kineticForm b u ℓ
  let Y := fields T ε
  let U := modelU T ε u
  let P := modelP T ε V
  let H := modelH T ε M
  have hf : Fast T ε μ u V M := corrections hμ hc hg hs (wall_rapid hμ hb) hfit
  have ha : AnalyticPart T ε U P H := analytic_part hT hε hμ hc hg hf
  have hpos : ∀ y, 1 ≤ U y ∧ Sym (H y) ∧ Strict (H y) :=
    blend_positive hc hfit.lower fun p hp =>
      ⟨kinetic_sym hb.smooth ℓ p (hf.smooth p hp), hfit.strict p hp⟩
  refine ⟨A, L, U, P, H, hfit.amplitude, lt_of_lt_of_le (by norm_num) hfit.rate, ?_, ?_⟩
  · refine ⟨ha.smoothU, ha.smoothP, ha.smoothH, ha.exterior, fun y => (hpos y).1,
      fun y => (hpos y).2.1, uniform_elliptic ha.smoothH ?_ (fun y => (hpos y).2.2),
      ha.vacuum, ha.jets⟩
    obtain ⟨R, hR⟩ := ha.exterior
    exact ⟨R, fun y hy => (hR y hy).2.2⟩
  intro p hp
  have hp' : p ∈ J T := by
    change |p 0| < T + 1/2 at hp
    change |p 0| < T + 1
    linarith
  have hi : Function.Injective (fderiv ℝ Y p) := Function.LeftInverse.injective (hc.inv p hp')
  have he : U ∘ Y =ᶠ[𝓝 p] u := by
    have ho : IsOpen (core T) := isOpen_lt (by fun_prop) continuous_const
    filter_upwards [ho.mem_nhds hp] with q hq using (restore u V M hc q hq).1
  refine ⟨hc.smooth p hp', hc.left p hp', hc.inverseSmooth _ (hc.source p hp'),
    ⟨hi, fun v => ⟨_, hc.rev p hp' v⟩⟩, he.eq_of_nhds, ?_, ?_⟩
  · intro v hv
    apply (hpos (Y p)).2.2
    exact fun h => hv (hi (h.trans (map_zero _).symm))
  intro i j
  change ric (U ∘ Y) b i j p = pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e j)) +
    P (Y p) * g (U ∘ Y) b i j p
  have hr := restore u V M hc p hp
  have hu : ContDiffAt ℝ ∞ (U ∘ Y) p := (ha.smoothU.contDiffAt.comp p (hc.smooth p hp'))
  have hu0 : 0 < (U ∘ Y) p := lt_of_lt_of_le zero_lt_one (hpos (Y p)).1
  have hd : ∀ i, d i (U ∘ Y) =ᶠ[𝓝 p] d i u := by
    intro a
    filter_upwards [eventually_eventually_nhds.mpr he] with q hq
    exact congrArg (fun D : E →L[ℝ] ℝ => D (e a)) (EventuallyEq.fderiv_eq (𝕜 := ℝ) hq)
  have hdd (a c : I) : d a (d c (U ∘ Y)) p = d a (d c u) p :=
    congrArg (fun D : E →L[ℝ] ℝ => D (e a)) ((hd c).fderiv_eq (𝕜 := ℝ))
  have hd' (a : I) := (hd a).eq_of_nhds
  have hm : kineticForm b (U ∘ Y) ℓ p i j = M p i j := by
    simp only [M, kineticForm, hess, hdd, hd', he.eq_of_nhds]
  have hv : potential b (U ∘ Y) ℓ p = V p := by
    simp only [V, potential, box, gradSq, hess, hdd, hd', he.eq_of_nhds]
  rw [conformal_ric hb.smooth ℓ p hu hu0, hm, hv]
  exact congrArg₂ (· + ·) (hr.2.2 i j).symm
    (congrArg (fun x => x * g (U ∘ Y) b i j p) hr.2.1.symm)
end InverseWall
end
