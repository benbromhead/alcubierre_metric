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

lemma res_of (g z v e c : ℝ) (hz : 0 ≤ z) (hzv : |z - v| ≤ e)
    (hg : |g - z ^ 4| ≤ 2 * c / 3 * z ^ 4) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8) :
    (1 - 1 / 10 ^ 8) * z ^ 4 ≤ g ∧ g ≤ (1 + 1 / 10 ^ 8) * z ^ 4 ∧ v - e ≤ z ∧ z ≤ v + e := by
  have h4 : 0 ≤ z ^ 4 := by positivity
  have hcz : 2 * c / 3 * z ^ 4 ≤ 1 / 10 ^ 8 * z ^ 4 := by
    apply mul_le_mul_of_nonneg_right _ h4; linarith
  rw [abs_le] at hzv hg
  exact ⟨by linarith [hg.1], by linarith [hg.2], by linarith [hzv.1], by linarith [hzv.2]⟩

lemma drift_of (Jd c A X B s : ℝ) (hJ : Jd ^ 2 ≤ 400 * c ^ 2 * A * X) (hc0 : 0 ≤ c)
    (hc : c ≤ 1 / 10 ^ 8) (hA : 0 ≤ A) (hX0 : 0 ≤ X) (hX : X ≤ B)
    (hs : 0 ≤ s) (hAB : 400 * (1 / 10 ^ 16) * A * B ≤ s ^ 2) : -s ≤ Jd ∧ Jd ≤ s := by
  have hc2 : c ^ 2 ≤ 1 / 10 ^ 16 := by
    have := pow_le_pow_left₀ hc0 hc 2; norm_num at this ⊢; linarith
  have h1 : 400 * c ^ 2 * A * X ≤ 400 * (1 / 10 ^ 16) * A * X := by
    have : 0 ≤ A * X := mul_nonneg hA hX0
    have h := mul_le_mul_of_nonneg_right hc2 this
    calc 400 * c ^ 2 * A * X = 400 * (c ^ 2 * (A * X)) := by ring
      _ ≤ 400 * (1 / 10 ^ 16 * (A * X)) := by linarith
      _ = 400 * (1 / 10 ^ 16) * A * X := by ring
  have h2 : 400 * (1 / 10 ^ 16) * A * X ≤ 400 * (1 / 10 ^ 16) * A * B := by
    have : 0 ≤ 400 * (1 / 10 ^ 16 : ℝ) * A := by positivity
    exact mul_le_mul_of_nonneg_left hX this
  exact abs_le_of_sq_le_sq' (by linarith) hs

