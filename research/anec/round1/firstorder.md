# firstorder.md — first order about Minkowski: is Flanagan–Wald's unsmeared violation on an achronal geodesic? (tasks #11, #27; revision after verify-firstorder.md)

## 0. Verdict
1. **(a) Theorem 1′ (restated criterion): proved here.** Hypothesis (F) is replaced by (F′)+(J): sharp control only of ∂_⊥h_vv and ∂²_⊥h_vv on a compact tube, everything else O(ln|v|/|v|). The obstruction quantity Δ is now defined from linearised curvature alone, `Δ = 2∫₀¹(1−s) Φ_AB(u0, x0+sb) b^A b^B ds`, `Φ_AB = ∫R⁽¹⁾_vAvB dv`, so it is gauge invariant. The proof is complete below (it got shorter: dominated convergence replaces the ∂³h estimates). It has not been re-audited in this form; Referee2 audited the old error budget, of which this is a subset.
2. **(b) "FW's first-order mixed-state geodesic is chronal": still INFERENCE.** Three things are missing, none of them a sign problem: (i) (F′) for the retarded Lorenz-gauge solution of FW's reduced-order equation is argued, not proved, and only for sources with radiative pointwise decay; FW's own state class (Cauchy data with L¹ derivatives) gives no pointwise decay, so for that class it is OPEN; the vacuum-polarisation part of the source was not checked. (ii) (J) needs an exact family g_ε with a controlled second-order remainder over |v| ≲ 1/ε; FW supply only a formal expansion, so this is an assumption, not something that can be verified. (iii) FW's own gauge is excluded by (F′b); the theorem must be applied in a chart that is Cartesian at both ends.
3. **(c) "Unsmeared S2 holds at first order about Minkowski": Theorem 2 for the hypothesis class, INFERENCE for FW's solutions.** For every family satisfying (F′), (J) on all tubes, with integrable E, Φ → 0 at transverse infinity and Q > 0, each differentiable family of geodesics through a line parallel to k is chronal for small ε. With Q = 0 and E = K∗I_F, I_F ≥ 0, the first-order integral vanishes. Scope is per family: the threshold ε₀ depends on (u0, x0) and the family; "no null line parallel to k exists in g_ε" is **not** claimed.
4. Incoming gravitational radiation is harmless at first order: for a finite-energy vacuum packet Φ_AB ≡ 0 on every line (Fourier argument in §3, complete up to an interchange of integrals), and (F′) holds on the packet tested although (F) fails (VERIFIED, §3, §9c). It can neither restore achronality nor spoil the rival curve at this order.
5. Unchanged and independently verified by Referee2: identities I1–I3, the tangent-plane (not global-minimum) criterion, "no support point when Q > 0", the exact-metric numerics. Second order (pure states) remains undecided.

Tags: THEOREM = cited source fetched this session; PROVED = complete argument here; VERIFIED = math_python (§9); INFERENCE; OPEN.

## 1. Setup and identities
Coordinates (u,v,x^A), `η = −2du dv + dx²`, k = ∂_v (FW eq. (1.9), λ = v, ζ = u). Lines ℓ(u,x) = {(u,v,x): v ∈ ℝ}. Family `g_ε = η + εh + ε²j_ε`.
- I1 VERIFIED (§9a; Referee2 §2): `R⁽¹⁾_vv = −½∇²_⊥h_vv + ∂_vW`. I1′ VERIFIED (Referee2 script v17_g; used and confirmed numerically in §9c): `R⁽¹⁾_vAvB = −½∂_A∂_Bh_vv + ½∂_v(∂_Ah_vB + ∂_Bh_vA − ∂_vh_AB)`, with trace Σ_A R⁽¹⁾_vAvA = R⁽¹⁾_vv.
- I2 VERIFIED: R⁽¹⁾ is gauge invariant; δh_vv = 2∂_vξ_v. So ∫h_vv dv is a gauge artefact unless a fall-off is imposed (Referee2: in the gauge ξ_v = −½∫h_vv, h_vv ≡ 0). Φ_AB(u,x) := ∫R⁽¹⁾_vAvB dv is the invariant object.
- I3: G⁽¹⁾_vv = R⁽¹⁾_vv = 8πG T_vv, so `Φ_AA = 8πG E`, `E(u,x) := ∫T^tot_vv dv`, `Q := ∫E d²x` (u-independent by conservation; INFERENCE, one line).
- Delay: on ℓ(u0,x) the null condition gives du = ½εh_vv dv. Larger ∫h_vv = later arrival.

