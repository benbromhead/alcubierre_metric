import Mathlib
open Real Set Filter Topology
noncomputable section
namespace Aperture32

def step (r c t : ℝ) := smoothTransition ((t-c+r)/(2*r))
def window (r b x y z : ℝ) := smoothTransition ((8*r^2-((x-b)^2+y^2+z^2))/(4*r^2))
def gate (r c b t x y z : ℝ) := deriv (step r c) t * window r b x y z
def shift (r d t x y z : ℝ) := d * (gate r (5/2) (5/2) t x y z + gate r 6 1 t x y z)

def Flight (r d e f : ℝ) (x y z : ℝ → ℝ) : Prop :=
  e ≤ f ∧ ContinuousOn x (Icc e f) ∧ ContinuousOn y (Icc e f) ∧ ContinuousOn z (Icc e f) ∧
  ∀ u v : ℝ, e ≤ u → u ≤ v → v ≤ f →
    (x v - x u - ∫ t in u..v, shift r d t (x t) (y t) (z t))^2 +
      (y v-y u)^2 + (z v-z u)^2 ≤ (v-u)^2

def Leg (r d e X f Y : ℝ) : Prop := ∃ x y z, Flight r d e f x y z ∧
  x e = X ∧ x f = Y ∧ y e = 0 ∧ z e = 0 ∧ y f = 0 ∧ z f = 0

def Radar (r d e L s t : ℝ) : Prop :=
  Leg r d e 0 s L ∧ Leg r d s L t 0 ∧
  (∀ b, Leg r d e 0 b L → s ≤ b) ∧
  (∀ b a, Leg r d e 0 b L → Leg r d b L a 0 → t ≤ a)

def FromBall (r d a f : ℝ) : Prop := ∃ x y z, Flight r d 0 f x y z ∧
  (x 0)^2 + (y 0)^2 + (z 0)^2 ≤ a^2 ∧ x f = 4 ∧ y f = 0 ∧ z f = 0

set_option maxHeartbeats 1200000
variable {r d a c b t x y z : ℝ}

private lemma cs (r c : ℝ) : ContDiff ℝ 1 (step r c) := by
  exact (smoothTransition.contDiff (n:=1)).comp (f := fun t : ℝ => (t-c+r)/(2*r)) (by fun_prop)

private lemma nn (hr : 0 < r) (c t : ℝ) : 0 ≤ deriv (step r c) t := by
  have m : Monotone (step r c) := fun _ _ h => smoothTransition.monotone
    (div_le_div_of_nonneg_right (by linarith) (by positivity))
  exact m.deriv_nonneg

private lemma pre (hr : 0 < r) (h : t ≤ c-r) : step r c t = 0 :=
  smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity))
private lemma post (hr : 0 < r) (h : c+r ≤ t) : step r c t = 1 :=
  smoothTransition.one_of_one_le ((le_div_iff₀ (by positivity : 0 < 2*r)).2 (by linarith))

private lemma inactive (hr : 0 < r) (h : t < c-r ∨ c+r < t) : deriv (step r c) t = 0 := by
  rcases h with h|h
  · have e : step r c =ᶠ[𝓝 t] fun _ => (0:ℝ) := by
      filter_upwards [eventually_lt_nhds h] with u hu using pre hr hu.le
    exact ((hasDerivAt_const t (0:ℝ)).congr_of_eventuallyEq e).deriv
  · have e : step r c =ᶠ[𝓝 t] fun _ => (1:ℝ) := by
      filter_upwards [eventually_gt_nhds h] with u hu using post hr hu.le
    exact ((hasDerivAt_const t (1:ℝ)).congr_of_eventuallyEq e).deriv

private lemma miss (hr : 0 < r)
    (h : t < c-r ∨ c+r < t ∨ x ≤ b-3*r ∨ b+3*r ≤ x) : gate r c b t x y z = 0 := by
  by_cases ht : t < c-r ∨ c+r < t
  · simp [gate,inactive hr ht]
  have hsep : (3*r)^2 ≤ (x-b)^2 := by
    have hs : x ≤ b-3*r ∨ b+3*r ≤ x := by tauto
    rcases hs with hl|hl
    · nlinarith [mul_nonneg (show 0 ≤ b-x-3*r by linarith) (show 0 ≤ b-x+3*r by linarith)]
    · nlinarith [mul_nonneg (show 0 ≤ x-b-3*r by linarith) (show 0 ≤ x-b+3*r by linarith)]
  have w : window r b x y z = 0 := smoothTransition.zero_of_nonpos
    (div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg y, sq_nonneg z]) (by positivity))
  simp [gate,w]

