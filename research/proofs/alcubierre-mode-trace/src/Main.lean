import Mathlib

open Filter Set Topology
noncomputable section
namespace WarpSource

-- Vacuum-subtracted single travelling mode, density in units ℏω/V.
-- Massless scalar state proportional to |0⟩ + (a/√2) exp(iφ) |2⟩.
-- θ is twice the travelling-wave phase (up to sign and origin).
def mode (a φ θ : ℝ) := (a^2 - a * Real.cos (θ - φ)) / (1 + a^2 / 2)

-- Comoving ds² = -dt² + (dx - b(s)dt)² + dy² + dz², s = x²+y²+z².
-- p,q,j,k are derivatives in s. u=x², w=s-u on a meridian. 8πG=c=1.
-- b is extended differentiably in s through 0, not via sqrt on negative arguments.
structure Wall where
  b : ℝ → ℝ
  p : ℝ → ℝ
  q : ℝ → ℝ
  j : ℝ → ℝ
  k : ℝ → ℝ
  db : ∀ s ≥ 0, HasDerivAt b (p s) s
  dp : ∀ s ≥ 0, HasDerivAt p (q s) s
  dq : ∀ s ≥ 0, HasDerivAt q (j s) s
  dj : ∀ s ≥ 0, HasDerivAt j (k s) s
  center : b 0 = 0
  tail : ∃ L : ℝ, L ≠ 0 ∧ Tendsto b atTop (𝓝 L)
  tp : Tendsto p atTop (𝓝 0)
  tq : Tendsto q atTop (𝓝 0)
  tj : Tendsto j atTop (𝓝 0)

-- At u=s the longitudinal mixed Einstein block has entries (0,-2p; 2p,0).
-- Any timelike eigenvector would have a time component t ≠ 0.
def restPossible (p : ℝ) : Prop :=
  ∃ t l eig : ℝ, t ≠ 0 ∧ -2*p*l = eig*t ∧ 2*p*t = eig*l

-- Nonzero entries of the orthonormal Riemann curvature operator on bivectors
-- (01,02,03,12,13,23), up to symmetry. Off-diagonal squares retain x² y².
def riemSq (b p q s u : ℝ) : ℝ :=
  let w := s-u
  let a := -2*b*p - 4*b*q*u - 4*p^2*u + p^2*w
  4*(a^2 + (-3*p^2*w)^2 + (-p^2*w)^2 +
    2*(4*u*w*(b*q+2*p^2)^2 - 4*q^2*u*w - (p+2*q*w)^2 - p^2))

def ricSq (b p q s u : ℝ) : ℝ :=
  let w := s-u
  let a := b*p+2*b*q*u+2*p^2*u
  (-2*(a+p^2*w))^2 + (2*(a-p^2*w))^2 + (2*p^2*w)^2 +
    2*(4*u*w*(b*q+2*p^2)^2 - (2*(p+q*w))^2 - 4*q^2*u*w)

def scalar (b p q s u : ℝ) := 4*b*p + 2*s*p^2 + u*(8*b*q+6*p^2)

def density (W : Wall) (s u : ℝ) := -(s-u)*(W.p s)^2

-- □R for R=U(s)+u A(s), U=4bp+2sp², A=8bq+6p².
-- Stationary box = spatial Laplacian minus ∂x(b² ∂x).
def boxR (b p q j k s u : ℝ) : ℝ :=
  let A := 8*b*q + 6*p^2
  let dA := 8*b*j + 20*p*q
  let ddA := 8*b*k + 28*p*j + 20*q^2
  let dU := 6*p^2 + 4*b*q + 4*s*p*q
  let ddU := 20*p*q + 4*b*j + 4*s*(q^2+p*j)
  4*s*(ddU+u*ddA) + 6*(dU+u*dA) + 8*u*dA + 2*A -
    (8*b*p*u*(dU+A+u*dA) + b^2*(2*(dU+A+u*dA)+4*u*(ddU+2*dA+u*ddA)))

-- Trace residual: Einstein + Weyl² + Euler + □R + arbitrary terms affine in u.
def residual (W : Wall) (c e h : ℝ) (m n : ℝ → ℝ) (s u : ℝ) :=
  let b := W.b s
  let p := W.p s
  let q := W.q s
  let R := scalar b p q s u
  let I := riemSq b p q s u
  let J := ricSq b p q s u
  R + c*(I-2*J+R^2/3) + e*(I-4*J+R^2) + h*boxR b p q (W.j s) (W.k s) s u + m s + n s*u


