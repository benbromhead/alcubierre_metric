import Mathlib

noncomputable section
open Set
open scoped ContDiff
namespace Planar

abbrev Idx := Fin 4
abbrev E := Idx → ℝ
abbrev Form := Idx → Idx → ℝ

def η (i j : Idx) : ℝ := if i = j then (if i = 0 then -1 else 1) else 0

def quad (A : Form) (v : E) : ℝ := ∑ i, ∑ j, A i j * v i * v j

def D (i : Idx) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (Pi.single i 1)

-- Cartesian coordinates, h = g⁻¹. The output index is last.
def conn (g h : E → Form) (p : E) (i j k : Idx) : ℝ :=
  (∑ l, h p k l * (D i (fun x => g x j l) p + D j (fun x => g x i l) p -
    D l (fun x => g x i j) p)) / 2

-- Component d of [∇_a, ∇_b] ∂_c.
def riemann (g h : E → Form) (p : E) (a b c d : Idx) : ℝ :=
  D a (fun x => conn g h x b c d) p - D b (fun x => conn g h x a c d) p +
    ∑ k, (conn g h p b c k * conn g h p a k d - conn g h p a c k * conn g h p b k d)

def ricci (g h : E → Form) (p : E) (i j : Idx) : ℝ := ∑ k, riemann g h p k i j k

def scalar (g h : E → Form) (p : E) : ℝ := ∑ i, ∑ j, h p i j * ricci g h p i j

def einstein (g h : E → Form) (p : E) (i j : Idx) : ℝ :=
  ricci g h p i j - scalar g h p * g p i j / 2

-- Only the tested time band needs a common spatial bound. No gauge condition
-- is imposed to the future; the conclusion is vanishing curvature, not g = η.
theorem planar_wec_flatness {g h : E → Form} {T : ℝ} (hT : 0 < T)
    (hg : ContDiff ℝ ∞ g) (hh : ContDiff ℝ ∞ h)
    (hsym : ∀ p i j, g p i j = g p j i)
    (hinv : ∀ p i j, (∑ k, g p i k * h p k j) = if i = j then 1 else 0)
    (hpast : ∀ p : E, p 0 ≤ 0 → g p = η)
    (hc : IsCompact (closure {p : E | p 0 ∈ Icc 0 T ∧ g p ≠ η}))
    (hwec : ∀ p : E, p 0 ∈ Ioo 0 T → ∀ v : E, quad (g p) v < 0 → 0 ≤ quad (einstein g h p) v) :
    ∃ τ ∈ Ioo 0 T, ∀ p : E, p 0 ∈ Icc 0 τ → ∀ a b c d, riemann g h p a b c d = 0 := by
  sorry

end Planar
end
