import Mathlib

open Real Filter Topology Set
open scoped ContDiff

noncomputable section
namespace BagProfile

/-! ### Clamps, fields, global existence -/

/-- Clamp to `[a, c]`. -/
def clp (a c x : ℝ) : ℝ := max a (min c x)

lemma clp_of_mem {a c x : ℝ} (h1 : a ≤ x) (h2 : x ≤ c) : clp a c x = x := by
  simp [clp, min_eq_right h2, max_eq_right h1]

lemma clp_mem {a c : ℝ} (h : a ≤ c) (x : ℝ) : clp a c x ∈ Icc a c :=
  ⟨le_max_left _ _, max_le h (min_le_left _ _)⟩

lemma clp_lip (a c : ℝ) : LipschitzWith 1 (clp a c) :=
  (LipschitzWith.id.const_min c).const_max a

lemma clp_cont (a c : ℝ) : Continuous (clp a c) := (clp_lip a c).continuous

lemma clp_hi {a c x : ℝ} (h : a ≤ c) (hx : c ≤ x) : clp a c x = c := by
  simp [clp, min_eq_left hx, max_eq_right h]

lemma clp_lo {a c x : ℝ} (h : a ≤ c) (hx : x ≤ a) : clp a c x = a := by
  simp [clp, min_eq_right (hx.trans h), max_eq_left hx]

