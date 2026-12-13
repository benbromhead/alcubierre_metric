# boost.md — violator search among boost-hidden members (task #435, Boost; auditor AuditJ)

Tags as decisions.md item 2. Notation: g = ψ⁻²η (or any metric where stated), P = g⁻¹Ric, R = scal, e = −(a/3)R, a = α, b = β,
A := Ric − (R/3)g (so A^a_b = P − R/3 = P′ of small16), S_cl := Ein + (a/6)⁽¹⁾H + b⁽³⁾H with the Challenge definitions
(H1 with −2R R_ab, H3 with −(2/3)R R_ab), G(z) := (1+e)z + bz². "Hidden" = Ricci content not seen by real eigenvalues: type II
dust coefficient, type III f, type IV imaginary part, boosted type I components.

## 0. Verdict
| statement | level |
|---|---|
| **No violator found** in any sector among boost-hidden candidates (complex pairs, type III, null dust, boosted type I, boosted massive/tachyonic scalaron packets, exact-locking solutions). R1 stays OPEN; the search reduced to scalaron-gradient-driven members. | — |
| **Theorem F (frozen scalaron, pointwise, every metric, every (a,b), a ≠ 0)**: at a point where ∇∇R ∝ g (in particular ∇∇R = 0), NEC of S_cl in every null direction + literal A_small(c) with c < c_F := 3/(7 + 3\|b\|/\|a\|) ⇒ R_kk ≥ 0 for EVERY null k there. Hidden curvature never pumps, for either sign of b, unless the scalaron Hessian is non-zero | **L-k + H**: kernel FORMAL `anec-boost-frozen` (plain 242 ACCEPTED); identity hand + VERIFIED (own jet code), AuditJ PASS #2372; classification THEOREM arXiv:1702.05915 §2.1 |
| Corollary F1: **MC[T_anom a b, A_small(c) ∧ A_frozen] TRUE**, A_frozen(g) := ∀x, hess g (scal g) x = 0 (contains every constant-R member, e.g. g = Ω²η with □Ω = 0: an infinite-dimensional, non-symmetric class). No completeness, no achronality used; c < c_F | hand on Theorem F |
| Corollary F2 (necessary condition for EVERY violator of R1, all sectors): R_kk < 0 on a set of positive measure of Γ and ∇∇R ≠ 0 at a.e. such point; a type IV point with imaginary part f needs (\|a\|/3)\|∇∇R(k₊,k₊)\| ≥ 2\|f\|(1+e−2bρ) (k₊ in-plane null vector of the canonical frame): complex pairs are only NEC-compatible where the scalaron Hessian is as large | hand on Theorem F |
| correction to small16 §4(iv) / SmallN item (5) ("type IV imaginary parts pump at O(1) for b > 0"): true only for out-of-plane null directions; the two in-plane directions give S_cl(k±,k±) = ∓2f(1+e−2bρ) − ∇∇e(k±,k±), so the O(1) pump must be paid by an O(f) scalaron Hessian | sympy (§2) |
| **Theorem L2 (exact-locking class, all four sectors)**: no exactly locked member (small16 §7.3: e = F(ψ), μ_κ ≤ −1, (V2±)) bifurcates from Minkowski along any non-zero bounded linear seed that is almost periodic or of finite energy; arbitrary boosts / superpositions / hidden components included | hand proof (§3) + VERIFIED numerics (12 random boosted seeds) |
| Lemma V (algebraic form of (V2±)): (V2−) [b<0, Mk causal ∀ null k, M = P − κR] ⇔ M type I with \|p_i\| ≤ \|ρ\| or type II with p_i² ≤ μ², μf ≥ 0 (types III, IV excluded); (V2+) [b>0, Mk non-timelike] ⇔ type I with \|p_i\| ≥ \|ρ\|, type II with p_i² ≥ μ², μf ≤ 0, or type III/IV with real part ρ = 0 (f free) | sympy (§2) |