## 2. Theorem 1′
Tube 𝒯_R := {|u−u0| ≤ 1, |x−x0| ≤ R, v ∈ ℝ}; ‖·‖ = largest Cartesian component; λ(v) := ln(2+|v|)/(1+|v|).
- **(F′a)** on 𝒯_R: h_vv is C² in x and `|∂_Ah_vv| + |∂_A∂_Bh_vv| ≤ m(v)` with m ∈ L¹(ℝ), M := ∫m dv.
- **(F′b)** on 𝒯_R: `‖h‖ + ‖∂h‖ ≤ Cλ(v)` (all components, all first derivatives).
- **(J)** on 𝒯_R ∩ {|v| ≤ 2L_ε}, uniformly in ε: `‖j_ε‖ + ‖∂j_ε‖ ≤ Cλ(v)`.
Under (F′a,b), I1′ integrates with vanishing boundary term: `Φ_AB(u,x) = −½∫∂_A∂_Bh_vv dv` on 𝒯_R, absolutely convergent.

**Theorem 1′.** Let γ_ε be null geodesics of g_ε with γ_ε(0) = (u0,0,x0) + O(ε) and transverse slope |x_γ′(0)| ≤ c₀ε. Let y = x0 + b and
`Δ := 2∫₀¹(1−s) Φ_AB(u0, x0+sb) b^A b^B ds > 0`. Assume (F′a), (F′b), (J) on 𝒯_R with `R > |b| + 8|b|²(c₀ + M/2 + 2C + 1)/Δ`. Then there is ε₀ > 0, depending on (u0, x0, b, c₀, C, m), such that for 0 < ε < ε₀ and L_ε := 8|b|²/(εΔ) the point γ_ε(v = L_ε) is in the chronological future of γ_ε(v = −L_ε). In particular γ_ε is not achronal.

**Proof.** Parametrise by v; L = L_ε; φ(s) = 1 on |s| ≤ ½, linear to 0 at |s| = 1. All o(·) are as ε → 0; note ∫_{|v|≤L}λ dv = O(ln²(1/ε)).
1. *Geodesic.* In the parameter v, `x_A″ = ε(½∂_Ah_vv − ∂_vh_Av) + ρ_A`, `|ρ| ≤ Cλ(ε|x′| + ε|u′| + ε²)` (Christoffels to first order plus the non-affinity term; (F′b), (J)). The null condition gives `|u′| ≤ |x′|² + Cελ`. Bootstrap on |v| ≤ L: if |x′| ≤ 2c₁ε with c₁ := c₀ + M/2 + 2C + 1, then ∫|ρ| = O(ε² ln²(1/ε)) and `|x′(v) − x′(0)| ≤ ε(M/2 + 2C) + o(ε)` (the ∂_vh_Av term is a total derivative up to ρ-type terms), so |x′| ≤ c₁ε. Hence the transverse drift is ≤ c₁εL = 8c₁|b|²/Δ, the u-drift is o(1), and γ_ε stays in 𝒯_R with room |b|.
2. *Rival.* `c(v) = (u_γ + w, v, x_γ + φ(v/L)b)`, w(−L) = 0. Since γ is null, c is null iff `2w′ = 2x_γ′·bφ′/L + |b|²φ′²/L² + ε[h(ċ,ċ)|_c − h(γ̇,γ̇)|_γ] + ε²[…j…]`; this ODE for w is well posed for small ε. With `|h(ċ,ċ) − h_vv| ≤ 4‖h‖(|u′|+|x′|)`: `w′ = x_γ′·bφ′/L + ½|b|²φ′²/L² + ½ε[h_vv(c) − h_vv(γ)] + e₁`, `|e₁| ≤ Cλ(ε² + ε|w′|)`. A Grönwall step gives |w| = O(ε) and ∫|e₁| = O(ε² ln²(1/ε)).
3. *Integration by parts.* `∫x_γ′·b(φ(v/L))′dv = −∫x_γ″·bφ dv = −½ε∫φ b·∇_⊥h_vv(γ) dv + o(ε)`: the ∂_vh_Av term becomes `−ε∫h_Av b^A φ′/L dv = O(ε ln L/L)`, and ∫|ρ| = o(ε).
4. *Limit.* Replacing u_γ + w by u_γ in h_vv(c) costs ½ε∫|w||∂_uh_vv| = O(ε² ln²). So `w(L) = 2|b|²/L + ½ε∫T_ε dv + o(ε)`, `T_ε(v) := h_vv(u_γ,v,x_γ+φb) − h_vv(u_γ,v,x_γ) − φ b·∇_⊥h_vv(u_γ,v,x_γ)`. By Taylor and (F′a), |T_ε| ≤ ½|b|²m(v). For fixed v, γ_ε(v) → (u0,v,x0) and φ → 1, so T_ε(v) → h_vv(u0,v,y) − h_vv(u0,v,x0) − b·∇_⊥h_vv(u0,v,x0). Dominated convergence and Taylor's formula give `∫T_ε dv → ∫₀¹(1−s) b^Ab^B ∫∂_A∂_Bh_vv(u0,v,x0+sb) dv ds = −Δ`.
5. *Conclusion.* `w(L_ε) = εΔ/4 − εΔ/2 + o(ε) < 0`. Add τχ(v) ≥ 0 (a bump) to the right side of the ODE for 2w′: the curve stays causal, is timelike on supp χ, and w_τ(L) is continuous and increasing in τ; by the intermediate value theorem some τ* > 0 gives w_τ*(L) = 0. That curve joins γ_ε(−L) to γ_ε(L), is causal with a timelike portion, hence not a null geodesic, so γ_ε(L) ∈ I⁺(γ_ε(−L)) (Hawking–Ellis Prop. 4.5.10, not fetched). ∎
Where the old proof would break: nowhere; (F)'s ∂³h and uniform-in-x clauses were never needed. What is genuinely required beyond curvature: a chart in which (F′b) and (J) hold, i.e. Cartesian at both ends up to O(ln|v|/|v|), over a baseline ~1/ε.

