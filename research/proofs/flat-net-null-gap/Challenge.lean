import Mathlib

noncomputable section
namespace FlatNet

abbrev Pos := ℝ × (Fin 3 → ℝ)
def P : Pos := (80, ![20,0,0])
def Q : Pos := (120, ![-20,0,0])
def diamond (c : Pos) (δ : ℝ) : Set Pos :=
  {p | |p.1 - c.1| + Real.sqrt ((p.2 0 - c.2 0)^2 + (p.2 1 - c.2 1)^2 + (p.2 2 - c.2 2)^2) < δ}

def interval (p q : Pos) : ℝ :=
  (q.1-p.1)^2 - ((q.2 0-p.2 0)^2 + (q.2 1-p.2 1)^2 + (q.2 2-p.2 2)^2)

def slab (a b : ℝ) : Set Pos := {p | a < p.1 ∧ p.1 < b}

def xy (c s : ℝ) (p : Pos) : Pos :=
  (p.1, ![c*p.2 0 + s*p.2 1, c*p.2 1 - s*p.2 0, p.2 2])

def xz (c s : ℝ) (p : Pos) : Pos :=
  (p.1, ![c*p.2 0 + s*p.2 2, p.2 1, c*p.2 2 - s*p.2 0])

def boost (k : ℝ) (p : Pos) : Pos :=
  ((k*(p.1-p.2 0) + (p.1+p.2 0)/k)/2,
    ![((p.1+p.2 0)/k - k*(p.1-p.2 0))/2, p.2 1, p.2 2])

inductive Move : (Pos → Pos) → Prop where
  | shift (d : Pos) : Move (fun x => x + d)
  | turnXY (c s : ℝ) (h : c^2+s^2=1) : Move (xy c s)
  | turnXZ (c s : ℝ) (h : c^2+s^2=1) : Move (xz c s)
  | longitudinal (k : ℝ) (h : 0 < k) : Move (boost k)

variable {R : Type*} [Mul R]

def Across (A : Set Pos → Set R) (U V : Set Pos) : Prop :=
  ∀ a ∈ A U, ∀ b ∈ A V, a*b = b*a

/-- A assigns sets of represented observables to opens. Additivity is required
only at the double-centralizer level. Covariance requires transport of commuting
algebras under the individual symmetry generators, not an invariant state. -/
structure Laws (A : Set Pos → Set R) : Prop where
  iso : ∀ U V : Set Pos, IsOpen U → IsOpen V → U ⊆ V → A U ⊆ A V
  localComm : ∀ U V : Set Pos, IsOpen U → IsOpen V →
    (∀ p ∈ U, ∀ q ∈ V, interval p q < 0) → Across A U V
  cov : ∀ g : Pos → Pos, Move g → ∀ U V : Set Pos, IsOpen U → IsOpen V →
    Across A U V → Across A (g ⁻¹' U) (g ⁻¹' V)
  add : ∀ (U : Set Pos) (F : Set (Set Pos)), IsOpen U →
    (∀ V ∈ F, IsOpen V) → U ⊆ ⋃₀ F →
    A U ⊆ Set.centralizer (Set.centralizer (⋃ V ∈ F, A V))
  slice : ∀ a b : ℝ, a < b → A (slab a b) = A Set.univ

/-- For each point y of an infinite Cauchy slab, a single open neighborhood of
it works for a finite open cover of the compact ball about x. Balls use the
product sup metric, while diamonds and the Minkowski interval use Euclidean
spatial lengths. -/
def Patches (A : Set Pos → Set R) (δ : ℝ) (x y : Pos) : Prop :=
  ∃ (F : Set (Set Pos)) (V : Set Pos), F.Finite ∧ IsOpen V ∧ y ∈ V ∧
    Metric.closedBall x (δ/8) ⊆ ⋃₀ F ∧ ∀ U ∈ F, IsOpen U ∧ Across A U V

/-- A represented gap near one nonzero null pair forces abelianity. Prove
propagation to arbitrary ordered short-time pairs, compact localization,
commutation with a whole translated slab, and the final algebra conclusion.
No point field, spectrum or Reeh-Schlieder assumption. External: that the
chosen physical net obeys Laws; any inference of the initial gap from curved
locality, time-slice identifications and identity of the represented evolution. -/
theorem central (A : Set Pos → Set R) (L : Laws A) (δ : ℝ) (hδ : δ ∈ Set.Ioc (0 : ℝ) 1)
    (gap : Across A (diamond P δ) (diamond Q δ)) :
    (∀ p q : Pos, p.1 < q.1 → q.1 - p.1 < δ →
      ∃ U V : Set Pos, IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Across A U V) ∧
    (∀ x : Pos, ∀ y ∈ slab (x.1+δ/2) (x.1+3*δ/4), Patches A δ x y) ∧
    (∀ x : Pos, Across A (Metric.ball x (δ/8)) (slab (x.1+δ/2) (x.1+3*δ/4))) ∧
    Across A Set.univ Set.univ := by
  sorry

end FlatNet
end
