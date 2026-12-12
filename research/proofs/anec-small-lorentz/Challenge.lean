import Mathlib

open Real MeasureTheory

noncomputable section
namespace LorentzClass

/-- `m = ψψ' - qψ'²` along the geodesic (`Q` = value of `q = η(x,x)`, `p, p1` = values of `ψ, ψ'`). -/
def mL (Q p p1 : ℝ → ℝ) (l : ℝ) : ℝ := p l * p1 l - Q l * p1 l ^ 2

/-- `X = qψψ''` along the geodesic. -/
def XL (Q p p2 : ℝ → ℝ) (l : ℝ) : ℝ := Q l * p l * p2 l

/-- `N = 8αqψ³ψ'''' + 32αψ³ψ''' + ψ(2 + 16(α-β)m - 40αX)ψ''`: the null-null component of the classical
part is `E(n,n) = 4 η(x,n)² N / ψ²`. -/
def NL (α β : ℝ) (Q p p1 p2 p3 p4 : ℝ → ℝ) (l : ℝ) : ℝ :=
  8 * α * Q l * p l ^ 3 * p4 l + 32 * α * p l ^ 3 * p3 l
    + p l * (2 + 16 * (α - β) * mL Q p p1 l - 40 * α * XL Q p p2 l) * p2 l

/-- **O(3,1)-symmetric conformally flat metrics: small-curvature rigidity along a complete null
geodesic (jet level, every `α`, `β`).**
Setting (not formalised here): `g = ψ(q)⁻² η` on a region of Minkowski space, `q = η(x, x)`, `ψ > 0`.
Along a null line `x₀ + σ n` with `2 η(x₀, n) = 1` one has `q = q₀ + σ`, and the affine parameter `l`
of `g` obeys `dσ/dl = ψ²`. The functions below are the values along the geodesic, as functions of
`l`: `Q = q`, `p = ψ(q)`, `p1 = ψ'(q)`, …, `p4 = ψ''''(q)`; hence the chain-rule relations
`Q' = p²`, `p' = p² p1`, …, `p3' = p² p4`. With `m = ψψ' - qψ'²`, `X = qψψ''`:
scalar curvature `R = 48 m + 24 X`; the eigenvalues of the Ricci tensor are `12 m + 4 X` (three times)
and `12 m + 12 X`; the null-null component of the classical part `G - T^Q[α, β]` is
`4 η(x, n)² N / ψ²` with `N = NL`. (These tensor identities are computer algebra, not Lean.)
(1) If `|α| |R| ≤ c`, `|β| |λ| ≤ c` for both Ricci eigenvalues, `c ≤ 3/11`, and the null energy
condition `N ≥ 0` holds at every point of the geodesic, and the geodesic is complete (the functions
are defined for every real `l`), then `ψ' = 0` and `ψ'' = 0` along it: the conformal factor is
constant on the geodesic and `R_kk = 2ψ³ψ'' = 0`.
(2) The hypotheses of (1) are satisfiable: Minkowski space (`ψ ≡ 1`, `q = l`), every `α`, `β`,
`c ≥ 0`. -/
theorem lorentz_class_rigid :
    -- (1) rigidity along a complete null geodesic (variable: affine parameter)
    (∀ (α β c : ℝ) (Q p p1 p2 p3 p4 : ℝ → ℝ), c ≤ 3 / 11 →
      (∀ l, 0 < p l) →
      (∀ l, HasDerivAt Q (p l ^ 2) l) →
      (∀ l, HasDerivAt p (p l ^ 2 * p1 l) l) →
      (∀ l, HasDerivAt p1 (p l ^ 2 * p2 l) l) →
      (∀ l, HasDerivAt p2 (p l ^ 2 * p3 l) l) →
      (∀ l, HasDerivAt p3 (p l ^ 2 * p4 l) l) →
      (∀ l, |α| * |48 * mL Q p p1 l + 24 * XL Q p p2 l| ≤ c) →
      (∀ l, |β| * |12 * mL Q p p1 l + 4 * XL Q p p2 l| ≤ c) →
      (∀ l, |β| * |12 * mL Q p p1 l + 12 * XL Q p p2 l| ≤ c) →
      (∀ l, 0 ≤ NL α β Q p p1 p2 p3 p4 l) →
      ∀ l, p1 l = 0 ∧ p2 l = 0) ∧
    -- (2) the hypotheses of (1) are satisfiable (Minkowski space, `ψ ≡ 1`, `q = l`)
    (∀ (α β c : ℝ), 0 ≤ c →
      (∀ l : ℝ, HasDerivAt (fun l : ℝ => l) ((1:ℝ) ^ 2) l) ∧
      (∀ l : ℝ, |α| * |48 * mL (fun l => l) (fun _ => 1) (fun _ => 0) l
          + 24 * XL (fun l => l) (fun _ => 1) (fun _ => 0) l| ≤ c) ∧
      (∀ l : ℝ, 0 ≤ NL α β (fun l => l) (fun _ => 1) (fun _ => 0) (fun _ => 0) (fun _ => 0)
          (fun _ => 0) l)) := by
  sorry

end LorentzClass
