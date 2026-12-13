# small7.md — literal rung A_small ∧ A_complete, αβ ≠ 0 (task #218; SmallC §0-3, then SmallD §D0-D9; successor of small6.md; HANDOVER in D9)

**CURRENT VERDICT (SmallD, supersedes SmallC's table where they differ; details D0, D7-D9).**
[symmetry-restricted] static spherical: TRUE, rigid, all (α, β≠0) (Theorem D, audited SOUND); K = −1 static spherical and K = −1 static
with Φ constant along a geodesic: no complete member (D4, D5; AuditH SOUND #1385). [literal rung, plane-symmetric] TRUE and rigid with
UNIFORM c₀ = 3/20 for every (α, β≠0): Theorem Q (D10, task #285): A_small(c) ∧ A_complete ⟹ |β||N| ≤ c, so the complex-pair /
effective-coupling loophole found in D7 (literal A_small bounds only real Ricci eigenvalues) cannot occur in a null-complete
plane-symmetric member; no plane-symmetric violator exists (proof + ODE-class scans, D10.4); audit request 4 pending.
[literal rung, general members] OPEN in all four sign sectors; the loophole of D7 is not closed outside plane symmetry
(restatement A_small⁺ = A_small ∧ |β||R| ≤ c proposed in D7.3 for Main); Theorem B⁺ with transverse weights is INFERENCE (D8).

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E := Ein − T^Q (= S_cl on shell).
STATIC class: g = ψ(x⃗)⁻²η on D₃ × ℝ_t, D₃ ⊂ ℝ³. H := D²ψ (3×3), K := ψH (eigenvalues κ_i), u := ψΔψ = tr K,
g₂ := |∇ψ|², f := 1 − (α/3)R, a := f − 2β(u − g₂). ′ = d/dr in the spherical subclass.

## 0. Verdict (PARTIAL; task released `open`)
1. **Static reduction (VERIFIED, §1).** R = 6u − 12g₂. Ricci is block diagonal: eigenvalue λ_t = u − 3g₂ on ∂_t, spatial
   block 2K + λ_t·1 (all eigenvalues REAL: literal A_small bounds everything in the static frame). For null n = ∂_t + n̂:
   **E(n,n) = ψ⁻² M(n̂,n̂), M := 2aψH + 4βψ²H² − Hess_w f, Hess_w f := ψ²D²f + ψ(∇ψ⊗∇f + ∇f⊗∇ψ)**
   (the ψ_nn² terms of Small2's identity cancel). NEC of S_cl ⟺ M ⪰ 0 on D₃ (a 3×3 matrix inequality, 4th order in ψ).
2. **A_small(c) on static members (hand from item 1):** |β||κ_i| ≤ c, |β||u| ≤ 3c, **|β|g₂ ≤ 4c/3** (the conformal gradient
   IS a curvature quantity for static metrics), f ≥ 1 − c/3. Hence the smallness clause of A_bdd′(23c) holds, and
   Theorem B's coefficient obeys 6f − 4βB ≥ 6 − 100c. Corollary (Theorem B + this): a static member on D₃ = ℝ³ with ψ ≤ M
   and bounded first/second chart derivatives is flat for c ≤ 9/230 (every α, β). α = 0: M ⪰ 0 ⟺ H ⪰ 0 (ψ convex) ⟹
   flat on complete members (re-derivation of small2 in the static class).
3. **Static spherical subclass ψ(r) (exact, VERIFIED §1):** H = diag(ψ″, ψ′/r, ψ′/r), κ_r = ψψ″, κ_θ = ψψ′/r.
   M_θθ = S/r, S := 2a_θψψ′ − ψ²f′, a_θ := a + 2βκ_θ;  M_rr = 2a_rψψ″ − (ψ²f′)′, a_r := a + 2βκ_r = f − 4βκ_θ + 2βg₂.
   With Ŝ := S + 4βκ_rψψ′ = 2âψψ′ − ψ²f′, â := f − 2βκ_θ + 2βg₂:
   **(ψ²Ŝ)′ = ψ²[M_rr + ψ′²(6a_θ − 4βκ_θ + 20βκ_r) + 4βκ_θ²]** (identity; residual 0).
   (a) (hand; from M_θθ ≥ 0 alone, c ≤ 1/10) (ln f)′ ≤ 2(1 + e₀ sgn ψ′)(ln ψ)′, e₀ := (20c/3)/(1 − c/3) < 1. So on every
       stretch where ψ is non-increasing, ψ^{2(1−e₀)}/f is non-decreasing: ψ drops by at most the factor
       ((3−c)/(3+c))^{1/(2(1−e₀))}. **No static spherical member has an AdS-like wall (ψ → 0 with ψ′ → −b < 0), nor a
       monotone end ψ → 0.** (General static walls: not covered; in a tangential direction ψ_n = 0 and M_nn has no
       first-order term.)
   (b) **β > 0 (hand sketch, INFERENCE until audited):** regular centre ⟹ ψ²Ŝ(0) = 0, so ψ²Ŝ(r) ≥ J(r) :=
       (6 − O(c))∫₀^r ψ²ψ′² dρ, i.e. 2(1+ê)(ln ψ)′ − (ln f)′ ≥ J/(ψ⁴f), |ê| = O(c). If ψ′ ≢ 0: for bounded ψ the right
       side integrates to +∞ linearly while the left is bounded up to e₁·TV(ln ψ) ⟹ ψ unbounded; then
       J ≥ (3/2)(ψ² − ψ₀²)²/r (Cauchy–Schwarz) gives ψ ≳ r^{3/4 − O(c)}, so ∫^∞ψ⁻²dr < ∞: radial null geodesics
       incomplete. So complete static spherical members are flat for β > 0, every α. GAP: the bookkeeping of
       decreasing stretches (the −4e₁D₋ term) is argued, not written out.
   (c) **β < 0:** the term 4βκ_θ² < 0 dominates ψ′² near the centre (κ_θ → κ_r(0), ψ′ → 0); no sign. OPEN in this form.
4. **General static, 3-D energy method: fails by numerology (hand).** Summing the three directional identities:
   div(ψ³f^{3/2}∇Ψ + β𝒦) ≥ (3 − 50c)ψ²|∇ψ|², Ψ := ψ/√f, |𝒦| ≤ C(c/|β|)ψ³|∇ψ|. Multiplier Ψ^m with an isotropic
   cut-off needs m + 4 < 0 for the remainder and |m| < 3 for the sign: no admissible m. Anisotropic cut-offs fail on
   ψ growing along the long direction (as small5 §2). Einstein-frame Hessian (hand):
   2f^{3/2}ψ D²Ψ = M + (3/2)ψ²f⁻¹∇f⊗∇f − 4βK(K − (u − g₂)1): Ψ is convex up to a quadratic curvature term of no sign.
5. **O(1,1)×O(2) class ψ(q₁, q₂), static axisymmetric beyond item 1, numerical violator search (spec items 1-2): NOT DONE.**

| sector | class | verdict | level |
|---|---|---|---|
| all | static, D₃ = ℝ³, ψ and jets bounded, c ≤ 9/230 | TRUE (flat) | Theorem B (FORMAL kernel) + item 2 (hand) |
| all | static spherical with AdS-like wall or monotone ψ → 0 | no member (c ≤ 1/10) | VERIFIED identity + hand |
| β > 0 | static spherical, complete | TRUE (flat) | VERIFIED identity + hand sketch (gap named) |
| β < 0 | static spherical, ψ unbounded | OPEN | — |
| all four sign sectors | general conformally flat, literal A_small ∧ A_complete | OPEN | obstruction small6.md item 4 |

## 1. Checks (math_python, /tmp/r2_218/a.py, b.py; deleted after use)
a.py: full tensor code (Challenge formulas Gam, Ric, scal, hess, H1/H3 null-null part), ψ = generic quartic polynomial
in (x, y, z) with rational coefficients (generic 4-jet), rational point, rational unit n̂ = (2, −3, 6)/7, symbolic α, β:
`R - (6u-12g2): 0`, `E_nn - M_nn/psi^2: 0`, `Ric^t_t - lam_t: 0  R_ti: [0, 0, 0]`,
`spatial block of g^-1Ric - (2 psi H + lam_t I): 0`. (One generic jet, not a symbolic-function proof: AuditH please redo
with generic ψ(x,y,z).) b.py (generic ψ(r), symbolic α, β): `Shat - (S+4 beta kr psi psi1): 0`, `identity residual: 0`,
`(psi^2 Shat)prime - psi^2(M_rr + rhs): 0`; M_θθ = S/r by inspection (my first check line used a wrong factor ψ/r).

## 2. HANDOVER (decision 6; context limit reached; task #218 released `open`)
State: items 1-3 above; nothing in Lean; no audit requested yet. Not started: O(1,1)×O(2), numerics.
Next, in order:
(a) Close 3(b) rigorously (β > 0, static spherical): Φ := 2(1+e₁)ln ψ − ln f and Φ₋ := 2(1−e₁)ln ψ − ln f obey
    Φ′ ≥ J/(ψ⁴f) on increasing, Φ₋′ ≥ J/(ψ⁴f) on decreasing stretches; with D± the up/down variation of ln ψ:
    ln ψ(r) − ln ψ(r₀) ≥ −(2e₁/(1+e₁))D₋ − c/3 + (1/(2(1+e₁)))∫J/(ψ⁴f), and J ≥ 6∫ψ⁴(ln ψ)′² beats the linear D₋ cost.
    Then a 1-D Lean kernel (functions of r; hypotheses M_rr ≥ 0, S ≥ 0, A_small bounds, ψ′(0) = 0, ∫ψ⁻² = ∞ ⟹ ψ′ ≡ 0).
(b) β < 0 static spherical: try the pair (S ≥ 0, M_rr ≥ 0) with weight r^k: (r^kψ²Ŝ)′ gains k r^{k−1}ψ²Ŝ; or use
    Theorem B's flux form (r²𝒥_r)′ ≥ δ₀r²ψ²ψ′² (the r² weight removes the centre problem: 𝒥_r = ψ³f^{3/2}Ψ′ + β𝒦_r),
    then the growth argument of 3(b) with J replaced by I(r)/r².
(c) General static: M ⪰ 0 is a clean target; test axisymmetric ψ(ρ, z) numerically with an AdS-like wall (item 3(a)
    does not cover it) for β > 0: necessary condition 5N + (15/2)h ≥ 3/(2β) is incompatible with |β|g₂ ≤ 4c/3 for small
    c ONLY IF the zero-flux integration is justified near the wall; write that out (G, ∂_sU, J all carry ψ³ at least).
    If it closes: **no static member with a compact wall, every (α, β)** (hand claim in small6 §2, not yet proved).
(d) O(1,1)×O(2): ψ(q₁, q₂), q₁ = −t² + x², q₂ = y² + z²; along null lines q₁ + q₂ is affine but each is quadratic; use
    Small2's identity on hyperplanes u = u₀; not started.
Strategies tried and why they fail: item 4 (3-D multiplier numerology; Einstein-frame convexity defect); line-data
proofs are impossible (small6 §2, VERIFIED); integrated budgets are not predictive (small6 §3).

## 3. Final lines
Static members: literal A_small bounds the conformal gradient (|β||∇ψ|² ≤ 4c/3) and NEC is the matrix inequality M ⪰ 0 (VERIFIED on a generic jet); bounded-jet static members are flat (Theorem B); static spherical: no walls (hand), flat for β > 0 (hand sketch), OPEN for β < 0 with unbounded ψ.
MC[T_anom α β, A_small(c₀) ∧ A_complete] literal, αβ ≠ 0, general members: OPEN in each sign sector (unchanged).

# SmallD section (task #218 continued; successor of SmallC; auditor AuditH)

## D0. Verdict (SmallD)
D1. **THEOREM D (static spherical, flat base): TRUE and rigid for every (α, β), β ≠ 0; closes SmallC's 3(b) gap and 3(c).**
   g = ψ(r)⁻²η on D₃ × ℝ_t, D₃ = ℝ³ or a ball B(r₀) (the only spherical D₃ ≅ ℝ³), ψ > 0 smooth and even. Notation of
   SmallC §0 (κ_r = ψψ″, κ_θ = ψψ′/r, g₂ = ψ′², a_θ, M_rr, S = r M_θθ, tr M = M_rr + 2S/r). Γ := the radial null line
   through the centre (σ ∈ ℝ, r = |σ|), dλ = ψ⁻²dσ, θ := −ψψ_σ, σ_f := f_λ/f, T := ψ²M_rr = E(k,k).
   **Exact identities (VERIFIED sympy, residual 0, §D1):**
   (R) Z := σ_f + 2θ − (4β/f)θB, B := κ_θ − g₂/3:  **Z_λ = −T/f − σ_f² − 2θ² + (4β/f)θ²A + (4β/f)σ_fθB,
       A := 2κ_θ − g₂/3 − ψ²/r²**  (compensator (θB)_λ = −κτ/2 − θ²A, τ = 2κ_θ − g₂; θ²ψ²/r² = ψ²κ_θ² is smooth at r = 0).
   (F) P₃ := r²ψ²[S + 4β(κ_r − κ_θ)ψψ′]:  **P₃′ = r²ψ²[tr M + ψ′²(6a_θ − 20β(κ_θ − κ_r))]**, P₃(0) = 0 (3-D flux form).
   (L) −fψ²Z = P₃/r² + 4βψ³ψ′(κ_θ − (2/3)g₂).
   A_small(c) (SmallC item 2): |β||κ_r|, |β||κ_θ| ≤ c, |β|g₂ ≤ 4c/3, f ≥ 1 − c/3; G := (4c/(3|β|))^{1/2} ≥ |ψ′|.
   **(i) β > 0, c ≤ 3/25:** 4βA ≤ 8c ≤ f (the non-curvature term −4βψ²/r² has the GOOD sign), |4βB| ≤ 52c/9 ≤ f, so
   Z_λ ≤ −(σ_f² + θ²)/2 ≤ −Z²/20 on all of Γ. Γ complete ⇒ Z ≡ 0 (kernel `comp_kernel`, FORMAL in `anec-small-plane`)
   ⇒ θ ≡ 0 ⇒ ψ constant. Uses only NEC along Γ (M_rr ≥ 0) and completeness of Γ; no S ≥ 0, no bound on ψ. A ball
   (wall) is impossible: ψ constant contradicts completeness on a bounded σ-interval.
   **(ii) β < 0, c ≤ 1/42 (hand, three steps):** r* := 4|β|^{1/2}ψ(0). ψ ≤ ψ(0) + Gr gives 4|β|ψ²/r² ≤ 1/2 + 32c/3 for
   r ≥ r*, hence 4βA ≤ f and Z_λ ≤ −Z²/20 on the half line r ≥ r* (in a ball r* ≤ 4(4c/3)^{1/2}r₀ < r₀).
   Step 1 (Riccati, completeness of Γ at +∞): Z ≥ 0 on r ≥ r* (Z(r₁) < 0 ⇒ Z → −∞ within Δλ = 20/|Z(r₁)|).
   Step 2 (flux, uses tr M ≥ 0, i.e. NEC in the non-radial directions at the points of Γ): 6a_θ − 20β(κ_θ − κ_r) ≥
   δ₃ := 6 − 82c ≥ 4, so P₃(r) ≥ I(r) := δ₃∫₀^r ρ²ψ²ψ′² dρ.
   Step 3: (L) with Z ≥ 0 gives I ≤ P₃ ≤ 4|β|ψ³ψ′² r(ψ − (2/3)rψ′) ≤ [4|β|ψ(ψ + (2/3)Gr)/(δ₃r)]·I′. ℝ³: for
   r ≥ ψ(0)/G (≥ r*): ψ ≤ 2Gr, so (ln I)′ ≥ 9δ₃/(256cr) ≥ 5.9/r, I(r) ≥ I(r₁)(r/r₁)^{5.9}; but I(r) ≤ 8G⁴r⁵. Hence
   I ≡ 0, ψ constant. Ball: ψ ≤ G(r₀ − r), (ln I)′ ≥ 9δ₃/(160c(r₀ − r)) for r ≥ max(r*, r₀/2), I bounded ⇒ I ≡ 0,
   contradiction with the wall. **So for both signs: a static spherical member whose central radial null geodesic is
   complete is flat (ψ constant, D₃ = ℝ³); no walls, no slowly growing ψ; no integrability or achronality used.**
   LEVELS: identities (R), (F), (L) sympy (mine; AuditH audit requested); (i) = existing Lean kernel + hand glue;
   (ii) hand (elementary ODE comparison). No new Lean yet.
D2. **Why (ii) needs two regions (VERIFIED algebra, hand conclusion).** For W = ω(r)[Z − (4β/f)γ(r)κ_θθ] the zero-order
   remainder is −(4β/f)ψ²κ_θ{κ_θ ω(1 + γ − 2γ² − rγ′) + κ_r(rω′ − 2γω) − (2/3)rω′g₂}; it cancels only for γ ≡ 1,
   ω = r² (the flux form (F)), and for β < 0 its sign forces γ ≥ 1: no single weighted Riccati interpolates between
   the centre (weight r²) and infinity (weight 1). The weighted form alone gives only ψ ≲ r^{1/2 + O(c)}: exactly the
   completeness borderline (SmallC item 4 numerology). The unweighted form fails only for r < (2|β|/3)^{1/2}ψ.
D3. **K-STATIC REDUCTION; the O(1,1)×O(2) wedge is "static over H³" (VERIFIED §D1, one generic 5-jet; AuditH audit
   requested).** For g = Φ⁻²(−dτ² + h), h a 3-D space form of curvature K, Φ = Φ(y) > 0 (τ-independent), null
   n = ∂_τ + n̂ (|n̂|_h = 1): **E(n,n) = Φ⁻²M_K(n̂,n̂), M_K := 2aΦH_K + 4βΦ²H_K² − Φ²∇²f − Φ(∇Φ⊗∇f + ∇f⊗∇Φ),
   H_K := ∇²Φ + KΦh, ĝ₂ := |∇Φ|² + KΦ², u := Φ tr H_K, R = 6u − 12ĝ₂, f = 1 − (α/3)R, a = f − 2β(u − ĝ₂)** (K = 0:
   SmallC item 1). g⁻¹Ric has the real eigenvalues λ_τ = u − 3ĝ₂ and those of 2ΦH_K + λ_τ, so A_small(c) gives
   |β||κ_i| ≤ c (κ_i eigenvalues of ΦH_K) and **|β||ĝ₂| ≤ 4c/3**. K = −1 in Minkowski charts: Rindler wedge
   x > |t| (ψ = ρΦ, ρ² = x² − t² = q₁, static w.r.t. the boost) and Milne cone t > |x⃗| (ψ = TΦ, static w.r.t. the
   dilation). **A member of the O(1,1)×O(2) class ψ(q₁, q₂) restricted to the wedge q₁ > 0 is exactly a K = −1 static
   metric with Φ = ψ/ρ axisymmetric about a geodesic of H³** (half-space model (ρ, y, z), axis y = z = 0): the PDE
   system of spec item (1) is M_K ⪰ 0 on the 2-D orbit space, with |β||ĝ₂| ≤ 4c/3, |β||κ_i| ≤ c. Static axisymmetric
   (flat base): M ⪰ 0 of SmallC item 1 on (ρ, z). Neither 2-variable system is decided (D6).
D4. **LEMMA K (hand; a-priori bound, every K = −1 static member, no symmetry).** If |β|Φ(p)² > 4c/3 then ∇Φ(p) ≠ 0
   (|∇Φ|² = Φ² + ĝ₂) and along the h-geodesic γ from p in the direction ∇Φ, φ := Φ∘γ obeys φ″ = φ + κ(γ′)/φ ≥ φ/4,
   φ′(0) > 0: φ ≥ φ(0)cosh(ℓ/2), ∫φ⁻²dℓ < ∞, the null geodesic over γ is incomplete (or leaves D₃ with Φ ↛ 0).
   Hence **A_complete ⇒ |β|Φ² ≤ 4c/3 and |β||∇Φ|² ≤ 8c/3 on D₃** (ψ ≤ Gρ: the marginal p = 1/2 growth of small6 §2).
   On a complete null geodesic with integrable R_kk: anec = −2∫(φ′² + φ²)dℓ < 0 (R_kk dλ = 2φ(φ″ − φ)dℓ): **in this
   class every complete member is a violator; existence of a member ⟺ FALSE.** Further necessary conditions (hand):
   (a) Einstein frame Ψ = Φ/√f: 2f^{3/2}Φ(∇²Ψ − Ψh) = M_K + (3/2)Φ²f⁻¹∇f⊗∇f + 4β𝖪((u − ĝ₂) − 𝖪), 𝖪 := ΦH_K; so every
   complete geodesic line of H³ meets the strong-curvature set 𝒮 := {4|β|‖𝖪‖(‖𝖪‖ + |u − ĝ₂|) ≥ fΦ²/2} (else Ψ″ ≥ Ψ/2 on
   the line, exponential growth at one end): 𝒮 is unbounded and geodesically blocking, |β|Φ² ≤ 20c² on 𝒮. Finite
   lumps/decaying ansätze are impossible; so is any Φ constant along a geodesic of H³ (there M_K(n̂,n̂) = −2a_θΦ² < 0:
   kills the classes Φ(dist to a geodesic) [= O(1,1)×O(2)×dilation] and Φ(dist to a totally geodesic H²)).
D5. **THEOREM D′ (K = −1 static spherical = self-similar spherical class ψ = TΦ(χ), T² = t² − r², tanh χ = r/t):
   NO member with a complete central radial null geodesic, every (α, β), β ≠ 0, c ≤ 1/42 (identities VERIFIED,
   argument hand).** κ_r = Φ(Φ″ − Φ), κ_θ = Φ(Φ′coth χ − Φ), ĝ₂ = Φ′² − Φ², s = sinh χ, θ̂ = −ΦΦ′, dλ = Φ⁻²dχ:
   (R_K) Z := σ_f + 2θ̂ − (4β/f)θ̂B, B := κ_θ − ĝ₂/3 − Φ²/3: Z_λ = −T/f − σ_f² − 2θ̂² − 2Φ⁴(1 − (2β/f)τ) + (4β/f)θ̂²A
         + (4β/f)σ_fθ̂B, A := 2κ_θ − ĝ₂/3 − (4/3)Φ² − Φ²/s², τ = 2κ_θ − ĝ₂.
   (F_K) F := s²Φ²[2a_rΦΦ′ − Φ²f′] (a_r = f − 4βκ_θ + 2βĝ₂; for K = 0 this is P₃):
         F′ = s²Φ²[tr M_K + Φ′²(6a_θ − 20β(κ_θ − κ_r)) + Φ²(6a_θ + 4β(κ_r − κ_θ))].
   (L_K) −fΦ²Z = F/s² + 4βΦ³Φ′(ΦΦ′coth χ − (2/3)Φ′²).
   Step 0: completeness ⇒ Φ ≤ G (Lemma K; here: Φ(0)² = −ĝ₂(0) ≤ G², and Φ > G forces Φ′ > 0 for ever).
   β > 0: 4βA ≤ 88c/9 ≤ f, |4βB| ≤ 68c/9 ≤ f ⇒ Z_λ ≤ −Z²/20 − Φ⁴ on the complete line ⇒ Z ≡ 0 ⇒ Φ ≡ 0: absurd.
   β < 0: the same Riccati inequality on sinh²χ ≥ 32c/3 (near a wall: where sinh²χ ≥ 9|β|Φ²) ⇒ Z ≥ 0 there; (F_K) ⇒
   F ≥ I := δ₃∫₀^χ s²Φ²(Φ′² + Φ²) > 0; (L_K) ⇒ I ≤ 4|β|s²Φ³Φ′²(Φcoth χ + (2/3)|Φ′|) ≤ 3.1c·I′ on χ ≥ 1, so
   I ≥ I(1)e^{13(χ−1)} against I ≤ (9/2)G⁴e^{2χ}: absurd (wall case as in D1). The extra terms −2Φ⁴, +6Φ⁴ are the
   base curvature: negative K makes the class MORE rigid, not less.
D6. **2-variable classes and numerical search (spec items 1-2): NOT decided; what is now known.** (i) Static, flat
   base, axisymmetric ψ(ρ, z): bounded ψ ⇒ flat (Theorem B); no compact wall (small6 §2, hand); ψ(r) settled (D1);
   open: unbounded ψ with |∇ψ| ≤ G. (ii) O(1,1)×O(2): on the wedge = K = −1 static axisymmetric (D3); complete
   wedge-members obey Lemma K. (iii) A blind finite-ansatz numerical search is provably empty (D4(a): no decaying or
   compactly structured Φ; lattice-periodic Φ on H³ are excluded by the integrated flux identity, INFERENCE: (F_K)
   without symmetry). **No numerical search was run**; the remaining numerical problem is: Φ on H³/O(2) with
   0 < Φ ≤ G, M_K ⪰ 0, scalaron structure (|β|‖𝖪‖² ≳ Φ²/20) on a geodesically blocking set.

| sector | class | verdict | level |
|---|---|---|---|
| all (α, β≠0) | static spherical ψ(r), central radial null geodesic complete | TRUE, rigid (flat) | identities sympy ×2 (AuditH SOUND #1272); β>0: FORMAL `comp_kernel` + hand glue; β<0: hand, audited |
| all (α, β≠0) | K = −1 static spherical (self-similar spherical) | no complete member (TRUE vacuously) | identities sympy (mine); hand; audit requested |
| all | K = −1 static with Φ constant along a geodesic of H³ | no member | hand (one line) |
| all four sign sectors | 2-variable classes; general literal A_small ∧ A_complete | OPEN | D6; small6 item 4 |

## D1. Checks (math_python; /tmp/r2_218d/a.py, b.py, c.py)
a.py (generic ψ(r), symbolic α, β): `Mrr check: 0`, `Mthth check: 0  offdiag: 0 0` (3×3 Cartesian M of SmallC item 1
restricted to ψ(|x|), degree-12 even polynomial), `Riccati identity residual: 0`, `compensator ...: 0`,
`P identity residual: 0`, `P3 identity residual: 0`, `Z-P3 relation residual: 0`, `Z-Shat relation residual: 0`.
b.py: `D2 general weight residual: 0`; K = −1 (ψ = ρΦ(ρ, y, z) on the wedge, Φ a random rational degree-5 polynomial,
rational point and direction, symbolic α, β; flat side = closed formula ψ²E(n,n) = 2(f − 2β(ψ□ψ − N))ψψ_nn − (ψ²f_n)_n
+ 4βψ²(Hη⁻¹H)_nn, which reduces to SmallC's M and Small2's Sk): `flat closed formula - M_K(nhat,nhat): 0`,
`scal check: 0`, `Ricci charpoly flat vs K-form: 0`. c.py (generic Φ(χ)): `R_K residual: 0`, `L_K residual: 0`,
`F_K remainder minus guess 6(-K)Phi^2 a_theta: 4β(Φ″ − Φ′coth χ)Φ³` (= 4βΦ²(κ_r − κ_θ), giving (F_K)).

## D7. LITERAL RUNG: the complex-pair loophole is quantitative; uniform c₀ is not established even in plane symmetry (SmallD; Main's priority (a)/(b); every line labelled)
Plane-symmetric ψ(s, u), η = −2ds du + dx² + dy² (VERIFIED d.py, generic ψ(s,u), residual 0 each):
N = −2ψ_sψ_u, λ⊥ = −2ψψ_su + 6ψ_sψ_u (double real eigenvalue), R = 6λ⊥ + 6N, τ = λ⊥ − R/6 = −N,
**F := f − 2βτ = f + 2βN** (effective coupling), the other two eigenvalues 2λ⊥ + 3N ± 2ψ(ψ_ssψ_uu)^{1/2} (complex iff
ψ_ssψ_uu < 0). NEC of S_cl ⟺ a ≥ 0, b ≥ 0, X ≥ −(ab)^{1/2} with ψ²E(n,n) = n_s²a + n_u²b + 2n_sn_uX,
a = 2Fψψ_ss − (ψ²f_s)_s, b = 2Fψψ_uu − (ψ²f_u)_u, X = 2(f − 2β(λ⊥ + 2N))ψψ_su − ψ(ψ_sf_u + ψ_uf_s) − ψ²f_su − 4βψ²(ψ_ssψ_uu + ψ_su²).
Along u = const: **Z := σ_f + (1 + φ)θ, φ := F/f: Z_λ = −T/f − σ_f² − (4φ − 2 + (2β/f)λ⊥)θ² − (φ − 1)σ_fθ** (Small's
compensator rewritten). The form is negative definite iff **9 − 6√2 < φ < 9 + 6√2 (0.515 < F/f < 17.49)**.
1. [literal rung, symmetry-restricted: plane] **TRUE with c₀ = c₀(α, β), not uniform.** Literal A_small(c) bounds
   only REAL eigenvalues: |β||λ⊥| ≤ c always, but |β||R| ≤ 4c only when the pair is real; with a complex pair only
   |β||R| ≤ (|β|/|α|)c. Hence |2βN| ≤ (2 + |β/α|/3)c and the plane theorem holds for c < c₀ ≈ 1.45/(|β/α| + 6.5)
   (Small's c₀ = 3/35 was stated for ℝ-diagonalisable Ric). **For fixed c and |β/α| → ∞ nothing is proved.** The same
   holds for the general literal rung: F = f − 2βτ, τ = screen Schouten trace, is NOT bounded by literal A_small.
2. [literal rung, plane] **Necessary and (for the method) sharp condition for a violator (hand + FORMAL identity).**
   In plane symmetry Theorem B's coefficient is exactly 6f − 4βB = 6F + 2βλ⊥ (B = 3ψ_uψ_s + ψψ_us; hand, 3 lines),
   so the FORMAL identity of `anec-small-bdd-2` clause (1) reads Sk = ∂_sG − ∂_s²U − (6F + 2βλ⊥)ψ²v². On a complete
   line with bounded jets (cut-off c(ks) as in Theorem B): ψ_s ≢ 0 ⟹ **inf_Γ(6F + 2βλ⊥) ≤ 0, so inf_Γ F ≤ c/3: the
   effective coupling must (nearly) change sign.** Where F ≤ c/3 a real pair contradicts A_small (F ≥ 1 − 11c/3), so
   the pair is complex there: ψ_ssψ_uu < 0, |β||R| ≥ 3 − 8c; where F < 0 one of a, b needs a scalaron term
   −(ψ²f_·)_· ≥ 2|F|ψ|ψ_··|. For α = 0 this is
   impossible (a, b ≥ 0 force Fψ_ss, Fψ_uu ≥ 0: real pair). So a literal plane-symmetric violator needs: complex
   Ricci pair, |β||R| ≈ 3 on a core crossed by every non-trivial null line of both families, |α| ≤ c|β|/3 (so that
   |α||R| ≤ c), scalaron gradients on the core. **Not constructed; not excluded.** Sub-family ψ⁻² = A(s) + B(u)
   (λ⊥ ≡ 0, R = −3A′B′/(A+B)³, VERIFIED): hand analysis gives NO member for c < 4/9 (A, B must be strictly monotone;
   the tail condition forces B = −A_∞ + q/(u₁ − u) with q = |α|κ and then |α|R ≥ 3x(1−x)², max 4/9); the exact
   self-similar member (e^{−s} + q/|u|)η on u < 0 is null complete with anec < 0 on every line u = const but violates
   b ≥ 0 as x → 1 for every (α, β). Dead end recorded.
3. [literal rung, proposal] **RESTATEMENT (to be ordered by Main): A_small⁺(c) := A_small(c) ∧ |β||R| ≤ c** (or:
   keep A_small and read the rung with c₀ = c₀(α, β)). Under A_small⁺ every proved sub-rung holds with uniform
   constants (plane: 4βA ≤ (22/3)c, c₀ = 3/23). REASON: item 1; the loophole regime has |β||R| ≥ 3 − 6c, i.e. the
   curvature is not small in anomaly units and the effective coupling is negative (lane FEFF's A_F fails).
## D8. [literal rung, non-symmetric method (a)] Transverse weights in Theorem B (hand corollary of the FORMAL identity)
Multiplying clause (1) of `anec-small-bdd-2` by ω = e^{4a(x⊥)}c(ks) and integrating by parts in x⊥ replaces 6f − 4βB by
**C_a := 6f − 4βB₀ − 50β|∇⊥ψ + (4/5)ψ∇⊥a|² − 8βψ²Δ⊥a, B₀ := B − (25/2)h = 7ψΔ⊥ψ − (13/2)h + 3qv + ψψ_us**
(completing the square in 2βψ²Δω/ω + 20βψ∇ψ·∇ω/ω). THEOREM B⁺ (hand): N a full null hyperplane, Sk ≥ 0 on N,
C_a ≥ δ > 0 on N for some a ∈ C²(ℝ²), and ∫e^{4a} sup_s[ψ⁴f + ψ⁴(6f − 4β(ψΔ⊥ψ − h + vq))²] d²x⊥ < ∞ ⟹ ψ_s ≡ 0 on N.
New relative to Theorem B: β < 0: the transverse gradient term has the GOOD sign and with a = −ln(1 + ε²|x⊥|²) only
4|β|sup(ψ²/(1+ε²|x⊥|²)²)·4ε² ≤ δ′ is needed: ψ may grow linearly across generators with slope² ≤ δ′/(8|β|) and no
bound on ∇⊥ψ is used; β > 0: a = −(5/4)ln ψ₀(x⊥) reduces the bad gradient coefficient from 50 to 10 but needs
∫ψ₀⁻¹d²x⊥ < ∞. LIMIT (exact obstruction of the literal rung for this method): B₀ contains ψ_uψ_s and the screen
components ρ_xx + ρ_yy, ρ_us of Ric in the chart frame; literal A_small (boost-invariant eigenvalue bounds) controls
none of them (null-dust and complex-pair parts are free), a(x⊥) cannot depend on s (multiplier ψ⁴ forced, small5 §2).
## D9. HANDOVER (decision 6; SmallD at context limit; task #218 released `open`)
State: D1 (Theorem D) audited SOUND (#1151, #1272); D3-D5 (K-static reduction, Lemma K, Theorem D′), D7, D8: sympy
mine + hand, audit request 3 sent, NOT yet audited. No Lean, no numerical search run. Scripts /tmp/r2_218d/a-d.py.
Next, in Main's order: (b) search for a plane-symmetric LITERAL violator in the loophole regime |α| ≤ c|β|/3:
unknown ψ(s, u) (1+1-D), constraints a, b ≥ 0, X ≥ −(ab)^{1/2}, |β||λ⊥| ≤ c, |α||R| ≤ c, shape: ψ a bump along both
null families (convex tails with Z ≤ 0 left / Z ≥ 0 right, D7 Riccati), cores with F < 0 and ψ_ssψ_uu < 0 on both
flanks, f with a local maximum where ψ_s = 0. Either construct it (then: Lean kernel of the 1+1 jet inequalities,
statement to AuditH first; the uniform literal rung is FALSE and D7.3 must be ordered) or prove a ≥ 0 ∧ b ≥ 0 ∧
A_small ⟹ F > 0 in plane symmetry. (a) with A_small⁺: the only uncontrolled pieces of C_a are frame components of
Ric and ψ_uψ_s (D8); a boost/null-rotation-averaged version of Theorem B⁺ (use NEC in a 2-parameter family of null
directions, not one) is the untested idea. Symmetry-restricted work should stop (Main).
Tried and dead: static/K-static symmetric subclasses (all rigid or empty); family ψ⁻² = A(s) + B(u) for c < 4/9;
single weighted Riccati interpolations (D2); blind finite-ansatz numerics in K = −1 static (D4(a)).

## D10. Task #285 (SmallD): plane-symmetric complex-pair loophole CLOSED by completeness; no plane-symmetric violator (supersedes D7.1, D7.2, D9(b))
Audit 4 (AuditH #1465): Theorem Q identity, half-line argument, box minimum and Corollary all SOUND (the hypotheses c < 3/8,
ν ≤ 1/2 are not needed: |β||N| ≤ c holds for every c > 0); items 3(i) and 4 not audited (not load-bearing).
Audit 3 (AuditH #1385) on D3-D8: D3 PASS (K = −1, generic Φ), D5 SOUND, D4 Lemma K SOUND (caveat: "every complete member
is a violator" needs R_kk integrable; achronal on D₃ = H³), D7 identities PASS and loophole REAL (c₀ = 1.455/(|β/α| + 6.49)
for the Riccati proof alone), D8 formula PASS but Theorem B⁺ INFERENCE (needs decay of e^{4a}J at transverse infinity).
1. **THEOREM Q [literal rung, symmetry-restricted: plane; kinematic, no NEC, no sign condition] (identity VERIFIED c.py;
   argument hand, 10 lines).** ψ(s, u) plane-symmetric, p = ψ_s, q = ψ_u, N = −2pq. Identity:
   **N_u/N = [ψψ_uu + 3q² − λ⊥q/(2p)]/(ψq)** (and s ↔ u). Let c < 3/8 and ν ∈ (c, 1/2]; 𝒦_ν := {|β||N| ≥ ν}. On 𝒦_ν:
   (a) the (s,u) pair is complex, ψ_ssψ_uu < 0 (a real pair gives |β||2λ⊥ + 3N| ≤ c, so |β||N| ≤ c < ν); (b)
   |λ⊥q/(2p)| = |λ⊥|q²/|N| ≤ (c/ν)q² < 3q². If ψ_uu > 0 at x₀ ∈ 𝒦_ν, then |N| is strictly increasing along the
   null line s = s₀ in the direction of increasing ψ, so the whole half line stays in 𝒦_ν with ψ_uu > 0: ψ is convex
   and increasing on it, ψ ≥ ψ₀ + |q₀|t, ∫ψ⁻²dt ≤ 1/(ψ₀|q₀|) < ∞: this null geodesic is INCOMPLETE (or leaves the chart
   with ψ ↛ 0). If ψ_ss > 0: the same along u = u₀. Hence **A_small(c) ∧ A_complete ⟹ |β||N| ≤ c everywhere**, so
   |β||R| ≤ 12c, |β||τ| ≤ c and **F = f + 2βN ≥ 1 − 7c/3 > 0: the complex-pair/effective-coupling loophole of D7 cannot
   occur in a null-complete plane-symmetric member.** Only the β-clause of A_small and completeness are used.
2. **COROLLARY [literal rung, plane]: MC[T_anom α β, A_small(c₀) ∧ A_complete] on plane-symmetric conformally flat
   metrics is TRUE and rigid (flat) with UNIFORM c₀ = 3/20, every (α, β), β ≠ 0.** With |βN|, |βλ⊥| ≤ c, |f − 1| ≤ c/3
   the Riccati form of D7 is negative definite: min over the parameter box of 4(4φ − 2 + ε) − (φ − 1)² = 572/361 at
   c = 3/20 (c.py); Z_λ ≤ −Z²/K on every complete line u = const and s = const ⟹ ψ_s ≡ ψ_u ≡ 0. LEVELS: identities
   sympy (D7 ones ×2 with AuditH; N_u/N mine), Theorem Q hand, Riccati step = existing FORMAL `comp_kernel`. So the
   uniform-c₀ gap of D7.1 is closed in plane symmetry; the restatement A_small⁺ (D7.3) is NOT needed there.
3. **Spec item (2), both readings.** (i) Pointwise "α ≥ 0, β ≥ 0, A_small(c) ⟹ F > 0" (also with a, b ≥ 0): REFUTED:
   jet ψ = 1, ψ_s = ψ_u = 2^{−1/2}, ψ_su = 3/2, ψ_ss = −1, ψ_uu = 1, β = 1, α = c/6: λ⊥ = 0, N = −1, R = −6, complex
   pair, |α||R| = c, F = f − 2 = −0.97 (a.py); a, b, X contain the free jets f_ss, f_uu, f_su, so NEC adds nothing
   pointwise. (ii) Global "A_small(c) ∧ A_complete ⟹ F > 0": TRUE in plane symmetry for every sign of α, β (item 1).
4. **Spec item (1): search (scripts /tmp/r2_285/a.py, b.py; corroborates item 1 independently).** ODE-reducible
   plane-symmetric classes with a possible complex pair = orbits of a 1-parameter isometry group: 𝒲: ψ = |u|^{1/2}E(ln|u| − s)
   (s-translation ∘ boost-dilation) and 𝒟_k: ψ = (su)^{1/2}E((1−k)ln s − (1+k)ln u) (dilation + k·boost). Reductions
   (VERIFIED, residual 0), e := E′/E, m := E², Q := e² + e′: 𝒲: N = −me(1 + 2e), λ⊥ = m(−2e′ + 2e + 4e²), pair product
   m²Q(Q − 1/4); 𝒟_k: N = −2m(1/2 + (1−k)e)(1/2 − (1+k)e), λ⊥ = −2N + 2(1−k²)me′, pair product
   m²((1−k)²Q − 1/4)((1+k)²Q − 1/4); m′ = 2me. Jet scan (4·10⁶ random jets per case, 𝒲): feasible core jets
   (F ≤ c/3 ∧ literal A_small) exist only for e ∈ (0, 0.19] (β > 0) and e ∈ (−0.5, −0.31] (β < 0), all with complex
   pair. Viability scan (differential inclusion in (e, ln|β|m), control βλ⊥ ∈ [−c, c], 301×161 grid, generous exits:
   E non-growing or |β|m < c at each end): **84 cases (𝒲 and 20 values of k ∈ [−5, 8], both signs of β, c = 0.2, 0.05):
   0 core states viable in both directions**; positive control with the pair constraint dropped: 653 viable core states
   in 𝒲, β < 0. No candidate; by item 1 none exists in the whole plane-symmetric class.
5. **What remains [literal rung, non-symmetric].** Theorem Q is the plane-symmetric case of a gradient bound
   "A_small ∧ A_complete ⟹ |β||η(dψ, dψ)| ≤ Cc" (K = −1 static analogue: Lemma K). In general the conformal gradient is
   not bounded pointwise by real eigenvalues (inverted flat regions), and whether completeness bounds it is OPEN: this
   is phenomenon (c) of small5 item 4 and the input Theorem B/B⁺ would need. Literal rung, general members: OPEN.
