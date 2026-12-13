import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Plane

abbrev E := Fin 4 → ℝ
abbrev P := Fin 2 → ℝ
abbrev Shift := E → P

def pt (t : ℝ) (u : P) (z : ℝ) : E := ![t, u 0, u 1, z]
def e (i : Fin 4) : E := Pi.single i 1
def D (i : Fin 4) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (e i)
def K (b : Shift) (p : E) : E := pt 1 (b p) 1
def expansion (b : Shift) (p : E) : ℝ :=
  D 1 (fun q => b q 0) p + D 2 (fun q => b q 1) p
def strain (b : Shift) (p : E) : ℝ :=
  (D 1 (fun q => b q 0) p)^2 + (D 2 (fun q => b q 1) p)^2 +
  (D 2 (fun q => b q 0) p + D 1 (fun q => b q 1) p)^2 / 2
def Ray (b : Shift) (γ : ℝ → E) : Prop :=
  ∀ t, HasDerivAt γ (K b (γ t)) t

def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 - b p 0 * v 0) * (w 1 - b p 0 * w 0) +
  (v 2 - b p 1 * v 0) * (w 2 - b p 1 * w 0) + v 3 * w 3



def lower (b : Shift) (p v : E) : E := fun i => g b p v (e i)

def sharp (b : Shift) (p a : E) : E :=
  let u := -(a 0 + b p 0 * a 1 + b p 1 * a 2)
  ![u, a 1 + b p 0 * u, a 2 + b p 1 * u, a 3]

def gInv (b : Shift) (p : E) (i j : Fin 4) : ℝ := sharp b p (e j) i

def dg (b : Shift) (p u v w : E) : ℝ := fderiv ℝ (fun q => g b q v w) p u

def Gamma (b : Shift) (p v w : E) : E := sharp b p (fun i =>
  (dg b p v w (e i) + dg b p w v (e i) - dg b p (e i) v w) / 2)

def AffineNull (b : Shift) (γ : ℝ → E) : Prop :=
  ∀ t, HasDerivAt γ (deriv γ t) t ∧ 0 < deriv γ t 0 ∧
    g b (γ t) (deriv γ t) (deriv γ t) = 0 ∧
    HasDerivAt (deriv γ) (-Gamma b (γ t) (deriv γ t) (deriv γ t)) t

def frame (b : Shift) (p v : E) : E :=
  ![v 0, v 1 + b p 0 * v 0, v 2 + b p 1 * v 0, v 3]

def coframe (b : Shift) (p v : E) : E :=
  ![v 0, v 1 - b p 0 * v 0, v 2 - b p 1 * v 0, v 3]

def dFrame (b : Shift) (p v w : E) : E :=
  fderiv ℝ (fun q => frame b q w) p (frame b p v)

def conn (b : Shift) (p v w : E) : E :=
  coframe b p (dFrame b p v w + Gamma b p (frame b p v) (frame b p w))

def bracket (b : Shift) (p v w : E) : E :=
  coframe b p (dFrame b p v w - dFrame b p w v)

def iterConn (b : Shift) (p x y z : E) : E :=
  fderiv ℝ (fun q => conn b q y z) p (frame b p x) + conn b p x (conn b p y z)

def riemann (b : Shift) (p x y z : E) : E :=
  iterConn b p x y z - iterConn b p y x z - conn b p (bracket b p x y) z

def ricci (b : Shift) (p v w : E) : ℝ :=
  ∑ i, riemann b p (e i) (coframe b p v) (coframe b p w) i

def normal (b : Shift) (p : E) : E := pt 1 (b p) 0

def TimelikeAC (b : Shift) (c : ℝ → E) (a d : ℝ) : Prop :=
  a < d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ s ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v s ∧
    g b (c s) v v < 0 ∧ g b (c s) v (normal b (c s)) < 0

def Achronal (b : Shift) (γ : ℝ → E) : Prop :=
  ∀ (c : ℝ → E) (a d : ℝ), TimelikeAC b c a d →
    c a ∈ range γ → c d ∈ range γ → False

def nullPhase : E →L[ℝ] ℝ :=
  ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 0 -
  ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 3

def RicciAlong (b : Shift) (γ : ℝ → E) (t : ℝ) : ℝ :=
  ricci b (γ t) (deriv γ t) (deriv γ t)

def TransverseLine (b : Shift) (γ : ℝ → E) : Prop :=
  ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧ (∀ t, γ t 3 = γ 0 3 + t) ∧
  Ray b γ ∧ AffineNull b γ ∧ Achronal b γ ∧
  ∀ t, RicciAlong b γ t = -deriv (expansion b ∘ γ) t - strain b (γ t)

def shear (b : Shift) (p : E) : ℝ :=
  ((D 1 (fun q => b q 0) p - D 2 (fun q => b q 1) p)^2 +
    (D 2 (fun q => b q 0) p + D 1 (fun q => b q 1) p)^2) / 2

def alcShape (v σ R s : ℝ) := v *
  ((Real.tanh (σ * (Real.sqrt s + R)) - Real.tanh (σ * (Real.sqrt s - R))) /
   (2 * Real.tanh (σ * R)))

def flight (V X : ℝ → ℝ) (σ R : ℝ) : Shift := fun p =>
  ![V (p 0) * alcShape 1 σ R ((p 1 - X (p 0))^2 + p 2^2 + p 3^2), 0]

def TimeCompact (b : Shift) : Prop := ∃ C : ℝ, ∀ p : E, C < |p 0| → b p = 0

abbrev TotalStress := E → E →L[ℝ] E →L[ℝ] ℝ

def scalarCurv (b : Shift) (p : E) : ℝ :=
  ∑ i, ∑ j, gInv b p i j * ricci b p (e i) (e j)

def EinsteinLaw (b : Shift) (Λ κ : ℝ) (T : TotalStress) : Prop :=
  ∀ p v w, ricci b p v w - scalarCurv b p / 2 * g b p v w + Λ * g b p v w = κ * T p v w

def stressAlong (T : TotalStress) (γ : ℝ → E) (t : ℝ) : ℝ :=
  T (γ t) (deriv γ t) (deriv γ t)

def wall (b : Shift) (p : E) : ℝ :=
  (D 1 (fun q => b q 0) p)^2 + (D 2 (fun q => b q 0) p)^2 / 2

def ReversingControls : Prop :=
  ∀ A : ℝ, 0 < A → ∃ V X : ℝ → ℝ, ContDiff ℝ ∞ V ∧ HasCompactSupport V ∧ V ≠ 0 ∧
    ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧ (∀ t, HasDerivAt X (V t) t) ∧
    V (-1) = -A ∧ V 1 = A ∧ Integrable V ∧ (∫ t, V t) = 0

-- α = Ω⁻² is the positive affine speed. Coordinates are (t,x,y,z).
def jordanMetric (b : Shift) (α : E → ℝ) (p v w : E) : ℝ := (α p)⁻¹ * g b p v w

def jordanK (b : Shift) (α : E → ℝ) (p : E) : E := α p • K b p

def JordanRay (b : Shift) (α : E → ℝ) (γ : ℝ → E) : Prop :=
  ∀ s, HasDerivAt γ (jordanK b α (γ s)) s

def jordanExpansion (b : Shift) (α : E → ℝ) (p : E) : ℝ :=
  α p * expansion b p - fderiv ℝ α p (K b p)

def jordanSharp (b : Shift) (α : E → ℝ) (p a : E) : E := α p • sharp b p a

def jordanDg (b : Shift) (α : E → ℝ) (p u v w : E) : ℝ :=
  fderiv ℝ (fun q => jordanMetric b α q v w) p u