**Corollary 1 (first-order rigidity).** If γ_ε is achronal for a sequence ε → 0 then Δ(x0,b) ≤ 0 for every admissible b, so Φ_AB(u0,x0) is negative semidefinite and `∫R⁽¹⁾_vv dv = Φ_AA ≤ 0`. PROVED (b → 0 in Theorem 1′).
**Theorem 2 (logarithmic obstruction).** Assume (F′), (J) on 𝒯_R for every R with C, M bounded in R; Φ_AB(u0,x) → 0 as |x| → ∞; E(u0,·) bounded with ∫|E| ln(2+|x|) d²x < ∞; Q > 0. Then for every x0 and every family as in Theorem 1′ through ℓ(u0,x0) there is ε₀ > 0 (depending on the family and on x0) with γ_ε not achronal for 0 < ε < ε₀. *Proof.* y ↦ −Δ(x0, y−x0) is C² with Hessian −2Φ_AB and Laplacian −16πGE. Adding 8G(E∗ln|·|) gives a harmonic function whose Hessian is bounded and tends to 0, hence vanishes: `Δ(x0,b) = 8G(E∗ln)(x0+b) + affine(b)`, and (E∗ln)(y) = Q ln|y| + o(1). In a direction where the affine part does not decrease, Δ → +∞; apply Theorem 1′ with that b. ∎ PROVED given Theorem 1′. If Q ≤ 0 the affine part must be constant and the criterion becomes "x0 is a global minimiser of the potential".
Literature: this is the weak-field form of THEOREM PSW gr-qc/9301015 Lemma III.2.1 (time of flight of far curves `−2(M⁺+M⁻)log(b/R0) + O(1)`). THEOREM Gao–Wald gr-qc/0007021 Thm 1 with footnote 1. Visser–Bassett–Liberati gr-qc/9908023 eqs. (3)–(7) need pointwise NEC, which is not available here and not needed.