set_option maxHeartbeats 1600000 in
lemma window_step (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hη0 : 0 ≤ η) (hη : η * (11 / 10 : ℝ) ^ 33 ≤ 1 / 2000)
    (hW : WTInputs v c η g J z P)
    (T : ℕ → ℝ) (hT0 : T 0 = 0) (hTmono : StrictMono T)
    (hTv : ∀ j, v (T j) = (11 / 10 : ℝ) ^ j * v 0)
    (hfirst : ∀ j t, 0 ≤ t → t < T j → v t < (11 / 10 : ℝ) ^ j * v 0)
    (k : ℕ) (hseed : T (k + 1) - T k ≤ 2 * T k) (Λ : ℝ)
    (hΛdef : Λ = (11 / 10 : ℝ) ^ (k + 33) * v 0) :
    (1 - 3 / 200) * (((11 / 10 : ℝ) ^ 4 - 1) * ((11 / 10 : ℝ) ^ k * v 0) ^ 4)
        ≤ P Λ (T (k + 1)) * (T (k + 1) - T k) ∧
    (∀ j, k + 1 ≤ j → j ≤ k + 32 → P Λ (T j) * (T (j + 1) - T j)
        ≤ (1 + 3 / 200) * (((11 / 10 : ℝ) ^ 4 - 1) * ((11 / 10 : ℝ) ^ j * v 0) ^ 4)) ∧
    (∀ j, k + 1 ≤ j → j ≤ k + 31 → P Λ (T j)
        + 9 / 40 * (((11 / 10 : ℝ) ^ 4 - 1) * ((11 / 10 : ℝ) ^ j * v 0) ^ 4) / (T (j + 1) - T j)
        ≤ P Λ (T (j + 1))) := by
  have v0pos := hpos 0
  have hTnn : ∀ j, 0 ≤ T j := fun j => hT0 ▸ hTmono.monotone (Nat.zero_le j)
  have hle : ∀ j t, 0 ≤ t → t ≤ T j → v t ≤ (11 / 10 : ℝ) ^ j * v 0 := by
    intro j t ht0 htj
    rcases htj.lt_or_eq with h | h
    · exact (hfirst j t ht0 h).le
    · rw [h, hTv]
  have hpm : ∀ i j : ℕ, i ≤ j → (11 / 10 : ℝ) ^ i ≤ (11 / 10 : ℝ) ^ j :=
    fun i j h => pow_le_pow_right₀ (by norm_num) h
  have hvpm : ∀ i j : ℕ, i ≤ j → (11 / 10 : ℝ) ^ i * v 0 ≤ (11 / 10 : ℝ) ^ j * v 0 :=
    fun i j h => mul_le_mul_of_nonneg_right (hpm i j h) v0pos.le
  have hΛpos : 0 < Λ := by rw [hΛdef]; positivity
  have hq : 0 < T (k + 33) := lt_of_le_of_lt (hTnn 0) (hTmono (by omega))
  have hvΛ : ∀ t ∈ Icc 0 (T (k + 33)), v t ≤ Λ := by
    intro t ht; rw [hΛdef]; exact hle _ t ht.1 ht.2
  obtain ⟨hR, hC, hS, hRm, hD⟩ := hW Λ 0 (T (k + 33)) hΛpos hq hvΛ
  -- resolution scale
  have he : ∀ j, k ≤ j → η * Λ ≤ (11 / 10 : ℝ) ^ j * v 0 / 2000 := by
    intro j hj
    have h1 : η * Λ = (η * (11 / 10 : ℝ) ^ 33) * ((11 / 10 : ℝ) ^ k * v 0) := by
      rw [hΛdef]; ring
    have h2 : (η * (11 / 10 : ℝ) ^ 33) * ((11 / 10 : ℝ) ^ k * v 0)
        ≤ (1 / 2000) * ((11 / 10 : ℝ) ^ k * v 0) :=
      mul_le_mul_of_nonneg_right hη (by positivity)
    have h3 := hvpm k j hj
    rw [h1]; linarith
  have hTlt : ∀ i j, i < j → T i < T j := fun i j h => hTmono h
  -- resolution at a node / point
  have hres : ∀ x, 0 ≤ x → x ≤ T (k + 33) →
      (1 - 1 / 10 ^ 8) * z Λ x ^ 4 ≤ g Λ x ∧ g Λ x ≤ (1 + 1 / 10 ^ 8) * z Λ x ^ 4 ∧
      v x - η * Λ ≤ z Λ x ∧ z Λ x ≤ v x + η * Λ := by
    intro x h0 h1
    obtain ⟨hz, hzv, hg⟩ := hR x ⟨h0, h1⟩
    exact res_of _ _ _ _ _ hz hzv hg hc0 hc
  -- chord at k
  set u := (11 / 10 : ℝ) ^ k * v 0 with hu
  have hupos : 0 < u := by positivity
  set U := u ^ 4 with hU
  have hUpos : 0 < U := by positivity
  have hLk : 0 < T (k + 1) - T k := by linarith [hTlt k (k + 1) (by omega)]
  have hvk1 : (11 / 10 : ℝ) ^ (k + 1) * v 0 = 11 / 10 * u := by rw [hu]; ring
  have hchord : (1 - 3 / 200) * (((11 / 10 : ℝ) ^ 4 - 1) * U)
      ≤ P Λ (T (k + 1)) * (T (k + 1) - T k) := by
    set L := T (k + 1) - T k with hL
    have heu := he k le_rfl
    -- left room
    have hroom := (hRm (T k - L / 2) (T k) (11 / 10 * u) (by linarith) (by linarith)
      (hTmono.monotone (by omega)) (by
        intro t ht
        have := hle k t (by linarith [ht.1]) ht.2
        linarith) (by linarith)).2 (hTlt k (k + 33) (by omega))
    have hroom' : -(40 * (11 / 10 * u) ^ 4) ≤ P Λ (T k) * L := by
      have e1 : T k - (T k - L / 2) = L / 2 := by ring
      rw [e1] at hroom
      have e2 : 20 * (11 / 10 * u) ^ 4 / (L / 2) = 40 * (11 / 10 * u) ^ 4 / L := by
        field_simp; ring
      rw [e2, neg_le, le_div_iff₀ hLk] at hroom
      linarith
    obtain ⟨hmono, -, hup⟩ := hC (T k) (T (k + 1)) (hTnn k) (hTlt k (k + 1) (by omega)).le
      (hTlt (k + 1) (k + 33) (by omega))
    obtain ⟨-, -, hz1, -⟩ := hres (T (k + 1)) (hTnn _) (hTmono.monotone (by omega))
    obtain ⟨hg1, -, -, -⟩ := hres (T (k + 1)) (hTnn _) (hTmono.monotone (by omega))
    obtain ⟨-, hg0, -, hz0⟩ := hres (T k) (hTnn _) (hTmono.monotone (by omega))
    rw [hTv] at hz1 hz0
    rw [hvk1] at hz1
    have hz1' : (11 / 10 - 1 / 2000) * u ≤ z Λ (T (k + 1)) := by linarith
    have hz0' : z Λ (T k) ≤ (1 + 1 / 2000) * u := by rw [← hu] at hz0; linarith
    have hz0nn : 0 ≤ z Λ (T k) := (hR (T k) ⟨hTnn _, hTmono.monotone (by omega)⟩).1
    have hg1' : (1 - 1 / 10 ^ 8) * ((11 / 10 - 1 / 2000) ^ 4 * U) ≤ g Λ (T (k + 1)) := by
      have := pow_le_pow_left₀ (by positivity) hz1' 4
      rw [mul_pow] at this
      nlinarith
    have hg0' : g Λ (T k) ≤ (1 + 1 / 10 ^ 8) * ((1 + 1 / 2000) ^ 4 * U) := by
      have := pow_le_pow_left₀ hz0nn hz0' 4
      rw [mul_pow] at this
      nlinarith
    by_cases hcase : P Λ (T (k + 1)) * L ≤ ((11 / 10 : ℝ) ^ 4 - 1) * U
    · have hdr := hD (T k) (T (k + 1)) (11 / 10 * u) (hTnn k)
        (hTlt k (k + 1) (by omega)).le (hTlt (k + 1) (k + 33) (by omega))
        (by intro t ht; rw [← hvk1]; exact hle _ t (by linarith [ht.1, hTnn k]) ht.2)
        (by linarith)
      have hX0 : 0 ≤ L * (P Λ (T (k + 1)) - P Λ (T k)) :=
        mul_nonneg hLk.le (by linarith)
      have hXB : L * (P Λ (T (k + 1)) - P Λ (T k))
          ≤ ((11 / 10 : ℝ) ^ 4 - 1) * U + 40 * ((11 / 10) ^ 4 * U) := by
        have h4 : (11 / 10 * u) ^ 4 = (11 / 10) ^ 4 * U := by rw [hU]; ring
        have h5 : L * (P Λ (T (k + 1)) - P Λ (T k)) = P Λ (T (k + 1)) * L - P Λ (T k) * L := by
          ring
        rw [h5]; rw [h4] at hroom'; linarith
      obtain ⟨hdl, -⟩ := drift_of _ c _ _ _ (U / 10 ^ 5) hdr hc0 hc (by positivity) hX0 hXB
        (by positivity) (by
          have : (11 / 10 * u) ^ 4 = (11 / 10) ^ 4 * U := by rw [hU]; ring
          rw [this]
          have e3 : 400 * (1 / 10 ^ 16) * ((11 / 10) ^ 4 * U)
              * (((11 / 10 : ℝ) ^ 4 - 1) * U + 40 * ((11 / 10) ^ 4 * U))
              = (400 * (1 / 10 ^ 16) * (11 / 10) ^ 4 * (((11 / 10 : ℝ) ^ 4 - 1)
                + 40 * (11 / 10) ^ 4)) * U ^ 2 := by ring
          have e4 : (U / 10 ^ 5) ^ 2 = (1 / 10 ^ 10) * U ^ 2 := by ring
          rw [e3, e4]
          exact mul_le_mul_of_nonneg_right (by norm_num) (by positivity))
      linarith
    · push Not at hcase
      have : 0 ≤ ((11 / 10 : ℝ) ^ 4 - 1) * U := by positivity
      linarith
  have hP1pos : 0 < P Λ (T (k + 1)) := by
    have : 0 < (1 - 3 / 200) * (((11 / 10 : ℝ) ^ 4 - 1) * U) := by positivity
    by_contra hneg
    push Not at hneg
    nlinarith
  refine ⟨hchord, ?_, ?_⟩
  · intro j hj1 hj2
    set w := (11 / 10 : ℝ) ^ j * v 0 with hw
    have hwpos : 0 < w := by positivity
    set W4 := w ^ 4 with hW4
    have hW4pos : 0 < W4 := by positivity
    have hvj1 : (11 / 10 : ℝ) ^ (j + 1) * v 0 = 11 / 10 * w := by rw [hw]; ring
    set Lj := T (j + 1) - T j with hLj
    have hLjpos : 0 < Lj := by linarith [hTlt j (j + 1) (by omega)]
    set x := T (j + 1) - Lj / 1000 with hx
    have hxTj : x - T j = 999 / 1000 * Lj := by rw [hx, hLj]; ring
    have hTjx : T j < x := by linarith
    have hxq : x < T (k + 33) := by
      have := hTmono.monotone (show j + 1 ≤ k + 33 by omega); linarith
    have hTj0 := hTnn j
    have heq : η * Λ ≤ w / 2000 := he j (by omega)
    have hPj : 0 ≤ P Λ (T j) := by
      rcases (show k + 1 ≤ j from hj1).lt_or_eq with h | h
      · exact le_trans hP1pos.le (hC (T (k + 1)) (T j) (hTnn _) (hTmono.monotone h.le)
          (hTlt j (k + 33) (by omega))).1
      · rw [← h]; exact hP1pos.le
    have hvH : ∀ t ∈ Icc (T j) (T (j + 1)), v t ≤ 11 / 10 * w := by
      intro t ht; rw [← hvj1]; exact hle _ t (by linarith [ht.1]) ht.2
    have hroom := (hRm x (T (j + 1)) (11 / 10 * w) (by linarith) (by linarith)
      (hTmono.monotone (by omega)) (by
        intro t ht; exact hvH t ⟨by linarith [ht.1], ht.2⟩) (by linarith)).1
    have hroom' : P Λ x * Lj ≤ 20000 * (11 / 10 * w) ^ 4 := by
      have e1 : T (j + 1) - x = Lj / 1000 := by rw [hx]; ring
      rw [e1, le_div_iff₀ (by positivity)] at hroom
      linarith
    obtain ⟨hmono, hlow, -⟩ := hC (T j) x hTj0 hTjx.le hxq
    have hdr := hD (T j) x (11 / 10 * w) hTj0 hTjx.le hxq
      (by intro t ht; exact hvH t ⟨ht.1, by linarith [ht.2]⟩) (by linarith)
    have hPx : 0 ≤ P Λ x := le_trans hPj hmono
    have hX0 : 0 ≤ (x - T j) * (P Λ x - P Λ (T j)) := mul_nonneg (by linarith) (by linarith)
    have hXB : (x - T j) * (P Λ x - P Λ (T j)) ≤ 20000 * ((11 / 10) ^ 4 * W4) := by
      have h4 : (11 / 10 * w) ^ 4 = (11 / 10) ^ 4 * W4 := by rw [hW4]; ring
      rw [h4] at hroom'
      have a1 : (x - T j) * (P Λ x - P Λ (T j)) ≤ (x - T j) * P Λ x :=
        mul_le_mul_of_nonneg_left (by linarith) (by linarith)
      have a2 : (x - T j) * P Λ x ≤ Lj * P Λ x :=
        mul_le_mul_of_nonneg_right (by linarith) hPx
      linarith
    obtain ⟨-, hdu⟩ := drift_of _ c _ _ _ (W4 / 5000) hdr hc0 hc (by positivity) hX0 hXB
      (by positivity) (by
        have h4 : (11 / 10 * w) ^ 4 = (11 / 10) ^ 4 * W4 := by rw [hW4]; ring
        rw [h4]
        have e3 : 400 * (1 / 10 ^ 16) * ((11 / 10) ^ 4 * W4) * (20000 * ((11 / 10) ^ 4 * W4))
            = (400 * (1 / 10 ^ 16) * (11 / 10) ^ 4 * (20000 * (11 / 10 : ℝ) ^ 4)) * W4 ^ 2 := by
          ring
        have e4 : (W4 / 5000) ^ 2 = (1 / 25000000) * W4 ^ 2 := by ring
        rw [e3, e4]
        exact mul_le_mul_of_nonneg_right (by norm_num) (by positivity))
    obtain ⟨-, hgx, -, hzx⟩ := hres x (by linarith) hxq.le
    obtain ⟨hgj, -, hzj, -⟩ := hres (T j) hTj0 (hTmono.monotone (by omega))
    have hvx : v x ≤ 11 / 10 * w := hvH x ⟨hTjx.le, by linarith⟩
    rw [hTv, ← hw] at hzj
    have hzx' : z Λ x ≤ (11 / 10 + 1 / 2000) * w := by linarith
    have hzj' : (1 - 1 / 2000) * w ≤ z Λ (T j) := by linarith
    have hzxnn : 0 ≤ z Λ x := (hR x ⟨by linarith, hxq.le⟩).1
    have hgx' : g Λ x ≤ (1 + 1 / 10 ^ 8) * ((11 / 10 + 1 / 2000) ^ 4 * W4) := by
      have := pow_le_pow_left₀ hzxnn hzx' 4
      rw [mul_pow] at this
      nlinarith
    have hgj' : (1 - 1 / 10 ^ 8) * ((1 - 1 / 2000) ^ 4 * W4) ≤ g Λ (T j) := by
      have := pow_le_pow_left₀ (by positivity) hzj' 4
      rw [mul_pow] at this
      nlinarith
    rw [hxTj] at hlow
    have : P Λ (T j) * (999 / 1000 * Lj) = 999 / 1000 * (P Λ (T j) * Lj) := by ring
    rw [this] at hlow
    nlinarith
  · intro j hj1 hj2
    set w := (11 / 10 : ℝ) ^ j * v 0 with hw
    have hwpos : 0 < w := by positivity
    have hvj1 : (11 / 10 : ℝ) ^ (j + 1) * v 0 = 11 / 10 * w := by rw [hw]; ring
    set Lj := T (j + 1) - T j with hLj
    have hLjpos : 0 < Lj := by linarith [hTlt j (j + 1) (by omega)]
    have heq : η * Λ ≤ w / 2000 := he j (by omega)
    have hs := hS (T j) (T (j + 1)) (hTnn j) (hTlt j (j + 1) (by omega))
      (hTlt (j + 1) (k + 33) (by omega))
    obtain ⟨-, -, hz1, -⟩ := hres (T (j + 1)) (hTnn _) (hTmono.monotone (by omega))
    obtain ⟨-, -, -, hz0⟩ := hres (T j) (hTnn _) (hTmono.monotone (by omega))
    rw [hTv, hvj1] at hz1
    rw [hTv, ← hw] at hz0
    have hz0nn : 0 ≤ z Λ (T j) := (hR (T j) ⟨hTnn _, hTmono.monotone (by omega)⟩).1
    have hz1' : (11 / 10 - 1 / 2000) * w ≤ z Λ (T (j + 1)) := by linarith
    have hz0' : z Λ (T j) ≤ (1 + 1 / 2000) * w := by linarith
    have hdiff : ((11 / 10 - 1 / 2000) ^ 2 - (1 + 1 / 2000) ^ 2) * w ^ 2
        ≤ z Λ (T (j + 1)) ^ 2 - z Λ (T j) ^ 2 := by
      have a1 := pow_le_pow_left₀ (by positivity) hz1' 2
      have a2 := pow_le_pow_left₀ hz0nn hz0' 2
      rw [mul_pow] at a1 a2
      linarith
    have hκ : (0 : ℝ) ≤ ((11 / 10 - 1 / 2000) ^ 2 - (1 + 1 / 2000) ^ 2) * w ^ 2 := by
      apply mul_nonneg (by norm_num) (by positivity)
    have hsq := pow_le_pow_left₀ hκ hdiff 2
    have hnum : 9 / 40 * (((11 / 10 : ℝ) ^ 4 - 1) * w ^ 4)
        ≤ 49 / 20 * (((11 / 10 - 1 / 2000) ^ 2 - (1 + 1 / 2000) ^ 2) * w ^ 2) ^ 2 := by
      have e : 49 / 20 * (((11 / 10 - 1 / 2000 : ℝ) ^ 2 - (1 + 1 / 2000) ^ 2) * w ^ 2) ^ 2
          = (49 / 20 * ((11 / 10 - 1 / 2000 : ℝ) ^ 2 - (1 + 1 / 2000) ^ 2) ^ 2) * w ^ 4 := by
        ring
      rw [e, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right (by norm_num) (by positivity)
    have hfin : 9 / 40 * (((11 / 10 : ℝ) ^ 4 - 1) * w ^ 4) / Lj
        ≤ 49 / 20 * (z Λ (T (j + 1)) ^ 2 - z Λ (T j) ^ 2) ^ 2 / Lj := by
      apply div_le_div_of_nonneg_right _ hLjpos.le
      linarith
    linarith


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
  have hTnn : ∀ j, 0 ≤ T j := fun j => hT0 ▸ hTmono.monotone (Nat.zero_le j)
  have WS := fun k' hs => window_step v c η g J z P hpos hc0 hc hη0 hη hW T hT0 hTmono hTv hfirst
    k' hs _ rfl
  -- every later node is a seed
  have hseeds : ∀ i, T (k + i + 1) - T (k + i) ≤ 2 * T (k + i) := by
    intro i
    induction i with
    | zero => simpa using hseed
    | succ i ih =>
      obtain ⟨hch, hsec, -⟩ := WS (k + i) ih
      have h2 := hsec (k + i + 1) le_rfl (by omega)
      set P1 := P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + i + 1))
      set D := ((11 / 10 : ℝ) ^ 4 - 1) * ((11 / 10 : ℝ) ^ (k + i) * v 0) ^ 4
      have hD : 0 < D := by have := hpos 0; positivity
      have hD1 : ((11 / 10 : ℝ) ^ 4 - 1) * ((11 / 10 : ℝ) ^ (k + i + 1) * v 0) ^ 4
          = (11 / 10) ^ 4 * D := by ring
      rw [hD1] at h2
      set L0 := T (k + i + 1) - T (k + i)
      set L1 := T (k + i + 1 + 1) - T (k + i + 1)
      have hL0 : 0 < L0 := by linarith [hTmono (show k + i < k + i + 1 by omega)]
      have hP1 : 0 < P1 := by
        have : 0 < (1 - 3 / 200) * D := by positivity
        by_contra hneg; push Not at hneg; nlinarith
      have key : P1 * ((1 - 3 / 200) * L1) ≤ P1 * ((1 + 3 / 200) * (11 / 10) ^ 4 * L0) := by
        nlinarith
      have hL1 := le_of_mul_le_mul_left key hP1
      have : T (k + i) ≥ 0 := hTnn _
      show T (k + (i + 1) + 1) - T (k + (i + 1)) ≤ 2 * T (k + (i + 1))
      rw [show k + (i + 1) = k + i + 1 by omega]
      have hnum : (1 + 3 / 200 : ℝ) * (11 / 10) ^ 4 ≤ 2 * (1 - 3 / 200) := by norm_num
      nlinarith
  refine ⟨fun i => ?_, fun i j h1 h2 => ?_, fun i j h1 h2 => ?_⟩
  · have h := (WS (k + i) (hseeds i)).1
    rw [show k + (i + 1) = k + i + 1 by omega]
    calc (1 - 3 / 200) * ((((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
          * (11 / 10 : ℝ) ^ (4 * i))
        = (1 - 3 / 200) * (((11 / 10 : ℝ) ^ 4 - 1) * ((11 / 10 : ℝ) ^ (k + i) * v 0) ^ 4) := by
          ring
      _ ≤ _ := h
  · have h := (WS (k + i) (hseeds i)).2.1 (k + j) (by omega) (by omega)
    calc _ ≤ _ := h
      _ = _ := by ring
  · have h := (WS (k + i) (hseeds i)).2.2 (k + j) (by omega) (by omega)
    rw [show k + (j + 1) = k + j + 1 by omega]
    have e : (((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
            * (11 / 10 : ℝ) ^ (4 * j)
        = ((11 / 10 : ℝ) ^ 4 - 1) * ((11 / 10 : ℝ) ^ (k + j) * v 0) ^ 4 := by ring
    rw [e]; exact h


set_option maxHeartbeats 1600000 in
/-- Sec. 3, first half: on `[a, b - ε L]` the profile stays above `m/2` (ε = 10^-4). -/
lemma dip_free (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hW : WTInputs v c η g J z P)
    (a b m Λ : ℝ) (hab : a < b) (hm : v a = m) (hup : ∀ t ∈ Icc a b, v t ≤ 11 / 10 * m)
    (hΛ : 0 < Λ) (hvΛ : ∀ t ∈ Icc a b, v t ≤ Λ) (hηΛ : η * Λ ≤ m / 2000)
    (hP : -(1 / 10 * m ^ 4 / (b - a)) ≤ P Λ a) :
    ∀ x, a ≤ x → x ≤ b - (b - a) / 10000 → m / 2 < v x := by
  have hmpos : 0 < m := hm ▸ hpos a
  set L := b - a with hL
  have hLpos : 0 < L := by linarith
  set M := m ^ 4 with hM
  have hMpos : 0 < M := by positivity
  obtain ⟨hR, hC, -, hRm, hD⟩ := hW Λ a b hΛ hab hvΛ
  intro x hax hxb
  rcases hax.lt_or_eq with hax' | hax'
  swap
  · rw [← hax', hm]; linarith
  have hxb' : x < b := by have : 0 < L / 10000 := by positivity
                          linarith
  have hH : η * Λ ≤ 11 / 10 * m / 2000 := by linarith
  -- room to the right of x
  have hroom := (hRm x (x + L / 10000) (11 / 10 * m) hax'.le (by linarith [show 0 < L / 10000 by positivity])
    (by linarith) (by intro t ht; exact hup t ⟨by linarith [ht.1], by linarith [ht.2]⟩) hH).1
  have hroom' : P Λ x * L ≤ 200000 * (11 / 10 * m) ^ 4 := by
    have e1 : x + L / 10000 - x = L / 10000 := by ring
    rw [e1, le_div_iff₀ (by positivity)] at hroom
    linarith
  obtain ⟨hmono, hlow, -⟩ := hC a x le_rfl hax'.le hxb'
  have hdr := hD a x (11 / 10 * m) le_rfl hax'.le hxb'
    (by intro t ht; exact hup t ⟨ht.1, by linarith [ht.2]⟩) hH
  have hPa : -(1 / 10 * M) ≤ P Λ a * L := by
    rw [neg_le, le_div_iff₀ hLpos] at hP
    linarith
  have hX0 : 0 ≤ (x - a) * (P Λ x - P Λ a) := mul_nonneg (by linarith) (by linarith)
  have hXB : (x - a) * (P Λ x - P Λ a) ≤ 200000 * ((11 / 10) ^ 4 * M) + 1 / 10 * M := by
    have h4 : (11 / 10 * m) ^ 4 = (11 / 10) ^ 4 * M := by rw [hM]; ring
    rw [h4] at hroom'
    have a1 : (x - a) * (P Λ x - P Λ a) ≤ L * (P Λ x - P Λ a) :=
      mul_le_mul_of_nonneg_right (by linarith) (by linarith)
    have a2 : L * (P Λ x - P Λ a) = P Λ x * L - P Λ a * L := by ring
    linarith
  obtain ⟨hdl, hdu⟩ := drift_of _ c _ _ _ (M / 1000) hdr hc0 hc (by positivity) hX0 hXB
    (by positivity) (by
      have h4 : (11 / 10 * m) ^ 4 = (11 / 10) ^ 4 * M := by rw [hM]; ring
      rw [h4]
      have e3 : 400 * (1 / 10 ^ 16) * ((11 / 10) ^ 4 * M) * (200000 * ((11 / 10) ^ 4 * M)
            + 1 / 10 * M)
          = (400 * (1 / 10 ^ 16) * (11 / 10) ^ 4 * (200000 * (11 / 10 : ℝ) ^ 4 + 1 / 10))
            * M ^ 2 := by ring
      have e4 : (M / 1000) ^ 2 = (1 / 1000000) * M ^ 2 := by ring
      rw [e3, e4]
      exact mul_le_mul_of_nonneg_right (by norm_num) (by positivity))
  -- the convex increment from a is at least -0.1 M
  have hinc : -(1 / 10 * M) ≤ P Λ a * (x - a) := by
    rcases le_or_gt 0 (P Λ a) with h0 | h0
    · have : 0 ≤ P Λ a * (x - a) := mul_nonneg h0 (by linarith)
      linarith
    · have : P Λ a * L ≤ P Λ a * (x - a) :=
        mul_le_mul_of_nonpos_left (by linarith) h0.le
      linarith
  obtain ⟨hza, -, hzanv, -⟩ := (fun h => res_of _ _ _ _ _ (hR a h).1 (hR a h).2.1 (hR a h).2.2 hc0 hc)
    ⟨le_rfl, hab.le⟩
  obtain ⟨-, hgx, -, hzx⟩ := (fun h => res_of _ _ _ _ _ (hR x h).1 (hR x h).2.1 (hR x h).2.2 hc0 hc)
    ⟨hax'.le, hxb'.le⟩
  rw [hm] at hzanv
  have hza' : (1 - 1 / 2000) * m ≤ z Λ a := by linarith
  have hga : (1 - 1 / 10 ^ 8) * ((1 - 1 / 2000) ^ 4 * M) ≤ g Λ a := by
    have := pow_le_pow_left₀ (by positivity) hza' 4
    rw [mul_pow] at this
    nlinarith
  have hzx4 : (1 / 2 + 1 / 2000) ^ 4 * M < z Λ x ^ 4 := by
    have : (1 / 2 + 1 / 2000) ^ 4 * M * (1 + 1 / 10 ^ 8) < (1 + 1 / 10 ^ 8) * z Λ x ^ 4 := by
      nlinarith
    nlinarith
  have hzxnn : 0 ≤ z Λ x := (hR x ⟨hax'.le, hxb'.le⟩).1
  have hzx' : (1 / 2 + 1 / 2000) * m < z Λ x := by
    by_contra hcon
    push Not at hcon
    have := pow_le_pow_left₀ hzxnn hcon 4
    rw [mul_pow] at this
    linarith
  linarith


/-- A component of a bounded open set of reals is the open interval between its inf and sup,
and the endpoints lie outside the set. -/
lemma comp_props (U : Set ℝ) (hU : IsOpen U) (lo hi : ℝ) (hUb : U ⊆ Ioo lo hi) (x : ℝ)
    (hx : x ∈ U) :
    connectedComponentIn U x = Ioo (sInf (connectedComponentIn U x)) (sSup (connectedComponentIn U x)) ∧
    sInf (connectedComponentIn U x) ∉ U ∧ sSup (connectedComponentIn U x) ∉ U ∧
    sInf (connectedComponentIn U x) < x ∧ x < sSup (connectedComponentIn U x) ∧
    lo ≤ sInf (connectedComponentIn U x) ∧ sSup (connectedComponentIn U x) ≤ hi := by
  set C := connectedComponentIn U x with hCdef
  have hxC : x ∈ C := mem_connectedComponentIn hx
  have hCne : C.Nonempty := ⟨x, hxC⟩
  have hCU : C ⊆ U := connectedComponentIn_subset U x
  have hCopen : IsOpen C := hU.connectedComponentIn
  have hCpc : IsPreconnected C := isPreconnected_connectedComponentIn
  have hCoc : C.OrdConnected := isPreconnected_iff_ordConnected.mp hCpc
  have hbb : BddBelow C := ⟨lo, fun y hy => (hUb (hCU hy)).1.le⟩
  have hba : BddAbove C := ⟨hi, fun y hy => (hUb (hCU hy)).2.le⟩
  set a' := sInf C
  set b' := sSup C
  have hsub : C ⊆ Ioo a' b' := by
    intro y hy
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hCopen y hy
    rw [Real.ball_eq_Ioo] at hball
    have h1 : y - δ / 2 ∈ C := hball ⟨by linarith, by linarith⟩
    have h2 : y + δ / 2 ∈ C := hball ⟨by linarith, by linarith⟩
    exact ⟨lt_of_le_of_lt (csInf_le hbb h1) (by linarith),
      lt_of_lt_of_le (by linarith) (le_csSup hba h2)⟩
  have hsup : Ioo a' b' ⊆ C := by
    intro t ht
    obtain ⟨c1, hc1, hc1t⟩ := exists_lt_of_csInf_lt hCne ht.1
    obtain ⟨c2, hc2, hc2t⟩ := exists_lt_of_lt_csSup hCne ht.2
    exact hCoc.out hc1 hc2 ⟨hc1t.le, hc2t.le⟩
  have hmax : ∀ B : Set ℝ, IsPreconnected B → (B ∩ C).Nonempty → B ⊆ U → B ⊆ C := by
    intro B hB ⟨c, hcB, hcC⟩ hBU
    have hun : IsPreconnected (C ∪ B) := IsPreconnected.union c hcC hcB hCpc hB
    have := hun.subset_connectedComponentIn (Or.inl hxC) (union_subset hCU hBU)
    exact fun y hy => this (Or.inr hy)
  refine ⟨Subset.antisymm hsub hsup, ?_, ?_, (hsub hxC).1, (hsub hxC).2,
    le_csInf hCne fun y hy => (hUb (hCU hy)).1.le, csSup_le hCne fun y hy => (hUb (hCU hy)).2.le⟩
  · intro ha
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hU a' ha
    rw [Real.ball_eq_Ioo] at hball
    obtain ⟨c, hcC, hc⟩ := exists_lt_of_csInf_lt hCne (show a' < a' + δ by linarith)
    have hca : a' ≤ c := csInf_le hbb hcC
    have hB := hmax _ isPreconnected_Ioo ⟨c, ⟨by linarith, hc⟩, hcC⟩ hball
    have := csInf_le hbb (hB ⟨by linarith, by linarith⟩ : a' - δ / 2 ∈ C)
    linarith
  · intro hb
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hU b' hb
    rw [Real.ball_eq_Ioo] at hball
    obtain ⟨c, hcC, hc⟩ := exists_lt_of_lt_csSup hCne (show b' - δ < b' by linarith)
    have hca : c ≤ b' := le_csSup hba hcC
    have hB := hmax _ isPreconnected_Ioo ⟨c, ⟨hc, by linarith⟩, hcC⟩ hball
    have := le_csSup hba (hB ⟨by linarith, by linarith⟩ : b' + δ / 2 ∈ C)
    linarith


/-- Parent data of sec. 3. -/
def IsParent (v : ℝ → ℝ) (η : ℝ) (P : ℝ → ℝ → ℝ) (a b m : ℝ) : Prop :=
  a < b ∧ v a = m ∧ (∀ t ∈ Icc a b, v t ≤ 11 / 10 * m) ∧
  ∃ Λ, 0 < Λ ∧ (∀ t ∈ Icc a b, v t ≤ Λ) ∧ η * Λ ≤ m / 2000 ∧ -(1 / 10 * m ^ 4 / (b - a)) ≤ P Λ a

lemma dip_set (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hW : WTInputs v c η g J z P) (a b m : ℝ) (hpar : IsParent v η P a b m) :
    {t | t ∈ Ioo a b ∧ v t < m / 2} ⊆ Ioo (b - (b - a) / 10000) b := by
  obtain ⟨hab, hm, hup, Λ, hΛ, hvΛ, hηΛ, hP⟩ := hpar
  intro t ⟨ht, hvt⟩
  refine ⟨?_, ht.2⟩
  by_contra hcon
  push Not at hcon
  have := dip_free v c η g J z P hpos hc0 hc hW a b m Λ hab hm hup hΛ hvΛ hηΛ hP t ht.1.le hcon
  linarith

lemma child_parent (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hv : Continuous v) (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hη0 : 0 ≤ η) (hη : η * (11 / 10 : ℝ) ^ 33 ≤ 1 / 2000)
    (hW : WTInputs v c η g J z P) (a b m : ℝ) (hpar : IsParent v η P a b m)
    (x : ℝ) (hx : x ∈ {t | t ∈ Ioo a b ∧ v t < m / 2}) :
    IsParent v η P (sInf (connectedComponentIn {t | t ∈ Ioo a b ∧ v t < m / 2} x))
      (sSup (connectedComponentIn {t | t ∈ Ioo a b ∧ v t < m / 2} x)) (m / 2) ∧
    connectedComponentIn {t | t ∈ Ioo a b ∧ v t < m / 2} x
      = Ioo (sInf (connectedComponentIn {t | t ∈ Ioo a b ∧ v t < m / 2} x))
        (sSup (connectedComponentIn {t | t ∈ Ioo a b ∧ v t < m / 2} x)) := by
  set U := {t | t ∈ Ioo a b ∧ v t < m / 2} with hUdef
  have hUo : IsOpen U := isOpen_Ioo.inter (isOpen_lt hv continuous_const)
  have hUsub := dip_set v c η g J z P hpos hc0 hc hW a b m hpar
  obtain ⟨hab, hm, hup, -⟩ := hpar
  have hmpos : 0 < m := hm ▸ hpos a
  obtain ⟨hCeq, ha'U, -, ha'x, hxb', hlo, hhi⟩ := comp_props U hUo _ _ hUsub x hx
  set C := connectedComponentIn U x
  set a' := sInf C
  set b' := sSup C
  refine ⟨?_, hCeq⟩
  have hL : 0 < b - a := by linarith
  have hlo' : a < a' := by
    have : 0 < (b - a) / 10000 := by positivity
    linarith
  have hb'b : b' ≤ b := hhi
  have ha'b' : a' < b' := lt_trans ha'x hxb'
  have hxb : x < b := hx.1.2
  -- v ≤ m/2 on [a', b']
  have hvle : ∀ t ∈ Icc a' b', v t ≤ m / 2 := by
    have hcl : closure (Ioo a' b') ⊆ {t | v t ≤ m / 2} :=
      closure_minimal (fun t ht => by rw [← hCeq] at ht; exact (connectedComponentIn_subset U x ht).2.le)
        (isClosed_le hv continuous_const)
    rw [closure_Ioo ha'b'.ne] at hcl
    exact hcl
  have hva' : v a' = m / 2 := by
    have h1 : ¬ v a' < m / 2 := fun h => ha'U ⟨⟨hlo', lt_trans ha'x hxb⟩, h⟩
    push Not at h1
    exact le_antisymm (hvle a' ⟨le_rfl, ha'b'.le⟩) h1
  have hQ : (22 / 10 : ℝ) ≤ (11 / 10) ^ 33 := by norm_num
  have hηQ : η * (11 / 10 * m) ≤ m / 2 / 2000 := by
    have h1 : η * (22 / 10) ≤ η * (11 / 10) ^ 33 := mul_le_mul_of_nonneg_left hQ hη0
    nlinarith
  refine ⟨ha'b', hva', fun t ht => by linarith [hvle t ht], 11 / 10 * m, by positivity,
    fun t ht => hup t ⟨by linarith [ht.1], by linarith [ht.2]⟩, hηQ, ?_⟩
  obtain ⟨-, -, -, hRm, -⟩ := hW (11 / 10 * m) a b (by positivity) hab hup
  have hroom := (hRm a a' (11 / 10 * m) le_rfl hlo' (by linarith)
    (fun t ht => hup t ⟨ht.1, by linarith [ht.2]⟩) (by linarith)).2 (by linarith)
  refine le_trans ?_ hroom
  rw [neg_le_neg_iff, div_le_div_iff₀ (by linarith) (by linarith)]
  have h1 : b' - a' ≤ (b - a) / 10000 := by linarith
  have h2 : (b - a) - (b - a) / 10000 ≤ a' - a := by linarith
  have hm4 : 0 < m ^ 4 := by positivity
  have e1 : 20 * (11 / 10 * m) ^ 4 = 20 * (11 / 10) ^ 4 * m ^ 4 := by ring
  have e2 : 1 / 10 * (m / 2) ^ 4 = 1 / 160 * m ^ 4 := by ring
  rw [e1, e2]
  have h3 : 20 * (11 / 10 : ℝ) ^ 4 * m ^ 4 * (b' - a') ≤ 20 * (11 / 10) ^ 4 * m ^ 4 * ((b - a) / 10000) :=
    mul_le_mul_of_nonneg_left h1 (by positivity)
  have h4 : 1 / 160 * m ^ 4 * ((b - a) - (b - a) / 10000) ≤ 1 / 160 * m ^ 4 * (a' - a) :=
    mul_le_mul_of_nonneg_left h2 (by positivity)
  nlinarith

lemma layer (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hv : Continuous v) (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hη0 : 0 ≤ η) (hη : η * (11 / 10 : ℝ) ^ 33 ≤ 1 / 2000)
    (hW : WTInputs v c η g J z P) (n : ℕ) :
    ∀ a b m, IsParent v η P a b m → volume {x | x ∈ Ioo a b ∧ v x < m / 2 ^ n}
        ≤ ENNReal.ofReal ((1 / 10000 : ℝ) ^ n * (b - a)) := by
  induction n with
  | zero =>
    intro a b m _
    simp only [pow_zero, one_mul]
    rw [← Real.volume_Ioo]
    exact measure_mono fun x hx => hx.1
  | succ n ih =>
    intro a b m hpar
    set U := {t | t ∈ Ioo a b ∧ v t < m / 2} with hUdef
    have hUo : IsOpen U := isOpen_Ioo.inter (isOpen_lt hv continuous_const)
    have hUsub := dip_set v c η g J z P hpos hc0 hc hW a b m hpar
    have hmpos : 0 < m := hpar.2.1 ▸ hpos a
    have hab := hpar.1
    set E := {x | x ∈ Ioo a b ∧ v x < m / 2 ^ (n + 1)} with hEdef
    have hEU : E ⊆ U := by
      intro x ⟨hx1, hx2⟩
      refine ⟨hx1, lt_of_lt_of_le hx2 ?_⟩
      apply div_le_div_of_nonneg_left hmpos.le (by norm_num)
      calc (2 : ℝ) = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (n + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
    set S := (fun x => connectedComponentIn U x) '' U with hSdef
    have hSdisj : S.PairwiseDisjoint id := by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      rw [Function.onFun, Set.disjoint_left]
      intro w hwx hwy
      apply hne
      simp only [id] at hwx hwy ⊢
      rw [connectedComponentIn_eq hwx, connectedComponentIn_eq hwy]
    have hScount : S.Countable := by
      apply hSdisj.countable_of_isOpen
      · rintro _ ⟨x, _, rfl⟩; exact hUo.connectedComponentIn
      · rintro _ ⟨x, hx, rfl⟩; exact ⟨x, mem_connectedComponentIn hx⟩
    have hcover : E ⊆ ⋃ C ∈ S, C ∩ E := by
      intro x hx
      exact mem_biUnion (mem_image_of_mem _ (hEU hx)) ⟨mem_connectedComponentIn (hEU hx), hx⟩
    have hpiece : ∀ C ∈ S, volume (C ∩ E) ≤ ENNReal.ofReal ((1 / 10000 : ℝ) ^ n) * volume C := by
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨hchild, hCeq⟩ := child_parent v c η g J z P hv hpos hc0 hc hη0 hη hW a b m hpar x hx
      have hih := ih _ _ _ hchild
      rw [← hUdef] at hCeq hih
      dsimp only
      rw [hCeq, Real.volume_Ioo, ← ENNReal.ofReal_mul (by positivity)]
      refine le_trans (measure_mono ?_) hih
      intro t ⟨htC, htE⟩
      refine ⟨htC, ?_⟩
      have : m / 2 / 2 ^ n = m / 2 ^ (n + 1) := by rw [pow_succ]; ring
      rw [this]; exact htE.2
    have hSU : ⋃₀ S ⊆ Ioo (b - (b - a) / 10000) b := by
      rintro t ⟨_, ⟨x, _, rfl⟩, ht⟩
      exact hUsub (connectedComponentIn_subset U x ht)
    calc volume E ≤ volume (⋃ C ∈ S, C ∩ E) := measure_mono hcover
      _ ≤ ∑' C : S, volume ((C : Set ℝ) ∩ E) := measure_biUnion_le volume hScount _
      _ ≤ ∑' C : S, ENNReal.ofReal ((1 / 10000 : ℝ) ^ n) * volume (C : Set ℝ) :=
          ENNReal.tsum_le_tsum fun C => hpiece C C.2
      _ = ENNReal.ofReal ((1 / 10000 : ℝ) ^ n) * volume (⋃₀ S) := by
          rw [ENNReal.tsum_mul_left, measure_sUnion hScount hSdisj]
          rintro _ ⟨x, _, rfl⟩; exact hUo.connectedComponentIn.measurableSet
      _ ≤ ENNReal.ofReal ((1 / 10000 : ℝ) ^ n) * volume (Ioo (b - (b - a) / 10000) b) :=
          by gcongr
      _ = ENNReal.ofReal ((1 / 10000 : ℝ) ^ (n + 1) * (b - a)) := by
          rw [Real.volume_Ioo, ← ENNReal.ofReal_mul (by positivity)]
          congr 1; ring


lemma geom4 (m : ℝ) (n : ℕ) :
    4 / m ^ 2 + ∑ i ∈ Finset.range n, 3 * 4 ^ (i + 1) / m ^ 2 = 4 ^ (n + 1) / m ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ← add_assoc, ih]; ring

lemma geom_small (K : ℕ) :
    ∑ i ∈ Finset.range K, 3 * (4 : ℝ) ^ (i + 1) * (1 / 10000) ^ (i + 1) ≤ 3 / 2499 := by
  have e : ∀ i : ℕ, 3 * (4 : ℝ) ^ (i + 1) * (1 / 10000) ^ (i + 1)
      = 3 / 2500 * (1 / 2500) ^ i := by
    intro i
    rw [mul_assoc, ← mul_pow, pow_succ]; norm_num; ring
  simp_rw [e]
  rw [← Finset.mul_sum, geom_sum_eq (by norm_num)]
  have h : 0 ≤ ((1 : ℝ) / 2500) ^ K := by positivity
  have : ((1 : ℝ) / 2500) ^ K - 1 ≤ 0 := by
    have := pow_le_one₀ (by norm_num : (0 : ℝ) ≤ 1 / 2500) (by norm_num : (1 : ℝ) / 2500 ≤ 1) (n := K)
    linarith
  have e2 : 3 / 2500 * ((((1 : ℝ) / 2500) ^ K - 1) / (1 / 2500 - 1))
      = 3 / 2499 * (1 - (1 / 2500) ^ K) := by field_simp; ring
  rw [e2]; nlinarith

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
  have hpar : IsParent v η P a b m := ⟨hab, hm, hup, Λ, hΛ, hvΛ, hηΛ, hP⟩
  have hlayer := fun n => layer v c η g J z P hv hpos hc0 hc hη0 hη hW n a b m hpar
  refine ⟨hlayer, ?_⟩
  have hmpos : 0 < m := hm ▸ hpos a
  have hL : 0 < b - a := by linarith
  set f : ℝ → ℝ := fun x => (v x ^ 2)⁻¹ with hf
  have hfc : Continuous f := (hv.pow 2).inv₀ fun x => (pow_pos (hpos x) 2).ne'
  have hfnn : ∀ x, 0 ≤ f x := fun x => inv_nonneg.mpr (by positivity)
  -- a lower bound for v on [a, b] and a truncation level N
  obtain ⟨x0, hx0, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr hab.le) hv.continuousOn
  have hv0 := hpos x0
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (m / v x0) (by norm_num : (1 : ℝ) < 2)
  set F : ℕ → Set ℝ := fun k => {x | x ∈ Ioo a b ∧ v x < m / 2 ^ k} with hF
  have hFm : ∀ k, MeasurableSet (F k) :=
    fun k => (isOpen_Ioo.inter (isOpen_lt hv continuous_const)).measurableSet
  set w : ℕ → ENNReal := fun i => ENNReal.ofReal (3 * 4 ^ (i + 1) / m ^ 2) with hw
  -- pointwise layer bound
  have hpt : ∀ x ∈ Ioo a b, ENNReal.ofReal (f x)
      ≤ ENNReal.ofReal (4 / m ^ 2) + ∑ i ∈ Finset.range (N + 1), (F (i + 1)).indicator (fun _ => w i) x := by
    intro x hx
    have hvx : v x0 ≤ v x := hmin (Ioo_subset_Icc_self hx)
    have hex : ∃ n : ℕ, m / 2 ^ (n + 1) ≤ v x := by
      refine ⟨N, ?_⟩
      rw [div_le_iff₀ (by positivity)]
      rw [div_lt_iff₀ hv0] at hN
      have : (2 : ℝ) ^ N ≤ 2 ^ (N + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
      have := mul_le_mul this hvx hv0.le (by positivity)
      linarith
    classical
    set n0 := Nat.find hex
    have hn0 : m / 2 ^ (n0 + 1) ≤ v x := Nat.find_spec hex
    have hn0N : n0 ≤ N := Nat.find_min' hex (by
      rw [div_le_iff₀ (by positivity)]
      rw [div_lt_iff₀ hv0] at hN
      have : (2 : ℝ) ^ N ≤ 2 ^ (N + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
      have := mul_le_mul this hvx hv0.le (by positivity)
      linarith)
    have hlt : ∀ i < n0, v x < m / 2 ^ (i + 1) := by
      intro i hi
      have := Nat.find_min hex hi
      push Not at this
      exact this
    have hfx : f x ≤ 4 ^ (n0 + 1) / m ^ 2 := by
      simp only [hf]
      have h2 : m ^ 2 / 4 ^ (n0 + 1) ≤ v x ^ 2 := by
        have := pow_le_pow_left₀ (by positivity) hn0 2
        rw [div_pow, ← pow_mul, show (n0 + 1) * 2 = 2 * (n0 + 1) by ring, pow_mul] at this
        norm_num at this
        exact this
      rw [inv_le_comm₀ (pow_pos (hpos x) 2) (by positivity), inv_div]
      exact h2
    calc ENNReal.ofReal (f x) ≤ ENNReal.ofReal (4 ^ (n0 + 1) / m ^ 2) := ENNReal.ofReal_le_ofReal hfx
      _ = ENNReal.ofReal (4 / m ^ 2) + ∑ i ∈ Finset.range n0, w i := by
          rw [← geom4 m n0, ENNReal.ofReal_add (by positivity)
            (Finset.sum_nonneg fun i _ => by positivity), ENNReal.ofReal_sum_of_nonneg
            fun i _ => by positivity]
      _ = ENNReal.ofReal (4 / m ^ 2) + ∑ i ∈ Finset.range n0, (F (i + 1)).indicator (fun _ => w i) x := by
          congr 1
          refine Finset.sum_congr rfl fun i hi => ?_
          rw [indicator_of_mem]
          exact ⟨hx, hlt i (Finset.mem_range.mp hi)⟩
      _ ≤ _ := by
          gcongr
          omega
  -- integrate
  have hint : ∫⁻ x in Ioo a b, ENNReal.ofReal (f x)
      ≤ ENNReal.ofReal (10000 / 2499 * ((b - a) / m ^ 2)) := by
    calc ∫⁻ x in Ioo a b, ENNReal.ofReal (f x)
        ≤ ∫⁻ x in Ioo a b, (ENNReal.ofReal (4 / m ^ 2)
            + ∑ i ∈ Finset.range (N + 1), (F (i + 1)).indicator (fun _ => w i) x) :=
          setLIntegral_mono ((Finset.measurable_sum _
            fun i _ => measurable_const.indicator (hFm (i + 1))).const_add _) hpt
      _ = ENNReal.ofReal (4 / m ^ 2) * volume (Ioo a b)
            + ∑ i ∈ Finset.range (N + 1), w i * volume.restrict (Ioo a b) (F (i + 1)) := by
          rw [lintegral_add_left measurable_const, setLIntegral_const,
            lintegral_finset_sum _ fun i _ => measurable_const.indicator (hFm (i + 1))]
          congr 1
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [lintegral_indicator_const (hFm (i + 1))]
      _ ≤ ENNReal.ofReal (4 / m ^ 2) * ENNReal.ofReal (b - a)
            + ∑ i ∈ Finset.range (N + 1), w i * ENNReal.ofReal ((1 / 10000 : ℝ) ^ (i + 1) * (b - a)) := by
          rw [Real.volume_Ioo]
          gcongr with i hi
          exact le_trans (Measure.restrict_apply_le _ _) (hlayer (i + 1))
      _ = ENNReal.ofReal (4 / m ^ 2 * (b - a)
            + ∑ i ∈ Finset.range (N + 1), 3 * 4 ^ (i + 1) / m ^ 2 * ((1 / 10000 : ℝ) ^ (i + 1) * (b - a))) := by
          rw [ENNReal.ofReal_add (by positivity) (Finset.sum_nonneg fun i _ => by positivity),
            ENNReal.ofReal_mul (p := 4 / m ^ 2) (by positivity),
            ENNReal.ofReal_sum_of_nonneg fun i _ => by positivity]
          congr 1
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [ENNReal.ofReal_mul (p := 3 * 4 ^ (i + 1) / m ^ 2) (by positivity)]
      _ ≤ ENNReal.ofReal (10000 / 2499 * ((b - a) / m ^ 2)) := by
          apply ENNReal.ofReal_le_ofReal
          have hgs := geom_small (N + 1)
          have e : ∑ i ∈ Finset.range (N + 1), 3 * 4 ^ (i + 1) / m ^ 2 * ((1 / 10000 : ℝ) ^ (i + 1) * (b - a))
              = (∑ i ∈ Finset.range (N + 1), 3 * (4 : ℝ) ^ (i + 1) * (1 / 10000) ^ (i + 1)) * ((b - a) / m ^ 2) := by
            rw [Finset.sum_mul]
            refine Finset.sum_congr rfl fun i _ => ?_
            field_simp
          rw [e]
          have hq : 0 < (b - a) / m ^ 2 := by positivity
          have e2 : 4 / m ^ 2 * (b - a) = 4 * ((b - a) / m ^ 2) := by ring
          rw [e2]
          nlinarith
  have hIO : IntegrableOn f (Ioo a b) :=
    (hfc.continuousOn.integrableOn_Icc).mono_set Ioo_subset_Icc_self
  have hofr : ENNReal.ofReal (∫ x in Ioo a b, f x) = ∫⁻ x in Ioo a b, ENNReal.ofReal (f x) :=
    ofReal_integral_eq_lintegral_ofReal hIO (Filter.Eventually.of_forall hfnn)
  rw [intervalIntegral.integral_of_le hab.le, integral_Ioc_eq_integral_Ioo]
  rw [← hofr] at hint
  exact (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp hint


lemma exp4 (x y : ℝ) : Real.exp y ^ 4 = Real.exp x ^ 4 * Real.exp (4 * (y - x)) := by
  rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add]; congr 1; push_cast; ring

/-- Non-vacuity: `v = e^t` with `z = v`, `g = v^4`, `J = 0`, `P = 4 e^(4t)` at every radius, `c = η = 0`,
satisfies `WTInputs` and the node/seed hypotheses of `seed_chain` (nodes `T j = j log(11/10)`, seed `k = 1`). -/
theorem wt_nonvacuous : ∃ (v : ℝ → ℝ) (g J z P : ℝ → ℝ → ℝ) (T : ℕ → ℝ),
    Continuous v ∧ (∀ x, 0 < v x) ∧ WTInputs v 0 0 g J z P ∧
    T 0 = 0 ∧ StrictMono T ∧ (∀ j, v (T j) = (11 / 10 : ℝ) ^ j * v 0) ∧
    (∀ j t, 0 ≤ t → t < T j → v t < (11 / 10 : ℝ) ^ j * v 0) ∧ T 2 - T 1 ≤ 2 * T 1 := by
  have hlog : 0 < Real.log (11 / 10 : ℝ) := Real.log_pos (by norm_num)
  refine ⟨Real.exp, fun _ x => Real.exp x ^ 4, fun _ _ => 0, fun _ x => Real.exp x,
    fun _ x => 4 * Real.exp x ^ 4, fun j => j * Real.log (11 / 10), Real.continuous_exp,
    Real.exp_pos, ?_, by simp, ?_, ?_, ?_, ?_⟩
  · intro Λ p q _ _ _
    refine ⟨fun x _ => ⟨(Real.exp_pos x).le, by simp, by simp⟩, ?_, ?_, ?_, ?_⟩
    · intro x y _ hxy _
      have hA := pow_pos (Real.exp_pos x) 4
      have hB := exp4 x y
      have h1 := Real.add_one_le_exp (4 * (y - x))
      have h2 := Real.add_one_le_exp (-(4 * (y - x)))
      have h3 : Real.exp (4 * (y - x)) * Real.exp (-(4 * (y - x))) = 1 := by
        rw [← Real.exp_add]; simp
      have hE := Real.exp_pos (4 * (y - x))
      refine ⟨?_, ?_, ?_⟩
      · have := pow_le_pow_left₀ (Real.exp_pos x).le (Real.exp_le_exp.mpr hxy) 4
        linarith
      · simp only [add_zero]; rw [hB]; nlinarith
      · simp only [add_zero]; rw [hB]
        have hE2 := Real.exp_pos (-(4 * (y - x)))
        nlinarith [mul_pos hA hE]
    · intro x y _ hxy _
      have hd : 0 < y - x := by linarith
      set s := Real.exp (y - x) with hs
      have hs1 : 1 ≤ s := by rw [hs]; exact Real.one_le_exp hd.le
      have hspos : 0 < s := by linarith
      have hds : s - 1 ≤ (y - x) * s := by
        have h := Real.add_one_le_exp (-(y - x))
        have h3 : Real.exp (y - x) * Real.exp (-(y - x)) = 1 := by rw [← Real.exp_add]; simp
        rw [← hs] at h3
        nlinarith
      set a := Real.exp x ^ 2 with ha
      have hapos : 0 < a := by positivity
      have hb : Real.exp y ^ 2 = a * s ^ 2 := by
        rw [ha, hs, ← mul_pow, ← Real.exp_add]; congr 2; ring
      have e1 : 4 * Real.exp y ^ 4 - 4 * Real.exp x ^ 4 = 4 * ((a * s ^ 2) ^ 2 - a ^ 2) := by
        rw [← hb, ha]; ring
      rw [hb, e1, div_le_iff₀ hd]
      -- 49/20 a^2 (s^2-1)^2 ≤ 4 a^2 (s^4 - 1) (y - x)
      have hq : 0 ≤ 31 / 20 * s ^ 2 - 49 / 20 * s + 4 := by nlinarith [sq_nonneg (s - 4 / 5)]
      have hq2 := mul_nonneg (sub_nonneg.mpr hs1) hq
      have key : 49 / 20 * (s ^ 2 - 1) * s ≤ 4 * (s ^ 2 + 1) * (s - 1) := by nlinarith
      have key2 : 49 / 20 * (s ^ 2 - 1) ≤ 4 * (s ^ 2 + 1) * (y - x) := by
        have : 4 * (s ^ 2 + 1) * (s - 1) ≤ 4 * (s ^ 2 + 1) * ((y - x) * s) :=
          mul_le_mul_of_nonneg_left hds (by positivity)
        have h5 : 49 / 20 * (s ^ 2 - 1) * s ≤ 4 * (s ^ 2 + 1) * (y - x) * s := by linarith
        exact le_of_mul_le_mul_right h5 hspos
      have hfac : 0 ≤ a ^ 2 * (s ^ 2 - 1) := mul_nonneg (by positivity) (by nlinarith)
      have := mul_le_mul_of_nonneg_left key2 hfac
      nlinarith
    · intro x y H _ hxy _ hv _
      have hd : 0 < y - x := by linarith
      refine ⟨?_, fun _ => ?_⟩
      · rw [le_div_iff₀ hd]
        have hA := pow_pos (Real.exp_pos x) 4
        have hB := exp4 x y
        have h1 := Real.add_one_le_exp (4 * (y - x))
        have hH : Real.exp y ^ 4 ≤ H ^ 4 :=
          pow_le_pow_left₀ (Real.exp_pos y).le (hv y ⟨hxy.le, le_rfl⟩) 4
        nlinarith
      · have : 0 ≤ 20 * H ^ 4 / (y - x) := by positivity
        have := pow_pos (Real.exp_pos y) 4
        linarith
    · intro x y H _ _ _ _ _
      simp
  · intro i j hij
    have : (i : ℝ) < j := by exact_mod_cast hij
    nlinarith
  · intro j
    simp only [Real.exp_zero, mul_one]
    rw [← Real.exp_log (show (0 : ℝ) < 11 / 10 by norm_num), ← Real.exp_nat_mul,
      Real.exp_log (show (0 : ℝ) < 11 / 10 by norm_num)]
  · intro j t _ ht
    simp only [Real.exp_zero, mul_one]
    calc Real.exp t < Real.exp (j * Real.log (11 / 10)) := Real.exp_lt_exp.mpr ht
      _ = (11 / 10 : ℝ) ^ j := by
        rw [Real.exp_nat_mul, Real.exp_log (show (0 : ℝ) < 11 / 10 by norm_num)]
  · push_cast; nlinarith