## 1. Theorem F
**(I) Identity** (every metric, every g-null k; g_kk = 0 kills the trace terms of H1, H3):
S_cl(k,k) = (1 − aR/3)R_kk + (a/3)∇∇R(k,k) + b[(Ric g⁻¹Ric)_kk − (2/3)R R_kk] = **(1+e)A(k,k) + b(A g⁻¹A)(k,k) − ∇∇e(k,k)**
(A(k,k) = R_kk; (Ag⁻¹A)_kk = (Ric g⁻¹Ric)_kk − (2R/3)R_kk). This is audit-D 3.1's identity rewritten; Theorem N of small16 is its ψ-form.
VERIFIED /tmp/r2_435_b.py (own code, math_python): Christoffel/Riemann/Ric/scal/hess/box/H1/H3 exactly as the Challenge, on truncated
Taylor jets of g = ψ⁻²η, ψ = 1 + random rational quartic, a = −3/7, b = 5/11, at the origin, 5 rational null vectors: residuals
[0,0,0,0,0] for two random ψ (R(0) = −76/9, −244/27; ∇∇R(0) ≠ 0). Mutation (1+e → 1−e): residuals −32/63, 928/189, … (detected).
**(II) Algebra.** At a point with ∇∇e(k,k) = 0 for all null k: NEC(S_cl) ⇔ NEC of B := (1+e)A + bAg⁻¹A = G(A) (functional calculus on
the mixed tensor). A is a real symmetric form: Hawking–Ellis type I–IV (THEOREM arXiv:1702.05915 §2.1, eqs. 2.9–2.18, fetched this
session; it also states NEC fails for genuine types III, IV). In A's canonical frame (VERIFIED sympy /tmp/r2_435_a.py, residual 0):
- I (ρ,p_i) → I (ρ′ = −G(−ρ), p_i′ = G(p_i)); null-cone form of B: Σ (p_i + ρ)(1+e + b(p_i − ρ)) k_i².
- II (μ,f,p_i) → II (μ′ = −G(−μ), f′ = f(1+e−2bμ), p_i′ = G(p_i)); form f′(k0−k1)² + Σ(p_i+μ)(1+e+b(p_i−μ))k_i².
- III (ρ,f,p) → III (ρ′ = −G(−ρ), f′ = f(1+e−2bρ), p′ = G(p)) + b f² l⊗l, l = (1,1,0,0); at k(s) = ((1+s²)/2, (s²−1)/2, s, 0): B = −2f′s + bf².
- IV (ρ,f,p_i) → IV (ρ′ = −Re G(−ρ+if), f′ = f(1+e−2bρ), p_i′ = G(p_i)); at k± = (1,±1,0,0): B = ∓2f′.
Spectral condition SC: 1+e+b(λ+λ′) > 0 for real eigenvalues λ, λ′ of A and 1+e+2bx ≠ 0 for every real part x. Under SC: III, IV give
f′ ≠ 0 ⇒ B violates NEC (s = (\|b\|f²+1)/f′; resp. the sign of f′); I, II: NEC(B) ⇔ (p_i+ρ ≥ 0) resp. (f ≥ 0, p_i+μ ≥ 0) ⇔ NEC(A)
(type II: k = (1,−1,0,0) isolates f′, k = ((w+1/w)/2, (1/w−w)/2, 1, 0), w → 0, isolates p_2+μ). NEC(A) is R_kk ≥ 0.
**SC from literal A_small(c), a ≠ 0**: real eigenvalues of A: \|λ\| ≤ c/\|b\| + \|R\|/3; real part of a complex pair of A (trace A = −R/3):
\|x\| ≤ c/\|b\| + \|R\|/2; \|R\| ≤ c/\|a\|, 1+e ≥ 1 − c/3. So SC holds if 2c + c\|b\|/\|a\| < 1 − c/3 ⇔ **c < c_F = 3/(7 + 3\|b\|/\|a\|)**.
Sharpness of SC (mutation): type I, ρ = 0, p₁ = −3/4, b = 2, e = 0 (2\|b\|Λ = 3): A violates NEC (min −0.75), B = G(A) satisfies it.
**Random test** (/tmp/r2_435_c.py; NEC decided by the Finsler margin max_λ λ_min(Q + λη), cross-checked against direct null sampling on
400 cases, 400/400 signs agree): 4000 random symmetric forms (634 type I, 3366 type IV) with SC imposed: 0 cases with NEC(B) ∧ ¬NEC(A);
every type IV B violates NEC. Mutation (2\|b\|Λ ∈ [1.2, 5]): 35 cases NEC(B) ∧ ¬NEC(A) (the test can see failures).
**Corollary F1** (hand): along Γ, S = Ein (FieldEq), so anec = ∫R_kk dλ ≥ 0 pointwise. Weaker hypothesis suffices: ∇∇R ∝ g at a.e.
point of Γ. b = 0: trivial; a = 0 is excluded only because A_small then does not bound R (the proof works with \|b\|\|R\| small added).
**Meaning for the search:** every boost-hidden structure the spec lists — complex pairs of any imaginary part, type III f, null dust of
any size or sign, type I seen from an arbitrarily boosted line — is pumping-inert at frozen scalaron: NEC(S_cl) forces plain NEC of Ric.
A violator must carry ∇∇R ≠ 0 exactly where R_kk < 0, at the size of the hidden content (F2). This is the covariant pointwise form of
SmallH1's cross condition M_ux² ≤ M_uu M_xx (small12 §11.3) and of the locking J_x ≈ 0 seen in RefD's W_D (first order: e = −2w₁).