private lemma onAxis (hr : 0 < r) (h : ∀ _ : c-r ≤ t, t ≤ c+r → b-2*r ≤ x ∧ x ≤ b+2*r) :
    gate r c b t x 0 0 = deriv (step r c) t := by
  by_cases ht : t < c-r ∨ c+r < t
  · simp [gate,inactive hr ht]
  push Not at ht
  obtain ⟨l,u⟩ := h ht.1 ht.2
  have w : window r b x 0 0 = 1 := by
    apply smoothTransition.one_of_one_le
    apply (le_div_iff₀ (by positivity : 0 < 4*r^2)).2
    nlinarith [mul_nonneg (sub_nonneg.mpr l) (sub_nonneg.mpr u)]
  simp [gate,w]

private lemma sign (hr : 0 < r) (hd : 0 ≤ d) (t x y z : ℝ) : 0 ≤ shift r d t x y z := by
  have pos (c b : ℝ) : 0 ≤ gate r c b t x y z := mul_nonneg (nn hr c t) (smoothTransition.nonneg _)
  exact mul_nonneg hd (add_nonneg (pos _ _) (pos _ _))

private lemma cg (r c b : ℝ) {x y z : ℝ → ℝ} {s : Set ℝ}
    (hx : ContinuousOn x s) (hy : ContinuousOn y s) (hz : ContinuousOn z s) :
    ContinuousOn (fun t => gate r c b t (x t) (y t) (z t)) s := by
  apply ((cs r c).continuous_deriv le_rfl).continuousOn.mul
  exact smoothTransition.continuous.comp_continuousOn
    (f := fun t => (8*r^2-((x t-b)^2+(y t)^2+(z t)^2))/(4*r^2)) (by fun_prop)

private lemma stepInt (r c d u v : ℝ) :
    (∫ t in u..v, d * deriv (step r c) t) = d*(step r c v - step r c u) := by
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := step r c) (fun t _ => ((cs r c).differentiable (by simp) t).hasDerivAt)
    (((cs r c).continuous_deriv le_rfl).intervalIntegrable _ _)]

variable {e f u v : ℝ} {X Y Z : ℝ → ℝ}
private lemma flightBound (h : Flight r d e f X Y Z) (l : e ≤ u) (m : u ≤ v) (j : v ≤ f) :
    |X v - X u - ∫ t in u..v, shift r d t (X t) (Y t) (Z t)| ≤ v-u := by
  rw [← sq_le_sq₀ (abs_nonneg _) (sub_nonneg.mpr m), sq_abs]
  linarith only [h.2.2.2.2 u v l m j, sq_nonneg (Y v-Y u),sq_nonneg (Z v-Z u)]

private lemma zeroInt (m : u ≤ v) (g : ℝ → ℝ) (h : ∀ t, u ≤ t → t ≤ v → g t = 0) :
    (∫ t in u..v, g t) = 0 := by
  rw [intervalIntegral.integral_congr (g := fun _ => 0) (by
    rw [uIcc_of_le m]; exact fun t ht => h t ht.1 ht.2), intervalIntegral.integral_zero]

