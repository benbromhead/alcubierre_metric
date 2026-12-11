# verify-hadamard.md — task #25: adversarial verification of hadamard.md (check (ii), Hadamard states of the FRW counterexamples)

## 0. Verdict
1. **Check (ii) for the exact cosh solution (k=0): PASS. For case B (k=+1): PASS.** Both hold through realisations with massless Dirac fields and the R² coefficient fixed to the required δ (allowed: S1[α,β] is indexed by β). Each rests on inputs that hadamard.md itself flags as INFERENCE (listed in §2 and §5 below); none is contradicted by anything fetched.
2. **One claim of hadamard.md is not established as stated: the three Maxwell entries are not "PROVED-HERE".** Lemma C's last step ("μSC ⇒ Hadamard") does not deliver the Fewster–Pfenning definition that hadamard.md §3 quotes, which needs a □_g-bisolution of Hadamard form. The conformally transported bisolution is a □-bisolution of the *other* metric, and □ on one-forms is not conformally invariant (VERIFIED, §3). The Maxwell entries survive only at field-strength level (INFERENCE). So "Nothing is OPEN" and "All nine entries are Hadamard" overstate: six entries stand, three are downgraded.
3. Consequence: the two "no counterterm" realisations that contain a Maxwell field (cosh with 1 Maxwell + 98 Dirac; case B at δ = −12/73, one Dirac per Maxwell) have check (ii) at INFERENCE level only. The counterexamples themselves do not depend on them.
4. **Point (3) of the spec, the likeliest gap, passes.** The stress tensor of the transported state is the anomaly tensor the FRW equations use, and for k=+1 the Casimir energy of the Einstein-static ground state is already inside frw.md's equation: the anomaly tensor on ℝ×S³ gives ρa⁴ = 6a_an + 3d, which equals the mode-sum Casimir energies 1/240, 17/480, 11/120 for scalar, Dirac, Maxwell with the zeta/point-splitting d (VERIFIED, §4).
5. All quotations in hadamard.md §3 were found verbatim in the fetched sources; four attributions need a qualifier (§1).

Tags: THEOREM = statement in a source fetched this session; VERIFIED = math_python run this session (§6); INFERENCE; OPEN. hadamard.md was not edited.

## 1. Source comparison (all fetched as arXiv PDF → pdftotext this session)
Verbatim matches (whitespace-normalised search of the full text): Pinamonti 0806.0803 Lemma 2.3, Lemma 2.4 and the Radzikowski sentence; Pinamonti 1001.0864 ("satisfy the initial condition on ℑ⁻", "well defined Hadamard state also when the spacetime is asymptotically de Sitter in the past"); Sahlmann–Verch math-ph/0002021 abstract (both sentences); Sahlmann–Verch math-ph/0008029 abstract; Hollands gr-qc/9906076 abstract; Dappiaggi–Siemssen 1106.5575 Cor. 3.5, Prop. 3.10, Def. 4.7, Thm 4.8 (a),(c) and the proof sentence, Prop. 4.10; Fewster–Pfenning gr-qc/0303106 §III C definition, §IV opening, §VI C title; Dappiaggi–Hack–Pinamonti 1009.5179 abstract, Remark ("As the conformal weight of a Dirac field is 3/2"), §4.3 sentence, Thm 4.1, Thm 4.2; DHP 0904.0612 §4.1 sentence. No misquotation found.
Qualifiers the attributions need:
- Sahlmann–Verch Thm 5.1 is conditional and one-sided: "Let ω ∈ P … Suppose that WF(ω₂^{(P)}) = ∅ = WF(ω₂₍P₎) … and suppose also that the symmetric part … or the anti-symmetric part … is smooth at causal separation. Then it holds that WF(ω₂) ⊂ R". P is the set of convex combinations of ground and KMS states; the two-point function must be a bisolution of a wave operator. The paper does not treat the Dirac field as an example (its only mention of Dirac fields is a reference for polarisation sets). hadamard.md §5 already tags this INFERENCE; the table's "S–V Thm 5.1" for Dirac should carry that tag.
- Pinamonti Lemma 2.4 is a push-forward along ψ: (M,g) → (M′,g′). hadamard.md uses the pull-back. This is legitimate because ψ⁻¹: (ψ(M), g′) → (M,g) is itself a CLoc morphism (CLoc: conformal embeddings with open globally hyperbolic image, orientation and time-orientation preserving; 0806.0803 §1.1). hadamard.md does not say this.
- Dappiaggi–Siemssen Prop. 4.10 states that the bulk state induced by the boundary KMS state "is a quasi-free, Hadamard state". That it is the Minkowski thermal state rests on the paragraph before it (for a spacetime with a timelike Killing field the bulk state "is a KMS state with respect to the timelike Killing field"), not on the proposition.
- Dappiaggi–Siemssen's proof of Thm 4.8 does two things: it asserts separately that ω₂^M is a □-bisolution on the physical spacetime, and then concludes from the wave-front set. hadamard.md §2 ("for Maxwell they are the argument used inside the proof of D–S Thm 4.8") carries over only the second.

