import Mathlib

open scoped ContDiff
noncomputable section
namespace RadialBox

abbrev Scalar := ℝ → ℝ → ℝ → ℝ → ℝ
abbrev Ix := Fin 4

def dt (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h u x y z) t
def dx (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h t u y z) x
def dy (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h t x u z) y
def dz (h : Scalar) : Scalar := fun t x y z => deriv (fun u => h t x y u) z

def part : Ix → Scalar → Scalar := ![dt, dx, dy, dz]
def grad (b : Scalar) (t x y z : ℝ) : Ix → ℝ := fun i => part i b t x y z
def hess (b : Scalar) (t x y z : ℝ) : Ix → Ix → ℝ :=
  fun i j => part i (part j b) t x y z

def rad (x y z : ℝ) := Real.sqrt (x^2 + y^2 + z^2)
def shift (I f : ℝ → ℝ) (m : ℝ) : Scalar :=
  fun t x y z => m * deriv I t * f (rad x y z)

/-- Reduced scalar curvature expression from the shift metric jet contraction.
The identification of this expression with curvature is separate. -/
def scalar (b : Scalar) : Scalar := fun t x y z =>
  2 * (dt (dx b) t x y z + b t x y z * dx (dx b) t x y z + (dx b t x y z)^2) +
    ((dy b t x y z)^2 + (dz b t x y z)^2)/2

/-- ∂μ(g^{μν} ∂ν u), determinant −1, signature −+++. -/
def wave (b u : Scalar) : Scalar := fun t x y z =>
  dt (fun s i j k => -dt u s i j k - b s i j k * dx u s i j k) t x y z +
  dx (fun s i j k => -(b s i j k) * dt u s i j k +
    (1 - (b s i j k)^2) * dx u s i j k) t x y z +
  dy (dy u) t x y z + dz (dz u) t x y z

def bend (f : ℝ → ℝ) (r : ℝ) := (deriv f r)^2 + f r * deriv (deriv f) r

/-- The expanded axial trace of the two-point obstruction, renamed here. -/
def axisTrace (I f : ℝ → ℝ) (m l c e h d t r σ : ℝ) : ℝ :=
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

open Filter Topology

private theorem ds {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) : ContDiff ℝ ∞ (deriv f) :=
  ContDiff.deriv' (by simpa using hf)