private lemma upper (hr : 0 < r) (hd : 0 ≤ d) (h : Flight r d e f X Y Z)
    (l : e ≤ u) (m : u ≤ v) (j : v ≤ f) (side : v ≤ 5 ∨ 5 ≤ u) (hs : r < 1/50) :
    X v-X u ≤ v-u+d := by
  let C : ℝ := if v ≤ 5 then 5/2 else 6
  let g := fun t => shift r d t (X t) (Y t) (Z t)
  have cont : ContinuousOn g (Icc e f) := continuousOn_const.mul
    ((cg _ _ _ h.2.1 h.2.2.1 h.2.2.2.1).add (cg _ _ _ h.2.1 h.2.2.1 h.2.2.2.1))
  have ub : (∫ t in u..v, g t) ≤ ∫ t in u..v, d * deriv (step r C) t := by
    refine intervalIntegral.integral_mono_on m
      (ContinuousOn.intervalIntegrable_of_Icc m (cont.mono (Icc_subset_Icc l j)))
      ((continuous_const.mul ((cs r C).continuous_deriv le_rfl)).intervalIntegrable _ _) ?_
    intro t ht
    obtain ⟨ht1,ht2⟩ := ht
    apply mul_le_mul_of_nonneg_left _ hd
    have gb (c b : ℝ) : gate r c b t (X t) (Y t) (Z t) ≤ deriv (step r c) t :=
      mul_le_of_le_one_right (nn hr c t) (smoothTransition.le_one _)
    by_cases h5 : v ≤ 5
    · simp only [C,if_pos h5,miss (t:=t) (c:=6) (b:=1) hr (Or.inl (by linarith)),add_zero]
      exact gb _ _
    · have hu := side.resolve_left h5
      simp only [C,if_neg h5,miss (t:=t) (c:=5/2) (b:=5/2) hr (Or.inr (Or.inl (by linarith))),zero_add]
      exact gb _ _
  rw [stepInt] at ub
  have b : d*(step r C v-step r C u) ≤ d := mul_le_of_le_one_right hd
    (by linarith only [show step r C v ≤ 1 from smoothTransition.le_one _, show 0 ≤ step r C u from smoothTransition.nonneg _])
  have h1 := (abs_le.mp (flightBound h l m j)).2
  dsimp [g] at ub
  linarith only [ub,b,h1]

private lemma axis {P Q : ℝ} (he : e ≤ f) (X : ℝ → ℝ) (hp : X e = P) (hq : X f = Q)
    (ct : Continuous X) (h : ∀ u v, e ≤ u → u ≤ v → v ≤ f →
    (X v - X u - ∫ t in u..v, shift r d t (X t) 0 0)^2 = (v-u)^2) : Leg r d e P f Q := by
  refine ⟨X, fun _ => 0, fun _ => 0, ⟨he,ct.continuousOn,continuousOn_const,continuousOn_const,?_⟩,
    hp,hq,rfl,rfl,rfl,rfl⟩
  intro u v l m j
  simp only [sub_self,zero_pow (by decide : 2 ≠ 0),add_zero]
  exact (h u v l m j).le

private lemma line {P Q : ℝ} (he : e ≤ f) (X : ℝ → ℝ) (hp : X e = P) (hq : X f = Q)
    (ct : Continuous X) (h : ∀ u v, (X v-X u)^2 = (v-u)^2)
    (off : ∀ t, e ≤ t → t ≤ f → shift r d t (X t) 0 0 = 0) : Leg r d e P f Q := by
  apply axis he X hp hq ct
  intro u v l m j
  rw [zeroInt m _ (fun t a b => off t (l.trans a) (b.trans j)), sub_zero, h]

private lemma ride {L : ℝ} (hr : 0 < r) (he : e ≤ f) (p : e ≤ c-r) (q : c+r ≤ f)
    (arrival : f-e+d = L) (onPath : ∀ t, e ≤ t → t ≤ f →
    shift r d t (t-e+d*step r c t) 0 0 = d * deriv (step r c) t) : Leg r d e 0 f L := by
  have ct := (cs r c).continuous
  refine axis he (fun t => t-e+d*step r c t) (by simp [pre hr p])
    (by simpa [post hr q] using arrival) (by fun_prop) ?_
  intro u v l m j
  have heq : (∫ t in u..v, shift r d t (t-e+d*step r c t) 0 0) =
      ∫ t in u..v, d * deriv (step r c) t := by
    apply intervalIntegral.integral_congr; rw [uIcc_of_le m]
    exact fun t ht => onPath t (l.trans ht.1) (ht.2.trans j)
  rw [heq, stepInt]; ring

