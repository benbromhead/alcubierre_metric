import Mathlib

open Set
open scoped ContDiff
noncomputable section
namespace AxisTrace

structure Pulse (I f : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ I
  mono : Monotone I
  early : ∀ u ≤ (100 : ℝ), I u = 0
  late : ∀ u ≥ (101 : ℝ), I u = 1
  radial : ContDiff ℝ ∞ f
  range : ∀ r ≥ (0 : ℝ), f r ∈ Icc (0 : ℝ) 1
  core : ∀ r ∈ Icc (0 : ℝ) 17, f r = 1
  exterior : ∀ r ≥ (18 : ℝ), f r = 0

def bend (f : ℝ → ℝ) (r : ℝ) := (deriv f r)^2 + f r * deriv (deriv f) r

/-- Expanded geometric jets at (t, σr, 0, 0), σ = ±1 in the theorem.
The identification with the four-dimensional curvature of the shift metric
and the physical Ward identity are external. The Laplacian includes both
transverse derivatives. The time derivative of the shift is not frozen. -/
def trace (I f : ℝ → ℝ) (m l c e h d t r σ : ℝ) : ℝ :=
  let a := m * deriv I t
  let v := m * deriv (deriv I) t
  let w := m * deriv (deriv (deriv I)) t
  let j := m * deriv (deriv (deriv (deriv I))) t
  let F := f r
  let P := deriv f r
  let Q := deriv (deriv f) r
  let T := deriv (deriv (deriv f)) r
  let K := deriv (deriv (deriv (deriv f))) r
  let D := bend f r
  let D1 := 3*P*Q + F*T
  let D2 := 3*Q^2 + 4*P*T + F*K
  let J := 2*F*(Q-P/r) + 3*P^2/2
  let b := a*F
  let bt := v*F
  let bx := σ*a*P
  let byy := a*P/r
  let R := 2*a^2*D + 2*σ*v*P
  let Rt := 4*a*v*D + 2*σ*w*P
  let Rtt := 4*(v^2+a*w)*D + 2*σ*j*P
  let Rx := 2*σ*a^2*D1 + 2*v*Q
  let Rxt := 4*σ*a*v*D1 + 2*w*Q
  let Rxx := 2*a^2*D2 + 2*σ*v*T
  let lap := 2*a^2*(D2+2*D1/r) - 4*a^2*J/r^2 + 2*σ*v*(T+2*Q/r-2*P/r^2)
  let box := lap - Rtt - 2*b*Rxt - bt*Rx - bx*Rt - 2*b*bx*Rx - b^2*Rxx
  let riemSq := 4*((-R/2)^2 - 4*(byy/2)^2)
  let ricSq := (-R/2)^2 + (R/2)^2 - 2*byy^2
  l*R + c*(riemSq-2*ricSq+R^2/3) + e*(riemSq-4*ricSq+R^2) + h*box + d*R^2

def gap (I f : ℝ → ℝ) (m l c e h d r t : ℝ) : ℝ :=
  trace I f m l c e h d t r 1 - trace I f m l c e h d t r (-1)

set_option maxHeartbeats 1500000 in
theorem cancellation (I f : ℝ → ℝ) (m l c e h d r t : ℝ) :
    let F := f r
    let P := deriv f r
    let Q := deriv (deriv f) r
    let T := deriv (deriv (deriv f)) r
    let D := bend f r
    let B := l*P + h*(T+2*Q/r-2*P/r^2)
    let C := 4*(c/3+d)*P*D - h*(5*F*(3*P*Q+F*T)+2*P*D+2*F*P*Q+F^2*T)
    gap I f m l c e h d r t = 4 * ((B + C * (m * deriv I t)^2) *
        (m * deriv (deriv I) t) - h*P*(m * deriv (deriv (deriv (deriv I))) t)) := by
  simp only [gap, trace]
  ring

set_option maxHeartbeats 500000 in
theorem onset {a v w j : ℝ → ℝ} {L B C s t : ℝ}
    (da : ∀ u, HasDerivAt a (v u) u) (dv : ∀ u, HasDerivAt v (w u) u)
    (dw : ∀ u, HasDerivAt w (j u) u) (hs : v s = 0) (hw : w s = 0)
    (hst : s ≤ t) (ht : v t ≠ 0) (hL : L ≠ 0) :
    ∃ u ∈ Icc s t, (B + C * a u ^ 2) * v u - L * j u ≠ 0 := by
  by_contra! bad
  let k := fun u => 1 + (B + C * a u ^ 2) / L
  have ca : Continuous a := continuous_iff_continuousAt.mpr fun u => (da u).continuousAt
  have hk : Continuous (fun u => k u ^ 2) := by unfold k; fun_prop
  obtain ⟨M, hM⟩ := isCompact_Icc.bddAbove_image (K := Icc s t) hk.continuousOn
  let E := fun u => Real.exp (-(1 + |M|) * u) * (v u ^ 2 + w u ^ 2)
  have dE (u : ℝ) : HasDerivAt E (Real.exp (-(1 + |M|) * u) *
      (2 * v u * w u + 2 * w u * j u - (1 + |M|) * (v u ^ 2 + w u ^ 2))) u := by
    convert (((hasDerivAt_id' u).const_mul (-(1 + |M|))).exp.mul
      (((dv u).pow 2).add ((dw u).pow 2))) using 1
    simp
    ring
  have dec : AntitoneOn E (Icc s t) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc s t)
    · exact fun u _ => (dE u).continuousAt.continuousWithinAt
    · exact fun u _ => (dE u).differentiableAt.differentiableWithinAt
    intro u hu
    have h := interior_subset hu
    have hq : j u = (B + C * a u ^ 2) / L * v u := by
      field_simp
      linarith [bad u h]
    have bound : k u ^ 2 ≤ |M| := (hM (mem_image_of_mem _ h)).trans (le_abs_self M)
    rw [(dE u).deriv]
    apply mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le
    rw [hq]
    have sq := sq_nonneg (k u * v u - w u)
    have cmp := mul_le_mul_of_nonneg_right bound (sq_nonneg (v u))
    unfold k at sq cmp
    linarith only [sq, cmp, sq_nonneg (v u), mul_nonneg (abs_nonneg M) (sq_nonneg (w u))]
  have low := dec (left_mem_Icc.mpr hst) (right_mem_Icc.mpr hst) hst
  rw [show E s = 0 by simp [E, hs, hw]] at low
  unfold E at low
  exact (not_lt_of_ge low) (mul_pos (Real.exp_pos _) (add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero ht) (sq_nonneg _)))

private theorem demo : ∃ I f, Pulse I f := by
  let I := fun t : ℝ => Real.smoothTransition (t-100)
  let f := fun r : ℝ => Real.smoothTransition (18-r)
  refine ⟨I,f, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact (Real.smoothTransition.contDiff (n := ⊤)).comp (contDiff_id.sub contDiff_const)
  · intro x y h; exact Real.smoothTransition.monotone (sub_le_sub_right h _)
  · intro t ht; exact Real.smoothTransition.zero_of_nonpos (by linarith : t-100 ≤ 0)
  · intro t ht; exact Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ t-100)
  · exact (Real.smoothTransition.contDiff (n := ⊤)).comp (contDiff_const.sub contDiff_id)
  · intro r _; exact ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
  · intro r hr; exact Real.smoothTransition.one_of_one_le (by linarith [hr.2] : 1 ≤ 18-r)
  · intro r hr; exact Real.smoothTransition.zero_of_nonpos (by linarith : 18-r ≤ 0)