## 2. Lemma V and the in-plane directions (VERIFIED /tmp/r2_435_e.py, sympy; null k = ((w+(s²+t²)/w)/2, ((s²+t²)/w−w)/2, s, t))
Q := η(Mk,Mk) on the canonical forms: II: −2fμw² + (p₂²−μ²)s² + (p₃²−μ²)t²; III: f²w² + 4fρsw + (p²−ρ²)t²;
IV: (f²+p₁²−ρ²)s² + (f²+p₂²−ρ²)t² + fρ(s²+t²)²/w² − fρw²; I: Σ(p_i²−ρ²)k_i². Lemma V follows by the sign choices of s, t, w → 0, ∞.
For b > 0 the exact-locking class therefore admits complex pairs and type III with real part of M equal to 0 (Re of P's pair = κR):
the only place where hidden content enters the locking construction; Theorem L2 shows it does not help perturbatively.

## 3. Theorem L2 (exact locking, bifurcation from Minkowski)
Setting (small16 §7.3): κ with μ_κ = 2 + 4b/a − 12κb/a ≤ −1, (V1) e = F(ψ) = 2(ψ^μ − 1)/μ exactly, (V2±) b\|(P − κR)k\|² ≥ 0. A family
ψ_ε = 1 − εw₁ + O(ε²) of such members (C³-uniform remainder) with w₁ ≠ 0. First order of (V1): □w₁ = λw₁, λ = −1/a.
M = P − κR = εM₁ + O(ε²), M₁ = −2∇∇w₁ + (6κ−1)λw₁·Id (P = 2ψH + (ψ□ψ − 3N)Id, R = 6ψ□ψ − 12N), so \|Mk\|² = 4ε²Φ_k + O(ε³),
**Φ_k = \|∇(w₁)_k\|² + γλ w₁(w₁)_kk, γ := 1 − 6κ.** (Φ reproduces small16's single-mode value 4ε²cos²(p·k)²p²(2−6κ).)
Mean (almost periodic w₁ with a.p. derivatives: means of derivatives vanish; finite energy: time average of ∫d³x, boundary terms
bounded by the energy): v = (w₁)_k solves the same KG, ⟨\|∇v\|²⟩ = −⟨v□v⟩ = −λ⟨v²⟩, ⟨w₁(w₁)_kk⟩ = −⟨v²⟩, hence
**⟨Φ_k⟩ = −λ(1+γ)⟨(w₁)_k²⟩**, and ⟨(w₁)_k²⟩ > 0 for some null k (a non-zero KG solution with λ ≠ 0 is not constant).
Sectors (locking ranges of small16 §7.3, r = \|b/a\|): a<0,b>0: κ ≤ 1/3 − 1/(4r) ⇒ γ > −1, λ > 0 ⇒ ⟨Φ⟩ < 0, (V2+) needs Φ ≥ 0;
a>0,b>0: κ ≥ 1/3 + 1/(4r) ⇒ γ < −1, λ < 0 ⇒ ⟨Φ⟩ < 0, needs ≥ 0; a<0,b<0: κ ≥ 1/3 + 1/(4r) ⇒ γ < −1, λ > 0 ⇒ ⟨Φ⟩ > 0, (V2−) needs ≤ 0;
a>0,b<0: κ ≤ 1/3 − 1/(4r) ⇒ γ > −1, λ < 0 ⇒ ⟨Φ⟩ > 0, needs ≤ 0. In every sector Φ_k has the forbidden sign on an open set, so
(V2±) fails for small ε. Boost content of w₁ enters only through ⟨(w₁)_k²⟩ > 0: boosting cannot help.
VERIFIED /tmp/r2_435_d.py: w₁ = Σ₅ A_j cos(p_j·x + φ_j), p_j timelike (a<0) or spacelike (a>0, stable band), rapidities ≤ 3, random k;
Monte Carlo mean over 2·10⁵ points of [−400,400]⁴ vs −λ(1+γ)⟨w_k²⟩: e.g. a<0, γ = 2: −967.6 vs −953.6; a>0, γ = −4: −60.64 vs −60.85
(84/96 within 5%; the 12 outliers are γ = −0.9, −1.5 where the prediction is small); forbidden sign attained in all 96 runs.
Not covered: locked members far from Minkowski (\|b\|·hidden ~ 1 while \|ψ−1\| ≤ c/6), unbounded seeds (RefD's e^{x/√\|a\|}: the
averaging fails exactly through transverse growth, consistent with W_D), and non-locked members.
INFERENCE (hand, degenerate sets not treated): κ = 1/4 (trace-free Ricci pure null dust, a>0, b ≤ −3a, NEC identically) has no non-flat
member on all of ℝ⁴: ψ_ab = ση_ab + φL_aL_b forces dσ ∝ L, L shear- and twist-free with screen expansion −σ_n/φ; plane case σ const ⇒
ψ = A + B·x + (σ/2)η(x,x) + h(L·x) ⇒ (bounded, positive) σ = 0, plane wave ⇒ R = 0 ⇒ ψ = 1 by (V1); cone case singular on ℝ⁴.

## 4. Lean kernel (proposed slug `anec-boost-frozen`; standalone, Mathlib only) — status in §6
Canonical-form algebra of §1(II): eta = diag(−1,1,1,1), form T k = (ηk)·T(ηk), IsNull k ↔ k0² = k1²+k2²+k3², Bmap e b T = (1+e)T + bTηT;
clause I: SC ∧ NEC(Bmap(typeI)) → NEC(typeI); clause II: same for typeII; clause III/IV: 1+e−2bρ ≠ 0 ∧ f ≠ 0 → ¬NEC(Bmap(type));
clause 5: the constant c_F (\|a\|\|R\| ≤ c, \|b\|\|x\|, \|b\|\|y\| ≤ c + \|b\|\|R\|/2, c(7+3\|b\|/\|a\|) < 3 ⇒ 0 < 1 − aR/3 + b(x+y)).
Certifies the algebra only; NOT: identity (I) (hand + sympy), the classification (literature), Lorentz covariance of G(A) (hand: ΛᵀηΛ = η).

## 5. Search ledger (candidate → what kills it)
| candidate (spec item) | result |
|---|---|
| complex Ricci pairs, any Im, frozen scalaron | excluded (Theorem F; in-plane directions) |
| type III / plane-fronted ψ(u,x⊥) with ∇⊥ψ_u ≠ 0 (the b>0 pump 4bψ\|∇⊥ψ_u\|²) | excluded at frozen scalaron (F); with ∇∇R ≠ 0 it is the cross-condition problem of SmallH1 (open) |
| null dust of any size, boosted type I | inert at frozen scalaron (F); b < 0 also Lemma P (FORMAL) |
| boosted massive (a<0) / tachyonic-band (a>0) scalaron packets, superpositions | exact-locking route excluded perturbatively (L2), all sectors |
| locking with trace-free null dust (κ = 1/4) | empty on ℝ⁴ (INFERENCE, §3) |
| general scalaron-active, non-locked, non-perturbative members | OPEN; F2 gives the necessary structure |

## 6. Audit record / handover
Scripts /tmp/r2_435_{a,b,b1,b2,b3,c,d,e}.py (kept for AuditJ). Audit request to AuditJ posted (Theorem F (I)+(II), constant c_F,
Lemma V, Theorem L2). **Lean (§4): `anec-boost-frozen`**, Challenge /tmp/r2_435_chal.lean sha256 5740d97786821f2c6be8eb0392ba0582ab47e58f9cd17c3fb2eb2d11f4cd364a,
AuditJ SOUND #2372 (statement; also Theorem F bridge, constant c_F and Corollary F1 PASS by hand; own sympy /tmp/r2_440_l.py, _m.py).
Locked; proof /tmp/r2_435_proof.lean (sha256 97edb2a2f52a41d82a757574e3e593da813dd52a645b2204e3663445c43ec5d5): Challenge lines 1-50
verbatim, helper lemmas formI/formBI/formII/formBII/formBIII/formBIV/typeII_coeff, docstring + statement verbatim; submit accepted
(propext, Classical.choice, Quot.sound); **proof_verify plain id 242 ACCEPTED, exit_code 0**. Paranoid + final-source check: requested.
Not audited yet: Theorem L2 (§3), Lemma V (§2), the κ = 1/4 INFERENCE.
Next steps if continued: (a) quantitative F2 for type III (the violating cone is O(θ) thin: series −f′θ³ + (bf²/4)θ⁴, AuditJ);
(b) non-perturbative locked members (b>0: type III/IV with Re M = 0 are allowed by Lemma V, the only hidden channel left in locking);
(c) scalaron-active non-locked members: F2 says the scalaron Hessian must track the hidden content where R_kk < 0.
Update (#525): **Theorem L2 and Lemma V: AuditJ PASS J31 (#2418)**, every step re-derived; the κ = 1/4 paragraph remains INFERENCE.

## 7. Task #525 (SMALL-SCAL): scalaron-driven, non-perturbative members
### 7.0 Verdict
| statement | level |
|---|---|
| **No violator found.** R1 stays OPEN in every sector | — |
| Lemma H (non-perturbative hidden regime): if A = A_v + A_h with real spectrum of A_v bounded by Λ and \|A_h\| ~ H₀ ≫ Λ, then at order H₀² NEC needs b(A_h g⁻¹A_h)(k,k) ≥ 0 for every null k. By Lemma V, for b < 0 A_h is pure null dust, so the pump stays O(c)\|S\| (Lemma P, FORMAL). For b > 0 A_h is type III/IV with zero real part and pumps at O(H₀²) | hand on Lemma V (AuditJ J31) |
| Lemma T3 (type III, canonical frame, k = k(s,w) of §2, t = 0): B(k,k) = −2f′sw + bf²w², f′ = f(1+e−2bρ). NEC(S_cl) therefore needs: **b > 0:** −∇∇e(k*,k*) ≥ s²(1+e−2bρ)²/b at w* = f′s/(bf²), which does not depend on \|f\| once normalised by s; **b < 0:** −∇∇e(m,m) ≥ 4\|b\|f², m = (1,−1,0,0) (from k(0,w) = (w/2)m) | hand on formBIII (Lean-checked polynomial, `anec-boost-frozen`) |
| Corollary I (Gen) extends to members periodic in all four chart directions (fluxes cancel on the period cell): a lattice with 80\|b\| sup\|N\| + 2c + (14/3)(\|b\|/\|a\|)c < 6 is flat. Exact band balance on lattices: ⟨G(ψ)N⟩ = −⟨F(ψ)R/(6ψ)⟩ for every G, with F = ψ⁻²∫^ψ s²G(s)ds. So N averages to O(c/\|a\|) on every level band of ψ, and a lattice needs \|b\|N ≥ 3/40 on part of each band and the opposite sign elsewhere | hand (from □ψ = (R/6 + 2N)/ψ and periodic integration by parts) |
| frame-drift identity: ∂_c(N/ψ) = 2ψ^a P^g_ac, P^g = Schouten of g = ψ⁻¹ψ_ab − (N/2ψ²)η_ab. N/ψ moves only through the Schouten tensor; when the visible spectrum is small, a fast change needs hidden components (e.g. positive null dust with (L·∇ψ) ≠ 0) | hand (3 lines) |
| (A)dS/Möbius bubbles ψ = a + B·x + Cη(x,x): R = 12(4aC − η(B,B)) is constant, P = (R/4)Id, flat iff η(B,B) = 4aC, and N = 4Cψ − R/12. So \|b\|N ≫ c is compatible with literal A_small on the patch. Yet ψ is LINEAR along every null line inside the patch, so null lines that stay in it are incomplete unless ψ_k = 0, and R_kk = 0 there (Einstein patch): no ANEC contribution. Bubbles are the large-N template of Theorem I but carry no defocusing | hand |
| periodic lattice search (all four sectors, (a,b) ∈ {(−1,2), (1,−3), (−1,−1), (1,1)}) | 36 optimised lattices: normalised min NEC ≤ −2.98 in every run (§7.2). Not one approached NEC; \|b\|N ≤ 0.04 in all admissible runs. Weak evidence only: the optimiser cannot reach the hidden regime of Lemma H |
### 7.1 Where the remaining candidates sit (all sectors)
- b < 0: hidden content is dust (Lemma H), so the only pump is the O(c) real-eigenvalue one (Corollary P). A violator must realise the line data of small16 §4(ii) in 4-D with scalaron gradients (∇∇R ≠ 0 where R_kk < 0, F2). This is small16 §7's open item.
- b > 0: hidden type III/IV with zero real part pumps at O(H₀²), with NEC at leading order automatic. The next order needs scalaron concavity in the in-plane direction (type IV, F2: −∇∇e(k₊,k₊) ≥ 2\|f′\|) or along k* (type III, Lemma T3). Bounded e makes every such region thin along those directions (SmallN's Lemma T4). Theorem I (Gen) does not exclude thin fronts: they have \|b\|N ~ \|b\|c²/w² ≫ 3/40, so K > 0 there. In class ψ(u,x) this regime is exactly SmallH1's cross condition (small12 §11.3), with type III f ∝ ψψ_ux. In 4-D it is the open item: a family of thin hidden fronts with locked scalaron (J_x ≈ 0), null complete, with every front's e-concavity paid by bounded e.
- Shock-like scalaron fronts = the b > 0 item above; periodic lattices: Corollary I-lattice and band balance; large-amplitude slowly varying profiles: Theorem B (chart Hessian small ⇒ flat) unless hidden; the large-N bubbles carry no defocusing.
### 7.2 Numerics (VERIFIED math_python; evaluator /tmp/r2_525_lat.py, drivers /tmp/r2_525_drv{1,2,3}.py)
ψ = exp(Σ_j A_j cos(p_j·x + δ_j)) on a 4-torus of side L, with p_j drawn from null lattice vectors ((5,3,4,0), (3,2,2,1), …) and generic ones. ψE_kk follows Theorem N with exact analytic jets to 4th order, over 32 unit-energy null directions. A_small is read off exactly as in Lean (real eigenvalues of g⁻¹Ric through np.linalg.eigvals, \|a\|\|R\|). The objective min(ψE_kk)/mean\|ψE_kk\| is maximised with a penalty for c > 0.2 (Nelder–Mead over L, A_j, δ_j) and re-validated on 3000 fresh points.
**Control:** the evaluator agrees with an independent route (audit-D 3.1, S_cl(n,n) = R_nn(1 − (a+2b)R/3) + (a/3)∇_n∇_nR + bR_ncR_n^c, analytic Ricci of e^{2w}η, finite-difference R_n, R_nn) to relative 1.5·10⁻⁶ in 4 directions. A single null mode gives \|R\| < 4·10⁻¹⁴ and c ~ 2·10⁻⁶ (hidden dust, eigenvalues 0) with E sign-indefinite, as Theorem F predicts.
**Results:** best normalised margins: −3.24 (1,−3), −2.98 (−1,−1), −3.34 (1,1), −3.45 (−1,2). Large-amplitude starts (\|A\| → 3.5) reach c ~ 10⁸ and margins ≪ −100. No candidate, so nothing to hand to AuditJ or to Lean.
### 7.3 Handover (#525)
Open, with the sharpest formulation reached: (b > 0) build a null-complete family of thin type III/IV fronts with zero real part, locked scalaron (Lemma T3 / F2 concavity paid on each front) and net ANEC < 0. Gen's Theorem I is compatible with it; SmallH1's cross-condition route (small12 §11.3) is the class-ψ(u,x) test bed. (b < 0) 4-D realisation of small16 §4(ii). Lattice search: extend to optimisers seeded in the hidden regime (Ricci of type III/IV with zero real part by construction), e.g. ψ built from a parametrised Schouten field integrated through the frame-drift identity.
Update: `anec-boost-frozen` **paranoid id 251 ACCEPTED, exit 0, 6 kernels** (AuditJ #2506), so it is TERMINAL.

## 8. Task #544 (SMALL-FRONT): locked plane-fronted fronts, and the b < 0 line data in 4-D
### 8.0 Verdict
| statement | level |
|---|---|
| **Theorem LF (locked plane-fronted members are flat).** Class (b): g = ψ⁻²η on ℝ⁴ with ψ = ψ(u, x⊥), x⊥ ∈ ℝ^d, d ∈ {1, 2} (null translation ∂_s). Exact locking e = F_μ(ψ) := 2(ψ^μ − 1)/μ (F_0 = 2 ln ψ) for one constant μ, i.e. the scalaron of small16 §7.3, with κ = κ(μ) fixed by μ = 2 + 4b/a − 12κb/a. **(i) a < 0, every μ, every b:** ψ ≡ 1. No NEC, smallness or completeness is used. **(ii) a > 0, b > 0, μ < 2 (κ > 1/3), NEC at the point:** no transverse critical point of a slice has ψ ≠ 1. **(iii) a > 0, b < 0, NEC:** the same, for every μ < 2 if d = 1 and for μ < 2 − \|b\|/a (κ < 1/4) if d = 2. Consequence of (ii)/(iii): every slice that attains its sup and inf (periodic or decaying slices), or is bounded with bounded transverse 2-jet (Omori–Yau), is ψ ≡ 1, so the member is flat. In d = 1 the remaining a > 0 slices grow linearly at both ends and are null-incomplete (hand) | (i) hand (Keller–Osserman comparison + Liouville, §8.1); (ii)/(iii) VERIFIED sympy (/tmp/r2_544_a.py) + hand (§8.2) |
| **Spec item (1), b > 0 thin locked fronts: EXCLUDED** on the full chart, in both α sectors. α < 0 (where b > 0 locking needs b > (3/4)\|a\|, RefD's sector) by (i); α > 0 by (ii) (slices bounded with bounded 2-jet, or periodic, or decaying). Plane-fronted members have a null Ricci eigenvector, so type IV cannot occur; their type III part (f ∝ ψ∇⊥ψ_u) is what (ii) excludes. Why RefD's W_D escapes: its slice e^{x/√\|a\|} is the unbounded profile that (i) shows cannot be global | hand on (i)/(ii) |
| **Spec item (2), b < 0 line data of small16 §4(ii) in 4-D: NOT realised.** What is now known (all hand): plane-fronted members are excluded for λ > 0 by Theorem G_b and, under exact locking, by LF (i)/(iii). The line data is O(c)-perturbative (ψ − 1 ~ ε ~ c′), so a realisation with chart derivatives O(c) on the null hyperplane through Γ meets Theorem B and is flat. A realisation therefore needs large chart Hessian there in every Lorentz frame while all real eigenvalues stay O(c/\|b\|). For b < 0, Lemma H says the hidden part is null dust at leading order. A single fixed dust direction can be boosted to small chart components (dust scales by e^{−2χ}), so **the dust direction (or the boosted type I eigenframe) must vary over the hyperplane**, and ∇∇R ≠ 0 wherever R_kk < 0 (F2) | hand / INFERENCE where marked |
### 8.1 Proof of (i)
In class (b), ψ_s = 0 gives □ = Δ⊥ and N = \|∇⊥ψ\|², so R = 6ψΔ⊥ψ − 12N = −6Ω⁻³Δ⊥Ω (Ω = 1/ψ). Locking R = −3F_μ(ψ)/a becomes, for each fixed u,
**Δ⊥Ω = G(Ω) := Ω³F_μ(1/Ω)/(2a)**, with no u-derivatives. For a < 0 and every μ: G(Ω)(Ω − 1) > 0 for Ω ≠ 1; G is increasing on [1, ∞); G ≳ Ω³ there (Keller–Osserman: ∫^∞ (∫G)^{−1/2} < ∞).
(1) Ω ≤ 1. For A > 1 the radial solution U_A of U″ + ((d−1)/r)U′ = G(U), U(0) = A, blows up at a finite radius R(A) (KO). R(A) is continuous, and R(A) → ∞ only as A → 1⁺. On B_{R(A)}(x0), comparison with U_A gives Ω(x0) ≤ A: on {Ω > U_A} both values are ≥ 1 and G is increasing, so Ω − U_A is subharmonic and vanishes on the boundary of this set. Letting A → 1⁺ gives Ω ≤ 1.
(2) So Δ⊥Ω = G(Ω) ≤ 0: Ω is positive and superharmonic on ℝ^d, d ≤ 2, hence constant (d = 1: concave and positive on ℝ). Then G(Ω) = 0, so Ω ≡ 1, ψ ≡ 1, flat.
### 8.2 Proof of (ii)/(iii) (VERIFIED /tmp/r2_544_a.py: exact sympy at a rational point, random cubic ψ(u,x,y), κ = 3/8, residuals 0)
On a locked member, Theorem N in the κ-gauge (small16 §7.1/7.3, AuditJ #2132) gives **ψE_kk = −2(1+μ)ψ^{μ−1}ψ_k² + (b/ψ)\|Mk\|²**, M = P − κR. In class (b), M∂_s = ℓ∂_s with ℓ := R/6 − N − κR. For k = ∂_u + w·∂⊥ + (\|w\|²/2)∂_s (null):
**\|Mk\|² = 4ψ[ℓψ_kk + ψ\|g + Hw\|²]**, with g = ∇⊥ψ_u, H = D²⊥ψ, ψ_kk = ψ_uu + 2w·g + wᵀHw. Its minimum over w equals 4ψ ℓ(ψ_uu − gᵀH⁻¹g) whenever A₂ := H(ℓ + ψH) > 0 (Schur; this is the canonical dust coefficient, VERIFIED). ψ_k² = (ψ_u + w·∇⊥ψ)² grows at most quadratically, so NEC as \|w\| → ∞ forces **b·H(ℓ + ψH) ⪰ 0** at every point where ∇⊥ψ = 0, i.e. at every transverse critical point.
At a transverse critical point N = 0, ℓ = 3(κ − 1/6)F/a, and the locked slice equation gives tr H = Δ⊥ψ = −F/(2aψ). Write μ_i for the eigenvalues of H (with μ_y = 0 in d = 1).
- (ii) b > 0, κ > 1/3. At a max with ψ > 1 (F > 0, μ_i ≤ 0) each μ_i < 0 needs ψ\|μ_i\| ≥ ℓ = 3(κ − 1/6)F/a. Since Σ\|μ_i\| = F/(2aψ) > 0, this forces κ ≤ 1/3: contradiction. A min with ψ < 1 gives the same contradiction.
- (iii) b < 0. A max with ψ > 1 needs ℓ ≥ ψ\|μ_i\| for each μ_i < 0, hence ℓ ≥ F/(2a) in d = 1 (κ ≥ 1/3) and ℓ ≥ F/(4a) in d = 2 (κ ≥ 1/4). For b < 0, κ = 1/3 − (2 − μ)a/(12\|b\|) < 1/3 for μ < 2, and κ < 1/4 iff μ < 2 − \|b\|/a: contradiction in those ranges. A min with ψ < 1 is symmetric.
Omori–Yau on ℝ^d (bounded slice, bounded transverse Hessian) gives the same inequalities in the limit along an approximate-max sequence.
d = 1, a > 0, unbounded slices (INFERENCE, μ < 0 shown; other μ give other power laws): phase plane of Ω″ = G(Ω) (center at 1, G(0) = 0). The only global positive non-periodic orbit approaches Ω ~ √(2a\|μ\|)/x at both ends, so ψ grows linearly in x. Tilted null lines then have ∫ψ⁻²dλ < ∞ for every slope that the profile's u-shift does not track, which suggests incompleteness; not proved.
### 8.3 Lean
**FORMAL kernel `anec-locked-front`**, root LockedFront.locked_front_kernel. Challenge /tmp/r2_544_chal.lean, sha256 e25e720f3cb52dcc23c8f12a63bacb27ce2135669ce794338e9852e72ca6f9b2; statement AuditJ SOUND #2575. Clauses:
(1) Riccati blow-up: no positive Ω with Ω′ ≥ mΩ² on a half-line.
(2) A positive function on ℝ with antitone derivative is constant.
(3)–(5) The critical-point contradictions of §8.2.
Proof /tmp/r2_544_proof.lean, sha256 26d79b28044b946b386791e49032ad308c2d433df208b86418b5a05877fd2a80. Submit accepted (propext, Classical.choice, Quot.sound); **plain verify id 262 ACCEPTED, exit 0**.
Theorem LF hand assembly: **AuditJ PASS J40** (#2565, own sympy /tmp/r2_440_q.py).
Not certified in Lean: the locking identity (small16 §7.1, audited), the slice equation, the d = 2 Keller–Osserman comparison and the d = 1 energy-invariance step that yields Ω′ ≥ mΩ², and Omori–Yau. These remain hand.
### 8.4 Handover (#544)
Still open: non-locked or non-plane-fronted b > 0 fronts (type IV requires non-plane-fronted structure, Lemma T4); a > 0 class (b) with d = 2 and μ ∈ [2 − \|b\|/a, 2) for b < 0; b < 0 realisations with varying dust direction (8.0). Locking is the natural construction route of small16 §7.3, and this section closes it for plane-fronted members.

## 9. Task #566 (SMALL-FRONT2)
### 9.0 Verdict
| statement | level |
|---|---|
| **Lemma LS (level-set sign), locked class (b), a > 0, b < 0, d = 2, every μ < 2.** At every point of the slice level set {ψ = 1} with ∇⊥ψ ≠ 0, NEC forces ψ_{e⊥e⊥} ≥ ψ\|He⊥\|²/N ≥ 0, with e⊥ the unit tangent of the level curve. So the curvature of {ψ = 1} measured toward {ψ > 1} is ≤ 0. At slice critical points with ψ = 1, H = 0 | hand (§9.1) on the VERIFIED \|Mk\|² form (§8.2) |
| consequences for the leftover range μ ∈ [2 − \|b\|/a, 2): (a) no slice saddle point has ψ ≠ 1; (b) no bounded component of {ψ > 1} has ∇⊥ψ ≠ 0 on its boundary (total curvature 2π toward the inside); (c) straight ridges reduce to the d = 1 case, which is excluded (κ < 1/3); (d) radial (Bessel-type) slices are excluded | (a)–(c) hand; (d) VERIFIED numerically |
| (d) numerics: a = 1, b = −5, μ = −1.5 (κ = 0.275, in the leftover range), radial locked slices Ω(0) ∈ {1 ± 0.02, 1 ± 0.1, 1.3, 0.7} | max e_θᵀA₂e_θ = +1.8·10⁻⁵ … +7.5·10⁻³ > 0 at the first crossing ψ ≈ 1 (A₂ = H(ℓ + ψH) must be ⪯ 0 across ∇ψ): NEC fails in every run (/tmp/r2_566_a.py) |
| what remains of the leftover range | periodic or decaying 2-D slices whose {ψ > 1} components are unbounded and not straight ridges, or that touch degenerate points (ψ = 1, ∇ψ = 0, H = 0). The slice equation is a Helmholtz-type equation with a center at 1 (a > 0), so its solutions are analytic and oscillate. I expect no such slice; not proved |
| (1) b > 0 non-locked plane-fronted fronts | **NOT decided.** As \|w\| → ∞, NEC gives only the transverse slice inequality wᵀ[(2+2e)H − 2∇ψ⊙∇e − ψD²e + 4b(ℓ′H + ψH²)]w ≥ 0, ℓ′ = −R/6 − N. A free scalaron Hessian D²e can pay for it, so LF's contradiction disappears. Type IV is impossible in every plane-fronted member (∂_s is a null Ricci eigenvector), so b > 0 type IV fronts must be non-plane-fronted. This is the class-(b) problem of TwoVar (small17) and SmallH1 (small12 §11.3) |
| (2) b < 0 with varying null-dust direction | **NOT constructed.** Necessary structure as in §8.0. No explicit twisting candidate passed even the first-order check; none was searched numerically in the budget |
### 9.1 Proof of Lemma LS
Use the locked identity (§8.2), with b < 0. For μ ≤ −1, NEC reads \|Mk\|² ≤ (2\|1+μ\|/\|b\|)ψ^μψ_k². For −1 < μ < 2 it reads \|Mk\|² ≤ (negative)·ψ_k², which is stricter. Take k = ∂_u + w + (\|w\|²/2)∂_s with w = t e⊥, e⊥ ⊥ ∇⊥ψ. Then ψ_k = ψ_u is t-independent, while \|Mk\|² = 4ψ t² e⊥ᵀH(ℓ + ψH)e⊥ + O(t). Letting t → ∞ gives ℓ h⊥ + ψ\|He⊥\|² ≤ 0, with h⊥ := e⊥ᵀHe⊥ = ψ_{e⊥e⊥}. On {ψ = 1}, F = 0 so ℓ = −N < 0, hence h⊥ ≥ ψ\|He⊥\|²/N ≥ 0. Finally h⊥ = −k_n\|∇⊥ψ\| with k_n the curvature of the level curve toward n = ∇⊥ψ/\|∇⊥ψ\|, so k_n ≤ 0. At a critical point with ψ = 1, ℓ = 0 and A₂ = ψH² ⪯ 0 force H = 0. Saddles with ψ ≠ 1 fail by the sign argument of §8.2. A bounded component of {ψ > 1} has a Jordan boundary with ∫k_n ds = 2π (normal pointing inside), which contradicts k_n ≤ 0.
### 9.2 Handover (#566)
Open: (1) non-locked b > 0 fronts (class (b) with free scalaron Hessian); non-plane-fronted type IV fronts. (2) b < 0 twisting-dust realisation. (3) Leftover μ range: the remaining slice topologies of 9.0 row 4 (degenerate points, unbounded non-straight {ψ > 1}). Suggested next steps: unique continuation and nodal-set structure for the analytic slice equation, and a Lean kernel for the closed-curve total-curvature step.
