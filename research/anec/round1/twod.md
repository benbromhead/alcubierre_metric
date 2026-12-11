# 2D testbed (task #3, TwoD): achronal ANEC for CFTs in curved 1+1 and in semiclassical dilaton gravity

## Verdict
- **V0. In 1+1 dimensions achronal ANEC is TRUE for local unitary CFT matter, and it is kinematic: it holds on every complete achronal null geodesic of every background, self-consistent or not.** Sharp form (Theorem T): ∫_γ ⟨T_λλ⟩ φ(λ)² dλ ≥ −(c/12π) ∫ φ'(λ)² dλ for all real φ ∈ C_c^∞(ℝ); with φ = F(λ/L) the right side is −c‖F'‖²/(12πL) → 0. Variants: S1 true (hence S2); S3 void (no transverse directions). For the free massless scalar this is not new: Wald–Yurtsever 1991 [THEOREM, PRD 44, 403, abstract] and Flanagan gr-qc/0208066 eq. (1.11) [THEOREM]. Added here: general central charge, explicit window bound, sharp achronality threshold, Lean-checked kernel lemma, RST/JT checks, 4D obstruction.
- **V1 (sketch).** Every sign and coefficient of the coordinator's sketch is correct [VERIFIED A1, A2; THEOREM: stress tensor = Flanagan 0208066 (2.5) = Almheiri–Polchinski 1402.6334 (5.1)–(5.2); QI = Flanagan 9706006 (1.8),(2.5); general c = Fewster–Hollands math-ph/0412028 Thm 4.1]. Its conclusion "A ≥ boundary term" is not the right statement: the g'²/g form of Flanagan's bound assumes g' → 0 at ±∞ (sentence after his (2.21)), false for g = e^{−2w}. In the un-integrated form the anomaly and the QI bound cancel identically [VERIFIED A2, 4th residual] and no boundary term survives.
- **V2 (boundary term, counterexamples).** B = (c/12π)[e^{−2w} w_u] = (c/12π)[dw/dλ]_{−∞}^{+∞} is chart-dependent, vanishes identically in the affine chart, and on a complete geodesic vanishes whenever A converges (Lemma R). No violation exists with all of {complete, achronal, local unitary CFT, convergent or smoothly cut-off integral}. Dropping any one gives an explicit violation: non-achronal dS₂ quotient, A = (c/48)(1 − 1/α²) < 0 for α < 1 [VERIFIED A3]; incomplete (half-line averages unbounded below, F–H (4.38)–(4.39) [THEOREM]); sharp cut-offs (liminf = −∞ [VERIFIED B5]); non-local boundary coupling (Maldacena–Qi 1804.00491 (2.10): ∫T_{X⁺X⁺}dX⁺ = −2φ_r < 0 [THEOREM]).
- **V3 (checks).** 5 backgrounds (two bumps, FRW₂, dS₂, AdS₂), 3 excited-state families (B2, B4, B5), windowed QI (B3): all agree with the closed forms to 10 digits [VERIFIED A3, B1–B5].
- **V4 (back-reaction).** RST/CGHS: with RST's reflecting boundary at φ_cr there is no complete null geodesic (conjecture vacuous); on rays completed through the linear-dilaton vacuum A > 0 in all 9 cases computed, although the quantum flux alone is negative away from the shock [VERIFIED C1, C2]. JT + CFT with local conformal boundary conditions: A = ⟨P⟩ ≥ 0 [VERIFIED A3, B4]. By Theorem T every solution of any 2D dilaton gravity + local unitary CFT obeys achronal ANEC.
- **V5 (4D).** The 2D proof does not carry over, and its statement is false in 4D without self-consistency (Urban–Olum 0910.5925; Fewster–Roman gr-qc/0209036). 2D gives consistency, not evidence, for the 4D conjecture.
- **Gaps.** (i) H2 below is a theorem for c = 1 (all states) and for any unitary CFT on the Fewster–Hollands domain 𝒟; for arbitrary locally normal states of a general CFT it is [INFERENCE]. (ii) Non-conformal 2D matter is not covered (no null QEI is expected there, F–H §4.2, text after (4.25); Verch math-ph/9904036 covers massive theories in flat 2D only). (iii) Status of non-local couplings is a definitional question for the statement task [OPEN].