private theorem pinFlux (f g : ℝ → ℝ) (hf : ∀ s ≥ 0, HasDerivAt f (g s) s)
    (hz : f 0 = 0) (ht : Tendsto f atTop (𝓝 0)) (hp : ∀ s > 0, 0 ≤ g s) :
    ∀ s > 0, g s = 0 := by
  have hm : MonotoneOn f (Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · exact fun s hs => (hf s hs).continuousAt.continuousWithinAt
    · exact fun s hs => (hf s (interior_subset hs)).differentiableAt.differentiableWithinAt
    · rw [interior_Ici]
      intro s hs
      rw [(hf s (le_of_lt hs)).deriv]
      exact hp s hs
  have he : ∀ s ≥ 0, f s = 0 := by
    intro s hs
    apply le_antisymm
    · apply ge_of_tendsto ht
      filter_upwards [eventually_ge_atTop s] with y hy
      exact hm hs (hs.trans hy) hy
    · simpa only [hz] using hm (mem_Ici.mpr (le_refl (0 : ℝ))) (mem_Ici.mpr hs) hs
  intro s hs
  have hloc : f =ᶠ[𝓝 s] (fun _ => 0) :=
    (lt_mem_nhds hs).mono fun _ ht' => he _ (le_of_lt ht')
  rw [← (hf s hs.le).deriv, hloc.deriv_eq, deriv_const]