private lemma radar {L s : ℝ} (hr : 0 < r) (hd : 0 ≤ d)
    (out : Leg r d e 0 s L) (back : Leg r d s L (s+L) 0)
    (optimal : ∀ b, Leg r d e 0 b L → s ≤ b) : Radar r d e L s (s+L) := by
  refine ⟨out,back,optimal,?_⟩
  rintro b t hb ⟨x,y,z,h,hb',ht',_⟩
  have hi := (abs_le.mp (flightBound h le_rfl h.1 le_rfl)).1
  have nn' : 0 ≤ ∫ u in b..t, shift r d u (x u) (y u) (z u) :=
    intervalIntegral.integral_nonneg h.1 fun _ _ => sign hr hd _ _ _ _
  linarith only [optimal b hb,hi,nn',hb',ht']

private lemma noGain (h : Flight r d e f X Y Z)
    (misses : ∀ t, e ≤ t → t ≤ f → shift r d t (X t) (Y t) (Z t) = 0) : X f-X e ≤ f-e := by
  have b := (abs_le.mp (flightBound h le_rfl h.1 le_rfl)).2
  rw [zeroInt h.1 _ misses,sub_zero] at b; exact b

private lemma clear (hr : 0 < r) (h : t < 5/2-r ∨ 5/2+r < t ∨ x ≤ 5/2-3*r ∨ 5/2+3*r ≤ x)
    (k : t < 6-r ∨ 6+r < t ∨ x ≤ 1-3*r ∨ 1+3*r ≤ x) : shift r d t x y z = 0 := by
  simp only [shift,miss hr h,miss hr k,add_zero,mul_zero]

private lemma reference {L : ℝ} (hr : 0 < r) (hs : r < 1/50) (hd : 0 ≤ d) (hdr : d < r)
    (hl : 0 < L) (hu : L ≤ 4) : Leg r d (1/2) 0 (L+1/2) L ∧
      ∀ b, Leg r d (1/2) 0 b L → L+1/2 ≤ b := by
  constructor
  · refine line (by linarith) (fun t => t-1/2) (by ring) (by ring) (by fun_prop) (by intros; ring) ?_
    intro t lo hi; apply clear hr
    · by_cases hc : 5/2+r < t
      · exact Or.inr (Or.inl hc)
      · right; right; left; linarith
    · left; linarith
  · rintro b ⟨x,y,z,h,hx,hb,_⟩
    by_contra! he
    have bnd := noGain h (by
      intro t lo hi
      have vel := upper hr hd h le_rfl lo hi (Or.inl (by linarith)) hs
      apply clear hr
      · by_cases hc : 5/2+r < t
        · exact Or.inr (Or.inl hc)
        · exact Or.inr (Or.inr (Or.inl (by linarith)))
      · left; linarith)
    linarith

private lemma aperture (ha : a ≤ 1/10) (hr : 0 < r) (hra : 8*r < a) (hd : 0 ≤ d)
    (hdr : d < r) : IsLeast {f | FromBall r d a f} (4-a) := by
  constructor
  · have reach : Leg r d 0 a (4-a) 4 := by
      refine line (by linarith) (fun t => t+a) (by ring) (by ring) (by fun_prop) (by intros; ring) ?_
      intro t lo hi
      apply clear hr
      · by_cases hc : t < 5/2-r
        · exact Or.inl hc
        · right; right; right; linarith
      · left; linarith
    obtain ⟨x,y,z,h,hx,hf,hy,hz,hy',hz'⟩ := reach
    exact ⟨x,y,z,h,by simp [hx,hy,hz],hf,hy',hz'⟩
  · rintro f ⟨x,y,z,h,hball,hf,_⟩
    have ha' : x 0 ≤ a := by nlinarith [sq_nonneg (y 0),sq_nonneg (z 0)]
    by_contra! he
    have bnd := noGain h (by
      intro t lo hi
      have vel := upper hr hd h lo hi le_rfl (Or.inl (by linarith)) (by linarith)
      apply clear hr
      · by_cases hc : t < 5/2-r
        · exact Or.inl hc
        · right; right; right; linarith
      · left; linarith)
    linarith
theorem outbound (a r d : ℝ) (ha : a ≤ 1/10) (hr : 0 < r) (hra : 8*r < a)
    (hd : 0 ≤ d) (hdr : d < r) :
    Radar r d 0 4 (4-d) (8-d) ∧ Radar r d 5 (3/2) (13/2-d) (8-d) ∧
    Radar r d (1/2) 4 (9/2) (17/2) ∧ Radar r d (1/2) (3/2) 2 (7/2) ∧
    IsLeast {f | FromBall r d a f} (4-a) ∧ 4-a < 4-d ∧
    (∀ t, shift r d t 0 0 0 = 0 ∧ shift r d t (3/2) 0 0 = 0 ∧ shift r d t 4 0 0 = 0) := by
  have hs : r < 1/50 := by linarith
  have tail (k : ℝ) (hk : 8-d ≤ k) (s L : ℝ) (eq : k = s+L) (hp : 0 < L) (hs' : 3 < s) :
      Leg r d s L k 0 := by
    refine line (by linarith) (fun t => k-t) (by linarith) (by ring) (by fun_prop) (by intros; ring) ?_
    intro t lo hi
    apply clear hr
    · right; left; linarith
    · by_cases hh : 6+r < t
      · exact Or.inr (Or.inl hh)
      · right; right; right; linarith
  have optimum (s L b : ℝ) (side : s+L ≤ 5 ∨ 5 ≤ s) (h : Leg r d s 0 b L) : s+L-d ≤ b := by
    by_contra! hi
    obtain ⟨x,y,z,h,hx,hb,_⟩ := h
    have bd := upper hr hd h le_rfl h.1 le_rfl (side.imp_left fun h5 => by linarith) hs
    linarith
  have marg (u t : ℝ) : 0 ≤ d * step r u t ∧ d * step r u t ≤ d :=
    ⟨mul_nonneg hd (smoothTransition.nonneg _),mul_le_of_le_one_right hd (smoothTransition.le_one _)⟩
  refine ⟨?_,?_,?_,?_,aperture ha hr hra hd hdr,by linarith,?_⟩
  · rw [show 8-d = (4-d)+4 by ring]
    refine radar hr hd ?_ (tail _ (by linarith) _ _ rfl (by norm_num) (by linarith)) ?_
    · refine ride (c:=5/2) hr (by linarith) (by linarith) (by linarith) (by ring) ?_
      intro t lo hi
      have g := marg (5/2) t
      unfold shift
      rw [miss (t:=t) (c:=6) (b:=1) hr (Or.inl (by linarith)),add_zero]
      rw [onAxis hr (t:=t) (c:=5/2) (b:=5/2) (x:=t-0+d*step r (5/2) t) (by intros; constructor <;> linarith [g.1,g.2])]
    · intro b h; simpa using optimum 0 4 b (Or.inl (by norm_num)) h
  · rw [show 8-d = (13/2-d)+3/2 by ring]
    refine radar hr hd ?_ (tail _ (by linarith) _ _ rfl (by norm_num) (by linarith)) ?_
    · refine ride (c:=6) hr (by linarith) (by linarith) (by linarith) (by ring) ?_
      intro t lo hi
      have g := marg 6 t
      unfold shift
      rw [miss (t:=t) (c:=5/2) (b:=5/2) hr (Or.inr (Or.inl (by linarith))),zero_add]
      rw [onAxis hr (t:=t) (c:=6) (b:=1) (x:=t-5+d*step r 6 t) (by intros; constructor <;> linarith [g.1,g.2])]
    · intro b h; linarith [optimum 5 (3/2) b (Or.inr le_rfl) h]
  · obtain ⟨out,lower⟩ := reference (L:=4) hr hs hd hdr (by norm_num) le_rfl
    rw [show (17:ℝ)/2 = (4+1/2)+4 by norm_num, show (9:ℝ)/2 = 4+1/2 by norm_num]
    exact radar hr hd out (tail _ (by linarith) _ _ rfl (by norm_num) (by norm_num)) lower
  · obtain ⟨out,lower⟩ := reference (L:=3/2) hr hs hd hdr (by norm_num) (by norm_num)
    rw [show (3:ℝ)/2 + 1/2 = 2 by norm_num] at out lower
    rw [show (7:ℝ)/2 = 2+3/2 by norm_num]
    refine radar hr hd out ?_ lower
    refine line (by norm_num) (fun t => 7/2-t) (by ring) (by ring) (by fun_prop) (by intros; ring) ?_
    intro t lo hi
    apply clear hr
    · right; right; left; linarith
    · left; linarith
  · intro t
    refine ⟨clear hr ?_ ?_,clear hr ?_ ?_,clear hr ?_ ?_⟩
    all_goals right; right; first | left; linarith | right; linarith
end Aperture32
