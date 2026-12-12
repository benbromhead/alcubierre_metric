# A02 · Independent physical-relevance review

**Agent verdict: HOLD for revision and human QFT-on-curved-spacetime review before submission.** The exact local-law implication in §§2–6 survives my checks. It is not an order-reduced semiclassical counterexample. The residual admits a stronger classical interpretation than the draft gives, but the quantum sector and validity of keeping the short-scale mode still need independent justification. No priority conclusion.

## 1. Revision and evidence

- [Draft](small-curvature.md), 23,942 bytes, SHA-256 `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7`; [original agent review](small-curvature.review.md) `74a801efbeacf2d160477b48be8fac4b521048104e7bef0c3cdc523a578af03e`, same target. [Public paper directory at 09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers) lists both. No subsequent A02 paper revision in the path history inspected. [Register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 40–81, 100, 109, 399–417. S items from that register; the underlying six-draft report was not among the available papers. The register's A02a is analysis, not a revision.
- Read-only `anec-wgh-full` status: locked `Challenge.lean` `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` (intact), submitted `src/Main.lean` `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907`. Rehashed the displayed challenge without line numbers, with final LF, and the ledger proof text. Both match both receipts. UTC 2026-12-12: project 04:17:43 → submission 180 at 04:19:06 → plain 139 at 04:21:19 → paranoid 140 at 04:27:10, each comparator accepted/exit 0; root audit `propext`, `Classical.choice`, `Quot.sound`. Lean `v4.35.0`, declared Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Manifest and comparator configuration inaccessible via status; no resolved transitive pins verified. Public recursive index returned 403; §8 gives no public replay bundle. **Internal only, not independently replayable here.** No proof job run.
- `Challenge.lean` 19–64 matches curvature and both signs; 104–134, 158–191, 199–221 require all real affine parameters, achronality, integrability of the **total**, smooth conserved tensors, all null directions, the conformal chart and field equation, not a state or matter evolution. Lines 228–236, 242–260, 271–272 and `Main.lean` 4509–4572: for each allowed triple a counterexample, not one geometry for all tolerances; real eigenpairs, chart-time endpoints, not every ray complete. No derivative, extension, WEC or quantum claim in that root.

## 2. Physical test and prior work

Use the draft's notation except as disambiguated below. Reserve separate symbols in the paper too (notably §2's two uses of $\lambda$, §3's $r$ versus §4's graph variable).

| Symbol | Meaning |
|---|---|
| $m,d,U$ | $\|a\|, b/m, e^{-2W}$ respectively; $m$ is a length squared |
| $F_*,\lambda_{\rm aff},\lambda_R$ | supremum of the pulse variable, affine parameter of §6, Ricci eigenvalue |
| $X,Y$ | residual $G-T^Q$, its coefficient of $\eta$ before chart pullback |
| $\mathcal F,Z$ | $1-aR/3$ for the $R^2$ sector, $1-(a+2b)R/3$ in the null contraction |