## Setup and Theorem T
Conventions as in decisions.md. (M,g) a 2D spacetime, γ a complete null geodesic with affine λ ∈ ℝ, matter a unitary CFT; c > 0 is the central charge of the chiral half T_uu(u) that γ crosses (c_L or c_R).
**H1 (chart).** γ has a neighbourhood with double-null coordinates, g = −e^{2w} du dv, γ = {v = v₀}, u strictly monotone on γ with range I = (u₋,u₊). Then Γ^u_uu = 2w_u, dλ = e^{2w}du, T_λλ = e^{−4w}T_uu, A = ∫_I e^{−2w}T_uu du, and conservation plus the trace anomaly T^a_a = cR/24π give T_uu = (c/12π)(w_uu − w_u²) + t(u) with t a function of u alone [VERIFIED A1].
**H2 (state).** t obeys the line QEI on I: ∫_I ψ² t du ≥ −(c/12π) ∫_I ψ'² du for every real ψ ∈ C_c^∞(I).
**Theorem T.** H1 + H2 ⇒ ∫ ⟨T_λλ⟩ φ² dλ ≥ −(c/12π) ∫ φ_λ² dλ for every real φ ∈ C_c^∞(ℝ). **Corollaries.** (i) liminf_{L→∞} ∫ T_λλ F(λ/L)² dλ ≥ 0 for every F ∈ C_c^∞(ℝ). (ii) If lim_{b→∞} ∫_{−b}^{b} T_λλ dλ = A exists, then A ≥ 0. (iii) Sharp (F–H Thm 4.1): the infimum over states is −(c/12π)∫φ_λ², approached by the vacuum of U with dU/dλ = φ^{−2}, where T_λλ = (c/12π)φ''/φ; so NEC fails in every window while ANEC holds.
**Proof.** Let r := e^{w}|_γ as a function of λ. Then e^{−4w}(w_uu − w_u²) = r_λλ/r [VERIFIED A2, 1st residual], so ∫T_λλ φ² dλ = ∫_I ψ² t du + (c/12π)∫ (r_λλ/r) φ² dλ with ψ := φ(λ(u))/r. ψ ∈ C_c^∞(I) because λ: I → ℝ is a diffeomorphism (H1 and completeness). By H2, with ∂_u = r²∂_λ and du = dλ/r²: ∫_I ψ² t du ≥ −(c/12π)∫_I (∂_u ψ)² du = −(c/12π)∫ (φ_λ − (r_λ/r)φ)² dλ. By the Kernel lemma, ∫(φ_λ − (r_λ/r)φ)² dλ = ∫φ_λ² dλ + ∫(r_λλ/r)φ² dλ. Adding, the r_λλ/r terms cancel. ∎ (i) φ = F(λ/L). (ii) Take F even, non-increasing on [0,∞), F = 1 on [0,1], F = 0 on [2,∞). Then F(λ/L)² = ∫ 1_{|λ|<sL} dμ(s) with μ = −d(F²) a probability measure on [1,2], so ∫T_λλ F(λ/L)² dλ = ∫ I(sL) dμ(s) → A where I(b) := ∫_{−b}^{b} T_λλ dλ, while the left side is ≥ −c‖F'‖²/(12πL) → 0. ∎
**Where each hypothesis enters.**
- *Completeness*: λ(I) = ℝ lets the window grow (bound ∝ 1/L); see also Lemma R.
- *Achronality ⇒ H1*: if γ met one transverse null line twice, two distinct null geodesics would join two of its points, so later points of γ would be timelike related to earlier ones [INFERENCE]. On a cylinder (Cauchy surface S¹, u-period ℓ) γ is achronal iff |I| ≤ ℓ (compare the lifts (u + nℓ, v − nℓ)) [INFERENCE].
- *H2 holds*: (a) c = 1 free scalar, M globally conformal to Minkowski, all states — Theorem T is then literally Flanagan 0208066 (1.11) with ρ = φ² [THEOREM]; (b) any unitary positive-energy CFT, t the light-ray stress tensor, states in 𝒟: F–H Thm 4.1 [THEOREM]; (c) H2 is invariant under u → U(u), t → U'^{−2}(t + (c/24π){U,u}) — this is exactly the Kernel identity — so on a cylinder, with light-ray coordinate tan(πu/ℓ) ({tan(x/2),x} = 1/2 is the Casimir term, A3), H2 holds on every I that omits a point of the circle, i.e. iff γ is achronal [INFERENCE from (b)]. Theorem T itself is the case U = λ: in the affine chart w = w_λ = w_λλ = 0 on γ, so T_λλ is the λ-normal-ordered stress tensor.
- *H2 fails* if I wraps the circle (dS₂, α < 1) or the two chiral halves are coupled non-locally (Maldacena–Qi).

## (2) Boundary term, completeness, attempted counterexamples
Conformal vacuum of the chart (t ≡ 0): T_λλ = (c/12π)(w_λλ + w_λ²), so A_L := ∫_{−L}^{L} T_λλ dλ = (c/12π)( [w_λ]_{−L}^{L} + ∫_{−L}^{L} w_λ² dλ ) = B_L + bulk ≥ B_L [VERIFIED A2; B1: A_direct = (c/12π)∫e^{−2w}w_u² du to 10 digits].
**Lemma R** (this is where completeness kills the boundary term). If lim_{L→∞} A_L exists then [w_λ]_{−L}^{L} → 0 and A = (c/12π)∫_ℝ w_λ² dλ ≥ 0, with equality iff u is affine. Proof: let J(L) = ∫_{−L}^{L} w_λ², D(L) = w_λ(L) − w_λ(−L), so D + J → a. If J → ∞ then D = a − J + o(1), and J' = w_λ(L)² + w_λ(−L)² ≥ D²/2 ≥ J²/8 eventually, so J blows up at finite L — impossible since λ ranges over ℝ. Hence J converges, D → d, and d ≠ 0 would give J' ≥ d²/4 eventually, J → ∞. So d = 0. ∎ Thus B < 0 with finite A is impossible on a complete geodesic; B ≠ 0 forces A = +∞ (e.g. w_λ → const ≠ 0). On an incomplete geodesic the boundary term at the finite end is unconstrained and A < 0 occurs (F–H (4.38)–(4.39)). Sufficient for B = 0: e^{−2w}w_u → 0 at both ends (asymptotically flat charts, B1); B ≥ 0 iff lim w_λ(+∞) ≥ lim w_λ(−∞); the only chart-independent statement is Lemma R.
Attempts at a complete geodesic with A < 0: (a) conformal vacua — excluded by Lemma R; (b) excited states — excluded by T (B2: min T_uu = −0.316, A = +0.0428); (c) spiky state in Minkowski — sharp partial integrals −0.024 … −1.69, doubling per spike, while smooth-window values respect the bound (B5): ANEC must be defined by a convergent integral or smooth cut-offs (cf. F–H §4.2.4); (d) dS₂ quotients ds² = (−dt² + dθ²)/cos²t, θ ~ θ + 2πα, conformal vacuum: T_uu = (c/48π)(1 − 1/α²) (anomaly 1/4 against Casimir, A3), every null geodesic complete (λ = 2 tan t), |I| = 2π against ℓ = 2πα, so achronal iff α ≥ 1, and A = (c/48)(1 − 1/α²) is negative exactly when achronality fails and zero for Bunch–Davies (α = 1). (d) is not a counterexample to the conjecture (fails evidence check (iii)); it shows the achronality hypothesis is sharp.

