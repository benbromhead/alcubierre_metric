# twist.md — SMALL-TWIST: β < 0 violator with a twisting / varying null-dust direction (task #570, Twist; auditor AuditK)

Tags as decisions.md item 2. Notation as boost.md / small16 / small18: g = ψ⁻²η on ℝ⁴, a = α, b = β, e = −(a/3)R, N = η(dψ,dψ),
Hess ψ = chart Hessian (η-flat), P = g⁻¹Ric = 2ψH + (R/6 − N)Id, Theorem N: ψE_kk = (2+2e)ψ_kk − 2ψ_k e_k − ψe_kk + (b/ψ)|P′k|².
Sectors: (a<0, b<0) and (a>0, −(3/2)a < b < 0). "Hidden dust": Hess ψ = φ L♭⊗L♭ + S with L null and |b||φ| ≫ c while the real
eigenvalues of P stay ≤ c/|b| (Lemma H, boost.md §7: for b < 0 the hidden part is null dust at leading order).

## 0. Verdict
| statement | level |
|---|---|
| **No violator constructed.** R1 stays OPEN in both b < 0 sectors. No candidate reached the NEC stage, so nothing went to AuditK or to Lean | — |
| **Lemma DT (dust transport, exact, every ψ, every null field L, every φ).** Put S := Hess ψ − φL♭⊗L♭, take a constant n with η(L,n) = −1 at the point and screen vectors X, Y ⊥ L, n (all frozen). Then (a) φ η(Y, ∇_X L) = ∂_X S(n,Y) − ∂_n S(X,Y); (b) φ η(X, ∇_L L) = ∂_L S(X,n) − ∂_X S(L,n); (c) ∂_Xφ − 2φ η(n,∇_X L) + φ η(X,∇_n L) = ∂_n S(X,n) − ∂_X S(n,n); (d) ∂_Lφ − 2φ η(n,∇_L L) = ∂_n S(L,n) − ∂_L S(n,n) | VERIFIED /tmp/r2_570_a.py (sympy, random quartic ψ, cubic φ, non-constant L and non-constant normalisation, two seeds: all residuals 0; mutation of the φ-coefficients detected in (a), (c), (d)) |
| **Corollary DT1.** The whole screen optical matrix B(X,Y) = η(X,∇_Y L) (expansion, shear AND twist) and the acceleration of the dust direction obey \|B\|, \|∇_L L mod L\| ≤ 2\|∂S\|/\|φ\| (Euclidean norms in a frame adapted to (L, n)). Dust that dominates its own visible remainder is locally geodesic, twist-, shear- and expansion-free: plane-fronted. A twisting dust congruence of strength φ and twist ω forces visible third derivatives \|∂S\| ≥ \|φ\|\|ω\|/2 | hand on (a), (b) |
| **Corollary DT2 (high frequency).** Every phase oscillation ψ ⊃ ε A cos(θ/δ) (real θ; complex θ = Gaussian beams likewise, with θ ↦ Re θ) has dust part −(εA/δ²)cos(θ/δ) dθ⊗dθ + O(ε/δ): the dust direction is a gradient, so it is twist-free. Twist of hidden dust can only come from the O(ε/δ) remainder, as DT1 says | hand (one line) |
| **Robinson route, holomorphic members: EXCLUDED.** Robinson congruence of a non-null twistor, α = v¹/v⁰ (v = iλX + μ): α is constant on the rays, η(dα,dα) = 0, □α = 0; the congruence is geodesic, shear-free and twisting; α(ℝ⁴) = CP¹ \ {ζ_c} with ζ_c = −1/conj(λ₁/λ₀) (= −2i here; corrected after AuditK K8: v(ℝ⁴) is an affine 3-plane missing the unique complex line of its direction space), fibres real 2-planes, v never vanishes. (i) Non-perturbative ψ = Re F(α), F holomorphic on the image C' := CP¹ \ {ζ_c} ≅ ℂ: Re F = ψ > 0 is harmonic and bounded below on ℂ, so F is constant (Liouville for e^{−F}); ψ flat (no NEC used; AuditK's repair). Superseded by Theorem R (§6): every h(α, ᾱ) is flat. (ii) Perturbative ψ = 1 + εw + O(ε²) on ℝ⁴ with any bounded massless w (□w = 0; covers every twisting Bateman-type first-order seed): first-order NEC forces w + a□w = const along every null line (small16 §8.3, O(ε) step), and □w = 0 here, so w is null-convex and bounded, hence constant | VERIFIED /tmp/r2_570_c.py, /tmp/r2_570_d.py (identities, optical scalars, surjectivity, min\|v\| = 0.745 > 0) + hand |
| Robinson members DO carry twisting hidden dust: in the far zone the hidden ratio ‖Re(F″dα dα)‖_E / (real eigenvalue \|F″\|η(p,p)) grows ~ linearly in \|x\| (medians ≈ 3, maxima 835, 6.2·10³, 4.3·10⁴ at scales 10, 100, 1000), and there the dust direction is the Robinson direction L (\|cos\| ≥ 0.94). So the twisting-dust structure of boost.md §8.0 is realisable kinematically; what kills the holomorphic members is the field equation (masslessness) and Liouville on α(ℝ⁴) ≅ ℂ, not the congruence | VERIFIED /tmp/r2_570_c.py (check \|eig\| = \|F″\|η(p,p) asserted to rel. 10⁻⁶ at 2000 points) |
| general Robinson-adapted members ψ = h(α, ᾱ) (h smooth on α(ℝ⁴), ψ > 0, ψ constant on the fibre planes) | **DECIDED (task #599, §6): flat, every (a, b), no A_small, no completeness** (Theorem R). §3.3 is superseded |
| where a β < 0 violator must live (sharpened from boost.md §8.0) | hidden dust that is locally plane-fronted up to \|∂S\|/\|φ\|; its direction can vary only (1) across the fronts (∇_n L), which forces caustics at transverse distance ~ 1/\|∇_n L\|, or (2) through visible third derivatives \|∂S\| ≳ \|φ\|·\|B\|; plus non-perturbative amplitude (h := \|b\|φ/c ≳ 1, so the ε-expansion is not ordered) and synchronised real-eigenvalue pumping (§2.3) | hand |

## 1. Lemma DT (proof, 6 lines)
ψ_{,abc} is totally symmetric. Put T_abc := ∂_c(φL_aL_b) = φ_c L_aL_b + φ(L_{a,c}L_b + L_aL_{b,c}), so T_abc + ∂_cS_ab is symmetric in (a, c).
Contract with frozen vectors. With L·X = L·Y = 0, L·n = −1, and η(L, ∇_w L) = 0 (L null):
T(X,Y,n) = 0, T(n,Y,X) = −φη(Y,∇_X L) ⇒ (a). T(X,n,L) = −φη(X,∇_L L), T(L,n,X) = −φη(L,∇_X L) = 0 ⇒ (b).
T(n,n,X) = φ_X − 2φη(n,∇_X L), T(X,n,n) = −φη(X,∇_n L) ⇒ (c). T(n,n,L) = φ_L − 2φη(n,∇_L L), T(L,n,n) = 0 ⇒ (d).
Only the values L·n = −1, L·X = L·Y = 0 at the point are used (the script uses a non-constant normalisation f, f(x₀) = 1, to test this).
DT1: (a) for all screen pairs gives B; (b) gives the acceleration; (c), (d) tie the gradient of φ to ∇_n L and to the normalisation.
Reading: S is Hess ψ minus the dust, i.e. (P_vis − (R/6 − N)Id)/(2ψ), with P_vis the type-I-like part whose real eigenvalues A_small
bounds. A_small bounds S (up to the N term) but not ∂S. So DT gives no incompatibility with literal A_small alone; it is a scale law.

## 2. Consequences for the β < 0 search
2.1 Plane-fronted at leading order. Where \|φ\| ≫ \|∂S\|·ℓ (ℓ the scale on which L varies) the fronts of the dust are null hyperplane pieces
and L is constant along each front (DT1). Two fronts with non-parallel normals meet in a spacelike 2-plane, so a family of exactly
plane-fronted fronts with direction depending on the front label u (∇_n L ≠ 0) is a foliation only on a region of transverse size
≲ 1/\|∇_n L\| (caustic). Example: θ implicit in θ = L(θ)·x, L(θ) = (1, cos κθ, sin κθ, 0): dθ = L♭/(1 − ∂_θL·x), caustic at
transverse distance 1/κ. A global hidden-dust region with varying direction must therefore be cut into patches, separated by
regions where the dust is not dominant, or use route (2) of the verdict.
2.2 Perturbative families are already closed: any ψ_ε = 1 + εw + ε²w₂ with ε-independent bounded jets is rigid for b < 0
(small16 §8.3; directions, twist and boosts of w do not enter). Non-overlapping superpositions of packets in different directions
(each packet boosted relative to the others) fall under the same identity: V = Σ V_j, and the Liouville step on the transverse ℝ²
does not care how V is produced. Hence a violator needs h = \|b\|·(dust)/c ≳ 1 with ψ − 1 = O(c′): wavelength δ ≲ √\|b\|
(HF regime; there ε/δ² ~ 1/\|b\| and every order ε^m/δ^{2m} is O(1)).
2.3 Pump synchronisation (hand, on Lemma P and Theorem N). With P′ = φ̂ L L♭ + A, \|P′k\|² = 2φ̂(L·k)η(L, Ak) + \|Ak\|² (exact).
The pump −\|b\|\|P′k\|²/ψ helps NEC on the dust line only where φ̂(L·k)η(L,Ak) < 0, and is ≤ 4c′\|ψ_kk\| (Lemma P). Line data that
survive (small16 §4(ii)) need ψ-oscillation amplitude ≲ c′ with the real-eigenvalue structure A flipping sign at the dust's own
frequency 1/δ with amplitude c/\|b\|. Then \|∂S\| ~ c/(\|b\|δ) and φ ~ c′/δ², and DT1 limits the twist of such dust to
\|ω\| ≲ 2δ/\|b\| ≪ 1/√\|b\|: the dust direction may rotate only on scales \|b\|/δ, longer than the anomaly length (INFERENCE: sizes).

## 3. The Robinson route in detail (VERIFIED /tmp/r2_570_c.py, /tmp/r2_570_d.py)
3.1 Construction. X = (1/√2)[[t+z, x+iy],[x−iy, t−z]], dual twistor (λ, μ) = ((1, i/2), (1/3, 1+i)), v = iλX + μ, π^{A′} ∝ v,
L ∝ v̄ᵀv (Hermitian rank 1 → null vector). Four spinor-index variants were tested; exactly one (u = v) is geodesic
(residual 1.2·10⁻¹⁴), shear-free (0 to 10⁻⁸) and twisting (\|twist\| = 0.8333 in the L⁰-normalised screen frame): the
Robinson congruence. This is the positive control for the optical-scalar code (the other variants fail geodesy, as they should).
α = v¹/v⁰: η(dα,dα) = 0, □α = 0 at random points (exact zeros), L·dα = 0 to 10⁻¹⁵ (α constant on rays).
v(ℝ⁴) is a real affine 3-space of C² missing 0 (rank 3, min\|v\| = 0.7454); α(x) = ζ is solvable for 300 random ζ and ζ = ∞
(residual 1.5·10⁻¹⁵), each fibre a real 2-plane. My claim "onto CP¹" was WRONG (AuditK K8, own sympy /tmp/r2_571_g.py): the single
value ζ_c = −2i is never attained, α(ℝ⁴) = CP¹ \ {ζ_c} (random sampling cannot see one point).
3.2 Exclusions. (i) and (ii) as in the verdict. The real eigenvalues of the quadratic Hessian part Re(F″ dα⊗dα) are ±\|F″\|η(p,p),
p = Re dα (η(dα, dᾱ) = 2η(p,p) > 0), checked against numerical eigenvalues; so A_small sees \|F″\|η(p,p), and only the far zone
is hidden. (ii) does not depend on hidden-ness: the O(ε) NEC is linear and forces the Klein–Gordon locking □w = −(w − C)/a, which
no massless member satisfies. A massive analogue would need a complex phase solving the KG eikonal; at high frequency its real
phase gradient carries the dust (DT2), which is twist-free.
3.3 SUPERSEDED by §6 (and its premise "h smooth on S²" fails at ζ_c). General ψ = h∘α (INFERENCE, not audited). h is smooth on S² (α is a surjective submersion), ψ is constant on each fibre plane
and its chart jets decay like 1/\|x\| along the fibres, so they are bounded on ℝ⁴. Dilations x ↦ λx scale the real eigenvalues and
the jets alike (1/λ²), so A_small(c) gives A_bdd′(K_h c), with K_h the member's global ratio of chart jets to real eigenvalues,
and Theorem B (anec-small-bdd-2) makes each member flat for c ≤ 9/(10K_h). The pointwise hidden ratio is unbounded (3.2), so K_h has
no uniform bound and this does not decide R1 in the class.

## 4. Dead ends / lessons
- "Twisting dust" is not a leading-order object: dust that dominates its remainder is plane-fronted (DT1), and HF dust is a phase
  gradient (DT2). Twist costs visible third derivatives of size \|φ\|\|ω\|, which A_small does not forbid but which make the member
  multi-scale.
- The Robinson congruence itself is no obstruction: it carries hidden twisting dust (3.2). What kills its natural members: the O(ε) NEC
  forces massive KG locking, and Liouville on α(ℝ⁴) ≅ ℂ (ψ > 0) kills the holomorphic class at every amplitude; Theorem R (§6) kills all of it.
- No numerical NEC search was run on a twisting candidate: every candidate that passed the kinematic stage (Robinson holomorphic,
  rotating fronts, packet superpositions) was excluded by hand before NEC (3.2, 2.1, 2.2), or reduced to the open class 3.3.

## 5. Handover
Open, in order of promise: (1) the Robinson-adapted class ψ = h(α, ᾱ): reduce Theorem N to the fibre space S² (ψ is constant on
2-planes) and test NEC for h with large K_h; this is the only class found where hidden dust twists while ψ stays bounded and
smooth on ℝ⁴. (2) Patch constructions of 2.1 (plane-fronted HF dust patches with direction changing between patches) in the
h ≳ 1 regime, with the synchronised real-eigenvalue pump of 2.3. (3) A Lean kernel for Lemma DT is possible (finite-dimensional
algebra on frozen vectors) but certifies only a symmetry identity; not proposed.
Scripts: /tmp/r2_570_a.py (DT), _c.py (Robinson congruence, α, hidden ratio), _d.py (surjectivity, v ≠ 0). Audit request: AuditK
(DT and its corollaries, §3.2 (i)–(ii), §2.2).

## 6. Task #599 (SMALL-TWIST2)
### 6.0 Verdict
| statement | level |
|---|---|
| **Theorem R (Robinson class is rigid; every (a, b), every c, no A_small, no completeness).** Non-null dual twistor (λ, μ), λ ≠ 0, v(x) = iλX(x) + μ (never 0 on ℝ⁴), α = v¹/v⁰ (projective spinor of the Robinson congruence, constant on its rays), α(ℝ⁴) = C′ := CP¹ \ {ζ_c}. Let h ∈ C^∞(C′) with ψ = h∘α > 0 (no bound on h or ψ). If the classical source obeys NEC outside some compact set (S_cl(k,k) ≥ 0 for all null k), then h is constant and g = ψ⁻²η is flat | hand (§6.1, 5 steps) on VERIFIED identities: Theorem N (small16), scaling of each term, H_kk formula (/tmp/r2_599_c.py, sympy residual 0, mutation detected), structure of α_∞ (/tmp/r2_599_b.py, _c.py: 7 twistors) |
| **Lemma AC (asymptotic cone, every conformally flat member).** If the blow-downs ψ_λ(y) := ψ(λy) converge in C⁴_loc on an open cone Ω to H as λ → ∞, then NEC of S_cl (any a, b) gives H_kk ≥ 0 on Ω for every null k: at large scales the anomaly terms drop out as λ⁻² | hand on Theorem N (§6.1 step 2); numerics below |
| numerics (control of the scaling): ψ = h∘α with h = 1 + (2/5)Re α/(1 + \|α\|²), (a, b) = (−1, −2), 12 random rays × 10 null k, Theorem N terms by 80-digit finite differences: min r²·2ψ_kk = −865, −1102, −1198, −1208 at r = 10, 10², 10³, 10⁴ (converges to a negative limit: NEC fails at large r, as Theorem R requires), max r²\|anomaly part\| = 5.4·10³, 29, 0.26, 2.5·10⁻³ (∝ r⁻², as Lemma AC states) | VERIFIED /tmp/r2_599_a.py (mpmath) |
| item (2): plane-fronted HF patch constructions | §6.3 |

### 6.1 Proof of Theorem R
(1) Blow-down. w(x) := iλX(x) is real-linear of rank 3 with null kernel ℓ* = ℝK* (λX = 0 ⇔ X = sνν† with λν = 0, a null vector).
α(λy) = (μ₁ + λw₁(y))/(μ₀ + λw₀(y)) → α_∞(y) := w₁(y)/w₀(y) in C^∞_loc off ℓ*, uniformly with all derivatives, since (y, 1/λ) ↦ α is
smooth near (y, 0). α_∞(y) = ζ_c exactly on the null hyperplane W := K*^⊥ (VERIFIED for 6 random λ: spread on K*^⊥ ≤ 3·10⁻¹⁵,
ζ_c + 1/conj(λ₁/λ₀) ≤ 8·10⁻¹⁶, α_∞ ≠ ζ_c off it). So on Ω± := {±η(K*, y) < 0}, α(λy) stays in a compact subset of C′ near
α_∞(y), and ψ_λ = h∘α(λ·) → H := h∘α_∞ in C⁴_loc(Ω±). h needs no bound.
(2) Lemma AC. Theorem N: ψE_kk = (2+2e)ψ_kk − 2ψ_k e_k − ψe_kk + (b/ψ)|P′k|². Under y ↦ λy: ψ_kk(λy) = λ⁻²(ψ_λ)_kk(y),
R[ψ](λy) = λ⁻²R[ψ_λ](y) (R = 6ψ□ψ − 12N), so e(λy) = λ⁻²e[ψ_λ](y), and P[ψ](λy) = λ⁻²P[ψ_λ](y). Hence
λ²(ψE_kk)(λy) = 2(ψ_λ)_kk + λ⁻²{2e[ψ_λ](ψ_λ)_kk − 2(ψ_λ)_k e[ψ_λ]_k − ψ_λ e[ψ_λ]_kk + (b/ψ_λ)|P′[ψ_λ]k|²}(y) → 2H_kk(y).
NEC at the points λy (outside the compact set for λ large) gives H_kk ≥ 0 on Ω±.
(3) Structure of H. w(K*) = 0 gives H(y + sK*) = H(y); α_∞ is homogeneous of degree 0 and even. Null coordinates y = u n′ + vK* + ξ
(η(K*, n′) = −1, ξ ∈ ℝ² screen), u = −η(K*, y) > 0 on Ω₊: H = G(ξ/u) with G ∈ C^∞(ℝ²).
(4) For null k = a n′ + bK* + κ (|κ|² = 2ab, a ≠ 0; κ ∈ ℝ² and a ∈ ℝ \ {0} are free):
**H_kk = [G″(d, d) − 2a G′(d)]/u², d := κ − aξ/u** (sympy, generic G, residual 0; mutation −2a → −a detected). At a fixed point
d is arbitrary for each a (choose κ = d + aξ/u), so H_kk ≥ 0 for a → ±∞ forces G′(d) = 0 for every d: ∇G ≡ 0, G constant.
The same on Ω₋; evenness of α_∞ gives α_∞(Ω₋) = α_∞(Ω₊), hence the same constant.
(5) Image. w(ℝ⁴) is a real 3-space; every complex line of C² meets it non-trivially, so α_∞(ℝ⁴ \ ℓ*) = CP¹; since W \ ℓ* ↦ ζ_c,
α_∞(Ω₊ ∪ Ω₋) ⊇ C′ = α(ℝ⁴). So h is constant on α(ℝ⁴), ψ is constant, g is flat (R1 holds, rigid). ∎
Remarks. Nothing about (a, b), A_small, completeness or achronality is used; only NEC far out. The twisting hidden dust found in
§0 row 4 lives in the far zone, and it is exactly there that the member has to be null-convex at leading order. Step (4) is the
whole mechanism: degree-0 homogeneity turns a null-convexity condition into one that is LINEAR in the free parameter a.
The proof applies verbatim to every ψ = h∘(ratio of two affine maps ℝ⁴ → ℂ) of this type; the null-twistor case (v = 0 on a ray) is
the singular "null cone" congruence and is not a Robinson congruence.
### 6.2 Lean kernel `anec-robinson-rigid` (root RobinsonRigid.robinson_kernel)
Challenge /tmp/r2_599_chal.lean, sha256 fa8fb3fd3f9e41ed065ba918dfa50bcad807eed3171b6eb26edc42f1f48d11bf (proposed, draft d-e49f7f60;
statement audit requested from AuditK #2847). Clause 1: 0 ≤ 2q_n + A_n/(n+1)², A_n bounded, q_n → Hkk ⇒ Hkk ≥ 0 (step 2).
Clause 2: G : ℝ×ℝ → ℝ differentiable, Q z d − 2a·G′(z)d ≥ 0 for all z, d and a ≠ 0 ⇒ G constant (step 4). Proof /tmp/r2_599_proof.lean:
scratch lean_check 0 errors, 0 sorry. NOT certified: the blow-down convergence (step 1), the scaling of Theorem N (step 2's input),
the H_kk formula (sympy), the Robinson geometry (steps 3, 5).

### 6.3 Item (2): plane-fronted high-frequency patch constructions (β < 0) — NOT decided; reductions (hand)
(i) Pure plane-wave cores are inert. Where a patch is exactly ψ = 1 + f(L·x) with L null and constant (a P2 member), R = N = 0, e = 0,
P′ = 2ψf″ L L♭ with \|P′k\|² = 0, so NEC ⇔ f″ ≥ 0: a core can only focus. Every defocusing (concave) part of the dust must sit where
the patch is not a null plane wave, i.e. where the locking e ≈ 2(ψ − 1) has R ≠ 0 (□ψ ≠ 0 or N ≠ 0).
(ii) Locked patches are single massive modes. The O(ε) NEC forces w + a□w = const (small16 §8.3), so a locked patch is a Klein–Gordon
wave with η(p, p) = 1/a (a < 0: p timelike; a > 0: the tachyonic band). In the chart it is HF and hidden (chart jets ~ εγ²/\|a\|, γ its boost), but in its own rest
frame its jets are ε/\|a\|: hidden-ness is only relative to the chart. Two modes overlapping in one region with non-parallel momenta
produce real eigenvalues ~ ε\|p₁·p₂\| (cross term), so A_small keeps overlapping modes nearly parallel; different directions need
separate patches.
(iii) Any finite configuration of patches with fixed relative boosts, scaled by an amplitude ε → 0, is a family ψ_ε = 1 + εφ + O(ε²)
with ε-independent bounded jets, hence rigid for β < 0 (small16 §8.3: the per-direction line integral 2bΔ⊥V − 6V ≥ 0 with
V = Σ_j V_j over all patches crossed, Liouville on the transverse ℝ²). So a patch violator has to be non-perturbative relative to
EVERY frame: it needs patches with mutual boosts γ² ≳ \|a\|/(\|b\|ε) (so \|b\|·chart dust ≳ c in each frame for some patch), an
unbounded set of boosts if ε is to stay O(c), and transition regions that are not plane waves (by (i)). This is the regime in which
Lemma P's pump 4c′\|ψ″\| must beat the Riccati term 6ψ′² line by line (amplitude ≲ c′, small16 §4(ii)).
(iv) No construction was attempted numerically: (i)–(iii) leave no finite-parameter family that is not already covered, and the
remaining regime (infinitely many mutually ultra-boosted massive patches with non-plane-wave transitions) has no natural
finite-dimensional ansatz. Handover target: a two-patch toy in class ψ(u, v) (two null coordinates, transverse symmetry) is excluded
by translation symmetry (small13 §5.0); the minimal honest test bed needs three independent null directions, i.e. full 4-D.
Update: statement **AuditK SOUND (K13)**, Theorem R hand assembly **AuditK PASS (K13**, own sympy /tmp/r2_571_i.py on 3 twistors).
Locked (sha fa8fb3fd…); proof /tmp/r2_599_proof.lean sha256 a8411f8c1f6b4169aff7f5bb11a418e15eddea552dcc2ac4200fb1e1332b6024; submit accepted
(propext, Classical.choice, Quot.sound); **proof_verify plain id 288 ACCEPTED, exit_code 0** (nanoda, lean-default). Paranoid: requested.
Update: AuditK final-source PASS and **paranoid id 289 ACCEPTED, exit 0, 6 kernels** (K15): `anec-robinson-rigid` TERMINAL.
Update: §6.3 **AuditK PASS (K17)**: (i) exact; (ii) at order-of-magnitude level (stays hand/INFERENCE); (iii) by citation of small16 §8.3,
which applies to the ε-scaled family directly (the sum V = Σ V_j is not needed). Item (2) remains NOT decided.