/-- The true field of `Z' = V Z`, `V' = -F'(Z) Z / 2`. -/
def fT (F : ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ := (p.2 * p.1, -deriv F p.1 * p.1 / 2)

/-- The clamped field. -/
def fC (F : ℝ → ℝ) (L U R : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  fT F (clp L U p.1, clp (-R) R p.2)

lemma fC_eq {F : ℝ → ℝ} {L U R : ℝ} {p : ℝ × ℝ} (h1 : L ≤ p.1) (h2 : p.1 ≤ U) (h3 : |p.2| ≤ R) :
    fC F L U R p = fT F p := by
  have := abs_le.1 h3
  simp only [fC, clp_of_mem h1 h2, clp_of_mem this.1 this.2]

lemma fT_contDiff {F : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) : ContDiff ℝ ∞ (fT F) := by
  have hd := (contDiff_infty_iff_deriv.1 hF).2
  exact (contDiff_snd.mul contDiff_fst).prodMk
    (((hd.comp contDiff_fst).neg.mul contDiff_fst).div_const 2)

lemma fC_lip_bdd {F : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) {L U : ℝ} (hLU : L ≤ U) {R : ℝ} (hR : 0 ≤ R) :
    ∃ K C : NNReal, LipschitzWith K (fC F L U R) ∧ ∀ p, ‖fC F L U R p‖ ≤ C := by
  set B : Set (ℝ × ℝ) := Icc L U ×ˢ Icc (-R) R with hB
  have hBc : IsCompact B := isCompact_Icc.prod isCompact_Icc
  have hBv : Convex ℝ B := (convex_Icc L U).prod (convex_Icc (-R) R)
  have hc : ContDiff ℝ 1 (fT F) := (fT_contDiff hF).of_le (by exact_mod_cast le_top)
  obtain ⟨C, hC⟩ := hBc.exists_bound_of_continuousOn (hc.continuous_fderiv one_ne_zero).continuousOn
  obtain ⟨M, hM⟩ := hBc.exists_bound_of_continuousOn (fT_contDiff hF).continuous.continuousOn
  have hmem : ∀ p : ℝ × ℝ, (clp L U p.1, clp (-R) R p.2) ∈ B := fun p =>
    ⟨clp_mem hLU _, clp_mem (by linarith) _⟩
  have hlip : LipschitzOnWith (Real.toNNReal C) (fT F) B := by
    refine Convex.lipschitzOnWith_of_nnnorm_fderiv_le (𝕜 := ℝ) (fun x _ => ?_) (fun x hx => ?_) hBv
    · exact (hc.differentiable one_ne_zero).differentiableAt
    · have := hC x hx
      rw [← NNReal.coe_le_coe, coe_nnnorm]
      exact this.trans (Real.le_coe_toNNReal C)
  refine ⟨Real.toNNReal C, Real.toNNReal M, ?_, fun p => (hM _ (hmem p)).trans (Real.le_coe_toNNReal M)⟩
  refine LipschitzWith.of_dist_le_mul fun p q => ?_
  have h1 := hlip.dist_le_mul _ (hmem p) _ (hmem q)
  have h2 : dist (clp L U p.1, clp (-R) R p.2) (clp L U q.1, clp (-R) R q.2) ≤ dist p q := by
    rw [Prod.dist_eq, Prod.dist_eq]
    have a1 := (clp_lip L U).dist_le_mul p.1 q.1
    have a2 := (clp_lip (-R) R).dist_le_mul p.2 q.2
    rw [NNReal.coe_one, one_mul] at a1 a2
    exact max_le_max a1 a2
  exact h1.trans (mul_le_mul_of_nonneg_left h2 (NNReal.coe_nonneg _))

/-- Gluing a compatible family of curves on the intervals `[-(n+1), n+1]`. -/
lemma glue {E : Type*} (γ : ℕ → ℝ → E)
    (h : ∀ n m : ℕ, n ≤ m → ∀ t : ℝ, |t| ≤ n + 1 → γ n t = γ m t) :
    ∃ Γ : ℝ → E, ∀ (n : ℕ) (t : ℝ), |t| ≤ n + 1 → Γ t = γ n t := by
  refine ⟨fun t => γ ⌈|t|⌉₊ t, fun n t ht => ?_⟩
  rcases le_total ⌈|t|⌉₊ n with hk | hk
  · exact h _ _ hk t (le_trans (Nat.le_ceil _) (by linarith))
  · exact (h _ _ hk t ht).symm

/-- Global solutions of an autonomous ODE with globally Lipschitz, bounded right-hand side. -/
lemma global_sol {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {g : E → E} {K L : NNReal} (hK : LipschitzWith K g)
    (hL : ∀ x, ‖g x‖ ≤ L) (x₀ : E) :
    ∃ γ : ℝ → E, γ 0 = x₀ ∧ ∀ t, HasDerivAt γ (g (γ t)) t := by
  have loc : ∀ n : ℕ, ∃ α : ℝ → E, α 0 = x₀ ∧
      ∀ t ∈ Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1),
        HasDerivWithinAt α (g (α t)) (Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1)) t := by
    intro n
    have h0 : (0 : ℝ) ∈ Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1) := by
      constructor <;> linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    have hPL : IsPicardLindelof (fun _ : ℝ => g) (⟨0, h0⟩ : Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1))
        x₀ (L * ((n : NNReal) + 1)) 0 L K :=
      { lipschitzOnWith := fun t _ => hK.lipschitzOnWith
        continuousOn := fun x _ => continuousOn_const
        norm_le := fun t _ x _ => hL x
        mul_max_le := by
          have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          simp only [sub_zero, zero_sub, neg_neg, max_self, NNReal.coe_mul, NNReal.coe_add,
            NNReal.coe_natCast, NNReal.coe_one, NNReal.coe_zero]
          exact le_rfl }
    obtain ⟨α, hα0, hα⟩ := hPL.exists_eq_forall_mem_Icc_hasDerivWithinAt
      (x := x₀) (Metric.mem_closedBall_self (by simp))
    exact ⟨α, hα0, hα⟩
  choose α hα0 hα using loc
  have hcont : ∀ n : ℕ, ContinuousOn (α n) (Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1)) :=
    fun n t ht => (hα n t ht).continuousWithinAt
  have hder : ∀ (n : ℕ) (t : ℝ), t ∈ Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1) →
      HasDerivAt (α n) (g (α n t)) t := fun n t ht =>
    (hα n t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2)
  have hcompat : ∀ n m : ℕ, n ≤ m → ∀ t : ℝ, |t| ≤ n + 1 → α n t = α m t := by
    intro n m hnm t ht
    have hnm' : (n : ℝ) ≤ m := Nat.cast_le.2 hnm
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hsub : Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1) ⊆ Icc (-((m : ℝ) + 1)) ((m : ℝ) + 1) :=
      Icc_subset_Icc (by linarith) (by linarith)
    have hsub' : Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1) ⊆ Ioo (-((m : ℝ) + 1)) ((m : ℝ) + 1) :=
      Ioo_subset_Ioo (by linarith) (by linarith)
    have := ODE_solution_unique_of_mem_Icc (v := fun _ : ℝ => g) (s := fun _ => univ) (K := K)
      (f := α n) (g := α m) (a := -((n : ℝ) + 1)) (b := (n : ℝ) + 1) (t₀ := 0)
      (fun t _ => hK.lipschitzOnWith) (by constructor <;> linarith) (hcont n)
      (fun t ht => hder n t ht) (fun t _ => mem_univ _) ((hcont m).mono hsub)
      (fun t ht => hder m t (hsub' ht)) (fun t _ => mem_univ _) (by rw [hα0, hα0])
    exact this (abs_le.1 ht)
  obtain ⟨Γ, hΓ⟩ := glue α hcompat
  refine ⟨Γ, by rw [hΓ 0 0 (by simp), hα0], fun t => ?_⟩
  set n := ⌈|t|⌉₊ with hn
  have htn : |t| < (n : ℝ) + 1 := lt_of_le_of_lt (Nat.le_ceil _) (by linarith)
  have hmem : t ∈ Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1) := abs_lt.1 htn
  have heq : Γ =ᶠ[nhds t] α n := by
    filter_upwards [Ioo_mem_nhds hmem.1 hmem.2] with s hs
    exact hΓ n s (abs_le.2 ⟨hs.1.le, hs.2.le⟩)
  rw [hΓ n t htn.le]
  exact (hder n t hmem).congr_of_eventuallyEq heq

/-- Local uniqueness around `t₀` for a globally Lipschitz autonomous field. -/
lemma match_loc {v : ℝ × ℝ → ℝ × ℝ} {K : NNReal} (hv : LipschitzWith K v) {f g : ℝ → ℝ × ℝ}
    {t₀ η : ℝ} (hη : 0 < η) (hf : ∀ t ∈ Ioo (t₀ - η) (t₀ + η), HasDerivAt f (v (f t)) t)
    (hg : ∀ t ∈ Ioo (t₀ - η) (t₀ + η), HasDerivAt g (v (g t)) t) (h0 : f t₀ = g t₀) :
    ∀ t ∈ Icc (t₀ - η / 2) (t₀ + η / 2), f t = g t := by
  have hsub : Icc (t₀ - η / 2) (t₀ + η / 2) ⊆ Ioo (t₀ - η) (t₀ + η) :=
    Icc_subset_Ioo (by linarith) (by linarith)
  have hsub' : Ioo (t₀ - η / 2) (t₀ + η / 2) ⊆ Ioo (t₀ - η) (t₀ + η) :=
    Ioo_subset_Ioo (by linarith) (by linarith)
  exact ODE_solution_unique_of_mem_Icc (v := fun _ : ℝ => v) (s := fun _ => univ) (K := K)
    (fun t _ => hv.lipschitzOnWith) ⟨by linarith, by linarith⟩
    (fun t ht => (hf t (hsub ht)).continuousAt.continuousWithinAt)
    (fun t ht => hf t (hsub' ht)) (fun t _ => mem_univ _)
    (fun t ht => (hg t (hsub ht)).continuousAt.continuousWithinAt)
    (fun t ht => hg t (hsub' ht)) (fun t _ => mem_univ _) h0

/-- Bootstrap: a solution of a smooth autonomous ODE on an open set is smooth there. -/
lemma boot {f : ℝ × ℝ → ℝ × ℝ} (hf : ContDiff ℝ ∞ f) {γ : ℝ → ℝ × ℝ} {W : Set ℝ} (hW : IsOpen W)
    (hγ : ∀ t ∈ W, HasDerivAt γ (f (γ t)) t) : ContDiffOn ℝ ∞ γ W := by
  rw [contDiffOn_infty]
  intro n
  induction n with
  | zero =>
    exact contDiffOn_zero.2 fun t ht => (hγ t ht).continuousAt.continuousWithinAt
  | succ n ih =>
    rw [show ((n + 1 : ℕ) : ℕ∞ω) = (n : ℕ∞ω) + 1 by push_cast; rfl,
      contDiffOn_succ_iff_deriv_of_isOpen hW]
    refine ⟨fun t ht => (hγ t ht).differentiableAt.differentiableWithinAt, by simp, ?_⟩
    have : ContDiffOn ℝ n (f ∘ γ) W := (hf.of_le (by exact_mod_cast le_top)).comp_contDiffOn ih
    exact this.congr fun t ht => (hγ t ht).deriv

/-! ### Energy: the clamped system is Hamiltonian -/

/-- Kinetic part: `Q' = 2 clamp(v)`. -/
def Q (R v : ℝ) : ℝ := ∫ s in (0 : ℝ)..v, 2 * clp (-R) R s

/-- Extended potential: `Ft' = F'(clamp z)`. -/
def Ft (F : ℝ → ℝ) (L U z0 z : ℝ) : ℝ := F z0 + ∫ s in z0..z, deriv F (clp L U s)

lemma Q_hasDerivAt (R v : ℝ) : HasDerivAt (Q R) (2 * clp (-R) R v) v :=
  ((continuous_const.mul (clp_cont (-R) R)).integral_hasStrictDerivAt 0 v).hasDerivAt

lemma Q_cont (R : ℝ) : Continuous (Q R) :=
  continuous_iff_continuousAt.2 fun v => (Q_hasDerivAt R v).continuousAt

lemma Q_eq {R v : ℝ} (h : |v| ≤ R) : Q R v = v ^ 2 := by
  have hv := abs_le.1 h
  unfold Q
  rw [intervalIntegral.integral_congr (g := fun s => 2 * s) (fun s hs => ?_)]
  · rw [intervalIntegral.integral_const_mul, integral_id]; ring
  · rcases Set.mem_uIcc.1 hs with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · simp only; rw [clp_of_mem (by linarith) (by linarith)]
    · simp only; rw [clp_of_mem (by linarith) (by linarith)]

lemma Q_ge {R v : ℝ} (hR : 0 ≤ R) (h : R ≤ |v|) : R ^ 2 ≤ Q R v := by
  have hmono : MonotoneOn (Q R) (Ici 0) := by
    refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici 0) (Q_cont R).continuousOn
      (fun x _ => (Q_hasDerivAt R x).hasDerivWithinAt) (fun x hx => ?_)
    rw [interior_Ici] at hx
    have : 0 ≤ clp (-R) R x := (le_min hR (le_of_lt hx)).trans (le_max_right _ _)
    linarith
  have hanti : AntitoneOn (Q R) (Iic 0) := by
    refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Iic 0) (Q_cont R).continuousOn
      (fun x _ => (Q_hasDerivAt R x).hasDerivWithinAt) (fun x hx => ?_)
    rw [interior_Iic] at hx
    have : clp (-R) R x ≤ 0 := max_le (by linarith) ((min_le_right _ _).trans hx.le)
    linarith
  rcases le_total 0 v with h0 | h0
  · rw [abs_of_nonneg h0] at h
    have := hmono (show (0:ℝ) ≤ R from hR) (show (0:ℝ) ≤ v from h0) h
    rwa [Q_eq (by rw [abs_of_nonneg hR])] at this
  · rw [abs_of_nonpos h0] at h
    have := hanti (show v ≤ 0 from h0) (show -R ≤ 0 by linarith) (by linarith)
    rwa [Q_eq (by rw [abs_neg, abs_of_nonneg hR]), neg_sq] at this

lemma Ft_hasDerivAt {F : ℝ → ℝ} (hdc : Continuous (deriv F)) (L U z0 z : ℝ) :
    HasDerivAt (Ft F L U z0) (deriv F (clp L U z)) z :=
  (((hdc.comp (clp_cont L U)).integral_hasStrictDerivAt z0 z).hasDerivAt).const_add (F z0)

lemma Ft_cont {F : ℝ → ℝ} (hdc : Continuous (deriv F)) (L U z0 : ℝ) : Continuous (Ft F L U z0) :=
  continuous_iff_continuousAt.2 fun z => (Ft_hasDerivAt hdc L U z0 z).continuousAt

lemma Ft_eq {F : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) {L U z0 z : ℝ} (hz0 : z0 ∈ Icc L U)
    (hz : z ∈ Icc L U) : Ft F L U z0 z = F z := by
  have hdc : Continuous (deriv F) := (contDiff_infty_iff_deriv.1 hF).2.continuous
  have hFd : Differentiable ℝ F := (contDiff_infty_iff_deriv.1 hF).1
  unfold Ft
  rw [intervalIntegral.integral_congr (g := deriv F) (fun s hs => ?_),
    intervalIntegral.integral_deriv_eq_sub (fun x _ => hFd x) (hdc.intervalIntegrable _ _)]
  · ring
  · have := Set.uIcc_subset_Icc hz0 hz hs
    rw [clp_of_mem this.1 this.2]

lemma Ft_mono {F : ℝ → ℝ} (hdc : Continuous (deriv F)) {L U z0 : ℝ} (hLU : L ≤ U)
    (hFU : 0 ≤ deriv F U) : MonotoneOn (Ft F L U z0) (Ici U) := by
  refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici U) (Ft_cont hdc L U z0).continuousOn
    (fun x _ => (Ft_hasDerivAt hdc L U z0 x).hasDerivWithinAt) (fun x hx => ?_)
  rw [interior_Ici] at hx
  rwa [clp_hi hLU (le_of_lt hx)]

lemma Ft_anti {F : ℝ → ℝ} (hdc : Continuous (deriv F)) {L U z0 : ℝ} (hLU : L ≤ U)
    (hFL : deriv F L ≤ 0) : AntitoneOn (Ft F L U z0) (Iic L) := by
  refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Iic L) (Ft_cont hdc L U z0).continuousOn
    (fun x _ => (Ft_hasDerivAt hdc L U z0 x).hasDerivWithinAt) (fun x hx => ?_)
  rw [interior_Iic] at hx
  rwa [clp_lo hLU (le_of_lt hx)]

/-- Global clamped solution from the throat `(z0, 0)`: `Z ≥ z0`, the velocity clamp is inactive,
and the energy `V² + F(Z) = 1` holds while `Z ≤ U`. -/
lemma clamped {F : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) {L U z0 : ℝ} (hLz : L < z0) (hzU : z0 < U)
    (hF1 : F z0 = 1) (hdec : ∀ z ∈ Icc L z0, deriv F z < 0) (hFU : 0 ≤ deriv F U) :
    ∃ R : ℝ, 1 ≤ R ∧ ∃ γ : ℝ → ℝ × ℝ, γ 0 = (z0, 0) ∧
      (∀ t, HasDerivAt γ (fC F L U R (γ t)) t) ∧
      (∀ t, z0 ≤ (γ t).1 ∧ |(γ t).2| < R) ∧
      (∀ t, (γ t).1 ≤ U → (γ t).2 ^ 2 + F (γ t).1 = 1) := by
  have hLU : L ≤ U := by linarith
  have hdc : Continuous (deriv F) := (contDiff_infty_iff_deriv.1 hF).2.continuous
  have hFd : Differentiable ℝ F := (contDiff_infty_iff_deriv.1 hF).1
  have hz0 : z0 ∈ Icc L U := ⟨hLz.le, hzU.le⟩
  obtain ⟨zm, hzm, hmin⟩ :=
    isCompact_Icc.exists_isMinOn (nonempty_Icc.2 hLU) hF.continuous.continuousOn
  set R : ℝ := |F zm| + 2 with hRdef
  have hR1 : 1 ≤ R := by have := abs_nonneg (F zm); linarith
  obtain ⟨K, C, hK, hC⟩ := fC_lip_bdd hF hLU (R := R) (by linarith)
  obtain ⟨γ, h0, hd⟩ := global_sol hK hC (z0, 0)
  refine ⟨R, hR1, γ, h0, hd, ?_⟩
  -- conservation of `Q(V) + Ft(Z)`
  have hH : ∀ t, Q R (γ t).2 + Ft F L U z0 (γ t).1 = 1 := by
    have hder : ∀ t, HasDerivAt (fun t => Q R (γ t).2 + Ft F L U z0 (γ t).1) 0 t := by
      intro t
      have h1 := (Q_hasDerivAt R (γ t).2).comp t (hd t).snd
      have h2 := (Ft_hasDerivAt hdc L U z0 (γ t).1).comp t (hd t).fst
      exact (h1.add h2).congr_deriv (by simp only [fC, fT]; ring)
    have hc := is_const_of_deriv_eq_zero (fun t => (hder t).differentiableAt)
      (fun t => (hder t).deriv)
    intro t
    rw [hc t 0, h0]
    simp [Q, Ft, hF1]
  -- lower bound and throat barrier for `Ft`
  have hFL : deriv F L < 0 := hdec L ⟨le_rfl, hLz.le⟩
  have hFt_lb : ∀ z, F zm ≤ Ft F L U z0 z := by
    intro z
    rcases lt_or_ge z L with h | h
    · have a := Ft_anti hdc (z0 := z0) hLU hFL.le (show z ≤ L from h.le) (show L ≤ L from le_rfl)
        h.le
      rw [Ft_eq hF hz0 ⟨le_rfl, hLU⟩] at a
      exact (hmin ⟨le_rfl, hLU⟩).trans a
    rcases le_or_gt z U with h' | h'
    · rw [Ft_eq hF hz0 ⟨h, h'⟩]; exact hmin ⟨h, h'⟩
    · have a := Ft_mono hdc (z0 := z0) hLU hFU (show U ≤ U from le_rfl) (show U ≤ z from h'.le)
        h'.le
      rw [Ft_eq hF hz0 ⟨hLU, le_rfl⟩] at a
      exact (hmin ⟨hLU, le_rfl⟩).trans a
  have hanti : StrictAntiOn F (Icc L z0) :=
    strictAntiOn_of_hasDerivWithinAt_neg (convex_Icc L z0) hF.continuous.continuousOn
      (fun x _ => (hFd x).hasDerivAt.hasDerivWithinAt)
      (fun x hx => hdec x (interior_subset hx))
  have hFt_gt : ∀ z, z < z0 → 1 < Ft F L U z0 z := by
    intro z hz
    rcases lt_or_ge z L with h | h
    · have a := Ft_anti hdc (z0 := z0) hLU hFL.le (show z ≤ L from h.le) (show L ≤ L from le_rfl)
        h.le
      rw [Ft_eq hF hz0 ⟨le_rfl, hLU⟩] at a
      have b := hanti ⟨le_rfl, hLz.le⟩ ⟨hLz.le, le_rfl⟩ hLz
      linarith
    · rw [Ft_eq hF hz0 ⟨h, by linarith⟩]
      have b := hanti ⟨h, hz.le⟩ ⟨hLz.le, le_rfl⟩ hz
      linarith
  have hv : ∀ t, |(γ t).2| < R := by
    intro t
    by_contra hc
    push_neg at hc
    have a := Q_ge (by linarith) hc
    have b := hH t
    have c := hFt_lb (γ t).1
    have d := neg_abs_le (F zm)
    nlinarith [abs_nonneg (F zm)]
  have hz : ∀ t, z0 ≤ (γ t).1 := by
    intro t
    by_contra hc
    push_neg at hc
    have a := hFt_gt _ hc
    have b := hH t
    rw [Q_eq (hv t).le] at b
    nlinarith [sq_nonneg (γ t).2]
  refine ⟨fun t => ⟨hz t, hv t⟩, fun t ht => ?_⟩
  have b := hH t
  rwa [Q_eq (hv t).le, Ft_eq hF hz0 ⟨hLz.le.trans (hz t), ht⟩] at b
/-! ### Reaching a level from the throat -/

lemma clp_pos {L U z0 z : ℝ} (hz0 : 0 < z0) (hzU : z0 ≤ U) (hz : z0 ≤ z) : 0 < clp L U z :=
  lt_of_lt_of_le (lt_min (hz0.trans_le hzU) (hz0.trans_le hz)) (le_max_right _ _)

/-- Starting at the throat `(z0, 0)` with `V' > 0` there, a clamped solution reaches the level
`Zl` at a first time `T > 0`, with `V T > 0`. -/
lemma reach {F G Z V : ℝ → ℝ} {L U z0 Zl : ℝ} (hz0 : 0 < z0) (hLz : L ≤ z0) (hZl : z0 < Zl)
    (hZlU : Zl ≤ U) (hFc : Continuous F) (hGc : Continuous G) (hG0 : 0 < G z0)
    (hlt : ∀ z, z0 < z → z ≤ Zl → F z < 1)
    (hZ : ∀ t, HasDerivAt Z (V t * clp L U (Z t)) t)
    (hV : ∀ t, HasDerivAt V (G (clp L U (Z t)) * clp L U (Z t)) t)
    (hE : ∀ t, Z t ≤ U → V t ^ 2 + F (Z t) = 1) (hlow : ∀ t, z0 ≤ Z t) (h0 : Z 0 = z0)
    (hv0 : V 0 = 0) :
    ∃ T, 0 < T ∧ Z T = Zl ∧ (∀ t ∈ Icc 0 T, Z t ≤ Zl) ∧ 0 < V T := by
  have hzU : z0 ≤ U := hZl.le.trans hZlU
  have cpos : ∀ t, 0 < clp L U (Z t) := fun t => clp_pos hz0 hzU (hlow t)
  have cZ : ∀ t, Z t ≤ U → clp L U (Z t) = Z t := fun t h => clp_of_mem (hLz.trans (hlow t)) h
  have hZc : Continuous Z := continuous_iff_continuousAt.2 fun t => (hZ t).continuousAt
  have hVc : Continuous V := continuous_iff_continuousAt.2 fun t => (hV t).continuousAt
  have hacc : Continuous fun t => G (clp L U (Z t)) * clp L U (Z t) :=
    (hGc.comp ((clp_cont L U).comp hZc)).mul ((clp_cont L U).comp hZc)
  have hpos0 : 0 < G (clp L U (Z 0)) * clp L U (Z 0) := by
    rw [h0, clp_of_mem hLz hzU]; exact mul_pos hG0 hz0
  obtain ⟨δ, hδ, hδb⟩ :=
    Metric.eventually_nhds_iff.1 (hacc.continuousAt.eventually (lt_mem_nhds hpos0))
  set t₀ := δ / 2 with ht₀
  have ht₀pos : 0 < t₀ := by positivity
  have hVsm : StrictMonoOn V (Icc 0 t₀) := by
    refine strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc 0 t₀) hVc.continuousOn
      (fun x _ => (hV x).hasDerivWithinAt) (fun x hx => ?_)
    rw [interior_Icc] at hx
    apply hδb
    rw [Real.dist_eq, sub_zero, abs_of_pos hx.1]; linarith [hx.2]
  have hVpos : ∀ t ∈ Ioc 0 t₀, 0 < V t := fun t ht => by
    have := hVsm ⟨le_rfl, ht₀pos.le⟩ ⟨ht.1.le, ht.2⟩ ht.1
    rwa [hv0] at this
  have hZsm : StrictMonoOn Z (Icc 0 t₀) := by
    refine strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc 0 t₀) hZc.continuousOn
      (fun x _ => (hZ x).hasDerivWithinAt) (fun x hx => ?_)
    rw [interior_Icc] at hx
    exact mul_pos (hVpos x ⟨hx.1, hx.2.le⟩) (cpos x)
  have hZt₀ : z0 < Z t₀ := by
    have := hZsm ⟨le_rfl, ht₀pos.le⟩ ⟨ht₀pos.le, le_rfl⟩ ht₀pos
    rwa [h0] at this
  have zmono : ∀ a b, a ≤ b → (∀ s ∈ Ioo a b, 0 ≤ V s) → Z a ≤ Z b := by
    intro a b hab hV0
    have hm : MonotoneOn Z (Icc a b) := by
      refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc a b) hZc.continuousOn
        (fun x _ => (hZ x).hasDerivWithinAt) (fun x hx => ?_)
      rw [interior_Icc] at hx
      exact mul_nonneg (hV0 x hx) (cpos x).le
    exact hm ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hab
  have P : ∀ t, t₀ ≤ t → (∀ s ∈ Icc t₀ t, Z s ≤ Zl) → 0 < V t := by
    intro t ht hb
    by_contra hneg
    push_neg at hneg
    set S : Set ℝ := Icc t₀ t ∩ {s | V s ≤ 0} with hS
    have hSne : S.Nonempty := ⟨t, ⟨ht, le_rfl⟩, hneg⟩
    have hSb : BddBelow S := ⟨t₀, fun s hs => hs.1.1⟩
    have hScl : IsClosed S := isClosed_Icc.inter (isClosed_le hVc continuous_const)
    have hmem : sInf S ∈ S := hScl.csInf_mem hSne hSb
    set s := sInf S with hsdef
    have hbelow : ∀ u ∈ Ico t₀ s, 0 < V u := by
      intro u hu
      by_contra hc; push_neg at hc
      have : s ≤ u := csInf_le hSb ⟨⟨hu.1, hu.2.le.trans hmem.1.2⟩, hc⟩
      linarith [hu.2]
    have hts : t₀ < s := by
      rcases eq_or_lt_of_le hmem.1.1 with h | h
      · have : V t₀ ≤ 0 := by rw [h]; exact hmem.2
        linarith [hVpos t₀ ⟨ht₀pos, le_rfl⟩]
      · exact h
    have hZs : z0 < Z s :=
      lt_of_lt_of_le hZt₀ (zmono t₀ s hts.le fun u hu => (hbelow u ⟨hu.1.le, hu.2⟩).le)
    have hVs : 0 ≤ V s := by
      have hlim : Tendsto V (𝓝[<] s) (𝓝 (V s)) := hVc.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
      refine ge_of_tendsto hlim ?_
      filter_upwards [Ioo_mem_nhdsLT hts] with u hu
      exact (hbelow u ⟨hu.1.le, hu.2⟩).le
    have hV0 : V s = 0 := le_antisymm hmem.2 hVs
    have hZsl : Z s ≤ Zl := hb s hmem.1
    have e := hE s (hZsl.trans hZlU)
    rw [hV0] at e
    have := hlt (Z s) hZs hZsl
    nlinarith
  have hreach : ∃ t, 0 ≤ t ∧ Zl ≤ Z t := by
    by_contra hno
    push_neg at hno
    have hVp : ∀ t, t₀ ≤ t → 0 < V t := fun t ht =>
      P t ht fun s hs => (hno s (ht₀pos.le.trans hs.1)).le
    obtain ⟨zM, hzM, hmax⟩ := isCompact_Icc.exists_isMaxOn
      (nonempty_Icc.2 (hno t₀ ht₀pos.le).le) hFc.continuousOn
    have hFM : F zM < 1 := hlt zM (hZt₀.trans_le hzM.1) hzM.2
    set m := min (1 - F zM) 1 with hm
    have hm0 : 0 < m := lt_min (by linarith) one_pos
    have hVm : ∀ t, t₀ ≤ t → m ≤ V t := by
      intro t ht
      have hZt : Z t₀ ≤ Z t := zmono t₀ t ht fun u hu => (hVp u hu.1.le).le
      have hZlt := hno t (ht₀pos.le.trans ht)
      have e := hE t (hZlt.le.trans hZlU)
      have f := isMaxOn_iff.1 hmax (Z t) ⟨hZt, hZlt.le⟩
      have v := hVp t ht
      rcases le_total (V t) 1 with h1 | h1
      · have : V t ^ 2 ≤ V t := by nlinarith
        have : 1 - F zM ≤ V t := by linarith
        exact (min_le_left _ _).trans this
      · exact (min_le_right _ _).trans h1
    set k := m * z0 with hkdef
    have hk : 0 < k := mul_pos hm0 hz0
    have hlin : MonotoneOn (fun t => Z t - k * t) (Ici t₀) := by
      refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici t₀)
        (hZc.sub (continuous_const.mul continuous_id)).continuousOn
        (fun x _ => ((hZ x).sub ((hasDerivAt_id x).const_mul k)).hasDerivWithinAt)
        (fun x hx => ?_)
      rw [interior_Ici] at hx
      have h1 := hVm x hx.le
      have h3 : z0 ≤ clp L U (Z x) := by
        rw [cZ x ((hno x (by linarith [hx.out])).le.trans hZlU)]; exact hlow x
      have h4 := hVp x hx.le
      simp only [mul_one]
      nlinarith
    set t1 := t₀ + (Zl - z0) / k + 1 with ht1def
    have hq : 0 ≤ (Zl - z0) / k := div_nonneg (by linarith) hk.le
    have ht1 : t₀ ≤ t1 := by linarith
    have hmono := hlin (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 ht1) ht1
    simp only at hmono
    have hkt : k * t1 = k * t₀ + (Zl - z0) + k := by
      rw [ht1def]; field_simp
    have := hno t1 (by linarith)
    nlinarith
  obtain ⟨t1, ht1, hZt1⟩ := hreach
  set S2 : Set ℝ := Ici 0 ∩ {t | Zl ≤ Z t} with hS2
  have hS2ne : S2.Nonempty := ⟨t1, ht1, hZt1⟩
  have hS2b : BddBelow S2 := ⟨0, fun s hs => hs.1⟩
  have hS2cl : IsClosed S2 := isClosed_Ici.inter (isClosed_le continuous_const hZc)
  have hT := hS2cl.csInf_mem hS2ne hS2b
  set T := sInf S2 with hTdef
  have hbelow : ∀ u ∈ Ico 0 T, Z u < Zl := by
    intro u hu; by_contra hc; push_neg at hc
    have := csInf_le hS2b ⟨hu.1, hc⟩; linarith [hu.2]
  have hTpos : 0 < T := by
    rcases eq_or_lt_of_le (show (0:ℝ) ≤ T from hT.1) with h | h
    · have : Zl ≤ Z 0 := by rw [h]; exact hT.2
      rw [h0] at this; linarith
    · exact h
  have hZT : Z T ≤ Zl := by
    have hlim : Tendsto Z (𝓝[<] T) (𝓝 (Z T)) := hZc.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    refine le_of_tendsto hlim ?_
    filter_upwards [Ioo_mem_nhdsLT hTpos] with u hu
    exact (hbelow u ⟨hu.1.le, hu.2⟩).le
  have hle : ∀ t ∈ Icc 0 T, Z t ≤ Zl := fun t ht => by
    rcases eq_or_lt_of_le ht.2 with h | h
    · rw [h]; exact hZT
    · exact (hbelow t ⟨ht.1, h⟩).le
  refine ⟨T, hTpos, le_antisymm hZT hT.2, hle, ?_⟩
  rcases le_total T t₀ with h | h
  · exact hVpos T ⟨hTpos, h⟩
  · exact P T h fun s hs => hle s ⟨ht₀pos.le.trans hs.1, hs.2⟩
