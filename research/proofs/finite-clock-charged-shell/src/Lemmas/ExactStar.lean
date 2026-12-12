import Lemmas.DirectionalJet
import Lemmas.ShellPoisson
import Lemmas.ShellRegional
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
namespace ShellTensor
abbrev U (x : X) := starU (rad x)
abbrev B (i : I) := D i U
theorem nz (x : X) : U x ≠ 0 := by have := shellProfile.2.1 (rad x); dsimp [U]; linarith
private theorem along (f : X → ℝ) (hf : ContDiff ℝ ∞ f) (x : X) (i : I) : HasDerivAt (fun s : ℝ => f (x+s • basis i)) (D i f x) 0 := by
  have h : DifferentiableAt ℝ (fun s : ℝ => f (x+s • basis i)) 0 := by apply (hf.differentiable (by simp) _).comp <;> first | simp | fun_prop
  exact h.hasDerivAt
private theorem shift (x : X) (s : ℝ) : rad (x+s • basis 0) = rad x := by simp [rad,basis,Fin.sum_univ_three]
theorem B0 (x : X) : B 0 x = 0 := by simp [B,D,U,shift]
theorem rhoU0 (x : X) : D 0 (fun y => starDensity (rad y)*U y) x = 0 := by simp [D,U,shift]
theorem DB0 (i : I) (x : X) : D 0 (B i) x = 0 := by rw [show D 0 (B i) x = D i (B 0) x from (directionalJet U shellRegional.1 i 0).2.2 x]; simp [D,B0]
private abbrev du (x : X) (i : I) := along U shellRegional.1 x i
private abbrev db (x : X) (i j : I) := along (B j) (directionalJet U shellRegional.1 j 0).2.1 x i
private theorem dc (c : ℝ) (i : I) (x : X) : D i (fun _ => c) x = 0 := by simp [D]
private theorem dMet (i : I) (x : X) : D i (fun y => U y ^ 2) x = 2 * U x * B i x := by
  exact ((du x i).pow 2).deriv.trans (by simp [B])
private theorem dTime (i : I) (x : X) : D i (fun y => -1 / U y ^ 2) x = 2 * B i x / U x ^ 3 := by
  refine ((hasDerivAt_const 0 (-1:ℝ)).div ((du x i).pow 2) (by simpa using pow_ne_zero 2 (nz x))).deriv.trans ?_; simp; field_simp [nz] <;> ring
private theorem dA (i : I) (x : X) : D i (fun y => 1 / U y) x = -B i x / U x ^ 2 := by
  refine ((hasDerivAt_const 0 (1:ℝ)).div (du x i) (by simpa using nz x)).deriv.trans ?_; simp [B] <;> ring
private theorem dMono (i j : I) (c : ℝ) (n : ℕ) (x : X) : D i (fun y => c * B j y / U y ^ n) x = c * D i (B j) x / U x ^ n - c * B j x * n * U x ^ (n-1) * B i x / (U x ^ n)^2 := by
  refine (((db x i j).const_mul c).div ((du x i).pow n) (by simpa using pow_ne_zero n (nz x))).deriv.trans ?_; simp only [Pi.pow_apply,zero_smul,add_zero]; field_simp [nz] <;> ring
def M (c : ℝ) (j : I) (n : ℕ) (x : X) := c * B j x / U x ^ n
private theorem dM (i j : I) (c : ℝ) (n : ℕ) (x : X) : D i (M c j n) x = c * D i (B j) x / U x ^ n - c * B j x * n * U x ^ (n-1) * B i x / (U x ^ n)^2 := dMono ..
def C (k a b : I) : X → ℝ :=
  if k = 0 then if a = 0 ∧ b ≠ 0 then M (-1) b 1 else if b = 0 ∧ a ≠ 0 then M (-1) a 1 else fun _ => 0
  else if a = 0 ∧ b = 0 then M (-1) k 5 else if a = 0 ∨ b = 0 then fun _ => 0
  else if k = a then M 1 b 1 else if k = b then M 1 a 1 else if a = b then M (-1) k 1 else fun _ => 0
set_option maxHeartbeats 2800000 in
theorem connC (x : X) (k a b : I) : conn starU x k a b = C k a b x := by
  fin_cases k <;> fin_cases a <;> fin_cases b <;> simp [conn,gi,g,C,M,Fin.sum_univ_four,← show (fun y => starU (rad y)) = U from rfl, dMet,dTime,dc,B0] <;> field_simp [nz] <;> ring
def FF (a b : I) : X → ℝ := if a = 0 ∧ b ≠ 0 then M 1 b 2 else if b = 0 ∧ a ≠ 0 then M (-1) a 2 else fun _ => 0
def FU (a b : I) : X → ℝ := if a = 0 ∧ b ≠ 0 then M (-1) b 2 else if b = 0 ∧ a ≠ 0 then M 1 a 2 else fun _ => 0
private theorem fieldF (x : X) (a b : I) : F starU x a b = FF a b x := by
  fin_cases a <;> fin_cases b <;> simp [F,A,FF,M,dA,dc,B0, -one_div] <;> ring
