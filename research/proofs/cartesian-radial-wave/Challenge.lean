import Mathlib

open scoped ContDiff
noncomputable section
namespace RadialBox

abbrev Scalar := ℝ → ℝ → ℝ → ℝ → ℝ
abbrev Ix := Fin 4

def dt (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h u x y z) t
def dx (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h t u y z) x
def dy (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h t x u z) y
def dz (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h t x y u) z

def part : Ix → Scalar → Scalar := ![dt, dx, dy, dz]
def grad (b : Scalar) (t x y z : ℝ) : Ix → ℝ := fun i => part i b t x y z
def hess (b : Scalar) (t x y z : ℝ) : Ix → Ix → ℝ :=
  fun i j => part i (part j b) t x y z

def rad (x y z : ℝ) := Real.sqrt (x^2 + y^2 + z^2)
def shift (I f : ℝ → ℝ) (m : ℝ) : Scalar :=
  fun t x y z => m * deriv I t * f (rad x y z)

/-- Reduced scalar curvature expression from the shift metric jet contraction.
The identification of this expression with curvature is separate. -/
def scalar (b : Scalar) : Scalar := fun t x y z =>
  2 * (dt (dx b) t x y z + b t x y z * dx (dx b) t x y z + (dx b t x y z)^2) +
    ((dy b t x y z)^2 + (dz b t x y z)^2)/2

/-- ∂μ(g^{μν} ∂ν u), determinant −1, signature −+++. -/
def wave (b u : Scalar) : Scalar := fun t x y z =>
  dt (fun s i j k => -dt u s i j k - b s i j k * dx u s i j k) t x y z +
  dx (fun s i j k => -(b s i j k) * dt u s i j k +
    (1 - (b s i j k)^2) * dx u s i j k) t x y z +
  dy (dy u) t x y z + dz (dz u) t x y z

def bend (f : ℝ → ℝ) (r : ℝ) := (deriv f r)^2 + f r * deriv (deriv f) r

/-- The expanded axial trace of the two-point obstruction, renamed here. -/
def axisTrace (I f : ℝ → ℝ) (m l c e h d t r σ : ℝ) : ℝ :=
  let a := m * deriv I t
  let v := m * deriv (deriv I) t
  let w := m * deriv (deriv (deriv I)) t
  let j := m * deriv (deriv (deriv (deriv I))) t
  let F := f r
  let P := deriv f r
  let Q := deriv (deriv f) r
  let T := deriv (deriv (deriv f)) r
  let K := deriv (deriv (deriv (deriv f))) r
  let D := bend f r
  let D1 := 3*P*Q + F*T
  let D2 := 3*Q^2 + 4*P*T + F*K
  let J := 2*F*(Q-P/r) + 3*P^2/2
  let b := a*F
  let bt := v*F
  let bx := σ*a*P
  let byy := a*P/r
  let R := 2*a^2*D + 2*σ*v*P
  let Rt := 4*a*v*D + 2*σ*w*P
  let Rtt := 4*(v^2+a*w)*D + 2*σ*j*P
  let Rx := 2*σ*a^2*D1 + 2*v*Q
  let Rxt := 4*σ*a*v*D1 + 2*w*Q
  let Rxx := 2*a^2*D2 + 2*σ*v*T
  let lap := 2*a^2*(D2+2*D1/r) - 4*a^2*J/r^2 + 2*σ*v*(T+2*Q/r-2*P/r^2)
  let box := lap - Rtt - 2*b*Rxt - bt*Rx - bx*Rt - 2*b*bx*Rx - b^2*Rxx
  let riemSq := 4*((-R/2)^2 - 4*(byy/2)^2)
  let ricSq := (-R/2)^2 + (R/2)^2 - 2*byy^2
  l*R + c*(riemSq-2*ricSq+R^2/3) + e*(riemSq-4*ricSq+R^2) + h*box + d*R^2

/-- No curvature jets or derivative identities are inputs. The first conjunct is
valid off axis as well. The second supplies the actual first/second shift jets
for the metric contraction and matches the full Cartesian divergence expression
to the expanded trace on each half-axis. Setting h=1 and the other coefficients
to zero isolates the wave identity. Radius zero is not tested. -/
theorem radial_box (I f : ℝ → ℝ) (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) :
    let b := shift I f m
    let a := m * deriv I t
    let v := m * deriv (deriv I) t
    let w := m * deriv (deriv (deriv I)) t
    (∀ x y z : ℝ, 0 < rad x y z →
      let r := rad x y z
      let n := x/r
      let P := deriv f r
      let Q := deriv (deriv f) r
      let J := 2*f r*(Q-P/r) + 3*P^2/2
      scalar b t x y z = a^2 * (2*bend f r - (1-n^2)*J) + 2*v*n*P) ∧
    (∀ r σ : ℝ, 0 < r → (σ = 1 ∨ σ = -1) →
      let x := σ*r
      let F := f r
      let P := deriv f r
      let Q := deriv (deriv f) r
      let R := scalar b t x 0 0
      let δ := hess b t x 0 0 2 2
      b t x 0 0 = a*F ∧
      grad b t x 0 0 = ![v*F, σ*a*P, 0, 0] ∧
      hess b t x 0 0 = ![![w*F, σ*v*P, 0, 0], ![σ*v*P, a*Q, 0, 0],
        ![0, 0, a*P/r, 0], ![0, 0, 0, a*P/r]] ∧
      ∀ l c e h d : ℝ, l*R + c*(R^2/3) + e*(4*δ^2) + h*wave b (scalar b) t x 0 0 + d*R^2 =
        axisTrace I f m l c e h d t r σ) := by
  sorry

end RadialBox
end