/-! ### The explicit pieces -/

/-- Exact de Sitter cap: `Z = 2A e^ζ/(1 + e^{2ζ})`, `V = (1 - e^{2ζ})/(1 + e^{2ζ})`. -/
def gd (A ζ : ℝ) : ℝ × ℝ :=
  (2 * A * Real.exp ζ / (1 + Real.exp (2 * ζ)), (1 - Real.exp (2 * ζ)) / (1 + Real.exp (2 * ζ)))

/-- Exact flat end: `Z = c e^{τ - T}`, `V = 1`. -/
def gx (c T τ : ℝ) : ℝ × ℝ := (c * Real.exp (τ - T), 1)

lemma exp_two_mul' (ζ : ℝ) : Real.exp (2 * ζ) = Real.exp ζ ^ 2 := by
  rw [two_mul, Real.exp_add]; ring

lemma gd_deriv {ε A : ℝ} (hA : A ≠ 0) (hAε : ε * A ^ 2 = 1) (ζ : ℝ) :
    HasDerivAt (gd A) (fT (fun z => ε * z ^ 2) (gd A ζ)) ζ := by
  have hden : (1 + Real.exp (2 * ζ)) ≠ 0 := by positivity
  have h1 : HasDerivAt (fun ζ => Real.exp (2 * ζ)) (Real.exp (2 * ζ) * 2) ζ :=
    ((hasDerivAt_exp (2 * ζ)).comp ζ ((hasDerivAt_id ζ).const_mul 2)).congr_deriv (by simp)
  have hz := ((hasDerivAt_exp ζ).const_mul (2 * A)).div (h1.const_add 1) hden
  have hv := (h1.const_sub 1).div (h1.const_add 1) hden
  have hd : ∀ z : ℝ, deriv (fun z => ε * z ^ 2) z = 2 * ε * z := fun z => by
    have := (hasDerivAt_pow 2 z).const_mul ε
    rw [this.deriv]; push_cast; ring
  refine (hz.prodMk hv).congr_deriv ?_
  have hε : ε = 1 / A ^ 2 := by field_simp; linarith
  simp only [fT, gd, hd]
  simp only [exp_two_mul', hε]
  refine Prod.ext ?_ ?_
  · simp only; field_simp; ring
  · simp only; field_simp; ring

lemma gd_energy {ε A : ℝ} (hA : A ≠ 0) (hAε : ε * A ^ 2 = 1) (ζ : ℝ) :
    (gd A ζ).2 ^ 2 + ε * (gd A ζ).1 ^ 2 = 1 := by
  have hε : ε = 1 / A ^ 2 := by field_simp; linarith
  have hden : (1 + Real.exp ζ ^ 2) ≠ 0 := by positivity
  simp only [gd, exp_two_mul', hε]
  field_simp
  ring

lemma gd_pos {A : ℝ} (hA : 0 < A) (ζ : ℝ) : 0 < (gd A ζ).1 := by
  simp only [gd]; positivity

lemma gd_le {A : ℝ} (hA : 0 ≤ A) (ζ : ℝ) : (gd A ζ).1 ≤ A := by
  simp only [gd]
  rw [div_le_iff₀ (by positivity), exp_two_mul']
  nlinarith [mul_nonneg hA (sq_nonneg (Real.exp ζ - 1))]

lemma gd_abs (A ζ : ℝ) : |(gd A ζ).2| ≤ 1 := by
  simp only [gd]
  have := Real.exp_pos (2 * ζ)
  rw [abs_le]
  constructor
  · rw [le_div_iff₀ (by positivity)]; linarith
  · rw [div_le_iff₀ (by positivity)]; linarith

lemma gd_cont (A : ℝ) : Continuous (gd A) := by
  unfold gd
  refine Continuous.prodMk ?_ ?_
  · exact (continuous_const.mul Real.continuous_exp).div
      (continuous_const.add (Real.continuous_exp.comp (continuous_const.mul continuous_id)))
      fun ζ => by positivity
  · exact (continuous_const.sub (Real.continuous_exp.comp (continuous_const.mul continuous_id))).div
      (continuous_const.add (Real.continuous_exp.comp (continuous_const.mul continuous_id)))
      fun ζ => by positivity

lemma gx_deriv (c T τ : ℝ) : HasDerivAt (gx c T) ((gx c T τ).1, 0) τ := by
  have h := (((hasDerivAt_exp (τ - T)).comp τ ((hasDerivAt_id τ).sub_const T)).const_mul c)
  refine (h.prodMk (hasDerivAt_const τ (1 : ℝ))).congr_deriv ?_
  simp [gx]

lemma neg_sq_eq {a b : ℝ} (ha : a < 0) (hb : b < 0) (h : a ^ 2 = b ^ 2) : a = b := by
  have : (a - b) * (a + b) = 0 := by linear_combination h
  rcases mul_eq_zero.1 this with h1 | h1
  · linarith
  · linarith

/-! ### Assembly helpers -/

lemma hd_of_eq {Γ c : ℝ → ℝ × ℝ} {f : ℝ × ℝ → ℝ × ℝ} {W : Set ℝ} {y : ℝ} (hW : IsOpen W)
    (hy : y ∈ W) (heq : ∀ x ∈ W, Γ x = c x) (hc : HasDerivAt c (f (c y)) y) :
    HasDerivAt Γ (f (Γ y)) y := by
  rw [heq y hy]
  exact hc.congr_of_eventuallyEq (eventually_of_mem (hW.mem_nhds hy) heq)

lemma comp_derivs {F : ℝ → ℝ} {L U R : ℝ} {γ : ℝ → ℝ × ℝ}
    (hd : ∀ t, HasDerivAt γ (fC F L U R (γ t)) t) (hb : ∀ t, |(γ t).2| < R) :
    (∀ t, HasDerivAt (fun t => (γ t).1) ((γ t).2 * clp L U (γ t).1) t) ∧
    (∀ t, HasDerivAt (fun t => (γ t).2)
      ((fun z => -deriv F z / 2) (clp L U (γ t).1) * clp L U (γ t).1) t) := by
  constructor
  · intro t
    have := abs_lt.1 (hb t)
    have h : HasDerivAt (fun t => (γ t).1) (fC F L U R (γ t)).1 t := (hd t).fst
    refine h.congr_deriv ?_
    simp only [fC, fT, clp_of_mem this.1.le this.2.le]
  · intro t
    have h : HasDerivAt (fun t => (γ t).2) (fC F L U R (γ t)).2 t := (hd t).snd
    refine h.congr_deriv ?_
    simp only [fC, fT]; ring

lemma refl_derivs {G : ℝ → ℝ} {L U : ℝ} {Z V : ℝ → ℝ}
    (hZ : ∀ t, HasDerivAt Z (V t * clp L U (Z t)) t)
    (hV : ∀ t, HasDerivAt V (G (clp L U (Z t)) * clp L U (Z t)) t) :
    (∀ t, HasDerivAt (fun t => Z (-t)) (-V (-t) * clp L U (Z (-t))) t) ∧
    (∀ t, HasDerivAt (fun t => -V (-t)) (G (clp L U (Z (-t))) * clp L U (Z (-t))) t) := by
  constructor
  · intro t
    exact ((hZ (-t)).comp t (hasDerivAt_neg t)).congr_deriv (by ring)
  · intro t
    exact (((hV (-t)).comp t (hasDerivAt_neg t)).neg).congr_deriv (by ring)

lemma fC_inact {F : ℝ → ℝ} {L U R : ℝ} {p : ℝ × ℝ} (h1 : L ≤ p.1) (h2 : p.1 ≤ U) (h3 : |p.2| < R) :
    fC F L U R p = fT F p := fC_eq h1 h2 h3.le
/-! ### Algebra used in the assembly -/

lemma alg_ZA {ε Z1 : ℝ} (hε : 0 < ε) (hZ1 : 0 < Z1) (h : ε * Z1 ^ 2 < 1) :
    Z1 < 1 / Real.sqrt ε := by
  have hs : 0 < Real.sqrt ε := Real.sqrt_pos.2 hε
  have h1 : (Z1 * Real.sqrt ε) ^ 2 < 1 ^ 2 := by
    rw [mul_pow, Real.sq_sqrt hε.le]; linarith
  have h2 := lt_of_pow_lt_pow_left₀ 2 zero_le_one h1
  rw [lt_div_iff₀ hs]; exact h2

lemma alg_Zs {A Z1 : ℝ} (hZ1 : 0 < Z1) (hZA : Z1 < A) :
    Z1 < 2 * A ^ 2 * Z1 / (Z1 ^ 2 + A ^ 2) ∧ 2 * A ^ 2 * Z1 / (Z1 ^ 2 + A ^ 2) < A := by
  have hD : 0 < Z1 ^ 2 + A ^ 2 := by positivity
  have hA : 0 < A := by linarith
  constructor
  · rw [lt_div_iff₀ hD]; nlinarith [mul_pos hZ1 (sub_pos.2 hZA), mul_pos hZ1 hA]
  · rw [div_lt_iff₀ hD]; nlinarith [mul_pos hA (pow_pos (sub_pos.2 hZA) 2)]

lemma alg_lt {ε A z : ℝ} (hA : ε * A ^ 2 = 1) (hε : 0 < ε) (hz : 0 < z) (hzA : z < A) :
    ε * z ^ 2 < 1 := by
  have : z ^ 2 < A ^ 2 := by nlinarith
  nlinarith

lemma alg_join {ε A Z1 : ℝ} (hZ1 : 0 < Z1) (hZA : Z1 < A) (hAε : ε * A ^ 2 = 1) :
    (Z1 ^ 2 - A ^ 2) / (Z1 ^ 2 + A ^ 2) < 0 ∧
    ((Z1 ^ 2 - A ^ 2) / (Z1 ^ 2 + A ^ 2)) ^ 2
      = 1 - ε * (2 * A ^ 2 * Z1 / (Z1 ^ 2 + A ^ 2)) ^ 2 := by
  have hA : 0 < A := by linarith
  have hD : 0 < Z1 ^ 2 + A ^ 2 := by positivity
  constructor
  · exact div_neg_of_neg_of_pos (by nlinarith) hD
  · have hε : ε = 1 / A ^ 2 := by field_simp; linarith
    rw [hε]; field_simp; ring

lemma alg_v1 {v : ℝ} (hv : 0 < v) (h : v ^ 2 + 0 = 1) : v = 1 := by nlinarith

lemma exp_ge {c T τ : ℝ} (hc : 0 ≤ c) (h : T ≤ τ) : c ≤ c * Real.exp (τ - T) :=
  le_mul_of_one_le_right hc (Real.one_le_exp (by linarith))

/-! ### The bag profile -/

/-- **Bag profile (component C1).** In the variable `ζ = ∫dx/b` the profile `Z(ζ) = b` and
`V = b_x` solve `Z' = V Z`, `V' = -F'(Z) Z / 2` with energy `V² + F(Z) = 1`: exact de Sitter cap
`Z = 2R e^ζ/(1 + e^{2ζ})`, `R = ε^{-1/2}`, for `ζ ≤ ζ1` (past the maximum at `ζ = 0`); the potential
`Fe` from `ζ1` down to the throat `Z(ζt) = z0`; the potential `F0` from the throat on, with
`V = 1` (flat end) for `ζ ≥ ζ2`. `Z, V` are `C^∞` and `Z > 0`. Addendum: `Z ζ1 > Z1`, and on the
cap the `Fe`-equations hold wherever `Z ≥ Z1` (there `Fe = εz²`). -/
theorem bag_profile {ε z0 Z1 d : ℝ} {Fe F0 : ℝ → ℝ}
    (hε : 0 < ε) (hz0 : 0 < z0) (hd : 0 < d) (hZ : z0 + d ≤ Z1) (hZε : ε * Z1 ^ 2 < 1)
    (hFe : ContDiff ℝ ∞ Fe) (hF0 : ContDiff ℝ ∞ F0)
    (hFe1 : Fe z0 = 1) (hD : deriv Fe z0 < 0)
    (hagree : ∀ z, z < z0 + d → Fe z = F0 z)
    (hFe_lt : ∀ z, z0 < z → z < Z1 → Fe z < 1)
    (hF0_lt : ∀ z, z0 < z → F0 z < 1)
    (hds : ∀ z, Z1 ≤ z → Fe z = ε * z ^ 2)
    (hflat : ∀ z, Z1 ≤ z → F0 z = 0) :
    ∃ (Z V : ℝ → ℝ) (ζ1 ζt ζ2 : ℝ), 0 < ζ1 ∧ ζ1 < ζt ∧ ζt < ζ2 ∧
      ContDiff ℝ ∞ Z ∧ ContDiff ℝ ∞ V ∧
      (∀ ζ, 0 < Z ζ) ∧
      (∀ ζ, ζ ≤ ζ1 → Z ζ = 2 * (1 / Real.sqrt ε) * Real.exp ζ / (1 + Real.exp (2 * ζ))) ∧
      (∀ ζ, ζ1 ≤ ζ → z0 ≤ Z ζ) ∧
      Z ζt = z0 ∧
      (∀ ζ, HasDerivAt Z (V ζ * Z ζ) ζ) ∧
      (∀ ζ, ζ1 ≤ ζ → ζ ≤ ζt →
        V ζ ^ 2 + Fe (Z ζ) = 1 ∧ HasDerivAt V (-deriv Fe (Z ζ) * Z ζ / 2) ζ) ∧
      (∀ ζ, ζt ≤ ζ →
        V ζ ^ 2 + F0 (Z ζ) = 1 ∧ HasDerivAt V (-deriv F0 (Z ζ) * Z ζ / 2) ζ) ∧
      (∀ ζ, ζ2 ≤ ζ → V ζ = 1) ∧
      Z1 < Z ζ1 ∧
      (∀ ζ, ζ ≤ ζ1 → Z1 ≤ Z ζ →
        V ζ ^ 2 + Fe (Z ζ) = 1 ∧ HasDerivAt V (-deriv Fe (Z ζ) * Z ζ / 2) ζ) := by
  -- potentials
  have hFed : ContDiff ℝ ∞ (deriv Fe) := (contDiff_infty_iff_deriv.1 hFe).2
  have hF0d : ContDiff ℝ ∞ (deriv F0) := (contDiff_infty_iff_deriv.1 hF0).2
  have hZ1pos : 0 < Z1 := by linarith
  have hdsd : ∀ z, Z1 < z → deriv Fe z = 2 * ε * z := by
    intro z hz
    have e : Fe =ᶠ[𝓝 z] fun y => ε * y ^ 2 :=
      eventually_of_mem (Ioi_mem_nhds hz) fun y hy => hds y (le_of_lt hy)
    rw [e.deriv_eq]
    have := (hasDerivAt_pow 2 z).const_mul ε
    rw [this.deriv]; push_cast; ring
  have hflatd : ∀ z, Z1 < z → deriv F0 z = 0 := by
    intro z hz
    have e : F0 =ᶠ[𝓝 z] fun _ => (0 : ℝ) :=
      eventually_of_mem (Ioi_mem_nhds hz) fun y hy => hflat y (le_of_lt hy)
    rw [e.deriv_eq, deriv_const]
  have hagd : ∀ z, z < z0 + d → deriv Fe z = deriv F0 z := by
    intro z hz
    have e : Fe =ᶠ[𝓝 z] F0 := eventually_of_mem (Iio_mem_nhds hz) fun y hy => hagree y hy
    exact e.deriv_eq
  have hF01 : F0 z0 = 1 := by rw [← hagree z0 (by linarith)]; exact hFe1
  -- lower clamp
  obtain ⟨δ, hδ, hδb⟩ := Metric.eventually_nhds_iff.1
    (hFed.continuous.continuousAt.eventually (gt_mem_nhds hD))
  set L := z0 - δ / 2 with hLdef
  have hLz : L < z0 := by linarith
  have hdecE : ∀ z ∈ Icc L z0, deriv Fe z < 0 := fun z hz => by
    apply hδb
    rw [Real.dist_eq, abs_of_nonpos (by linarith [hz.2])]
    linarith [hz.1]
  have hdec0 : ∀ z ∈ Icc L z0, deriv F0 z < 0 := fun z hz => by
    rw [← hagd z (by linarith [hz.2])]; exact hdecE z hz
  -- de Sitter radius
  have hs : 0 < Real.sqrt ε := Real.sqrt_pos.2 hε
  set A := 1 / Real.sqrt ε with hAdef
  have hA0 : 0 < A := by positivity
  have hAε : ε * A ^ 2 = 1 := by
    rw [hAdef, div_pow, Real.sq_sqrt hε.le]; field_simp
  have hZA : Z1 < A := alg_ZA hε hZ1pos hZε
  -- clamped solutions from the throat
  have hzA : z0 < A := by linarith
  have hFeA : 0 ≤ deriv Fe A := by rw [hdsd A hZA]; positivity
  have hF0U : 0 ≤ deriv F0 (Z1 + 2) := by rw [hflatd _ (by linarith)]
  obtain ⟨Re, hRe1, γe, he0, hed, heb, heE⟩ := clamped hFe hLz hzA hFe1 hdecE hFeA
  obtain ⟨R0, hR01, γ0, h00, h0d, h0b, h0E⟩ :=
    clamped hF0 hLz (show z0 < Z1 + 2 by linarith) hF01 hdec0 hF0U
  obtain ⟨Ke, -, hKe, -⟩ := fC_lip_bdd hFe (L := L) (U := A) (by linarith) (R := Re) (by linarith)
  obtain ⟨K0, -, hK0, -⟩ :=
    fC_lip_bdd hF0 (L := L) (U := Z1 + 2) (by linarith) (R := R0) (by linarith)
  have hγe : Continuous γe := continuous_iff_continuousAt.2 fun t => (hed t).continuousAt
  have hγ0 : Continuous γ0 := continuous_iff_continuousAt.2 fun t => (h0d t).continuousAt
  -- junction level
  set Zs := 2 * A ^ 2 * Z1 / (Z1 ^ 2 + A ^ 2) with hZsdef
  have hZs1 : Z1 < Zs := (alg_Zs hZ1pos hZA).1
  have hZsA : Zs < A := (alg_Zs hZ1pos hZA).2
  -- reaching: de Sitter side (reflected time), flat side (forward)
  obtain ⟨hZe, hVe⟩ := comp_derivs hed (fun t => (heb t).2)
  obtain ⟨hZr, hVr⟩ := refl_derivs (G := fun z => -deriv Fe z / 2) hZe hVe
  obtain ⟨Te, hTe, hZTe, hleTe, hVTe⟩ := reach (F := Fe) (L := L) (U := A) (Zl := Zs)
    (Z := fun t => (γe (-t)).1) (V := fun t => -(γe (-t)).2)
    hz0 hLz.le (by linarith) hZsA.le hFe.continuous (hFed.continuous.neg.div_const 2)
    (by show 0 < -deriv Fe z0 / 2; linarith)
    (fun z hz hz' => by
      rcases lt_or_ge z Z1 with h | h
      · exact hFe_lt z hz h
      · rw [hds z h]
        exact alg_lt hAε hε (by linarith) (by linarith))
    hZr hVr (fun t ht => by simp only [neg_sq]; exact heE (-t) ht)
    (fun t => (heb (-t)).1) (by simp [he0]) (by simp [he0])
  obtain ⟨hZ0, hV0⟩ := comp_derivs h0d (fun t => (h0b t).2)
  obtain ⟨T0, hT0, hZT0, hleT0, hVT0⟩ := reach (F := F0) (L := L) (U := Z1 + 2) (Zl := Z1 + 1)
    (Z := fun t => (γ0 t).1) (V := fun t => (γ0 t).2)
    hz0 hLz.le (by linarith) (by linarith) hF0.continuous (hF0d.continuous.neg.div_const 2)
    (by show 0 < -deriv F0 z0 / 2; linarith [hdec0 z0 ⟨hLz.le, le_rfl⟩])
    (fun z hz _ => hF0_lt z hz) hZ0 hV0 (fun t ht => h0E t ht) (fun t => (h0b t).1)
    (by simp [h00]) (by simp [h00])
  beta_reduce at hZTe hleTe hVTe hZT0 hleT0 hVT0
  -- de Sitter junction at ζ1
  set ζ1 := Real.log (A / Z1) with hζ1
  have hAZ : 1 < A / Z1 := by rw [lt_div_iff₀ hZ1pos]; linarith
  have hζ1pos : 0 < ζ1 := Real.log_pos hAZ
  have hexp1 : Real.exp ζ1 = A / Z1 := Real.exp_log (by positivity)
  have hgd1 : gd A ζ1 = (Zs, (Z1 ^ 2 - A ^ 2) / (Z1 ^ 2 + A ^ 2)) := by
    have e2 : Real.exp (2 * ζ1) = (A / Z1) ^ 2 := by rw [exp_two_mul', hexp1]
    simp only [gd, hexp1, e2, hZsdef]
    refine Prod.ext ?_ ?_
    · simp only; field_simp
    · simp only; field_simp
  set ζt := ζ1 + Te with hζt
  set ζ2 := ζt + T0 with hζ2
  have hεA : ε = 1 / A ^ 2 := by field_simp; linarith
  have hjoin1 : gd A ζ1 = γe (ζ1 - ζt) := by
    have e : ζ1 - ζt = -Te := by rw [hζt]; ring
    rw [e, hgd1]
    refine Prod.ext hZTe.symm ?_
    simp only
    have hneg : (γe (-Te)).2 < 0 := by linarith
    have hE := heE (-Te) (by rw [hZTe]; exact hZsA.le)
    rw [hZTe, hds Zs hZs1.le] at hE
    refine (neg_sq_eq hneg ?_ ?_).symm
    · exact (alg_join hZ1pos hZA hAε).1
    · rw [(alg_join hZ1pos hZA hAε).2, ← hZsdef]; linarith
  -- window 1
  have hO1 : IsOpen {ζ | Z1 < (gd A ζ).1} :=
    isOpen_lt continuous_const (continuous_fst.comp (gd_cont A))
  obtain ⟨η, hη, hηs⟩ := Metric.isOpen_iff.1 hO1 ζ1 (by
    show Z1 < (gd A ζ1).1; rw [hgd1]; exact hZs1)
  have hFdsd : ∀ z : ℝ, deriv (fun z => ε * z ^ 2) z = 2 * ε * z := fun z => by
    have := (hasDerivAt_pow 2 z).const_mul ε
    rw [this.deriv]; push_cast; ring
  have W1 : ∀ ζ ∈ Icc (ζ1 - η / 2) (ζ1 + η / 2), gd A ζ = γe (ζ - ζt) := by
    refine match_loc hKe hη (fun ζ hζ => ?_) (fun ζ _ => (hed (ζ - ζt)).comp_sub_const ζ ζt)
      hjoin1
    have hm : Z1 < (gd A ζ).1 := hηs (by rw [Real.ball_eq_Ioo]; exact hζ)
    rw [fC_eq (by linarith) (gd_le hA0.le ζ) ((gd_abs A ζ).trans hRe1)]
    have h := gd_deriv hA0.ne' hAε ζ
    have e : fT Fe (gd A ζ) = fT (fun z => ε * z ^ 2) (gd A ζ) := by
      simp only [fT, hdsd _ hm, hFdsd]
    rwa [e]
  -- window 2 (throat)
  have hO2 : IsOpen {τ | (γe τ).1 < z0 + d ∧ |(γe τ).2| < 1} :=
    (isOpen_lt (continuous_fst.comp hγe) continuous_const).inter
      (isOpen_lt (continuous_abs.comp (continuous_snd.comp hγe)) continuous_const)
  obtain ⟨η', hη', hηs'⟩ := Metric.isOpen_iff.1 hO2 0 (by
    show (γe 0).1 < z0 + d ∧ |(γe 0).2| < 1; rw [he0]; simp; linarith)
  have W2 : ∀ τ ∈ Icc (0 - η' / 2) (0 + η' / 2), γe τ = γ0 τ := by
    refine match_loc hK0 hη' (fun τ hτ => ?_) (fun τ _ => h0d τ) (by rw [he0, h00])
    have hm := hηs' (by rw [Real.ball_eq_Ioo]; exact hτ)
    have hl := (heb τ).1
    have e1 : fC Fe L A Re (γe τ) = fT Fe (γe τ) :=
      fC_eq (by linarith) (by linarith [hm.1]) (by linarith [hm.2])
    have e2 : fC F0 L (Z1 + 2) R0 (γe τ) = fT F0 (γe τ) :=
      fC_eq (by linarith) (by linarith [hm.1]) (by linarith [hm.2])
    have e3 : fT Fe (γe τ) = fT F0 (γe τ) := by simp only [fT, hagd _ hm.1]
    have := hed τ
    rwa [e1, e3, ← e2] at this
  -- window 3 (flat end)
  have hV1 : (γ0 T0).2 = 1 := by
    have hE := h0E T0 (by linarith)
    rw [hZT0, hflat _ (by linarith)] at hE
    exact alg_v1 hVT0 hE
  have hgx : ∀ τ, (gx (Z1 + 1) T0 τ).1 = (Z1 + 1) * Real.exp (τ - T0) := fun τ => rfl
  have hO3 : IsOpen {τ | Z1 < (gx (Z1 + 1) T0 τ).1 ∧ (gx (Z1 + 1) T0 τ).1 < Z1 + 2} := by
    simp only [hgx]
    have hc : Continuous fun τ => (Z1 + 1) * Real.exp (τ - T0) :=
      continuous_const.mul (Real.continuous_exp.comp (continuous_id.sub continuous_const))
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  obtain ⟨η'', hη'', hηs''⟩ := Metric.isOpen_iff.1 hO3 T0 (by
    show Z1 < (gx (Z1 + 1) T0 T0).1 ∧ (gx (Z1 + 1) T0 T0).1 < Z1 + 2
    simp only [hgx, sub_self, Real.exp_zero, mul_one]; constructor <;> linarith)
  have gxT : ∀ τ, Z1 < (gx (Z1 + 1) T0 τ).1 →
      HasDerivAt (gx (Z1 + 1) T0) (fT F0 (gx (Z1 + 1) T0 τ)) τ := fun τ h => by
    refine (gx_deriv (Z1 + 1) T0 τ).congr_deriv ?_
    simp only [fT, hflatd _ h]
    simp [gx]
  have W3 : ∀ τ ∈ Icc (T0 - η'' / 2) (T0 + η'' / 2), γ0 τ = gx (Z1 + 1) T0 τ := by
    refine match_loc hK0 hη'' (fun τ _ => h0d τ) (fun τ hτ => ?_) ?_
    · have hm := hηs'' (by rw [Real.ball_eq_Ioo]; exact hτ)
      rw [fC_eq (by linarith [hm.1]) hm.2.le (by simp [gx]; linarith)]
      exact gxT τ hm.1
    · refine Prod.ext ?_ ?_
      · simp [gx, hZT0]
      · simp [gx, hV1]
  -- the glued profile
  set η1 := min (η / 2) Te with hη1
  set ηt := min (η' / 2) (min Te T0) with hηt
  set η2 := min (η'' / 2) T0 with hη2
  have hη1p : 0 < η1 := lt_min (by linarith) hTe
  have hηtp : 0 < ηt := lt_min (by linarith) (lt_min hTe hT0)
  have hη2p : 0 < η2 := lt_min (by linarith) hT0
  have a1 := min_le_left (η / 2) Te
  have a2 := min_le_right (η / 2) Te
  have a3 := min_le_left (η' / 2) (min Te T0)
  have a4 := (min_le_right (η' / 2) (min Te T0)).trans (min_le_left Te T0)
  have a5 := (min_le_right (η' / 2) (min Te T0)).trans (min_le_right Te T0)
  have a6 := min_le_left (η'' / 2) T0
  have a7 := min_le_right (η'' / 2) T0
  obtain ⟨Γ, hΓ⟩ : ∃ Γ : ℝ → ℝ × ℝ, ∀ ζ, Γ ζ = if ζ ≤ ζ1 then gd A ζ else if ζ ≤ ζt then
      γe (ζ - ζt) else if ζ ≤ ζ2 then γ0 (ζ - ζt) else gx (Z1 + 1) T0 (ζ - ζt) := ⟨_, fun _ => rfl⟩
  have P1 : ∀ ζ ∈ Iio (ζ1 + η1), Γ ζ = gd A ζ := by
    intro ζ hζ
    simp only [mem_Iio] at hζ
    rw [hΓ]
    split_ifs with h1 h2 h3
    · rfl
    · exact (W1 ζ ⟨by linarith, by linarith⟩).symm
    · exfalso; linarith
    · exfalso; linarith
  have P2 : ∀ ζ ∈ Ioo (ζ1 - η1) (ζt + ηt), Γ ζ = γe (ζ - ζt) := by
    intro ζ hζ
    rw [hΓ]
    split_ifs with h1 h2 h3
    · exact W1 ζ ⟨by linarith [hζ.1], by linarith⟩
    · rfl
    · exact (W2 (ζ - ζt) ⟨by linarith, by linarith [hζ.2]⟩).symm
    · exfalso; linarith [hζ.2]
  have P3 : ∀ ζ ∈ Ioo (ζt - ηt) (ζ2 + η2), Γ ζ = γ0 (ζ - ζt) := by
    intro ζ hζ
    rw [hΓ]
    split_ifs with h1 h2 h3
    · exfalso; linarith [hζ.1]
    · exact W2 (ζ - ζt) ⟨by linarith [hζ.1], by linarith⟩
    · rfl
    · exact (W3 (ζ - ζt) ⟨by linarith, by linarith [hζ.2]⟩).symm
  have P4 : ∀ ζ ∈ Ioi (ζ2 - η2), Γ ζ = gx (Z1 + 1) T0 (ζ - ζt) := by
    intro ζ hζ
    simp only [mem_Ioi] at hζ
    rw [hΓ]
    split_ifs with h1 h2 h3
    · exfalso; linarith
    · exfalso; linarith
    · exact W3 (ζ - ζt) ⟨by linarith, by linarith⟩
    · rfl
  -- local true-field equations for the pieces
  have De : ∀ ζ, ζ1 ≤ ζ → ζ ≤ ζt →
      HasDerivAt (fun x => γe (x - ζt)) (fT Fe (γe (ζ - ζt))) ζ := by
    intro ζ h1 h2
    have hb : (γe (ζ - ζt)).1 ≤ Zs := by
      have := hleTe (-(ζ - ζt)) ⟨by linarith, by linarith⟩
      simpa using this
    rw [← fC_eq (L := L) (U := A) (R := Re) (by linarith [(heb (ζ - ζt)).1]) (by linarith)
      (heb _).2.le]
    exact (hed (ζ - ζt)).comp_sub_const ζ ζt
  have D0 : ∀ ζ, (γ0 (ζ - ζt)).1 ≤ Z1 + 2 →
      HasDerivAt (fun x => γ0 (x - ζt)) (fT F0 (γ0 (ζ - ζt))) ζ := by
    intro ζ h
    rw [← fC_eq (L := L) (U := Z1 + 2) (R := R0) (by linarith [(h0b (ζ - ζt)).1]) h
      (h0b _).2.le]
    exact (h0d (ζ - ζt)).comp_sub_const ζ ζt
  have Dx : ∀ ζ, ζ2 < ζ → HasDerivAt (fun x => gx (Z1 + 1) T0 (x - ζt))
      (fT F0 (gx (Z1 + 1) T0 (ζ - ζt))) ζ := by
    intro ζ h
    refine (gxT (ζ - ζt) ?_).comp_sub_const ζ ζt
    rw [hgx]
    have := exp_ge (c := Z1 + 1) (by linarith) (show T0 ≤ ζ - ζt by linarith)
    linarith
  have hb0 : ∀ ζ, ζt ≤ ζ → ζ ≤ ζ2 → (γ0 (ζ - ζt)).1 ≤ Z1 + 1 := fun ζ h1 h2 =>
    hleT0 (ζ - ζt) ⟨by linarith, by linarith⟩
  have key : ∀ ζ, ∃ W : Set ℝ, IsOpen W ∧ ζ ∈ W ∧ ∃ Fx : ℝ → ℝ, ContDiff ℝ ∞ Fx ∧
      ∀ y ∈ W, HasDerivAt Γ (fT Fx (Γ y)) y := by
    intro ζ
    rcases le_or_gt ζ ζ1 with h1 | h1
    · refine ⟨Iio (ζ1 + η1), isOpen_Iio, by simp only [mem_Iio]; linarith, fun z => ε * z ^ 2,
        contDiff_const.mul (contDiff_id.pow 2), fun y hy => ?_⟩
      exact hd_of_eq isOpen_Iio hy P1 (gd_deriv hA0.ne' hAε y)
    rcases lt_or_ge ζ ζt with h2 | h2
    · refine ⟨Ioo ζ1 ζt, isOpen_Ioo, ⟨h1, h2⟩, Fe, hFe, fun y hy => ?_⟩
      exact hd_of_eq isOpen_Ioo hy (fun x hx => P2 x ⟨by linarith [hx.1], by linarith [hx.2]⟩)
        (De y hy.1.le hy.2.le)
    rcases le_or_gt ζ ζ2 with h3 | h3
    · have hW : IsOpen (Ioo (ζt - ηt) (ζ2 + η2) ∩ {y | (γ0 (y - ζt)).1 < Z1 + 2}) :=
        isOpen_Ioo.inter (isOpen_lt (continuous_fst.comp (hγ0.comp
          (continuous_id.sub continuous_const))) continuous_const)
      refine ⟨_, hW, ⟨⟨by linarith, by linarith⟩, ?_⟩, F0, hF0, fun y hy => ?_⟩
      · show (γ0 (ζ - ζt)).1 < Z1 + 2
        linarith [hb0 ζ h2 h3]
      · exact hd_of_eq hW hy (fun x hx => P3 x hx.1) (D0 y (le_of_lt hy.2))
    · refine ⟨Ioi ζ2, isOpen_Ioi, h3, F0, hF0, fun y hy => ?_⟩
      exact hd_of_eq isOpen_Ioi hy (fun x hx => P4 x (by simp only [mem_Ioi] at hx ⊢; linarith))
        (Dx y hy)
  have hΓc : ContDiff ℝ ∞ Γ := contDiff_iff_contDiffAt.2 fun ζ => by
    obtain ⟨W, hW, hζ, Fx, hFx, hdW⟩ := key ζ
    exact (boot (fT_contDiff hFx) hW hdW).contDiffAt (hW.mem_nhds hζ)
  refine ⟨fun ζ => (Γ ζ).1, fun ζ => (Γ ζ).2, ζ1, ζt, ζ2, hζ1pos, by linarith, by linarith,
    contDiff_fst.comp hΓc, contDiff_snd.comp hΓc, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- positivity
    intro ζ
    simp only
    rw [hΓ]
    split_ifs with h1 h2 h3
    · exact gd_pos hA0 ζ
    · linarith [(heb (ζ - ζt)).1]
    · linarith [(h0b (ζ - ζt)).1]
    · simp only [hgx]; positivity
  · -- the de Sitter cap
    intro ζ h
    simp only
    rw [hΓ, if_pos h]
    rfl
  · -- above the throat level
    intro ζ h
    simp only
    rw [hΓ]
    split_ifs with h1 h2 h3
    · have : ζ = ζ1 := le_antisymm h1 h
      rw [this, hgd1]; simp only; linarith
    · exact (heb _).1
    · exact (h0b _).1
    · simp only [hgx]
      have := exp_ge (c := Z1 + 1) (by linarith) (show T0 ≤ ζ - ζt by linarith)
      linarith
  · -- throat
    simp only
    rw [hΓ, if_neg (by linarith), if_pos le_rfl, sub_self, he0]
  · -- Z' = V Z
    intro ζ
    obtain ⟨W, hW, hζ, Fx, _, hdW⟩ := key ζ
    exact (hdW ζ hζ).fst
  · -- the `Fe` stretch
    intro ζ h1 h2
    have hmem : ζ ∈ Ioo (ζ1 - η1) (ζt + ηt) := ⟨by linarith, by linarith⟩
    have hdd := hd_of_eq isOpen_Ioo hmem P2 (De ζ h1 h2)
    refine ⟨?_, hdd.snd⟩
    simp only
    rw [P2 ζ hmem]
    have hb : (γe (ζ - ζt)).1 ≤ Zs := by
      have := hleTe (-(ζ - ζt)) ⟨by linarith, by linarith⟩
      simpa using this
    exact heE _ (by linarith)
  · -- the `F0` stretch
    intro ζ h
    rcases le_or_gt ζ ζ2 with h3 | h3
    · have hmem : ζ ∈ Ioo (ζt - ηt) (ζ2 + η2) := ⟨by linarith, by linarith⟩
      have hb := hb0 ζ h h3
      have hdd := hd_of_eq isOpen_Ioo hmem P3 (D0 ζ (by linarith))
      refine ⟨?_, hdd.snd⟩
      simp only
      rw [P3 ζ hmem]
      exact h0E _ (by linarith)
    · have hmem : ζ ∈ Ioi (ζ2 - η2) := by simp only [mem_Ioi]; linarith
      have hdd := hd_of_eq isOpen_Ioi hmem P4 (Dx ζ h3)
      refine ⟨?_, hdd.snd⟩
      simp only
      rw [P4 ζ hmem, hflat]
      · simp [gx]
      · rw [hgx]
        have := exp_ge (c := Z1 + 1) (by linarith) (show T0 ≤ ζ - ζt by linarith)
        linarith
  · -- flat end
    intro ζ h
    simp only
    rcases eq_or_lt_of_le h with h' | h'
    · rw [← h', hΓ, if_neg (by linarith), if_neg (by linarith), if_pos le_rfl]
      have : ζ2 - ζt = T0 := by rw [hζ2]; ring
      rw [this, hV1]
    · rw [P4 ζ (by simp only [mem_Ioi]; linarith)]
      rfl
  · -- the junction point lies above `Z1`
    simp only
    rw [hΓ, if_pos le_rfl, hgd1]
    exact hZs1
  · -- `Fe`-equations on the cap where `Z ≥ Z1`
    intro ζ h hZ1
    simp only at hZ1 ⊢
    have hmem : ζ ∈ Iio (ζ1 + η1) := by simp only [mem_Iio]; linarith
    rw [P1 ζ hmem] at hZ1 ⊢
    have hdsd' : ∀ z, Z1 ≤ z → deriv Fe z = 2 * ε * z := by
      have hcl : IsClosed {z | deriv Fe z = 2 * ε * z} :=
        isClosed_eq hFed.continuous (continuous_const.mul continuous_id)
      have hsub : Ioi Z1 ⊆ {z | deriv Fe z = 2 * ε * z} := fun z hz => hdsd z hz
      have := hcl.closure_subset_iff.2 hsub
      rw [closure_Ioi] at this
      exact fun z hz => this hz
    have hdd := hd_of_eq isOpen_Iio hmem P1 (gd_deriv hA0.ne' hAε ζ)
    refine ⟨?_, ?_⟩
    · rw [hds _ hZ1]; exact gd_energy hA0.ne' hAε ζ
    · have h2 : HasDerivAt (fun x => (Γ x).2) (fT (fun z => ε * z ^ 2) (Γ ζ)).2 ζ := hdd.snd
      rw [P1 ζ hmem] at h2
      refine h2.congr_deriv ?_
      simp only [fT, hFdsd, hdsd' _ hZ1]

end BagProfile
