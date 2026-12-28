import Mathlib

noncomputable section
namespace EchoBudget32
open Real

def within (K M F : ℝ) : Prop :=
  ∃ (n : ℕ) (w x : Fin n → ℝ), (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1 ∧
    (∀ i, 0 ≤ x i ∧ x i ≤ K) ∧ ∑ i, w i * x i ≤ M ∧
    (∑ i, w i * cos (x i))^2 + (∑ i, w i * sin (x i))^2 ≤ F

def pair (K M F : ℝ) : Prop :=
  ∃ p t : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ 0 ≤ t ∧ t ≤ K ∧ p*t ≤ M ∧
    1 - 2*p*(1-p)*(1-cos t) ≤ F

private def turn (y : ℝ) := π - 2 * arctan y
private def price (y : ℝ) := (1+y^2) * turn y / 2
private def cotan (x : ℝ) := sin x / (1-cos x)

private lemma posTurn (y : ℝ) : 0 < turn y := by
  unfold turn; linarith [arctan_lt_pi_div_two y]

private lemma turnCos (y : ℝ) : 1 - cos (turn y) = 2/(1+y^2) := by
  rw [turn, cos_pi_sub, cos_two_mul, cos_arctan, div_pow, Real.sq_sqrt (by positivity)]
  ring

private lemma turnSin (y : ℝ) : sin (turn y) = 2*y/(1+y^2) := by
  rw [turn, sin_pi_sub, sin_two_mul, cos_arctan, sin_arctan]
  rw [mul_assoc, div_mul_div_comm, ← sq, Real.sq_sqrt (by positivity)]
  ring

private lemma wrap (x : ℝ) (hx : 0 ≤ x) (h : 0 < 1 - cos x) : turn (cotan x) ≤ x := by
  by_cases hbig : 2*π ≤ x
  · unfold turn; linarith [neg_pi_div_two_lt_arctan (cotan x)]
  have h0 : 0 < x := hx.lt_of_ne (by rintro rfl; simp at h)
  have s := sin_pos_of_pos_of_lt_pi (x := x/2) (by linarith) (by linarith)
  have eq : cotan x = tan (π/2 - x/2) := by
    rw [cotan, tan_pi_div_two_sub, tan_eq_sin_div_cos, inv_div]
    apply (div_eq_div_iff h.ne' s.ne').2
    have hh : 2 * (x/2) = x := by ring
    have e1 := sin_two_mul (x/2)
    have e2 := cos_two_mul (x/2)
    rw [hh] at e1 e2
    rw [e1, e2]
    nlinarith [congrArg (fun a : ℝ => a * cos (x/2)) (sin_sq_add_cos_sq (x/2))]
  rw [turn, eq, arctan_tan (by linarith) (by linarith)]
  linarith

private lemma dturn (y : ℝ) : HasDerivAt turn (-2/(1+y^2)) y := by
  convert (((hasDerivAt_arctan y).const_mul 2).const_sub π) using 1
  · funext x; dsimp [turn]
  · ring

private lemma priceConvex : ConvexOn ℝ Set.univ price := by
  have d1 : ∀ y, HasDerivAt price (y*turn y - 1) y := by
    intro y
    convert (((((hasDerivAt_id' y).fun_pow 2).const_add 1).mul (dturn y)).div_const 2) using 1
    · funext x; dsimp [price]
    · norm_num; have : 0 < 1 + y^2 := by positivity
      field_simp; ring
  have d2 : ∀ y, HasDerivAt (deriv price) (turn y - sin (turn y)) y := by
    rw [show deriv price = fun y => y*turn y - 1 from funext fun y => (d1 y).deriv]
    intro y
    convert (((hasDerivAt_id' y).mul (dturn y)).sub_const 1) using 1
    rw [turnSin]; ring
  refine convexOn_of_deriv2_nonneg' (convex_univ) (fun y _ => (d1 y).differentiableAt.differentiableWithinAt)
    (fun y _ => (d2 y).differentiableAt.differentiableWithinAt) ?_
  intro y _
  change 0 ≤ deriv (deriv price) y
  rw [(d2 y).deriv]
  exact sub_nonneg.mpr (sin_le (posTurn y).le)

private lemma trigCost (x : ℝ) (hx : 0 ≤ x) :
    (1-cos x) * cotan x = sin x ∧ (1-cos x) * price (cotan x) ≤ x := by
  rcases (sub_nonneg.mpr (cos_le_one x)).eq_or_lt with e|h
  · have c : cos x = 1 := by linarith
    have s : sin x = 0 := by nlinarith [sin_sq_add_cos_sq x]
    simp [c,s,hx]
  have aux : (1-cos x) * (1+(cotan x)^2) = 2 := by
    rw [cotan]; field_simp; nlinarith [sin_sq_add_cos_sq x]
  refine ⟨by rw [cotan, mul_div_cancel₀ _ h.ne'], ?_⟩
  rw [price, ← mul_div_assoc, ← mul_assoc, aux]
  linarith [wrap x hx h]

private lemma disk {n : ℕ} (w x : Fin n → ℝ) (hw : ∀ i, 0 ≤ w i) (h : ∑ i, w i = 1) :
    (∑ i, w i * cos (x i))^2 + (∑ i, w i * sin (x i))^2 ≤ 1 := by
  let a := ∑ i, w i * cos (x i)
  let b := ∑ i, w i * sin (x i)
  have aux : ∑ i, w i * ((cos (x i)-a)^2+(sin (x i)-b)^2) =
      ∑ i, (w i * (1+a^2+b^2) - 2*a*(w i*cos (x i)) - 2*b*(w i*sin (x i))) := by
    apply Finset.sum_congr rfl; intro i _
    linear_combination w i * (sin_sq_add_cos_sq (x i))
  have nn : 0 ≤ ∑ i, w i * ((cos (x i)-a)^2+(sin (x i)-b)^2) :=
    Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (by positivity)
  rw [aux, Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul,
    ← Finset.mul_sum, ← Finset.mul_sum, h] at nn
  change 0 ≤ 1 * (1+a^2+b^2) - 2*a*a - 2*b*b at nn
  change a^2 + b^2 ≤ 1
  nlinarith
theorem echo_frontier (K M F : ℝ) : within K M F ↔ pair K M F := by
  constructor
  · rintro ⟨n,w,x,hw,h,hx,hm,hf⟩
    let a := ∑ i, w i * cos (x i)
    let b := ∑ i, w i * sin (x i)
    let d := 1-a
    have hball : a^2 + b^2 ≤ 1 := disk w x hw h
    change a^2 + b^2 ≤ F at hf
    have hk : 0 ≤ K := by
      obtain ⟨i,_,_⟩ := Finset.exists_ne_zero_of_sum_ne_zero (h.trans_ne one_ne_zero)
      exact (hx i).1.trans (hx i).2
    have hm0 : 0 ≤ M := le_trans (Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (hx i).1) hm
    by_cases hd : 0 < d
    case neg =>
      refine ⟨0,0,by norm_num,by norm_num,le_rfl,hk,by simpa using hm0,?_⟩
      simp only [mul_zero,zero_mul,sub_zero]
      unfold d at hd; nlinarith [sq_nonneg b, sq_nonneg (a-1)]
    let v := fun i => w i * (1 - cos (x i)) / d
    let c := fun i => cotan (x i)
    let y := b / d
    have hv : ∀ i, 0 ≤ v i := fun i => div_nonneg (mul_nonneg (hw i) (sub_nonneg.mpr (cos_le_one _))) hd.le
    have hsum : ∑ i, v i = 1 := by
      simp only [v, ← Finset.sum_div, mul_sub, mul_one, Finset.sum_sub_distrib, h]
      exact div_self hd.ne'
    have hy : ∑ i, v i * c i = y := by
      calc
        _ = ∑ i, w i * sin (x i) / d := by
          apply Finset.sum_congr rfl; intro i _
          dsimp [v,c]
          rw [div_mul_eq_mul_div, mul_assoc, (trigCost _ (hx i).1).1]
        _ = y := (Finset.sum_div _ _ _).symm
    have hcost : d * price y ≤ M := by
      have e := priceConvex.map_sum_le (t := Finset.univ) (p := c) (w := v)
        (fun i _ => hv i) hsum (fun _ _ => Set.mem_univ _)
      simp only [smul_eq_mul, hy] at e
      apply le_trans (mul_le_mul_of_nonneg_left e hd.le)
      rw [Finset.mul_sum]
      apply le_trans _ hm
      apply Finset.sum_le_sum; intro i _
      dsimp [v,c]
      rw [← mul_assoc, mul_div_cancel₀ _ hd.ne', mul_assoc]
      exact mul_le_mul_of_nonneg_left (trigCost _ (hx i).1).2 (hw i)
    have hcap : turn y ≤ K := by
      by_contra! bad
      have strict : ∀ i, v i ≠ 0 → y < c i := by
        intro i hn
        have hpos : 0 < 1 - cos (x i) := by
          refine (sub_nonneg.mpr (cos_le_one _)).lt_of_ne ?_
          intro hzero; exact hn (by simp [v, ← hzero])
        have hs : turn (c i) < turn y := (wrap _ (hx i).1 hpos).trans_lt ((hx i).2.trans_lt bad)
        apply arctan_strictMono.lt_iff_lt.mp
        unfold turn at hs; linarith
      obtain ⟨i,hi,hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero (hsum.trans_ne one_ne_zero)
      have hlt : ∑ j, v j * y < ∑ j, v j * c j := by
        apply Finset.sum_lt_sum
        · intro j _
          by_cases hj : v j = 0
          · simp [hj]
          exact mul_le_mul_of_nonneg_left (strict j hj).le (hv j)
        · exact ⟨i,hi,mul_lt_mul_of_pos_left (strict i hne) ((hv i).lt_of_ne (Ne.symm hne))⟩
      rw [← Finset.sum_mul, hsum, one_mul, hy] at hlt
      exact lt_irrefl _ hlt
    let p := d*(1+y^2)/2
    have pval : 2*d*p = d^2+b^2 := by dsimp [p,y]; field_simp
    have bound : p ≤ 1 := by
      apply le_of_mul_le_mul_left _ (show 0 < 2*d by positivity)
      rw [pval]; dsimp [d]; nlinarith
    refine ⟨p,turn y,by unfold p; positivity,bound,(posTurn y).le,hcap,?_,?_⟩
    · convert hcost using 1; rw [price]; unfold p; ring
    · have ep : p*(1-cos (turn y)) = d := by
        rw [turnCos]; dsimp [p]; have hden : 0 < 1+y^2 := by positivity
        field_simp
      rw [show 2*p*(1-p)*(1-cos (turn y)) = 2*(1-p)*d by linear_combination 2*(1-p)*ep]
      dsimp [d] at pval ⊢; nlinarith
  · rintro ⟨p,t,hp,hp1,ht,htk,hm,hf⟩
    refine ⟨2, ![1-p,p], ![0,t], ?_, ?_, ?_, ?_, ?_⟩
    · intro i; fin_cases i <;> simp <;> linarith
    · simp [Fin.sum_univ_two]
    · intro i; fin_cases i <;> simp [ht,htk,ht.trans htk]
    · simpa [Fin.sum_univ_two] using hm
    · simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,cos_zero,sin_zero]
      apply le_trans _ hf
      apply le_of_eq
      linear_combination p^2 * sin_sq_add_cos_sq t
end EchoBudget32