private theorem fieldUp (x : X) (a b : I) : Fup starU x a b = FU a b x := by
  fin_cases a <;> fin_cases b <;> simp [Fup,fieldF,FF,FU,M,gi,Fin.sum_univ_four] <;> field_simp [nz] <;> ring
abbrev lap (x : X) := D 1 (B 1) x + D 2 (B 2) x + D 3 (B 3) x
abbrev q (x : X) := (B 1 x)^2 + (B 2 x)^2 + (B 3 x)^2
private theorem symmB (i j : I) (x : X) : D i (B j) x = D j (B i) x := (directionalJet U shellRegional.1 j i).2.2 x
private theorem lapP (x : X) : lap x = -4 * Real.pi * starDensity (rad x) * (U x)^3 := by have h := shellPoisson x; rw [Fin.sum_univ_three] at h; exact h
private def RicVal (a b : I) (x : X) : ℝ :=
 if a = 0 ∧ b = 0 then -lap x / U x^5 + q x / U x^6
 else if a = 0 ∨ b = 0 then 0
 else (if a = b then -lap x / U x + q x / U x^2 else 0) - 2 * B a x * B b x / U x^2
private theorem dbzero (i : I) (x : X) : D i (B 0) x = 0 := by rw [show B 0 = fun _ => 0 from funext B0]; exact dc ..
set_option maxHeartbeats 4400000 in
private theorem ricVal (x : X) (a b : I) : ric starU x a b = RicVal a b x := by
  fin_cases a <;> fin_cases b <;> simp [ric,connC,C,Fin.sum_univ_four,dM,dc,DB0,dbzero,B0,symmB,RicVal,lap,q] <;> try simp [M,B0,DB0,symmB] <;> field_simp [nz] <;> ring
private theorem scalarV (x : X) : scalarR starU x = -2 * lap x / U x^3 := by simp [scalarR,ricVal,RicVal,gi,Fin.sum_univ_four,q]; field_simp [nz]; ring
private theorem einstein (x : X) (a b : I) : ric starU x a b - g starU x a b * scalarR starU x / 2 = 8 * Real.pi * stress starU starDensity x a b := by
  fin_cases a <;> fin_cases b <;> simp [ricVal,RicVal,scalarV,stress,fieldF,fieldUp,FF,FU,M,gi,g,lowerFlow,flow,axis,Fin.sum_univ_four,lapP,q] <;> field_simp [nz,Real.pi_ne_zero] <;> ring
private theorem maxwell (x : X) (a : I) : (∑ b, (D b (fun y => Fup starU y a b) x + ∑ j, (conn starU x a b j * Fup starU x j b + conn starU x b b j * Fup starU x a j))) = 4 * Real.pi * current starU starDensity x a := by
  have h := lapP x
  fin_cases a <;> simp [fieldUp,FU,connC,C,dM,dc,DB0,dbzero,B0,Fin.sum_univ_four,current,flow,axis] <;> try simp [M]
  all_goals field_simp [nz] <;> try ring <;> dsimp only [lap] at h <;> linear_combination -(U x) * h
private theorem bianchi (x : X) (a b c : I) : D a (fun y => F starU y b c) x + D b (fun y => F starU y c a) x + D c (fun y => F starU y a b) x = 0 := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [fieldF,FF,dM,dc,DB0,dbzero,B0,symmB] <;> ring
private theorem flowU (x : X) : dotG starU x (flow starU x) (flow starU x) = -1 := by simp [dotG,flow,axis,g,Fin.sum_univ_four]; field_simp [nz]
private theorem conserv (x : X) : (∑ a, (D a (fun y => current starU starDensity y a) x + ∑ b, conn starU x a a b * current starU starDensity x b)) = 0 := by simp [current,flow,axis,connC,C,M,Fin.sum_univ_four,rhoU0,dc,B0]
private theorem force (x : X) (a : I) : (∑ b, flow starU x b * (D b (fun y => flow starU y a) x + ∑ c, conn starU x a b c * flow starU x c)) = ∑ b, ∑ c, gi starU x a b * F starU x b c * flow starU x c := by
  fin_cases a <;> simp [connC,C,fieldF,FF,flow,axis,M,gi,Fin.sum_univ_four,dc,← show B 0 = D 0 (fun y => starU (rad y)) from rfl,B0] <;> field_simp [nz] <;> ring
end ShellTensor
open ShellTensor
theorem exactStar : ExactChargedDust starU starDensity := fun x => ⟨einstein x,maxwell x,bianchi x,flowU x,conserv x,force x⟩
end
