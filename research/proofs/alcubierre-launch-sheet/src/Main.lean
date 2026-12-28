import Mathlib

noncomputable section
open Set Filter Topology
namespace Launch

abbrev E := EuclideanSpace ℝ (Fin 3)
abbrev M := ℝ × E
abbrev Scalar := M → ℝ
def axis : E := EuclideanSpace.single 0 1

def wall (σ R : ℝ) (V X : ℝ → ℝ) (z : M) : ℝ :=
  let r := ‖z.2 - X z.1 • axis‖
  V z.1 * ((Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R)))

-- Moving components for j = −dt² + |dx − b dt axis|² and g = j / u².
-- lift takes j-frame components to coordinate velocities; g-frame vectors are u • lift.
def η (A B : M) := -(A.1 * B.1) + inner ℝ A.2 B.2
def lift (b : Scalar) (z A : M) : M := (A.1, A.2 + (A.1 * b z) • axis)
def spaceGrad (f : Scalar) (z : M) : E := gradient (fun x => f (z.1, x)) z.2

def twist (β : E) (A B : M) : M :=
  (0, (B.1 * inner ℝ β A.2 - A.1 * inner ℝ β B.2) • axis)

-- Levi-Civita connection of j in the moving frame; β is the spatial gradient of b.
def spin (β : E) (A B : M) : M :=
  let S := (1/2 : ℝ) • (inner ℝ β A.2 • axis + inner ℝ axis A.2 • β)
  let W := (1/2 : ℝ) • (inner ℝ axis B.2 • β - inner ℝ β B.2 • axis)
  (inner ℝ S B.2, A.1 • W + B.1 • S)

def logGrad (u b : Scalar) (z : M) : M :=
  (u z)⁻¹ • (-(fderiv ℝ u z (lift b z (1,0))), spaceGrad u z)

-- Components in the g-orthonormal frame, differentiated along lift b z A.
def conn (u b : Scalar) (z A B : M) : M :=
  spin (spaceGrad b z) A B - η (logGrad u b z) B • A + η A B • logGrad u b z

-- [∇_A, ∇_B] C − ∇_[A,B] C, paired with D. First two slots use lift,
-- last two use u • lift, so this is u² times the fully lowered coordinate contraction.
def curv (u b : Scalar) (z A B C D : M) : ℝ :=
  let Γ := conn u b
  η (fderiv ℝ (fun p => Γ p B C) z (lift b z A) -
     fderiv ℝ (fun p => Γ p A C) z (lift b z B) +
     Γ z A (Γ z B C) - Γ z B (Γ z A C) - Γ z (twist (spaceGrad b z) A B) C) D

-- The Ricci contraction in an arbitrary null screen.
def NCC (u b : Scalar) (z : M) : Prop :=
  ∀ K P Q : M, K ≠ 0 → η K K = 0 → η P K = 0 → η Q K = 0 →
    η P P = 1 → η Q Q = 1 → η P Q = 0 →
    0 ≤ curv u b z P K K P + curv u b z Q K K Q

-- The chart's first parameter is time. Its differential in the j-frame is J.
def chart (x : E → E) (s : E) : M := (s 0, x s)
def J (b : Scalar) (x : E → E) (s a : E) : M :=
  (a 0, fderiv ℝ x s a - (a 0 * b (chart x s)) • axis)

def Triad (n p q : E) : Prop :=
  inner ℝ n n = 1 ∧ inner ℝ p p = 1 ∧ inner ℝ q q = 1 ∧
  inner ℝ n p = 0 ∧ inner ℝ n q = 0 ∧ inner ℝ p q = 0 ∧
  ∀ y : E, y = inner ℝ n y • n + inner ℝ p y • p + inner ℝ q y • q

-- k is a normal in g-frame components, normalized by k.1 = 1. Total geodesicity
-- means precisely that covariant differentiation along the sheet preserves its line.
def Sheet (u b : Scalar) (x : E → E) (k : E → M) (p q : E → E) : Prop :=
  ∀ᶠ s in 𝓝 (0 : E),
    ContDiffAt ℝ 2 x s ∧ ContDiffAt ℝ 2 k s ∧ ContinuousAt p s ∧ ContinuousAt q s ∧
    (k s).1 = 1 ∧ Triad (k s).2 (p s) (q s) ∧
    (∀ A : M, η A (k s) = 0 ↔ ∃ a : E, J b x s a = A) ∧
    ∀ a : E, ∃ r : ℝ,
      fderiv ℝ k s a + conn u b (chart x s) (J b x s a) (k s) = r • k s

abbrev Four := M → M → M → M → ℝ

def Ω (β : E) (h X Y : M) : M := spin β X Y - η h Y • X + η X Y • h

def dβ (b : Scalar) (z A : M) := fderiv ℝ (spaceGrad b) z (lift b z A)
def dh (u b : Scalar) (z A : M) := fderiv ℝ (logGrad u b) z (lift b z A)

def bare (b : Scalar) (z : M) : Four := fun A B C D =>
  let β := spaceGrad b z
  η (spin (dβ b z A) B C - spin (dβ b z B) A C +
    spin β A (spin β B C) - spin β B (spin β A C) - spin β (twist β A B) C) D

def corr (u b : Scalar) (z A B : M) : ℝ :=
  let h := logGrad u b z
  η (dh u b z A + spin (spaceGrad b z) A h) B + η h A * η h B - η h h * η A B / 2

def Codazzi (R : Four) (K : M) : Prop :=
  ∀ A B C : M, η A K = 0 → η B K = 0 → η C K = 0 → R A B K C = 0

def other (K : M) : M := (1, -K.2)
def tilt (K P : M) (t : ℝ) := K + t • P + (t^2/4) • other K
def side (K P : M) (t : ℝ) := P + (t/2) • other K

def traceAt (R : Four) (K P Q : M) (t : ℝ) : ℝ :=
  let W := tilt K P t
  let Y := side K P t
  R Y W W Y + R Q W W Q

def first (R : Four) (K P Q : M) : ℝ :=
  R (other K) K K P / 2 + R P P K P + R P K P P + R P K K (other K) / 2 +
  R Q P K Q + R Q K P Q

structure Test (R : Four) (K P Q : M) : Prop where
  diag : R P K K P = R Q K K Q
  cross : R P K K Q = 0
  left : first R K P Q = 4 * R Q P K Q
  right : first R K Q P = 4 * R P Q K P

def Off (y : E) : Prop := ¬ ∃ r : ℝ, y = r • axis

def electric (y : E) : Four := fun A B C D =>
  let a := A.1 • B.2 - B.1 • A.2
  let c := C.1 • D.2 - D.1 • C.2
  (inner ℝ axis a * inner ℝ y c + inner ℝ y a * inner ℝ axis c) / 2

def Converges (r : ℕ → ℝ) (R : ℕ → Four) (S : Four) : Prop :=
  ∀ (A B C D : ℕ → M) (a b c d : M),
    Tendsto A atTop (𝓝 a) → Tendsto B atTop (𝓝 b) →
    Tendsto C atTop (𝓝 c) → Tendsto D atTop (𝓝 d) →
    Tendsto (fun i => r i * R i (A i) (B i) (C i) (D i)) atTop (𝓝 (S a b c d))

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem launchSpatialGradEq (hf : ContDiffAt ℝ 2 b z) :
    spaceGrad b z = (InnerProductSpace.toDual ℝ E).symm
      ((fderiv ℝ b z).comp (ContinuousLinearMap.inr ℝ ℝ E)) := by
  have h : HasFDerivAt (fun y : E => (z.1, y)) (ContinuousLinearMap.inr ℝ ℝ E) z.2 :=
    (hasFDerivAt_const (𝕜 := ℝ) z.1 z.2).prodMk (hasFDerivAt_id _)
  have hd := (hf.differentiableAt (by norm_num)).hasFDerivAt.comp z.2 h
  unfold spaceGrad gradient
  rw [show fderiv ℝ (fun x => b (z.1, x)) z.2 = _ from hd.fderiv]

theorem launch_grad (hf : ContDiffAt ℝ 2 b z) (y : E) :
    inner ℝ (spaceGrad b z) y = fderiv ℝ b z (0,y) := by
  rw [launchSpatialGradEq hf, InnerProductSpace.toDual_symm_apply]
  rfl

