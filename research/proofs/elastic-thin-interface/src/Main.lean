import Mathlib
open MeasureTheory Set Filter Topology
namespace Bend29
noncomputable section

structure Plane where
  i : ℝ
  j : ℝ
  m : ℝ
  k : ℝ
  u : ℝ
  v : ℝ

def Plane.form (p : Plane) (x y z : ℝ) : ℝ :=
  p.i*x^2 + p.j*y^2 + 2*p.m*x*y + p.k*z^2 + p.u*x*z + p.v*y*z

def Plane.pass (p : Plane) (ρ t : ℝ) : Prop :=
  p.i ∈ Icc t (ρ+2*t) ∧ p.j ∈ Icc t (ρ+2*t) ∧ p.k ∈ Icc t (ρ+2*t) ∧
  p.form (1/2) (1/2) 1 ∈ Icc t (ρ+2*t) ∧ p.form (1/2) (1/2) (-1) ∈ Icc t (ρ+2*t)

structure Core where
  xy : Plane
  yz : Plane
  zx : Plane
  x : ℝ
  y : ℝ
  z : ℝ
  h : ℝ

def Core.pass (c : Core) : Prop :=
  c.xy.pass 1 (-4/5) ∧ c.yz.pass 1 (-4/5) ∧ c.zx.pass 1 (-4/5) ∧
  c.x^2+c.y^2+c.z^2 ≤ c.h

def Core.energy (c : Core) : ℝ :=
  4/5*c.h + c.xy.i*c.x^2 + c.yz.i*c.y^2 + c.zx.i*c.z^2 +
  2*c.xy.m*c.x*c.y + 2*c.yz.m*c.y*c.z + 2*c.zx.m*c.z*c.x

structure Layer where
  p : Plane
  x : ℝ
  y : ℝ
  b : ℝ

def dens (r f g : ℝ) := f + 9/20*r*g
def hoop (r f g : ℝ) := -4/5*f + 2/5*r*g
def Layer.strain (l : Layer) := l.x^2 + l.y^2
def Layer.energy (l : Layer) (r f g : ℝ) :=
  (8/5*f*r^2 - 2/5*g*r^3)*l.b + l.p.form l.x l.y 0 - hoop r f g*l.strain

variable {Ω : Type} [MeasurableSpace Ω]

def coreAt (μ : Measure Ω) (C : ℝ → Ω → Core) (t : ℝ) :=
  ∫ w, (C t w).energy ∂μ

def layerAt (μ : Measure Ω) (L : ℝ → Ω → Layer) (f g : ℝ → ℝ) (r : ℝ) :=
  ∫ w, (L r w).energy r (f r) (g r) ∂μ

def lo : ℝ := 899/1000
def hi : ℝ := 901/1000

def Data (μ : Measure Ω) (C : ℝ → Ω → Core) (L : ℝ → Ω → Layer) (f g : ℝ → ℝ) : Prop :=
  IntervalIntegrable g volume lo hi ∧ (∫ r in lo..hi, g r) = 1 ∧
  IntervalIntegrable (coreAt μ C) volume 0 1 ∧
  IntervalIntegrable (layerAt μ L f g) volume lo hi ∧
  (∀ t ∈ Icc (0 : ℝ) 1, (∀ w, (C t w).pass) ∧
    Integrable (fun w => (C t w).energy) μ ∧ Integrable (fun w => (C t w).h) μ ∧
    (∫ w, (C t w).h ∂μ) ≤ 2050 + 6565*t^2) ∧
  (∀ r ∈ Icc lo hi, f r ∈ Icc (0 : ℝ) 1 ∧ 0 ≤ g r ∧
    (∀ w, (L r w).p.pass (dens r (f r) (g r)) (hoop r (f r) (g r))) ∧
    Integrable (fun w => (L r w).energy r (f r) (g r)) μ ∧
    Integrable (fun w => (L r w).b) μ ∧ Integrable (fun w => (L r w).strain) μ ∧
    (∫ w, (L r w).b ∂μ) = 8000 ∧ (∫ w, (L r w).strain ∂μ) ≤ 85)

