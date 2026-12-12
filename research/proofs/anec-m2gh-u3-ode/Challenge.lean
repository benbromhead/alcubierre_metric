import Mathlib

open Real Set

noncomputable section
namespace U3Ode

/-! ### The vacuum + Λ bounce equation of the anomaly model on open FRW (`α = -1`, `β = -r`)

Variables: `h = H = ȧ/a`, `p = Ḣ`, `q = Ḧ`, `u = 1/a² = exp (-2 la)`, `la = ln a`.
`ρ_cl + p_cl = 0` on the open FRW chart is the third-order equation `d³H/dt³ = F r H Ḣ Ḧ u`. -/

/-- Right-hand side of `d³H/dt³ = F` (the equation `ρ_cl + p_cl = 0`, `α = -1`, `β = -r`, `k = -1`). -/
def F (r h p q u : ℝ) : ℝ :=
  -2 * h ^ 2 * p * r - 2 * h ^ 2 * r * u + 2 * h ^ 2 * u - 3 * h * q - 6 * p ^ 2 + 2 * p * r * u
    - 2 * p * u - p + 2 * r * u ^ 2 + 2 * u ^ 2 - u

/-- The first integral `ρ_cl / 3` (with `X = H² - u`): `X + r X² + u² + 2uH² + 6H²Ḣ + 2HḦ - Ḣ²`. -/
def Lf (r h p q u : ℝ) : ℝ :=
  (h ^ 2 - u) + r * (h ^ 2 - u) ^ 2 + u ^ 2 + 2 * u * h ^ 2 + 6 * h ^ 2 * p + 2 * h * q - p ^ 2

/-- The Lyapunov-type quantity `V = 2Ḧ + 6HḢ + (2 - 2(r-1)u)H + (4r/3)H³`. -/
def Vf (r h p q u : ℝ) : ℝ := 2 * q + 6 * (h * p) + (2 - 2 * (r - 1) * u) * h + 4 * r / 3 * h ^ 3

/-- The constant `C(r) = (r-1)²/6 + 4(r+1)`. -/
def Cc (r : ℝ) : ℝ := (r - 1) ^ 2 / 6 + 4 * (r + 1)

/-- `u = 1/a² = exp (-2 ln a)`. -/
def uf (la : ℝ → ℝ) (t : ℝ) : ℝ := Real.exp (-2 * la t)

/-- `V` along a curve `(h, p, q, la)`. -/
def Vs (r : ℝ) (h p q la : ℝ → ℝ) (t : ℝ) : ℝ := Vf r (h t) (p t) (q t) (uf la t)

/-- The bound `V(t₀) · exp (C u(t₀) / (2 r (1 - u(t₀))))`. -/
def Vmax (r : ℝ) (h p q la : ℝ → ℝ) (t0 : ℝ) : ℝ :=
  Vs r h p q la t0 * Real.exp (Cc r / (2 * (r * (1 - uf la t0))) * uf la t0)

/-- `(h, p, q, la)` solves the bounce problem on `[0, T)`: `ln a` has derivative `H`, `H' = p`,
`p' = q`, `q' = F r h p q u`, with the time-symmetric bounce data `H = Ḣ = Ḧ = 0`, `a = 1` at
`t = 0`. -/
structure IsSol (r T : ℝ) (h p q la : ℝ → ℝ) : Prop where
  h0 : h 0 = 0
  p0 : p 0 = 0
  q0 : q 0 = 0
  la0 : la 0 = 0
  dh : ∀ t, 0 ≤ t → t < T → HasDerivAt h (p t) t
  dp : ∀ t, 0 ≤ t → t < T → HasDerivAt p (q t) t
  dq : ∀ t, 0 ≤ t → t < T → HasDerivAt q (F r (h t) (p t) (q t) (uf la t)) t
  dla : ∀ t, 0 ≤ t → t < T → HasDerivAt la (h t) t

/-- **A priori estimates for the vacuum + Λ bounce of the anomaly model (`α < 0`, `β = rα`, `r > 0`).**
For every `r > 0`, every `T` and every solution on `[0, T)` of the bounce problem:
(1) the first integral is constant, `Lf = r` (so `ρ_cl = 3r > 0`);
(2) for `0 < t < T`: `H > 0`, `ln a > 0` (so `u < 1`) and `V > 0`;
(3) for `0 < t < T`: `V ≤ C t`, `r H³ ≤ 3 C t`, `Ḣ² ≤ H C t` (bounds depending only on `r` and `t`:
no blow-up in finite time);
(4) for `0 < t₀ ≤ t < T`: `V(t) ≤ Vmax(t₀)`, `r (1 - u(t₀)) ≤ H(t) Vmax(t₀)` (a positive lower bound for
`H` that does not depend on `t` or `T`), `Ḣ² ≤ H Vmax(t₀)`, `r H³ ≤ 3 Vmax(t₀)`. -/
theorem u3_ode_estimates (r T : ℝ) (hr : 0 < r) (h p q la : ℝ → ℝ) (hs : IsSol r T h p q la) :
    (∀ t, 0 ≤ t → t < T → Lf r (h t) (p t) (q t) (uf la t) = r) ∧
    (∀ t, 0 < t → t < T → 0 < h t ∧ 0 < la t ∧ 0 < Vs r h p q la t) ∧
    (∀ t, 0 < t → t < T → Vs r h p q la t ≤ Cc r * t ∧ r * h t ^ 3 ≤ 3 * (Cc r * t) ∧
      p t ^ 2 ≤ h t * (Cc r * t)) ∧
    (∀ t0 t, 0 < t0 → t0 ≤ t → t < T →
      Vs r h p q la t ≤ Vmax r h p q la t0 ∧
      r * (1 - uf la t0) ≤ h t * Vmax r h p q la t0 ∧
      p t ^ 2 ≤ h t * Vmax r h p q la t0 ∧
      r * h t ^ 3 ≤ 3 * Vmax r h p q la t0) := by
  sorry

end U3Ode