## 2. Attack on Lemma C, points (1), (2) scalar and Dirac, (4)
- **(1) Restriction: holds.** U open and causally convex in globally hyperbolic (M̂,ĝ) is globally hyperbolic in its own right, and its causal propagator is the restriction of M̂'s (uniqueness of advanced/retarded solutions with supports in J^±). WF(ω̂₂|_{U×U}) = WF(ω̂₂) ∩ T*(U×U) for an open set. A null geodesic of M̂ between two points of U lies in U by causal convexity, so the relation "∼" in the μSC set is the same computed in U or in M̂. Positivity restricts. No gap.
- **(4) Slabs: holds.** η is a time function on Minkowski and on ℝ×S³ and is monotone along causal curves, so a causal curve between two points of I×Σ stays in I×Σ: causally convex. I×ℝ³ and I×S³ with these metrics are globally hyperbolic (each {η = const} is Cauchy). Cosh solution: I = (−π/2h, π/2h). Case B: I of length L < π.
- **(2) Scalar: holds** (Pinamonti Lemmas 2.3–2.4, applied to ψ⁻¹ as in §1).
- **(2) Dirac: holds given two inputs.** With D̸_g(Ω^{w}ψ̂) = Ω^{w′}D̸_ĝψ̂ the transported two-point function is a bisolution of the Dirac equation of (M,g), hence of its spinorial wave operator, the anticommutator is the transported causal propagator (same uniqueness argument as in (1)), and the wave-front set transfers by the covector argument of Lemma C step (3), which is correct (k̂_a = k_a for affinely parametrised null geodesics of conformal metrics; this is also the content of Pinamonti's proof of Lemma 2.4). Inputs: (i) the operator identity; for flat FRW ↔ Minkowski it is fetched as a statement (THEOREM DHP 1009.5179 Remark: "the factor a^{3/2} in Γ_D transforms the massive Dirac field in (M, g_FRW) into a Dirac field in Minkowski spacetime with mass am"), for closed FRW ↔ ℝ×S³ it is unfetched (INFERENCE); (ii) Sahlmann–Verch Thm 5.1 covering the Dirac vacuum, KMS and Einstein-static ground states (INFERENCE, see §1).

## 3. Attack on Lemma C, point (2) Maxwell: gap
- Definition used by hadamard.md (THEOREM Fewster–Pfenning §III C): "A state ω on A(M,g) is Hadamard if there exists a Hadamard form □-bisolution W such that ω([A](f₁)[A](f₂)) = W(f₁,f₂) for all f_i ∈ Ω¹₀(M) with δf_i = 0." Dappiaggi–Siemssen after Def. 4.7 use the same structure ("a □-bisolution Λ₂ which is of Hadamard form").
- Lemma C transports the base bisolution Ŵ (a □_ĝ-bisolution on Minkowski or ℝ×S³) with weight 0 and claims Hadamard from the wave-front set. For that the transported W must be a □_g-bisolution. Only the Maxwell operator δd is conformally invariant on weight-0 one-forms (D–S Cor. 3.5); dδ is not.
- VERIFIED (§6b): for g = a(η)²η and A = ε e^{ik·x}, k null, any ε: □_ηA = 0; ∇^μF_μν scales exactly by a⁻²; but □_gA = (−2[ε₀(aa″ − 3a′²) + iε₁ωaa′]/a⁴, −2iε₀ωa′/a³, 0, 0) ≠ 0 unless a′ = 0 or ε₀ = ε₁ = 0. So a covariant-gauge Minkowski bisolution, transported, is not a □_g-bisolution. Lemma C step (4) is therefore incomplete for Maxwell; "PROVED-HERE" does not hold for entries (a), (b), (c)-Maxwell.
- What does survive: on co-closed test forms the transported two-point function is a state with the right commutator, and its wave-front set is as claimed. By Fewster–Pfenning Remark (c) the physically relevant object is the field-strength two-point function ω(F(f₁)F(f₂)); F = dA is conformally invariant and obeys a wave equation in every metric (dF = 0 = δF), so the Sahlmann–Verch equivalence would apply to it. This is my INFERENCE, not a fetched theorem, and it is weaker than the quoted definition.
- Likely repair (not done): exhibit a □_g-bisolution of Hadamard form agreeing with the state on co-closed forms, e.g. from transverse, A_η = 0 modes, which are annihilated by both □_η and □_g (VERIFIED, §6b last line), following Fewster–Pfenning §IV C on the ultrastatic side. OPEN.

## 4. Attack on point (3): is the transported state the one the FRW equations assume?
- k=0, vacuum. THEOREM Urban–Olum 0910.5925 eq. (28), conformally coupled scalar, initial spacetime Minkowski: `T̄^a_b = Ω⁻⁴T^a_b − 2βH̄^a_b − (γ/6)Ī^a_b`, β = −1/5760π², γ = −2β; "The constants are dependent on the spin of the field". With T = 0 this is the anomaly tensor of frw.md/verify-exact.md (verify-exact.md (i) shows eq. (6) of 2110.01104 equals −2β_UO H̄ − (γ/6)Ī). VERIFIED (§6a): Urban–Olum's constants equal α_A = d and β_A = 2a_an with the scalar values of HHR hep-th/0010232 eqs. (2.6), (2.8). THEOREM Herzog–Huang 1301.5002 (abstract; Introduction; section "Stress Tensor and Conformal Anomaly"): for any CFT "we determine the vacuum stress tensors of arbitrary even dimensional conformal field theories in Weyl flat backgrounds" from the a-anomaly, where "we normalize the stress tensor in the flat spacetime to be zero", in a scheme without □R; "a □R in the trace can be eliminated by adding an R² term to the effective action". So for Dirac and Maxwell the a-part is THEOREM and the d-part is the R² ambiguity.
- k=0, thermal (case (c)): the Ω⁻⁴T^a_b term of the same law is the a⁻⁴ radiation term of the cosh solution. Consistent.
- k=+1, case B. The worry: the Einstein-static ground state has a Casimir energy; does frw.md's equation contain it, or is a radiation-like term c_r/a⁴ missing? VERIFIED (§6a): frw.md's tensor −2a_an⁽³⁾H_ab + (d/6)A_ab evaluated on ℝ×S³(a) is traceless with p = ρ/3 and ρa⁴ = 6a_an + 3d. With HHR's zeta/point-splitting coefficients, E·a = 2π²ρa⁴ = 1/240 (scalar), 17/480 (Dirac), 11/120 (Maxwell). THEOREM Aharony et al. hep-th/0310285 §4.3, eqs. (4.26)–(4.31) and footnote 30: mode-sum Casimir energies on the unit S³ are 11/120 (vector), 1/240 (conformally coupled scalar), 17/960 (Weyl spinor; ×2 for Dirac). They agree for all three spins. So the Casimir energy is exactly the k²/a⁴ part of frw.md's ρ = 6a_an X² + 3dY, and no extra term is missing.
- The a-part alone gives 1/480 for the scalar; THEOREM Herzog–Huang (section "Holography and Discussion"): their result "would imply then that ε₄ = 1/480L, but naive zeta-function regularization yields instead ε₄ = 1/240L. The discrepancy can be resolved either by including a □R term in the trace … or by adding an R² counter-term". This is the same bookkeeping: changing δ by an R² counterterm shifts the static energy by 3Δd/a⁴, which is the βB_ab ambiguity of statement.md, not an error.
- Bookkeeping note: with the dimensional-regularisation coefficient (+12) Maxwell would give E·a = 37/240 ≠ 11/120 (VERIFIED). The "38 Dirac per Maxwell (dim. reg.)" instance of verify-exact.md is therefore the point-split theory plus a specific R² counterterm, not a no-counterterm instance.
- Remaining INFERENCE in point (3): for Dirac and Maxwell the full law (point-split tensor with exactly HHR's d) between two conformally flat spacetimes is fetched only in pieces (Herzog–Huang a-part, HHR's d values "given by zeta-function regularization or point-splitting"); the ℝ×S³ check confirms it at the static point for all three spins. That the Einstein-static ground state is the conformal image of the Minkowski vacuum is implicit in Herzog–Huang's normalisation and consistent with the check; not separately fetched.

## 5. Per-entry status after this check
| | conformally coupled scalar | massless Dirac | Maxwell |
|---|---|---|---|
| (a) k=0 vacuum | stands (THEOREM) | stands; inputs: S–V covers Dirac (INFERENCE), conformal covariance (THEOREM as a statement, DHP Remark) | **not established** at potential level; field-strength level INFERENCE |
| (b) k=+1 vacuum | stands; input: ground state exists on ℝ×S³ (INFERENCE) | stands; inputs: S–V covers Dirac, conformal covariance ℝ×S³ ↔ closed FRW unfetched, no zero modes on S³ (all INFERENCE) | **not established**; base state is THEOREM (Fewster–Pfenning §IV), transfer is the gap |
| (c) k=0 thermal | stands | stands; same inputs as (a) | **not established**; same gap |
- Exact cosh solution (δ = 1/2): Maxwell-free realisation = Dirac fields (natural δ = 6/11) with the R² coefficient shifted to δ = 1/2 and classical or thermal radiation: entries (a)/(c)-Dirac. With conformally coupled scalars it is THEOREM-level but outside statement.md's S1 field class.
- Case B (−1/4 < δ < 0): Dirac fields with the R² coefficient shifted into the window: entry (b)-Dirac.
- A possible theorem-level route for the Dirac entries, not checked: Hollands gr-qc/9906076 Thm VI.1 ("The adiabatic states are Hadamard"), Robertson–Walker spacetimes with κ = +1, 0, −1, if the massless conformal vacuum is an adiabatic state of infinite order in his sense (OPEN).

## 6. Scripts and outputs (math_python, run as printed, then deleted from /tmp)
(a) Einstein static universe in its own chart; anomaly tensor; Casimir comparison; Urban–Olum coefficients.
```python
import sympy as sp
t,chi,th,ph,A,D=sp.symbols('t chi theta phi a_an d'); a=sp.symbols('a',positive=True); x=[t,chi,th,ph]; n=range(4); S=sp.simplify
g=sp.diag(-1,a**2,a**2*sp.sin(chi)**2,a**2*sp.sin(chi)**2*sp.sin(th)**2); gi=g.inv()
Ga=[[[sum(gi[i,l]*(sp.diff(g[l,j],x[m])+sp.diff(g[l,m],x[j])-sp.diff(g[j,m],x[l])) for l in n)/2 for m in n] for j in n] for i in n]
Rm=lambda i,j,m,q: sp.diff(Ga[i][j][q],x[m])-sp.diff(Ga[i][j][m],x[q])+sum(Ga[i][m][l]*Ga[l][j][q]-Ga[i][q][l]*Ga[l][j][m] for l in n)
Ric=sp.Matrix(4,4,lambda j,q:S(sum(Rm(i,j,i,q) for i in n))); R=S((gi*Ric).trace()); Ric2=S((gi*Ric*gi*Ric).trace())
H3=Ric*gi*Ric-sp.Rational(2,3)*R*Ric-Ric2/2*g+R**2/4*g; A1=2*R*Ric-R**2/2*g          # R constant: derivative terms of A_ab vanish
T=S(-2*A*H3+D/6*A1); rho=S(T[0,0]); p=S(T[1,1]/g[1,1])
print('ESU: R =',R,'| rho*a^4 =',S(rho*a**4),'| p/rho =',S(p/rho),'| trace =',S((gi*T).trace()),'| isotropic:',S(T[2,2]/g[2,2]-p)==0 and S(T[3,3]/g[3,3]-p)==0)
E=lambda NS,NF,NV,c: S((rho*2*sp.pi**2*a**3*a).subs({A:sp.Rational(NS+11*NF+62*NV,360)/(16*sp.pi**2),D:sp.Rational(NS+6*NF+c*NV,180)/(16*sp.pi**2)}))
print('E*a from anomaly tensor, HHR zeta/point-splitting d: scalar',E(1,0,0,-18),'(mode sum 1/240) | Dirac',E(0,1,0,-18),'(2 Weyl: 17/480) | Maxwell',E(0,0,1,-18),'(11/120)')
print('Maxwell with dim.-reg. d (+12):',E(0,0,1,12),'| a-part alone (Herzog-Huang 3a_4/4), scalar:',S((6*A*2*sp.pi**2).subs(A,sp.Rational(1,360)/(16*sp.pi**2))))
print('scalar: alpha_A=d, beta_A=2a_an vs Urban-Olum gamma=-2beta, -2beta with beta=-1/(5760 pi^2):',S(sp.Rational(1,180)/(16*sp.pi**2)-2/(5760*sp.pi**2)),S(2*sp.Rational(1,360)/(16*sp.pi**2)-2/(5760*sp.pi**2)))
```
```
ESU: R = 6/a**2 | rho*a^4 = 6*a_an + 3*d | p/rho = 1/3 | trace = 0 | isotropic: True
E*a from anomaly tensor, HHR zeta/point-splitting d: scalar 1/240 (mode sum 1/240) | Dirac 17/480 (2 Weyl: 17/480) | Maxwell 11/120 (11/120)
Maxwell with dim.-reg. d (+12): 37/240 | a-part alone (Herzog-Huang 3a_4/4), scalar: 1/480
scalar: alpha_A=d, beta_A=2a_an vs Urban-Olum gamma=-2beta, -2beta with beta=-1/(5760 pi^2): 0 0
```
(b) One-form wave operator under a conformal change, g = a(η)²η, A = ε e^{i(−ωη+ωx)}.
```python
import sympy as sp
e,x,y,z,w=sp.symbols('eta x y z omega',real=True); a=sp.Function('a')(e); X=[e,x,y,z]; n=range(4); S=sp.simplify
eta=sp.diag(-1,1,1,1); eps=sp.symbols('e0:4'); kv=[-w,w,0,0]
def boxdR(scale,Acomp):   # nabla^mu F_mu nu (Maxwell part) and nabla_nu nabla^mu A_mu (gauge part); their sum is -(d delta + delta d)A
    g=scale**2*eta; gi=g.inv(); sq=scale**4
    F=sp.Matrix(4,4,lambda m,v:sp.diff(Acomp[v],X[m])-sp.diff(Acomp[m],X[v])); Fu=gi*F*gi
    Max=[S(sum(g[v,s]*sum(sp.diff(sq*Fu[m,s],X[m]) for m in n)/sq for s in n)) for v in n]
    div=sum(sp.diff(sq*sum(gi[m,s]*Acomp[s] for s in n),X[m]) for m in n)/sq
    return Max,[S(sp.diff(div,X[v])) for v in n]
ph=sp.exp(sp.I*(kv[0]*e+kv[1]*x)); Acomp=[eps[i]*ph for i in n]
M1,G1=boxdR(sp.Integer(1),Acomp); Ma,Ga=boxdR(a,Acomp)
print('Minkowski: box A =',[S((M1[v]+G1[v])/ph) for v in n])
print('FRW a(eta): Maxwell part - a^-2 * flat Maxwell part =',[S((Ma[v]-M1[v]/a**2)/ph) for v in n])
print('FRW a(eta): box_g A / phase =',[sp.factor(S((Ma[v]+Ga[v])/ph)) for v in n])
tr=[0,0,eps[2],eps[3]]; Mt,Gt=boxdR(a,[tr[i]*ph for i in n]); print('transverse, A_eta=0 polarisation: box_g A =',[S((Mt[v]+Gt[v])/ph) for v in n])
```
```
Minkowski: box A = [0, 0, 0, 0]
FRW a(eta): Maxwell part - a^-2 * flat Maxwell part = [0, 0, 0, 0]
FRW a(eta): box_g A / phase = [-2*(e0*a(eta)*Derivative(a(eta), (eta, 2)) - 3*e0*Derivative(a(eta), eta)**2 + I*e1*omega*a(eta)*Derivative(a(eta), eta))/a(eta)**4, -2*I*e0*omega*Derivative(a(eta), eta)/a(eta)**3, 0, 0]
transverse, A_eta=0 polarisation: box_g A = [0, 0, 0, 0]
```
Not done: no independent proof of the Dirac conformal identity; Hadamard property of the Dirac states not derived from Hollands; Radzikowski 1996, Brown–Cassidy and Bunch–Davies (pre-arXiv) not fetched.

Exact cosh solution (k=0), check (ii): PASS for Dirac content with the R² coefficient set to δ = 1/2 (radiation classical or thermal), on one INFERENCE input (Sahlmann–Verch Thm 5.1 covering the Dirac field) and one identity fetched only as a statement (conformal covariance of the Dirac field on flat FRW); INFERENCE only for content that includes a Maxwell field.
Case B (k=+1), check (ii): PASS for Dirac content with the R² coefficient set inside −1/4 < δ < 0, on three INFERENCE inputs (Sahlmann–Verch covering the Dirac field; conformal covariance ℝ×S³ ↔ closed FRW; a ground state on ℝ×S³); INFERENCE only for the δ = −12/73 Dirac+Maxwell instance. The Casimir energy is accounted for.
