import Mathlib

lemma record_numbers : (203 / 200 : ℝ) * (11 / 10) ^ 128
    ≤ (999 / 1000) ^ 32 * (11 / 10) ^ 64 * ((61 / 50) ^ 31 * (197 / 200)) := by
  norm_num

/-- One window: chord at `k`, multiplicative slope growth on `k+1..k+31`, tangent at `k+32`. -/
lemma record_window (L P : ℕ → ℝ) (d θ e Q : ℝ) (k : ℕ)
    (hθ0 : 0 ≤ θ) (hθ1 : θ < 1) (he : 0 ≤ e) (hQ : 0 < Q) (hd : 0 < d)
    (hL : ∀ j, 0 < L j)
    (hCh : (1 - θ) * (d * Q ^ (4 * k)) ≤ P (k + 1) * L k)
    (hC : ∀ j, k + 1 ≤ j → j ≤ k + 32 → P j * L j ≤ (1 + θ) * (d * Q ^ (4 * j)))
    (hS : ∀ j, k + 1 ≤ j → j ≤ k + 31 → P j + e * (d * Q ^ (4 * j)) / L j ≤ P (j + 1)) :
    (1 + e / (1 + θ)) ^ 31 * (1 - θ) * L (k + 32) ≤ (1 + θ) * Q ^ 128 * L k := by
  have h1θ : 0 < 1 + θ := by linarith
  set e' : ℝ := e / (1 + θ) with he'
  have he'0 : 0 ≤ e' := div_nonneg he (le_of_lt h1θ)
  have hP1 : 0 < P (k + 1) := by
    have h1 : 0 < (1 - θ) * (d * Q ^ (4 * k)) := by
      have : 0 < 1 - θ := by linarith
      positivity
    have h2 := lt_of_lt_of_le h1 hCh
    by_contra h
    push Not at h
    nlinarith [hL k]
  have hmul : ∀ j, k + 1 ≤ j → j ≤ k + 31 → 0 ≤ P j → (1 + e') * P j ≤ P (j + 1) := by
    intro j hj1 hj2 hPj
    have hc := hC j hj1 (by omega)
    have hs := hS j hj1 hj2
    have hLj := hL j
    have key : e' * P j ≤ e * (d * Q ^ (4 * j)) / L j := by
      rw [he', le_div_iff₀ hLj, div_mul_eq_mul_div, div_mul_eq_mul_div, div_le_iff₀ h1θ]
      nlinarith [mul_le_mul_of_nonneg_left hc he]
    nlinarith
  have hiter : ∀ i, i ≤ 31 → (1 + e') ^ i * P (k + 1) ≤ P (k + 1 + i) := by
    intro i
    induction i with
    | zero => intro _; simp
    | succ i ih =>
      intro hi
      have ih' := ih (by omega)
      have h1e : 0 ≤ 1 + e' := by linarith
      have hpos : 0 ≤ P (k + 1 + i) := by
        have : 0 ≤ (1 + e') ^ i * P (k + 1) := by positivity
        linarith
      have hm := hmul (k + 1 + i) (by omega) (by omega) hpos
      calc (1 + e') ^ (i + 1) * P (k + 1)
          = (1 + e') * ((1 + e') ^ i * P (k + 1)) := by ring
        _ ≤ (1 + e') * P (k + 1 + i) := mul_le_mul_of_nonneg_left ih' h1e
        _ ≤ P (k + 1 + i + 1) := hm
        _ = P (k + 1 + (i + 1)) := by ring_nf
  have hI : (1 + e') ^ 31 * P (k + 1) ≤ P (k + 32) := by
    have h := hiter 31 le_rfl
    rwa [show k + 1 + 31 = k + 32 by omega] at h
  have hc := hC (k + 32) (by omega) le_rfl
  rw [show 4 * (k + 32) = 4 * k + 128 by ring, pow_add] at hc
  have hLk := hL k
  have hLk32 := hL (k + 32)
  have hX : 0 < d * Q ^ (4 * k) := by positivity
  have h1e0 : 0 ≤ 1 + e' := by linarith
  have h1e : 0 ≤ (1 + e') ^ 31 := pow_nonneg h1e0 31
  have A : (1 + e') ^ 31 * ((1 - θ) * (d * Q ^ (4 * k))) * L (k + 32)
      ≤ (1 + e') ^ 31 * (P (k + 1) * L k) * L (k + 32) :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hCh h1e) (le_of_lt hLk32)
  have B : (1 + e') ^ 31 * (P (k + 1) * L k) * L (k + 32)
      ≤ P (k + 32) * L (k + 32) * L k := by
    have := mul_le_mul_of_nonneg_right hI (mul_nonneg (le_of_lt hLk) (le_of_lt hLk32))
    calc (1 + e') ^ 31 * (P (k + 1) * L k) * L (k + 32)
        = (1 + e') ^ 31 * P (k + 1) * (L k * L (k + 32)) := by ring
      _ ≤ P (k + 32) * (L k * L (k + 32)) := this
      _ = P (k + 32) * L (k + 32) * L k := by ring
  have Cc : P (k + 32) * L (k + 32) * L k ≤ (1 + θ) * (d * (Q ^ (4 * k) * Q ^ 128)) * L k :=
    mul_le_mul_of_nonneg_right hc (le_of_lt hLk)
  have h' : (d * Q ^ (4 * k)) * ((1 + e') ^ 31 * (1 - θ) * L (k + 32))
      ≤ (d * Q ^ (4 * k)) * ((1 + θ) * Q ^ 128 * L k) := by
    calc (d * Q ^ (4 * k)) * ((1 + e') ^ 31 * (1 - θ) * L (k + 32))
        = (1 + e') ^ 31 * ((1 - θ) * (d * Q ^ (4 * k))) * L (k + 32) := by ring
      _ ≤ (1 + θ) * (d * (Q ^ (4 * k) * Q ^ 128)) * L k := A.trans (B.trans Cc)
      _ = (d * Q ^ (4 * k)) * ((1 + θ) * Q ^ 128 * L k) := by ring
  exact le_of_mul_le_mul_left h' hX

/-- Chaining the windows: a 32-step contraction below `Q^64` makes `L j / Q^(2j)` summable. -/
lemma record_sum (L : ℕ → ℝ) (y Q : ℝ) (hy0 : 0 < y) (hy1 : y < 1) (hQ : 0 < Q)
    (hL : ∀ j, 0 ≤ L j) (hstep : ∀ k, L (k + 32) ≤ y ^ 32 * Q ^ 64 * L k) :
    Summable (fun j => L j / Q ^ (2 * j)) := by
  have hz : 0 < y * Q ^ 2 := by positivity
  set C : ℝ := ∑ s ∈ Finset.range 32, L s / (y * Q ^ 2) ^ s with hCdef
  have hbound : ∀ j, L j ≤ C * (y * Q ^ 2) ^ j := by
    intro j
    induction j using Nat.strong_induction_on with
    | _ j ih =>
      by_cases hj : j < 32
      · have hterm : L j / (y * Q ^ 2) ^ j ≤ C :=
          Finset.single_le_sum (f := fun s => L s / (y * Q ^ 2) ^ s)
            (fun s _ => div_nonneg (hL s) (pow_nonneg (le_of_lt hz) s))
            (Finset.mem_range.mpr hj)
        have hzj : 0 < (y * Q ^ 2) ^ j := pow_pos hz j
        rw [div_le_iff₀ hzj] at hterm
        exact hterm
      · push Not at hj
        obtain ⟨i, rfl⟩ : ∃ i, j = i + 32 := ⟨j - 32, by omega⟩
        have ih' := ih i (by omega)
        have hs := hstep i
        have hz32 : (y * Q ^ 2) ^ (i + 32) = y ^ 32 * Q ^ 64 * (y * Q ^ 2) ^ i := by
          rw [pow_add, mul_pow, mul_pow, ← pow_mul]; ring
        have hnn : 0 ≤ y ^ 32 * Q ^ 64 := by positivity
        rw [hz32]
        calc L (i + 32) ≤ y ^ 32 * Q ^ 64 * L i := hs
          _ ≤ y ^ 32 * Q ^ 64 * (C * (y * Q ^ 2) ^ i) := mul_le_mul_of_nonneg_left ih' hnn
          _ = C * (y ^ 32 * Q ^ 64 * (y * Q ^ 2) ^ i) := by ring
  refine Summable.of_nonneg_of_le (fun j => div_nonneg (hL j) (by positivity))
    (fun j => ?_) ((summable_geometric_of_lt_one (le_of_lt hy0) hy1).mul_left C)
  have hQj : 0 < Q ^ (2 * j) := by positivity
  rw [div_le_iff₀ hQj]
  have h := hbound j
  rw [mul_pow, ← pow_mul] at h
  calc L j ≤ C * (y ^ j * Q ^ (2 * j)) := h
    _ = C * y ^ j * Q ^ (2 * j) := by ring

theorem record_chain (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ) (θ e : ℝ)
    (hθ0 : 0 ≤ θ) (hθ : θ ≤ 3 / 200) (he : 9 / 40 ≤ e)
    (hL : ∀ j, 0 < L j) (hd : ∀ k, 0 < d k)
    (hCh : ∀ k, (1 - θ) * (d k * (11 / 10 : ℝ) ^ (4 * k)) ≤ P k (k + 1) * L k)
    (hC : ∀ k j, k + 1 ≤ j → j ≤ k + 32 →
      P k j * L j ≤ (1 + θ) * (d k * (11 / 10 : ℝ) ^ (4 * j)))
    (hS : ∀ k j, k + 1 ≤ j → j ≤ k + 31 →
      P k j + e * (d k * (11 / 10 : ℝ) ^ (4 * j)) / L j ≤ P k (j + 1)) :
    Summable (fun j => L j / (11 / 10 : ℝ) ^ (2 * j)) := by
  have h1θ : 0 < 1 + θ := by linarith
  have he' : (61 / 50 : ℝ) ≤ 1 + e / (1 + θ) := by
    have : 11 / 50 ≤ e / (1 + θ) := by rw [le_div_iff₀ h1θ]; nlinarith
    linarith
  apply record_sum L (999 / 1000) (11 / 10) (by norm_num) (by norm_num) (by norm_num)
    (fun j => le_of_lt (hL j))
  intro k
  have hw := record_window L (P k) (d k) θ e (11 / 10) k hθ0 (by linarith) (by linarith)
    (by norm_num) (hd k) hL (hCh k) (hC k) (hS k)
  have hLk := hL k
  have hLk32 := hL (k + 32)
  have hE : (61 / 50 : ℝ) ^ 31 ≤ (1 + e / (1 + θ)) ^ 31 := pow_le_pow_left₀ (by norm_num) he' 31
  have h1 : (61 / 50 : ℝ) ^ 31 * (197 / 200) * L (k + 32)
      ≤ (1 + e / (1 + θ)) ^ 31 * (1 - θ) * L (k + 32) := by
    apply mul_le_mul_of_nonneg_right _ (le_of_lt hLk32)
    exact mul_le_mul hE (by linarith) (by norm_num) (le_trans (by positivity) hE)
  have h2 : (1 + θ) * (11 / 10 : ℝ) ^ 128 * L k ≤ (203 / 200) * (11 / 10 : ℝ) ^ 128 * L k := by
    apply mul_le_mul_of_nonneg_right _ (le_of_lt hLk)
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    linarith
  have h3 := mul_le_mul_of_nonneg_right record_numbers (le_of_lt hLk)
  have hpos : (0 : ℝ) < (61 / 50 : ℝ) ^ 31 * (197 / 200) := by positivity
  have h4 : (61 / 50 : ℝ) ^ 31 * (197 / 200) * L (k + 32)
      ≤ (61 / 50 : ℝ) ^ 31 * (197 / 200)
        * ((999 / 1000) ^ 32 * (11 / 10 : ℝ) ^ 64 * L k) := by
    calc (61 / 50 : ℝ) ^ 31 * (197 / 200) * L (k + 32)
        ≤ (203 / 200) * (11 / 10 : ℝ) ^ 128 * L k := h1.trans (hw.trans h2)
      _ ≤ (999 / 1000) ^ 32 * (11 / 10) ^ 64 * ((61 / 50) ^ 31 * (197 / 200)) * L k := h3
      _ = _ := by ring
  exact le_of_mul_le_mul_left h4 hpos