private theorem scalarMismatch (W : Wall) :
    ∃ s > 0, scalar (W.b s) (W.p s) (W.q s) s s < scalar (W.b s) (W.p s) (W.q s) s 0 := by
  obtain ⟨L, hne, ht⟩ := W.tail
  by_contra! h
  have hk : ∀ s > 0, 0 ≤ 8*W.b s*W.q s + 6*(W.p s)^2 := by
    intro s hs
    apply nonneg_of_mul_nonneg_right _ hs
    have hw := h s hs
    simp only [scalar, zero_mul, add_zero] at hw
    linarith
  have hflat := pinFlux (fun s => W.b s * W.p s) (fun s => W.p s * W.p s + W.b s * W.q s)
    (fun s hs => (W.db s hs).mul (W.dp s hs)) (by simp [W.center])
    (by simpa using ht.mul W.tp) (fun s hs => by nlinarith [hk s hs, sq_nonneg (W.p s)])
  have hp : ∀ s > 0, W.p s = 0 := by
    intro s hs
    nlinarith [hk s hs, hflat s hs, sq_nonneg (W.p s)]
  have hev : W.b =ᶠ[atTop] (fun _ => 0) := by
    filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
    obtain ⟨r, hr, he⟩ := exists_hasDerivAt_eq_slope W.b W.p hs
      (fun x hx => (W.db x hx.1).continuousAt.continuousWithinAt)
      (fun x hx => W.db x hx.1.le)
    rw [hp r hr.1, W.center, sub_zero, sub_zero] at he
    exact (div_eq_zero_iff.mp he.symm).resolve_right hs.ne'
  exact hne (tendsto_nhds_unique ht (tendsto_const_nhds.congr' hev.symm))



private theorem beyond {f : ℝ → ℝ} {v : ℝ} (hf : ∀ x > 2, f x = v) :
    ∀ x > 2, deriv f x = 0 := by
  intro x hx
  have he : f =ᶠ[𝓝 x] (fun _ => v) := (lt_mem_nhds hx).mono fun y hy => hf y hy
  rw [he.deriv_eq, deriv_const]

theorem compactWitness : ∃ W : Wall, (∀ s ∈ Icc (0:ℝ) 1, W.b s = 0) ∧ (∀ s ≥ 2, W.b s = -2) := by
  let f : ℝ → ℝ := fun s => -2 * Real.smoothTransition (s-1)
  have h : ContDiff ℝ 4 f := contDiff_const.mul ((Real.smoothTransition.contDiff (n := 4)).comp (contDiff_id.sub contDiff_const))
  have h1 : ContDiff ℝ 3 (deriv f) := h.deriv'
  have h2 : ContDiff ℝ 2 _ := h1.deriv'
  have h3 : ContDiff ℝ 1 _ := h2.deriv'
  have hb : ∀ x ≥ 2, f x = -2 := by
    intro x hx
    simp [f, Real.smoothTransition.one_of_one_le (show 1 ≤ x-1 by linarith)]
  have h0 : ∀ x ≤ 1, f x = 0 := by
    intro x hx
    simp [f, Real.smoothTransition.zero_of_nonpos (show x-1 ≤ 0 by linarith)]
  have hp : ∀ x > 2, deriv f x = 0 := beyond (v := -2) (fun x hx => hb x hx.le)
  have hq := beyond hp
  have hj := beyond hq
  let W : Wall := {
    b := f
    p := deriv f
    q := deriv (deriv f)
    j := deriv (deriv (deriv f))
    k := deriv (deriv (deriv (deriv f)))
    db := fun s _ => (h.differentiable (by norm_num) s).hasDerivAt
    dp := fun s _ => (h1.differentiable (by norm_num) s).hasDerivAt
    dq := fun s _ => (h2.differentiable (by norm_num) s).hasDerivAt
    dj := fun s _ => (h3.differentiable (by norm_num) s).hasDerivAt
    center := h0 _ (by norm_num)
    tail := ⟨-2, by norm_num, tendsto_atTop_of_eventually_const hb⟩
    tp := tendsto_atTop_of_eventually_const (i₀ := 3) fun x hx => hp x (by linarith)
    tq := tendsto_atTop_of_eventually_const (i₀ := 3) fun x hx => hq x (by linarith)
    tj := tendsto_atTop_of_eventually_const (i₀ := 3) fun x hx => hj x (by linarith) }
  exact ⟨W, fun x hx => h0 x hx.2, hb⟩


private theorem modeControl :
    ∀ a : ℝ, 0 < a → a < 1 → ∀ φ : ℝ,
      (∀ᶠ θ in 𝓝 φ, mode a φ θ < 0) ∧
      (∀ᶠ θ in 𝓝 φ, 0 < mode a (φ + Real.pi) θ) ∧
      0 < ∫ θ in φ..(φ + 2*Real.pi), mode a φ θ := by
  intro a ha ha1 φ
  have hc (ψ : ℝ) : Continuous (mode a ψ) := by
    unfold mode
    fun_prop (disch := positivity)
  refine ⟨(hc φ).continuousAt.eventually (gt_mem_nhds ?_),
    (hc (φ + Real.pi)).continuousAt.eventually (lt_mem_nhds ?_), ?_⟩
  · simp only [mode, sub_self, Real.cos_zero, mul_one]
    exact div_neg_of_neg_of_pos (by nlinarith) (by positivity)
  · simp only [mode, show φ - (φ + Real.pi) = -Real.pi by ring,
      Real.cos_neg, Real.cos_pi, mul_neg_one, sub_neg_eq_add]
    positivity
  · let F := fun θ : ℝ => (a^2 * (θ - φ) - a * Real.sin (θ - φ)) / (1 + a^2 / 2)
    have hd (θ : ℝ) : HasDerivAt F (mode a φ θ) θ := by
      have h := (hasDerivAt_id' θ).sub_const φ
      simpa only [F, mode, Pi.sub_apply, mul_one] using
        ((h.const_mul (a^2)).sub (h.sin.const_mul a)).div_const (1 + a^2 / 2)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _ => hd θ)
      ((hc φ).intervalIntegrable _ _)]
    simp only [F, add_sub_cancel_left, Real.sin_two_pi, sub_self, Real.sin_zero,
      mul_zero, sub_zero, zero_div]
    positivity

private theorem wallTransition (W : Wall) :
    ∀ a d : ℝ, 0 < a → a < d → W.b a ≠ W.b d →
      ∃ r ∈ Ioo a d, density W r 0 ≤ -a*((W.b d-W.b a)/(d-a))^2 ∧
        density W r 0 < 0 ∧ ¬ restPossible (W.p r) := by
  intro a d ha had hne
  obtain ⟨r, hr, hs⟩ := exists_hasDerivAt_eq_slope W.b W.p had
    (fun x hx => (W.db x (ha.le.trans hx.1)).continuousAt.continuousWithinAt)
    (fun x hx => W.db x (ha.trans hx.1).le)
  have hp : W.p r ≠ 0 := hs.symm ▸ div_ne_zero (sub_ne_zero.mpr hne.symm) (sub_ne_zero.mpr had.ne')
  have hsq := sq_pos_of_ne_zero hp
  refine ⟨r, hr, ?_, ?_, ?_⟩
  · rw [density, sub_zero, ← hs]
    exact mul_le_mul_of_nonneg_right (neg_le_neg hr.1.le) hsq.le
  · rw [density, sub_zero]
    exact mul_neg_of_neg_of_pos (neg_lt_zero.mpr (ha.trans hr.1)) hsq
  · rintro ⟨t, l, eig, ht, h₁, h₂⟩
    have hpos := add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero ht) (sq_nonneg l)
    apply mul_ne_zero (mul_ne_zero two_ne_zero hp) hpos.ne'
    linear_combination t * h₂ - l * h₁


set_option maxHeartbeats 1000000 in
private theorem angularObstruction (W : Wall)
    (sc : ∃ s > 0, scalar (W.b s) (W.p s) (W.q s) s s < scalar (W.b s) (W.p s) (W.q s) s 0) :
    ∀ c e h : ℝ, c ≠ 0 → ∀ m n : ℝ → ℝ, ∃ s > 0,
      0 < c * (residual W c e h m n s 0 + residual W c e h m n s s -
        2 * residual W c e h m n s (s/2)) := by
  intro c e h hc m n
  by_contra! H
  let f := fun s => c*h * (W.b s)^2 * (8*W.b s*W.j s + 20*W.p s*W.q s)
  let g := fun s => c*h * (2*W.b s*W.p s * (8*W.b s*W.j s + 20*W.p s*W.q s) +
    (W.b s)^2 * (8*W.b s*W.k s + 28*W.p s*W.j s + 20*(W.q s)^2))
  have hf : ∀ s ≥ 0, HasDerivAt f (g s) s := by
    intro s hs
    have db := W.db s hs
    have dp := W.dp s hs
    have dq := W.dq s hs
    have dj := W.dj s hs
    convert ((db.pow 2).const_mul (c*h)).mul
      ((((db.const_mul 8).mul dj)).add ((dp.const_mul 20).mul dq)) using 1
    dsimp [g]
    ring
  have hz : f 0 = 0 := by simp [f, W.center]
  obtain ⟨L, _, tb⟩ := W.tail
  have ht : Tendsto f atTop (𝓝 0) := by
    simpa [f] using ((tb.pow 2).const_mul (c*h)).mul
      (((tb.const_mul 8).mul W.tj).add ((W.tp.const_mul 20).mul W.tq))
  have bound : ∀ s > 0, 4/3 * c^2 * (W.b s * W.q s)^2 ≤ g s := by
    intro s hs
    have iden : c * (residual W c e h m n s 0 + residual W c e h m n s s -
        2 * residual W c e h m n s (s/2)) =
        2*s^2 * (4/3 * c^2 * (W.b s * W.q s)^2 - g s) := by
      simp only [residual, riemSq, ricSq, scalar, boxR, g]
      ring
    have hu := H s hs
    rw [iden] at hu
    exact le_of_not_gt fun hgt => (not_lt_of_ge hu) (mul_pos (by positivity) (sub_pos.mpr hgt))
  obtain ⟨s, hs, hsc⟩ := sc
  have zero := pinFlux f g hf hz ht (fun t ht => le_trans (by positivity) (bound t ht)) s hs
  have hne : W.b s * W.q s ≠ 0 := by
    intro he
    unfold scalar at hsc
    nlinarith only [hsc, congrArg (fun x => s*x) he, mul_nonneg hs.le (sq_nonneg (W.p s))]
  have bs := bound s hs
  rw [zero] at bs
  exact (not_lt_of_ge bs) (by positivity)


theorem subvacuum_and_source_obstruction :
    (∀ a : ℝ, 0 < a → a < 1 → ∀ φ : ℝ,
      (∀ᶠ θ in 𝓝 φ, mode a φ θ < 0) ∧
      (∀ᶠ θ in 𝓝 φ, 0 < mode a (φ + Real.pi) θ) ∧
      0 < ∫ θ in φ..(φ + 2*Real.pi), mode a φ θ) ∧
    (∃ W : Wall, (∀ s ∈ Icc (0:ℝ) 1, W.b s = 0) ∧ (∀ s ≥ 2, W.b s = -2)) ∧
    (∀ W : Wall,
      (∀ a d : ℝ, 0 < a → a < d → W.b a ≠ W.b d →
        ∃ r ∈ Ioo a d, density W r 0 ≤ -a*((W.b d-W.b a)/(d-a))^2 ∧
          density W r 0 < 0 ∧ ¬ restPossible (W.p r)) ∧
      (∃ s > 0, scalar (W.b s) (W.p s) (W.q s) s s < scalar (W.b s) (W.p s) (W.q s) s 0) ∧
      (∀ c e h : ℝ, c ≠ 0 → ∀ m n : ℝ → ℝ, ∃ s > 0,
        0 < c * (residual W c e h m n s 0 + residual W c e h m n s s -
        2 * residual W c e h m n s (s/2)))) := by
  refine ⟨modeControl, compactWitness, ?_⟩
  intro W
  have sc := scalarMismatch W
  exact ⟨wallTransition W, sc, angularObstruction W sc⟩

end WarpSource
end
