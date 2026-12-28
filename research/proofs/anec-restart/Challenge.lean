import Mathlib

open MeasureTheory Set

/-- Window inputs delivered by Prop W and Lemma T (growth.md sec. 10; gapflux-audit.md sec. 0-1) at every
radius `Λ > 0`, on every interval `[p, q]` on which the line profile satisfies `v ≤ Λ`. The functions are
normalised by `K^4 = π S^2 / 6` of the radius `Λ`: `g Λ` = G/K^4, `J Λ` = an antiderivative of j = J/K^4,
`z Λ` = F0^(1/4)/K (so F0/K^4 = z^4), `P Λ` = the right derivative of `h Λ := g Λ + J Λ`.
(R) Lemma T resolution |z - v| ≤ η Λ, and |G - F0| ≤ (2c/3) F0.
(C) convexity of `h` on `[p, q)` with right derivative `P` (monotone, below/above secants).
(S) superconvexity: h'' ≥ 4.9 B, B ≥ ((F0^(1/2))')^2/2 and Cauchy-Schwarz on `[x, y]`.
(Rm) room bound 1(c): a segment `[x, y]` with `v ≤ H`, `η Λ ≤ H/2000` bounds `P x` above (room to the right
of `x`) and `P y` below (room to the left of `y`), by `20 H^4/(y - x)`.
(D) drift bound 1(d): |∫_x^y j| ≤ 40 c H^2 ((y - x)(P y - P x)/4)^(1/2), squared. -/
def WTInputs (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ) : Prop :=
  ∀ Λ p q : ℝ, 0 < Λ → p < q → (∀ t ∈ Icc p q, v t ≤ Λ) →
    (∀ x ∈ Icc p q, 0 ≤ z Λ x ∧ |z Λ x - v x| ≤ η * Λ ∧
        |g Λ x - z Λ x ^ 4| ≤ 2 * c / 3 * z Λ x ^ 4) ∧
    (∀ x y, p ≤ x → x ≤ y → y < q → P Λ x ≤ P Λ y ∧
        P Λ x * (y - x) ≤ (g Λ y + J Λ y) - (g Λ x + J Λ x) ∧
        (g Λ y + J Λ y) - (g Λ x + J Λ x) ≤ P Λ y * (y - x)) ∧
    (∀ x y, p ≤ x → x < y → y < q →
        49 / 20 * (z Λ y ^ 2 - z Λ x ^ 2) ^ 2 / (y - x) ≤ P Λ y - P Λ x) ∧
    (∀ x y H, p ≤ x → x < y → y ≤ q → (∀ t ∈ Icc x y, v t ≤ H) → η * Λ ≤ H / 2000 →
        P Λ x ≤ 20 * H ^ 4 / (y - x) ∧ (y < q → -(20 * H ^ 4 / (y - x)) ≤ P Λ y)) ∧
    (∀ x y H, p ≤ x → x ≤ y → y < q → (∀ t ∈ Icc x y, v t ≤ H) → η * Λ ≤ H / 2000 →
        (J Λ y - J Λ x) ^ 2 ≤ 400 * c ^ 2 * H ^ 4 * ((y - x) * (P Λ y - P Λ x)))

/-- (a) Seed and upper-secant steps (gapflux-audit.md sec. 2(ii)). Nodes `T j` = first hitting times of
`Q^j v(0)` on the ray from `0`, `Q = 11/10`; a seed `k ≥ 1` has gap `L_k ≤ 2 T_k`. For every window
`i` (absolute index `k + i`, radius `Q^(k+i+33) v(0)` on `[0, T_(k+i+33)]`) the slopes
`P' i j := P (Q^(k+i+33) v 0) (T (k+j))`, gaps `L j := T (k+j+1) - T (k+j)` and increments
`d * Q^(4j)`, `d = (Q^4 - 1) v(0)^4 Q^(4k)`, satisfy exactly the hypotheses hCh, hC, hS of the
locked kernel `record_chain` (anec-record-chain) with `θ = 3/200`, `e = 9/40`. -/
theorem seed_chain (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hη0 : 0 ≤ η) (hη : η * (11 / 10 : ℝ) ^ 33 ≤ 1 / 2000)
    (hW : WTInputs v c η g J z P)
    (T : ℕ → ℝ) (hT0 : T 0 = 0) (hTmono : StrictMono T)
    (hTv : ∀ j, v (T j) = (11 / 10 : ℝ) ^ j * v 0)
    (hfirst : ∀ j t, 0 ≤ t → t < T j → v t < (11 / 10 : ℝ) ^ j * v 0)
    (k : ℕ) (hk : 1 ≤ k) (hseed : T (k + 1) - T k ≤ 2 * T k) :
    (∀ i : ℕ, (1 - 3 / 200) * ((((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
          * (11 / 10 : ℝ) ^ (4 * i))
        ≤ P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + (i + 1)))
          * (T (k + i + 1) - T (k + i))) ∧
    (∀ i j : ℕ, i + 1 ≤ j → j ≤ i + 32 →
        P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + j)) * (T (k + j + 1) - T (k + j))
          ≤ (1 + 3 / 200) * ((((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
            * (11 / 10 : ℝ) ^ (4 * j))) ∧
    (∀ i j : ℕ, i + 1 ≤ j → j ≤ i + 31 →
        P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + j))
          + 9 / 40 * ((((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
            * (11 / 10 : ℝ) ^ (4 * j)) / (T (k + j + 1) - T (k + j))
          ≤ P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + (j + 1)))) := by
  sorry

/-- (b) Signed-slope restart inside a dip (gapflux-audit.md sec. 3). Parent `[a, b]`, `L = b - a`,
`v a = m`, `v ≤ Q m` on the parent, a radius `Λ` with `v ≤ Λ` on the parent and `η Λ ≤ m/2000`, and
`P Λ a ≥ -0.1 m^4/L`. Then for every `n`, `|{v < 2^-n m} ∩ (a, b)| ≤ ε^n L` with `ε = 10^-4`
(the per-halving fraction, derived), and `∫_a^b v^-2 ≤ 4/(1 - 4ε) · L/m^2 = (10000/2499) L/m^2`. -/
theorem restart_dip (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hv : Continuous v) (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hη0 : 0 ≤ η) (hη : η * (11 / 10 : ℝ) ^ 33 ≤ 1 / 2000)
    (hW : WTInputs v c η g J z P)
    (a b m Λ : ℝ) (hab : a < b) (hm : v a = m) (hup : ∀ t ∈ Icc a b, v t ≤ 11 / 10 * m)
    (hΛ : 0 < Λ) (hvΛ : ∀ t ∈ Icc a b, v t ≤ Λ) (hηΛ : η * Λ ≤ m / 2000)
    (hP : -(1 / 10 * m ^ 4 / (b - a)) ≤ P Λ a) :
    (∀ n : ℕ, volume {x | x ∈ Ioo a b ∧ v x < m / 2 ^ n}
        ≤ ENNReal.ofReal ((1 / 10000 : ℝ) ^ n * (b - a))) ∧
    ∫ x in a..b, (v x ^ 2)⁻¹ ≤ 10000 / 2499 * ((b - a) / m ^ 2) := by
  sorry

/-- Non-vacuity: `v = e^t` with `z = v`, `g = v^4`, `J = 0`, `P = 4 e^(4t)` at every radius, `c = η = 0`,
satisfies `WTInputs` and the node/seed hypotheses of `seed_chain` (nodes `T j = j log(11/10)`, seed `k = 1`). -/
theorem wt_nonvacuous : ∃ (v : ℝ → ℝ) (g J z P : ℝ → ℝ → ℝ) (T : ℕ → ℝ),
    Continuous v ∧ (∀ x, 0 < v x) ∧ WTInputs v 0 0 g J z P ∧
    T 0 = 0 ∧ StrictMono T ∧ (∀ j, v (T j) = (11 / 10 : ℝ) ^ j * v 0) ∧
    (∀ j t, 0 ≤ t → t < T j → v t < (11 / 10 : ℝ) ^ j * v 0) ∧ T 2 - T 1 ≤ 2 * T 1 := by
  sorry
