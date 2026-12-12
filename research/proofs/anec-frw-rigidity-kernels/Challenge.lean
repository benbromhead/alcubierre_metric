import Mathlib

open Set

noncomputable section
namespace FRWRigid

/-- Effective coupling on FRW_k: `F = 1 - 2β X - 2α (Y + 2X)`, `X = H² + k/a²`,
`Y = Ḣ - k/a²` (`R = 6(Y + 2X)`, Schouten slice eigenvalue `X/2`). -/
def Feff (α β k : ℝ) (a H Y : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + k / a t ^ 2) - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2))

/-- `(ρ + p)` of the classical part on FRW_k:
`N = -2 Y F + 2α (Ÿ + 3 H Ẏ + 4 Y (Ḣ - H²))`, `Ḣ = Y + k/a²`. -/
def Ncl (α β k : ℝ) (a H Y Y1 Y2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * Y t * Feff α β k a H Y t
    + 2 * α * (Y2 t + 3 * H t * Y1 t + 4 * Y t * (Y t + k / a t ^ 2 - H t ^ 2))

/-- `(ρ + p)` of the classical part on flat FRW in terms of `H` and its derivatives. -/
def Nflat (α β : ℝ) (H H1 H2 H3 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * H1 t + 4 * β * H t ^ 2 * H1 t + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t)

/-- The monotone quantity `Ω` of flat FRW (`x = 1/a`). -/
def Om (α β : ℝ) (x H H1 H2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  (-2 * α * H2 t - 12 * α * H t * H1 t + 2 * H t - (4 * β / 3 + 12 * α) * H t ^ 3) * x t ^ 3

/-- The companion quantity `Q = x³ (1 + 3α (Ḣ + (9/2) H²))`. -/
def Qf (α : ℝ) (x H H1 : ℝ → ℝ) (t : ℝ) : ℝ :=
  x t ^ 3 * (1 + 3 * α * (H1 t + 9 / 2 * H t ^ 2))

/-- **β-independent rigidity kernels for the trace-anomaly law on FRW.**
(1) FRW_k, any real `k`, `α > 0`, any `β`: scale factor `a > 0` on all of `ℝ`, `H = ȧ/a`,
`Y = Ḣ - k/a²` (on a null vector `R_kk = -2 Y (k^t)²`). If at every time with `Y > 0` the
effective coupling `F` is positive and `N = (ρ + p)_cl ≥ 0`, then `Y ≤ 0` at all times.
(2) Flat FRW, `x = 1/a`: `Ω' = -N x³ - 6 H² x³ + 4(β + 9α) H⁴ x³`,
`Q' = -(3/2) Ω + (117α/2 + 2β) ẋ³`; if `β + 9α ≤ 0` and `N ≥ 0` then `Ω` is nonincreasing, and
`Ω` constant forces `H ≡ 0`. -/
theorem frw_rigidity_kernels :
    (∀ (α β k : ℝ), 0 < α → ∀ (a H Y Y1 Y2 : ℝ → ℝ),
      (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) →
      (∀ t, HasDerivAt H (Y t + k / a t ^ 2) t) →
      (∀ t, HasDerivAt Y (Y1 t) t) →
      (∀ t, HasDerivAt Y1 (Y2 t) t) →
      (∀ t, 0 < Y t → 0 < Feff α β k a H Y t) →
      (∀ t, 0 < Y t → 0 ≤ Ncl α β k a H Y Y1 Y2 t) →
      ∀ t, Y t ≤ 0) ∧
    (∀ (α β : ℝ) (x H H1 H2 H3 : ℝ → ℝ),
      (∀ t, 0 < x t) →
      (∀ t, HasDerivAt x (-(H t * x t)) t) →
      (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) →
      (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt (Om α β x H H1 H2)
        (-(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3) t) ∧
      (∀ t, HasDerivAt (Qf α x H H1)
        (-(3 / 2) * Om α β x H H1 H2 t + (117 * α / 2 + 2 * β) * (-(H t * x t)) ^ 3) t) ∧
      (β + 9 * α ≤ 0 → (∀ t, 0 ≤ Nflat α β H H1 H2 H3 t) →
        Antitone (Om α β x H H1 H2) ∧
        ((∀ t, Om α β x H H1 H2 t = Om α β x H H1 H2 0) → ∀ t, H t = 0))) := by
  sorry

end FRWRigid