def total (μ : Measure Ω) (C : ℝ → Ω → Core) (L : ℝ → Ω → Layer) (f g : ℝ → ℝ) :=
  (∫ t in (0 : ℝ)..1, coreAt μ C t)/50 + ∫ r in lo..hi, layerAt μ L f g r

private lemma mixed {p : Plane} {ρ t : ℝ} (h : p.pass ρ t) :
    -3*ρ-4*t ≤ p.m ∧ p.m ≤ 2*ρ+t := by
  rcases h with ⟨⟨ai,bi⟩,⟨aj,bj⟩,⟨ak,bk⟩,⟨ap,bp⟩,⟨am,bm⟩⟩
  unfold Plane.form at ap bp am bm
  constructor
  · linarith only [ap,am,bi,bj,bk]
  · linarith only [bp,bm,ai,aj,ak]

private lemma pair {m M : ℝ} (l : -M ≤ m) (u : m ≤ M) (x y : ℝ) :
    2*m*x*y ≤ M*(x^2+y^2) := by
  linarith only [mul_nonneg (sub_nonneg.mpr u) (sq_nonneg (x+y)),
    mul_nonneg (show 0 ≤ M+m by linarith) (sq_nonneg (x-y))]

private lemma core_pair {p : Plane} (h : p.pass 1 (-4/5)) (x y : ℝ) :
    p.i*x^2 + 2*p.m*x*y ≤ -3/5*x^2 + 6/5*(x^2+y^2) := by
  obtain ⟨l,u⟩ := mixed h
  exact add_le_add (mul_le_mul_of_nonneg_right (by linarith only [h.1.2]) (sq_nonneg x))
    (pair (by linarith) (by linarith) x y)

private lemma core {c : Core} (h : c.pass) : c.energy ≤ 3*c.h := by
  rcases h with ⟨h1,h2,h3,h4⟩
  unfold Core.energy
  linarith only [core_pair h1 c.x c.y, core_pair h2 c.y c.z, core_pair h3 c.z c.x,
    h4, sq_nonneg c.x, sq_nonneg c.y, sq_nonneg c.z]

private lemma layer {l : Layer} {ρ q : ℝ} (h : l.p.pass ρ q)
    (a : -ρ ≤ q) (b : q ≤ ρ) :
    l.p.form l.x l.y 0 - q*l.strain ≤ 11*ρ*l.strain := by
  obtain ⟨hl,hu⟩ := mixed h
  have hp := pair (m := l.p.m) (M := 7*ρ) (by linarith) (by linarith) l.x l.y
  have hi : l.p.i - q ≤ 4*ρ := by linarith only [h.1.2,a,b]
  have hj : l.p.j - q ≤ 4*ρ := by linarith only [h.2.1.2,a,b]
  unfold Plane.form Layer.strain
  linarith only [hp, mul_le_mul_of_nonneg_right hi (sq_nonneg l.x),
    mul_le_mul_of_nonneg_right hj (sq_nonneg l.y)]

private lemma radial {r f g : ℝ} (hr : r ∈ Icc lo hi) (hf : f ∈ Icc (0 : ℝ) 1)
    (hg : 0 ≤ g) :
    (8/5*f*r^2 - 2/5*g*r^3)*8000 + 11*dens r f g*85 ≤ 12000 + (-1940)*g := by
  have h0 : 0 ≤ lo := by norm_num [lo]
  have hr2 := pow_le_pow_left₀ (h0.trans hr.1) hr.2 2
  have h2 := mul_le_mul hf.2 hr2 (sq_nonneg _) zero_le_one
  have h3 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0 hr.1 3) hg
  have h4 := mul_le_mul_of_nonneg_right hr.2 hg
  unfold dens
  unfold lo at h3
  unfold hi at h2 h4
  linarith only [h2,h3,h4,hg,hf.2]

