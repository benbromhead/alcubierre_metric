import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Warp

abbrev E := Fin 4 → ℝ
abbrev P := Fin 3 → ℝ
abbrev Shift := E → P

def e (i : Fin 4) : E := Pi.single i 1
def D (i : Fin 4) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (e i)
def N (b : Shift) (p : E) : E := Fin.cons 1 (b p)
abbrev Idx := Option (Fin 3)
def frame (b : Shift) (p : E) : Idx → E
  | none => N b p
  | some i => e i.succ

def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + ∑ i : Fin 3, (v i.succ - b p i * v 0) * (w i.succ - b p i * w 0)

def sgn : Idx → ℝ
  | none => -1
  | some _ => 1

def df (b : Shift) (p : E) (x : Idx) (f : E → ℝ) : ℝ :=
  fderiv ℝ f p (frame b p x)

def bracket (b : Shift) (p : E) (x y : Idx) : E :=
  fun k => df b p x (fun q => frame b q y k) - df b p y (fun q => frame b q x k)

def c (b : Shift) (p : E) (x y z : Idx) : ℝ :=
  g b p (bracket b p x y) (frame b p z)

-- Koszul formula in an orthonormal frame, with output index raised.
def conn (b : Shift) (p : E) (x y z : Idx) : ℝ :=
  sgn z * (c b p x y z - c b p y z x + c b p z x y) / 2

-- Output component w of R(x,y)z.
def riemann (b : Shift) (p : E) (x y z w : Idx) : ℝ :=
  df b p x (fun q => conn b q y z w) - df b p y (fun q => conn b q x z w) +
  ∑ k : Idx, (conn b p y z k * conn b p x k w -
    conn b p x z k * conn b p y k w - sgn k * c b p x y k * conn b p k z w)

def ricci (b : Shift) (p : E) (x y : Idx) : ℝ :=
  ∑ k : Idx, riemann b p k x y k

def scalar (b : Shift) (p : E) : ℝ :=
  ∑ k : Idx, sgn k * ricci b p k k

-- Orthonormal frame trace of the Hessian; conn already has the output index raised.
def wave (b : Shift) (S : E → ℝ) (p : E) : ℝ :=
  ∑ i, sgn i * (df b p i (fun q => df b q i S) - ∑ j, conn b p i i j * df b p j S)

abbrev Slot := Idx × Idx × Idx × Idx

def component (b : Shift) (p : E) (I : Slot) : ℝ :=
  riemann b p I.1 I.2.1 I.2.2.1 I.2.2.2

-- All fixed homogeneous quadratics of frame components, including the zero one.
def netTrace (b : Shift) (d : ℝ) (C : Slot → Slot → ℝ) (p : E) : ℝ :=
  -scalar b p + d * wave b (scalar b) p +
    ∑ I, ∑ J, C I J * component b p I * component b p J

def tanhWall (σ R : ℝ) (q : P) : ℝ :=
  let r := Real.sqrt (∑ i, (q i)^2)
  (Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R))

def offset (X : ℝ → ℝ) (p : E) : P :=
  fun i => p i.succ - (Pi.single 0 (X (p 0)) : P) i

def launch (σ R : ℝ) (V X : ℝ → ℝ) : Shift :=
  fun p => Pi.single 0 (V (p 0) * tanhWall σ R (offset X p))

def track (X : ℝ → ℝ) (t : ℝ) (q : P) : E := Fin.cons t (q + Pi.single 0 (X t))

-- One sequence of times per launch and wave coefficient. It works eventually for
-- each fixed wall, quadratic, and pair of offsets on opposite sides (not uniformly).
theorem trace_onset {V X : ℝ → ℝ} {a : ℝ} (hV : ContDiff ℝ ∞ V)
    (hX : ∀ t, HasDerivAt X (V t) t) (hpast : ∀ t ≤ a, V t = 0)
    (hstart : ∀ T > a, ∃ t ∈ Ioo a T, V t ≠ 0) (d : ℝ) :
    ∃ s : ℕ → ℝ, Tendsto s atTop (𝓝[>] a) ∧
      ∀ σ R : ℝ, 0 < σ → 0 < R → ∀ C : Slot → Slot → ℝ,
        ∀ q r : P, 0 < q 0 → r 0 < 0 →
          ∀ᶠ n in atTop, netTrace (launch σ R V X) d C (track X (s n) q) *
            netTrace (launch σ R V X) d C (track X (s n) r) < 0 := by
  sorry

end Warp
end