## 3. Do the hypotheses hold? What is proved, argued, open
- **Incoming gravitational radiation (vacuum part h⁽¹⁾,in).** PROVED up to the interchange of the v- and k-integrals: for `h^in = ∫d³k [a_ab(k)e^{ik·x} + c.c.]` with a/ω integrable and continuous near the k-axis, `∫R^in_vAvB dv = 0` on every line. Reason: the v-integral forces k_v = 0, which on shell means k_T = 0 (wave vector along k), where `R̃_vAvB = ½[k_Ak_Ba_vv + k_v²a_AB − k_v(k_Aa_vB + k_Ba_vA)]` vanishes like k_T² (k_v ∝ k_T²) while the measure δ(k_v)d²k_T is finite. So h^in contributes nothing to Δ. VERIFIED (§9c, Referee2's packet, Lorenz gauge): ‖h‖, ‖∂h‖ ~ 1/|v| ((F′b) holds, (F) fails: v²‖∂h‖ = 1.2·10⁴ at v = 10⁴), ∂_⊥h_vv, ∂²_⊥h_vv ~ |v|⁻³ ((F′a) holds), Φ_AB = 0.0000, Δ = 0.00000. INFERENCE: the same for every finite-energy packet with Klainerman-type decay.
- **Retarded part Δh⁽¹⁾, Lorenz gauge, □h̄_ab = −16πG S_ab.** INFERENCE, not proved. Argument: h_vv = h̄_vv is the retarded potential of S_vv; ∂ and the rotations Ω commute with □; on a line, `∂_A = (x_A∂_z − Ω_Az)/z`, so each transverse derivative gains 1/|v| over the generic decay. If `|Z^α h̄| ≤ Cλ(v)` for strings Z^α of ≤ 2 fields from {∂_μ, Ω_ij} (a weighted L^∞ estimate for retarded potentials: **Lemma P, standard in form, not proved or fetched here**), then (F′b) holds and |∂_⊥h_vv| ≲ λ/|v|, |∂²_⊥h_vv| ≲ λ/v²: (F′a) holds. Lemma P needs a source class with radiative pointwise decay, e.g. 𝒮: `|Z^αS_ab| ≤ C(1+|t|+r)⁻²(1+||t|−r|)⁻ᴺ`. VERIFIED on a time-dependent source (§9c, two lumps with different velocities, harmonic gauge): v·‖h‖ → 2.27, v²|∂_⊥h_vv| → 1.49, v²|∂²_⊥h_vv| → 0, and Δ from h_vv equals Δ from curvature, 10.17763 both.
- **Which sources FW use.** THEOREM FW App. C (and Sec. VI A–B): the two-point Cauchy data lie in a class where "they are smooth and that all of their spatial derivatives are L¹ on Σ × Σ", giving the momentum-space bound (C4); the source is shown to be L² with Fourier transform continuous off the light cone; Sec. VI B: "we shall not need to solve (4.20) for the metric perturbation". FW after eq. (4.20): the reduced-order equation "simply has the form of the classical linearized Einstein equation with a given source", the source being ħs_ab plus local terms A_ab, B_ab of s_ab plus the non-local term ∫H(x−x′)[aA_ab + bB_ab](x′). Consequences: L¹ data give no pointwise decay off the cone, so membership in 𝒮 is **OPEN for FW's class as stated**; for the example state (6.46)–(6.50) with h₁ ∈ C_c^∞(0,∞) the mode function has Schwartz data and s_ab ∈ 𝒮 (INFERENCE, standard decay of free waves); the non-local term has power-law tails inside the cone (the source of the −|x_T|⁻⁴ tail of Ī) and was **not checked** against 𝒮.
- **(J) and the gauge.** FW construct no exact g_ε; (J) is an assumption on any exact family whose expansion starts with FW's solution. THEOREM FW Sec. V C: in FW's gauge "h⁽¹⁾_ab λ^aλ^b = 0 throughout M"; then (F′a) is trivial, so by I1′ (F′b) must fail there whenever Φ ≠ 0. FW's gauge is the congruence-adapted one, which breaks down at v ~ 1/ε (INFERENCE); Theorem 1′ is to be applied in the Lorenz chart.
- **Global inputs of Theorem 2 for FW.** THEOREM FW (6.29)–(6.37): E = Ī = K∗I_F, K̃(0) = 1, I_F ≥ 0, so Q = ∫I_F d²x; for the example I_F ∝ |v(x_T)|², Q > 0 (FW (6.50)). Ī ∈ L¹ with tail ∝ −|x_T|⁻⁴ (VERIFIED by Referee2 §4 F4). Φ_AB → 0 at transverse infinity: INFERENCE.

## 4. Application to FW's candidate (INFERENCE, conditional on §3)
If the exact family satisfies (F′), (J) in the Lorenz chart: Q > 0, so by Theorem 2 the family γ(ε) of FW Sec. V B through the node is chronal for small ε; the faster routes pass a few packet widths to the side and need a baseline L ≳ 8|b|²/(εΔ). Locally `Φ_AA(0) = 8πGĪ(0) < 0`; at an axisymmetric node Φ_AB(0) is negative definite, the geodesic is locally fastest and has no conjugate point, so only the non-local logarithm makes it chronal. Referee2's exact pp-wave model (verify-firstorder.md §5) shows the same mechanism with no approximation.

## 5. Which first-order configurations could host a null line with ∫R_kk ≠ 0?
Under the hypotheses of Theorem 2 except the sign of Q: one needs Δ(x0,·) ≤ 0 everywhere and E(u0,x0) < 0, which forces **Q(k) = −P·k ≤ 0**. Q < 0: a global minimiser of the potential exists and has E ≤ 0 (the negative-mass case of PSW; VERIFIED on profiles by Referee2 §5). Q = 0, E ≢ 0: possible iff the potential dips below its value at infinity. For FW's class Q = ∫I_F ≥ 0, and Q = 0 ⇒ I_F ≡ 0 ⇒ E ≡ 0 ⇒ first-order integral 0 (pure first-order states: FW (6.28)). Not covered: non-integrable E, infinite-energy incoming radiation, charts violating (J).

## 6. Second order (unchanged, not decided)
For pure first-order states Φ⁽¹⁾ ≡ 0 and Theorem 1′ is silent; FW Table I: the unsmeared second-order integral "can be < 0". INFERENCE: the second-order analogue of Corollary 1 is `∫(R_kk + σ²)dλ ≤ 0` (Wall 0910.5751 Sec. 7's shear-inclusive quantity), with gravitational-wave energy added to Q; the baseline becomes ~1/ε² and no error budget exists for it.

## 7. Numerical evidence
- §9c (new, VERIFIED): restated hypotheses and the curvature form of Δ on a time-dependent source plus a radiating vacuum packet; numbers quoted in §3. A first run with 12 Gauss nodes in s gave 7.765 for the curvature form (under-resolved narrow core); 160 nodes give 10.17763.
- Referee2 (verify-firstorder.md §3–§5): exact geodesics in the two-lump metric, `(2w − 4|b|²/L)/ε → −Δ` in 18 runs; the same limit with the wave packet added, where (F) is violated (F3: dev −0.00128 at ε = 10⁻⁴); exact pp-wave; no support point when Q > 0 on 61×61 grids.
- §9b (unchanged, reproduced digit for digit by Referee2): static exact metric with a negative core; axis geodesic has ∫R_kk dλ = −0.12011, is locally fastest, and is beaten through b = 1, 2 from L = 200; off-axis geodesic beaten through a point of larger delay, as only the tangent-plane criterion predicts.

## 8. Sources fetched (this session and for this revision)
FW gr-qc/9602052v2 (re-fetched: Sec. III D–E, IV D, V C, VI A–B, App. C); PSW gr-qc/9301015v2; Gao–Wald gr-qc/0007021v2; Visser–Bassett–Liberati gr-qc/9908023; Wall 0910.5751v2. Not fetched: Hawking–Ellis; any weighted decay estimate for retarded potentials (Lemma P).

## 9. Scripts and outputs (math_python; deleted from /tmp after the run)
(a), (b): sources are in the first revision of this file and were rerun verbatim by Referee2 (verify-firstorder.md §7: "outputs identical"). Outputs:
```
(a) R1_vv + Lap_perp(h_vv)/2 - d_v W == 0: True | gauge: delta R1 == 0: True ; delta h_vv = 2*Derivative(xi_v(u, v, x, y), v) | Lap D + 16 pi G E = 0 ; b dD/db -> -8GQ: True
(b) exact int R_kk dl on axis = -0.12011 ; first order 8 pi e Sigma(0) = -0.12000
 axis, L=  200: T_rival-T_axis b=0.3: +0.00111  b=1.0: -0.00230  b=2.0: -0.00284  b=4.0: +0.03572
 axis, L= 1000: T_rival-T_axis b=0.3: +0.00074  b=1.0: -0.00640  b=2.0: -0.01909  b=4.0: -0.02884
 off-axis x0=0.5, L=1000: T_rival-T_geod [predicted | f(y)-f(x0)]: y=0.1: -0.00270 [-0.00273|-0.04]  y=0.7: -0.00046 [-0.00045|+0.12]  y=1.5: -0.00507 [-0.00487|+0.75]  y=3.0: -0.00620 [-0.00570|+1.74]
```
(c) new: (F′) and the curvature form of Δ on two boosted Plummer lumps (time-dependent, harmonic gauge) and on a regular vacuum wave packet (Lorenz gauge), along ℓ(u0 = 0.7, x0 = (0.4, −0.3)), y = (−1.2, 1.0).
```python
import sympy as sp, numpy as np
t,x,y,z=sp.symbols('t x y z',real=True); X=[t,x,y,z]; eta=sp.diag(-1,1,1,1); q2=np.sqrt(2)
def lump(m,a,b):      # linearised boosted Plummer mass (harmonic gauge), velocity b, through the origin: time-dependent source
    g=1/sp.sqrt(1-sum(c*c for c in b)); Ul=[-g,g*b[0],g*b[1],g*b[2]]; Ud=sum(Ul[i]*X[i] for i in range(4))
    return sp.Matrix(4,4,lambda i,j:2*m*(eta[i,j]+2*Ul[i]*Ul[j])/sp.sqrt(a*a-t*t+x*x+y*y+z*z+Ud**2))
r=sp.sqrt(x*x+y*y+z*z); f=lambda s:sp.exp(-s*s/(2*1.5**2)); psi=3*(f(t-r)-f(t+r))/r      # regular vacuum wave packet (Referee2's), Lorenz gauge
hb=sp.zeros(4,4); hb[1,1]=sp.diff(psi,z,2); hb[3,3]=sp.diff(psi,x,2); hb[1,3]=hb[3,1]=-sp.diff(psi,x,z); hw=hb-eta*(hb[1,1]+hb[3,3])/2
hl=lump(1.0,1.0,(0.3,0,-0.4))+lump(-0.12,0.1,(-0.2,0.25,0.3))
k=[1/sp.sqrt(2),0,0,1/sp.sqrt(2)]; n=[1/sp.sqrt(2),0,0,-1/sp.sqrt(2)]; dv=lambda F:sum(k[i]*sp.diff(F,X[i]) for i in range(4)); du=lambda F:sum(n[i]*sp.diff(F,X[i]) for i in range(4))
def pack(h):
    hvv=sum(h[i,j]*k[i]*k[j] for i in range(4) for j in range(4)); hvA=[sum(h[i,A]*k[i] for i in range(4)) for A in (1,2)]
    R=[[-sp.diff(hvv,X[A],X[B])/2+dv(sp.diff(hvA[B-1],X[A])+sp.diff(hvA[A-1],X[B])-dv(h[A,B]))/2 for B in (1,2)] for A in (1,2)]   # R1_vAvB
    comp=[h[i,j] for i in range(4) for j in range(i,4)]
    return dict(hvv=hvv,g=[sp.diff(hvv,x),sp.diff(hvv,y)],H=[sp.diff(hvv,x,x),sp.diff(hvv,x,y),sp.diff(hvv,y,y)],R=[R[0][0],R[0][1],R[1][1]],h=comp,dh=[du(c) for c in comp]+[sp.diff(c,x) for c in comp])
L=lambda e:sp.lambdify((t,x,y,z),e,'numpy')
def on(e,u,v,xx,yy): return np.broadcast_to(L(e)((u+v)/q2,xx,yy,(v-u)/q2),np.shape(v)).astype(float)
u0=0.7; x0=np.array([0.4,-0.3]); yb=np.array([-1.2,1.0]); b=yb-x0
print("along l(u0,x0):   v | v*max|h| | v*max|dh| | v^2*max|dh| | v^2*|grad_perp h_vv| | v^2*|Hess_perp h_vv|")
sg=np.linspace(-16,16,64001); vg=np.sinh(sg); wg=np.cosh(sg)*(sg[1]-sg[0]); sc=np.linspace(-16,16,6001); vc=np.sinh(sc); wc=np.cosh(sc)*(sc[1]-sc[0])   # sinh grids, |v|<4.4e6
I=lambda e,p:float(np.sum(on(e,u0,vg,p[0],p[1])*wg)); ss,ws=np.polynomial.legendre.leggauss(160); ss=(ss+1)/2; ws=ws/2; S,V=np.meshgrid(ss,vc,indexing='ij')
for nm,h in (("lumps",hl),("wave ",hw)):
    P=pack(h); mx=lambda es,v:max(abs(on(c,u0,np.array([v]),*x0)[0]) for c in es)
    for v in (-1e4,-1e2,1e2,1e4): print("  %s %+.0e | %.3f | %.4f | %.3e | %.3e | %.3e"%(nm,v,abs(v)*mx(P['h'],v),abs(v)*mx(P['dh'],v),v*v*mx(P['dh'],v),v*v*mx(P['g'],v),v*v*mx(P['H'],v)))
    Dh=-np.sum((on(P['hvv'],u0,vg,*yb)-on(P['hvv'],u0,vg,*x0)-b[0]*on(P['g'][0],u0,vg,*x0)-b[1]*on(P['g'][1],u0,vg,*x0))*wg)
    Pbb=sum(cf*np.sum(np.broadcast_to(L(P['R'][i])((u0+V)/q2,x0[0]+S*b[0],x0[1]+S*b[1],(V-u0)/q2),V.shape)*wc,axis=1) for i,cf in ((0,b[0]**2),(1,2*b[0]*b[1]),(2,b[1]**2)))
    print("  %s: Delta[h_vv] = %+.5f ; Delta[curvature] = 2*int_0^1 (1-s) Phi_AB(x0+sb) b^A b^B ds = %+.5f ; Phi_AB(x0) = %+.4f %+.4f %+.4f ; -Hess D(x0)/2 = %+.4f %+.4f %+.4f"%((nm,Dh,2*float(np.sum(ws*(1-ss)*Pbb)))+tuple(I(c,x0) for c in P['R'])+tuple(-I(c,x0)/2 for c in P['H'])))
```
```
along l(u0,x0):   v | v*max|h| | v*max|dh| | v^2*max|dh| | v^2*|grad_perp h_vv| | v^2*|Hess_perp h_vv|
  lumps -1e+04 | 2.273 | 0.0001 | 1.143e+00 | 1.492e+00 | 2.762e-04
  lumps -1e+02 | 2.267 | 0.0112 | 1.124e+00 | 1.482e+00 | 2.724e-02
  lumps +1e+02 | 2.279 | 0.0116 | 1.164e+00 | 1.503e+00 | 2.803e-02
  lumps +1e+04 | 2.273 | 0.0001 | 1.144e+00 | 1.493e+00 | 2.763e-04
  lumps: Delta[h_vv] = +10.17763 ; Delta[curvature] = 2*int_0^1 (1-s) Phi_AB(x0+sb) b^A b^B ds = +10.17763 ; Phi_AB(x0) = +3.8178 +0.1179 +3.3974 ; -Hess D(x0)/2 = +3.8178 +0.1179 +3.3974
  wave  -1e+04 | 0.428 | 1.2102 | 1.210e+04 | 1.026e-04 | 2.565e-04
  wave  -1e+02 | 0.413 | 1.2301 | 1.230e+02 | 9.240e-03 | 2.291e-02
  wave  +1e+02 | 0.464 | 1.2045 | 1.204e+02 | 1.130e-02 | 2.845e-02
  wave  +1e+04 | 0.428 | 1.2099 | 1.210e+04 | 1.028e-04 | 2.571e-04
  wave : Delta[h_vv] = +0.00000 ; Delta[curvature] = 2*int_0^1 (1-s) Phi_AB(x0+sb) b^A b^B ds = +0.00000 ; Phi_AB(x0) = +0.0000 +0.0000 +0.0000 ; -Hess D(x0)/2 = -0.0000 +0.0000 +0.0000
```

(a) Theorem 1′: PROVED here under (F′a), (F′b), (J), with Δ defined from linearised curvature; per family, ε₀ not uniform in x0; not yet re-audited in this form.
(b) FW candidate: undecided as a theorem — INFERENCE that it is not achronal, because (F′) is argued but not proved for FW's retarded solution (OPEN for FW's stated state class and for the vacuum-polarisation source term) and (J) is an unverifiable assumption about an exact family FW do not construct; nothing found points the other way.
(c) S2 first order unsmeared: Theorem 2 for families satisfying (F′), (J) with integrable E (chronal when Q > 0; integral 0 when Q = 0 and E = K∗I_F with I_F ≥ 0); INFERENCE that FW's solutions are such families; second order undecided.