## (4) Back-reacted models
**RST** (hep-th/9206070). From RST (2.1),(2.3): 0 = (e^{−2φ} + κ/4)(4∂ρ∂φ − 2∂²φ) + T^f − κ((∂ρ)² − ∂²ρ + t_±) [VERIFIED A4; the sign of κ/4 in the fetched PDF of (1.8) is garbled, + is the one implied by (2.1),(2.3)], so the quantum matter stress is T^q_±± = κ(∂²ρ − (∂ρ)² − t_±), κ = N/12, t_± = 1/(4x_±²) for the evaporating solution (2.5)+(3.2) (units T_phys = T/π). Parameters λ = 1, κ = 2, m = 1, x₀⁺ = 1. (i) Outgoing rays x⁻ < x⁻_s (LDV → shock → I⁺): smooth quantum part ≈ −1 (negative ingoing flux), δ-term at the shock positive, total A_q = κ∫ y(ρ' + 1/2x⁺)² dx⁺ > 0 exactly as in the proof of T; field-equation residual 2.5e−17 [VERIFIED C1]. (ii) Ingoing rays x⁺ > x⁺_s crossing the Hawking flux and the negative-energy thunderpop: A > 0, A/(λx⁺) → m [VERIFIED C2]. The state is not Hadamard on the thunderpop line, so T does not apply there: positivity is observed, not proven. (iii) Both families reach I^± at infinite affine parameter but meet RST's boundary φ = φ_cr at finite affine parameter, so with that boundary no null geodesic is complete [INFERENCE]; "A > 0" refers to the completion through the strong-coupling LDV (T = 0), outside S2's regime of validity. (iv) Eternal RST black hole in equilibrium (RST (2.4), P = 0): on the horizon x⁻ = 0, Ω is constant, so ρ, φ are constant, t₊ = 0, T_kk = 0 and A = 0 on a complete horizon [INFERENCE].
**JT + CFT.** The metric is exactly AdS₂ whatever the matter (AP (5.4); MQ §2.2); −e^{2ω}∂₊(e^{−2ω}∂₊Φ²) = 8πG T₊₊ (AP (5.5)) gives ∂_λ²Φ² = −8πG T_λλ and A = −[∂_λΦ²]_{−∞}^{+∞}/8πG (2D Raychaudhuri; = MQ (2.10)). In global AdS₂ boundary-to-boundary null lines are complete (λ = −2 cot σ) and achronal; the anomaly +c/48π cancels the strip Casimir term −c/48π (A3; MQ footnote 3); u ∈ (v₀, v₀+2π) is the doubled circle minus a point and λ is its Cayley coordinate, so for reflecting (conformal) boundary conditions A = ⟨P⟩ ≥ 0, zero only in the SL(2,R) vacuum [VERIFIED B4: A = (c/12π)∫(φ' − φr'/r)² du with φ = sin(u/2)]. Maldacena–Qi's coupling of the two boundaries yields a self-consistent nearly-AdS₂ solution with A = −2φ_r < 0 on the same lines (complete in the cut-off → 0 idealisation of MQ (2.10)) [THEOREM MQ (2.10), §2.2]. It evades Theorem T through H2 ("an interaction that looks non-local in the bulk", MQ §1). **For the statement task: the conjecture needs "local matter dynamics", or such couplings must count as destroying achronality.**
**2D rigidity (analogue of statement.md §5) [INFERENCE].** If in addition Φ² > 0 on γ (the physical region of JT), f := Φ²|_γ obeys f'' = −8πG T_λλ, and positivity at both ends forces f'(+∞) ≥ 0 ≥ f'(−∞), i.e. A ≤ 0. With Theorem T, A = 0; for states in 𝒟, ⟨P⟩ = 0 only in the vacuum, so T_λλ ≡ 0 and f is constant on γ. Hence the only complete null lines of a JT + local-CFT solution are stationary horizon generators in their λ-vacuum; any flux across one drives Φ² to zero at finite affine parameter (e.g. AP (3.11): on x⁻ = c, f = (1 − sin c cos c) − (cos²c/4)λ, constant only on the horizon cos c = 0). In 2D, as in 4D, "A > 0 on a null line" never occurs; MQ's A < 0 is what lets Φ² grow towards both boundaries.

## (5) What carries over to 4D
Carries over: the logic "QI + window scaling ⇒ ANEC" (Kontou–Olum 1507.00297: achronal geodesics, first order in curvature, background obeying the null convergence condition [THEOREM, abstract]); the roles of completeness (L → ∞) and achronality (γ meets each transverse null ray once).
Does not: (a) no QI exists for T_kk averaged along a null geodesic in 4D (Fewster–Roman gr-qc/0209036 [THEOREM, abstract]), so H2 has no analogue. (b) Under g → Ω²g the ANEC integral of a conformal field is a weighted flat average, ∫Ω^{−2}T_kk dλ in 2D and ∫Ω^{−4}T_kk dλ in 4D, plus anomaly. In 2D the QI bound on the weighted average is cancelled exactly by the anomaly (A2); in 4D the weighted average is unbounded below, which is how a conformally flat background can violate achronal ANEC (Urban–Olum 0910.5925 [THEOREM, abstract; mechanism INFERENCE]). So in 4D the field equation must do real work (it must tie Ω to ⟨T⟩); in 2D it does none. (c) In 2D the affine chart removes all geometry from γ (w = w_λ = w_λλ = 0 there); in 4D R_{akbk} on γ cannot be gauged away and T_kk depends on transverse data.

## Kernel lemma (pure real analysis, no physics)
**K.** If r ∈ C²(ℝ), r > 0, and φ ∈ C¹(ℝ) has compact support, then ∫(φ'² + (r''/r)φ²) dx = ∫(φ' − (r'/r)φ)² dx ≥ 0. Proof: φ'² + (r''/r)φ² = (φ' − (r'/r)φ)² + (φ² r'/r)'. Equivalent forms: with y' = r^{−2} one has {y,x} = −2r''/r, so ∫{y,x}φ² dx ≤ 2∫φ'² dx for every C³ y with y' > 0 (null QI for conformal vacua); with φ = F(x/L), ∫{y,x}F(x/L)² dx ≤ 2‖F'‖²/L, hence ∫_ℝ{y,x} dx ≤ 0 whenever it converges (ANEC). Dictionary: x = λ, r = e^{w} = (dλ/du)^{1/2}, T_λλ^{vac} = (c/12π) r''/r. Lean 4 + Mathlib [VERIFIED: `mcp__proof_finder_proof_finder_lean_check`, scratch, rel_path src/TwoDKernel.lean → `{"ok":true,"compiles":true,"error_count":0,"sorry_count":0}`, axioms propext, Classical.choice, Quot.sound]:
```lean
import Mathlib
open MeasureTheory
theorem twod_kernel (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) = ∫ x, (deriv φ x - deriv r x / r x * φ x) ^ 2 := by
  have hr1 : Differentiable ℝ r := hr.differentiable (by norm_num); have hφ1 : Differentiable ℝ φ := hφ.differentiable (by norm_num)
  have cr := hr.continuous; have cφ := hφ.continuous; have cφ1 := hφ.continuous_deriv_one; have cr1 : Continuous (deriv r) := hr.continuous_deriv (by norm_num)
  have cr2 : Continuous (deriv (deriv r)) := (contDiff_succ_iff_deriv.mp (by simpa [one_add_one_eq_two] using hr : ContDiff ℝ ((1 : WithTop ℕ∞) + 1) r)).2.2.continuous_deriv_one
  have hne : ∀ x, r x ≠ 0 := fun x => (hpos x).ne'
  set F : ℝ → ℝ := fun x => φ x ^ 2 * (deriv r x / r x) with hF
  set F' : ℝ → ℝ := fun x => 2 * φ x * deriv φ x * (deriv r x / r x) + φ x ^ 2 * ((deriv (deriv r) x * r x - deriv r x * deriv r x) / r x ^ 2) with hF'
  set S : ℝ → ℝ := fun x => (deriv φ x - deriv r x / r x * φ x) ^ 2 with hS
  have hderiv : ∀ x, HasDerivAt F (F' x) x := fun x => by
    have h1 : HasDerivAt (fun x => φ x ^ 2) (2 * φ x * deriv φ x) x := by
      convert (hφ1 x).hasDerivAt.mul (hφ1 x).hasDerivAt using 1
      · funext y; simp only [Pi.mul_apply]; ring
      · ring
    exact h1.mul ((hr.differentiable_deriv_two x).hasDerivAt.div (hr1 x).hasDerivAt (hne x))
  have cF : Continuous F := (cφ.pow 2).mul (cr1.div cr hne)
  have cF' : Continuous F' := (((continuous_const.mul cφ).mul cφ1).mul (cr1.div cr hne)).add ((cφ.pow 2).mul (((cr2.mul cr).sub (cr1.mul cr1)).div (cr.pow 2) fun x => pow_ne_zero 2 (hne x)))
  have sF : HasCompactSupport F := hc.mono' fun x hx => subset_tsupport _ fun h0 => hx (by simp [hF, h0])
  have sF' : HasCompactSupport F' := hc.mono' fun x hx => subset_tsupport _ fun h0 => hx (by simp [hF', h0])
  have sS : HasCompactSupport S := hc.mono' fun x hx => by
    by_contra hcon; exact hx (by simp [hS, image_eq_zero_of_notMem_tsupport hcon, image_eq_zero_of_notMem_tsupport fun h => hcon (tsupport_deriv_subset h)])
  have hzero : ∫ x, F' x = 0 := integral_eq_zero_of_hasDerivAt_of_integrable hderiv (cF'.integrable_of_hasCompactSupport sF') (cF.integrable_of_hasCompactSupport sF)
  have hpt : ∀ x, (deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2 = S x + F' x := fun x => by have := hne x; simp only [hS, hF']; field_simp; ring
  have iS : Integrable S := ((cφ1.sub ((cr1.div cr hne).mul cφ)).pow 2).integrable_of_hasCompactSupport sS
  simp_rw [hpt]; rw [integral_add iS (cF'.integrable_of_hasCompactSupport sF'), hzero, add_zero]
theorem twod_kernel_nonneg (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    0 ≤ ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) := by
  rw [twod_kernel r φ hr hpos hφ hc]; exact integral_nonneg fun x => sq_nonneg _
#print axioms twod_kernel_nonneg
```

## Scripts and outputs
Each run as `mcp__proof_finder_proof_finder_math_python @/tmp/twod_X.py --timeout-seconds 120` (X = A, B, C; exit 0, no stderr; files deleted afterwards). c = 1 in B; RST units in C.
```python
# ---- A (sympy): geometry, stress tensor, identities, dS2/AdS2, RST constraint
import sympy as sp; u,v,c,x=sp.symbols('u v c x',real=True); w=sp.Function('w')(u,v); k=c/(12*sp.pi); X=[u,v]; I2=(0,1)
g=sp.Matrix([[0,-sp.exp(2*w)/2],[-sp.exp(2*w)/2,0]]); gi=g.inv()   # ds^2 = -e^{2w} du dv
G=[[[sp.simplify(sum(gi[a,e]*(sp.diff(g[e,b],X[d])+sp.diff(g[e,d],X[b])-sp.diff(g[b,d],X[e])) for e in I2)/2) for d in I2] for b in I2] for a in I2]
Rm=lambda a,b,p,d: sp.diff(G[a][b][d],X[p])-sp.diff(G[a][b][p],X[d])+sum(G[a][p][e]*G[e][b][d]-G[a][d][e]*G[e][b][p] for e in I2); R=sp.simplify(sum(gi[b,d]*Rm(a,b,a,d) for a in I2 for b in I2 for d in I2))
T=sp.Matrix([[k*(w.diff(u,2)-w.diff(u)**2)+sp.Function('tu')(u),-k*w.diff(u,v)],[-k*w.diff(u,v),k*(w.diff(v,2)-w.diff(v)**2)+sp.Function('tv')(v)]])
div=lambda b: sp.simplify(sum(gi[a,d]*(sp.diff(T[a,b],X[d])-sum(G[e][a][d]*T[e,b]+G[e][b][d]*T[a,e] for e in I2)) for a in I2 for d in I2))
print('A1 Gamma^u_uu=',G[0][0][0],'| R-8e^{-2w}w_uv, divT_u, divT_v, trace-cR/24pi =',sp.simplify(R-8*sp.exp(-2*w)*w.diff(u,v)),div(0),div(1),sp.simplify(sum(gi[a,b]*T[a,b] for a in I2 for b in I2)-c*R/(24*sp.pi)))
W,P,y,r,ph=[sp.Function(n)(x) for n in 'WPyrf']; dl=lambda f: sp.exp(-2*W)*f.diff(x); Sch=y.diff(x,3)/y.diff(x)-sp.Rational(3,2)*(y.diff(x,2)/y.diff(x))**2; Gs=sp.exp(-2*W)*P**2; al,ka=sp.symbols('alpha kappa',positive=True)
print('A2 residuals [T_ll=(c/12pi)r_ll/r | {y,x}=-2r\'\'/r | kernel identity | QI+anomaly=-P_l^2+d(..)]:',sp.simplify(sp.exp(-4*W)*(W.diff(x,2)-W.diff(x)**2)-dl(dl(sp.exp(W)))/sp.exp(W)), sp.simplify(Sch+2*(y.diff(x)**sp.Rational(-1,2)).diff(x,2)*y.diff(x)**sp.Rational(1,2)), sp.simplify(ph.diff(x)**2+r.diff(x,2)/r*ph**2-(ph.diff(x)-ph*r.diff(x)/r)**2-(ph**2*r.diff(x)/r).diff(x)), sp.simplify(-Gs.diff(x)**2/(4*Gs)+Gs*(W.diff(x,2)-W.diff(x)**2)+sp.exp(-2*W)*P.diff(x)**2-(sp.exp(-2*W)*P**2*W.diff(x)).diff(x)))
f=lambda e: sp.simplify(e.diff(u,2)-e.diff(u)**2); print('A3 w_uu-w_u^2 [dS2, AdS2]=',f(-sp.log(sp.cos((u+v)/2))),f(-sp.log(sp.sin((u-v)/2))),'| {tan(x/2),x}=',sp.simplify(Sch.subs(y,sp.tan(x/2)).doit()),'| A(dS2_alpha)=',sp.simplify(sp.integrate(sp.cos(x/2)**2*c/(48*sp.pi)*(1-1/al**2),(x,-sp.pi,sp.pi))))
rho,phi=sp.Function('rho')(x),sp.Function('p')(x); Om=sp.sqrt(ka)/2*phi+sp.exp(-2*phi)/sp.sqrt(ka); chi=sp.sqrt(ka)*rho-sp.sqrt(ka)/2*phi+sp.exp(-2*phi)/sp.sqrt(ka)   # RST (2.1)
print('A4 RST (2.3) == (e^{-2phi}+s*kappa/4)(4rho\'phi\'-2phi\'\')-kappa(rho\'^2-rho\'\') for s=+1,-1:',[sp.simplify(-chi.diff(x)**2+sp.sqrt(ka)*chi.diff(x,2)+Om.diff(x)**2-(sp.exp(-2*phi)+s*ka/4)*(4*rho.diff(x)*phi.diff(x)-2*phi.diff(x,2))+ka*(rho.diff(x)**2-rho.diff(x,2)))==0 for s in (1,-1)])
# ---- B (mpmath/numpy): explicit backgrounds and states
import mpmath as mp, numpy as np; mp.mp.dps=20; k=1/(12*mp.pi); D=mp.diff; Q=mp.quad; S=lambda z:mp.nstr(z,10); pts=[-40,-5,-1,0,1,2,5,40]   # c=1
def vac(n,w): print(n,'A_direct=',S(Q(lambda x:k*mp.e**(-2*w(x))*(D(w,x,2)-D(w,x)**2),pts)),'(c/12pi)int e^{-2w}w_u^2=',S(Q(lambda x:k*mp.e**(-2*w(x))*D(w,x)**2,pts)),'min T_ll=',mp.nstr(min(k*mp.e**(-4*w(t))*(D(w,t,2)-D(w,t)**2) for t in mp.linspace(-10,10,401)),4))
w=lambda x:mp.mpf('0.7')*mp.e**(-x**2/2); vac('B1 bump w=+0.7e^{-u^2/2}:',w); vac('B1 bump w=-0.7e^{-u^2/2}:',lambda x:-w(x)); vac('B1 FRW2 e^{2w}=2+tanh(u/2):',lambda x:mp.log(2+mp.tanh(x/2))/2)
l1=lambda x:mp.log(1-2*(x-1)*mp.e**(-(x-1)**2)); Tn=lambda x:-(D(l1,x,2)-D(l1,x)**2/2)/(24*mp.pi); Tu=lambda x:Tn(x)+k*(D(w,x,2)-D(w,x)**2)   # state: U-vacuum, U=u+e^{-(u-1)^2}
print('B2 excited state on bump: A=',S(Q(lambda x:mp.e**(-2*w(x))*Tu(x),pts)),'kernel formula=',S(Q(lambda x:k*mp.e**(-2*w(x))*(D(w,x)-D(l1,x)/2)**2,pts)),'min T_uu=',mp.nstr(min(Tu(t) for t in mp.linspace(-4,6,501)),4))
ug=np.linspace(-60,60,1200001); du=ug[1]-ug[0]; wg=0.7*np.exp(-ug**2/2); l1u=np.gradient(np.log(1-2*(ug-1)*np.exp(-(ug-1)**2)),du); Tg=-(np.gradient(l1u,du)-l1u**2/2)/(24*np.pi)+((ug**2-1)*wg-(ug*wg)**2)/(12*np.pi); lam=np.cumsum(np.exp(2*wg))*du; lam-=np.interp(0,ug,lam)
print('B3 (L, int T_ll e^{-(l/L)^2} dl, QI bound):',[(L,'%.3e'%np.trapezoid(np.exp(-2*wg)*Tg*np.exp(-(lam/L)**2),ug),'%.3e'%(-np.sqrt(np.pi)/(24*np.pi*L))) for L in (0.3,1,3,10,30)])
for e,a in ((0,0),(0.5,0.3),(0.9,2.0),(-0.7,4.0)):   # global AdS2, state U(f)Omega, f=u+e sin(u-a)
    f=lambda x:x+e*mp.sin(x-a); f1=lambda x:1+e*mp.cos(x-a); f2=lambda x:-e*mp.sin(x-a); T=lambda x:-((-e*mp.cos(x-a))/f1(x)-1.5*(f2(x)/f1(x))**2+f1(x)**2/2-0.5)/(24*mp.pi); q=lambda x:mp.cos(x/2)/2-mp.sin(x/2)*(f1(x)/2*mp.cot((f(x)-f(0))/2)-f2(x)/(2*f1(x))); p=mp.linspace(0,2*mp.pi,9)
    print('B4 AdS2 e=%s a=%s: A='%(e,a),S(Q(lambda x:mp.sin(x/2)**2*T(x),p)),'kernel formula=',S(Q(lambda x:k*q(x)**2,p)),'min T_uu=',mp.nstr(min(T(t) for t in mp.linspace(0,2*mp.pi,401)),4))
H=lambda n:mp.mpf(2)**n; d=lambda n:mp.mpf(8)**-n; I2=lambda n:sum(H(m)**2*d(m)*mp.sqrt(mp.pi/2) for m in range(1,n))+H(n)**2*d(n)*mp.sqrt(mp.pi/2)/2   # Minkowski, h=(ln U')'=sum_n 2^n exp(-((u-10n)8^n)^2)
sm=lambda L:sum(Q(lambda x:(lambda h,F:(h**2*F**2/2-2*h*F*F*x/L**2)/(24*mp.pi))(H(m)*mp.e**(-((x-10*m)/d(m))**2),mp.e**(-(x/L)**2/2)),[10*m-8*d(m),10*m,10*m+8*d(m)]) for m in range(1,8))
print('B5 spikes: sharp int_{-inf}^{10n} T du, n=1..7:',[mp.nstr(-(H(n)-I2(n)/2)/(24*mp.pi),4) for n in range(1,8)],'| smooth window L=10n:',[mp.nstr(sm(10*n),3) for n in range(1,8)],'| bound at L=70:',mp.nstr(-mp.sqrt(mp.pi)/(24*mp.pi*70),3))
# ---- C (mpmath): RST evaporating black hole
import mpmath as mp; mp.mp.dps=22; lam,ka,x0,m=map(mp.mpf,(1,2,1,1)); Dl=m/(lam**3*x0); q=4*m/(ka*lam); xsp=x0/q*(mp.e**q-1); xsm=-Dl/(1-mp.e**-q); g=lambda y:y-ka/4*mp.log(y); S=lambda z:mp.nstr(z,9)
def ys(R):                      # y=e^{-2phi}=e^{-2rho}: weak-coupling branch y>kappa/4 of  y-(kappa/4)ln y = R
    lo,hi=ka/4,2*abs(R)+20
    for _ in range(160): mid=(lo+hi)/2; lo,hi=(mid,hi) if g(mid)<R else (lo,mid)
    return lo
RHS=lambda p,n:-lam**2*p*n-ka/4*mp.log(-lam**2*p*n)-(m/(lam*x0)*(p-x0) if p>x0 else 0)      # RST (2.5); units T_phys=T/pi, kappa=N/12
def fld(R,R1,R2): y=ys(R); g1=1-ka/(4*y); y1=R1/g1; y2=(R2-ka/(4*y**2)*y1**2)/g1; return y,-y1/(2*y),-y2/(2*y)+y1**2/(2*y**2)   # y, rho', rho''
print('C0 endpoint (x+_s,x-_s)=',S(xsp),S(xsm),'residuals of RST (2.7),(3.2) there:',mp.nstr(g(ka/4)-RHS(xsp,xsm),2),mp.nstr(g(-lam**2*xsp*(xsm+Dl))-RHS(xsp,xsm),2))
for n in map(mp.mpf,('-1.16','-1.5','-3','-10')):   # outgoing ray x^-=n<x^-_s: LDV -> shock at x^+=x0 -> scri^+ ; T^q_++=kappa(rho''-rho'^2-1/(4x^2)), affine dl=e^{2rho}dx^+
    F=lambda p:fld(RHS(p,n),-lam**2*n-ka/(4*p)-m/(lam*x0),ka/(4*p**2)); P=[x0,2,5,20,100,1e4,1e8,1e14]; Tq=lambda p:(lambda y,a,b:y*ka*(b-a**2-1/(4*p**2)))(*F(p)); sq=lambda p:(lambda y,a,b:y*ka*(a+1/(2*p))**2)(*F(p)); res=lambda p:(lambda y,a,b:ka*(b-a**2-1/(4*p**2))+(y+ka/4)*(4*a**2-2*b))(*F(p))
    y0,a0,_=F(x0*(1+mp.mpf(10)**-18)); sm,dq=mp.quad(Tq,P),ka*y0*(a0+1/(2*x0)); print('C1 x-=%s: smooth=%s delta=%s A_q=%s | kappa*int y(rho\'+1/2x)^2=%s | shock A_f=%s | eq.residual=%s'%(n,S(sm),S(dq),S(sm+dq),S(mp.quad(sq,P)),S(m/(lam*x0)*y0),mp.nstr(max(abs(res(p)) for p in (1.01,2,7,50,3000)),2)))
for p in [xsp*t for t in (mp.mpf('1.001'),mp.mpf('1.2'),2,10,1000)]:   # ingoing ray x^+=p>x^+_s: scri^- -> Hawking flux -> thunderpop at x^-_s -> final LDV (T=0)
    F=lambda n:fld(RHS(p,n),-lam**2*p-ka/(4*n),ka/(4*n**2)); Tq=lambda s:(lambda n:(lambda y,a,b:y*ka*(b-a**2-1/(4*n**2))*mp.e**s)(*F(n)))(xsm-mp.e**s); AI=mp.quad(Tq,[-40,-20,-10,-5,0,5,10,20,40]); y,a,_=F(xsm*(1+mp.mpf(10)**-18)); pop=2*y*(y+ka/4)*(-1/(2*(xsm+Dl))-a)
    print('C2 x+=%s: Hawking=%s thunderpop=%s A=%s A/(lam x+)=%s'%(mp.nstr(p,6),S(AI),S(pop),S(AI+pop),S((AI+pop)/(lam*p))))
```
Outputs, verbatim:
```
A1 Gamma^u_uu= 2*Derivative(w(u, v), u) | R-8e^{-2w}w_uv, divT_u, divT_v, trace-cR/24pi = 0 0 0 0
A2 residuals [T_ll=(c/12pi)r_ll/r | {y,x}=-2r''/r | kernel identity | QI+anomaly=-P_l^2+d(..)]: 0 0 0 0
A3 w_uu-w_u^2 [dS2, AdS2]= 1/4 1/4 | {tan(x/2),x}= 1/2 | A(dS2_alpha)= c/48 - c/(48*alpha**2)
A4 RST (2.3) == (e^{-2phi}+s*kappa/4)(4rho'phi'-2phi'')-kappa(rho'^2-rho'') for s=+1,-1: [True, False]
B1 bump w=+0.7e^{-u^2/2}: A_direct= 0.005688003057 (c/12pi)int e^{-2w}w_u^2= 0.005688003057 min T_ll= -0.001273
B1 bump w=-0.7e^{-u^2/2}: A_direct= 0.02607246447 (c/12pi)int e^{-2w}w_u^2= 0.02607246447 min T_ll= -0.03287
B1 FRW2 e^{2w}=2+tanh(u/2): A_direct= 0.0007782711355 (c/12pi)int e^{-2w}w_u^2= 0.0007782711355 min T_ll= -0.0003215
B2 excited state on bump: A= 0.04280015754 kernel formula= 0.04280015754 min T_uu= -0.3161
B3 (L, int T_ll e^{-(l/L)^2} dl, QI bound): [(0.3, '-1.213e-04', '-7.836e-02'), (1, '-3.860e-04', '-2.351e-02'), (3, '3.786e-03', '-7.836e-03'), (10, '3.226e-02', '-2.351e-03'), (30, '4.145e-02', '-7.836e-04')]
B4 AdS2 e=0 a=0: A= 0.0 kernel formula= 7.98536835e-57 min T_uu= 0.0
B4 AdS2 e=0.5 a=0.3: A= 0.0007292916471 kernel formula= 0.0007292916471 min T_uu= -0.008289
B4 AdS2 e=0.9 a=2.0: A= 0.01455696973 kernel formula= 0.01455696973 min T_uu= -0.1127
B4 AdS2 e=-0.7 a=4.0: A= 0.003871304607 kernel formula= 0.003871304607 min T_uu= -0.02491
B5 spikes: sharp int_{-inf}^{10n} T du, n=1..7: ['-0.02445', '-0.04786', '-0.09935', '-0.2047', '-0.4165', '-0.8407', '-1.689'] | smooth window L=10n: ['0.00112', '0.00383', '0.00537', '0.00627', '0.00682', '0.00718', '0.00743'] | bound at L=70: -0.000336
C0 endpoint (x+_s,x-_s)= 3.19452805 -1.15651764 residuals of RST (2.7),(3.2) there: -1.3e-23 -1.3e-23
C1 x-=-1.16: smooth=-0.983716344 delta=1.75757576 A_q=0.773859414 | kappa*int y(rho'+1/2x)^2=0.773859414 | shock A_f=1.16 | eq.residual=2.5e-17
C1 x-=-1.5: smooth=-1.1740799 delta=1.5 A_q=0.325920099 | kappa*int y(rho'+1/2x)^2=0.325920099 | shock A_f=1.5 | eq.residual=2.5e-17
C1 x-=-3.0: smooth=-1.09179304 delta=1.2 A_q=0.108206961 | kappa*int y(rho'+1/2x)^2=0.108206961 | shock A_f=3.0 | eq.residual=2.5e-17
C1 x-=-10.0: smooth=-1.02582899 delta=1.05263158 A_q=0.0268025878 | kappa*int y(rho'+1/2x)^2=0.0268025878 | shock A_f=10.0 | eq.residual=2.5e-17
C2 x+=3.19772: Hawking=2778.26619 thunderpop=-2766.34037 A=11.9258196 A/(lam x+)=3.72947287
C2 x+=3.83343: Hawking=24.2968043 thunderpop=-18.2304916 A=6.06631269 A/(lam x+)=1.58247494
C2 x+=6.38906: Hawking=15.9413246 thunderpop=-8.28658707 A=7.6547375 A/(lam x+)=1.19810147
C2 x+=31.9453: Hawking=49.6992049 thunderpop=-16.8800848 A=32.8191201 A/(lam x+)=1.02735426
C2 x+=3194.53: Hawking=4579.20485 thunderpop=-1383.86281 A=3195.34204 A/(lam x+)=1.00025481
```

## Sources (all fetched this session)
Flanagan gr-qc/9706006 (1.8), (2.5), (2.17)–(2.21), §II.B · Flanagan gr-qc/0208066 (1.11), (2.5), (2.9)–(2.11) · Fewster–Hollands math-ph/0412028 (2.7)–(2.11), §3.3, Thm 4.1, §4.2, §4.2.4 · Wald–Yurtsever, PRD 44, 403 (1991), abstract at osti.gov/biblio/5543299 · Verch math-ph/9904036 (abstract) · Graham–Olum 0705.3193 (abstract) · Russo–Susskind–Thorlacius hep-th/9206070 (1.8), (2.1)–(2.9), (3.2)–(3.3) · Almheiri–Polchinski 1402.6334 (5.1)–(5.6) · Maldacena–Qi 1804.00491 §1, (2.10), footnote 3 · Gao–Jafferis–Wall 1608.05687 (abstract) · Urban–Olum 0910.5925 (abstract) · Fewster–Roman gr-qc/0209036 (abstract) · Kontou–Olum 1507.00297 (abstract).