theorem launch_grad_diff (hf : ContDiffAt ℝ 2 b z) :
    DifferentiableAt ℝ (spaceGrad b) z := by
  have h : spaceGrad b =ᶠ[𝓝 z] fun w => (InnerProductSpace.toDual ℝ E).symm
      ((fderiv ℝ b w).comp (ContinuousLinearMap.inr ℝ ℝ E)) := by
    filter_upwards [hf.eventually (by norm_num)] with w hw using launchSpatialGradEq hw
  have hd := (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  exact h.differentiableAt_iff.mpr (((InnerProductSpace.toDual ℝ E).symm.differentiable _).comp z
    (hd.clm_comp (differentiableAt_const (ContinuousLinearMap.inr ℝ ℝ E))))

theorem launch_log_diff (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z) :
    DifferentiableAt ℝ (logGrad u b) z := by
  have hd := (hu.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hl : DifferentiableAt ℝ (fun w => lift b w (1,0)) z := by
    unfold lift
    exact (differentiableAt_const _).prodMk ((differentiableAt_const _).add
      (((differentiableAt_const _).mul (hb.differentiableAt (by norm_num))).smul
        (differentiableAt_const _)))
  exact ((hu.differentiableAt (by norm_num)).inv hp.ne').smul
    ((hd.clm_apply hl).neg.prodMk (launch_grad_diff hu))

theorem launch_chart {s : E} (hx : ContDiffAt ℝ 2 x s) (b : Scalar) :
    DifferentiableAt ℝ (chart x) s ∧
    ∀ a : E, fderiv ℝ (chart x) s a = lift b (chart x s) (J b x s a) := by
  have ht : HasFDerivAt (fun t : E => t 0) (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 3)) s :=
    (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 3)).hasFDerivAt
  have hd := ht.prodMk (hx.differentiableAt (by norm_num)).hasFDerivAt
  refine ⟨hd.differentiableAt, fun a => ?_⟩
  unfold chart
  rw [hd.fderiv, ContinuousLinearMap.prod_apply]
  simp only [lift, J, chart, sub_add_cancel]
  rfl

theorem launch_twist {s : E} (hx : ContDiffAt ℝ 2 x s) (hb : ContDiffAt ℝ 2 b (chart x s))
    (a c : E) : DifferentiableAt ℝ (fun t => J b x t c) s ∧
    fderiv ℝ (fun t => J b x t c) s a - fderiv ℝ (fun t => J b x t a) s c =
      -twist (spaceGrad b (chart x s)) (J b x s a) (J b x s c) := by
  obtain ⟨hz, hL⟩ := launch_chart hx b
  have hd := (hb.differentiableAt (by norm_num)).hasFDerivAt.comp s hz.hasFDerivAt
  have h2 := (hx.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hJ (v : E) := (hasFDerivAt_const (𝕜 := ℝ) (v 0) s).prodMk
    ((h2.hasFDerivAt.clm_apply (hasFDerivAt_const (𝕜 := ℝ) v s)).fun_sub
      ((hd.const_mul (v 0)).smul_const axis))
  have hB (v : E) : fderiv ℝ b (chart x s) (fderiv ℝ (chart x) s v) =
      inner ℝ (spaceGrad b (chart x s)) (J b x s v).2 +
        v 0 * fderiv ℝ b (chart x s) (1,b (chart x s) • axis) := by
    rw [launch_grad hb, ← smul_eq_mul, ← map_smul, ← map_add, hL]
    congr 1
    simp [J, lift, smul_smul]
  refine ⟨(hJ c).differentiableAt, ?_⟩
  have hm := hx.isSymmSndFDerivAt (by simp) a c
  change fderiv ℝ (fun t => (c 0, fderiv ℝ x t c - (c 0 * (b ∘ chart x) t) • axis)) s a -
    fderiv ℝ (fun t => (a 0, fderiv ℝ x t a - (a 0 * (b ∘ chart x) t) • axis)) s c = _
  rw [(hJ c).fderiv, (hJ a).fderiv]
  simp only [ContinuousLinearMap.prod_apply, Prod.mk_sub_mk, zero_apply, sub_apply, add_apply,
    ContinuousLinearMap.comp_apply, map_zero, zero_add, ContinuousLinearMap.flip_apply,
    ContinuousLinearMap.smulRight_apply, smul_apply, smul_eq_mul, hm, hB, twist,
    Prod.neg_mk, sub_zero, neg_zero]
  rw [sub_sub_sub_cancel_left, ← sub_smul, ← neg_smul]
  congr 2
  simp only [J]
  ring

end

section
variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {s : F}
  {β : F → E} {H A B : F → M}

private theorem frame_eta (ha : DifferentiableAt ℝ A s) (hb : DifferentiableAt ℝ B s) (a : F) :
    DifferentiableAt ℝ (fun t => η (A t) (B t)) s ∧
    fderiv ℝ (fun t => η (A t) (B t)) s a =
      η (fderiv ℝ A s a) (B s) + η (A s) (fderiv ℝ B s a) := by
  have h := (ha.hasFDerivAt.fst.mul hb.hasFDerivAt.fst).neg.add
    (ha.hasFDerivAt.snd.inner ℝ hb.hasFDerivAt.snd)
  refine ⟨h.differentiableAt, ?_⟩
  refine (congrArg (fun D : F →L[ℝ] ℝ => D a) h.fderiv).trans ?_
  simp [η]
  ring

private theorem frame_spin (hβ : DifferentiableAt ℝ β s)
    (ha : DifferentiableAt ℝ A s) (hb : DifferentiableAt ℝ B s) (a : F) :
    DifferentiableAt ℝ (fun t => spin (β t) (A t) (B t)) s ∧
    fderiv ℝ (fun t => spin (β t) (A t) (B t)) s a =
      spin (fderiv ℝ β s a) (A s) (B s) + spin (β s) (fderiv ℝ A s a) (B s) +
      spin (β s) (A s) (fderiv ℝ B s a) := by
  have hc := hasFDerivAt_const (𝕜 := ℝ) axis s
  have hp := hβ.hasFDerivAt
  have hx := ha.hasFDerivAt
  have hy := hb.hasFDerivAt
  have hS := (((hp.inner ℝ hx.snd).smul hc).add
    ((hc.inner ℝ hx.snd).smul hp)).const_smul (1/2 : ℝ)
  have hW := (((hc.inner ℝ hy.snd).smul hp).sub
    ((hp.inner ℝ hy.snd).smul hc)).const_smul (1/2 : ℝ)
  have h := (hS.inner ℝ hy.snd).prodMk ((hx.fst.smul hW).add (hy.fst.smul hS))
  refine ⟨h.differentiableAt, ?_⟩
  refine (congrArg (fun D : F →L[ℝ] M => D a) h.fderiv).trans ?_
  apply Prod.ext
  · simp [spin, inner_add_left, real_inner_smul_left]
    ring
  · simp [spin]
    module

private theorem frame_omega (hβ : DifferentiableAt ℝ β s) (hh : DifferentiableAt ℝ H s)
    (ha : DifferentiableAt ℝ A s) (hb : DifferentiableAt ℝ B s) (a : F) :
    DifferentiableAt ℝ (fun t => Ω (β t) (H t) (A t) (B t)) s ∧
    fderiv ℝ (fun t => Ω (β t) (H t) (A t) (B t)) s a =
      Ω (fderiv ℝ β s a) (fderiv ℝ H s a) (A s) (B s) +
      Ω (β s) (H s) (fderiv ℝ A s a) (B s) + Ω (β s) (H s) (A s) (fderiv ℝ B s a) := by
  obtain ⟨hs, ds⟩ := frame_spin hβ ha hb a
  obtain ⟨hx, dx⟩ := frame_eta hh hb a
  obtain ⟨hy, dy⟩ := frame_eta ha hb a
  refine ⟨(hs.sub (hx.smul ha)).add (hy.smul hh), ?_⟩
  have h := (hs.hasFDerivAt.sub (hx.hasFDerivAt.smul ha.hasFDerivAt)).add
    (hy.hasFDerivAt.smul hh.hasFDerivAt)
  refine (congrArg (fun D : F →L[ℝ] M => D a) h.fderiv).trans ?_
  unfold Ω
  simp only [add_apply, sub_apply, smul_apply, ContinuousLinearMap.smulRight_apply, ds, dx, dy,
    add_smul]
  abel

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem frame_conn_const (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z)
    (hp : 0 < u z) (A B a : M) :
    fderiv ℝ (fun w => conn u b w A B) z a =
      Ω (fderiv ℝ (spaceGrad b) z a) (fderiv ℝ (logGrad u b) z a) A B := by
  have hc := frame_omega (launch_grad_diff hb) (launch_log_diff hu hb hp)
    (differentiableAt_const A) (differentiableAt_const B) a
  refine hc.2.trans ?_
  have h₁ (β : E) (h : M) : Ω β h 0 B = 0 := by simp [Ω, spin, η]
  have h₂ (β : E) (h : M) : Ω β h A 0 = 0 := by simp [Ω, spin, η]
  simp [h₁, h₂]

theorem launch_conn_base (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z)
    (A B C : M) : fderiv ℝ (fun w => conn u b w B C) z (lift b z A) =
      Ω (dβ b z A) (dh u b z A) B C := by
  exact frame_conn_const hu hb hp B C (lift b z A)

theorem launch_conn_rule (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z)
    {s : E} {Z A B : E → M} (hz : Z s = z) (hZ : DifferentiableAt ℝ Z s)
    (hA : DifferentiableAt ℝ A s) (hB : DifferentiableAt ℝ B s) (a : E) :
    DifferentiableAt ℝ (fun t => conn u b (Z t) (A t) (B t)) s ∧
    fderiv ℝ (fun t => conn u b (Z t) (A t) (B t)) s a =
      fderiv ℝ (fun w => conn u b w (A s) (B s)) z (fderiv ℝ Z s a) +
      conn u b z (fderiv ℝ A s a) (B s) + conn u b z (A s) (fderiv ℝ B s a) := by
  subst z
  have hβ := launch_grad_diff hb
  have hh := launch_log_diff hu hb hp
  obtain ⟨hd, he⟩ := frame_omega (hβ.comp s hZ) (hh.comp s hZ) hA hB a
  refine ⟨hd, ?_⟩
  rw [frame_conn_const hu hb hp]
  rw [fderiv_comp s hβ hZ, fderiv_comp s hh hZ] at he
  exact he

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem cdf_conn_add (u b : Scalar) (z A B C : M) :
    conn u b z A (B + C) = conn u b z A B + conn u b z A C := by
  apply Prod.ext <;>
    simp [conn, spin, η, inner_add_right, add_smul, smul_add] <;> first | ring1 | module

private theorem cdf_conn_smul (u b : Scalar) (z A B : M) (r : ℝ) :
    conn u b z A (r • B) = r • conn u b z A B := by
  apply Prod.ext <;>
    simp [conn, spin, η, real_inner_smul_right] <;> first | ring1 | module

private theorem cdf_conn_sub (u b : Scalar) (z A B C : M) :
    conn u b z (A - B) C = conn u b z A C - conn u b z B C := by
  apply Prod.ext <;>
    simp [conn, spin, η, inner_sub_left, inner_sub_right, sub_smul, smul_sub, inner_add_left,
      real_inner_smul_left] <;> first | ring1 | module

private theorem cdf_conn_neg (u b : Scalar) (z A C : M) :
    conn u b z (-A) C = -conn u b z A C := by
  apply Prod.ext <;>
    simp [conn, spin, η, inner_neg_left, neg_smul, smul_neg, inner_add_left,
      real_inner_smul_left] <;> first | ring1 | module

private theorem cdf_parallel {s : E} (h : ∀ᶠ t in 𝓝 s,
      (k t).1 = 1 ∧ ∀ a : E, ∃ r : ℝ,
        fderiv ℝ k t a + conn u b (chart x t) (J b x t a) (k t) = r • k t)
    (hk : DifferentiableAt ℝ k s) (a : E) {F : E → M}
    (hF : DifferentiableAt ℝ F s) (hrec : ∀ᶠ t in 𝓝 s, ∃ r : ℝ, F t = r • k t) :
    ∃ r : ℝ, fderiv ℝ F s a + conn u b (chart x s) (J b x s a) (F s) = r • k s := by
  have he : F =ᶠ[𝓝 s] fun t => (F t).1 • k t := by
    filter_upwards [h, hrec] with t ht hr
    obtain ⟨r,hr⟩ := hr
    simp only [hr, Prod.smul_fst, ht.1, smul_eq_mul, mul_one]
  obtain ⟨c,hc⟩ := h.self_of_nhds.2 a
  refine ⟨fderiv ℝ (fun t => (F t).1) s a + (F s).1 * c, ?_⟩
  rw [he.fderiv_eq, fderiv_fun_smul hF.fst hk]
  have hconn : conn u b (chart x s) (J b x s a) (F s) =
      (F s).1 • conn u b (chart x s) (J b x s a) (k s) :=
    (congrArg (conn u b (chart x s) (J b x s a)) he.self_of_nhds).trans
      (cdf_conn_smul _ _ _ _ _ _)
  rw [hconn, add_smul, mul_smul, ← hc]
  simp only [add_apply, smul_apply,
    ContinuousLinearMap.smulRight_apply, smul_add]
  abel

private theorem cdf_iter {s : E} (hx : ContDiffAt ℝ 2 x s) (hk : ContDiffAt ℝ 2 k s)
    (h : ∀ᶠ t in 𝓝 s, (k t).1 = 1 ∧ ∀ a : E, ∃ r : ℝ,
        fderiv ℝ k t a + conn u b (chart x t) (J b x t a) (k t) = r • k t)
    (hu : ContDiffAt ℝ 2 u (chart x s)) (hb : ContDiffAt ℝ 2 b (chart x s)) (hp : 0 < u (chart x s))
    (a c : E) :
    let z := chart x s
    let A := J b x s a
    let B := J b x s c
    let Γ := conn u b z
    ∃ r : ℝ, fderiv ℝ (fderiv ℝ k) s a c +
      (fderiv ℝ (fun w => conn u b w B (k s)) z (lift b z A) +
       Γ (fderiv ℝ (fun t => J b x t c) s a) (k s) + Γ B (fderiv ℝ k s a)) +
      (Γ A (fderiv ℝ k s c) + Γ A (Γ B (k s))) = r • k s := by
  have hdk := hk.differentiableAt (by norm_num)
  have h2 := (hk.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hd := h2.hasFDerivAt.clm_apply (hasFDerivAt_const c s)
  obtain ⟨hchart,hlift⟩ := launch_chart hx b
  obtain ⟨hconn,hder⟩ := launch_conn_rule hu hb hp rfl hchart (launch_twist hx hb a c).1 hdk a
  obtain ⟨r,hr⟩ := cdf_parallel h hdk a (hd.differentiableAt.fun_add hconn)
    (h.mono fun t ht => ht.2 c)
  rw [fderiv_fun_add hd.differentiableAt hconn, add_apply,
    hd.fderiv, hder, hlift, cdf_conn_add] at hr
  exact ⟨r, by simpa only [add_apply, ContinuousLinearMap.comp_apply,
    zero_apply, map_zero, zero_add, ContinuousLinearMap.flip_apply] using hr⟩

theorem launch_codazzi (h : Sheet u b x k p q) :
    ∀ᶠ s in 𝓝 (0 : E), ContDiffAt ℝ 2 u (chart x s) → ContDiffAt ℝ 2 b (chart x s) →
      0 < u (chart x s) → Codazzi (curv u b (chart x s)) (k s) := by
  filter_upwards [h.eventually_nhds] with s hs
  intro hu hb hp A B C hA hB hC
  obtain ⟨hx,hk,_,_,_,_,htan,_⟩ := hs.self_of_nhds
  obtain ⟨a, rfl⟩ := (htan A).mp hA
  obtain ⟨c, rfl⟩ := (htan B).mp hB
  have hrec : ∀ᶠ t in 𝓝 s, (k t).1 = 1 ∧ ∀ d : E, ∃ r : ℝ,
      fderiv ℝ k t d + conn u b (chart x t) (J b x t d) (k t) = r • k t := by
    filter_upwards [hs] with t ht
    exact ⟨ht.2.2.2.2.1, ht.2.2.2.2.2.2.2⟩
  obtain ⟨r,hr⟩ := cdf_iter hx hk hrec hu hb hp a c
  obtain ⟨w,hw⟩ := cdf_iter hx hk hrec hu hb hp c a
  have he := congrArg₂ (· - ·) hr hw
  rw [(hk.isSymmSndFDerivAt (by rw [minSmoothness_of_isRCLikeNormedField])).eq a c,
      ← sub_smul] at he
  have hz : η ((r-w) • k s) C = 0 := by
    have hsymm : η (k s) C = 0 := by
      rw [η, real_inner_comm, mul_comm]
      exact hC
    rw [η, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, real_inner_smul_left]
    unfold η at hsymm
    linear_combination (r-w)*hsymm
  dsimp only [curv]
  refine Eq.trans (congrArg (fun v => η v C) ?_) hz
  rw [← he, sub_eq_add_neg _ (conn _ _ _ (twist _ _ _) _), ← cdf_conn_neg,
    ← (launch_twist hx hb a c).2, cdf_conn_sub]
  abel

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem lc_symm (A B : M) : η A B = η B A := by
  rw [η, η, real_inner_comm, mul_comm]

private theorem lc_add (A B C : M) : η (A+B) C = η A C + η B C := by
  simp [η, inner_add_left]; ring

private theorem lc_sub (A B C : M) : η (A-B) C = η A C - η B C := by
  simp [η, inner_sub_left]; ring

private theorem lc_smul (r : ℝ) (A B : M) : η (r • A) B = r * η A B := by
  simp [η, real_inner_smul_left]; ring

private theorem lc_skew (β : E) (A B C : M) :
    η (spin β A B) C = -η (spin β A C) B := by
  simp only [η, spin, inner_add_left, inner_sub_left, real_inner_smul_left]
  ring

private theorem lc_torsion (β : E) (A B D : M) :
    η (twist β A B) D = η (spin β A B) D - η (spin β B A) D := by
  simp only [η, spin, twist, inner_add_left, inner_sub_left, real_inner_smul_left]
  ring

private theorem lc_omega (β : E) (h A B C : M) :
    η (Ω β h A B) C = η (spin β A B) C - η h B * η A C + η A B * η h C := by
  simp only [Ω, lc_add, lc_sub, lc_smul]

-- Move the outer spin across the pairing before expanding the inner connection.
private theorem lc_nested (β : E) (h A B C D : M) :
    η (Ω β h A (Ω β h B C)) D = η (spin β A (spin β B C)) D -
      η h C * η (spin β A B) D + η B C * η (spin β A h) D +
      (η (spin β B h) C + η h C * η h B - η B C * η h h) * η A D -
      (η (spin β B A) C + η h C * η B A - η B C * η h A) * η h D := by
  rw [lc_omega, lc_skew β A (Ω β h B C), lc_symm (spin β A D) (Ω β h B C),
    lc_symm h (Ω β h B C), lc_symm A (Ω β h B C), lc_omega, lc_omega, lc_omega,
    lc_skew β A (spin β B C), lc_symm (spin β A D) (spin β B C),
    lc_symm B (spin β A D), lc_symm h (spin β A D), lc_skew β A D B, lc_skew β A D h,
    lc_skew β B C h, lc_skew β B C A, lc_symm B h, lc_symm B A]
  ring

theorem launch_conformal (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z)
    (A B C D : M) :
    curv u b z A B C D = bare b z A B C D - corr u b z A C * η B D +
      corr u b z B C * η A D + η B C * corr u b z A D - η A C * corr u b z B D := by
  unfold curv
  dsimp only
  rw [launch_conn_base hu hb hp A B C, launch_conn_base hu hb hp B A C]
  have hc (X Y : M) : conn u b z X Y = Ω (spaceGrad b z) (logGrad u b z) X Y := rfl
  simp only [hc, bare, corr, lc_add, lc_sub, lc_nested]
  simp only [lc_omega, lc_torsion]
  rw [lc_symm B A]
  ring

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem launch_hess_lift (b : Scalar) (z A : M) :
    lift b z A = A.1 • lift b z (1,0) + ((0, A.2) : M) := by
  simp [lift, Prod.smul_mk, smul_smul, add_comm]

private theorem launch_hess_grad (hu : ContDiffAt ℝ 2 u z) (hp : 0 < u z) (b : Scalar) (B : M) :
    u z * η (logGrad u b z) B = fderiv ℝ u z (lift b z B) := by
  rw [launch_hess_lift b z B, map_add, map_smul]
  simp only [logGrad, η, Prod.smul_fst, Prod.smul_snd, real_inner_smul_left,
    launch_grad hu, smul_eq_mul]
  field_simp

private def launchHessPair (B : M) : M →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap {
    toFun := fun A => η A B
    map_add' := by intros; simp [η, inner_add_left]; ring
    map_smul' := by intros; simp [η, real_inner_smul_left]; ring }

private theorem launch_hess_deriv (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z)
    (hp : 0 < u z) (A B : M) :
    u z * η (dh u b z A) B + η (logGrad u b z) B * fderiv ℝ u z (lift b z A) =
    (B.1 * fderiv ℝ b z (lift b z A)) * fderiv ℝ u z (0,axis) +
    (fderiv ℝ (fderiv ℝ u) z (lift b z A)) (lift b z B) := by
  have e : (fun w => u w * launchHessPair B (logGrad u b w)) =ᶠ[𝓝 z]
      (fun w => fderiv ℝ u w (lift b w B)) := by
    filter_upwards [hu.eventually (by simp), hu.continuousAt.eventually (lt_mem_nhds hp)]
      with w hw hw'
    exact launch_hess_grad hw hw' b B
  have h1 := (hu.differentiableAt (by norm_num)).hasFDerivAt.mul
    ((launchHessPair B).hasFDerivAt.comp z (launch_log_diff hu hb hp).hasFDerivAt)
  have h2 := ((hu.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)).hasFDerivAt
  have hl := (hasFDerivAt_const (𝕜 := ℝ) B z).add
    (((hb.differentiableAt (by norm_num)).hasFDerivAt.const_mul B.1).smul_const ((0, axis) : M))
  have hl' : (fun w => lift b w B) =
      (fun _ => B) + (fun w => (B.1 * b w) • ((0, axis) : M)) := by
    ext w <;> simp [lift]
  have h3 := h2.clm_apply hl
  rw [← hl'] at h3
  have h := congrArg (fun f : M →L[ℝ] ℝ => f (lift b z A))
    (h1.fderiv.symm.trans (e.fderiv_eq.trans h3.fderiv))
  simp only [zero_add, add_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.smulRight_apply, smul_apply,
    map_smul, smul_eq_mul] at h
  exact h

private theorem launch_hess_spin (β : E) (h A B : M) :
    η (spin β A h) B - η (spin β B h) A =
    (A.1 * inner ℝ β B.2 - B.1 * inner ℝ β A.2) * η h (0,axis) := by
  simp only [spin, η, inner_add_left, inner_sub_left, real_inner_smul_left,
    real_inner_comm h.2 axis]
  ring

theorem launch_corr_symm (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z)
    (A B : M) : corr u b z A B = corr u b z B A := by
  have hA := launch_hess_deriv hu hb hp A B
  have hB := launch_hess_deriv hu hb hp B A
  rw [(hu.isSymmSndFDerivAt (by simp)).eq] at hA
  have haxis := launch_hess_grad hu hp b (0,axis)
  simp only [lift, zero_mul, zero_smul, add_zero] at haxis
  have hβ (C : M) : fderiv ℝ b z (lift b z C) =
      C.1 * fderiv ℝ b z (lift b z (1,0)) + inner ℝ (spaceGrad b z) C.2 := by
    rw [launch_hess_lift b z C, map_add, map_smul, launch_grad hb]
    rfl
  rw [← launch_hess_grad hu hp b A, hβ A, ← haxis] at hA
  rw [← launch_hess_grad hu hp b B, hβ B, ← haxis] at hB
  have he (D F G : M) : η (D + F) G = η D G + η F G := by
    simp [η, inner_add_left]; ring
  have hs : η B A = η A B := by
    simp only [η, real_inner_comm B.2 A.2, mul_comm B.1 A.1]
  simp only [corr, he, hs]
  apply mul_left_cancel₀ hp.ne'
  linear_combination hA - hB + u z * launch_hess_spin (spaceGrad b z) (logGrad u b z) A B

theorem launch_corr_tilt (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z)
    (K P : M) : HasDerivAt (fun t => corr u b z (tilt K P t) (tilt K P t))
      (2 * corr u b z P K) 0 := by
  have right (A : M) (t : ℝ) : corr u b z A (tilt K P t) =
      corr u b z A K + t * corr u b z A P + t^2 / 4 * corr u b z A (other K) := by
    simp only [corr, tilt, η, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_right, real_inner_smul_right, smul_eq_mul]
    ring
  have single (A : M) : HasDerivAt (fun t => corr u b z (tilt K P t) A)
      (corr u b z P A) 0 := by
    simp_rw [fun t => launch_corr_symm hu hb hp (tilt K P t) A, right]
    have h := hasDerivAt_id' (0 : ℝ)
    simpa [launch_corr_symm hu hb hp P A] using!
      (((hasDerivAt_const 0 (corr u b z A K)).add (h.mul_const (corr u b z A P))).add
        (((h.pow 2).div_const 4).mul_const (corr u b z A (other K))))
  simp_rw [fun t => right (tilt K P t) t]
  have h := hasDerivAt_id' (0 : ℝ)
  simpa [tilt, launch_corr_symm hu hb hp K P, two_mul] using!
    (((single K).add (h.mul (single P))).add (((h.pow 2).div_const 4).mul (single (other K))))

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem lv_spin₁ (A B : M) : IsLinearMap ℝ (fun β => spin β A B) := by
  constructor <;> intros <;> apply Prod.ext <;>
    simp only [spin, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_left, real_inner_smul_left,
      smul_eq_mul, add_smul, mul_smul, smul_add] <;> first | module | ring1

private theorem lv_spin₂ (β : E) (B : M) : IsLinearMap ℝ (fun A => spin β A B) := by
  constructor <;> intros <;> apply Prod.ext <;>
    simp only [spin, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
      smul_eq_mul, add_smul, mul_smul, smul_add] <;> first | module | ring1

private theorem lv_spin₃ (β : E) (A : M) : IsLinearMap ℝ (spin β A) := by
  constructor <;> intros <;> apply Prod.ext <;>
    simp only [spin, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_right, real_inner_smul_right, smul_eq_mul] <;> module

private theorem lv_twist₁ (β : E) (B : M) : IsLinearMap ℝ (fun A => twist β A B) := by
  constructor <;> intros <;> apply Prod.ext <;>
    simp only [twist, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_right, real_inner_smul_right, smul_eq_mul] <;> first | module | ring1

private theorem lv_twist₂ (β : E) (A : M) : IsLinearMap ℝ (twist β A) := by
  constructor <;> intros <;> apply Prod.ext <;>
    simp only [twist, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_right, real_inner_smul_right, smul_eq_mul] <;> first | module | ring1

private theorem lv_eta₁ (B : M) : IsLinearMap ℝ (fun A => η A B) := by
  constructor <;> intros <;>
    simp only [η, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_left, real_inner_smul_left, smul_eq_mul] <;> ring

private theorem lv_eta₂ (A : M) : IsLinearMap ℝ (η A) := by
  constructor <;> intros <;>
    simp only [η, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      inner_add_right, real_inner_smul_right, smul_eq_mul] <;> ring

private theorem lv_db (b : Scalar) (z : M) : IsLinearMap ℝ (dβ b z) := by
  have hl : IsLinearMap ℝ (lift b z) := by
    constructor <;> intros <;> apply Prod.ext <;>
      simp only [lift, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        smul_eq_mul] <;> module
  constructor <;> intros <;> simp only [dβ, hl.map_add, hl.map_smul, map_add, map_smul]

private theorem lv_slot₁ (b : Scalar) (z B C D : M) :
    IsLinearMap ℝ (fun A => bare b z A B C D) := by
  constructor
  · intro X Y
    simp only [bare, (lv_db b z).map_add, (lv_twist₁ _ _).map_add,
      (lv_spin₁ _ _).map_add, (lv_spin₂ _ _).map_add, (lv_spin₃ _ _).map_add]
    rw [← (lv_eta₁ D).map_add]
    congr 1
    abel
  · intro r X
    simp only [bare, (lv_db b z).map_smul, (lv_twist₁ _ _).map_smul,
      (lv_spin₁ _ _).map_smul, (lv_spin₂ _ _).map_smul, (lv_spin₃ _ _).map_smul]
    rw [← (lv_eta₁ D).map_smul, smul_sub, smul_sub, smul_add, smul_sub]

private theorem lv_slot₂ (b : Scalar) (z A C D : M) :
    IsLinearMap ℝ (fun B => bare b z A B C D) := by
  constructor
  · intro X Y
    simp only [bare, (lv_db b z).map_add, (lv_twist₂ _ _).map_add,
      (lv_spin₁ _ _).map_add, (lv_spin₂ _ _).map_add, (lv_spin₃ _ _).map_add]
    rw [← (lv_eta₁ D).map_add]
    congr 1
    abel
  · intro r X
    simp only [bare, (lv_db b z).map_smul, (lv_twist₂ _ _).map_smul,
      (lv_spin₁ _ _).map_smul, (lv_spin₂ _ _).map_smul, (lv_spin₃ _ _).map_smul]
    rw [← (lv_eta₁ D).map_smul, smul_sub, smul_sub, smul_add, smul_sub]

private theorem lv_slot₃ (b : Scalar) (z A B D : M) :
    IsLinearMap ℝ (fun C => bare b z A B C D) := by
  constructor
  · intro X Y
    simp only [bare, (lv_spin₃ _ _).map_add]
    rw [← (lv_eta₁ D).map_add]
    congr 1
    abel
  · intro r X
    simp only [bare, (lv_spin₃ _ _).map_smul]
    rw [← (lv_eta₁ D).map_smul, smul_sub, smul_sub, smul_add, smul_sub]

private def lv_clm {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : M → F} (h : IsLinearMap ℝ f) : M →L[ℝ] F :=
  (h.mk' f).toContinuousLinearMap

private theorem lv_deriv₂ {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (g : M → M → F) (hg : ∀ B, IsLinearMap ℝ (fun A => g A B))
    (hg' : ∀ A, IsLinearMap ℝ (g A)) {A B : ℝ → M} {a b : M}
    (ha : HasDerivAt A a 0) (hb : HasDerivAt B b 0) :
    HasDerivAt (fun t => g (A t) (B t)) (g a (B 0) + g (A 0) b) 0 := by
  have h : IsLinearMap ℝ (fun X => lv_clm (hg' X)) := by
    constructor
    · intro X Y; exact ContinuousLinearMap.ext (fun Z => (hg Z).map_add X Y)
    · intro r X; exact ContinuousLinearMap.ext (fun Z => (hg Z).map_smul r X)
  exact ((lv_clm h).hasFDerivAt.comp_hasDerivAt 0 ha).clm_apply hb

private theorem lv_deriv₄ (b : Scalar) (z : M) {A B C D : ℝ → M} {a b' c d : M}
    (ha : HasDerivAt A a 0) (hb : HasDerivAt B b' 0)
    (hc : HasDerivAt C c 0) (hd : HasDerivAt D d 0) :
    HasDerivAt (fun t => bare b z (A t) (B t) (C t) (D t))
      (bare b z a (B 0) (C 0) (D 0) + bare b z (A 0) b' (C 0) (D 0) +
       bare b z (A 0) (B 0) c (D 0) + bare b z (A 0) (B 0) (C 0) d) 0 := by
  have h (X Y Z : M) : IsLinearMap ℝ (bare b z X Y Z) := lv_eta₂ _
  have hf (X Y : M) : IsLinearMap ℝ (fun Z => lv_clm (h X Y Z)) := by
    constructor
    · intro U V; exact ContinuousLinearMap.ext (fun W => (lv_slot₃ b z X Y W).map_add U V)
    · intro r U; exact ContinuousLinearMap.ext (fun W => (lv_slot₃ b z X Y W).map_smul r U)
  let g (X Y : M) := lv_clm (hf X Y)
  have hg (Y : M) : IsLinearMap ℝ (fun X => g X Y) := by
    constructor
    · intro U V; exact ContinuousLinearMap.ext fun Z =>
        ContinuousLinearMap.ext fun W => (lv_slot₁ b z Y Z W).map_add U V
    · intro r U; exact ContinuousLinearMap.ext fun Z =>
        ContinuousLinearMap.ext fun W => (lv_slot₁ b z Y Z W).map_smul r U
  have hg' (X : M) : IsLinearMap ℝ (g X) := by
    constructor
    · intro U V; exact ContinuousLinearMap.ext fun Z =>
        ContinuousLinearMap.ext fun W => (lv_slot₂ b z X Z W).map_add U V
    · intro r U; exact ContinuousLinearMap.ext fun Z =>
        ContinuousLinearMap.ext fun W => (lv_slot₂ b z X Z W).map_smul r U
  exact ((lv_deriv₂ g hg hg' ha hb).clm_apply hc).clm_apply hd

theorem launch_first (b : Scalar) (z K P Q : M) :
    HasDerivAt (traceAt (bare b z) K P Q) (first (bare b z) K P Q) 0 := by
  have hw : HasDerivAt (tilt K P) P 0 := by
    have ht := hasDerivAt_id' (0 : ℝ)
    simpa [tilt] using! (((hasDerivAt_const (0 : ℝ) K).add (ht.smul_const P)).add
      (((ht.pow 2).div_const 4).smul_const (other K)))
  have hy : HasDerivAt (side K P) ((1/2 : ℝ) • other K) 0 := by
    simpa [side] using! ((hasDerivAt_const (0 : ℝ) P).add
      (((hasDerivAt_id' (0 : ℝ)).div_const 2).smul_const (other K)))
  have hq := hasDerivAt_const (0 : ℝ) Q
  have dy := lv_deriv₄ b z hy hw hw hy
  have dq := lv_deriv₄ b z hq hw hw hq
  have w0 : tilt K P 0 = K := by simp [tilt]
  have y0 : side K P 0 = P := by simp [side]
  have d := dy.add dq
  have h4 (X Y Z : M) : IsLinearMap ℝ (bare b z X Y Z) := lv_eta₂ _
  simp only [w0, y0, (lv_slot₁ _ _ _ _ _).map_smul, (h4 _ _ _).map_smul,
    smul_eq_mul] at d
  have hz₁ : bare b z 0 K K Q = 0 := map_zero (lv_clm (lv_slot₁ b z K K Q))
  have hz₄ : bare b z Q K K 0 = 0 := map_zero (lv_clm (h4 Q K K))
  rw [hz₁, hz₄] at d
  apply d.congr_deriv
  unfold first
  ring

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem launchTest_tilt {K : M} {P Q : E} (hk : K.1 = 1) (hF : Triad K.2 P Q) (t : ℝ) :
    let W := tilt K (0,P) t
    let Y := side K (0,P) t
    W ≠ 0 ∧ η W W = 0 ∧ η Y W = 0 ∧ η (0,Q) W = 0 ∧
      η Y Y = 1 ∧ η (0,Q) (0,Q) = 1 ∧ η Y (0,Q) = 0 := by
  obtain ⟨hn, hp, hq, hnp, hnq, hpq, _⟩ := hF
  have hpn := (real_inner_comm K.2 P).trans hnp
  have hqn := (real_inner_comm K.2 Q).trans hnq
  have hqp := (real_inner_comm P Q).trans hpq
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    have h0 := congrArg Prod.fst h
    simp [tilt, other, hk] at h0
    nlinarith only [h0, sq_nonneg t]
  all_goals
    simp only [tilt, side, other, η, hk, Prod.smul_fst, Prod.smul_snd, Prod.fst_add, Prod.snd_add,
      smul_eq_mul, inner_neg_left, inner_neg_right, inner_add_left, inner_add_right, real_inner_smul_left,
      real_inner_smul_right, hn, hp, hq, hnp, hnq, hpq, hpn, hqn, hqp]
    ring

private theorem launchTest_sym (A B : M) : η A B = η B A := by
  rw [η, η, mul_comm, real_inner_comm]

private theorem launchTest_null {K P Q : M} (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z)
    (hp : 0 < u z) (hK : η K K = 0) (hP : η P K = 0) (hQ : η Q K = 0) :
    curv u b z P K K Q = bare b z P K K Q + corr u b z K K * η P Q := by
  rw [launch_conformal hu hb hp, launchTest_sym K Q, hK, hP, hQ]
  ring

private theorem launchTest_side (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z)
    {K : M} {P Q : E} (hk : K.1 = 1) (hF : Triad K.2 P Q) (hn : NCC u b z)
    (hc : Codazzi (curv u b z) K) :
    first (bare b z) K (0,P) (0,Q) = 4 * bare b z (0,Q) (0,P) K (0,Q) := by
  have base := launchTest_tilt hk hF 0
  simp only [tilt, side, zero_pow (by decide : (2 : ℕ) ≠ 0), zero_div, zero_smul, add_zero] at base
  obtain ⟨_, hK, hP, hQ, hPP, hQQ, hPQ⟩ := base
  have h₁ := hc (0,P) K (0,P) hP hK hP
  have h₂ := hc (0,Q) K (0,Q) hQ hK hQ
  have h₃ := hc (0,Q) (0,P) (0,Q) hQ hP hQ
  rw [launchTest_null hu hb hp hK hP hP, hPP, mul_one] at h₁
  rw [launchTest_null hu hb hp hK hQ hQ, hQQ, mul_one] at h₂
  rw [launch_conformal hu hb hp, hPQ, hQQ, hP, hQ] at h₃
  let f := fun t => traceAt (bare b z) K (0,P) (0,Q) t +
    2 * corr u b z (tilt K (0,P) t) (tilt K (0,P) t)
  have hz : f 0 = 0 := by
    simp only [f, traceAt, tilt, side, zero_pow (by decide : (2 : ℕ) ≠ 0), zero_div, zero_smul, add_zero]
    linarith only [h₁, h₂]
  have hm : IsLocalMin f 0 := by
    filter_upwards with t
    change f 0 ≤ f t
    rw [hz]
    obtain ⟨hW0, hW, hY, hZ, hYY, hZZ, hYZ⟩ := launchTest_tilt hk hF t
    have h := hn _ _ _ hW0 hW hY hZ hYY hZZ hYZ
    rw [launchTest_null hu hb hp hW hY hY, launchTest_null hu hb hp hW hZ hZ, hYY, hZZ] at h
    dsimp only [f, traceAt]
    linarith only [h]
  have hd := hm.hasDerivAt_eq_zero ((launch_first b z K (0,P) (0,Q)).add
    ((launch_corr_tilt hu hb hp K (0,P)).const_mul 2))
  linarith only [hd, h₃]

theorem launch_test (hu : ContDiffAt ℝ 2 u z) (hb : ContDiffAt ℝ 2 b z) (hp : 0 < u z)
    {K : M} {P Q : E} (hk : K.1 = 1) (hF : Triad K.2 P Q) (hn : NCC u b z)
    (hc : Codazzi (curv u b z) K) : Test (bare b z) K (0,P) (0,Q) := by
  have base := launchTest_tilt hk hF 0
  simp only [tilt, side, zero_pow (by decide : (2 : ℕ) ≠ 0), zero_div, zero_smul, add_zero] at base
  obtain ⟨_, hK, hP, hQ, hPP, hQQ, hPQ⟩ := base
  refine ⟨?_, ?_, launchTest_side hu hb hp hk hF hn hc, launchTest_side hu hb hp hk ?_ hn hc⟩
  · have h₁ := hc (0,P) K (0,P) hP hK hP
    have h₂ := hc (0,Q) K (0,Q) hQ hK hQ
    rw [launchTest_null hu hb hp hK hP hP, hPP] at h₁
    rw [launchTest_null hu hb hp hK hQ hQ, hQQ] at h₂
    exact add_right_cancel (h₁.trans h₂.symm)
  · have h₁ := hc (0,P) K (0,Q) hP hK hQ
    rwa [launchTest_null hu hb hp hK hP hQ, hPQ, mul_zero, add_zero] at h₁
  · obtain ⟨h₀, h₁, h₂, h₃, h₄, h₅, hr⟩ := hF
    refine ⟨h₀, h₂, h₁, h₄, h₃, (real_inner_comm P Q).trans h₅, fun y => ?_⟩
    exact (hr y).trans (add_right_comm _ _ _)

end

theorem launch_electric {K : M} {P Q y : E} (hk : K.1 = 1) (hF : Triad K.2 P Q)
    (hy : Off y) : ¬ Test (electric y) K (0,P) (0,Q) := by
  intro ht
  rcases ht with ⟨hd, hc, hl, hr⟩
  simp [first, electric, other, hk, inner_sub_right, inner_add_right] at hd hc hl hr
  obtain ⟨_, _, _, _, _, _, he⟩ := hF
  have hn (a : E) (ha : inner ℝ a P ^ 2 + inner ℝ a Q ^ 2 = 0) :
      inner ℝ a P = 0 ∧ inner ℝ a Q = 0 := by
    constructor <;> nlinarith only [ha, sq_nonneg (inner ℝ a P), sq_nonneg (inner ℝ a Q)]
  have eq (a : E) (hp : inner ℝ a P = 0) (hq : inner ℝ a Q = 0) : a = inner ℝ a K.2 • K.2 := by
    simpa [real_inner_comm a K.2, real_inner_comm a P, real_inner_comm a Q, hp, hq] using he a
  have hax : axis ≠ 0 := by
    intro h
    have heq := congrArg (fun v : E => v 0) h
    simp [axis] at heq
  have hy0 : y ≠ 0 := by
    intro h
    exact hy ⟨0, by simp [h]⟩
  have prod : (inner ℝ axis P ^ 2 + inner ℝ axis Q ^ 2) *
      (inner ℝ y P ^ 2 + inner ℝ y Q ^ 2) = 0 := by
    have h₁ : inner ℝ axis P * inner ℝ y P - inner ℝ axis Q * inner ℝ y Q = 0 := by
      linarith only [hd]
    have h₂ : inner ℝ axis P * inner ℝ y Q + inner ℝ axis Q * inner ℝ y P = 0 := by
      linarith only [hc]
    linear_combination (inner ℝ axis P * inner ℝ y P - inner ℝ axis Q * inner ℝ y Q) * h₁ +
      (inner ℝ axis P * inner ℝ y Q + inner ℝ axis Q * inner ℝ y P) * h₂
  have cancel {a b : ℝ} (ha : a ≠ 0) (h : a * b = 0) : b = 0 := (mul_eq_zero.mp h).resolve_left ha
  have both : (axis = inner ℝ axis K.2 • K.2) ∧ (y = inner ℝ y K.2 • K.2) := by
    rcases mul_eq_zero.mp prod with h | h
    · obtain ⟨hP, hQ⟩ := hn _ h
      have hA := eq _ hP hQ
      have hne : inner ℝ axis K.2 ≠ 0 := fun h0 => hax (by simpa [h0] using hA)
      rw [hP] at hl
      rw [hQ] at hr
      refine ⟨hA, eq _ (cancel hne ?_) (cancel hne ?_)⟩
      · linarith only [hl]
      · linarith only [hr]
    · obtain ⟨hP, hQ⟩ := hn _ h
      have hY := eq _ hP hQ
      have hne : inner ℝ y K.2 ≠ 0 := fun h0 => hy0 (by simpa [h0] using hY)
      rw [hP] at hl
      rw [hQ] at hr
      refine ⟨eq _ (cancel hne ?_) (cancel hne ?_), hY⟩
      · linarith only [hl]
      · linarith only [hr]
  have hne : inner ℝ axis K.2 ≠ 0 := fun h0 => hax (by simpa [h0] using both.1)
  apply hy
  refine ⟨inner ℝ y K.2 / inner ℝ axis K.2, ?_⟩
  calc
    y = inner ℝ y K.2 • K.2 := both.2
    _ = (inner ℝ y K.2 / inner ℝ axis K.2) • (inner ℝ axis K.2 • K.2) := by
      rw [smul_smul, div_mul_cancel₀ _ hne]
    _ = _ := congrArg ((inner ℝ y K.2 / inner ℝ axis K.2) • ·) both.1.symm

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

theorem launch_test_limit {r : ℕ → ℝ} {R : ℕ → Four} {S : Four}
    {K P Q : ℕ → M} {k p q : M} (hc : Converges r R S)
    (hk : Tendsto K atTop (𝓝 k)) (hp : Tendsto P atTop (𝓝 p)) (hq : Tendsto Q atTop (𝓝 q))
    (ht : ∀ᶠ i in atTop, Test (R i) (K i) (P i) (Q i)) : Test S k p q := by
  have H {A B C D : ℕ → M} {a b c d : M} := hc A B C D a b c d
  have ho : Tendsto (fun i => other (K i)) atTop (𝓝 (other k)) := by
    have h : Continuous other := by unfold other; fun_prop
    exact (h.tendsto _).comp hk
  have hf {A B : ℕ → M} {a b : M} (ha : Tendsto A atTop (𝓝 a))
      (hb : Tendsto B atTop (𝓝 b)) :
      Tendsto (fun i => r i * first (R i) (K i) (A i) (B i)) atTop (𝓝 (first S k a b)) := by
    simp only [first, mul_add, ← mul_div_assoc]
    exact (H ho hk hk ha).div_const 2
      |>.add (H ha ha hk ha)
      |>.add (H ha hk ha ha)
      |>.add ((H ha hk hk ho).div_const 2)
      |>.add (H hb ha hk hb)
      |>.add (H hb hk ha hb)
  constructor
  · refine tendsto_nhds_unique_of_eventuallyEq (H hp hk hk hp)
      (H hq hk hk hq) ?_
    filter_upwards [ht] with i hi using congrArg (r i * ·) hi.diag
  · refine tendsto_nhds_unique_of_eventuallyEq (H hp hk hk hq)
      tendsto_const_nhds ?_
    filter_upwards [ht] with i hi
    simp only [hi.cross, mul_zero]
  · refine tendsto_nhds_unique_of_eventuallyEq (hf hp hq)
      ((H hq hp hk hq).const_mul 4) ?_
    filter_upwards [ht] with i hi
    rw [hi.left, mul_left_comm]
  · refine tendsto_nhds_unique_of_eventuallyEq (hf hq hp)
      ((H hp hq hk hp).const_mul 4) ?_
    filter_upwards [ht] with i hi
    rw [hi.right, mul_left_comm]

private theorem launchCurv_smul_spin (r : ℝ) (β : E) (A B : M) :
    r • spin β A B = spin (r • β) A B := by
  apply Prod.ext
  · simp only [spin, Prod.smul_fst, smul_eq_mul, real_inner_smul_left, inner_add_left]
    ring
  · simp only [spin, Prod.smul_snd, real_inner_smul_left]
    module

private theorem launchCurv_smul_eta (r : ℝ) (A B : M) :
    r * η A B = η (r • A) B := by
  simp only [η, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, real_inner_smul_left]
  ring

private theorem launchCurv_electric (y : E) (A B C D : M) :
    η (spin (A.1 • y) B C - spin (B.1 • y) A C) D = electric y A B C D := by
  simp only [η, spin, electric, Prod.fst_sub, Prod.snd_sub, inner_sub_left,
    inner_sub_right, inner_add_left, real_inner_smul_left, real_inner_smul_right]
  ring

private theorem launchCurv_spin_limit {v : ℕ → E} {A B : ℕ → M} {w : E} {a b : M}
    (hv : Tendsto v atTop (𝓝 w)) (ha : Tendsto A atTop (𝓝 a)) (hb : Tendsto B atTop (𝓝 b)) :
    Tendsto (fun i => spin (v i) (A i) (B i)) atTop (𝓝 (spin w a b)) := by
  have haxis : Tendsto (fun _ : ℕ => axis) atTop (𝓝 axis) := tendsto_const_nhds
  have hhalf : Tendsto (fun _ : ℕ => (1/2 : ℝ)) atTop (𝓝 (1/2 : ℝ)) := tendsto_const_nhds
  have hA := (continuous_snd.tendsto a).comp ha
  have hB := (continuous_snd.tendsto b).comp hb
  have hS := hhalf.smul (((hv.inner (𝕜 := ℝ) hA).smul haxis).add
    ((haxis.inner (𝕜 := ℝ) hA).smul hv))
  have hW := hhalf.smul (((haxis.inner (𝕜 := ℝ) hB).smul hv).sub
    ((hv.inner (𝕜 := ℝ) hB).smul haxis))
  exact (hS.inner (𝕜 := ℝ) hB).prodMk_nhds
    ((((continuous_fst.tendsto a).comp ha).smul hW).add
      (((continuous_fst.tendsto b).comp hb).smul hS))

theorem launch_curv_limit {Z : ℕ → M} {r : ℕ → ℝ} {y : E}
    (hβ : Tendsto (fun i => spaceGrad b (Z i)) atTop (𝓝 0))
    (hr : Tendsto (fun i => r i • spaceGrad b (Z i)) atTop (𝓝 0))
    (hd : ∀ (A : ℕ → M) (a : M), Tendsto A atTop (𝓝 a) →
      Tendsto (fun i => r i • dβ b (Z i) (A i)) atTop (𝓝 (a.1 • y))) :
    Converges r (fun i => bare b (Z i)) (electric y) := by
  intro A B C D a b' c d ha hb hc hd'
  have ht : Tendsto (fun i => twist (spaceGrad b (Z i)) (A i) (B i)) atTop
      (𝓝 (twist 0 a b')) := by
    have h : Continuous (fun p : E × M × M => twist p.1 p.2.1 p.2.2) := by
      unfold twist
      fun_prop
    exact (h.tendsto (0, a, b')).comp (hβ.prodMk_nhds (ha.prodMk_nhds hb))
  have h₁ := (launchCurv_spin_limit (hd A a ha) hb hc).sub
    (launchCurv_spin_limit (hd B b' hb) ha hc)
  have h₂ := h₁.add (launchCurv_spin_limit hr ha (launchCurv_spin_limit hβ hb hc))
  have h₃ := h₂.sub (launchCurv_spin_limit hr hb (launchCurv_spin_limit hβ ha hc))
  have h₄ := h₃.sub (launchCurv_spin_limit hr ht hc)
  have hη : Continuous (fun p : M × M => η p.1 p.2) := by unfold η; fun_prop
  have h₅ := (hη.tendsto _).comp (h₄.prodMk_nhds hd')
  have hzero (X Y : M) : spin 0 X Y = 0 := by simp [spin]
  simpa only [Function.comp_def, hzero, add_zero, sub_zero, launchCurv_electric,
    bare, launchCurv_smul_eta, smul_sub, smul_add, launchCurv_smul_spin] using h₅

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

private theorem pgLaunchTime (hV : ContDiff ℝ 2 V) (hzero : V 0 = 0)
    {t : ℝ} (ht : 0 < t) (hon : V t ≠ 0) :
    ∃ s ∈ Icc 0 t, deriv V s ≠ 0 ∧ |V s / deriv V s| ≤ t := by
  have hc := hV.continuous
  obtain ⟨a,ha,hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr ht.le) hc.abs.continuousOn
  have hma : |V t| ≤ |V a| := hmax (right_mem_Icc.mpr ht.le)
  have hva : V a ≠ 0 := abs_pos.mp ((abs_pos.mpr hon).trans_le hma)
  have hapos : 0 < a := lt_of_le_of_ne ha.1 (fun h => hva (h ▸ hzero))
  obtain ⟨s,hs,he⟩ := exists_hasDerivAt_eq_slope V (deriv V) hapos hc.continuousOn
    (fun x _ => (hV.differentiable (by norm_num) x).hasDerivAt)
  rw [hzero,sub_zero,sub_zero] at he
  have hs' : s ∈ Icc 0 t := ⟨hs.1.le,hs.2.le.trans ha.2⟩
  refine ⟨s,hs',he.symm ▸ div_ne_zero hva hapos.ne',?_⟩
  rw [he,div_div_eq_mul_div,abs_div,abs_mul,abs_of_pos hapos]
  apply le_trans _ ha.2
  rw [div_le_iff₀ (abs_pos.mpr hva),mul_comm a]
  exact mul_le_mul_of_nonneg_right (hmax hs') hapos.le

theorem launch_times (hV : ContDiff ℝ 2 V) (hzero : V 0 = 0)
    (hon : ∃ᶠ t in 𝓝[>] (0 : ℝ), V t ≠ 0) :
    ∃ t : ℕ → ℝ, Tendsto t atTop (𝓝 0) ∧ (∀ i, deriv V (t i) ≠ 0) ∧
      Tendsto (fun i => V (t i) / deriv V (t i)) atTop (𝓝 0) := by
  obtain ⟨r,hr,hne⟩ := exists_seq_forall_of_frequently (hon.and_eventually self_mem_nhdsWithin)
  choose t ht hd hq using fun i => pgLaunchTime hV hzero (show 0 < r i from (hne i).2) (hne i).1
  have hr' := hr.mono_right nhdsWithin_le_nhds
  refine ⟨t,tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hr'
    (fun i => (ht i).1) (fun i => (ht i).2),hd,?_⟩
  apply (tendsto_zero_iff_abs_tendsto_zero _).mpr
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hr' (fun i => abs_nonneg _) hq

open Real in
private theorem pgLaunchRatio (a b : ℝ) (hb : 0 < b) :
    (tanh (a + b) - tanh (a - b)) / (2 * tanh b) =
      cosh b ^ 2 / (sinh a ^ 2 + cosh b ^ 2) := by
  have hc := cosh_pos b
  have hs := sinh_pos_iff.mpr hb
  have hp := cosh_pos (a + b)
  have hm := cosh_pos (a - b)
  have hprod : cosh (a + b) * cosh (a - b) = sinh a ^ 2 + cosh b ^ 2 := by
    rw [cosh_add, cosh_sub, ← sq_sub_sq, mul_pow, mul_pow, cosh_sq a, cosh_sq b]
    ring
  rw [tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh,
    div_sub_div _ _ hp.ne' hm.ne', ← sinh_sub,
    show a + b - (a - b) = 2*b by ring, sinh_two_mul, ← hprod]
  field_simp


private theorem pgLaunchRadial {F : ℝ → ℝ} (hF : ContDiff ℝ 2 F) {x y : E}
    (hne : x-y ≠ 0) (v : ℝ) :
    gradient (fun t => v * F ‖t-y‖) x = v • ((deriv F ‖x-y‖ / ‖x-y‖) • (x-y)) := by
  have hr := norm_pos_iff.mpr hne
  have hn := (((hasFDerivAt_id (𝕜 := ℝ) x).sub_const y).norm_sq).sqrt
    (show ‖x-y‖^2 ≠ 0 by positivity)
  simp only [id_eq,Real.sqrt_sq (norm_nonneg _)] at hn
  have hf := ((hF.differentiable (by norm_num) ‖x-y‖).hasDerivAt.comp_hasFDerivAt x hn).const_mul v
  simp only [Function.comp_apply] at hf
  apply ext_inner_right ℝ
  intro a
  rw [gradient,InnerProductSpace.toDual_symm_apply,hf.fderiv]
  simp [real_inner_smul_left,inner_sub_left]
  left
  ring

open Real in
theorem launch_profile (hσ : 0 < σ) (hR : 0 < R) (hV : ContDiff ℝ 2 V)
    (hX : ContDiff ℝ 2 X) (hoff : Off z.2) :
    ∃ G : M → E, Off (G z) ∧ ContDiffAt ℝ 1 G z ∧
      ∀ᶠ w in 𝓝 z, ContDiffAt ℝ 2 (wall σ R V X) w ∧
        spaceGrad (wall σ R V X) w = V w.1 • G w := by
  let B := cosh (σ*R)^2
  have hB : 0 < B := by unfold B; positivity
  let F : ℝ → ℝ := fun r => B / (sinh (σ*r)^2 + B)
  have hF : ContDiff ℝ 2 F := by
    unfold F
    exact contDiff_const.div (by fun_prop) (by intro x; positivity)
  have hFd : ContDiff ℝ 1 (deriv F) := (contDiff_succ_iff_deriv.mp
    (show ContDiff ℝ (1+1) F from hF)).2.2
  have hneg : ∀ r : ℝ, 0 < r → deriv F r < 0 := by
    intro r hr
    have hs := sinh_pos_iff.mpr (mul_pos hσ hr)
    have hh := ((((hasDerivAt_id' r).const_mul σ).sinh).pow 2).add_const B
    refine ((hasDerivAt_const r B).div hh (by dsimp; positivity)).deriv.trans_lt ?_
    simp only [Pi.pow_apply,zero_mul,zero_sub,Nat.cast_ofNat,show 2-1=(1:ℕ) by decide,pow_one]
    exact div_neg_of_neg_of_pos (neg_neg_of_pos (by positivity)) (by positivity)
  let D := fun w : M => w.2 - X w.1 • axis
  have hD : ContDiff ℝ 2 D := by unfold D; fun_prop
  have heq : wall σ R V X = fun w => V w.1 * F ‖D w‖ := by
    funext w
    unfold wall
    dsimp only
    rw [mul_add,mul_sub,pgLaunchRatio _ _ (mul_pos hσ hR)]
  have hne : D z ≠ 0 := sub_ne_zero.mpr (fun he => hoff ⟨_,he⟩)
  have hr := norm_pos_iff.mpr hne
  let G := fun w : M => (deriv F ‖D w‖ / ‖D w‖) • D w
  refine ⟨G,?_,?_,?_⟩
  · rintro ⟨r,he⟩
    let d := deriv F ‖D z‖ / ‖D z‖
    have hd : d ≠ 0 := (div_neg_of_neg_of_pos (hneg _ hr) hr).ne
    have haxis : D z = (d⁻¹*r) • axis := by
      rw [mul_smul,← he]
      exact (inv_smul_smul₀ hd (D z)).symm
    exact hoff ⟨d⁻¹*r + X z.1, by rw [add_smul,← haxis]; exact (sub_add_cancel _ _).symm⟩
  · have hd := (hD.of_le (m := 1) (by norm_num)).contDiffAt (x := z)
    have hn := hd.norm ℝ hne
    exact ((hFd.contDiffAt.comp z hn).div hn hr.ne').smul hd
  · filter_upwards [hD.continuous.continuousAt.eventually_ne hne] with w hw
    rw [heq]
    constructor
    · exact (hV.contDiffAt.comp w contDiffAt_fst).mul
        (hF.contDiffAt.comp w (hD.contDiffAt.norm ℝ hw))
    · exact pgLaunchRadial hF (x := w.2) (y := X w.1 • axis) hw (V w.1)

end

section
variable {u b : Scalar} {z : M} {x : E → E} {k : E → M} {p q : E → E}
  {σ R : ℝ} {V X : ℝ → ℝ}

theorem launch_cut (h : Sheet u b x k p q) :
    ∃ᶠ s in 𝓝 (0 : E), s 0 = 0 ∧ Off (x s) := by
  by_contra hcut
  have hn : ∀ᶠ s in 𝓝 (0 : E), ¬ (s 0 = 0 ∧ Off (x s)) := not_frequently.mp hcut
  obtain ⟨hx, _, _, _, _, htri, hrange, _⟩ := h.self_of_nhds
  have haxis : inner ℝ axis axis = 1 := by simp [axis]
  have line (y : E) (hy : inner ℝ (k 0).2 y = 0) : ∃ c : ℝ, y = c • axis := by
    obtain ⟨a, ha⟩ := (hrange (0,y)).mp (by simp [η]; exact (real_inner_comm _ _).trans hy)
    have ha0 : a 0 = 0 := congrArg Prod.fst ha
    have hax : fderiv ℝ x 0 a = y := by simpa [J, ha0] using congrArg Prod.snd ha
    have hv : HasDerivAt (fun t : ℝ => t • a) a 0 := by
      simpa using (hasDerivAt_id' (0 : ℝ)).smul_const a
    have hdx : HasFDerivAt x (fderiv ℝ x 0) ((0 : ℝ) • a) := by
      rw [zero_smul]
      exact (hx.differentiableAt (by norm_num)).hasFDerivAt
    have hpath := hdx.comp_hasDerivAt 0 hv
    rw [hax] at hpath
    have hproj := (HasDerivAt.inner ℝ (hasDerivAt_const (0 : ℝ) axis) hpath).smul_const axis
    refine ⟨_, hpath.unique (hproj.congr_of_eventuallyEq ?_)⟩
    have ht : Tendsto (fun t : ℝ => t • a) (𝓝 0) (𝓝 0) := by
      simpa using hv.continuousAt.tendsto
    filter_upwards [ht.eventually hn] with t ht'
    obtain ⟨c, hc⟩ : ∃ c : ℝ, x (t • a) = c • axis := by
      by_contra ho
      exact ht' ⟨by simp [ha0], ho⟩
    simp only [Function.comp_apply, hc, real_inner_smul_right, haxis, mul_one]
  obtain ⟨_, hp, hq, hnp, hnq, hpq, _⟩ := htri
  obtain ⟨r, er⟩ := line (p 0) hnp
  obtain ⟨s, es⟩ := line (q 0) hnq
  simp only [er, es, real_inner_smul_left, real_inner_smul_right, haxis, mul_one] at hp hq hpq
  rcases mul_eq_zero.mp hpq with h' | h' <;> simp [h'] at hp hq

theorem launch_jet {G : M → E} {Z : ℕ → M} (hZ : Tendsto Z atTop (𝓝 z))
    (hb : ContDiffAt ℝ 2 b z) (hV : ContDiff ℝ 2 V) (hzero : V z.1 = 0)
    (hd : ∀ i, deriv V (Z i).1 ≠ 0)
    (hr : Tendsto (fun i => V (Z i).1 / deriv V (Z i).1) atTop (𝓝 0))
    (hG : ContDiffAt ℝ 1 G z) (he : ∀ᶠ w in 𝓝 z, spaceGrad b w = V w.1 • G w) :
    let r := fun i => (deriv V (Z i).1)⁻¹
    Tendsto (fun i => spaceGrad b (Z i)) atTop (𝓝 0) ∧
    Tendsto (fun i => r i • spaceGrad b (Z i)) atTop (𝓝 0) ∧
    ∀ (A : ℕ → M) (a : M), Tendsto A atTop (𝓝 a) →
      Tendsto (fun i => r i • dβ b (Z i) (A i)) atTop (𝓝 (a.1 • G z)) := by
  intro r
  have hVG : Tendsto (fun i => V (Z i).1) atTop (𝓝 0) := by
    simpa only [hzero, Function.comp_def] using (hV.continuous.tendsto z.1).comp hZ.fst_nhds
  have hGZ : Tendsto (fun i => G (Z i)) atTop (𝓝 (G z)) := hG.continuousAt.tendsto.comp hZ
  refine ⟨?_, ?_, ?_⟩
  · have ht := hVG.smul hGZ
    rw [zero_smul] at ht
    apply ht.congr'
    filter_upwards [hZ.eventually he] with i hi using hi.symm
  · have ht := hr.smul hGZ
    rw [zero_smul] at ht
    apply ht.congr'
    filter_upwards [hZ.eventually he] with i hi
    rw [hi, smul_smul, div_eq_mul_inv, mul_comm]
  intro A a hA
  have hl : Tendsto (fun i => lift b (Z i) (A i)) atTop (𝓝 (lift b z a)) :=
    hA.fst_nhds.prodMk_nhds (hA.snd_nhds.add ((hA.fst_nhds.mul (hb.continuousAt.tendsto.comp hZ)).smul
      (tendsto_const_nhds (x := axis))))
  have happ : Continuous (fun t : (M →L[ℝ] E) × M => t.1 t.2) := by fun_prop
  have hf : Tendsto (fun i => fderiv ℝ G (Z i) (lift b (Z i) (A i))) atTop
      (𝓝 (fderiv ℝ G z (lift b z a))) :=
    (happ.tendsto _).comp ((((hG.continuousAt_fderiv one_ne_zero).tendsto.comp hZ)).prodMk_nhds hl)
  have ht := (hr.smul hf).add (hA.fst_nhds.smul hGZ)
  rw [zero_smul, zero_add] at ht
  apply ht.congr'
  filter_upwards [hZ.eventually (eventually_eventually_nhds.mpr he),
    hZ.eventually (hG.eventually (by simp))] with i hi hGi
  have heq : spaceGrad b =ᶠ[𝓝 (Z i)] (V ∘ Prod.fst : M → ℝ) • G := hi
  have hdV := hV.differentiable (by norm_num) (Z i).1
  have hdW : DifferentiableAt ℝ (V ∘ Prod.fst) (Z i) := hdV.comp _ differentiableAt_fst
  unfold dβ
  rw [heq.fderiv_eq, fderiv_smul hdW (hGi.differentiableAt one_ne_zero),
    add_apply, smul_apply,
    ContinuousLinearMap.smulRight_apply, fderiv_comp _ hdV differentiableAt_fst,
    fderiv_fst, ContinuousLinearMap.comp_apply, 
    smul_add, smul_smul, smul_smul]
  have hdA : fderiv ℝ V (Z i).1 (ContinuousLinearMap.fst ℝ ℝ E (lift b (Z i) (A i))) = (A i).1 * deriv V (Z i).1 := by
    change fderiv ℝ V (Z i).1 (A i).1 = _
    simpa only [smul_eq_mul, mul_one, deriv] using
      (fderiv ℝ V (Z i).1).map_smul (A i).1 (1 : ℝ)
  rw [hdA, mul_comm (A i).1, ← mul_assoc, show r i * deriv V (Z i).1 = 1 from inv_mul_cancel₀ (hd i), one_mul]
  simp only [r, Function.comp_apply, div_eq_mul_inv, mul_comm]

end

theorem no_launch_sheet {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R)
    {V X : ℝ → ℝ} (hV : ContDiff ℝ 2 V) (hX : ContDiff ℝ 2 X)
    (hzero : V 0 = 0) (hon : ∃ᶠ t in 𝓝[>] (0 : ℝ), V t ≠ 0)
    {u : Scalar} {x : E → E} {k : E → M} {p q : E → E}
    (hu : ∀ᶠ z in 𝓝 (chart x 0), ContDiffAt ℝ 2 u z ∧ 0 < u z)
    (hn : ∀ᶠ s in 𝓝 (0 : E), NCC u (wall σ R V X) (chart x s)) :
    ¬ Sheet u (wall σ R V X) x k p q := by
  intro h
  have hcut := launch_cut h
  have hc := launch_codazzi h
  unfold Sheet at h
  have hchart : ∀ s, ContDiffAt ℝ 2 x s → ContinuousAt (chart x) s := by
    intro s hx
    have hx' := hx.continuousAt
    unfold chart
    fun_prop
  have hu' := (hchart 0 h.self_of_nhds.1).tendsto.eventually hu
  obtain ⟨s, ⟨hs0, hoff⟩, hs⟩ :=
    (hcut.and_eventually (h.and (hc.and (hn.and hu'))).eventually_nhds).exists
  obtain ⟨hx, hk, hp, hq, hk1, hF, _⟩ := hs.self_of_nhds.1
  obtain ⟨G, hOff, hG, he⟩ := launch_profile (z := chart x s) hσ hR hV hX hoff
  obtain ⟨t, ht, hd, hr⟩ := launch_times hV hzero hon
  let S := fun i => s + t i • axis
  have hS : Tendsto S atTop (𝓝 s) := by
    simpa [S] using (tendsto_const_nhds (x := s) (f := atTop)).add
      (ht.smul (tendsto_const_nhds (x := axis)))
  have hZ := (hchart s hx).tendsto.comp hS
  have htime (i : ℕ) : (chart x (S i)).1 = t i := by simp [chart, S, hs0, axis]
  obtain ⟨hβ, hβ', hdβ⟩ := launch_jet (Z := fun i => chart x (S i)) hZ he.self_of_nhds.1 hV
    (by simpa [chart, hs0] using hzero) (by simpa only [htime] using hd)
    (by simpa only [htime] using hr) hG (he.mono fun _ hw => hw.2)
  apply launch_electric hk1 hF hOff
  apply launch_test_limit (launch_curv_limit hβ hβ' hdβ) (hk.continuousAt.tendsto.comp hS)
    (tendsto_const_nhds.prodMk_nhds (hp.tendsto.comp hS))
    (tendsto_const_nhds.prodMk_nhds (hq.tendsto.comp hS))
  filter_upwards [hS.eventually hs, hZ.eventually he] with i hi hi'
  obtain ⟨⟨_, _, _, _, hki, hFi, _⟩, hci, hni, hui, hpi⟩ := hi
  exact launch_test hui hi'.1 hpi hki hFi hni (hci hui hi'.1 hpi)

end Launch
end
