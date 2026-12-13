# reduced3.md — rung M3 at fourth order: is R₁ constant on reduced-order null lines? (task #102, lane RO3)

STATUS: Lean root `MasterConjecture.ro_fourth_order_kernel` (slug `anec-reduced-order-fourth`): statement audited SOUND by RefB2 (board #437) for sha256 44babce68053b077c4bf24737e1fd73a90b86723b146683cfb1f77200d4e863e (Appendix A); locked with that hash; `proof_submit_lemma` accepted, stage proved, axioms [propext, Classical.choice, Quot.sound], solution sha256 ae5baf57aea6a79c1d8231dc1f68ad3c6c1edb4d9dc2582cad80f3a3ba36c8e1; `proof_verify` plain id 76: **accepted, exit_code 0** (kernels nanoda, lean-default). Hand proofs of Theorems T, J and the numerics of family F re-derived/re-run by RefB2 (#437). Tags as in decisions item 2.

## 0. Verdict
The question "is the first-order curvature scalar R₁ constant on the line, i.e. is A₄ = −(α²/18)∫R₁′² = 0?" has two answers, one per precise reading of "reduced-order family"; both are decided.
1. **A₄ re-derived (VERIFIED sympy from the raw Lean tensor definitions; FORMAL clause 3 for the ε⁴ algebra).** For g_ε = ψ_ε⁻²η, ψ_ε = Σ εʲψⱼ, complete line Γ₀ = {u = 0, x = 0}, with orders 0-1 saturated (ψ₀ = 1, ψ₁ constant on Γ₀): order ε² on the line forces ψ₂|Γ₀ = −(α/6)R₁ + const (bounded ψ₂, R₁), and the exact ANEC integral is A(ε) = −2∫(∂_vψ_ε)²dv = −(α²/18)ε⁴∫R₁′²dv + O(ε⁵). Orders entering A₄: only ψ₂ restricted to Γ₀, hence only R₁|Γ₀ = 6ψ₁□ψ₀ + 6□ψ₁ − 24∇_⊥ψ₀·∇_⊥ψ₁ + 24ψ₀,uψ₁,v, i.e. the 2-jet of the FIRST-order perturbation on Γ₀ (ψ₁,uv, Δ_⊥ψ₁, ∇_⊥ψ₁) and the 1-jet/□ of the background. The order-ε⁴ equation on the line is the balance ∫S₄ = −(α²/6)∫R₁′² − (αβ/3)∫b₁′R₁′ (S₄ ≥ 0 the fourth-order classical source, b₁ = 2Δ_⊥ψ₁ + … on Γ₀): it is what forbids A₄ < 0 for β = 0 and in plane symmetry (RO2's dead end), and what a violation must satisfy.
2. **Uniform reading (bounded geometry along the line): SATURATED, THEOREM.** (a) All orders (Theorem T, §2): if every coefficient ψⱼ (j ≤ n) is bounded along every straight line parallel to Γ₀ in a tube ℝ_v × B around Γ₀, then ∂_vψⱼ ≡ 0 in the tube for all j ≤ n: the family is translation invariant along the line, every Rⱼ is constant on it and A(ε) = o(ε²ⁿ). (b) Order 4 without the tube hypothesis, de Sitter-like backgrounds included (Theorem J, §3): if the transverse 2-jets and 4-jets of ψ₀ (chart components of Ric₀ and of ∇∇Ric₀) are bounded on Γ₀ and ψ₁, ∂_A∂_Bψ₁, R₁ are bounded on Γ₀, then R₁ is constant on Γ₀, so A₄ = 0. Both are first-order statements: only the null energy condition of the classical source through O(ε) is used. Kernels FORMAL (clauses 1, 2); the jets of the functional VERIFIED sympy (§5 E).
3. **Formal reading (a family solving the hierarchy through ε⁴ with bounded data ON the line, no bound on the background off the orders used): COUNTEREXAMPLE, explicit (family F, §4), for every α > 0 and every β ≠ 0.** MANDATORY WORDING (RefB2 #437): F is a statement about the FORMAL hierarchy of the model: its classical source is null-energy only to O(ε⁵), on a neighbourhood of the line that narrows like 1/|v|, with background curvature unbounded along the line; no member of T_anom at any fixed ε is exhibited, so F is NOT a disproof of MC[T, A] for any (T, A). At β = 0 the data are saturated (ρ = 0, A₄ = 0). ψ₀ = 1 + κr²/2 + q(v)u²/2 + ĝv²r⁴/16, ψ₁ = arctan(v)·r²/2 + 2αq′(v)u, q″ = q̂ + (3α+β)arctan(v)/(6α²). On Γ₀: R₁ = −24αq̂ − (4β/α)arctan v (bounded, not constant), ψ₂ = 4α²q̂ + (2β/3)arctan v, S₂ = S₃ = 0, S₄ = (8β²/3)/(1+v²)² > 0, and **A₄ = −(4π/9)β² < 0** (FORMAL clause 5 for the on-line data and the value; VERIFIED sympy + numerics for the tensor bridge and the off-line null energy condition). The line is complete (ψ_ε bounded on it) and achronal (straight null line of a conformally flat chart).
4. **Why 3 does not contradict 2, and what it is worth.** By Theorem J every family with A₄ < 0 has unbounded Ric₀ or ∇∇Ric₀ along the line. In F: Ric₀(∂_u,∂_u) = 2q ~ q̂v² and ∂_x⁴ψ₀ = 3ĝv²/2 on Γ₀, and the scalar □R₀ = 24ĝv² + 24q″ − 24κ² (VERIFIED), so the first-order trace anomaly εα□R₀ is unbounded along Γ₀: check (iv) of round-1 decisions item 2 (uniformly sub-Planckian, perturbative) FAILS. F is a counterexample to "saturation at every order" as a formal statement about the hierarchy and to MC[T_anom, A_ro] when A_ro is read as "expandable in ε with bounded coefficients on the line" (no uniformity); it is not a counterexample in any reading that asks the correction εT^Q[g₀] to be uniformly small along the line. F is defined and null-energy only on a neighbourhood of Γ₀ whose width shrinks like 1/|v| (§4.3), a thin tube, not a null slab: it fails GH's `A_gh` (board #436) and no global extension was constructed. Also NOT claimed: exact null energy condition of the truncated F for fixed ε > 0 on the whole line (it holds to O(ε⁵), and exactly on compact sets for ε ≤ ε_K, §4.3; at |v| ≳ 1/ε the O(ε⁵) terms win).
5. **Not decided:** α < 0 in the formal reading (the mechanism of F needs α∂_v²∂_x⁴ψ₀ > 0 against M₁″; for α < 0 a trace inequality obstructs the isotropic and the b = h = 0 anisotropic ansatz, §4.4, INFERENCE); an exact (all-orders) family; Theorem J at orders ≥ 6.

M3 at order 4: saturated (R₁ constant, THEOREM) for families with bounded transverse 2- and 4-jets of the background on the line, and at every order for tube-bounded families / counterexample (family F, α > 0, β ≠ 0: A₄ = −(4π/9)β²) in the formal reading, where the background curvature grows along the line and the uniform-validity check fails / "line not achronal" does not occur (achronality is automatic in the conformally flat chart).

## 1. The exact functional (VERIFIED §5 A; conventions of reduced2.md §3)
Chart η = −2du dv + dx², g = ψ⁻²η, k = ∂_v. For every η-null constant vector n, with ψ_n = n·∂ψ, R = 6ψ□ψ − 12|∂ψ|²:
Ŝ(n) := ψ·(G − εT^Q[α,β;g])(n,n) = 2ψ_nn + ε(α/3)(ψR_nn + 2ψ_nR_n − 2Rψ_nn) + 4εβ(ψ|∂ψ_n|²_η − (ψ□ψ − |∂ψ|²)ψ_nn),
a polynomial in the 4-jet of ψ. S_cl := G − εT^Q is null-energy ⇔ Ŝ(n) ≥ 0 on the null cone. For n = k:
Ŝ(k) = 2ψ_vv(1 − εc) + ε(α/3)(ψR_vv + 2ψ_vR_v) + 4εβψ|∇_⊥ψ_v|², c = (α/3)R + βb, b = 2ψΔ_⊥ψ − 2|∇_⊥ψ|² + 4ψ_uψ_v (Lean `lineS`).
Affine parameter dλ = ψ⁻²dv; ∫R_KK dλ = 2∫ψψ_vv dv = −2∫ψ_v²dv when ψψ_v → 0 at both ends (reduced2.md §3).

## 2. Theorem T (all orders, tube-bounded families)
Statement. Let U = ℝ_v × B, B an open neighbourhood of 0 in (u,x)-space, ψ_ε = Σ_{j≤n} εʲψⱼ + o(εⁿ) pointwise on U together with its derivatives up to order 4, and Ŝ_ε(k) ≥ −o(εⁿ) pointwise on U (null energy of the classical source in the single direction k, through order n). If each ψⱼ, j ≤ n, is bounded on every line {(u,x) = const} of U, then ∂_vψⱼ = 0 on U for all j ≤ n.
Proof. Induction on j. If ∂_vψᵢ = 0 for i < j then ψ_v = O(εʲ), R_v = O(εʲ), so in Ŝ(k) the terms ε(α/3)(ψR_vv + 2ψ_vR_v) and 4εβψ|∇_⊥ψ_v|² are O(ε^{j+1}) and Ŝ_ε(k) = 2εʲ∂_v²ψⱼ + O(ε^{j+1}). Hence ∂_v²ψⱼ ≥ 0 at every point of U, and a bounded function on ℝ with non-negative second derivative is constant (FORMAL clause 2). ∎
Consequences: R_ε, b_ε are v-independent through order n on Γ₀, and the integrand of A(ε) = −2∫(∂_vψ_ε)²dv is o(ε²ⁿ) pointwise (exchanging ∫ and the expansion is the uniformity hypothesis of reduced2.md §1). Covers Minkowski backgrounds (RO2 §2) and every background ψ₀(u,x); excludes backgrounds with ψ₀,uv ≠ 0 on Γ₀ (de Sitter-like: ψ₀ is affine, not bounded, on neighbouring lines), which Theorem J covers at order 4.

## 3. Theorem J (order 4, bounded transverse jets)
Hypotheses. (U) the background is a classical NEC solution near Γ₀ (Hess ψ₀(n,n) ≥ 0 for all null n: this gives ψ₀,vv ≥ 0 near Γ₀ and, by step (b) of RefA's lemma, ψ₀,vA = 0 on Γ₀; RefB2's audit note #437), ψ₀ = 1 on Γ₀ (completeness; conformal-rigidity kernel), and the (u,x)-derivatives of ψ₀ of orders 2 and 4 are bounded on Γ₀. (F1) first-order NEC: Ŝ₀(k) + εŜ₁(k) ≥ −Cε² near each point of Γ₀ (Ŝⱼ the Taylor coefficients in ε). (B) ψ₁, ∂_A∂_Bψ₁ and R₁ are bounded on Γ₀.
Conclusion. ψ₁ is constant on Γ₀, ∂_v²∂_aψ₁ = 0 (a = u, A), ∂_A∂_Bψ₁ and ψ₁,uv are constant on Γ₀, and R₁ is constant on Γ₀; so A₄ = 0.
Proof. (i) Flatness of the background term. ψ₀,vv ≥ 0 vanishes on Γ₀; the lowest non-zero homogeneous part of its Taylor expansion in z = (u,x) is a non-negative form of even degree whose coefficients are ∂_v² of jets of ψ₀. Degree 1: zero. Degree 2: each value ∂_v²ψ₀,ab ζ^aζ^b ≥ 0, so v ↦ ψ₀,ab ζ^aζ^b is convex and bounded, hence constant (clause 2): the degree-2 part vanishes. Degree 3 is then lowest and odd: zero, i.e. ∂_v² of the 3-jets vanishes: the 3-jets are AFFINE in v (they are not assumed bounded). Degree 4: as degree 2. So Ŝ₀(k) = 2ψ₀,vv ≤ C|z|⁵. Slopes of the 3-jets (correction after RefB3's audit #487, which found that my first text wrongly called the 3-jets v-independent): for n = k + s e + (s²/2)∂_u, e a transverse unit vector, NEC gives ψ₀,vv + 2sψ₀,ve + Cs² ≥ 0 for both signs of s; with s = ±|z|^{5/2} this is |ψ₀,ve| ≤ C|z|^{5/2}, so the jets of order ≤ 2 of ψ₀,ve vanish on Γ₀: ψ₀,vA = 0 and every 3-jet with a transverse index is v-independent. The only 3-jet that may keep a slope is ψ₀,uuu, and it does not enter the 2-jet of Ŝ₁(k) (RefB3, sympy: slopes on v·u³, v·u²x, v·uxy change nothing; slopes on v·ux², v·x³ would change ∂_u∂_uŜ₁ and ∂_u∂_AŜ₁, and are excluded by the argument above). Hence ψ₀ = 1 + (c_u + μv)u + l_Ax^A + P(u,x) + d·v·u³ + O(|z|⁵), P a polynomial of degrees 2-4 with constant coefficients; steps (iii)-(iv) use only l, the AB 2-jets and R₁ on the line.
(ii) Jets of the first-order term (VERIFIED §5 E for this general background, generic ψ₁): on Γ₀, Ŝ₁(k) = 2ψ₁,vv, ∂_aŜ₁(k) = 2∂_v²∂_aψ₁, ∂_a∂_bŜ₁(k) = 2∂_v²∂_a∂_bψ₁ + δ_a^uδ_b^u·8αμ²(□ψ₀ + 4μ).
(iii) At z = 0, (F1) gives ψ₁,vv ≥ 0 on Γ₀, so ψ₁ is constant there (clause 2). Along each transverse line z = sζ, clause 1 with f0 = Ŝ₀(k), f1 = Ŝ₁(k) gives ℓ = 2∂_v²∂_ζψ₁ = 0 and b = ∂_v²∂_ζ²ψ₁ + 4αμ²(□ψ₀+4μ)(ζ^u)² ≥ 0. With ζ^u = 0: ∂_v²(ψ₁,AB ζ^Aζ^B) ≥ 0, bounded, hence constant (clause 2). With ζ = ∂_u: ∂_v(ψ₁,uv) = 0.
(iv) R₁ on Γ₀ (VERIFIED §5 E): R₁ = 6ψ₁□ψ₀ + 6Δ_⊥ψ₁ − 12ψ₁,uv − 24 l·∇_⊥ψ₁ + 24(c_u + μv)ψ₁,v, with ψ₁,v = 0 and ∇_⊥ψ₁ affine in v (step iii): R₁ is affine in v, bounded, hence constant. ∎
Sharpness. Dropping the bound on the 4-jets: family F (∂_x⁴ψ₀ ∝ v²). Dropping the bound on the 2-jet ψ₀,uu only (q convex, not affine, e.g. the global NEC background ψ₀ = 1 + κr²/2 + κ(√(1+u²) − 1)√(1+v²), hand check): R₁′ = −24αq‴ ≠ 0 is forced at first order, but then Δ_⊥ψ₁ is constant and the balance of §0.1 has no bounded solution ψ₄ (FORMAL clause 4, case b′ = 0): the expansion breaks down at order ε⁴ on the line instead of violating ANEC (RO2's plane-symmetric dead end, now explained).

## 4. Family F (formal reading): construction and checks
4.1 Constraints found (VERIFIED §5 B, C; general functions q, t, γ, m, P of v; ψ₀ = 1 + κr²/2 + qu²/2 + tur²/2 + γr⁴/8, ψ₁ = mr²/2 + uP, ψ₂ = Y₂ + uP₂ + …). On Γ₀: R₀ = 12κ, R₁ = 12m − 12P′, e₀ = e₁ = 0, e₂ = 2Y₂″ + (α/3)R₁″ (eⱼ := εʲ-coefficient of Ŝ(k) on Γ₀). Transverse jets of Ŝ₁ at Γ₀: ∂_uŜ₁(k) = 2P″ − 4αq‴ + 4αt″ (must vanish: P″ = 2α(q‴ − t″)); W := ∂_x²Ŝ₁(k) = 2m″ + 8αγ″ − 4αt‴ (must be ≥ 0); ∂_xŜ₁ = ∂_sŜ₁ = 0. Background weighted form (x ~ δ, u, s ~ δ², n = k + s e_x + (s²/2)∂_u): Ŝ₀ = q″u² + 2κs² + (γ″/4)x⁴ + t″ux² + O(δ⁵). With Y₂ = −(α/6)R₁, Y₃ = −(α/6)(R₂ + c₀R₁): e₂ = e₃ = 0 and e₄ = Φ″ + (4αβ/3)(mρ)′ + J, ρ := R₁′, J := −(α²/6)ρ² − (4αβ/3)m′ρ, Φ = 2Y₄ + (α/3)(R₃ + c₀R₂ + c₀²R₁) + (α²/36)R₁² (b₁ = 4m, c₀ = 4κ(α+β); agrees with FORMAL clause 3). Order ε²: ∂_uŜ₂(k) = 0 ⇔ P₂″ = 4ακ(α+2β)q‴.
4.2 Design (t = 0). Choose ρ = 12σm′ with σ between 0 and −2β/(3α): then J = −8ασ(3ασ + 2β)m′² ≥ 0. Midpoint σ = −β/(3α): q‴ = (3α+β)m′/(6α²), ρ = −(4β/α)m′, J = (8β²/3)m′². Take m = arctan, γ = ĝv²/2 with 4αĝ > 1 (W = 2m″ + 8αĝ > 0, needs α > 0), q̂ with 12α²q̂ > |3α+β|π (q″ > 0), q″ = q̂ + (3α+β)arctan(v)/(6α²), P = 2αq′, P₂ = 4ακ(α+2β)q′, Y₂ = −(α/6)R₁ = 4α²q̂ + (2β/3)arctan v, Y₃ = −(α/6)(R₂ + c₀R₁), Y₄ from Φ = −(4αβ/3)∫mρ = (8β²/3)m² (script D line `Y4 =`), all bounded on Γ₀. Then e₂ = e₃ = 0, e₄ = J = (8β²/3)/(1+v²)², A₄ = −2∫Y₂′² = −(8β²/9)∫dv/(1+v²)² = −(4π/9)β².
4.3 Null energy condition off the line. Leading weighted form q″u² + 2κ|s|² + (ĝ/4)r⁴ + (ε/2)W r² is positive definite; the terms linear in (u,x,s) vanish through O(ε²) (parity in x, s; P, P₂ in u); on the axis Ŝ = ε⁴J + O(ε⁵); away from k the background form Hess ψ₀(n,n) = q(n^u)² + κ|n_⊥|² > 0. So Ŝ_ε ≥ −C_Kε⁵ on compact sets, and ≥ 0 there for ε ≤ ε_K (hand argument). VERIFIED numerically (§5 D; α = β = 1, κ = 1/4, q̂ = 2, ĝ = 1; region |v| ≤ 2, r ≤ 0.12, |u| ≤ 0.04; null directions s up to |s| = 30; 10⁶ samples per ε, 80-bit floats): axis max|(Ŝ/ε⁴ − J)/ε| = 236-246 for ε = 0.03 … 0.001 (so the ε⁴-coefficient is J and |e₅| ≲ 246); min Ŝ/ε⁴ on the axis = −5.23, −0.64, +0.024, +0.079 for ε = 0.03, 0.01, 0.003, 0.001; all sampled off-axis minima positive for ε = 0.003, 0.001, 0.0003 (smallest 2.1e-7, 1.5e-8, 3.8e-9, near the axis). The background itself is null-energy where |u q′(v)| + (5/4)ĝv²r² ≤ κ (from the printed form of Hess ψ₀(n,n), §5 G: the indefinite pieces s²uq′ and ĝx²(x²/8 + svx + 3v²s²/4) ≥ −(5/4)ĝv²x²s² are absorbed by κs²): a neighbourhood of Γ₀ whose width shrinks like 1/|v|.
4.4 α < 0 (INFERENCE, not decided). W ≥ 0 reads m″ ≥ |α|(4γ″ − 2t‴); the background form needs t″² ≤ q″γ″, and bounded R₁ needs B := q″ − t′ bounded. With Θ = 2q″ these give Θ″ ≥ 2(Θ′ − B′)²/Θ + (2B − m/|α|)″-type inequalities whose B = 0 case forces m constant (integrate (1/Θ)″ ≤ m″/(2|α|Θ²) over ℝ). No family found; no proof of impossibility with general anisotropic jets.
4.5 Five checks (round-1 decisions item 2) for F: (i) field equation: S_cl := G − εT^Q exactly, residual 0 by definition; its null energy condition holds to O(ε⁵) (exactly on compacts for small ε). (ii) state: not applicable, T^Q is the local model tensor (decision 7). (iii) complete and achronal: yes. (iv) sub-Planckian / uniformly perturbative: NO (§0.4). (v) A(ε) = −(4π/9)β²ε⁴ + O(ε⁵) < 0, leading coefficient exact (FORMAL clause 5).

## 5. Scripts and outputs (`mcp__proof_finder_proof_finder_math_python --code @/tmp/r2_102_<x>.py`, all exit 0; deleted after the run)
- A (8.7 s): Γ, Riem, Ric, scal, hess, box, H1, H3, T^Q coded from the Lean definitions for g = ψ⁻²η, ψ a generic rational polynomial, generic point, generic null n: `A1 scal - (6 psi box psi - 12|dpsi|^2): 0`, `A2 psi*S_cl(n,n) - Shat(n) at a generic point, generic null n: 0`, `A3 psi*(Ric_vv - TQ_vv) - (*) : 0`.
- B (4.9 s): `R_1 on line = 12*m(v) - 12*Derivative(P(v), v)`, `e_0 = 0`, `e_1 = 0`, `e_2 = -4*alpha*P''' + 4*alpha*m'' + 2*Y2''`, `L_u eps^0,1 : 0 | -4*alpha*q''' + 4*alpha*t'' + 2*P''`, `L_s, L_x: 0 | 0`, `W = d_x^2 Shat eps^0,1 : 0 | 8*alpha*gamma'' - 4*alpha*t''' + 2*m''`, `bg jet uu = 2*q''`, `ss = 4*kappa`, `xxxx = 6*gamma''`, `uxx = 2*t''`, `sxx = us = xx = ux = sx = xxx = 0`.
- C (3.2 s): `e2 with Y2=-(a/6)R1 : 0`, `e3 with Y3 = -(a/6)(R2 + c0 R1) : 0`, `remainder after guess Phi: 16*alpha*beta*(-2*alpha*m*q'''' - 2*alpha*m'*q''' + m*m'' + m'**2)` (= (4αβ/3)(mρ)′), `L_u eps^2 = -8*alpha**2*kappa*q''' - 16*alpha*beta*kappa*q''' + 2*P2''`, `W1 = 8*alpha*gamma'' + 2*m''`.
- D (34 s): family F evaluated exactly (the polynomial functional Ŝ of §1 on the explicit ψ_ε); output quoted in 4.3; `q_ex second derivative minus (qh + (1-sig) m/(2 al)): 0`; `A4 = -2 int Y2'^2 dv = -1.39626340159546 vs -4 pi beta^2/9 = -1.39626340159546`.
- E (8.3 s): background of Theorem J (arbitrary c_u, μ, l, arbitrary constant jets of degree 2-4, v-dependent terms of degree ≥ 5), ψ₁ = f arbitrary: `S0(k) jets up to order 4 vanish: True`, `S1 on line - 2 f_vv : 0`, `d_a S1 - 2 f_vva : 0` (a = u, x, y), `d_a d_b S1 - 2 f_vvab - extra : 0` for the six pairs (extra = 8αμ²(□ψ₀+4μ) for uu only), `R1 on line = -24 l·grad f + 24 (c_u + mu v) f_v + 12 (c002 + c020 - mu) f + 6 Lap f - 12 f_uv`.
- H (17 s, after RefB3 #487): fully anisotropic background (all 2-, 3-, 4-jets in (u,x,y), v-dependent where allowed, 3-jets with slopes h1): `d_u S1 - 2 f_vvu: -4α q''' + 2α(t11'' + t22'')`, `d_s S1 - 4 f_vx: 4α(h1_111 + h1_122)`, `W_xx - 2 f_vvxx: 2α(g1111'' + g1122'') - 4α t11'''`, background jets `us 4 b1 | sxx 4 h1_111 | uxx 2 t11''`. Every extra term is a v-derivative of a 2- or 4-jet (constant under (U)) or a 3-jet slope with a transverse index (zero by the NEC argument of §3 step (i)), so Theorem J's formulas stand.
- F (1 s): the five remainder coefficients q0…q4 of clause 3 (pasted into the Lean proof); G (1 s): `R0 on line: 12*kappa | box_g R0 on line: 24*ghat*v**2 - 24*kappa**2 + 24*q''`, `Hess psi0(n,n) = ghat*s*v*x**3 + ghat*x**4/8 + s**4*q/4 + s**2*u*q' + s**2*(3*ghat*v**2*x**2/4 + kappa) + u**2*q''/2`.
- Failures of my own runs: D first hit the 120 s cap (symbolic `series`/`simplify` on explicit functions; rewritten with jet symbols); D with α = 1, β = 3, κ = 1, |v| ≤ 4 sampled outside the region where the background is null-energy (r up to 0.87) and at ε too large for the axis (|e₅| ~ 2·10⁴ there): negative values that are not violations of the claim; region and parameters corrected. First parameter set q̂ = 1 violated my own hypothesis 12α²q̂ > |3α+β|π (q″ < 0 for v < −14); rerun with q̂ = 2.

## 6. Lean (Appendix A): what is stated, certified, not certified
Root `MasterConjecture.ro_fourth_order_kernel`, five clauses, no prelude (the clauses are one-dimensional; `lineS` is §1's Ŝ(k) as a function of the values at a point):
1. Scaling kernel: −Cε² ≤ f0(z) + εf1(z) for 0 < ε < ε₀, |z| < r; f0 ≤ C|z|⁵; f1 ≤ ℓz + bz² + C|z|³ ⇒ ℓ = 0 ∧ b ≥ 0. (Theorem J step iii.)
2. f bounded on ℝ, f″ ≥ 0 ⇒ f′ = 0, f″ = 0. (Theorems T, J.)
3. ε⁴-coefficient of `lineS` for the fourth-order family with the saturation relations of orders 2, 3: Φ″ − (α²/6)R₁′² + (αβ/3)b₁R₁″, remainder ε⁵·(polynomial).
4. Balance: Ψ bounded, Ψ″ = S + (α²/6)ρ² + (αβ/3)b′ρ, S ≥ 0, αβb′ρ ≥ 0 ⇒ S = 0, αρ = 0; and ∫(S + (α²/6)ρ² + (αβ/3)b′ρ) = 0 when Ψ′ → 0 at both ends.
5. Family F's on-line data for every α > 0, β, q̂, ĝ with 4αĝ > 1, 12α²q̂ > |3α+β|π: derivatives, q″ > 0, W > 0, ρ = −(4β/α)m′, J = (8/3)β²m′², Y₂ = 4α²q̂ + (2β/3)arctan, bounded, Y₂′ = (2β/3)m′, integrable, −2∫Y₂′² = −(4π/9)β².
- Certifies: the analytic kernels of Theorems T and J; the ε⁴ algebra behind A₄ and the balance; that F's on-line data satisfy the reduced constraints and give A₄ = −(4π/9)β².
- Does NOT certify: the identification of `lineS` and of the jets ∂_uŜ₁, W, R₁ with the tensor calculus of the Master prelude (VERIFIED sympy, §5 A, B, C, E); the Taylor-form argument of Theorem J step (i) beyond clause 2; the off-line null energy condition of F (hand argument + numerics, §4.3); anything about quantum fields (T^Q is the local model tensor); that F is uniformly perturbative (it is not).
- Non-vacuity (compiled `example`s, scratch): clause 1's hypotheses hold for f0 = 0, f1 = z², b = 1; without `f0 ≤ C|z|⁵` clause 1 is false (f0 = z², f1 = −z²); clause 2 fails without boundedness (f = v²); clause 5's hypotheses hold for α = β = 1, q̂ = 2, ĝ = 1.
- Lean log: `lean_check` rel_path `src/Scratch_r2_anec-reduced-order-fourth.lean`: Challenge (102 lines) 0 errors, 1 sorry; Challenge + examples 0 errors; full proof (440 lines with `#print axioms`) `error_count 0, sorry_count 0`, 20.4 s, axioms [propext, Classical.choice, Quot.sound]. First attempt had 3 errors, all in the helper for ∫dv/(1+v²)² (a redundant rewrite; two `convert … ring` steps replaced by typed `Tendsto` terms). One check died with "Lean LSP server exited (rc=-15)" (shared memory cap), retried.
- Statement audit: RefB2 **SOUND** for sha256 44babce6…863e (board #437; own hand proofs of clauses 1, 2, 4, 5; bridge re-derived with own code: residual 0 for Ŝ(n), the jets of §4.1 and of Theorem J; numerics of F reproduced). `proof_propose_challenge` was called five times and each time returned "Lean LSP elaboration timed out after 90s for src/Scratch.lean" or "server exited (rc=-15)" (shared scratch path under load); no draft id exists. `proof_create_project`: created, challenge_sha256 44babce68053b077c4bf24737e1fd73a90b86723b146683cfb1f77200d4e863e.
- Lock / submit / verify: `proof_submit_lemma` first attempt failed with "lake build timed out after 180 seconds" (server under memory pressure, board #445/#453), second attempt accepted (stage proved, axioms [propext, Classical.choice, Quot.sound], 438-line source = the scratch source without its `#print axioms` line, `import Mathlib` as in the Challenge); `proof_verify --mode plain --wait-seconds 40` id 76, polled once: status accepted, exit_code 0, kernels [nanoda, lean-default], log tail "nanoda kernel accepts the solution / Lean default kernel accepts the solution / Your solution is okay!". Proof source: `proof_status --project-id anec-reduced-order-fourth --file src/Main.lean`. Paranoid run and final-source re-check: for RefB2's successor.

## 7. Dead ends and lessons
- Plane-symmetric and u-independent ansätze with β of the "wrong" sign: the balance gives J = −8α(3α+2β)m′² (σ = 1), so a u-independent family needs α(3α+2β) ≤ 0; the general-β family needs ψ₀,uu‴ ≠ 0 (σ ≠ 1).
- A background with only ψ₀,uu growing (no r⁴ term): R₁′ ≠ 0 but no bounded fourth-order solution (§3 sharpness).
- Exactness of the truncated family for fixed ε on the whole line: fails in the tails (terms linear in decaying derivatives at O(ε⁵) against J ~ m′²); an exact family would need the on-line equations Ŝ(k) ≥ 0 and ∂_uŜ(k) = 0 solved to all orders (two ODEs on the line; not done).

## 8. Handover for a successor (what is left, exactly)
- α < 0, formal reading. Reduced problem (isotropic ansatz of §4.1 with t ≠ 0): find functions of v with q″ > 0, γ″ ≥ 0, t″² ≤ q″γ″ (background form), m bounded, m″ ≥ |α|(4γ″ − 2t‴) (W ≥ 0), P″ = 2α(q‴ − t″), ρ = 12m′ − 12P″ bounded with bounded primitive, and −(4αβ/3)∫m′ρ ≥ (α²/6)∫ρ² > 0 (balance, pointwise J ≥ 0 preferred). With B := q″ − t′ ≡ 0: Θ = 2q″ obeys (1/Θ)″ ≤ m″/(2|α|Θ²), and integrating over ℝ forces m constant (hand, unaudited). Not tried: B ≢ 0; anisotropic jets (ψ₀,uA′ ≠ 0, ∂_vψ₀,ABC ≠ 0, where the third-order source S₃ = 4β|∇_⊥ψ₁,v|² enters and the balance gains the boundary term 8β a·[∇_⊥ψ₂]); a proof of impossibility.
- Exact family. Solve on Γ₀ the two ODEs Ŝ(k) = S ≥ 0 and ∂_uŜ(k) = 0 exactly in ε (unknowns: ψ|Γ₀, ψ_u|Γ₀, Δ_⊥ψ|Γ₀, ψ_uu|Γ₀), with a compactly supported perturbation, then prove positivity of the weighted form off the line; in the u-independent class (ψ = ψ(v,x), needs α > 0, β ≤ −3α/2) only the first ODE is needed: N″ + 2(y′/y)N′ − 2(1 + β/α)(y″/y)N = (S − 2y″)/(4εα) for N = yΔ_⊥ψ/2 with y = ψ|Γ₀ prescribed.
- Global extension of F (it lives on a thin tube; GH's A_gh rejects it) and Theorem J at orders ≥ 6 (expected: by induction the transverse jets of every ψⱼ are v-independent under bounded jets; only order 4 is written out).

## Appendix A. Challenge.lean (whole file; sha256 44babce68053b077c4bf24737e1fd73a90b86723b146683cfb1f77200d4e863e; copy at /tmp/r2_102/chal.lean)
```lean
import Mathlib

open Real MeasureTheory

noncomputable section
namespace MasterConjecture

/-- The line functional of the conformally flat anomaly model. For `g = ψ⁻² η` on the flat chart
(`η = -2 du dv + dx²`) and the null direction `k = ∂_v`, the classical part of the stress tensor of
a solution of `G = S_cl + ε T^Q[α, β; g]` obeys, at every point,
`ψ · S_cl(k, k) = 2 ψ_vv (1 - ε c) + ε (α/3) (ψ R_vv + 2 ψ_v R_v) + 4 ε β ψ w`,
with `R` the curvature scalar, `c = (α/3) R + β b`, `b = 2 ψ Δ_⊥ψ - 2 |∇_⊥ψ|² + 4 ψ_u ψ_v` and
`w = |∇_⊥ ψ_v|²`. The arguments are the values of `ψ, ψ_v, ψ_vv, R_v, R_vv, c, w` at the point. -/
def lineS (α β ε psi psi' psi'' R' R'' c w : ℝ) : ℝ :=
  2 * psi'' * (1 - ε * c) + ε * (α / 3) * (psi * R'' + 2 * psi' * R') + 4 * ε * β * psi * w

/-- **Rung M3 at fourth order, conformally flat anomaly model: the one-dimensional kernels.**
(1) Transverse scaling kernel (first-order rigidity). Let `f0 + ε f1` be bounded below by `-C ε²`
for small `ε > 0` on `|z| < r` (the null energy condition of the classical source to first order,
along a transverse line `z` through a point of the null line), let `f0 ≤ C |z|⁵` (the background
term is flat to fourth order) and `f1 ≤ ℓ z + b z² + C |z|³`. Then `ℓ = 0` and `b ≥ 0`.
(2) A bounded function on the whole line with non-negative second derivative has vanishing first
and second derivative.
(3) Fourth-order coefficient of the line functional. For a family `ψ = 1 + ε² Y₂ + ε³ Y₃ + ε⁴ Y₄`,
`R = R₀ + ε R₁ + ε² R₂ + ε³ R₃` (`R₀` constant), `c = c₀ + ε c₁ + ε² c₂` with
`c₁ = (α/3) R₁ + β b₁`, `w = ε⁴ w₄`, and with the second- and third-order saturation relations
`Y₂ = -(α/6) R₁ + k₂`, `Y₃'' = -(α/6) (R₂'' + c₀ R₁'')`, the line functional is, as a polynomial
in `ε`, `ε⁴ (Φ'' - (α²/6) R₁'² + (α β/3) b₁ R₁'') + ε⁵ (…)`, where
`Φ = 2 Y₄ - 2 c₀ Y₃ + (α/3) R₃ + (α k₂/3) R₁ + (α²/36) R₁²` (stated for the values of the functions
and their derivatives at one point; primes are `d/dv`).
(4) Fourth-order balance. If `Ψ` is bounded and `Ψ'' = S + (α²/6) ρ² + (α β/3) b' ρ` with `S ≥ 0`
(`S` the fourth-order classical source on the line, `ρ = R₁'`, `b' = b₁'`) and
`α β b' ρ ≥ 0` pointwise (e.g. `β = 0` or `b' = 0`), then `S = 0` and `α ρ = 0` on the line.
In general, if `Ψ' → 0` at both ends, `∫ (S + (α²/6) ρ² + (α β/3) b' ρ) = 0`.
(5) Explicit data violating saturation, for every `α > 0` and every `β`: with `m = arctan`
(first-order transverse Hessian `ψ₁,AB = m δ_AB`), background `ψ₀,uu = q` with
`q'' = qh + (3α + β)/(6α²) arctan` and `ψ₀ ∋ (gh v²/16) |x|⁴`: `q'' > 0`, the transverse
coefficient `W = 2 m'' + 8 α gh > 0`, `ρ = R₁' = 12 m' - 24 α q''' = -(4β/α) m'`, the fourth-order
source `J = -(α²/6) ρ² - (α β/3) (4 m') ρ = (8/3) β² m'² ≥ 0`, `Y₂ = -(α/6) R₁` is bounded with
`Y₂' = (2β/3) m'`, and the fourth-order ANEC coefficient is
`A₄ = -2 ∫ Y₂'² dv = -(4π/9) β²`. -/
theorem ro_fourth_order_kernel :
    -- (1) transverse scaling kernel
    (∀ (f0 f1 : ℝ → ℝ) (ℓ b C r ε₀ : ℝ), 0 < r → 0 < ε₀ → 0 ≤ C →
      (∀ ε z : ℝ, 0 < ε → ε < ε₀ → |z| < r → -(C * ε ^ 2) ≤ f0 z + ε * f1 z) →
      (∀ z : ℝ, |z| < r → f0 z ≤ C * |z| ^ 5) →
      (∀ z : ℝ, |z| < r → f1 z ≤ ℓ * z + b * z ^ 2 + C * |z| ^ 3) →
      ℓ = 0 ∧ 0 ≤ b) ∧
    -- (2) bounded and convex on the whole line
    (∀ (f f' f'' : ℝ → ℝ) (C : ℝ), (∀ v, HasDerivAt f (f' v) v) →
      (∀ v, HasDerivAt f' (f'' v) v) → (∀ v, 0 ≤ f'' v) → (∀ v, |f v| ≤ C) →
      (∀ v, f' v = 0) ∧ (∀ v, f'' v = 0)) ∧
    -- (3) fourth-order coefficient of the line functional
    (∀ (α β c0 c2 b1 k2 r1 r1' r1'' r2' r2'' r3' r3'' y3 y3' y4 y4' y4'' w4 : ℝ),
      ∃ q0 q1 q2 q3 q4 : ℝ, ∀ ε : ℝ,
        lineS α β ε
          (1 + ε ^ 2 * (-(α / 6) * r1 + k2) + ε ^ 3 * y3 + ε ^ 4 * y4)
          (ε ^ 2 * (-(α / 6) * r1') + ε ^ 3 * y3' + ε ^ 4 * y4')
          (ε ^ 2 * (-(α / 6) * r1'') + ε ^ 3 * (-(α / 6) * (r2'' + c0 * r1'')) + ε ^ 4 * y4'')
          (ε * r1' + ε ^ 2 * r2' + ε ^ 3 * r3')
          (ε * r1'' + ε ^ 2 * r2'' + ε ^ 3 * r3'')
          (c0 + ε * (α / 3 * r1 + β * b1) + ε ^ 2 * c2)
          (ε ^ 4 * w4)
        = ε ^ 4 * ((2 * y4'' - 2 * c0 * (-(α / 6) * (r2'' + c0 * r1'')) + α / 3 * r3''
              + α * k2 / 3 * r1'' + α ^ 2 / 36 * (2 * r1 * r1'' + 2 * r1' ^ 2))
            - α ^ 2 / 6 * r1' ^ 2 + α * β / 3 * b1 * r1'')
          + ε ^ 5 * (q0 + ε * q1 + ε ^ 2 * q2 + ε ^ 3 * q3 + ε ^ 4 * q4)) ∧
    -- (4) fourth-order balance
    (∀ (Ψ Ψ' Ψ'' S ρ b' : ℝ → ℝ) (α β C : ℝ), (∀ v, HasDerivAt Ψ (Ψ' v) v) →
      (∀ v, HasDerivAt Ψ' (Ψ'' v) v) → (∀ v, |Ψ v| ≤ C) → (∀ v, 0 ≤ S v) →
      (∀ v, Ψ'' v = S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) →
      (∀ v, 0 ≤ α * β * (b' v * ρ v)) →
      (∀ v, S v = 0) ∧ (∀ v, α * ρ v = 0)) ∧
    (∀ (Ψ' Ψ'' S ρ b' : ℝ → ℝ) (α β : ℝ), (∀ v, HasDerivAt Ψ' (Ψ'' v) v) →
      (∀ v, Ψ'' v = S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) →
      Integrable Ψ'' → Filter.Tendsto Ψ' Filter.atTop (nhds 0) →
      Filter.Tendsto Ψ' Filter.atBot (nhds 0) →
      ∫ v, (S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) = 0) ∧
    -- (5) explicit data with negative fourth-order ANEC coefficient
    (∀ (α β qh gh : ℝ), 0 < α → 1 < 4 * α * gh → |3 * α + β| * π < 12 * α ^ 2 * qh →
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => 1 / (1 + t ^ 2)) (-(2 * v) / (1 + v ^ 2) ^ 2) v) ∧
      (∀ v : ℝ, 0 < qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan v) ∧
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan t)
        ((3 * α + β) / (6 * α ^ 2) * (1 / (1 + v ^ 2))) v) ∧
      (∀ v : ℝ, 0 < 2 * (-(2 * v) / (1 + v ^ 2) ^ 2) + 8 * α * gh) ∧
      (∀ v : ℝ, 12 * (1 / (1 + v ^ 2))
          - 24 * α * ((3 * α + β) / (6 * α ^ 2) * (1 / (1 + v ^ 2)))
        = -(4 * β / α) * (1 / (1 + v ^ 2))) ∧
      (∀ v : ℝ, -(α ^ 2 / 6) * (-(4 * β / α) * (1 / (1 + v ^ 2))) ^ 2
          - α * β / 3 * (4 * (1 / (1 + v ^ 2)) * (-(4 * β / α) * (1 / (1 + v ^ 2))))
        = 8 / 3 * β ^ 2 * (1 / (1 + v ^ 2)) ^ 2) ∧
      (∀ v : ℝ, -(α / 6) * (12 * Real.arctan v
          - 24 * α * (qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan v))
        = 4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan v) ∧
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => 4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan t)
        (2 * β / 3 * (1 / (1 + v ^ 2))) v) ∧
      (∀ v : ℝ, |4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan v - 4 * α ^ 2 * qh| ≤ |β| * π / 3) ∧
      Integrable (fun v : ℝ => (2 * β / 3 * (1 / (1 + v ^ 2))) ^ 2) ∧
      -2 * ∫ v : ℝ, (2 * β / 3 * (1 / (1 + v ^ 2))) ^ 2 = -(4 * π / 9) * β ^ 2) := by
  sorry

end MasterConjecture
```