**Signs and species.** Contracting §2 gives $\operatorname{tr}T^Q=a\Box R-bE_4/2$ since $E_4/2=R^2/3-R_{ab}R^{ab}$ here. [1, §I, Condition 1 and pp. 2–3](https://arxiv.org/pdf/0705.3193) requires a self-consistent full stress and discusses sub-Planckian curvature. [3, (28)–(35), (37)–(39), §V](https://arxiv.org/pdf/0910.5925) has the same conformal Ricci sign, $H=-H^{(3)}, I=H^{(1)}$, so the scalar vacuum term gives $a=b=8\pi\ell_P^2/(2880\pi^2)>0$, **outside** A02. Its Gaussian example is prescribed, not an on-shell residual test. Their removal of the integrated Hessian does not remove it pointwise. [4, (22) and following paragraph](https://arxiv.org/pdf/1002.4689) needs an actual state and classical source.

With light speed one, $\ell_P^2=\hbar G_N$, count real conformal scalars, Dirac fermions, vectors by $(N_s,N_f,N_v)$. In [7, (2.2)–(2.11)](https://arxiv.org/pdf/hep-th/0010232), positive sphere curvature, matching **trace coefficients** gives

$$
(a,b)=\frac{\ell_P^2}{360\pi}(N_s+6N_f+\nu N_v,\ N_s+11N_f+62N_v)+(\Delta a,0),
$$

$\nu=-18$ point splitting/zeta or $+12$ dimensional in that reference. Define the finite shift by adding $+\hbar\chi H^{(1)}$ to physical stress, hence $\Delta a=-48\pi\ell_P^2\chi$; [2, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052) gives exactly this tensor freedom; [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) writes a $+12\alpha$ trace shift in its convention. Fix the net gravitational coupling, not just a scheme label. For $N$ vectors alone, $-18$, zero shift, $d=31/9$, $\sqrt m=0.12616\sqrt N\,\ell_P$ (first exceeds $\ell_P$ at 63); $+12$ misses the sign. This does not identify a vacuum stress, validate a species cutoff or control omitted terms.

**Mass and reduction.** $ (\Box-1/m)R=(\operatorname{tr}X-bE_4/2)/m$. The leading pulse is the homogeneous positive-mass-squared mode, independent of $u$, with *spatial* exponential, not evidence of a tachyon or of a quantized massive matter field. Moving $H^{(1)}$ left gives $f(R)=R-aR^2/6$, not pure metric $f(R)$ gravity when $b\ne0$. [9, (10), (25)–(26) and following identity](https://arxiv.org/pdf/gr-qc/9503020) distinguishes matter from total energy and uses positive $f_R$; the $H^{(3)}$ term prevents transferring that argument using $X$ alone. [10, §2 after (2.9), §3.1 (3.5)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) replaces higher derivatives using lower-order equations for perturbatively expandable solutions. Here $X=O(\varepsilon^2)$ at fixed points, yet $a\Box R$ cancels $R$ at first order. Reduction around sourceless linear GR loses that balance. Small $\varepsilon$ is not the derivative expansion. [2, §I around (1.10)–(1.12), Table I](https://arxiv.org/pdf/gr-qc/9602052) also uses long wavelengths, transverse smearing and restrictions on incoming radiation at second order; this single-line result does not contradict it.

**Joint test.** In the orthonormal conformal Cartesian frame require §2 and, for example, $\sqrt m|\nabla_{e_x}R|\le0.1|R|$, $m|(\nabla^2R)_{xx}^{\rm orth}|\le0.01|R|$ everywhere (zero RHS requires zero numerator). Even these necessary components for a ten-scale relative test fail for **every** nonzero amplitude: at $s=0$, $x\to-\infty$, both ratios tend to one by $r=-6F+O(F^2)$ and §7. Absolute fixed-order component bounds can instead be made small by shrinking amplitude, since $e^x<2$ on the active region and every fixed pulse jet is bounded. Replacing $e^x$ by $e^{kx}$ gives leading $X_{nn}=-2(1-k^2)(k^2-2\delta^2)F$ at $s=0$ for $n=\delta\partial_s+(2\delta)^{-1}\partial_u+\partial_x$. Choose $0<\delta<k/\sqrt2$ for $0<k<1$, or $\delta>k/\sqrt2$ for $k>1$. This excludes those stretches, not general slowly varying solutions.

## 3. Residual, geometry and quantitative example (analytical, not Lean)

**Residual realization.** Retain all metric terms of §3.2: $X=Pp^2+QL\,ds^2+Y\eta$ (squares denote symmetric tensor squares). $Y$ depends only on $F$ since all contracted $ds$ terms vanish. Conservation in the $x$ component reads $D(P+Y)+2A(P+Y)-A(P+4Y)=0$, so

$$D[U(P+Y)]=-3UAP,\qquad P+Y<0\quad(F>0)$$

by the flat limit and §3.3. Thus in normalized gravitational units set $\varphi(F)=\int_0^F\sqrt{P(v)}\,dv/v$, $V(\varphi(F))=-U(Y+P/2)/m$. The canonical minimally coupled scalar contributes precisely $Pp^2+Y\eta$, with $V>0$ inside. $\sqrt P/F$ extends smoothly and positively to zero; the potential is single-valued and smooth on the field range, with $V=\varphi^2/(2m)+O(\varphi^3)$. The remaining $QL\,ds^2$ is positive null dust, smooth by flatness at the edges, separately conserved since $ds$ is null exact and its raised vector is divergence-free along $u$ with $u$-independent density. Scalar conservation gives the Klein–Gordon equation wherever $F>0$ ($\partial_x\varphi\ne0$), and $V'(0)=0$ covers the exterior. This is an engineered classical representation, **not** a realization of $T^Q$ or a property required by the certificate.

| Tensor on $V$ | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | fails | fails | fails | fails |
| $T^Q$ | fails | fails | fails | fails |
| $X$ | yes | yes | yes | fails |

The negative total average forces both first rows to fail NEC somewhere since $X_{kk}\ge0$; each other condition implies NEC by a null limit. For $X$, the scalar with nonnegative potential and dust each obey DEC (in the spacelike-gradient frame scalar density $|d\varphi|^2/2+V$ dominates all pressure magnitudes). For SEC take a unit timelike vector with $p(v)=0$ and $ds(v)$ arbitrarily small by boosting toward $\partial_u$; the trace-reversed value $-V+QL\,ds(v)^2$ becomes negative.

**Cut and extension.** $\Delta(0,0)=2H(0,e^{-2}/6)\simeq0.0112146$ in coordinate $u$ (not proper length); $\Delta\to0$ as $x\uparrow\log2$ in the pulse. The complete sheet is $u=0,x<\log2$ with arbitrary $y$ by bounded $u,w$ and both tail limits. Monotone gaps give causal convexity; $u$ strictly increases on future timelike curves even in the extension. The inclusion has proper open image, not a proper map (closed ambient segment from the axis to the missing upper graph). Finite $\partial_u$ intervals disprove chart null completeness. On all Minkowski coordinates $w\ge0$ gives infinite affine length both ways on every flat null line; hence no further smooth connected Lorentzian extension of **that ambient metric**: null completeness keeps each null segment starting inside in the image by uniqueness, and finite broken null segments connect a connected manifold locally and hence globally (choose a local basis of null fields, compose short geodesic steps and apply the inverse function theorem).

But at $s=0$ the extension reaches $C=0$ by continuity. Substituting $B=A^2$, $F=2A-A^2$, $1<A<2$ into §3.2 gives $P=2UA(2A^3-12A^2+15A-6)<0$ (cubic decreases from $-1$). The null vector above gives $P-2Q\delta^2<0$ for small $\delta$. The cut is sufficient, not the sign threshold. This excludes any full continuation keeping this formula, not other extensions. [5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) treats geometric null convergence, not $X$; the cut flat base is incomplete. [6, §II A–C, (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297) needs null convergence, a causally isolated tube with finite specified derivative bounds, and a minimally coupled Hadamard field, and excludes uniform negative convergence throughout it. No open tube of complete rays here.

**Fixed-parameter optimum, not a sampled maximum.** Take $d=31/9$, $c=0.01$, §3 midpoint $\gamma=151/216$. On $0<F\le10^{-3}$, $A,B,C>0$, $A,B,C\le1.003F$, $DB\le1.006F$, $e^{2W}-1\le2.01F$. Put $N_0=B+A^2$. Substitution gives

$$Q/(2U)=DB-2(d-1)AB-Ae^{2W}<0,$$
$$P/(2U)=D^2N_0-6A DN_0+6A^2 N_0-2dCA^2-Ce^{2W}>0.$$

Indeed $DB-A=6\gamma F^2<2(d-1)F^2$; for $P$, $D^2N_0-C\ge12\gamma F^2$, $DN_0\le1.009F$, and $12\gamma-6(1.003)(1.009)-2d(1.003)^3/1000-2.01(1.003)>0$. The Ricci eigenvalues times $m$ are $-3UB,-UJ$ (nilpotent part on the latter space). Thus $3dUB$ dominates $dUJ$ and $6UN_0$, and increases strictly ($DB>2AB$). Since every $0<F<F_*=2\varepsilon/e$ occurs, the unique $z\in(0,10^{-3})$ solving $3dUB=0.01$ gives the exact largest allowed $\varepsilon=ez/2$, even against larger disconnected windows. It also maximizes the negative magnitude at §6 normalization: the integrand magnitude is proportional to $UA^2$ and $D(UA^2)=2UAC>0$. §5 gives at most $9.71\,10^{-7}$ using $M\ge1$, over 1,350 times smaller. Numerical values below are approximations. $\inf\mathcal F=1-2U(z)N_0(z)$ by monotonicity, not attained; $\min Z=1$ in the flat exterior. For $N$ vectors, $\sup\ell_P^2|R|\simeq0.3652/N$, $\sup\ell_P^2|\lambda_R|\simeq0.1824/N$, not automatically deep semiclassical. The extension exceeds the spectral cut already just above $z$.

## 4. Attached independent check

Command: `python3 check.py` with the following complete block as `check.py` (Python standard library; executed in isolated Python eval). Assumptions: §3 conformal Ricci and scalar Hessian identities, $m=1$, $s=0$, $(s,u,x,y)$ order, $L=-2$. Rebuilds both full tensors including trace terms, not a coordinate-to-Riemann derivation. Bisection, midpoint quadrature and two null tests are numerical diagnostics, not enclosures or a Lean certificate.

```python
from math import exp, e, pi, sqrt
D=31/9; g=1/8+D/6
def profile(t):
    A=t+2*g*t*t; B=t+4*g*t*t; U=exp(-2*(t+g*t*t))
    return A,B,U
lo,hi=0.0,0.001
for _ in range(55):
    z=(lo+hi)/2; A,B,U=profile(z)
    if 3*D*B*U<0.01: lo=z
    else: hi=z
am=e*z/2; R=6*U*(B+A*A)
print('cap,epsilon,scalar,min fR,domain',*(f'{v:.10g}' for v in (z,am,R,1-R/3,2*(exp(-2)/6)*2/(2*exp(-2)/6+4+sqrt(16+(exp(-2)/6)**2)))))
for n in (1000,2000):
    total=0
    for j in range(n):
        s=(j+0.5)/n; v=1-s*s
        A,B,U=profile(am*exp(-1/v)); total+=U*(A*2*s/v**2)**2
    print(n,format(-4*total/n,'.10g'))
print('scale',sqrt(1/(20*pi)),1/(360*pi),1/(20*pi),.01/(62/(360*pi)))

def tensor(t):
    A,B,U=profile(t); J=B+2*A*A; N=B+A*A
    DB=t+8*g*t*t; DN=DB+2*A*B; DDN=t+16*g*t*t+2*(B*B+A*DB)
    r=-6*U*N; r1=-6*U*(DN-2*A*N); r2=-6*U*(DDN-4*A*DN+(4*A*A-2*B)*N)
    I=range(4); E=[[0,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]]
    def M(fn):return [[fn(i,j) for j in I] for i in I]
    def tr(T):return U*sum(E[i][j]*T[i][j] for i in I for j in I)
    R=M(lambda i,j:4*A*(i==j==0)-2*(B-A*A)*(i==j==2)-J*E[i][j])
    H=M(lambda i,j:-2*r1*(i==j==0)+(r2-2*A*r1)*(i==j==2)+E[i][j]*A*r1)
    K=M(lambda i,j:U*sum(R[i][k]*E[k][l]*R[l][j] for k in I for l in I))
    box=tr(H); rr=tr(K)
    X=M(lambda i,j:R[i][j]-r*E[i][j]/(2*U)-(2*H[i][j]+(-2*box+r*r/2)*E[i][j]/U-2*r*R[i][j])/6+D*(K[i][j]-2*r*R[i][j]/3+(-rr/2+r*r/4)*E[i][j]/U))
    P=X[2][2]-X[3][3]; Q=-X[0][0]/2; Y=X[3][3]
    print(*(f'{v:.8g}' for v in (t,P,Q,Y,P+Y,P-.02*Q)))
lo,hi=.01,1.
for _ in range(55):
    t=(lo+hi)/2; A,B,U=profile(t)
    if B>A*A: lo=t
    else: hi=t
tensor(.0009);tensor(t)
```

Observed (last two rows: $F,P,Q,Y,P+Y,X_{nn}$ for $\delta=0.1$):

```text
cap,epsilon,scalar,min fR,domain 0.0009670018348 0.001314291758 0.005812066473 0.9980626445 0.01121461226
1000 -1.415242232e-06
2000 -1.415242232e-06
scale 0.126156626101008 0.0008841941282883074 0.015915494309189534 0.18241505730521382
0.0009 8.664908e-06 -4.3960413e-06 -8.672732e-06 -7.8239622e-09 8.7528288e-06
0.74105521 -1.2140702 -5.7545367 16.608035 15.393965 -1.0989795
```

## 5. Request dispositions on the unchanged digest

Analytical answers here do not close manuscript changes.

| ID | Disposition |
|---|---|
| R1 / R11c | Open, §8. Publish statement first, proof, resolved manifest, comparator configuration, receipts, commands and ordered revisions. See §1 above. |
| R2 / R11a | Open, §§2,7 and abstract. Add the sign, scheme and species dictionary and a numerical regime including the relative derivative and coupling floor. |
| R3 | This pulse fails the joint relative test; general question open. Preserve the amplitude-only root. |
| R4 / R11b | Open. Abstract already says extendible and mentions graphs; explicitly name the proper open image and complete sheet. Replace ambiguous “proper smooth isometric extension”; include the failed ambient null test. Other inextendible witnesses not excluded. |
| R5 | Open. Replace “classical” as an inference with “residual” unless the field construction is supplied. Include all three rows above. |
| R6 | Not applicable: no spherical chart here. |
| R7 / S10a | Keep separate from the FRW synthesis: transverse growth, all-direction residual and causal pinching are independent obligations. Use one shared notation/template and numbered references; do not count this as an FRW sign cell. |
| R8 | Open, human specialist required. |
| R9 | Pass on topic separation: title/abstract do not infer propulsion or an Alcubierre result. |
| S02a | Width, sheet and explicit failure checked above; not an exact sign-transition location. |
| S02b | Massive geometric mode and order reduction distinguished above; no massive quantum state follows. |
| S02c | Exact implicit optimum for one fixed pair/threshold above; numerical integral only, no universal optimum. |
| S02d | For $a<0$, simultaneous leading signs require $1/4\le\gamma\le d/3$; at equality $d=3/4$, §3's quadratic profile gives $P=-30F^3+O(F^4)$ by the formula above. For $a\ge0$ the linear factor $1+a k_{\rm phys}^2$ cannot vanish for a real transverse exponential; a null direction with positive pulse Hessian defeats NEC. Other profiles, sign sectors and global smallness beyond this ansatz are not classified by A02. |
| S10b,c | Physical dictionary and open cells needed; retain P05 separately. Present as a mathematical model theorem, not replayable methodology or validated quantum matter. |
| S11a | Unchecked, no inference from abstracts: [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) and [Anderson](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) PDF access 401, alternate Anderson copy unreachable; [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) full text unavailable. These cosmology comparisons are not premises of A02. |
| S11b | Partial: [Simon 1990](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.41.3720) and [1991](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.43.3308) inaccessible (401). Parker–Simon [10] and Jordan-frame comparison [9] above. Hawking–Hertog–Reall [7, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232) continues the four-sphere to closed de Sitter, not this cut or pulse. |
| S12a | Physical report and calculation here; the original same-digest review did not attach runnable code. Require separate same-digest correctness evidence. |
| S12b | Partial: chronology and sampled tensor reduction here. Archive an independent general metric-to-tensor check with the replay materials. |
| S12c | Individual dispositions above; no automated sign-off. |

**New request A02-P1.** If adopting the scalar plus dust interpretation, give the conservation identity, smooth edge and field-range argument and potential explicitly, and separately test the quantum state, renormalized coefficients and approximation regime. Neither the scalar mass in the trace nor a field-count match suffices.