private theorem blind (I f : ℝ → ℝ) (m c e d r t σ : ℝ) (hcd : c + 3*d = 0) :
    trace I f m 0 c e 0 d t r σ = 4*e*(m * deriv I t * deriv f r / r)^2 := by
  have hc : c = -3*d := by linarith
  rw [hc]; simp only [trace]; ring


private theorem flat {F : ℝ → ℝ} {a b z : ℝ} (hab : a < b)
    (df : Differentiable ℝ F) (hz : ∀ x ∈ Icc a b, F x = z) :
    ∀ x ∈ Icc a b, deriv F x = 0 := by
  intro x hx
  have u := uniqueDiffOn_Icc hab x hx
  have hd : HasDerivWithinAt F 0 (Icc a b) x :=
    (hasDerivWithinAt_const x (Icc a b) z).congr hz (hz x hx)
  exact (((df x).hasDerivAt.hasDerivWithinAt).derivWithin u).symm.trans (hd.derivWithin u)

private theorem wall {I f : ℝ → ℝ} (p : Pulse I f) :
    ∃ r ∈ Ioo (17 : ℝ) 18, deriv f r ≠ 0 ∧ bend f r ≠ 0 := by
  have df := p.radial.differentiable (by simp)
  have ht : ContDiff ℝ 2 f := p.radial.of_le (by simp)
  have hp : ContDiff ℝ 1 (deriv f) := ht.deriv'
  have dp := hp.differentiable (by norm_num)
  let F := fun x => f x * deriv f x
  have dF (x) : HasDerivAt F (bend f x) x := by
    unfold bend; rw [sq]; exact (df x).hasDerivAt.mul (dp x).hasDerivAt
  have z : F 17 = 0 := by
    unfold F; rw [flat (by norm_num) df p.core 17 (by norm_num), mul_zero]
  obtain ⟨x, hx, h⟩ := exists_hasDerivAt_eq_slope (fun r => (f r)^2) (fun r => 2*F r)
    (show (17:ℝ)<18 by norm_num) (df.continuous.pow 2).continuousOn (by
      intro r _; convert (df r).hasDerivAt.pow 2 using 1; simp [F]; ring)
  simp only [p.core 17 (by norm_num), p.exterior 18 le_rfl] at h
  have nx : F x ≠ 0 := by norm_num at h; linarith
  obtain ⟨r, hr, h'⟩ := exists_hasDerivAt_eq_slope (fun y => F y ^ 2)
    (fun y => 2*F y*bend f y) hx.1
    (fun y _ => ((dF y).pow 2).continuousAt.continuousWithinAt) (by
      intro y _; convert (dF y).pow 2 using 1; simp)
  rw [z, zero_pow (by decide : 2 ≠ 0), sub_zero] at h'
  have n : 2*F r*bend f r ≠ 0 := h'.symm ▸ div_ne_zero (pow_ne_zero _ nx) (sub_ne_zero.mpr hx.1.ne')
  exact ⟨r, ⟨hr.1, hr.2.trans hx.2⟩, fun h => n (by simp [F,h]), fun h => n (by simp [h])⟩