private lemma integrate_core {μ : Measure Ω} {C : ℝ → Ω → Core}
    (hc : IntervalIntegrable (coreAt μ C) volume 0 1)
    (h : ∀ t ∈ Icc (0 : ℝ) 1, (∀ w, (C t w).pass) ∧
      Integrable (fun w => (C t w).energy) μ ∧ Integrable (fun w => (C t w).h) μ ∧
      (∫ w, (C t w).h ∂μ) ≤ 2050 + 6565*t^2) :
    (∫ t in (0 : ℝ)..1, coreAt μ C t)/50 < 260 := by
  have hi : IntervalIntegrable (fun t : ℝ => t^2) volume 0 1 :=
    (by fun_prop : Continuous (fun t : ℝ => t^2)).intervalIntegrable _ _
  have h1 : IntervalIntegrable (fun _ : ℝ => (2050 : ℝ)) volume 0 1 :=
    intervalIntegrable_const
  have bound := intervalIntegral.integral_mono_on zero_le_one hc
    ((h1.add (hi.const_mul 6565)).const_mul 3) (by
      intro t ht
      obtain ⟨hp,he,hh,hn⟩ := h t ht
      have hu := integral_mono he (hh.const_mul 3) (fun w => core (hp w))
      rw [integral_const_mul] at hu
      exact hu.trans (mul_le_mul_of_nonneg_left hn (by norm_num)))
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_add h1 (hi.const_mul 6565),
    intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
    integral_pow] at bound
  linarith

theorem thin_bend (μ : Measure Ω) (C : ℝ → Ω → Core) (L : ℝ → Ω → Layer)
    (f g : ℝ → ℝ) (h : Data μ C L f g) :
    total μ C L f g < -1600 ∧
    ∀ E K : ℕ → ℝ, Tendsto E atTop (𝓝 (total μ C L f g)) →
      (∀ᶠ n in atTop, 0 < K n ∧ K n ≤ 6/5) →
      ∀ᶠ n in atTop, E n / K n < -1200 := by
  obtain ⟨hg,one,hc,hl,hc',hl'⟩ := h
  have upper := integrate_core hc hc'
  have hab : lo ≤ hi := by norm_num [lo,hi]
  have h1 : IntervalIntegrable (fun _ : ℝ => (12000 : ℝ)) volume lo hi :=
    intervalIntegrable_const
  have bound := intervalIntegral.integral_mono_on hab hl (h1.add (hg.const_mul (-1940))) (by
    intro r hr
    obtain ⟨hf,hg0,hp,he,hb,hs,mb,ms⟩ := hl' r hr
    have hr0 : 0 ≤ r := le_trans (by norm_num [lo] : 0 ≤ lo) hr.1
    have hrg := mul_nonneg hr0 hg0
    have hq : -dens r (f r) (g r) ≤ hoop r (f r) (g r) := by
      unfold dens hoop
      linarith only [hrg,hf.1]
    have hq' : hoop r (f r) (g r) ≤ dens r (f r) (g r) := by
      unfold dens hoop
      linarith only [hrg,hf.1]
    have hd : 0 ≤ 11*dens r (f r) (g r) := by linarith
    let A := 8/5*f r*r^2 - 2/5*g r*r^3
    have ib := hb.const_mul A
    have is := hs.const_mul (11*dens r (f r) (g r))
    have hu : layerAt μ L f g r ≤ ∫ w, A*(L r w).b +
        11*dens r (f r) (g r)*(L r w).strain ∂μ := by
      apply integral_mono he (ib.add is)
      intro w
      change (L r w).energy r (f r) (g r) ≤ A*(L r w).b +
        11*dens r (f r) (g r)*(L r w).strain
      unfold Layer.energy
      rw [add_sub_assoc]
      exact add_le_add le_rfl (layer (l := L r w) (hp w) hq hq')
    rw [integral_add ib is, integral_const_mul, integral_const_mul, mb] at hu
    exact hu.trans ((add_le_add le_rfl (mul_le_mul_of_nonneg_left ms hd)).trans
      (radial hr hf hg0)))
  rw [intervalIntegral.integral_add h1 (hg.const_mul (-1940)), intervalIntegral.integral_const,
    smul_eq_mul, intervalIntegral.integral_const_mul, one] at bound
  have neg : total μ C L f g < -1600 := by
    unfold total lo hi at *
    linarith only [bound,upper]
  refine ⟨neg, ?_⟩
  intro E K hE hK
  filter_upwards [hE.eventually_lt_const neg, hK] with n en kn
  exact (div_lt_iff₀ kn.1).mpr (by linarith only [en,kn.2])

end
end Bend29