def jordanGamma (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  jordanSharp b α p (fun i => (jordanDg b α p v w (e i) +
    jordanDg b α p w v (e i) - jordanDg b α p (e i) v w) / 2)

def JordanAffine (b : Shift) (α : E → ℝ) (γ : ℝ → E) : Prop :=
  ∀ s, HasDerivAt γ (deriv γ s) s ∧ 0 < deriv γ s 0 ∧
    jordanMetric b α (γ s) (deriv γ s) (deriv γ s) = 0 ∧
    HasDerivAt (deriv γ) (-jordanGamma b α (γ s) (deriv γ s) (deriv γ s)) s

-- The frame α·frame is not unit. It is used for the endomorphism trace,
-- which requires a basis and its inverse, not an orthonormal basis.
def jordanFrame (b : Shift) (α : E → ℝ) (p v : E) : E := α p • frame b p v

def jordanCoframe (b : Shift) (α : E → ℝ) (p v : E) : E := (α p)⁻¹ • coframe b p v

def jordanDFrame (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  fderiv ℝ (fun q => jordanFrame b α q w) p (jordanFrame b α p v)

def jordanConn (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  jordanCoframe b α p (jordanDFrame b α p v w +
    jordanGamma b α p (jordanFrame b α p v) (jordanFrame b α p w))

def jordanBracket (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  jordanCoframe b α p (jordanDFrame b α p v w - jordanDFrame b α p w v)

def jordanIter (b : Shift) (α : E → ℝ) (p x y z : E) : E :=
  fderiv ℝ (fun q => jordanConn b α q y z) p (jordanFrame b α p x) +
  jordanConn b α p x (jordanConn b α p y z)

-- R(X,Y)Z = ∇_X∇_Y Z - ∇_Y∇_X Z - ∇_[X,Y] Z for constant frame components.
def jordanRiemann (b : Shift) (α : E → ℝ) (p x y z : E) : E :=
  jordanIter b α p x y z - jordanIter b α p y x z - jordanConn b α p (jordanBracket b α p x y) z

def jordanRicci (b : Shift) (α : E → ℝ) (p v w : E) : ℝ :=
  ∑ i, jordanRiemann b α p (e i) (jordanCoframe b α p v) (jordanCoframe b α p w) i

def jordanClock (α : E → ℝ) (γ : ℝ → E) (t : ℝ) : ℝ :=
  ∫ x in (0 : ℝ)..t, (α (γ x))⁻¹

def ClockComplete (α : E → ℝ) (γ : ℝ → E) : Prop :=
  Tendsto (jordanClock α γ) atTop atTop ∧ Tendsto (jordanClock α γ) atBot atBot

def JordanTimelikeAC (b : Shift) (α : E → ℝ) (c : ℝ → E) (a d : ℝ) : Prop :=
  a < d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ s ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v s ∧
    jordanMetric b α (c s) v v < 0 ∧
    jordanMetric b α (c s) v (normal b (c s)) < 0

def JordanAchronal (b : Shift) (α : E → ℝ) (η : ℝ → E) : Prop :=
  ∀ (c : ℝ → E) (a d : ℝ), JordanTimelikeAC b α c a d →
    c a ∈ range η → c d ∈ range η → False

def kineticAlong (φ : E → ℝ) (h : ℝ → ℝ) (η : ℝ → E) (s : ℝ) : ℝ :=
  h (φ (η s)) * (deriv (φ ∘ η) s)^2

def jordanRicciAlong (b : Shift) (α : E → ℝ) (η : ℝ → E) (s : ℝ) : ℝ :=
  jordanRicci b α (η s) (deriv η s) (deriv η s)

-- 8πG = 1. Only the scalar-tensor null projection is assumed, not a field realization.
def JordanLaw (b : Shift) (α φ : E → ℝ) (F h : ℝ → ℝ) (T : TotalStress) : Prop :=
  ContDiff ℝ ∞ φ ∧ ContDiff ℝ ∞ F ∧ ContDiff ℝ ∞ h ∧
  (∀ p, 0 < F (φ p)) ∧ Continuous T ∧ (∀ p v w, T p v w = T p w v) ∧
  ∀ η : ℝ → E, JordanAffine b α η → ∀ s,
    (deriv (F ∘ φ ∘ η) s)^2 / (2 * F (φ (η s))) ≤ kineticAlong φ h η s ∧
    F (φ (η s)) * jordanRicciAlong b α η s = stressAlong T η s + kineticAlong φ h η s +
      deriv (deriv (F ∘ φ ∘ η)) s

def jordanBulk (θ q F P : ℝ → ℝ) (s : ℝ) : ℝ :=
  F s * (q s + (θ s - deriv F s / F s)^2 / 2) + P s - (deriv F s)^2 / (2 * F s)

def ANECDeficit (M : ℝ → ℝ) : Prop :=
  (∃ δ : ℝ, 0 < δ ∧ ∀ U V : ℝ, ∃ L : ℝ, 0 ≤ L ∧
    (∫ s in (-(U+L))..(V+L), M s) < -δ) ∧
  (∀ I : ℝ, Tendsto (fun r : ℝ × ℝ => ∫ s in (-r.1)..r.2, M s)
    (atTop ×ˢ atTop) (𝓝 I) → I < 0) ∧
  (∀ a b I : ℝ, Tendsto (fun r : ℝ => ∫ s in (a-r)..(b+r), M s) atTop (𝓝 I) → I < 0) ∧
  (Integrable M → (∫ s, M s) < 0)

def JordanDeficit (θ q F P M : ℝ → ℝ) : Prop :=
  (∀ a b d ε : ℝ, a ≤ b → 0 < ε → ∃ L : ℝ, d ≤ L ∧ 0 ≤ L ∧
    (∫ s in (a-L)..(b+L), M s) < -(∫ s in a..b, jordanBulk θ q F P s) + ε) ∧
  ANECDeficit M

def screenAlong (b : Shift) (α : E → ℝ) (η : ℝ → E) (s : ℝ) : ℝ :=
  (α (η s))^2 * shear b (η s)

def MissionStatement : Prop := ReversingControls ∧
  ∀ (V X : ℝ → ℝ) (σ R : ℝ), ContDiff ℝ ∞ V → HasCompactSupport V → V ≠ 0 →
    ContDiff ℝ ∞ X → 0 < σ → 0 < R →
    let b := flight V X σ R
    ContDiff ℝ ∞ b ∧
    (∀ p v w, g b p (frame b p v) (frame b p w) =
      -(v 0 * w 0) + v 1 * w 1 + v 2 * w 2 + v 3 * w 3) ∧
    (∀ p i j, (∑ a, g b p (e i) (e a) * gInv b p a j) = if i = j then 1 else 0) ∧
    (∀ Λ κ : ℝ, 0 < κ → ∃! T : TotalStress, EinsteinLaw b Λ κ T) ∧
    ∀ p : E, p 2 ≠ 0 → ∃ γ : ℝ → E, γ (p 0) = p ∧ TransverseLine b γ ∧
      (∀ t, γ t 2 = p 2) ∧ (∀ t, V t ≠ 0 → 0 < shear b (γ t) ∧ 0 < wall b (γ t)) ∧
      (∀ α : E → ℝ, ContDiff ℝ ∞ α → (∀ x, 0 < α x) → ClockComplete α γ →
         ∃ η : ℝ → E, (∀ t, η (jordanClock α γ t) = γ t) ∧ range η = range γ ∧
           ContDiff ℝ ∞ η ∧ JordanRay b α η ∧ JordanAffine b α η ∧ JordanAchronal b α η ∧
           JordanDeficit (jordanExpansion b α ∘ η) (screenAlong b α η)
             (fun _ => 1) (fun _ => 0) (jordanRicciAlong b α η) ∧
           ∀ (φ : E → ℝ) (F h : ℝ → ℝ) (T : TotalStress), JordanLaw b α φ F h T →
             JordanDeficit (jordanExpansion b α ∘ η) (screenAlong b α η)
               (F ∘ φ ∘ η) (kineticAlong φ h η) (stressAlong T η)) ∧
      Integrable (wall b ∘ γ) ∧ Integrable (RicciAlong b γ) ∧
      (∫ t, RicciAlong b γ t) = -(∫ t, wall b (γ t)) ∧ (∫ t, RicciAlong b γ t) < 0 ∧
      ∀ (Λ κ : ℝ) (T : TotalStress), 0 < κ → EinsteinLaw b Λ κ T →
        Integrable (stressAlong T γ) ∧ (∫ t, stressAlong T γ t) = -(∫ t, wall b (γ t)) / κ ∧
        (∫ t, stressAlong T γ t) < 0

open Real in
private theorem alcRatio (a b : ℝ) (hb : 0 < b) :
    (tanh (a + b) - tanh (a - b)) / (2 * tanh b) =
      cosh b ^ 2 / (sinh a ^ 2 + cosh b ^ 2) := by
  have hc := cosh_pos b
  have hs := sinh_pos_iff.mpr hb
  have hp := cosh_pos (a + b)
  have hm := cosh_pos (a - b)
  have hprod : cosh (a + b) * cosh (a - b) = sinh a ^ 2 + cosh b ^ 2 := by
    rw [cosh_add, cosh_sub, ← sq_sub_sq, mul_pow, mul_pow, cosh_sq a, cosh_sq b]
    ring
  rw [tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh,
    div_sub_div _ _ hp.ne' hm.ne', ← sinh_sub,
    show a + b - (a - b) = 2*b by ring, sinh_two_mul, ← hprod]
  field_simp

open Real in
theorem alcShape_eq {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (v : ℝ) :
    alcShape v σ R = fun s => (v * cosh (σ * R) ^ 2) /
        (sinh (σ * √s) ^ 2 + cosh (σ * R) ^ 2) := by
  funext s
  rw [alcShape, mul_add, mul_sub, alcRatio _ _ (mul_pos hσ hR), mul_div_assoc]

open Real in
theorem alcShape_strict {v σ R s : ℝ} (hv : 0 < v) (hσ : 0 < σ) (hR : 0 < R) (hs : 0 < s) :
    deriv (alcShape v σ R) s < 0 := by
  have hc := cosh_pos (σ * R)
  have hq := sqrt_pos_of_pos hs
  have hx := sinh_pos_iff.mpr (mul_pos hσ hq)
  have hy := cosh_pos (σ * √s)
  have hd := (((hasDerivAt_sqrt hs.ne').const_mul σ).sinh.pow 2).add_const (cosh (σ*R)^2)
  rw [alcShape_eq hσ hR]
  refine ((hasDerivAt_const s (v * cosh (σ*R)^2)).div hd
    (by dsimp; positivity)).deriv.trans_lt ?_
  simp only [Pi.pow_apply, zero_mul, zero_sub, Nat.cast_ofNat, show 2 - 1 = (1 : ℕ) by decide, pow_one]
  exact div_neg_of_neg_of_pos (neg_neg_of_pos (by positivity)) (by positivity)

open Real FormalMultilinearSeries in
private theorem alcEvenCosh :
    ∃ f : ℝ → ℝ, ContDiff ℝ ∞ f ∧ (∀ x : ℝ, f (x^2) = cosh x) ∧ ∀ s, -1 ≤ f s := by
  let p := ofScalars ℝ (fun n => (1 : ℝ) / (Nat.factorial (2 * n) : ℝ))
  have hrad : p.radius = ⊤ := by
    apply p.radius_eq_top_of_summable_norm
    intro r
    refine ((hasSum_cosh (√(r : ℝ))).congr_fun ?_).summable
    intro n
    rw [pow_mul, sq_sqrt r.coe_nonneg]
    simp only [p, ofScalars_norm, Real.norm_eq_abs, abs_of_pos (by positivity :
      (0:ℝ) < 1 / (Nat.factorial (2 * n) : ℝ))]
    ring
  have hsq : ∀ x : ℝ, p.sum (x^2) = cosh x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cosh x).congr_fun ?_).tsum_eq
    intro n
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul]
    ring
  have hnegsq : ∀ x : ℝ, p.sum (-(x^2)) = cos x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cos x).congr_fun ?_).tsum_eq
    intro n
    rw [← neg_one_mul (x^2)]
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul, mul_pow]
    ring
  refine ⟨p.sum, contDiff_iff_contDiffAt.mpr ?_, hsq, ?_⟩
  · intro s
    apply ((p.hasFPowerSeriesOnBall (by rw [hrad]; exact ENNReal.zero_lt_top)).analyticAt_of_mem
      ?_).contDiffAt
    rw [Metric.mem_eball, hrad]
    exact (edist_ne_top _ _).lt_top
  · intro s
    rcases le_total 0 s with h | h
    · rw [← sq_sqrt h, hsq]
      exact le_trans (by norm_num : (-1:ℝ) ≤ 0) (cosh_pos _).le
    · rw [show s = -((√(-s))^2) by rw [sq_sqrt (neg_nonneg.mpr h), neg_neg], hnegsq]
      exact neg_one_le_cos _

open Real in
theorem alcSmoothExtension {v σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) :
    ∃ F : ℝ → ℝ, ContDiff ℝ ∞ F ∧ ∀ s, 0 ≤ s → F s = alcShape v σ R s := by
  obtain ⟨f, hf, hsq, hlo⟩ := alcEvenCosh
  refine ⟨fun s => v * cosh (σ * R)^2 /
    ((f ((2 * σ)^2 * s) - 1) / 2 + cosh (σ * R)^2), ?_, ?_⟩
  · have h := sinh_pos_iff.mpr (mul_pos hσ hR)
    refine contDiff_const.div
      ((((hf.comp (contDiff_const.mul contDiff_id)).sub contDiff_const).div_const 2).add
        contDiff_const) ?_
    intro s
    rw [cosh_sq]
    exact ne_of_gt (by linarith [hlo ((2 * σ)^2 * s), sq_pos_of_pos h])
  · intro s hs
    rw [alcShape_eq hσ hR]
    dsimp only
    rw [show (2 * σ)^2 * s = (2 * (σ * √s))^2 by
      rw [← mul_assoc, mul_pow (2*σ), sq_sqrt hs], hsq, cosh_two_mul, cosh_sq (σ * √s)]
    ring

theorem flight_shape {V X : ℝ → ℝ} {σ R : ℝ} (hV : ContDiff ℝ ∞ V)
    (hc : HasCompactSupport V) (hX : ContDiff ℝ ∞ X) (hσ : 0 < σ) (hR : 0 < R) :
    ContDiff ℝ ∞ (flight V X σ R) ∧ (∃ M : ℝ, ∀ p, ‖flight V X σ R p‖ ≤ M) ∧
    ∀ p : E, p 2 ≠ 0 → V (p 0) ≠ 0 →
      0 < shear (flight V X σ R) p ∧ 0 < strain (flight V X σ R) p := by
  obtain ⟨F, hF, he⟩ := alcSmoothExtension (v := 1) hσ hR
  let rad := fun p : E => (p 1 - X (p 0))^2 + p 2^2 + p 3^2
  have hx : ContDiff ℝ ∞ (fun p => flight V X σ R p 0) := by
    have heq : (fun p => flight V X σ R p 0) = fun p => V (p 0) * F (rad p) := by
      funext p
      rw [he _ (by unfold rad; positivity)]
      rfl
    rw [heq]
    unfold rad
    fun_prop
  refine ⟨contDiff_pi.mpr ?_, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact hx
    · exact contDiff_const (c := (0 : ℝ))
  · obtain ⟨M,hM⟩ := hc.exists_bound_of_continuous hV.continuous
    have hm := (norm_nonneg _).trans (hM 0)
    refine ⟨M, fun p => (pi_norm_le_iff_of_nonneg hm).mpr ?_⟩
    intro i
    fin_cases i
    · change ‖V (p 0) * alcShape 1 σ R (rad p)‖ ≤ M
      rw [norm_mul]
      refine (mul_le_of_le_one_right (norm_nonneg _) ?_).trans (hM _)
      rw [Real.norm_eq_abs, alcShape_eq hσ hR]
      dsimp only
      have h := Real.cosh_pos (σ * R)
      rw [abs_of_pos (by positivity), div_le_iff₀ (by positivity)]
      linarith [sq_nonneg (Real.sinh (σ * Real.sqrt (rad p)))]
    · change ‖(0 : ℝ)‖ ≤ M
      rwa [norm_zero]
  · intro p hy hv
    have hr : 0 < rad p := by unfold rad; positivity
    have hd := alcShape_strict (by norm_num : (0:ℝ) < 1) hσ hR hr
    have hd' := (differentiableAt_of_deriv_ne_zero hd.ne).hasDerivAt
    let l := fun t : ℝ => p + t • e 2
    have hl : HasDerivAt l (e 2) 0 := by
      simpa only [one_smul] using ((hasDerivAt_id' (0:ℝ)).smul_const (e 2)).const_add p
    have hl0 : l 0 = p := by simp [l]
    have hx' := (hx.differentiable (by simp) (l 0)).hasFDerivAt.comp_hasDerivAt 0 hl
    rw [hl0] at hx'
    let r := fun t : ℝ => (p 1 - X (p 0))^2 + (p 2 + t)^2 + p 3^2
    have hrd : HasDerivAt r (2 * p 2) 0 := by
      simpa [r] using! ((((hasDerivAt_id' (0:ℝ)).const_add (p 2)).pow 2).const_add
        ((p 1 - X (p 0))^2)).add_const (p 3^2)
    rw [show rad p = r 0 by simp [rad, r]] at hd'
    have hdir : D 2 (fun q => flight V X σ R q 0) p ≠ 0 := by
      have heq : (fun q => flight V X σ R q 0) ∘ l =
          fun t => V (p 0) * (alcShape 1 σ R ∘ r) t := by
        funext t
        simp [flight, l, e, r]
      rw [heq] at hx'
      unfold D
      rw [hx'.unique ((hd'.comp 0 hrd).const_mul (V (p 0)))]
      exact mul_ne_zero hv (mul_ne_zero (by simpa [r, rad] using hd.ne) (mul_ne_zero two_ne_zero hy))
    have hz : D 1 (fun q => flight V X σ R q 1) p = 0 := by
      change fderiv ℝ (fun _ : E => (0:ℝ)) p (e 1) = 0
      simp
    unfold shear strain
    rw [hz, add_zero]
    constructor <;> positivity

@[simp] lemma frame_coframe (b : Shift) (p v : E) : frame b p (coframe b p v) = v := by
  funext i; fin_cases i <;> simp [frame, coframe]

@[simp] lemma coframe_frame (b : Shift) (p v : E) : coframe b p (frame b p v) = v := by
  funext i; fin_cases i <;> simp [frame, coframe]

lemma b_smooth {b : Shift} (hb : ContDiff ℝ ∞ b) (i : Fin 2) :
    ContDiff ℝ ∞ (fun q => b q i) :=
  (contDiff_apply ℝ (fun _ : Fin 2 => ℝ) i).comp hb

lemma d_smooth {b : Shift} (hb : ContDiff ℝ ∞ b) (i : Fin 2) (j : Fin 4) :
    ContDiff ℝ ∞ (D j (fun q => b q i)) :=
  ((b_smooth hb i).fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

lemma apply_basis (f : E →L[ℝ] ℝ) (v : E) :
    f v = v 0 * f (e 0) + v 1 * f (e 1) + v 2 * f (e 2) + v 3 * f (e 3) := by
  have h : v = v 0 • e 0 + v 1 • e 1 + v 2 • e 2 + v 3 • e 3 := by
    funext i; fin_cases i <;> norm_num [e, Pi.single_apply]
  calc
    _ = f (v 0 • e 0 + v 1 • e 1 + v 2 • e 2 + v 3 • e 3) := congrArg f h
    _ = _ := by simp

def db (b : Shift) (p v : E) (i : Fin 2) : ℝ :=
  let f := fun q => b q i
  v 0 * D 0 f p + v 1 * D 1 f p + v 2 * D 2 f p + v 3 * D 3 f p

lemma dg_eval {b : Shift} (hb : ContDiff ℝ ∞ b) (p u v w : E) :
    dg b p u v w =
      -db b p u 0 * (v 0 * (w 1 - b p 0 * w 0) + w 0 * (v 1 - b p 0 * v 0)) -
       db b p u 1 * (v 0 * (w 2 - b p 1 * w 0) + w 0 * (v 2 - b p 1 * v 0)) := by
  have hd (i : Fin 2) := (b_smooth hb i).differentiable (by simp) p
  unfold Shift at b
  have h (i : Fin 2) : fderiv ℝ (fun q => b q i) p u = db b p u i := apply_basis _ _
  simp (disch := fun_prop) only [dg, g, fderiv_fun_add, fderiv_fun_mul, fderiv_fun_sub,
    fderiv_const_apply, add_apply, smul_apply,
    sub_apply, zero_apply, smul_eq_mul, h]
  ring

lemma frame_diff {b : Shift} (hb : ContDiff ℝ ∞ b) (v p : E) :
    DifferentiableAt ℝ (fun q => frame b q v) p := by
  have hd (i : Fin 2) := (b_smooth hb i).differentiable (by simp) p
  unfold Shift at b
  apply differentiableAt_pi.mpr
  intro i
  fin_cases i <;> simp [frame] <;> fun_prop

lemma dFrame_eval {b : Shift} (hb : ContDiff ℝ ∞ b) (p v w : E) :
    dFrame b p v w = ![0, db b p (frame b p v) 0 * w 0, db b p (frame b p v) 1 * w 0, 0] := by
  have hd (i : Fin 2) := (b_smooth hb i).differentiable (by simp) p
  unfold Shift at b
  have h (i : Fin 2) : fderiv ℝ (fun q => b q i) p (frame b p v) =
      db b p (frame b p v) i := apply_basis _ _
  funext i
  have hf := congrArg (fun f : E →L[ℝ] ℝ => f (frame b p v)) (fderiv_apply (frame_diff hb w p) i)
  change _ = dFrame b p v w i at hf
  rw [← hf]
  fin_cases i <;> simp (disch := fun_prop) [frame, fderiv_fun_mul] <;>
    simp only [frame] at h <;> rw [h] <;> ring

def spatial (b : Shift) (p v : E) (i : Fin 2) : ℝ :=
  let f := fun q => b q i
  v 1 * D 1 f p + v 2 * D 2 f p + v 3 * D 3 f p

def spatialT (b : Shift) (p v : E) (j : Fin 4) : ℝ :=
  v 1 * D j (fun q => b q 0) p + v 2 * D j (fun q => b q 1) p

set_option maxHeartbeats 2000000 in
lemma conn_eval {b : Shift} (hb : ContDiff ℝ ∞ b) (p v w : E) :
    conn b p v w =
      ![(spatial b p v 0 * w 1 + spatial b p v 1 * w 2 +
         spatial b p w 0 * v 1 + spatial b p w 1 * v 2) / 2,
        (w 0 * (spatial b p v 0 + spatialT b p v 1) +
         v 0 * (spatialT b p w 1 - spatial b p w 0)) / 2,
        (w 0 * (spatial b p v 1 + spatialT b p v 2) +
         v 0 * (spatialT b p w 2 - spatial b p w 1)) / 2,
        (w 0 * spatialT b p v 3 + v 0 * spatialT b p w 3) / 2] := by
  funext i
  fin_cases i <;> norm_num [conn, Gamma, sharp, dg_eval hb, dFrame_eval hb, frame, coframe,
    spatial, spatialT, db, e, Pi.single_apply] <;> ring

lemma bracket_eval {b : Shift} (hb : ContDiff ℝ ∞ b) (p v w : E) :
    bracket b p v w =
      ![0, w 0 * spatial b p v 0 - v 0 * spatial b p w 0,
           w 0 * spatial b p v 1 - v 0 * spatial b p w 1, 0] := by
  funext i
  fin_cases i <;> norm_num [bracket, dFrame_eval hb, coframe, frame, spatial, db] <;> ring

-- The future transverse direction has constant frame components.
def N : E := ![1,0,0,1]

@[simp] lemma frame_N (b : Shift) (p : E) : frame b p N = K b p := by
  simp [frame, N, K, pt]

@[simp] lemma coframe_K (b : Shift) (p : E) : coframe b p (K b p) = N := by
  rw [← frame_N, coframe_frame]

lemma conn_NN {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) : conn b p N N = 0 := by
  rw [conn_eval hb]
  funext i; fin_cases i <;> norm_num [N, spatial, spatialT]

lemma geodesic_field {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    fderiv ℝ (K b) p (K b p) = -Gamma b p (K b p) (K b p) := by
  have h := congrArg (frame b p) (conn_NN hb p)
  have hz : frame b p 0 = 0 := by funext i; fin_cases i <;> simp [frame]
  simp only [conn, frame_coframe, dFrame, frame_N, hz] at h
  exact eq_neg_of_add_eq_zero_left h

theorem ray_affine {b : Shift} (hb : ContDiff ℝ ∞ b) {γ : ℝ → E} (hγ : Ray b γ) :
    AffineNull b γ := by
  have hvel : deriv γ = K b ∘ γ := funext fun t => (hγ t).deriv
  intro t
  rw [hvel]
  refine ⟨hγ t, by norm_num [K, pt], by norm_num [K, pt, g], ?_⟩
  have hd : DifferentiableAt ℝ (K b) (γ t) := by
    simpa only [frame_N] using frame_diff hb N (γ t)
  rw [Function.comp_apply, ← geodesic_field hb]
  exact hd.hasFDerivAt.comp_hasDerivAt t (hγ t)

lemma conn_diff {b : Shift} (hb : ContDiff ℝ ∞ b) (v w p : E) :
    DifferentiableAt ℝ (fun q => conn b q v w) p := by
  have hd (i : Fin 2) (j : Fin 4) := (d_smooth hb i j).differentiable (by simp) p
  simp only [conn_eval hb]
  apply differentiableAt_pi.mpr
  intro i
  fin_cases i <;> simp [spatial, spatialT] <;> fun_prop

lemma trace_conn {b : Shift} (hb : ContDiff ℝ ∞ b) :
    expansion b = fun p => ∑ i, conn b p (e i) N i := by
  funext p
  norm_num [Fin.sum_univ_four, conn_eval hb, expansion, spatial, spatialT, N, e, Pi.single_apply]

lemma trace_deriv {b : Shift} (hb : ContDiff ℝ ∞ b) (p v : E) :
    fderiv ℝ (expansion b) p v = ∑ i, fderiv ℝ (fun q => conn b q (e i) N) p v i := by
  have hd (i : Fin 4) (_ : i ∈ Finset.univ) :
      DifferentiableAt ℝ (fun q => conn b q (e i) N i) p :=
    differentiableAt_pi.mp (conn_diff hb (e i) N p) i
  rw [trace_conn hb, fderiv_fun_sum hd, sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [fderiv_apply (conn_diff hb (e i) N p) i]
  rfl

set_option maxHeartbeats 1000000 in
lemma quadratic_trace {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    (∑ i, (conn b p N (conn b p (e i) N) i +
           conn b p (bracket b p (e i) N) N i)) = strain b p := by
  norm_num [Fin.sum_univ_four, conn_eval hb, bracket_eval hb, spatial, spatialT, N,
    e, Pi.single_apply, strain]
  ring

lemma iter_NN {b : Shift} (hb : ContDiff ℝ ∞ b) (p x : E) :
    iterConn b p x N N = 0 := by
  simp only [iterConn, conn_NN hb, fderiv_const_apply, zero_apply, zero_add]
  rw [conn_eval hb]
  funext i; fin_cases i <;> simp [spatial, spatialT]

theorem ricci_K {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    ricci b p (K b p) (K b p) = -fderiv ℝ (expansion b) p (K b p) - strain b p := by
  rw [trace_deriv hb, ← quadratic_trace hb, ← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
  unfold ricci
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [coframe_K, riemann, iter_NN hb]
  simp only [iterConn, frame_N, Pi.sub_apply, Pi.add_apply, Pi.zero_apply]
  ring

theorem ray_ricci {b : Shift} (hb : ContDiff ℝ ∞ b) {γ : ℝ → E} (hγ : Ray b γ) (t : ℝ) :
    ricci b (γ t) (deriv γ t) (deriv γ t) = -deriv (expansion b ∘ γ) t - strain b (γ t) := by
  have he : DifferentiableAt ℝ (expansion b) (γ t) :=
    ((d_smooth hb 0 1).add (d_smooth hb 1 2)).differentiable (by simp) _
  rw [(hγ t).deriv, ricci_K hb, (he.hasFDerivAt.comp_hasDerivAt t (hγ t)).deriv]

theorem normal_pair (b : Shift) (p v : E) : g b p v (normal b p) = -v 0 := by
  simp [g, normal, pt]

theorem timelike_phase_pos {b : Shift} {p v : E} (ht : g b p v v < 0)
    (hf : g b p v (normal b p) < 0) : 0 < nullPhase v := by
  rw [normal_pair] at hf
  unfold g at ht
  change 0 < v 0 - v 3
  by_contra! hc
  nlinarith [sq_nonneg (v 1 - b p 0 * v 0), sq_nonneg (v 2 - b p 1 * v 0),
    mul_nonneg (show 0 ≤ v 3 - v 0 by linarith) (show 0 ≤ v 3 + v 0 by linarith)]

theorem TimelikeAC.phase_lt {b : Shift} {c : ℝ → E} {a d : ℝ}
    (h : TimelikeAC b c a d) : nullPhase (c a) < nullPhase (c d) := by
  obtain ⟨had, hc, hv⟩ := h
  have hac := nullPhase.lipschitzWith.comp_absolutelyContinuousOnInterval hc
  have hpos : ∀ᵐ s ∂volume.restrict (Ioc a d), 0 < deriv (nullPhase ∘ c) s := by
    filter_upwards [hv] with s hs
    obtain ⟨v, hvs, ht, hf⟩ := hs
    rw [(nullPhase.hasFDerivAt.comp_hasDerivAt s hvs).deriv]
    exact timelike_phase_pos ht hf
  have hn : 0 ≤ᵐ[volume.restrict (Ioc a d)] deriv (nullPhase ∘ c) :=
    hpos.mono fun _ hs => hs.le
  have hi := (intervalIntegrable_iff_integrableOn_Ioc_of_le had.le).mp hac.intervalIntegrable_deriv
  have : (ae (volume.restrict (Ioc a d))).NeBot := by
    rw [ae_neBot, ne_eq, Measure.restrict_eq_zero, Real.volume_Ioc]
    exact (ENNReal.ofReal_pos.mpr (sub_pos.mpr had)).ne'
  change (nullPhase ∘ c) a < (nullPhase ∘ c) d
  rw [← sub_pos, ← hac.integral_deriv_eq_sub, intervalIntegral.integral_of_le had.le]
  refine lt_of_le_of_ne (integral_nonneg_of_ae hn) ?_
  intro hz
  obtain ⟨s, hs, hzero⟩ := (hpos.and ((integral_eq_zero_iff_of_nonneg_ae hn hi).mp hz.symm)).exists
  exact hs.ne' hzero

theorem ray_phase_eq {b : Shift} {γ : ℝ → E} (h : Ray b γ) (s t : ℝ) :
    nullPhase (γ s) = nullPhase (γ t) := by
  have hd : ∀ r, HasDerivAt (nullPhase ∘ γ) 0 r := by
    intro r
    have d := nullPhase.hasFDerivAt.comp_hasDerivAt r (h r)
    change HasDerivAt (nullPhase ∘ γ) (1 - 1 : ℝ) r at d
    simpa using d
  exact is_const_of_deriv_eq_zero (fun r => (hd r).differentiableAt) (fun r => (hd r).deriv) s t

theorem ray_achronal {b : Shift} {γ : ℝ → E} (h : Ray b γ) : Achronal b γ := by
  rintro c a d hc ⟨s, hs⟩ ⟨t, ht⟩
  have hl := hc.phase_lt
  rw [← hs, ← ht] at hl
  exact hl.ne (ray_phase_eq h s t)

theorem ray_smooth {b : Shift} (hb : ContDiff ℝ ∞ b) {γ : ℝ → E}
    (hγ : Ray b γ) : ContDiff ℝ ∞ γ := by
  have hK : ContDiff ℝ ∞ (K b) := by
    apply contDiff_pi.mpr
    intro i
    fin_cases i
    · exact contDiff_const
    · exact contDiff_pi.mp hb 0
    · exact contDiff_pi.mp hb 1
    · exact contDiff_const
  have hd : Differentiable ℝ γ := fun t => (hγ t).differentiableAt
  refine contDiff_infty.mpr ?_
  intro n
  induction n with
  | zero => simpa using hd.continuous
  | succ n ih =>
    rw [Nat.cast_succ, contDiff_succ_iff_deriv]
    refine ⟨hd, fun h => absurd h (by simp), ?_⟩
    have he : deriv γ = K b ∘ γ := funext fun t => (hγ t).deriv
    rw [he]
    exact (contDiff_infty.mp hK n).comp ih

private theorem flow_window {b : Shift} (hb : ContDiff ℝ ∞ b) (hm : ∃ M : ℝ, ∀ p, ‖b p‖ ≤ M)
    (z t₀ : ℝ) (x₀ : P) (A : ℝ) (hA : t₀ ∈ Ioo (-A) A) :
    ∃ x : ℝ → P, x t₀ = x₀ ∧ ∀ t ∈ Ioo (-A) A, HasDerivAt x (b (pt t (x t) (t + z))) t := by
  let f : ℝ → P → P := fun t u => b (pt t u (t + z))
  obtain ⟨M,hM⟩ := hm
  let L := M.toNNReal
  let a := ((L : ℝ) * max (A - t₀) (t₀ - -A)).toNNReal
  let s : Icc (-A) A := ⟨t₀, Ioo_subset_Icc_self hA⟩
  have hf : ContDiff ℝ 1 (Function.uncurry f) := by
    apply (hb.of_le (m := 1) (by simp)).comp (f := fun q : ℝ × P => pt q.1 q.2 (q.1 + z))
    apply contDiff_pi.mpr
    intro i
    fin_cases i <;> simp [pt] <;> fun_prop
  obtain ⟨k,hk⟩ := LocallyLipschitzOn.exists_lipschitzOnWith_of_compact
    (isCompact_Icc (a := -A) (b := A) |>.prod (isCompact_closedBall x₀ a))
    hf.locallyLipschitz.locallyLipschitzOn
  have hsol : IsPicardLindelof f s x₀ a 0 L k := by
    constructor
    · intro t ht
      apply lipschitzOnWith_iff_dist_le_mul.mpr
      intro u hu v hv
      simpa only [Function.uncurry, Prod.dist_eq, dist_self, max_eq_right dist_nonneg] using
        hk.dist_le_mul (t,u) ⟨ht,hu⟩ (t,v) ⟨ht,hv⟩
    · intro u _
      exact (hf.continuous.comp (continuous_id.prodMk (continuous_const (y := u)))).continuousOn
    · exact fun _ _ _ _ => (hM _).trans (Real.le_coe_toNNReal _)
    · rw [NNReal.coe_zero, sub_zero]
      exact Real.le_coe_toNNReal _
  obtain ⟨x,hx,hx'⟩ := hsol.exists_eq_forall_mem_Icc_hasDerivWithinAt
    (Metric.mem_closedBall_self (x := x₀) (by simp))
  exact ⟨x,hx,fun t ht => (hx' t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2)⟩

theorem bounded_line {b : Shift} (hb : ContDiff ℝ ∞ b) (hc : TimeCompact b)
    (hm : ∃ M : ℝ, ∀ p, ‖b p‖ ≤ M) (hy : ∀ p, b p 1 = 0) (p : E) :
    ∃ γ : ℝ → E, γ (p 0) = p ∧ TransverseLine b γ ∧ ∀ t, γ t 2 = p 2 := by
  obtain ⟨C,hC⟩ := hc
  let A : ℝ := max |p 0| C + 1
  let x₀ : P := ![p 1, p 2]
  let z := p 3 - p 0
  have ht : p 0 ∈ Ioo (-A) A := abs_lt.mp (by dsimp [A]; linarith [le_max_left |p 0| C])
  have hout : ∀ t : ℝ, C < |t| → ∀ u : P, b (pt t u (t + z)) = 0 := by
    intro t ht' u
    exact hC _ ht'
  obtain ⟨x,hx,hx'⟩ := flow_window hb hm z (p 0) x₀ A ht
  let F := fun t => b (pt t (x t) (t + z))
  have hF : Continuous F := by
    apply continuous_iff_continuousAt.mpr
    intro t
    by_cases h : C < |t|
    · apply (continuousAt_const (y := (0 : P))).congr_of_eventuallyEq
      filter_upwards [continuous_abs.continuousAt.eventually (lt_mem_nhds h)] with s hs
      exact hout s hs (x s)
    · have ht' : t ∈ Ioo (-A) A := abs_lt.mp (by dsimp [A]; linarith [le_max_right |p 0| C])
      apply hb.continuous.continuousAt.comp
      apply continuousAt_pi.mpr
      intro i
      fin_cases i
      · exact continuousAt_id
      · exact continuousAt_pi.mp (hx' t ht').continuousAt 0
      · exact continuousAt_pi.mp (hx' t ht').continuousAt 1
      · exact continuousAt_id.add continuousAt_const
  let v := fun t => x₀ + ∫ s in p 0..t, F s
  have hv : ∀ t, HasDerivAt v (b (pt t (v t) (t + z))) t := by
    intro t
    have heq : b (pt t (v t) (t + z)) = F t := by
      by_cases h : C < |t|
      · exact (hout t h (v t)).trans (hout t h (x t)).symm
      have ht' : t ∈ Ioo (-A) A := abs_lt.mp (by dsimp [A]; linarith [le_max_right |p 0| C])
      have hi : (∫ s in p 0..t, F s) = x t - x (p 0) :=
        intervalIntegral.integral_eq_sub_of_hasDerivAt
          (fun s hs => hx' s (ordConnected_Ioo.uIcc_subset ht ht' hs)) (hF.intervalIntegrable _ _)
      simp [v,hi,hx,F]
    rw [heq]
    exact (intervalIntegral.integral_hasDerivAt_right (hF.intervalIntegrable (p 0) t)
      (hF.stronglyMeasurableAtFilter _ _) hF.continuousAt).const_add x₀
  let γ : ℝ → E := fun t => pt t (v t) (t + z)
  have hγ : Ray b γ := by
    intro t
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · exact hasDerivAt_id' t
    · exact hasDerivAt_pi.mp (hv t) 0
    · exact hasDerivAt_pi.mp (hv t) 1
    · exact (hasDerivAt_id' t).add_const z
  have hp : γ (p 0) = p := by
    ext i
    fin_cases i <;> simp [γ,pt,v,x₀,z]
  refine ⟨γ, hp, ⟨ray_smooth hb hγ, fun _ => rfl, ?_, hγ, ray_affine hb hγ,
    ray_achronal hγ, ray_ricci hb hγ⟩, ?_⟩
  · intro t
    simp [γ, pt, add_comm]
  · have hd (t : ℝ) : HasDerivAt (fun r => γ r 2) 0 t := by
      rw [← hy (γ t)]
      exact hasDerivAt_pi.mp (hγ t) 2
    intro t
    exact (is_const_of_deriv_eq_zero (fun r => (hd r).differentiableAt)
      (fun r => (hd r).deriv) t (p 0)).trans (congrFun hp 2)

theorem bounded_strict {b : Shift} (hb : ContDiff ℝ ∞ b) (hc : TimeCompact b)
    {γ : ℝ → E} (hl : TransverseLine b γ) {s : ℝ} (hs : 0 < strain b (γ s)) :
    Integrable (strain b ∘ γ) ∧ Integrable (RicciAlong b γ) ∧
      (∫ t, RicciAlong b γ t) = -(∫ t, strain b (γ t)) ∧ (∫ t, RicciAlong b γ t) < 0 := by
  obtain ⟨hγ, ht, _, _, _, _, hR⟩ := hl
  obtain ⟨C, hC⟩ := hc
  have hz (t : ℝ) (h : t ∉ Icc (-C) C) (i : Fin 4) (j : Fin 2) :
      D i (fun q => b q j) (γ t) = 0 := by
    have hlt : C < |γ t 0| := by rw [ht, ← not_le, abs_le]; exact h
    have he : (fun q => b q j) =ᶠ[𝓝 (γ t)] (fun _ => 0) := by
      filter_upwards [((continuous_apply (0 : Fin 4)).abs.continuousAt.eventually
        (lt_mem_nhds hlt))] with q hq
      rw [hC q hq]
      rfl
    simp only [D, he.fderiv_eq, fderiv_const_apply, zero_apply]
  have hθ : ContDiff ℝ 1 (expansion b ∘ γ) :=
    (((d_smooth hb 0 1).add (d_smooth hb 1 2)).comp hγ).of_le (by simp)
  have hθc : HasCompactSupport (expansion b ∘ γ) := by
    refine HasCompactSupport.intro (isCompact_Icc (a := -C) (b := C)) ?_
    intro t h
    simp [expansion, hz t h]
  have hθi : Integrable (deriv (expansion b ∘ γ)) :=
    (hθ.continuous_deriv le_rfl).integrable_of_hasCompactSupport hθc.deriv
  have hend := hasCompactSupport_iff_eventuallyEq.mp hθc
  rw [coclosedCompact_eq_cocompact] at hend
  have hzero : (∫ t, deriv (expansion b ∘ γ) t) = 0 := by
    simpa using integral_of_hasDerivAt_of_tendsto
      (fun t => (hθ.differentiable one_ne_zero t).hasDerivAt) hθi
      (hend.filter_mono atBot_le_cocompact).tendsto (hend.filter_mono atTop_le_cocompact).tendsto
  have hd (i : Fin 4) (j : Fin 2) := (d_smooth hb j i).continuous
  have hstrain : Continuous (strain b) :=
    (((hd 1 0).pow 2).add ((hd 2 1).pow 2)).add
      ((((hd 2 0).add (hd 1 1)).pow 2).div_const 2)
  have hi : Integrable (strain b ∘ γ) := by
    apply (hstrain.comp hγ.continuous).integrable_of_hasCompactSupport
    refine HasCompactSupport.intro (isCompact_Icc (a := -C) (b := C)) ?_
    intro t h
    simp [strain, hz t h]
  have hpos : 0 < ∫ t, strain b (γ t) := by
    apply integral_pos_of_integrable_nonneg_nonzero (hstrain.comp hγ.continuous) hi _ hs.ne'
    intro t
    change 0 ≤ strain b (γ t)
    unfold strain
    positivity
  have heq : RicciAlong b γ = -deriv (expansion b ∘ γ) - strain b ∘ γ := funext hR
  rw [heq]
  refine ⟨hi, hθi.neg.sub hi, ?_⟩
  rw [integral_sub' hθi.neg hi, integral_neg', hzero, neg_zero, zero_sub]
  exact ⟨rfl, neg_neg_of_pos hpos⟩

lemma gInv_right (b : Shift) (p : E) (i j : Fin 4) :
    (∑ a, g b p (e i) (e a) * gInv b p a j) = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;>
    norm_num [Fin.sum_univ_four, gInv, sharp, g, e, Pi.single_apply] <;> ring

lemma orthonormal_frame (b : Shift) (p v w : E) :
    g b p (frame b p v) (frame b p w) =
      -(v 0 * w 0) + v 1 * w 1 + v 2 * w 2 + v 3 * w 3 := by
  simp [g, frame]

theorem reversing_controls : ReversingControls := by
  intro A hA
  let φ : ContDiffBump (0 : ℝ) := ⟨2, 3, by norm_num, by norm_num⟩
  let X : ℝ → ℝ := fun t => φ t * (A / 2 * t^2)
  have hc : HasCompactSupport X := φ.hasCompactSupport.mul_right (f' := fun t => A / 2 * t^2)
  have hX : ContDiff ℝ ∞ X := φ.contDiff.mul (contDiff_const.mul (contDiff_id.pow 2))
  obtain ⟨hD, hV⟩ := contDiff_infty_iff_deriv.mp hX
  have hd (t : ℝ) (ht : |t| < 2) : deriv X t = A * t := by
    have heq : X =ᶠ[𝓝 t] (fun r => A / 2 * r^2) := by
      filter_upwards [continuous_abs.continuousAt.eventually (gt_mem_nhds ht)] with r hr
      have hh : r ∈ Metric.closedBall (0 : ℝ) φ.rIn := by
        rw [Metric.mem_closedBall, dist_zero_right, Real.norm_eq_abs]
        exact le_of_lt hr
      simp [X, φ.one_of_mem_closedBall hh]
    rw [(((hasDerivAt_id' t).pow 2).const_mul (A / 2)).congr_of_eventuallyEq heq |>.deriv]
    norm_num
    ring
  have h₁ : deriv X 1 = A := by simpa using hd 1 (by norm_num)
  have hi : Integrable (deriv X) := hV.continuous.integrable_of_hasCompactSupport hc.deriv
  refine ⟨deriv X, X, hV, hc.deriv, ?_, hX, hc, fun t => (hD t).hasDerivAt,
    by simpa using hd (-1) (by norm_num), h₁, hi, ?_⟩
  · intro hz
    exact hA.ne ((congrFun hz 1).symm.trans h₁)
  · have hend := hasCompactSupport_iff_eventuallyEq.mp hc
    rw [coclosedCompact_eq_cocompact] at hend
    simpa using integral_of_hasDerivAt_of_tendsto
      (fun t => (hD t).hasDerivAt) hi (hend.filter_mono atBot_le_cocompact).tendsto
      (hend.filter_mono atTop_le_cocompact).tendsto

theorem flight_time {V : ℝ → ℝ} (hc : HasCompactSupport V) (X : ℝ → ℝ) (σ R : ℝ) :
    TimeCompact (flight V X σ R) := by
  obtain ⟨C,hC⟩ := hc.isCompact.exists_bound_of_continuousOn (continuous_id (X := ℝ)).continuousOn
  refine ⟨C, fun p hp => ?_⟩
  have hv : V (p 0) = 0 := by
    by_contra hn
    exact hp.not_ge (by simpa using hC _ (subset_tsupport V hn))
  funext i
  fin_cases i <;> simp [flight, hv]

theorem flight_wall (V X : ℝ → ℝ) (σ R : ℝ) :
    wall (flight V X σ R) = strain (flight V X σ R) := by
  have hz : (fun q => flight V X σ R q 1) = (fun _ => (0 : ℝ)) := rfl
  funext p
  simp only [strain, wall, hz, D, fderiv_const_apply, zero_apply]
  ring

private theorem comb_conn_left {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) (a : ℝ) (x y z : E) :
    conn b p (a • x + y) z = a • conn b p x z + conn b p y z := by
  funext i
  fin_cases i <;> simp [conn_eval hb, spatial, spatialT] <;> ring

private theorem comb_conn_right {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) (a : ℝ) (x y z : E) :
    conn b p z (a • x + y) = a • conn b p z x + conn b p z y := by
  funext i
  fin_cases i <;> simp [conn_eval hb, spatial, spatialT] <;> ring

private theorem comb_riemann {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) (a : ℝ) (x y z u : E) :
    riemann b p u (a • x + y) z = a • riemann b p u x z + riemann b p u y z ∧
    riemann b p u z (a • x + y) = a • riemann b p u z x + riemann b p u z y := by
  have hf : frame b p (a • x + y) = a • frame b p x + frame b p y := by
    funext i
    fin_cases i <;> simp [frame] <;> ring
  have hbr : bracket b p u (a • x + y) = a • bracket b p u x + bracket b p u y := by
    funext i
    fin_cases i <;> simp [bracket_eval hb, spatial] <;> ring
  have hd (v w r s : E) :
      fderiv ℝ (fun q => a • conn b q v w + conn b q r s) p =
        a • fderiv ℝ (fun q => conn b q v w) p + fderiv ℝ (fun q => conn b q r s) p := by
    rw [fderiv_fun_add (f := fun q => a • conn b q v w) ((conn_diff hb v w p).const_smul a) (conn_diff hb r s p),
      fderiv_fun_const_smul (conn_diff hb v w p)]
  constructor <;>
    simp only [riemann, iterConn, comb_conn_left hb, comb_conn_right hb, hf, hbr, hd,
      map_add, map_smul, add_apply, smul_apply, smul_sub, smul_add] <;> abel

private theorem comb_ricci {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) (a : ℝ) (x y z : E) :
    ricci b p (a • x + y) z = a * ricci b p x z + ricci b p y z ∧
    ricci b p z (a • x + y) = a * ricci b p z x + ricci b p z y := by
  have hf : coframe b p (a • x + y) = a • coframe b p x + coframe b p y := by
    funext i
    fin_cases i <;> simp [coframe] <;> ring
  constructor
  · simp only [ricci, hf, (comb_riemann hb p a _ _ _ _).1, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Finset.sum_add_distrib, Finset.mul_sum]
  · simp only [ricci, hf, (comb_riemann hb p a _ _ _ _).2, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Finset.sum_add_distrib, Finset.mul_sum]

theorem unique_stress {b : Shift} (hb : ContDiff ℝ ∞ b) (Λ κ : ℝ) (hκ : 0 < κ) :
    ∃! T : TotalStress, EinsteinLaw b Λ κ T := by
  let f := fun p v w => (ricci b p v w - scalarCurv b p / 2 * g b p v w + Λ * g b p v w) / κ
  have hl (p : E) (a : ℝ) (x y z : E) : f p (a • x + y) z = a * f p x z + f p y z := by
    simp only [f, (comb_ricci hb p a x y z).1, g, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have hr (p : E) (a : ℝ) (x y z : E) : f p z (a • x + y) = a * f p z x + f p z y := by
    simp only [f, (comb_ricci hb p a x y z).2, g, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  let F (p : E) : E →ₗ[ℝ] E →ₗ[ℝ] ℝ := LinearMap.mk₂ ℝ (f p)
    (fun x y z => by simpa using hl p 1 x y z)
    (fun a x z => by
      have h0 : f p 0 z = 0 := by simpa using hl p 1 0 0 z
      simpa [h0] using hl p a x 0 z)
    (fun z x y => by simpa using hr p 1 x y z)
    (fun a z x => by
      have h0 : f p z 0 = 0 := by simpa using hr p 1 0 0 z
      simpa [h0] using hr p a x 0 z)
  let T : TotalStress := fun p => LinearMap.toContinuousLinearMap
    (LinearMap.toContinuousLinearMap.toLinearMap.comp (F p))
  have hT : EinsteinLaw b Λ κ T := by
    intro p v w
    change _ = κ * f p v w
    exact (mul_div_cancel₀ _ hκ.ne').symm
  refine ⟨T, hT, fun S hS => ?_⟩
  funext p
  ext v w
  exact mul_left_cancel₀ hκ.ne' ((hS p v w).symm.trans (hT p v w))

theorem anec_deficit {b : Shift} {γ : ℝ → E} (hl : TransverseLine b γ)
    (hi : Integrable (RicciAlong b γ))
    (he : (∫ t, RicciAlong b γ t) = -(∫ t, wall b (γ t)))
    (hn : (∫ t, RicciAlong b γ t) < 0)
    (Λ κ : ℝ) (T : TotalStress) (hκ : 0 < κ) (hT : EinsteinLaw b Λ κ T) :
    Integrable (stressAlong T γ) ∧ (∫ t, stressAlong T γ t) = -(∫ t, wall b (γ t)) / κ ∧
      (∫ t, stressAlong T γ t) < 0 := by
  have hm : stressAlong T γ = fun t => RicciAlong b γ t / κ := by
    funext t
    have hnull := (hl.2.2.2.2.1 t).2.2.1
    have eq := hT (γ t) (deriv γ t) (deriv γ t)
    rw [hnull, mul_zero, mul_zero, sub_zero, add_zero] at eq
    exact (eq_div_iff hκ.ne').mpr ((mul_comm _ _).trans eq.symm)
  rw [hm, integral_div]
  exact ⟨hi.div_const κ, by rw [he], div_neg_of_neg_of_pos hn hκ⟩

lemma sharp_lower (b : Shift) (p v : E) : sharp b p (lower b p v) = v := by
  funext i; fin_cases i <;> norm_num [sharp, lower, g, e, Pi.single_apply] <;> ring

lemma lower_sharp (b : Shift) (p a : E) : lower b p (sharp b p a) = a := by
  funext i; fin_cases i <;> norm_num [sharp, lower, g, e, Pi.single_apply]
  ring

theorem strain_eq (b : Shift) (p : E) : strain b p = expansion b p ^ 2 / 2 + shear b p := by
  unfold strain expansion shear
  ring

theorem shear_nonneg (b : Shift) (p : E) : 0 ≤ shear b p := by
  unfold shear
  positivity

theorem continuous_shear {b : Shift} (hb : ContDiff ℝ ∞ b) : Continuous (shear b) := by
  have hd (i : Fin 4) (j : Fin 2) := (d_smooth hb j i).continuous
  exact ((((hd 1 0).sub (hd 2 1)).pow 2).add (((hd 2 0).add (hd 1 1)).pow 2)).div_const 2

theorem conformal_clock {b : Shift} {α : E → ℝ} (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    {γ : ℝ → E} (hγ : Ray b γ) (hach : Achronal b γ) (hc : ClockComplete α γ) :
    ∃ η : ℝ → E, (∀ t, η (jordanClock α γ t) = γ t) ∧ range η = range γ ∧
      JordanRay b α η ∧ JordanAchronal b α η := by
  have hcont : Continuous γ := continuous_iff_continuousAt.mpr (fun t => (hγ t).continuousAt)
  have hi : Continuous (fun x => (α (γ x))⁻¹) :=
    (ha.continuous.comp hcont).inv₀ (fun x => (hp (γ x)).ne')
  have hd (t : ℝ) : HasDerivAt (jordanClock α γ) (α (γ t))⁻¹ t :=
    intervalIntegral.integral_hasDerivAt_right (hi.intervalIntegrable 0 t)
      (hi.stronglyMeasurableAtFilter _ _) hi.continuousAt
  have hmono : StrictMono (jordanClock α γ) := strictMono_of_deriv_pos (fun t => by
    rw [(hd t).deriv]; exact inv_pos.mpr (hp _))
  have hsurj := (continuous_iff_continuousAt.mpr (fun t => (hd t).continuousAt)).surjective hc.1 hc.2
  let ι : ℝ ≃o ℝ := hmono.orderIsoOfSurjective _ hsurj
  have dinv (s : ℝ) : HasDerivAt ι.symm (α (γ (ι.symm s))) s := by
    have h : ∀ᶠ y in 𝓝 s, jordanClock α γ (ι.symm y) = y :=
      Eventually.of_forall (fun y => ι.apply_symm_apply y)
    simpa using HasDerivAt.of_local_left_inverse ι.symm.continuous.continuousAt (hd (ι.symm s))
      (inv_ne_zero (hp _).ne') h
  have hrg : range (γ ∘ ι.symm) = range γ := by
    rw [range_comp, ι.symm.surjective.range_eq, image_univ]
  refine ⟨γ ∘ ι.symm, fun t => congrArg γ (ι.symm_apply_apply t), hrg, ?_, ?_⟩
  · exact fun s => (hγ (ι.symm s)).scomp s (dinv s)
  · rintro c a d ⟨had,hac,hv⟩ ha' hd'
    rw [hrg] at ha' hd'
    refine hach c a d ⟨had,hac,?_⟩ ha' hd'
    filter_upwards [hv] with s hs
    obtain ⟨v,hv',ht,hf⟩ := hs
    have h := inv_pos.mpr (hp (c s))
    exact ⟨v,hv',neg_of_mul_neg_right ht h.le,neg_of_mul_neg_right hf h.le⟩

theorem jordan_ray_smooth {b : Shift} {α : E → ℝ} (hb : ContDiff ℝ ∞ b)
    (ha : ContDiff ℝ ∞ α) {η : ℝ → E} (hη : JordanRay b α η) : ContDiff ℝ ∞ η := by
  have hK : ContDiff ℝ ∞ (K b) := by
    apply contDiff_pi.mpr
    intro i
    fin_cases i
    · exact contDiff_const
    · exact contDiff_pi.mp hb 0
    · exact contDiff_pi.mp hb 1
    · exact contDiff_const
  have hk : ContDiff ℝ ∞ (jordanK b α) := ha.smul hK
  have hd : Differentiable ℝ η := fun t => (hη t).differentiableAt
  refine contDiff_infty.mpr ?_
  intro n
  induction n with
  | zero => simpa using hd.continuous
  | succ n ih =>
    rw [Nat.cast_succ, contDiff_succ_iff_deriv]
    refine ⟨hd, fun h => absurd h (by simp), ?_⟩
    have he : deriv η = jordanK b α ∘ η := funext fun t => (hη t).deriv
    rw [he]
    exact (contDiff_infty.mp hk n).comp ih

def JordanBound (R θ q : ℝ → ℝ) : Prop :=
  ∀ F P M : ℝ → ℝ, ContDiff ℝ ∞ F → (∀ s, 0 < F s) → Continuous P → Continuous M →
    (∀ s, (deriv F s)^2 / (2 * F s) ≤ P s) →
    (∀ s, F s * R s = M s + P s + deriv (deriv F) s) →
    (∀ a b d ε : ℝ, a ≤ b → 0 < ε → ∃ L : ℝ, d ≤ L ∧ 0 ≤ L ∧
      (∫ s in (a-L)..(b+L), M s) < -(∫ s in a..b, jordanBulk θ q F P s) + ε) ∧
    (∃ δ : ℝ, 0 < δ ∧ ∀ U V : ℝ, ∃ L : ℝ, 0 ≤ L ∧
      (∫ s in (-(U+L))..(V+L), M s) < -δ)

private lemma j_square (f y θ p q A Q : ℝ) (hf : 0 < f) (hq : 0 ≤ q)
    (hp : y^2 / (2*f) ≤ p) (ha : A = -(f*θ) - y)
    (hQ : Q = f * (q + (θ - y/f)^2 / 2) + p - y^2 / (2*f)) (x h : ℝ) :
    x^2*Q ≥ x*h*(A+2*y)/2 - f*h^2/8 := by
  subst A Q
  have hq' := mul_nonneg hf.le hq
  have h₁ := mul_le_mul_of_nonneg_left hp (sq_nonneg x)
  have h₂ := mul_nonneg (sq_nonneg x) hq'
  have h₃ := mul_nonneg hf.le (sq_nonneg (x*(θ-y/f)+h/2))
  have he : x^2*(f*(q+(θ-y/f)^2 / 2)+p-y^2/(2*f)) -
      (x*h*(-(f*θ)-y+2*y)/2 - f*h^2/8) =
      x^2*(f*q) + x^2*p - x^2*(y^2/(2*f)) + f*(x*(θ-y/f)+h/2)^2/2 := by
    field_simp
    ring
  linarith only [he,h₁,h₂,h₃]

private lemma j_fused (f g r s A B Q T h : ℝ) (hf : 0 < f) (hg : 0 < g)
    (hh : 0 < h) (hd : h ≤ A-B)
    (hp : ∀ x z : ℝ, x^2*Q ≥ x*z*(A+2*r)/2 - f*z^2/8)
    (hm : ∀ x z : ℝ, x^2*T ≥ x*z*(B+2*s)/2 - g*z^2/8) :
    ((r-s)*h - (f+g)*(Q+T))/h^2 + 3/8 ≤ 0 := by
  have hf' := add_pos hf hg
  have e := mul_le_mul_of_nonneg_left hd (mul_pos hf' hh).le
  have : (f+g) * (((r-s)*h - (f+g)*(Q+T)) + 3/8*h^2) ≤ 0 := by
    linarith only [e,hp (f+g) h,hm (f+g) (-h)]
  have h₁ := nonpos_of_mul_nonpos_right this hf'
  rw [← le_sub_iff_add_le, div_le_iff₀ (sq_pos_of_pos hh)]
  linarith

private lemma j_cutoff {F A Q M : ℝ → ℝ}
    (hf : Differentiable ℝ F) (hf0 : ∀ x, 0 < F x)
    (hc : Continuous Q) (hn : ∀ x, 0 ≤ Q x) (hm : Continuous M)
    (ha : ∀ x, HasDerivAt A (M x + Q x) x)
    (hs : ∀ t x z : ℝ, x^2 * Q t ≥ x*z*(A t + 2*deriv F t)/2 - F t*z^2/8)
    (a b d ε : ℝ) (hab : a ≤ b) (he : 0 < ε) :
    ∃ L : ℝ, d ≤ L ∧ 0 ≤ L ∧ (∫ s in (a-L)..(b+L), M s) < -(∫ s in a..b, Q s) + ε := by
  let G (x : ℝ) := ∫ s in (0:ℝ)..x, Q s
  have hG (x : ℝ) : HasDerivAt G (Q x) x :=
    intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable 0 x)
      (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
  have hI (l r : ℝ) : (∫ s in l..r, Q s) = G r - G l :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hG x) (hc.intervalIntegrable _ _)
  have hJ (l r : ℝ) : (∫ s in l..r, M s) + (∫ s in l..r, Q s) = A r - A l := by
    rw [← intervalIntegral.integral_add (hm.intervalIntegrable l r) (hc.intervalIntegrable l r)]
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => ha x)
      ((hm.add hc).intervalIntegrable _ _)
  let H (x : ℝ) := G (b+x) - G (a-x) - (G b - G a) + ε
  let W (x : ℝ) := F (b+x) + F (a-x)
  let v (x : ℝ) := W x / H x + (3/8)*x
  let D := max d 0
  have Hpos (x : ℝ) (hx : D ≤ x) : 0 < H x := by
    have hx0 := (le_max_right d (0:ℝ)).trans hx
    have hi := intervalIntegral.integral_mono_interval (μ := volume)
      (show a-x ≤ a by linarith) hab (show b ≤ b+x by linarith)
      (Filter.Eventually.of_forall hn) (hc.intervalIntegrable _ _)
    rw [hI,hI] at hi
    unfold H
    linarith
  by_contra! h
  have dec (x : ℝ) (hx : D ≤ x) : ∃ y : ℝ, HasDerivAt v y x ∧ y ≤ 0 := by
    have hp : HasDerivAt (fun t : ℝ => b+t) 1 x := (hasDerivAt_id' x).const_add _
    have hn' : HasDerivAt (fun t : ℝ => a-t) (-1) x := (hasDerivAt_id' x).const_sub _
    have dh : HasDerivAt H (Q (b+x)+Q (a-x)) x := by
      simpa only [Function.comp_def, mul_one, mul_neg_one, sub_neg_eq_add] using
        (((((hG (b+x)).comp x hp).fun_sub ((hG (a-x)).comp x hn')).sub_const (G b - G a)).add_const ε)
    have dw : HasDerivAt W (deriv F (b+x)-deriv F (a-x)) x := by
      simpa only [W, Function.comp_def, mul_one, mul_neg_one, sub_eq_add_neg] using
        ((((hf (b+x)).hasDerivAt).comp x hp).fun_add (((hf (a-x)).hasDerivAt).comp x hn'))
    have hb := h x ((le_max_left _ _).trans hx) ((le_max_right _ _).trans hx)
    have hi := hJ (a-x) (b+x)
    rw [hI] at hb hi
    have hd : H x ≤ A (b+x)-A (a-x) := by unfold H; linarith only [hb,hi]
    refine ⟨_, (dw.div dh (Hpos x hx).ne').fun_add ((hasDerivAt_id' x).const_mul (3/8:ℝ)), ?_⟩
    rw [mul_one]
    exact j_fused _ _ _ _ _ _ _ _ _ (hf0 _) (hf0 _) (Hpos x hx) hd (hs _) (hs _)
  have hant : AntitoneOn v (Ici D) := by
    refine antitoneOn_of_deriv_nonpos (convex_Ici D) ?_ ?_ ?_
    · exact fun x hx => (dec x hx).choose_spec.1.continuousAt.continuousWithinAt
    · exact fun x hx => (dec x (interior_subset hx)).choose_spec.1.differentiableAt.differentiableWithinAt
    · intro x hx
      obtain ⟨y,hy,hy'⟩ := dec x (interior_subset hx)
      exact hy.deriv.le.trans hy'
  let X := max D (8 * v D / 3 + 1)
  have hx : D ≤ X := le_max_left _ _
  have ht := hant (mem_Ici.mpr le_rfl) (mem_Ici.mpr hx) hx
  have ht' : W X / H X + (3/8)*X ≤ v D := ht
  have hw : 0 < W X / H X := div_pos (add_pos (hf0 _) (hf0 _)) (Hpos _ hx)
  exact (by linarith only [hw,ht', show 8 * v D / 3 + 1 ≤ X from le_max_right _ _] : False)

theorem jordan_end {R θ q : ℝ → ℝ} (hθ : ContDiff ℝ ∞ θ) (hq : Continuous q)
    (hq0 : ∀ s, 0 ≤ q s) (hqpos : ∃ s, 0 < q s)
    (hr : ∀ s, R s = -deriv θ s - (θ s)^2 / 2 - q s) : JordanBound R θ q := by
  intro F P M hF hF0 hP hM hP0 hproj
  obtain ⟨hf,hf'⟩ := contDiff_infty_iff_deriv.mp hF
  let A (s : ℝ) := -(F s * θ s) - deriv F s
  let Q := jordanBulk θ q F P
  have hc : Continuous Q := by
    have F' := hf'.continuous
    have hn (s : ℝ) := (hF0 s).ne'
    have hd (s : ℝ) : 2 * F s ≠ 0 := mul_ne_zero (by norm_num) (hn s)
    unfold Q jordanBulk
    fun_prop (disch := aesop)
  have hlow (s : ℝ) : F s * q s ≤ Q s := by
    unfold Q jordanBulk
    linarith only [hP0 s, mul_nonneg (hF0 s).le (sq_nonneg (θ s - deriv F s / F s))]
  have hn (s : ℝ) : 0 ≤ Q s := (mul_nonneg (hF0 s).le (hq0 s)).trans (hlow s)
  have ha (s : ℝ) : HasDerivAt A (M s + Q s) s := by
    have hu := (((hf s).hasDerivAt.mul ((contDiff_infty_iff_deriv.mp hθ).1 s).hasDerivAt).neg).sub
      ((contDiff_infty_iff_deriv.mp hf').1 s).hasDerivAt
    have he : -(deriv F s * θ s + F s * deriv θ s) - deriv (deriv F) s = M s + Q s := by
      have hp := hproj s
      rw [hr] at hp
      have hp' : M s = F s * (-deriv θ s - (θ s)^2 / 2 - q s) - P s - deriv (deriv F) s := by linarith only [hp]
      rw [hp']
      unfold Q jordanBulk
      have hv := hF0 s
      field_simp
      ring
    rw [← he]
    exact hu
  have cut := j_cutoff hf hF0 hc hn hM ha (fun t =>
    j_square (F t) (deriv F t) (θ t) (P t) (q t) (A t) (Q t) (hF0 t) (hq0 t) (hP0 t) rfl rfl)
  refine ⟨cut, ?_⟩
  obtain ⟨t,ht⟩ := hqpos
  let a := t - 1
  let b := t + 1
  let C := ∫ s in a..b, Q s
  have hab : a < b := by unfold a b; linarith
  have hC : 0 < C := intervalIntegral.integral_pos hab hc.continuousOn (fun x _ => hn x)
    ⟨t, ⟨by unfold a; linarith,by unfold b; linarith⟩, (mul_pos (hF0 t) ht).trans_le (hlow t)⟩
  refine ⟨C/2, half_pos hC, ?_⟩
  intro U V
  let d := max 0 (max (-U-a) (b-V))
  have hd : 0 ≤ d := le_max_left _ _
  have hl : -(U+d) ≤ a := by
    have hd' : -U-a ≤ d := (le_max_left _ _).trans (le_max_right _ _)
    linarith
  have hr' : b ≤ V+d := by
    have hd' : b-V ≤ d := (le_max_right _ _).trans (le_max_right _ _)
    linarith
  have hi : C ≤ ∫ s in (-(U+d))..(V+d), Q s :=
    intervalIntegral.integral_mono_interval hl hab.le hr' (Filter.Eventually.of_forall hn)
      (hc.intervalIntegrable _ _)
  obtain ⟨L,_,hL,hcut⟩ := cut (-(U+d)) (V+d) 0 (C/2) (hl.trans (hab.le.trans hr')) (half_pos hC)
  refine ⟨d+L,add_nonneg hd hL,?_⟩
  rw [show -(U+(d+L)) = -(U+d)-L by ring, ← add_assoc V d L]
  exact hcut.trans_le (by linarith only [hi])

theorem jordan_anec_deficit {M : ℝ → ℝ} (hd : ∃ δ : ℝ, 0 < δ ∧ ∀ U V : ℝ, ∃ L : ℝ, 0 ≤ L ∧
    (∫ s in (-(U+L))..(V+L), M s) < -δ) : ANECDeficit M := by
  refine ⟨hd, ?_⟩
  obtain ⟨δ,hδ,ht⟩ := hd
  have hcenter (a b I : ℝ) (hI : Tendsto (fun r : ℝ => ∫ s in (a-r)..(b+r), M s)
      atTop (𝓝 I)) : I < 0 := by
    by_contra! h
    obtain ⟨r,hr⟩ := eventually_atTop.mp (hI.eventually_const_le (show -δ < I by linarith))
    obtain ⟨L,hL,hlt⟩ := ht (r-a) (b+r)
    rw [show -(r-a+L) = a-(r+L) by ring, add_assoc] at hlt
    exact hlt.not_ge (hr (r+L) (by linarith))
  refine ⟨?_,hcenter,?_⟩
  · intro I hI
    refine hcenter 0 0 I ?_
    simpa [Function.comp_def] using hI.comp ((show Tendsto (fun x : ℝ => x) atTop atTop from tendsto_id).prodMk tendsto_id)
  · intro hi
    refine hcenter 0 0 _ ?_
    simpa using intervalIntegral_tendsto_integral hi tendsto_neg_atTop_atBot tendsto_id

theorem projected_deficit {b : Shift} {α : E → ℝ} {η : ℝ → E}
    (hsm : ContDiff ℝ ∞ η) (haff : JordanAffine b α η)
    (hbound : JordanBound (jordanRicciAlong b α η) (jordanExpansion b α ∘ η) (screenAlong b α η))
    (φ : E → ℝ) (F h : ℝ → ℝ) (T : TotalStress) (hlaw : JordanLaw b α φ F h T) :
    JordanDeficit (jordanExpansion b α ∘ η) (screenAlong b α η)
      (F ∘ φ ∘ η) (kineticAlong φ h η) (stressAlong T η) := by
  obtain ⟨hφ,hF,hh,hpos,hT,_,heq⟩ := hlaw
  have hc := hsm.continuous
  have hd := hsm.continuous_deriv (by simp)
  have hM : Continuous (stressAlong T η) := ((hT.comp hc).clm_apply hd).clm_apply hd
  have hP : Continuous (kineticAlong φ h η) := (hh.continuous.comp (hφ.continuous.comp hc)).mul
    (((hφ.comp hsm).continuous_deriv (by simp)).pow 2)
  obtain ⟨hcut,hneg⟩ := hbound (F ∘ φ ∘ η) (kineticAlong φ h η) (stressAlong T η)
    (hF.comp (hφ.comp hsm)) (fun s => hpos (η s)) hP hM
    (fun s => (heq η haff s).1) (fun s => (heq η haff s).2)
  exact ⟨hcut,jordan_anec_deficit hneg⟩

theorem geometric_deficit {R θ q : ℝ → ℝ} (hc : Continuous R) (hbound : JordanBound R θ q) :
    JordanDeficit θ q (fun _ => 1) (fun _ => 0) R := by
  obtain ⟨hcut,hneg⟩ := hbound (fun _ => 1) (fun _ => 0) R contDiff_const
    (fun _ => one_pos) continuous_const hc (fun _ => by simp) (fun _ => by simp)
  exact ⟨hcut,jordan_anec_deficit hneg⟩

section
variable {b : Shift} {α : E → ℝ}

lemma jordan_expansion_smooth (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) :
    ContDiff ℝ ∞ (jordanExpansion b α) := by
  have hK : ContDiff ℝ ∞ (K b) := by
    apply contDiff_pi.mpr
    intro i
    fin_cases i <;> simp [K, pt] <;> first | exact contDiff_const | exact b_smooth hb _
  exact (ha.mul ((d_smooth hb 0 1).add (d_smooth hb 1 2))).sub
    ((ha.fderiv_right (m := ∞) (by simp)).clm_apply hK)

lemma coframe_smul (b : Shift) (p v : E) (c : ℝ) :
    coframe b p (c • v) = c • coframe b p v := by
  funext i; fin_cases i <;> simp [coframe] <;> ring

lemma frame_smul (b : Shift) (p v : E) (c : ℝ) :
    frame b p (c • v) = c • frame b p v := by
  funext i; fin_cases i <;> simp [frame] <;> ring

lemma jordanFrame_coframe (hp : ∀ p, 0 < α p) (b : Shift) (p v : E) :
    jordanFrame b α p (jordanCoframe b α p v) = v := by
  rw [jordanFrame, jordanCoframe, frame_smul, frame_coframe, smul_inv_smul₀ (hp p).ne']

lemma jordanCoframe_frame (hp : ∀ p, 0 < α p) (b : Shift) (p v : E) :
    jordanCoframe b α p (jordanFrame b α p v) = v := by
  rw [jordanCoframe, jordanFrame, coframe_smul, coframe_frame, inv_smul_smul₀ (hp p).ne']

lemma lower_smul (b : Shift) (p v : E) (c : ℝ) :
    lower b p (c • v) = c • lower b p v := by
  funext i; simp [lower, g]; ring

lemma jordanDg_eval (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p u v w : E) : jordanDg b α p u v w =
    (α p)⁻¹ * dg b p u v w - (α p ^ 2)⁻¹ * fderiv ℝ α p u * g b p v w := by
  have hd (i : Fin 2) := (b_smooth hb i).differentiable (by simp) p
  have hg : DifferentiableAt ℝ (fun q => g b q v w) p := by
    unfold Shift at b
    unfold g
    fun_prop
  have hi := (hasDerivAt_inv (hp p).ne').comp_hasFDerivAt p
    ((ha.differentiable (by simp) p).hasFDerivAt)
  unfold Function.comp at hi
  unfold jordanDg jordanMetric dg
  rw [fderiv_fun_mul hi.differentiableAt hg, hi.fderiv]
  simp
  ring

lemma jordanGamma_scaled (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p v w : E) :
    jordanGamma b α p (α p • v) (α p • w) = α p ^ 2 • Gamma b p v w +
      (α p / 2) • (g b p v w • sharp b p (fun i => D i α p) -
        fderiv ℝ α p v • w - fderiv ℝ α p w • v) := by
  have hl : Function.LeftInverse (sharp b p) (lower b p) := sharp_lower b p
  have hadd (x y : E) : lower b p (x + y) = lower b p x + lower b p y := by
    funext i; simp [lower, g]; ring
  have hsub (x y : E) : lower b p (x - y) = lower b p x - lower b p y := by
    funext i; simp [lower, g]; ring
  have h₁ (x y z : E) : dg b p (α p • x) (α p • y) z = α p ^ 2 * dg b p x y z := by
    simp [dg_eval hb, db]; ring
  have h₂ (x y z : E) : dg b p x (α p • y) (α p • z) = α p ^ 2 * dg b p x y z := by
    simp [dg_eval hb, db]; ring
  have h₃ (x y : E) : g b p (α p • x) y = α p * g b p x y := by simp [g]; ring
  have h₄ (x y : E) : g b p x (α p • y) = α p * g b p x y := by simp [g]; ring
  apply hl.injective
  simp only [jordanGamma, jordanSharp, Gamma, lower_smul, lower_sharp, hadd, hsub]
  funext i
  simp only [Pi.smul_apply, Pi.add_apply, Pi.sub_apply, smul_eq_mul, jordanDg_eval hb ha hp,
    h₁, h₂, h₃, h₄, map_smul, lower, D]
  have h := (hp p).ne'
  field_simp
  ring

lemma jordanDFrame_eval (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (p v w : E) :
    jordanDFrame b α p v w = α p ^ 2 • dFrame b p v w +
      (α p * fderiv ℝ α p (frame b p v)) • frame b p w := by
  unfold jordanDFrame jordanFrame dFrame
  rw [fderiv_fun_smul (ha.differentiable (by simp) p) (frame_diff hb w p)]
  simp [smul_smul, pow_two]

-- Components of dα in the base frame, its η-dual and the flat pairing.
def jCov (b : Shift) (α : E → ℝ) (p : E) : E := fun i => fderiv ℝ α p (frame b p (e i))

def jPair (x y : E) : ℝ := x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3

def jDual (x : E) : E := ![-x 0, x 1, x 2, x 3]

def jFlat (v w : E) : ℝ := -(v 0 * w 0) + v 1 * w 1 + v 2 * w 2 + v 3 * w 3

lemma jCov_eval (b : Shift) (α : E → ℝ) (p v : E) :
    fderiv ℝ α p (frame b p v) = jPair (jCov b α p) v := by
  have h : ∀ w : E, fderiv ℝ α p (frame b p w) =
      (frame b p w) 0 * D 0 α p + (frame b p w) 1 * D 1 α p +
      (frame b p w) 2 * D 2 α p + (frame b p w) 3 * D 3 α p := fun _ => apply_basis _ _
  simp only [jPair, jCov, h]
  norm_num [frame, e, Pi.single_apply]
  ring

lemma jCov_dual (b : Shift) (α : E → ℝ) (p : E) :
    coframe b p (sharp b p (fun i => D i α p)) = jDual (jCov b α p) := by
  have h : ∀ w : E, fderiv ℝ α p (frame b p w) =
      (frame b p w) 0 * D 0 α p + (frame b p w) 1 * D 1 α p +
      (frame b p w) 2 * D 2 α p + (frame b p w) 3 * D 3 α p := fun _ => apply_basis _ _
  funext i
  fin_cases i <;> simp only [jDual, jCov, h] <;>
    norm_num [frame, coframe, sharp, e, Pi.single_apply]

lemma coframe_add (b : Shift) (p v w : E) :
    coframe b p (v + w) = coframe b p v + coframe b p w := by
  funext i; fin_cases i <;> simp [coframe] <;> ring

lemma coframe_sub (b : Shift) (p v w : E) :
    coframe b p (v - w) = coframe b p v - coframe b p w := by
  funext i; fin_cases i <;> simp [coframe] <;> ring

lemma jordanConn_eval (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p v w : E) : jordanConn b α p v w =
      α p • conn b p v w + (1 / 2 : ℝ) •
        (jPair (jCov b α p) v • w - jPair (jCov b α p) w • v + jFlat v w • jDual (jCov b α p)) := by
  simp only [jordanConn, jordanCoframe, jordanDFrame_eval hb ha, jordanFrame,
    jordanGamma_scaled hb ha hp, conn, coframe_add, coframe_sub, coframe_smul, coframe_frame,
    jCov_eval, jCov_dual, orthonormal_frame, jFlat]
  funext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  have h := (hp p).ne'
  field_simp
  ring

lemma jordanBracket_eval (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p v w : E) : jordanBracket b α p v w = α p • bracket b p v w +
      jPair (jCov b α p) v • w - jPair (jCov b α p) w • v := by
  simp only [jordanBracket, jordanCoframe, jordanDFrame_eval hb ha, bracket, coframe_sub,
    coframe_add, coframe_smul, coframe_frame, jCov_eval]
  funext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  have h := (hp p).ne'
  field_simp
  ring

@[simp] lemma jordanFrame_N (b : Shift) (α : E → ℝ) (p : E) :
    jordanFrame b α p N = jordanK b α p := by simp [jordanFrame, jordanK]

lemma jordanCoframe_K (hp : ∀ p, 0 < α p) (b : Shift) (p : E) :
    jordanCoframe b α p (jordanK b α p) = N := by
  rw [← jordanFrame_N, jordanCoframe_frame hp]

lemma jordanConn_NN (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p) (p : E) :
    jordanConn b α p N N = 0 := by
  have h : jFlat N N = 0 := by norm_num [jFlat, N]
  rw [jordanConn_eval hb ha hp, conn_NN hb, h]
  simp

lemma jordan_geodesic_field (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α)
    (hp : ∀ p, 0 < α p) (p : E) :
    fderiv ℝ (jordanK b α) p (jordanK b α p) =
      -jordanGamma b α p (jordanK b α p) (jordanK b α p) := by
  have h := congrArg (jordanFrame b α p) (jordanConn_NN hb ha hp p)
  have hz : jordanFrame b α p 0 = 0 := by
    funext i; fin_cases i <;> simp [jordanFrame, frame]
  simp only [jordanConn, jordanFrame_coframe hp, jordanDFrame, jordanFrame_N, hz] at h
  exact eq_neg_of_add_eq_zero_left h

theorem jordan_affine (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    {γ : ℝ → E} (hγ : JordanRay b α γ) : JordanAffine b α γ := by
  have hvel : deriv γ = jordanK b α ∘ γ := funext fun s => (hγ s).deriv
  intro s
  rw [hvel, Function.comp_apply]
  refine ⟨hγ s, by simpa [jordanK, K, pt] using hp (γ s), ?_, ?_⟩
  · simp [jordanMetric, jordanK, g, K, pt, mul_comm]
  · have hK : DifferentiableAt ℝ (K b) (γ s) := by
      simpa only [frame_N] using frame_diff hb N (γ s)
    have hd : DifferentiableAt ℝ (jordanK b α) (γ s) := (ha.differentiable (by simp) _).smul hK
    rw [← jordan_geodesic_field hb ha hp]
    exact hd.hasFDerivAt.comp_hasDerivAt s (hγ s)

lemma jCov_diff (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (p : E) (i : Fin 4) :
    DifferentiableAt ℝ (fun q => jCov b α q i) p :=
  ((ha.fderiv_right (m := ∞) (by simp)).differentiable (by simp) p).clm_apply
    (frame_diff hb (e i) p)

lemma jordanConn_diff (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p v w : E) : DifferentiableAt ℝ (fun q => jordanConn b α q v w) p := by
  have hc := jCov_diff hb ha p
  have hd := ha.differentiable (by simp) p
  have he := conn_diff hb v w p
  have hf : DifferentiableAt ℝ (fun q => jDual (jCov b α q)) p := by
    apply differentiableAt_pi.mpr
    intro i; fin_cases i <;> simp [jDual] <;> fun_prop
  simp only [jordanConn_eval hb ha hp, jPair]
  fun_prop

lemma jordan_trace (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p) :
    jordanExpansion b α = fun p => ∑ i, jordanConn b α p (e i) N i := by
  funext p
  rw [jordanExpansion, trace_conn hb, ← frame_N, jCov_eval]
  simp only [Fin.sum_univ_four, jordanConn_eval hb ha hp, jPair, jDual, jFlat, Pi.add_apply,
    Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  norm_num [N, e, Pi.single_apply]
  ring

lemma jordan_trace_deriv (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p v : E) : fderiv ℝ (jordanExpansion b α) p v =
      ∑ i, fderiv ℝ (fun q => jordanConn b α q (e i) N) p v i := by
  have hd (i : Fin 4) (_ : i ∈ Finset.univ) :
      DifferentiableAt ℝ (fun q => jordanConn b α q (e i) N i) p :=
    differentiableAt_pi.mp (jordanConn_diff hb ha hp p (e i) N) i
  rw [jordan_trace hb ha hp, fderiv_fun_sum hd, sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [fderiv_apply (jordanConn_diff hb ha hp p (e i) N) i]
  rfl

set_option maxHeartbeats 2500000 in
lemma jordan_quadratic (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p : E) :
    (∑ i, (jordanConn b α p N (jordanConn b α p (e i) N) i +
           jordanConn b α p (jordanBracket b α p (e i) N) N i)) =
    α p ^ 2 * strain b p - α p * expansion b p * fderiv ℝ α p (K b p) +
      (fderiv ℝ α p (K b p)) ^ 2 / 2 := by
  rw [← frame_N, jCov_eval]
  simp only [Fin.sum_univ_four, jordanConn_eval hb ha hp, jordanBracket_eval hb ha hp,
    conn_eval hb, bracket_eval hb, spatial, spatialT, jPair, jDual, jFlat,
    Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  norm_num [N, e, Pi.single_apply, strain, expansion]
  ring

lemma jordanIter_NN (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p x : E) : jordanIter b α p x N N = 0 := by
  simp only [jordanIter, jordanConn_NN hb ha hp, fderiv_const_apply, zero_apply, zero_add]
  rw [jordanConn_eval hb ha hp, conn_eval hb]
  funext i; fin_cases i <;> simp [spatial, spatialT, jPair, jFlat]

theorem jordan_ricci_K (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    (p : E) : jordanRicci b α p (jordanK b α p) (jordanK b α p) =
    -fderiv ℝ (jordanExpansion b α) p (jordanK b α p) - jordanExpansion b α p ^ 2 / 2 -
      α p ^ 2 * shear b p := by
  have hq : jordanExpansion b α p ^ 2 / 2 + α p ^ 2 * shear b p =
      (∑ i, (jordanConn b α p N (jordanConn b α p (e i) N) i +
           jordanConn b α p (jordanBracket b α p (e i) N) N i)) := by
    rw [jordan_quadratic hb ha hp, strain_eq, jordanExpansion]
    ring
  rw [sub_sub, hq, jordan_trace_deriv hb ha hp, ← Finset.sum_neg_distrib,
    ← Finset.sum_sub_distrib]
  unfold jordanRicci
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [jordanCoframe_K hp, jordanRiemann, jordanIter_NN hb ha hp]
  simp only [jordanIter, jordanFrame_N, Pi.sub_apply, Pi.add_apply, Pi.zero_apply]
  ring

theorem jordan_optical (hb : ContDiff ℝ ∞ b) (ha : ContDiff ℝ ∞ α) (hp : ∀ p, 0 < α p)
    {γ : ℝ → E} (hγ : JordanRay b α γ) (s : ℝ) :
    jordanRicci b α (γ s) (deriv γ s) (deriv γ s) = -deriv (jordanExpansion b α ∘ γ) s -
      (jordanExpansion b α (γ s))^2 / 2 - (α (γ s))^2 * shear b (γ s) := by
  have he := (jordan_expansion_smooth hb ha).differentiable (by simp) (γ s)
  rw [(hγ s).deriv, jordan_ricci_K hb ha hp, (he.hasFDerivAt.comp_hasDerivAt s (hγ s)).deriv]

end

private theorem jordan_for_line {b : Shift} (hb : ContDiff ℝ ∞ b) {γ : ℝ → E}
    (hline : TransverseLine b γ) {t : ℝ} (hp : 0 < shear b (γ t)) :
    ∀ α : E → ℝ, ContDiff ℝ ∞ α → (∀ x, 0 < α x) → ClockComplete α γ →
     ∃ η : ℝ → E, (∀ t, η (jordanClock α γ t) = γ t) ∧ range η = range γ ∧
       ContDiff ℝ ∞ η ∧ JordanRay b α η ∧ JordanAffine b α η ∧ JordanAchronal b α η ∧
       JordanDeficit (jordanExpansion b α ∘ η) (screenAlong b α η)
         (fun _ => 1) (fun _ => 0) (jordanRicciAlong b α η) ∧
       ∀ (φ : E → ℝ) (F h : ℝ → ℝ) (T : TotalStress), JordanLaw b α φ F h T →
         JordanDeficit (jordanExpansion b α ∘ η) (screenAlong b α η)
           (F ∘ φ ∘ η) (kineticAlong φ h η) (stressAlong T η) := by
  intro α ha hpos hcomplete
  obtain ⟨_,_,_,hγ,_,hac,_⟩ := hline
  obtain ⟨η,hηγ,hrange,hη,hach⟩ := conformal_clock ha hpos hγ hac hcomplete
  have hs := jordan_ray_smooth hb ha hη
  have hf := jordan_affine hb ha hpos hη
  refine ⟨η,hηγ,hrange,hs,hη,hf,hach,?_⟩
  let θ := jordanExpansion b α ∘ η
  let q := screenAlong b α η
  let R := jordanRicciAlong b α η
  have hθ : ContDiff ℝ ∞ θ := (jordan_expansion_smooth hb ha).comp hs
  have hq : Continuous q := ((ha.continuous.comp hs.continuous).pow 2).mul
    ((continuous_shear hb).comp hs.continuous)
  have hq0 (s : ℝ) : 0 ≤ q s := mul_nonneg (sq_nonneg _) (shear_nonneg b _)
  have hqpos : ∃ s, 0 < q s := by
    refine ⟨jordanClock α γ t,?_⟩
    unfold q screenAlong
    rw [hηγ]
    exact mul_pos (pow_pos (hpos _) _) hp
  have hr : ∀ s, R s = -deriv θ s - (θ s)^2 / 2 - q s := jordan_optical hb ha hpos hη
  have hR : Continuous R := by
    have he : R = fun s => -deriv θ s - (θ s)^2 / 2 - q s := funext hr
    rw [he]
    exact (((hθ.continuous_deriv (by simp)).neg).sub
      ((hθ.continuous.pow 2).div_const 2)).sub hq
  have hbound := jordan_end hθ hq hq0 hqpos hr
  exact ⟨geometric_deficit hR hbound, projected_deficit hs hf hbound⟩

theorem finite_mission : MissionStatement := by
  refine ⟨reversing_controls, ?_⟩
  intro V X σ R hV hc hn hX hσ hR b
  obtain ⟨hb, hm, hpos⟩ := flight_shape hV hc hX hσ hR
  have htime := flight_time hc X σ R
  refine ⟨hb, orthonormal_frame b, gInv_right b, unique_stress hb, ?_⟩
  intro p hy
  obtain ⟨γ, hγ, hl, hconst⟩ := bounded_line hb htime hm (fun _ => rfl) p
  have hs (t : ℝ) (ht : V t ≠ 0) : 0 < shear b (γ t) ∧ 0 < strain b (γ t) :=
    hpos (γ t) (by rw [hconst]; exact hy) (by rw [hl.2.1]; exact ht)
  obtain ⟨s, hvs⟩ := Function.ne_iff.mp hn
  obtain ⟨hiw, hi, he, hneg⟩ := bounded_strict hb htime hl (hs s hvs).2
  have hw : wall b = strain b := flight_wall V X σ R
  have heq : (∫ t, RicciAlong b γ t) = -(∫ t, wall b (γ t)) := by rw [hw]; exact he
  refine ⟨γ, hγ, hl, hconst, ?_, jordan_for_line hb hl (hs s hvs).1, ?_, hi, heq, hneg, anec_deficit hl hi heq hneg⟩
  · rw [hw]; exact hs
  · rw [hw]; exact hiw

end Plane
end