private theorem pin {F G : ℝ → ℝ} {s t : ℝ}
    (df : ∀ u, HasDerivAt F (G u) u) (hst : s < t) (hz : ∀ u ∈ Ioo s t, G u = 0) :
    F t = F s := by
  obtain ⟨x,hx,h⟩ := exists_hasDerivAt_eq_slope F G hst
    (fun y _ => (df y).continuousAt.continuousWithinAt) (fun y _ => df y)
  rw [hz x hx] at h
  exact sub_eq_zero.mp ((div_eq_zero_iff.mp h.symm).resolve_right (sub_ne_zero.mpr hst.ne'))

private theorem detect {a v w j g : ℝ → ℝ} {L B C : ℝ}
    (da : ∀ u, HasDerivAt a (v u) u) (dv : ∀ u, HasDerivAt v (w u) u)
    (dw : ∀ u, HasDerivAt w (j u) u)
    (ha : a 100 = 0) (hv : v 100 = 0) (hw : w 100 = 0) (hj : j 100 = 0)
    (regular : L ≠ 0 ∨ B ≠ 0 ∨ C ≠ 0)
    (gapEq : ∀ t, g t = 4 * ((B + C * a t ^ 2) * v t - L * j t))
    (T : ℝ) (active : ∃ t ∈ Ioo (100 : ℝ) T, a t ≠ 0) :
    ∃ u ∈ Ioo (100 : ℝ) T, g u ≠ 0 := by
  obtain ⟨t, ht, ne⟩ := active
  by_contra! hide
  have bad (u) (hu : u ∈ Ioo 100 T) : (B+C*a u^2)*v u - L*j u = 0 := by
    linarith only [hide u hu, gapEq u]
  by_cases hL : L = 0
  · have bad' (u) (hu : u ∈ Ioo 100 t) : (B+C*a u^2)*v u = 0 := by
      simpa [hL] using bad u ⟨hu.1,hu.2.trans ht.2⟩
    have h1 (u) : HasDerivAt (fun x => B*a x+C*a x^3/3) ((B+C*a u^2)*v u) u := by
      convert ((da u).const_mul B).add ((((da u).pow 3).const_mul C).div_const 3) using 1
      simp; ring
    have h2 (u) : HasDerivAt (fun x => B*a x^2/2+C*a x^4/4) (a u*((B+C*a u^2)*v u)) u := by
      convert ((((da u).pow 2).const_mul B).div_const 2).add
        ((((da u).pow 4).const_mul C).div_const 4) using 1
      simp; ring
    have p := pin h1 ht.1 bad'
    have q := pin h2 ht.1 (fun x hx => by rw [bad' x hx,mul_zero])
    simp [ha] at p q
    have bz : B * (a t)^2 = 0 := by linear_combination 3*a t*p - 4*q
    have b := (mul_eq_zero.mp bz).resolve_right (pow_ne_zero _ ne)
    have cz : C = 0 := by simpa [b,ne] using p
    exact regular.elim (fun h => h hL) (fun h => h.elim (fun z => z b) (fun z => z cz))
  obtain ⟨s,hs,hslope⟩ := exists_hasDerivAt_eq_slope a v ht.1
    (fun y _ => (da y).continuousAt.continuousWithinAt) (fun y _ => da y)
  have nz : v s ≠ 0 := by rw [hslope,ha,sub_zero]; exact div_ne_zero ne (sub_ne_zero.mpr ht.1.ne')
  obtain ⟨u,hu,hu'⟩ := onset (B := B) (C := C) da dv dw hv hw hs.1.le nz hL
  apply hu'
  rcases hu.1.eq_or_lt with eq | lt
  · rw [← eq,hv,hj]; ring
  exact bad u ⟨lt,hu.2.trans_lt (hs.2.trans ht.2)⟩

open Filter Topology in
private theorem swings {Z g : ℝ → ℝ} (dZ : ∀ u, HasDerivAt Z (g u) u)
    (zs : Z 100 = 0) (ze : Z 101 = 0) (live : ∃ t ∈ Ioo (100:ℝ) 101, g t ≠ 0) :
    (∃ t ∈ Ioo (100:ℝ) 101, 0 < g t) ∧ (∃ t ∈ Ioo (100:ℝ) 101, g t < 0) := by
  have nz : ∃ t ∈ Ioo (100:ℝ) 101, Z t ≠ 0 := by
    by_contra! z
    obtain ⟨x,hx,n⟩ := live
    have eq : Z =ᶠ[𝓝 x] (fun _ => 0) := by filter_upwards [isOpen_Ioo.mem_nhds hx] with y hy using z y hy
    exact n (by rw [← (dZ x).deriv, eq.deriv_eq, deriv_const])
  obtain ⟨x,hx,n⟩ := nz
  have cZ : Continuous Z := continuous_iff_continuousAt.mpr fun u => (dZ u).continuousAt
  obtain ⟨y,hy,h⟩ := exists_hasDerivAt_eq_slope Z g hx.1 cZ.continuousOn (fun t _ => dZ t)
  obtain ⟨z,hz,k⟩ := exists_hasDerivAt_eq_slope Z g hx.2 cZ.continuousOn (fun t _ => dZ t)
  rw [zs,sub_zero] at h
  rw [ze,zero_sub] at k
  have iy : y ∈ Ioo (100:ℝ) 101 := ⟨hy.1,hy.2.trans hx.2⟩
  have iz : z ∈ Ioo (100:ℝ) 101 := ⟨hx.1.trans hz.1,hz.2⟩
  rcases n.lt_or_gt with nw | pw
  · exact ⟨⟨z,iz,k.symm ▸ div_pos (neg_pos.mpr nw) (sub_pos.mpr hx.2)⟩,
      ⟨y,iy,h.symm ▸ div_neg_of_neg_of_pos nw (sub_pos.mpr hx.1)⟩⟩
  exact ⟨⟨y,iy,h.symm ▸ div_pos pw (sub_pos.mpr hx.1)⟩,
    ⟨z,iz,k.symm ▸ div_neg_of_neg_of_pos (neg_neg_of_pos pw) (sub_pos.mpr hx.2)⟩⟩

private theorem trigger {I f : ℝ → ℝ} (p : Pulse I f) :
    ∃ x ∈ Ioo (100:ℝ) 101, deriv I x = 1 := by
  obtain ⟨x,hx,h⟩ := exists_hasDerivAt_eq_slope I (deriv I) (show (100:ℝ)<101 by norm_num)
    p.smooth.continuous.continuousOn (fun t _ => (p.smooth.differentiable (by simp) t).hasDerivAt)
  exact ⟨x,hx,by rw [h,p.late _ le_rfl,p.early _ le_rfl]; norm_num⟩

set_option maxHeartbeats 600000 in
private theorem active {I f : ℝ → ℝ} {r : ℝ} (p : Pulse I f)
    (hp : deriv f r ≠ 0) (hb : bend f r ≠ 0) (m l c e h d : ℝ)
    (hm : m ≠ 0) (cf : l ≠ 0 ∨ h ≠ 0 ∨ c + 3*d ≠ 0) :
    (∃ t ∈ Ioo (100 : ℝ) 101, 0 < gap I f m l c e h d r t) ∧
    (∃ t ∈ Ioo (100 : ℝ) 101, gap I f m l c e h d r t < 0) ∧
    ∀ T : ℝ, (∃ t ∈ Ioo (100 : ℝ) T, m * deriv I t ≠ 0) →
      ∃ t ∈ Ioo (100 : ℝ) T, gap I f m l c e h d r t ≠ 0 := by
  have c0 : ContDiff ℝ 4 I := p.smooth.of_le (by simp)
  have c1 : ContDiff ℝ 3 (deriv I) := c0.deriv'
  have c2 : ContDiff ℝ 2 (deriv (deriv I)) := c1.deriv'
  have c3 : ContDiff ℝ 1 (deriv (deriv (deriv I))) := c2.deriv'
  let a := fun t => m * deriv I t
  let v := fun t => m * deriv (deriv I) t
  let w := fun t => m * deriv (deriv (deriv I)) t
  let j := fun t => m * deriv (deriv (deriv (deriv I))) t
  have da (u) : HasDerivAt a (v u) u := ((c1.differentiable (by norm_num) u).hasDerivAt).const_mul m
  have dv (u) : HasDerivAt v (w u) u := ((c2.differentiable (by norm_num) u).hasDerivAt).const_mul m
  have dw (u) : HasDerivAt w (j u) u := ((c3.differentiable (by norm_num) u).hasDerivAt).const_mul m
  have silent {x y z t : ℝ} (xy : x < y) (hz : ∀ u ∈ Icc x y, I u = z) (ht : t ∈ Icc x y) :
      a t = 0 ∧ v t = 0 ∧ w t = 0 ∧ j t = 0 := by
    have q1 := flat xy (c0.differentiable (by norm_num)) hz
    have q2 := flat xy (c1.differentiable (by norm_num)) q1
    have q3 := flat xy (c2.differentiable (by norm_num)) q2
    have q4 := flat xy (c3.differentiable (by norm_num)) q3
    simp [a,v,w,j,q1 t ht,q2 t ht,q3 t ht,q4 t ht]
  obtain ⟨ha,hv,hw,hj⟩ := silent (show (99:ℝ) < 100 by norm_num)
    (fun t ht => p.early t ht.2) (right_mem_Icc.mpr (by norm_num))
  obtain ⟨la,_,lw,_⟩ := silent (show (101:ℝ) < 102 by norm_num)
    (fun t ht => p.late t ht.1) (left_mem_Icc.mpr (by norm_num))
  let F := f r
  let P := deriv f r
  let Q := deriv (deriv f) r
  let T := deriv (deriv (deriv f)) r
  let D := bend f r
  let L := h*P
  let B := l*P + h*(T+2*Q/r-2*P/r^2)
  let C := 4*(c/3+d)*P*D - h*(5*F*(3*P*Q+F*T)+2*P*D+2*F*P*Q+F^2*T)
  let g := gap I f m l c e h d r
  have gapEq (u) : g u = 4 * ((B+C*a u^2)*v u - L*j u) := cancellation I f m l c e h d r u
  have reg : L ≠ 0 ∨ B ≠ 0 ∨ C ≠ 0 := by
    by_contra! neg
    have hh : h = 0 := (mul_eq_zero.mp neg.1).resolve_right hp
    have ll : l = 0 := by simpa [B,hh,P,hp] using neg.2.1
    have cc : c/3+d = 0 := by simpa [C,hh,P,hp,D,hb] using neg.2.2
    exact cf.elim (fun n => n ll) (fun n => n.elim (fun z => z hh) (fun z => z (by linarith only [cc])))
  have onsetG := detect da dv dw ha hv hw hj reg gapEq
  let Z := fun t => 4*(B*a t+C*a t^3/3-L*w t)
  have dz (u) : HasDerivAt Z (g u) u := by
    rw [gapEq]
    convert ((((da u).const_mul B).add ((((da u).pow 3).const_mul C).div_const 3)).sub
      ((dw u).const_mul L)).const_mul 4 using 1
    simp; ring
  obtain ⟨x,hx,dx⟩ := trigger p
  have live := onsetG 101 ⟨x,hx,by simpa [a,dx] using hm⟩
  have signs := swings dz (by simp [Z,ha,hw]) (by simp [Z,la,lw]) live
  exact ⟨signs.1,signs.2,onsetG⟩

/-- A single wall radius chosen before the coefficients suffices. At that
radius classify all blind cases, including zero shift, an arbitrary box
counterterm, and a possible cancellation by a separate R² trace. In all
other cases the axial difference has both signs, and it cannot remain zero
on any initial interval in which the drift has already become nonzero. -/
theorem pulse_trace :
    (∃ I f, Pulse I f) ∧
    ∀ I f, Pulse I f → ∃ r ∈ Ioo (17 : ℝ) 18, deriv f r ≠ 0 ∧ bend f r ≠ 0 ∧
    ∀ m l c e h d : ℝ,
      ((∀ t ∈ Ioo (100 : ℝ) 101, trace I f m l c e h d t r 1 = 0 ∧
          trace I f m l c e h d t r (-1) = 0) ↔
        m = 0 ∨ (l = 0 ∧ h = 0 ∧ c + 3*d = 0 ∧ e = 0)) ∧
      (m ≠ 0 → (l ≠ 0 ∨ h ≠ 0 ∨ c + 3*d ≠ 0) →
        (∃ t ∈ Ioo (100 : ℝ) 101, 0 < gap I f m l c e h d r t) ∧
        (∃ t ∈ Ioo (100 : ℝ) 101, gap I f m l c e h d r t < 0) ∧
        ∀ T : ℝ, (∃ t ∈ Ioo (100 : ℝ) T, m * deriv I t ≠ 0) →
          ∃ t ∈ Ioo (100 : ℝ) T, gap I f m l c e h d r t ≠ 0) := by
  refine ⟨demo, ?_⟩
  intro I f p
  obtain ⟨r,hr,hp,hb⟩ := wall p
  refine ⟨r,hr,hp,hb,?_⟩
  intro m l c e h d
  have yes := active p hp hb m l c e h d
  refine ⟨?_,yes⟩
  constructor
  · intro both
    by_cases hm : m = 0
    · exact Or.inl hm
    right
    have off : l = 0 ∧ h = 0 ∧ c + 3*d = 0 := by
      by_contra! onAxis
      obtain ⟨t,ht,delta⟩ := (yes hm (by tauto)).1
      rw [gap,(both t ht).1,(both t ht).2,sub_self] at delta
      exact lt_irrefl _ delta
    obtain ⟨rfl,rfl,hcd⟩ := off
    refine ⟨rfl,rfl,hcd,?_⟩
    obtain ⟨x,hx,dx⟩ := trigger p
    have h := (both x hx).1
    rw [blind I f m c e d r x 1 hcd,dx] at h
    have nr : r ≠ 0 := by linarith [hr.1]
    simpa [hm,hp,nr] using h
  · rintro (rfl | ⟨rfl,rfl,hcd,rfl⟩) t _
    · simp [trace]
    · simp [blind I f m c 0 d r t 1 hcd,blind I f m c 0 d r t (-1) hcd]

end AxisTrace
end