private theorem hd {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (x : ℝ) :
    HasDerivAt f (deriv f x) x :=
  (hf.differentiable (by simp) x).hasDerivAt

variable {I f : ℝ → ℝ} {m t x y z r σ : ℝ}

private theorem drX (h : 0 < rad x y z) :
    HasDerivAt (fun u => rad u y z) (x / rad x y z) x := by
  have h0 : x^2+y^2+z^2 ≠ 0 := (Real.sqrt_pos.mp h).ne'
  apply ((((hasDerivAt_id' x).pow 2).add_const (y^2)).add_const (z^2) |>.sqrt h0).congr_deriv
  unfold rad
  norm_num
  ring

private theorem drY (h : 0 < rad x y z) :
    HasDerivAt (fun u => rad x u z) (y / rad x y z) y := by
  have h0 : x^2+y^2+z^2 ≠ 0 := (Real.sqrt_pos.mp h).ne'
  apply ((((hasDerivAt_id' y).pow 2).const_add (x^2)).add_const (z^2) |>.sqrt h0).congr_deriv
  unfold rad
  norm_num
  ring

private theorem drZ (h : 0 < rad x y z) :
    HasDerivAt (fun u => rad x y u) (z / rad x y z) z := by
  have h0 : x^2+y^2+z^2 ≠ 0 := (Real.sqrt_pos.mp h).ne'
  apply (((hasDerivAt_id' z).pow 2).const_add (x^2+y^2) |>.sqrt h0).congr_deriv
  unfold rad
  norm_num
  ring

private theorem first (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (h : 0 < rad x y z) :
    let b := shift I f m
    let a := m * deriv I t
    let v := m * deriv (deriv I) t
    let r := rad x y z
    dt b t x y z = v * f r ∧
    dx b t x y z = a * (deriv f r * (x / r)) ∧
    dy b t x y z = a * (deriv f r * (y / r)) ∧
    dz b t x y z = a * (deriv f r * (z / r)) := by
  have hr := hd hf (rad x y z)
  exact ⟨(((hd (ds hi) t).const_mul m).mul_const _).deriv,
    ((hr.comp x (drX h)).const_mul _).deriv,
    ((hr.comp y (drY h)).const_mul _).deriv,
    ((hr.comp z (drZ h)).const_mul _).deriv⟩

-- The derivative of one spatial component of the shift gradient along a curve.
private def spatial (a v p q r s u j : ℝ) :=
  v * (p * (u/r)) + a * (q*s*(u/r) + p*((j*r-u*s)/r^2))

private theorem along (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f) (m : ℝ)
    {T X Y Z : ℝ → ℝ} {o i j k l s : ℝ}
    (hT : HasDerivAt T i o) (hX : HasDerivAt X j o)
    (hY : HasDerivAt Y k o) (hZ : HasDerivAt Z l o)
    (hR : HasDerivAt (fun u => rad (X u) (Y u) (Z u)) s o)
    (hp : 0 < rad (X o) (Y o) (Z o)) :
    let b := shift I f m
    let r := rad (X o) (Y o) (Z o)
    let a := m * deriv I (T o)
    let v := m * deriv (deriv I) (T o)
    let w := m * deriv (deriv (deriv I)) (T o)
    let S := spatial a (v*i) (deriv f r) (deriv (deriv f) r) r s
    HasDerivAt (fun u => dt b (T u) (X u) (Y u) (Z u))
      (w*i*f r + v*(deriv f r*s)) o ∧
    HasDerivAt (fun u => dx b (T u) (X u) (Y u) (Z u)) (S (X o) j) o ∧
    HasDerivAt (fun u => dy b (T u) (X u) (Y u) (Z u)) (S (Y o) k) o ∧
    HasDerivAt (fun u => dz b (T u) (X u) (Y u) (Z u)) (S (Z o) l) o := by
  have ha := ((hd (ds hi) (T o)).const_mul m).comp o hT
  have hv := ((hd (ds (ds hi)) (T o)).const_mul m).comp o hT
  have hP := (hd (ds hf) _).comp o hR
  have hnear := hR.continuousAt.eventually (lt_mem_nhds hp)
  refine ⟨(hv.mul ((hd hf _).comp o hR)).congr_of_eventuallyEq ?_,
    (ha.mul (hP.mul (hX.div hR hp.ne'))).congr_of_eventuallyEq ?_,
    (ha.mul (hP.mul (hY.div hR hp.ne'))).congr_of_eventuallyEq ?_,
    (ha.mul (hP.mul (hZ.div hR hp.ne'))).congr_of_eventuallyEq ?_⟩
  · exact hnear.mono fun u hu => (first hi hf m (T u) hu).1
  · exact hnear.mono fun u hu => (first hi hf m (T u) hu).2.1
  · exact hnear.mono fun u hu => (first hi hf m (T u) hu).2.2.1
  · exact hnear.mono fun u hu => (first hi hf m (T u) hu).2.2.2

private def shape (f : ℝ → ℝ) (r : ℝ) :=
  2*f r*(deriv (deriv f) r - deriv f r/r) + 3*(deriv f r)^2/2

private def polar (f : ℝ → ℝ) (a v x r : ℝ) :=
  a^2 * (2*bend f r - (1-(x/r)^2)*shape f r) + 2*v*(x/r)*deriv f r

private theorem off (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (h : 0 < rad x y z) :
    scalar (shift I f m) t x y z =
      polar f (m*deriv I t) (m*deriv (deriv I) t) x (rad x y z) := by
  obtain ⟨_, bx, by', bz⟩ := first hi hf m t h
  have btx := (along hi hf m (hasDerivAt_id' t) (hasDerivAt_const t x)
    (hasDerivAt_const t y) (hasDerivAt_const t z) (hasDerivAt_const t (rad x y z)) h).2.1
  have bxx := (along hi hf m (hasDerivAt_const x t) (hasDerivAt_id' x)
    (hasDerivAt_const x y) (hasDerivAt_const x z) (drX h) h).2.1
  unfold scalar
  rw [show dt (dx (shift I f m)) t x y z = _ from btx.deriv,
    show dx (dx (shift I f m)) t x y z = _ from bxx.deriv, bx, by', bz]
  have rel : (y / rad x y z)^2 + (z / rad x y z)^2 = 1 - (x / rad x y z)^2 := by
    have sq : rad x y z ^ 2 = x^2+y^2+z^2 := Real.sq_sqrt (by positivity)
    field_simp
    linarith
  unfold polar shape bend spatial shift
  generalize rad x y z = R at *
  rw [show (1*R - x*(x/R))/R^2 = (1-(x/R)^2)/R by field_simp]
  linear_combination (m^2*(deriv I t)^2*(deriv f R)^2/2) * rel

private theorem axisRad (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    rad (σ*r) 0 0 = r := by
  rcases hs with rfl|rfl <;> simp [rad, Real.sqrt_sq hr.le]

set_option maxHeartbeats 1000000 in
private theorem axisJet (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    let b := shift I f m
    let a := m * deriv I t
    let v := m * deriv (deriv I) t
    let w := m * deriv (deriv (deriv I)) t
    let x := σ*r
    let F := f r
    let P := deriv f r
    let Q := deriv (deriv f) r
    b t x 0 0 = a*F ∧
    grad b t x 0 0 = ![v*F, σ*a*P, 0, 0] ∧
    hess b t x 0 0 = ![![w*F, σ*v*P, 0, 0], ![σ*v*P, a*Q, 0, 0],
      ![0, 0, a*P/r, 0], ![0, 0, 0, a*P/r]] := by
  have er := axisRad hr hs
  have hp : 0 < rad (σ*r) 0 0 := er.symm ▸ hr
  obtain ⟨bt,bx,by',bz⟩ := first hi hf m t hp
  obtain ⟨tt,tx,ty,tz⟩ := along hi hf m (hasDerivAt_id' t) (hasDerivAt_const t (σ*r))
    (hasDerivAt_const t 0) (hasDerivAt_const t 0) (hasDerivAt_const t _) hp
  obtain ⟨xt,xx,xy,xz⟩ := along hi hf m (hasDerivAt_const (σ*r) t) (hasDerivAt_id' (σ*r))
    (hasDerivAt_const _ 0) (hasDerivAt_const _ 0) (drX hp) hp
  obtain ⟨yt,yx,yy,yz⟩ := along hi hf m (hasDerivAt_const 0 t) (hasDerivAt_const 0 (σ*r))
    (hasDerivAt_id' 0) (hasDerivAt_const 0 0) (drY hp) hp
  obtain ⟨zt,zx,zy,zz⟩ := along hi hf m (hasDerivAt_const 0 t) (hasDerivAt_const 0 (σ*r))
    (hasDerivAt_const 0 0) (hasDerivAt_id' 0) (drZ hp) hp
  dsimp only
  refine ⟨by simp [shift, er], ?_, ?_⟩
  · funext i
    fin_cases i <;> simp [grad, part, bt, bx, by', bz, er, hr.ne']
    ring
  · funext i j
    fin_cases i <;> fin_cases j
    all_goals
      first
      | refine tt.deriv.trans ?_
      | refine tx.deriv.trans ?_
      | refine ty.deriv.trans ?_
      | refine tz.deriv.trans ?_
      | refine xt.deriv.trans ?_
      | refine xx.deriv.trans ?_
      | refine xy.deriv.trans ?_
      | refine xz.deriv.trans ?_
      | refine yt.deriv.trans ?_
      | refine yx.deriv.trans ?_
      | refine yy.deriv.trans ?_
      | refine yz.deriv.trans ?_
      | refine zt.deriv.trans ?_
      | refine zx.deriv.trans ?_
      | refine zy.deriv.trans ?_
      | refine zz.deriv.trans ?_
    all_goals simp [spatial, er, hr.ne']
    all_goals rcases hs with rfl|rfl <;> norm_num
    all_goals field_simp

private def D1 (f : ℝ → ℝ) (r : ℝ) :=
  3*deriv f r*deriv (deriv f) r + f r*deriv (deriv (deriv f)) r

private def D2 (f : ℝ → ℝ) (r : ℝ) :=
  3*(deriv (deriv f) r)^2 + 4*deriv f r*deriv (deriv (deriv f)) r +
    f r*deriv (deriv (deriv (deriv f))) r

private theorem dbend (hf : ContDiff ℝ ∞ f) (r : ℝ) :
    HasDerivAt (bend f) (D1 f r) r := by
  apply (((hd (ds hf) r).pow 2).add ((hd hf r).mul (hd (ds (ds hf)) r))).congr_deriv
  unfold D1
  ring

private theorem dD1 (hf : ContDiff ℝ ∞ f) (r : ℝ) :
    HasDerivAt (D1 f) (D2 f r) r := by
  apply ((((hd (ds hf) r).const_mul 3).mul (hd (ds (ds hf)) r)).add
    ((hd hf r).mul (hd (ds (ds (ds hf))) r))).congr_deriv
  unfold D2
  ring

private theorem pullX {g F : ℝ → ℝ} {d : ℝ} (hr : 0 < r) (hs : σ = 1 ∨ σ = -1)
    (eq : ∀ u > 0, g (σ*u) = F u) (hdF : HasDerivAt F d r) :
    HasDerivAt g (σ*d) (σ*r) := by
  have invol (u : ℝ) : σ*(σ*u) = u := by rcases hs with rfl|rfl <;> ring
  have h := (hasDerivAt_id' (σ*r)).const_mul σ
  have hv : HasDerivAt F d (σ*(σ*r)) := by rwa [invol]
  refine ((hv.comp _ h).congr_deriv (by ring)).congr_of_eventuallyEq ?_
  filter_upwards [h.continuousAt.eventually (lt_mem_nhds (show 0 < σ*(σ*r) by rwa [invol]))]
    with u hu
  simpa only [invol, Function.comp_apply] using eq (σ*u) hu

private theorem onAxis (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    scalar (shift I f m) t (σ*r) 0 0 =
      2*(m*deriv I t)^2*bend f r + 2*σ*(m*deriv (deriv I) t)*deriv f r := by
  have er := axisRad hr hs
  rw [off hi hf m t (show 0 < rad (σ*r) 0 0 by rwa [er]), er]
  unfold polar
  rcases hs with rfl|rfl <;> field_simp <;> ring

private theorem timeAxis (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    HasDerivAt (fun u => scalar (shift I f m) u (σ*r) 0 0)
      (4*(m*deriv I t)*(m*deriv (deriv I) t)*bend f r +
        2*σ*(m*deriv (deriv (deriv I)) t)*deriv f r) t := by
  have ha := (hd (ds hi) t).const_mul m
  have hv := (hd (ds (ds hi)) t).const_mul m
  have h := (((ha.pow 2).const_mul 2).mul_const (bend f r)).add
    ((hv.const_mul (2*σ)).mul_const (deriv f r))
  exact (h.congr_deriv (by ring)).congr_of_eventuallyEq
    (Eventually.of_forall fun u => onAxis hi hf m u hr hs)

private theorem spaceAxis (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    HasDerivAt (fun u => scalar (shift I f m) t u 0 0)
      (2*σ*(m*deriv I t)^2*D1 f r + 2*(m*deriv (deriv I) t)*deriv (deriv f) r) (σ*r) := by
  have h := ((dbend hf r).const_mul (2*(m*deriv I t)^2)).add
    ((hd (ds hf) r).const_mul (2*σ*(m*deriv (deriv I) t)))
  apply (pullX (g := fun u => scalar (shift I f m) t u 0 0) hr hs
    (fun _ hu => onAxis hi hf m t hu hs) h).congr_deriv
  rcases hs with rfl|rfl <;> ring

private theorem dpolarAxis (hf : ContDiff ℝ ∞ f) (a v : ℝ)
    (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    deriv (polar f a v (σ*r)) r =
      2*a^2*D1 f r - 2*a^2*shape f r/r + 2*σ*v*(deriv (deriv f) r - deriv f r/r) := by
  have cp := ds hf
  have cq := ds cp
  have hj : DifferentiableAt ℝ (shape f) r := by
    have h0 := hf.differentiable (by simp)
    have h1 := cp.differentiable (by simp)
    have h2 := cq.differentiable (by simp)
    unfold shape
    fun_prop (disch := positivity)
  have hn := (hasDerivAt_const r (σ*r)).div (hasDerivAt_id' r) hr.ne'
  have h := ((((dbend hf r).const_mul 2).sub
      (((hn.pow 2).const_sub 1).mul hj.hasDerivAt)).const_mul (a^2)).add
        ((hn.const_mul (2*v)).mul (hd cp r))
  apply h.deriv.trans
  simp only [Pi.div_apply, mul_div_cancel_right₀ _ hr.ne']
  rcases hs with rfl|rfl <;> norm_num <;> field_simp <;> ring

private theorem transverse (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    let R := scalar (shift I f m)
    let a := m*deriv I t
    let v := m*deriv (deriv I) t
    let u := (2*a^2*D1 f r - 2*a^2*shape f r/r +
      2*σ*v*(deriv (deriv f) r - deriv f r/r))/r
    dy (dy R) t (σ*r) 0 0 = u ∧ dz (dz R) t (σ*r) 0 0 = u := by
  let G := polar f (m*deriv I t) (m*deriv (deriv I) t) (σ*r)
  let q := fun s => rad (σ*r) s 0
  have qp (s : ℝ) : 0 < q s := by
    apply Real.sqrt_pos.mpr
    rcases hs with rfl|rfl <;> positivity
  have dq (s : ℝ) : HasDerivAt q (s/q s) s := drY (qp s)
  have cg (u : ℝ) (hu : 0 < u) : ContDiffAt ℝ ∞ G u := by
    have cp := ds hf
    have cq := ds cp
    unfold G polar bend shape
    fun_prop (disch := positivity)
  have df : deriv (G ∘ q) = fun s => deriv G (q s) * (s/q s) := by
    funext s
    exact (((cg _ (qp s)).differentiableAt (by simp)).hasDerivAt.comp s (dq s)).deriv
  have dG := ((cg _ (qp 0)).derivWithin (m := 1) (by simp)).differentiableAt (by simp)
  have dd : deriv (deriv (G ∘ q)) 0 = deriv G r / r := by
    rw [df]
    apply ((dG.hasDerivAt.comp 0 (dq 0)).mul
      ((hasDerivAt_id' 0).div (dq 0) (qp 0).ne')).deriv.trans
    have er : q 0 = r := axisRad hr hs
    simp [er]
    field_simp
  have fy : (fun s => scalar (shift I f m) t (σ*r) s 0) = G ∘ q :=
    funext fun s => off hi hf m t (qp s)
  have fz : (fun s => scalar (shift I f m) t (σ*r) 0 s) = G ∘ q := by
    funext s
    have er : rad (σ*r) 0 s = q s := by simp [q, rad]
    rw [off hi hf m t (show 0 < rad (σ*r) 0 s by rw [er]; exact qp s), er]
    rfl
  unfold G at dd
  rw [dpolarAxis hf _ _ hr hs] at dd
  dsimp only
  constructor
  · change deriv (deriv (fun s => scalar (shift I f m) t (σ*r) s 0)) 0 = _
    rw [fy]
    exact dd
  · change deriv (deriv (fun s => scalar (shift I f m) t (σ*r) 0 s)) 0 = _
    rw [fz]
    exact dd

set_option maxHeartbeats 1400000 in
private theorem divergence (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) (hr : 0 < r) (hs : σ = 1 ∨ σ = -1) :
    let b := shift I f m
    wave b (scalar b) t (σ*r) 0 0 = axisTrace I f m 0 0 0 1 0 t r σ := by
  let b := shift I f m
  let R := scalar b
  let a := m*deriv I t
  let v := m*deriv (deriv I) t
  let w := m*deriv (deriv (deriv I)) t
  let j := m*deriv (deriv (deriv (deriv I))) t
  let F := f r
  let P := deriv f r
  let Q := deriv (deriv f) r
  let T := deriv (deriv (deriv f)) r
  have ha := (hd (ds hi) t).const_mul m
  have hv := (hd (ds (ds hi)) t).const_mul m
  have hw := (hd (ds (ds (ds hi))) t).const_mul m
  have htt : HasDerivAt (fun u => dt R u (σ*r) 0 0)
      (4*(v^2+a*w)*bend f r + 2*σ*j*P) t := by
    have u := ((((ha.const_mul 4).mul hv).mul_const (bend f r))).add
      ((hw.const_mul (2*σ)).mul_const P)
    apply (u.congr_of_eventuallyEq (f₁ := fun u => dt R u (σ*r) 0 0)
      (Eventually.of_forall fun u => (timeAxis hi hf m u hr hs).deriv)).congr_deriv
    dsimp [a,v,w,j]
    ring
  have htx : HasDerivAt (fun u => dx R u (σ*r) 0 0)
      (4*σ*a*v*D1 f r + 2*w*Q) t := by
    have u := (((ha.pow 2).const_mul (2*σ)).mul_const (D1 f r)).add
      ((hv.const_mul 2).mul_const Q)
    apply (u.congr_of_eventuallyEq (f₁ := fun u => dx R u (σ*r) 0 0)
      (Eventually.of_forall fun u => (spaceAxis hi hf m u hr hs).deriv)).congr_deriv
    dsimp [a,v,w]
    ring
  have hxt : HasDerivAt (fun u => dt R t u 0 0)
      (4*σ*a*v*D1 f r + 2*w*Q) (σ*r) := by
    have u := ((dbend hf r).const_mul (4*a*v)).add ((hd (ds hf) r).const_mul (2*σ*w))
    apply (pullX (g := fun u => dt R t u 0 0) hr hs
      (fun _ hu => (timeAxis hi hf m t hu hs).deriv) u).congr_deriv
    rcases hs with rfl|rfl <;> unfold Q <;> ring
  have hxx : HasDerivAt (fun u => dx R t u 0 0)
      (2*a^2*D2 f r + 2*σ*v*T) (σ*r) := by
    have u := ((dD1 hf r).const_mul (2*σ*a^2)).add ((hd (ds (ds hf)) r).const_mul (2*v))
    apply (pullX (g := fun u => dx R t u 0 0) hr hs
      (fun _ hu => (spaceAxis hi hf m t hu hs).deriv) u).congr_deriv
    rcases hs with rfl|rfl <;> unfold T <;> ring
  have er := axisRad hr hs
  have ht : HasDerivAt (fun u => b u (σ*r) 0 0) (v*F) t := by
    apply (ha.mul_const (f (rad (σ*r) 0 0))).congr_deriv
    rw [er]
  have hx : HasDerivAt (fun u => b t u 0 0) (σ*a*P) (σ*r) := by
    apply (pullX (g := fun u => b t u 0 0) hr hs (fun _ hu => by
      simp [b, shift, axisRad hu hs, a]) ((hd hf r).const_mul a)).congr_deriv
    unfold P
    ring
  have ft := htt.neg.sub (ht.mul htx)
  have fx := (hx.neg.mul hxt).add (((hx.pow 2).const_sub 1).mul hxx)
  have rt : dt R t (σ*r) 0 0 = _ := (timeAxis hi hf m t hr hs).deriv
  have rx : dx R t (σ*r) 0 0 = _ := (spaceAxis hi hf m t hr hs).deriv
  have br : b t (σ*r) 0 0 = a*F := (axisJet hi hf m t hr hs).1
  obtain ⟨hy,hz⟩ := transverse hi hf m t hr hs
  change wave b R t (σ*r) 0 0 = _
  unfold wave
  refine (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) ft.deriv fx.deriv)
    hy) hz).trans ?_
  change -_ - (v*F*dx R t (σ*r) 0 0 + b t (σ*r) 0 0*_) + _ + _ + _ = _
  simp only [Pi.neg_apply, Pi.pow_apply, rt, rx, br]
  simp only [a, v, w, j, F, P, Q, T, D1, D2, shape, axisTrace, zero_mul, one_mul,
    zero_add, add_zero, div_eq_mul_inv]
  ring

/-- No curvature jets or derivative identities are inputs. The first conjunct is
valid off axis as well. The second supplies the actual first/second shift jets
for the metric contraction and matches the full Cartesian divergence expression
to the expanded trace on each half-axis. Setting h=1 and the other coefficients
to zero isolates the wave identity. Radius zero is not tested. -/
theorem radial_box (I f : ℝ → ℝ) (hi : ContDiff ℝ ∞ I) (hf : ContDiff ℝ ∞ f)
    (m t : ℝ) :
    let b := shift I f m
    let a := m * deriv I t
    let v := m * deriv (deriv I) t
    let w := m * deriv (deriv (deriv I)) t
    (∀ x y z : ℝ, 0 < rad x y z →
      let r := rad x y z
      let n := x/r
      let P := deriv f r
      let Q := deriv (deriv f) r
      let J := 2*f r*(Q-P/r) + 3*P^2/2
      scalar b t x y z = a^2 * (2*bend f r - (1-n^2)*J) + 2*v*n*P) ∧
    (∀ r σ : ℝ, 0 < r → (σ = 1 ∨ σ = -1) →
      let x := σ*r
      let F := f r
      let P := deriv f r
      let Q := deriv (deriv f) r
      let R := scalar b t x 0 0
      let δ := hess b t x 0 0 2 2
      b t x 0 0 = a*F ∧
      grad b t x 0 0 = ![v*F, σ*a*P, 0, 0] ∧
      hess b t x 0 0 = ![![w*F, σ*v*P, 0, 0], ![σ*v*P, a*Q, 0, 0],
        ![0, 0, a*P/r, 0], ![0, 0, 0, a*P/r]] ∧
      ∀ l c e h d : ℝ, l*R + c*(R^2/3) + e*(4*δ^2) + h*wave b (scalar b) t x 0 0 + d*R^2 =
        axisTrace I f m l c e h d t r σ) := by
  dsimp only
  refine ⟨fun _ _ _ h => off hi hf m t h, ?_⟩
  intro r σ hr hs
  obtain ⟨hb,hg,hh⟩ := axisJet hi hf m t hr hs
  refine ⟨hb,hg,hh,?_⟩
  intro l c e h d
  have delta : hess (shift I f m) t (σ*r) 0 0 2 2 = m*deriv I t*deriv f r/r :=
    congrFun (congrFun hh 2) 2
  rw [divergence hi hf m t hr hs, onAxis hi hf m t hr hs, delta]
  simp only [axisTrace, zero_mul, one_mul, zero_add, add_zero]
  ring

end RadialBox
end
