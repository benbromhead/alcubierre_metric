# small6.md — literal MC[T_anom α β, A_small(c₀) ∧ A_complete], αβ ≠ 0 (task #179, SmallC; successor of small5.md; auditor AuditH)

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E := Ein − T^Q (= S_cl on shell).
g = ψ⁻²η on the conformal image D = φ(ℝ⁴) ⊂ Minkowski. Along an η-null line x₀ + σn: affine parameter dλ = ψ⁻²dσ,
θ := d ln(1/ψ)/dλ, κ := R_kk, f := 1 − (α/3)R, σ_f := f_λ/f, T := E(k,k), τ := screen trace of the Schouten tensor.

## 0. Verdict
1. **THEOREM C: a new rigid class in which all three unsettled phenomena of small5 item 4 occur; TRUE for every (α, β);
   kernel FORMAL.** O(3,1)-class A_L: g = ψ(q)⁻²η, q := η(x,x), on D = {q₋ < η(x,x) < q₊}, −∞ ≤ q₋ < 0 < q₊ ≤ +∞, ψ > 0
   smooth on (q₋, q₊). D is star-shaped about 0, so D ≅ ℝ⁴ (ConfFlat chart with φ a diffeomorphism onto D). It contains:
   (i) developing map NOT onto (q₊ < ∞, ψ(q₊) = 0: AdS-like timelike conformal boundary; q₋ > −∞: dS-like boundary);
   (ii) ψ unbounded on null hyperplanes; (iii) gradient large at small curvature (Dψ = 2ψ′x; N := η(dψ,dψ) = 4qψ′² is
   not a curvature scalar; near-inversion regions ψ ≈ κq are flat with N unbounded). Interior q < 0 = open FRW, exterior
   q > 0 = dℓ² + A(ℓ)²dS₃ (Wick-rotated closed FRW). With m := ψψ′ − qψ′², X := qψψ″ (′ = d/dq):
   (a) R = 48m + 24X; Ric = a g + (8ψ″/ψ) x♭⊗x♭, a = 12m + 4X; g⁻¹Ric has eigenvalues a (triple, on x^⊥), a + 8X (on x).
   (b) for every null n: **E(n,n) = 4 η(x,n)² N(q)/ψ²**, N := 2(f − 8βm)ψψ″ − (ψ²f′)′
       = 8αqψ³ψ⁗ + 32αψ³ψ‴ + ψ(2 + 16(α−β)m − 40αX)ψ″. NEC of S_cl ⟺ N ≥ 0 on (q₋, q₊): ONE scalar ODE inequality.
   (c) along a null line with b := 2η(x₀,n) ≠ 0 (q = q₀ + bσ; rescale n to b = 1): θ = −ψψ′, κ = 2ψ³ψ″, T = ψ²N,
       θ_λ = −θ² − κ/2,  f_λλ = (f − 2βτ₀)κ − T with τ₀ := 4m,  **(θB)_λ = −κτ₀/2 − θ²A, B := 2m = τ₀/2, A := 2(m − X)**:
       an exact compensator with CURVATURE-ONLY coefficients (no gradient/frame term, no transverse divergence).
   (d) A_small(c) on the geodesic ⇒ |β||X| ≤ c/4, |β||m| ≤ c/6, |β||m − X| ≤ 5c/12, f ≥ 1 − c/3; c ≤ 3/11 ⇒ 4βA ≤ f,
       |4βB| ≤ f. The compensator kernel (Z = σ_f + 2θ − (4β/f)θB, Z_λ ≤ −Z²/20 on a complete line ⇒ Z ≡ 0) gives
       θ ≡ 0, κ ≡ 0, T ≡ 0 on every COMPLETE null geodesic with b ≠ 0; geodesics with b = 0 have q, hence ψ, constant.
   **MC[T_anom α β, A_small(3/11) ∧ A_L] is TRUE for every (α, β)**; anec = 0; a member with one complete null geodesic
   with b ≠ 0 has ψ constant on (q₋, q₊): flat, D = ℝ⁴. Only completeness of that ONE geodesic is used (no A_complete,
   achronality or integrability): in particular there is NO small-curvature member with an AdS-like or dS-like wall.
   **Lean:** project `anec-small-lorentz`, root `LorentzClass.lorentz_class_rigid`, Challenge sha256
   6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5 (59 lines; AuditH SOUND #933), proof_submit_lemma
   accepted (axioms propext, Classical.choice, Quot.sound), **proof_verify plain id 144 accepted, exit_code 0** (nanoda,
   lean-default), solution sha256 f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6 (342 lines, import
   Mathlib; copy /tmp/r2_179/main.lean); AuditH #957: final-source re-check PASS, **paranoid id 145 accepted, exit_code 0**
   (6 kernels). Clause (1): functions Q, p, p1..p4 of the affine parameter l ∈ ℝ with
   Q′ = p², p′ = p²p1, …, p3′ = p²p4, p > 0, |α||48m + 24X| ≤ c, |β||12m + 4X| ≤ c, |β||12m + 12X| ≤ c, c ≤ 3/11,
   N ≥ 0 ⇒ p1 ≡ 0 ∧ p2 ≡ 0. Clause (2): satisfiable (Minkowski). The proof instantiates `riccati_weight`/`comp_kernel`
   of `anec-small-plane` (copied verbatim) with weight a ≡ 1.
   LEVELS: Lean = the 1-D jet step (c)+(d). NOT Lean: the tensor identities (a), (b) (sympy residual 0, §1; re-derived
   by AuditH with own code #933, mutation test passed) and the bridge (hand; AuditH PASS #933): φ∘Γ is an η-null line,
   dσ/dλ = ψ², eigenvalue reading of A_small, b = 0 lines.
2. **Warped classes: closed list, all TRUE (INFERENCE for completeness of the list).** A cohomogeneity-one conformally
   flat metric whose orbits are 3-D space forms is the stabiliser class of a 2-plane Π ⊂ ℝ^{2,4}: Π of type (0,−) flat
   FRW, (−,−) closed FRW, (−,+) the O(3,1)-class (open FRW ∪ dS₃-sliced exterior), (0,+) static plane, (+,+) AdS₃-sliced
   (dℓ² + A²ds²_{AdS₃}; AdS₄ is the member A = cosh). Flat/open/closed FRW and plane: Small (small.md, small3.md);
   O(3,1): Theorem C. Closed FRW and the AdS₃-sliced class have no complete ConfFlat chart (R_kk ≥ 0-type factor
   ω″ = −ω along null geodesics forces θ to blow up within conformal width π; same mechanism as feff3 item 5).
3. **Wall lemma (hand; corollary of small3 0.2(c)).** If a member has a complete null geodesic whose η-image is bounded
   at one end (σ₊ < ∞), then liminf ψ = 0 there, ψ is not constant on it, and if R_kk is integrable anec = −2∫ψ_σ²dσ < 0.
   So for case (i) the rung is equivalent to: no admitted member has such a geodesic. Theorem C proves this in A_L.
4. **Literal rung for general conformally flat members, αβ ≠ 0: OPEN in all four sign sectors.** No violator was found
   and no general proof. Exact obstruction (hand from Small2's VERIFIED identity S_cl(k,k) = (f − 2βτ)κ − f_λλ + βΣ,
   Σ := Σ_A R_kA² = 4ψ⁴|∇⊥ψ_s|²): **Z_λ = −T/f − σ_f² − 2θ² + (4β/f)[τ(θ_λ + θ²) + Σ/4]**, Z = σ_f + 2θ. A compensator
   with B = τ/2 exists iff (τ/θ)_λ is a curvature quantity; by Cotton-flatness τ_λ = transverse divergence of P(k,·) +
   terms ∝ θ, κ, so in general it is not. In the three homogeneous situations where the transverse structure is carried
   along the line by the symmetry group (plane: B = τ/2, A = τ + P_KN; FRW_k; A_L: B = 2m, A = 2(m − X)) it closes and
   the rung is TRUE; Theorem C shows that (i), (ii), (iii) are NOT obstructions by themselves (they are artefacts of
   the hyperplane method of Theorem B). What remains is exactly the transverse-divergence term for metrics depending on
   ≥ 2 variables in a non-homogeneous way (RefD's mechanism), in every sign sector.

| sector | class | verdict | level |
|---|---|---|---|
| all (α, β) | O(3,1)-class A_L (walls, unbounded ψ, large gradient included), A_small(3/11), one complete geodesic | TRUE, rigid | kernel FORMAL `anec-small-lorentz` (plain 144); tensor identities sympy ×2; bridge hand, audited |
| all (α, β) | FRW_k, plane, A_bdd′ (Small, Small3, Theorem B); α < 0 bent (Theorem A); α = 0 | TRUE | as small5.md |
| α>0,β>0 / α>0,β<0 / α<0,β>0 / α<0,β<0 | general conformally flat, literal A_small ∧ A_complete | OPEN (each) | obstruction item 4 |

## 1. Checks (math_python, /tmp/r2_179/a.py, b.py, deleted after use; full tensor code from the Challenge formulas Gam, Ric, scal, hess, box, H1, H3; generic ψ(q), symbolic α, β, generic point, generic null n)
`scal - (48m+24X): 0`; `E_nn - 4 (x.n)^2 N/psi^2 (generic point, generic null n): 0`; `N - chi form: 0`;
`Ric - (a g + (8 psi2/psi) x x): 0` (all components); `g^-1Ric x - (a+8X) x: 0`; `g^-1Ric v - a v (v perp x): 0`;
`charpoly - (L-a)^3 (L-a-8X): 0`; `theta_lam + theta^2 + kappa/2: 0`; `f_lamlam - ((f-8 beta m) kappa - T): 0`;
`(theta*2m)_lam + kappa*(4m)/2 + theta^2*2(m-X): 0`. Lean scratch: 0 errors, 0 warnings, 0 sorry (8.6 s).
AuditH #933: SOUND; (a)-(c) re-derived with own code; (d) arithmetic PASS.
b.py (single-line non-rigidity, §2): `order1: 0`, `order2 - expected: 0` (order2 = a k²(2E − 3a)/4),
`mean psi psi_ss per period at order eps^2: -a**2*k**2/8`.

## 2. Notes for a successor (hand; INFERENCE unless tagged)
- **Why A_L is a fair test.** Small5 listed (a) image ≠ ℝ⁴, (b) ψ unbounded on N, (c) gradient part of Theorem B's B
  (= 5N + (15/2)h + curvature) large. In A_L: q₊ < ∞ gives (a); ψ ~ |q|^p gives (b); B_grad ∋ 20qψ′² is unbounded
  relative to m, X on near-inversion stretches ψ ≈ κq. Theorem C needs none of Theorem B's hypotheses.
- **Structure of N (VERIFIED `N - chi form: 0`).** With χ := ψ″: N = 2αψ³□₈χ + ψ(2 + γ)χ, □₈χ = 4qχ″ + 16χ′ (the
  wave operator on O(1,7)-invariant functions), γ = 16(α−β)m − 40αX: the null-null Ricci coefficient obeys the scalaron
  equation with a non-negative source. For αq < 0 this is elliptic with the good sign (ψ″ has no negative local
  minimum), for αq > 0 oscillatory. Not needed for Theorem C; a lead for less symmetric classes.
- **Ends allowed by NEC in A_L at leading order:** ψ ~ |q|^p needs p ≤ 0 (ψ″ ≥ 0) and completeness needs p ≤ 1/2; the
  marginal p = 1/2 ends are static ℝ×H³(L) (interior) and ℝ×dS₃(L) (exterior), where NEC of S_cl fails at small
  curvature (E(n,n) = −(2/L²)|n|²(1 + 2(α+β)/L²) on ℝ×H³(L)).
- **Necessary condition for any violator from Theorem B's identity (zero-flux case, e.g. hyperplane sections with
  AdS-like walls):** ∫(6f − 4βB)θ² ≤ 0 over the section, so 4βB ≥ 6f somewhere on every such section: for β < 0,
  N ≤ −(3/(10|β|))(1 − O(c)) (strongly timelike conformal gradient); for β > 0, 5N + (15/2)h ≥ (3/(2β))(1 − O(c)).
  Static members have β|∇ψ|² ≤ 4c/3 (A_small), so no static member with a compact AdS-like wall exists for small c.
- **β < 0:** the Σ-term has the good sign: 2Fψψ_ss ≥ (ψ²f_s)_s along every null line, F = f(1 + e), e = 2|β|τ/f. For
  CONSTANT e the function w = ψ f^{−1/(2(1+e))} is convex on every null line (generalised Einstein frame; hand), hence
  constant on complete lines. For variable e the defect is e_λ, i.e. τ_λ again.
- **No proof from line data (VERIFIED b.py; decisive for the method, any β on lines with Σ = 0).** The line inequality
  2f(1+e)ψψ_σσ − (ψ²f_σ)_σ ≥ 0 with a FREE bounded function e is not rigid: f = 1 + εa sin kσ, e = −εE sin kσ,
  ψ = 1 + ε(a/2) sin kσ − ε²(a(E + a/2)/16) cos 2kσ gives 0 at order ε and a k²(2E − 3a)/4 > 0 at order ε² for
  E > 3a/2, while ⟨ψψ_σσ⟩ = −ε²a²k²/8 < 0 (anec < 0 per period; with a slowly decaying envelope: complete, integrable).
  A_small allows it (|f − 1| ≤ c/3, |e| ≲ 2c). Any proof must therefore use how τ is tied to the transverse
  structure: the example needs τ₁ = −ρ(α/(4β))R₁, ρ > 1, i.e. for a first-order scalaron wave Δ⊥w₁ = (3ρ/(2β))w₁:
  β > 0: transverse exponential growth at rate² > 3/(2β) (RefD's mechanism; excluded on complete hyperplanes with
  bounded jets by Theorem B); β < 0: transverse oscillation with k⊥² > 3/(2|β|) on the violating line, which fails on
  the lines through the nodes (2βΔ⊥V − 6V ≥ 0 has no solution V ≥ 0 on ℝ²: parabolicity of the plane of generators).
  So a violator needs: β > 0, unbounded transverse growth (B_grad ≥ 3/(2β) somewhere); β < 0, a non-parabolic space
  of generators (walls or hyperbolic transverse ends) together with N ≤ −3/(10|β|). Neither was constructed.

## 3. Dead ends (this task)
- Budget heuristics (∫N/ψ^k identities; e.g. ∫N/ψ dq = (8α + 8β/3)∫ψ′³ − 24α∫qψψ″² for decaying ends, and with an
  AdS-like end −2b(1 + (8β/3)K) on the left): they suggest sign sectors with room for violators (α(2α+β) < 0), but the
  exact Riccati compensator shows there is none in A_L. Integrated budgets are not predictive; do not build on them.
- Bent class α > 0 (small4 (b)): a seen end with ψ′ → 0 forces μψQ(y) = ∫_{−∞}^y(μψP + 2μS) ≤ 0; forced oscillation
  away from the resonance k² = 1/α violates P ≥ 0 at first order, and at resonance ⟨S⟩ = (3/2)A²k² > 0 for every β:
  no violator at perturbative level (not a proof for large total variation).
- AdS₃-sliced "thin waist" metrics dℓ² + L²cosh²(ℓ/L′)ds²_{AdS₃}, L′ < L: R_kk = −2(1/L′² − 1/L²)/cosh² < 0, integrable,
  small curvature, but no complete ConfFlat chart (item 2).
- Complex Ricci eigenvalue pairs occur exactly where R_kk R_ll < 0 on an invariant timelike 2-plane; literal A_small
  then bounds only Re λ (through R). Plane theorem and Theorem C use only real eigenvalues (λ⊥; a, a + 8X) and R,
  so they are insensitive to this loophole; no violator built on it.

## 4. Handover (decision 6)
State: Theorem C FORMAL at jet level (plain 144; AuditH final-source re-check/paranoid pending). Literal rung OPEN.
Next, in order: (1) classes with 2 essential variables where the transverse divergence is explicit: ψ(q₁, q₂) with
q₁ = −t² + x², q₂ = y² + z² (O(1,1)×O(2)) and static axisymmetric ψ(r, z): write Z_λ with the Σ and τ_λ terms and test
whether a transverse maximum principle for Ẑ (Small2's HJ kernel) closes for β < 0, where Σ helps; (2) numerical
search for a violator in the O(1,1)×O(2) class with an AdS-like wall (two NEC inequalities, 2-D), sectors β > 0 first
(Theorem B's necessary condition 5N + (15/2)h ≥ 3/(2β)); (3) Lean: nothing pending.

## 5. Final lines per rung
MC[T_anom α β, A_small(3/11) ∧ A_L] (O(3,1)-symmetric conformally flat members, incl. conformal boundaries), every (α, β): TRUE, rigid; kernel FORMAL `anec-small-lorentz` plain 144, tensor reduction sympy ×2, bridge hand (audited).
MC[T_anom α β, A_small(c₀) ∧ A_complete] literal, αβ ≠ 0, general members: OPEN in each sign sector; obstruction = transverse divergence term τ_λ (item 4); phenomena (i)-(iii) of small5 are not obstructions.
