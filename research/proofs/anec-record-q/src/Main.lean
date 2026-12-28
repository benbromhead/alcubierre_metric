import Mathlib

/-- One window of length `M + 1`: chord at `k`, slope growth on `k+1..k+M`, tangent at `k+M+1`. -/
lemma record_window_Q (L P : ℕ → ℝ) (d θ e Q : ℝ) (k M : ℕ)
    (hθ0 : 0 ≤ θ) (hθ1 : θ < 1) (he : 0 ≤ e) (hQ : 0 < Q) (hd : 0 < d)
    (hL : ∀ j, 0 < L j)
    (hCh : (1 - θ) * (d * Q ^ (4 * k)) ≤ P (k + 1) * L k)
    (hC : ∀ j, k + 1 ≤ j → j ≤ k + (M + 1) → P j * L j ≤ (1 + θ) * (d * Q ^ (4 * j)))
    (hS : ∀ j, k + 1 ≤ j → j ≤ k + M → P j + e * (d * Q ^ (4 * j)) / L j ≤ P (j + 1)) :
    (1 + e / (1 + θ)) ^ M * (1 - θ) * L (k + (M + 1)) ≤ (1 + θ) * Q ^ (4 * (M + 1)) * L k := by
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
  have hmul : ∀ j, k + 1 ≤ j → j ≤ k + M → 0 ≤ P j → (1 + e') * P j ≤ P (j + 1) := by
    intro j hj1 hj2 hPj
    have hc := hC j hj1 (by omega)
    have hs := hS j hj1 hj2
    have hLj := hL j
    have key : e' * P j ≤ e * (d * Q ^ (4 * j)) / L j := by
      rw [he', le_div_iff₀ hLj, div_mul_eq_mul_div, div_mul_eq_mul_div, div_le_iff₀ h1θ]
      nlinarith [mul_le_mul_of_nonneg_left hc he]
    nlinarith
  have hiter : ∀ i, i ≤ M → (1 + e') ^ i * P (k + 1) ≤ P (k + 1 + i) := by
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
  have hI : (1 + e') ^ M * P (k + 1) ≤ P (k + (M + 1)) := by
    have h := hiter M le_rfl
    rwa [show k + 1 + M = k + (M + 1) by omega] at h
  have hc := hC (k + (M + 1)) (by omega) le_rfl
  rw [show 4 * (k + (M + 1)) = 4 * k + 4 * (M + 1) by ring, pow_add] at hc
  have hLk := hL k
  have hLkM := hL (k + (M + 1))
  have hX : 0 < d * Q ^ (4 * k) := by positivity
  have h1e : 0 ≤ (1 + e') ^ M := pow_nonneg (by linarith) M
  have A : (1 + e') ^ M * ((1 - θ) * (d * Q ^ (4 * k))) * L (k + (M + 1))
      ≤ (1 + e') ^ M * (P (k + 1) * L k) * L (k + (M + 1)) :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hCh h1e) (le_of_lt hLkM)
  have B : (1 + e') ^ M * (P (k + 1) * L k) * L (k + (M + 1))
      ≤ P (k + (M + 1)) * L (k + (M + 1)) * L k := by
    have := mul_le_mul_of_nonneg_right hI (mul_nonneg (le_of_lt hLk) (le_of_lt hLkM))
    calc (1 + e') ^ M * (P (k + 1) * L k) * L (k + (M + 1))
        = (1 + e') ^ M * P (k + 1) * (L k * L (k + (M + 1))) := by ring
      _ ≤ P (k + (M + 1)) * (L k * L (k + (M + 1))) := this
      _ = P (k + (M + 1)) * L (k + (M + 1)) * L k := by ring
  have Cc : P (k + (M + 1)) * L (k + (M + 1)) * L k
      ≤ (1 + θ) * (d * (Q ^ (4 * k) * Q ^ (4 * (M + 1)))) * L k :=
    mul_le_mul_of_nonneg_right hc (le_of_lt hLk)
  have h' : (d * Q ^ (4 * k)) * ((1 + e') ^ M * (1 - θ) * L (k + (M + 1)))
      ≤ (d * Q ^ (4 * k)) * ((1 + θ) * Q ^ (4 * (M + 1)) * L k) := by
    calc (d * Q ^ (4 * k)) * ((1 + e') ^ M * (1 - θ) * L (k + (M + 1)))
        = (1 + e') ^ M * ((1 - θ) * (d * Q ^ (4 * k))) * L (k + (M + 1)) := by ring
      _ ≤ (1 + θ) * (d * (Q ^ (4 * k) * Q ^ (4 * (M + 1)))) * L k := A.trans (B.trans Cc)
      _ = (d * Q ^ (4 * k)) * ((1 + θ) * Q ^ (4 * (M + 1)) * L k) := by ring
  exact le_of_mul_le_mul_left h' hX

/-- Chaining windows: `a (k + N) ≤ λ a k` with `λ < 1` and `a ≥ 0` makes `a` summable. -/
lemma shift_summable (a : ℕ → ℝ) (N : ℕ) (hN : 0 < N) (lam : ℝ) (hl0 : 0 ≤ lam) (hl1 : lam < 1)
    (ha : ∀ j, 0 ≤ a j) (hstep : ∀ k, a (k + N) ≤ lam * a k) : Summable a := by
  set S0 := ∑ i ∈ Finset.range N, a i with hS0
  have hS0nn : 0 ≤ S0 := Finset.sum_nonneg fun i _ => ha i
  have h1l : 0 < 1 - lam := by linarith
  have hbound : ∀ n, ∑ i ∈ Finset.range n, a i ≤ S0 / (1 - lam) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      have hS0le : S0 ≤ S0 / (1 - lam) := by
        rw [le_div_iff₀ h1l]; nlinarith
      by_cases hn : n < N
      · calc ∑ i ∈ Finset.range n, a i ≤ S0 :=
            Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_subset_range.mpr hn.le)
              fun i _ _ => ha i
          _ ≤ _ := hS0le
      · push Not at hn
        obtain ⟨m, rfl⟩ : ∃ m, n = m + N := ⟨n - N, by omega⟩
        have ihm := ih m (by omega)
        rw [add_comm m N, Finset.sum_range_add]
        have h2 : ∑ i ∈ Finset.range m, a (N + i) ≤ lam * ∑ i ∈ Finset.range m, a i := by
          rw [Finset.mul_sum]
          exact Finset.sum_le_sum fun i _ => by rw [add_comm]; exact hstep i
        have h3 : lam * ∑ i ∈ Finset.range m, a i ≤ lam * (S0 / (1 - lam)) :=
          mul_le_mul_of_nonneg_left ihm hl0
        have h4 : S0 + lam * (S0 / (1 - lam)) = S0 / (1 - lam) := by
          field_simp; ring
        linarith
  exact summable_of_sum_range_le ha hbound

theorem record_chain_Q (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ) (Q θ e : ℝ) (M : ℕ)
    (hQ : 0 < Q) (hθ0 : 0 ≤ θ) (hθ1 : θ < 1) (he : 0 ≤ e)
    (hnum : (1 + θ) * Q ^ (2 * (M + 1)) < (1 - θ) * (1 + e / (1 + θ)) ^ M)
    (hL : ∀ j, 0 < L j) (hd : ∀ k, 0 < d k)
    (hCh : ∀ k, (1 - θ) * (d k * Q ^ (4 * k)) ≤ P k (k + 1) * L k)
    (hC : ∀ k j, k + 1 ≤ j → j ≤ k + (M + 1) →
      P k j * L j ≤ (1 + θ) * (d k * Q ^ (4 * j)))
    (hS : ∀ k j, k + 1 ≤ j → j ≤ k + M →
      P k j + e * (d k * Q ^ (4 * j)) / L j ≤ P k (j + 1)) :
    Summable (fun j => L j / Q ^ (2 * j)) := by
  set A : ℝ := (1 - θ) * (1 + e / (1 + θ)) ^ M with hA
  have h1θ : 0 < 1 + θ := by linarith
  have hApos : 0 < A := by
    have : 0 < 1 - θ := by linarith
    have : 0 < 1 + e / (1 + θ) := by have := div_nonneg he h1θ.le; linarith
    positivity
  set lam : ℝ := (1 + θ) * Q ^ (2 * (M + 1)) / A with hlam
  have hl0 : 0 ≤ lam := by positivity
  have hl1 : lam < 1 := by rw [hlam, div_lt_one hApos]; exact hnum
  apply shift_summable _ (M + 1) (by omega) lam hl0 hl1
    (fun j => div_nonneg (hL j).le (by positivity))
  intro k
  have hw := record_window_Q L (P k) (d k) θ e Q k M hθ0 hθ1 he hQ (hd k) hL (hCh k) (hC k) (hS k)
  have hQk : 0 < Q ^ (2 * k) := by positivity
  have hQM : 0 < Q ^ (2 * (M + 1)) := by positivity
  have e1 : Q ^ (2 * (k + (M + 1))) = Q ^ (2 * k) * Q ^ (2 * (M + 1)) := by
    rw [← pow_add]; ring_nf
  have e2 : Q ^ (4 * (M + 1)) = Q ^ (2 * (M + 1)) * Q ^ (2 * (M + 1)) := by
    rw [← pow_add]; ring_nf
  rw [e1, div_le_iff₀ (by positivity), hlam]
  rw [e2] at hw
  have hw' : A * L (k + (M + 1)) ≤ (1 + θ) * (Q ^ (2 * (M + 1)) * Q ^ (2 * (M + 1))) * L k := by
    rw [hA]; linarith
  have : (1 + θ) * Q ^ (2 * (M + 1)) / A * (L k / Q ^ (2 * k)) * (Q ^ (2 * k) * Q ^ (2 * (M + 1)))
      = (1 + θ) * (Q ^ (2 * (M + 1)) * Q ^ (2 * (M + 1))) * L k / A := by
    field_simp
  rw [this, le_div_iff₀ hApos]
  linarith

theorem record_chain_kappa (κ : ℝ) (hκ : 4 < κ) :
    ∃ Q θ₀ : ℝ, ∃ M : ℕ, 1 < Q ∧ Q ≤ 11 / 10 ∧ 0 < θ₀ ∧ θ₀ ≤ 3 / 200 ∧
      ∀ (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ) (θ e : ℝ), 0 ≤ θ → θ ≤ θ₀ →
        (1 - θ₀) * (κ / 2) * ((Q ^ 2 - 1) / (Q ^ 2 + 1)) ≤ e →
        (∀ j, 0 < L j) → (∀ k, 0 < d k) →
        (∀ k, (1 - θ) * (d k * Q ^ (4 * k)) ≤ P k (k + 1) * L k) →
        (∀ k j, k + 1 ≤ j → j ≤ k + (M + 1) →
          P k j * L j ≤ (1 + θ) * (d k * Q ^ (4 * j))) →
        (∀ k j, k + 1 ≤ j → j ≤ k + M →
          P k j + e * (d k * Q ^ (4 * j)) / L j ≤ P k (j + 1)) →
        Summable (fun j => L j / Q ^ (2 * j)) := by
  set δ : ℝ := min κ 5 - 4 with hδ
  have hδ0 : 0 < δ := by rw [hδ]; exact sub_pos.mpr (lt_min hκ (by norm_num))
  have hδ1 : δ ≤ 1 := by rw [hδ]; linarith [min_le_right κ 5]
  have hκδ : 4 + δ ≤ κ := by rw [hδ]; linarith [min_le_left κ 5]
  set x : ℝ := δ / 50 with hx
  have hx0 : 0 < x := by positivity
  set Q : ℝ := Real.sqrt (1 + x) with hQ
  have hQ2 : Q ^ 2 = 1 + x := Real.sq_sqrt (by positivity)
  have hQ1 : 1 < Q := by
    rw [hQ, Real.lt_sqrt (by norm_num)]; linarith
  have hQle : Q ≤ 11 / 10 := by
    rw [hQ, Real.sqrt_le_left (by norm_num)]; linarith
  set θ₀ : ℝ := δ / 100 with hθ₀
  have hθ₀0 : 0 < θ₀ := by positivity
  have hθ₀1 : θ₀ ≤ 3 / 200 := by rw [hθ₀]; linarith
  set γ : ℝ := δ ^ 2 / 1000 with hγ
  have hγ0 : 0 < γ := by positivity
  -- the key one-step inequality: (1-θ₀)(κ₀/2) x/(2+x) ≥ (1+θ₀)(x + γ(1+x))
  have hkey : (1 + θ₀) * (x + γ * (1 + x)) ≤ (1 - θ₀) * ((4 + δ) / 2) * (x / (2 + x)) := by
    rw [hx, hθ₀, hγ]
    rw [show (1 - δ / 100) * ((4 + δ) / 2) * (δ / 50 / (2 + δ / 50))
        = (1 - δ / 100) * (4 + δ) * δ / (200 + 2 * δ) by field_simp; ring]
    rw [le_div_iff₀ (by positivity)]
    have h3 : 0 ≤ δ ^ 3 := by positivity
    have h4 : 0 ≤ δ ^ 4 := by positivity
    have h5 : 0 ≤ δ ^ 5 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hδ1 h3, mul_le_mul_of_nonneg_left hδ1 h4,
      mul_le_mul_of_nonneg_left hδ1 (sq_nonneg δ), mul_le_mul_of_nonneg_left hδ1 h5,
      mul_pos hδ0 hδ0]
  set β : ℝ := 1 + γ with hβ
  have hβ1 : 1 < β := by linarith
  obtain ⟨M, hM⟩ := pow_unbounded_of_one_lt ((1 + θ₀) * (1 + x) / (1 - θ₀)) hβ1
  refine ⟨Q, θ₀, M, hQ1, hQle, hθ₀0, hθ₀1, ?_⟩
  intro L P d θ e hθ0 hθ hE hL hd hCh hC hS
  have h1θ : 0 < 1 + θ := by linarith
  have hfrac : (Q ^ 2 - 1) / (Q ^ 2 + 1) = x / (2 + x) := by rw [hQ2]; ring_nf
  rw [hfrac] at hE
  have hxf : 0 ≤ x / (2 + x) := by positivity
  have hE' : (1 - θ₀) * ((4 + δ) / 2) * (x / (2 + x)) ≤ e := by
    refine le_trans ?_ hE
    apply mul_le_mul_of_nonneg_right _ hxf
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    linarith
  have he0 : 0 ≤ e := by
    have : 0 ≤ (1 - θ₀) * ((4 + δ) / 2) * (x / (2 + x)) := by
      have : 0 ≤ 1 - θ₀ := by linarith
      positivity
    linarith
  have hstep : (1 + x) * β ≤ 1 + e / (1 + θ) := by
    have h1 : (1 + θ₀) * (x + γ * (1 + x)) ≤ e := le_trans hkey hE'
    have h2 : (1 + θ) * (x + γ * (1 + x)) ≤ e := by
      have : 0 ≤ x + γ * (1 + x) := by positivity
      nlinarith
    have h3 : x + γ * (1 + x) ≤ e / (1 + θ) := by rw [le_div_iff₀ h1θ]; linarith
    rw [hβ]; nlinarith
  apply record_chain_Q L P d Q θ e M (by linarith) hθ0 (by linarith) he0 ?_ hL hd hCh hC hS
  -- window number condition
  have h1θ₀ : 0 < 1 - θ₀ := by linarith
  have hM' : (1 + θ₀) * (1 + x) < (1 - θ₀) * β ^ M := by
    rw [div_lt_iff₀ h1θ₀] at hM; linarith
  have hpowQ : Q ^ (2 * (M + 1)) = (1 + x) ^ M * (1 + x) := by
    rw [pow_mul, hQ2, pow_succ]
  rw [hpowQ]
  have hxM : 0 < (1 + x) ^ M := by positivity
  have hb : ((1 + x) * β) ^ M ≤ (1 + e / (1 + θ)) ^ M :=
    pow_le_pow_left₀ (by positivity) hstep M
  rw [mul_pow] at hb
  have hθθ : (1 + θ) * (1 - θ₀) ≤ (1 - θ) * (1 + θ₀) := by nlinarith
  -- (1+θ)(1+x)^M(1+x) < (1-θ)(1+x)^M β^M
  have hA : (1 + θ) * ((1 + x) ^ M * (1 + x)) * (1 - θ₀)
      < (1 - θ) * ((1 + x) ^ M * β ^ M) * (1 - θ₀) := by
    have h1 : (1 + θ) * ((1 + x) ^ M * (1 + x)) * (1 - θ₀)
        = ((1 + θ) * (1 - θ₀)) * ((1 + x) ^ M * (1 + x)) := by ring
    have h2 : ((1 + θ) * (1 - θ₀)) * ((1 + x) ^ M * (1 + x))
        ≤ ((1 - θ) * (1 + θ₀)) * ((1 + x) ^ M * (1 + x)) :=
      mul_le_mul_of_nonneg_right hθθ (by positivity)
    have h3 : ((1 - θ) * (1 + θ₀)) * ((1 + x) ^ M * (1 + x))
        = (1 - θ) * (1 + x) ^ M * ((1 + θ₀) * (1 + x)) := by ring
    have h4 : (1 - θ) * (1 + x) ^ M * ((1 + θ₀) * (1 + x))
        < (1 - θ) * (1 + x) ^ M * ((1 - θ₀) * β ^ M) :=
      mul_lt_mul_of_pos_left hM' (by
        have : 0 < 1 - θ := by linarith
        positivity)
    have h5 : (1 - θ) * (1 + x) ^ M * ((1 - θ₀) * β ^ M)
        = (1 - θ) * ((1 + x) ^ M * β ^ M) * (1 - θ₀) := by ring
    linarith
  have hA' := lt_of_mul_lt_mul_right hA h1θ₀.le
  have : (1 - θ) * ((1 + x) ^ M * β ^ M) ≤ (1 - θ) * (1 + e / (1 + θ)) ^ M :=
    mul_le_mul_of_nonneg_left hb (by linarith)
  linarith

theorem record_chain_sharp (Q : ℝ) (hQ : 1 < Q) (M : ℕ) :
    ∃ (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ), (∀ j, 0 < L j) ∧ (∀ k, 0 < d k) ∧
      (∀ k, (1 - 0) * (d k * Q ^ (4 * k)) ≤ P k (k + 1) * L k) ∧
      (∀ k j, k + 1 ≤ j → j ≤ k + (M + 1) →
        P k j * L j ≤ (1 + 0) * (d k * Q ^ (4 * j))) ∧
      (∀ k j, k + 1 ≤ j → j ≤ k + M →
        P k j + (2 * (Q ^ 2 + 1) / 2) * ((Q ^ 2 - 1) / (Q ^ 2 + 1)) * (d k * Q ^ (4 * j)) / L j
          ≤ P k (j + 1)) ∧
      ¬ Summable (fun j => L j / Q ^ (2 * j)) := by
  have hQ0 : 0 < Q := by linarith
  have h4 : ∀ j : ℕ, Q ^ (4 * j) = Q ^ (2 * j) * Q ^ (2 * j) := fun j => by
    rw [← pow_add]; ring_nf
  refine ⟨fun j => Q ^ (2 * j), fun _ j => Q ^ (2 * j), fun _ => 1, fun j => by positivity,
    fun _ => one_pos, fun k => ?_, fun k j _ _ => ?_, fun k j _ _ => ?_, ?_⟩
  · rw [h4]
    have : Q ^ (2 * k) ≤ Q ^ (2 * (k + 1)) := pow_le_pow_right₀ hQ.le (by omega)
    have hk : 0 < Q ^ (2 * k) := by positivity
    nlinarith
  · rw [h4]; linarith
  · have hj : 0 < Q ^ (2 * j) := by positivity
    have e1 : (2 * (Q ^ 2 + 1) / 2) * ((Q ^ 2 - 1) / (Q ^ 2 + 1)) = Q ^ 2 - 1 := by
      field_simp
    show Q ^ (2 * j) + (2 * (Q ^ 2 + 1) / 2) * ((Q ^ 2 - 1) / (Q ^ 2 + 1)) * (1 * Q ^ (4 * j))
      / Q ^ (2 * j) ≤ Q ^ (2 * (j + 1))
    rw [e1, h4, show 2 * (j + 1) = 2 * j + 2 by ring, pow_add]
    have : (Q ^ 2 - 1) * (1 * (Q ^ (2 * j) * Q ^ (2 * j))) / Q ^ (2 * j)
        = (Q ^ 2 - 1) * Q ^ (2 * j) := by field_simp
    rw [this]; nlinarith
  · intro hs
    have := hs.tendsto_atTop_zero
    have e : (fun j : ℕ => Q ^ (2 * j) / Q ^ (2 * j)) = fun _ => (1 : ℝ) := by
      funext j; exact div_self (by positivity)
    rw [e] at this
    exact one_ne_zero (tendsto_nhds_unique this tendsto_const_nhds).symm
