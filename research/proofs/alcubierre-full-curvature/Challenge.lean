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
def B (b : Shift) (p : E) (i j : Fin 3) : ℝ := D i.succ (fun q => b q j) p
def K (b : Shift) (p : E) (i j : Fin 3) : ℝ := (B b p i j + B b p j i) / 2
def A (b : Shift) (p : E) (i j : Fin 3) : ℝ := (B b p i j - B b p j i) / 2
def θ (b : Shift) (p : E) : ℝ := ∑ i, K b p i i
def S (b : Shift) (p : E) (i j : Fin 3) : ℝ := K b p i j - if i = j then θ b p / 3 else 0
def Dn (b : Shift) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (N b p)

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

def traceTerm (b : Shift) (p : E) : ℝ :=
  ricci b p none none + scalar b p / 3

def electric (b : Shift) (p : E) (i j : Fin 3) : ℝ :=
  riemann b p (some i) none none (some j) + ricci b p (some i) (some j) / 2 -
    (if i = j then traceTerm b p / 2 else 0)

def coframe (b : Shift) (p v : E) : Idx → ℝ
  | none => v 0
  | some i => v i.succ - b p i * v 0

def ricciAt (b : Shift) (p v w : E) : ℝ :=
  ∑ x : Idx, ∑ y : Idx, coframe b p v x * coframe b p w y * ricci b p x y

def axis (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : E := N b p + r • e i.succ

def nullRicci (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : ℝ :=
  ricciAt b p (axis b p i r) (axis b p i r)


-- The whole six-direction trace is negative at one event, and a specific
-- future null direction at that event has negative Ricci contraction.
def AxisViolation (b : Shift) : Prop :=
  ∃ p, (∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) < 0 ∧
    ∃ (i : Fin 3) (r : ℝ), (r = 1 ∨ r = -1) ∧
      let v := axis b p i r
      v 0 = 1 ∧ g b p v (N b p) = -1 ∧ g b p v v = 0 ∧ ricciAt b p v v < 0

theorem full_obstruction :
  ∀ b : Shift, ContDiff ℝ ∞ b →
    (Tendsto (θ b) (cocompact E) (𝓝 0) → (∃ p i j, K b p i j ≠ 0) → AxisViolation b) ∧
    (HasCompactSupport b → b ≠ 0 → (∃ p i j, electric b p i j ≠ 0) ∧ AxisViolation b) := by
  sorry

end Warp
end
