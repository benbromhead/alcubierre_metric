# A08e — physical relevance review

**Role:** independent agent, physical interpretation and prior art. **Verdict: retain as a mathematical companion; hold external submission.** The real-line result at $c\le3/11$ and the local projection agree. A complete spacetime need not supply the required complete variable-$q$ geodesic in one chart. This is not a result about a realized quantum source, order-reduced dynamics or general achronal ANEC. Public replay and a human QFT-on-curved-spacetime specialist remain required. No priority assessment.

## Evidence and scope

SHA-256 of the actual [draft](lorentz-jet-rigidity.md), 10,157 bytes: `02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10`. Same revision as the [first report](lorentz-jet-rigidity.review.md) (`347fde697cc2705594c8086a91fc25e7cd0e62d716166d1fc5de9ecf871ea6c9`). [Ledger](../../DISCOVERIES.md) lines 44–89, 229–241: `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`. [Flat companion](flat-frw-rigidity.md) §§1,3: `8ad66b1d39e2dabdf6b90a83b8cf7c2b434f8caa4fcba7aa1a874e7dbdb5a50d`. The cited `r2/small6.md` and `r2/audit-G.md` were not available here; their digests, board history and earlier plane provenance are not independently authenticated.

**R1 — open, internal-only, not publicly replayable.** Read `proof_status` for `anec-small-lorentz`, including the root and numbered files. Reconstructed UTF-8/LF hashes in order:

1. Frozen `Challenge.lean` `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`, intact. Definitions 9–18 and statement 36–56 match Main 9–18 and 215–235. All five derivative laws, strict positivity, three spectral/scalar tests and pointwise $N\ge0$ are hypotheses on all real arguments. Clause 2 checks just three claims, not everything implied by the source comment at 34–35. §1 gets this right.
2. Root `LorentzClass.lorentz_class_rigid`, submission 183, `src/Main.lean` and stored code `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6`; zero errors/sorries, `propext`, `Classical.choice`, `Quot.sound`. Then 144 plain → 145 paranoid, both accepted, exit 0, same two hashes. The `sorry` is Challenge:57, not the solution. Both tails warn of Mathlib revision drift.
3. Current `leanprover/lean4:v4.35.0`, `lakefile.toml:9–12` requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; that is not proof of the resolved tree. Status denied `lake-manifest.json` and `comparator.json`. No public package linked for these bytes, resolved transitive pins, comparator version/config, logs, ordered revisions and replay instructions. Supply them, challenge first. No new verification run.

## Physical bridge and failure modes

| Symbol here | Meaning and units, $c_{\rm light}=\hbar=1$ |
|---|---|
| $q,Q,\ell$ | Minkowski norm squared, its pullback, normalized affine variable; length squared |
| $p,p_j$ | dimensionless inverse conformal factor, its $q$-jets of dimension length$^{-2j}$ |
| $m,X,R,u,v$ | draft (1), length$^{-2}$; $X$ is **not** the cosmology Friedmann invariant |
| $\alpha,\beta,c$ | two length-squared coefficients; dimensionless bound |
| $f,F$ | $1-\alpha R/3$, $f-8\beta m$ respectively; not interchangeable |
| $G,T^Q,E$ | Einstein tensor, optional local model, residual $G-T^Q$ in curvature units |

**A08e-P1 — new, if drawing a spacetime conclusion.** State and prove the following bridge separately from Lean. In one open Minkowski domain with a *single-valued* smooth positive $\psi(q)$, let $x=x_0+s n$ be an unbroken null chord, $b=2\eta(x_0,n)\ne0$. Orient/rescale so $q=q_0+s$. The conformal connection gives $d\ell=ds/\psi^2$, so $k=p^2 n$, $\mathrm{Ric}_{kk}=\kappa$, $E_{kk}=p^2N$. Completeness means divergence of this integral at **both** ends in the chart. The theorem gives $p_1=0$, hence $p$ constant and $Q=p^2\ell+Q_0$ *onto* as a conclusion. Only then is the whole profile fixed. Neither a half-ray nor a continuation outside the chart suffices. Straight null chords are achronal in the domain by conformality; an arbitrary extension needs a new causal check. Even a flat chart containing a complete chord can have holes elsewhere.

* The draft's half-line example is $\psi=-q$ on $q<0$ in unit coordinates. Inversion $x\mapsto x/q$ pulls Minkowski back to $q^{-2}\eta$. It is an extendible flat patch, not a physical curvature singularity; the zero residual extends. The original jet law on that interval does not become a nonconstant whole-line solution.
* Stronger test: $\psi=1+q/(4L^2)>0$ is a de Sitter patch, $K=L^{-2}$, $(R,u,v)=(12K,3K,3K)$. It embeds as $(x/\psi,L(1-q/(4L^2))/\psi)$ in the radius-$L$ hyperboloid. The entire $x=s n$ has $b=0$, is complete and achronal, yet $p_1=K/4$. Every nonconstant-$q$ chord has finite affine distance to $q=+\infty$. Full de Sitter is geodesically complete (hyperboloid geodesics satisfy $Y''=-K g(Y',Y')Y$), and the null generators remain achronal: on the conformal cylinder their finite segments traverse great-circle distances strictly below $\pi$. Neither the patch nor this extension supplies the needed chord in that chart. With $\alpha=\beta=L^2/48$, the tests are $(1/4,1/16,1/16)$, $f=11/12$, $F=7/8$, all curvature derivatives zero. The full-model residual below is $-3K(1-\beta K)g$, so even global residual NEC does not fix the chart gap.

**A08e-P2 — new, bound the interpretation of “small.”** At $q=0$, $x\ne0$, $\psi=1-q^2/2+q^3/6$ locally in unit coordinates and $\alpha=\beta=1$ give $R=u=v=0$, $N=30$, yet $\mathrm{Ric}=-8x^\flat\otimes x^\flat$ with $x^\flat=\eta(x,\cdot)$. The nilpotent part is invisible and can have arbitrarily large frame components. $R_q=-72$ there. Spectral tests are neither a tensor norm nor an EFT derivative estimate. For a separate test fix a smooth orthonormal frame, take Euclidean component norms and require $D_*^{j/2}\|\nabla^j\mathrm{Riem}\|\le\epsilon^j\|\mathrm{Riem}\|$, $j=1,2$, $D_*=\max(|\alpha|,|\beta|)$, small $\epsilon$, without dividing at zeros. Add a component-amplitude bound explicitly. No extra restriction can restore a nonconstant whole-line witness at $3/11$. Flat examples satisfy both; the de Sitter chart test survives arbitrarily small positive amplitude cuts by decreasing $K$ at fixed coefficients, but fails the chord premise. These are exact checks, not sampled maxima.

## Conditional physical dictionary and stress tests

§3 defines **only a projection**. To discuss other conditions I adopt [flat companion (1)](flat-frw-rigidity.md#1-the-model-and-the-two-tests), $T^Q=-\alpha H^{(1)}/6-\beta H^{(3)}$, no additional metric term. This is an extra convention. Its trace is $\alpha\Box R-\beta E_4/2$ on a conformally flat metric, $E_4$ the Euler density. Trace matching [6,7] with $\ell_P^2=G_N$ gives

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)
$$

for real conformal scalars, Majorana fermions, vectors and no further finite $R^2$ shift [6]. In [7] replace $n_M$ by twice the Dirac count and $-18$ by $+12$; their $H^{(3)}$ has opposite sign. A finite $R^2$ term shifts $\alpha$, not $\beta$. No such nonempty list gives $\beta<0$. One scalar gives $\alpha=\beta=\ell_P^2/(360\pi)$; the formal ceiling allows $|R|\ell_P^2$ up to $1080\pi/11$, not necessarily sub-Planckian. The theorem needs no minimum nonzero coupling: $f\ge10/11$, $F\ge1-5c/3\ge6/11$ from (3), and the full-line solutions have $f=F=1$. A trace match fixes neither traceless state stress nor a Hadamard state.

**Analytical only, not an amendment to the receipt.** The first report's $9/20$ determinant estimate gives $2-10(3/17)-4(3/17)^2=32/289$. Test its $3/4$ example and the opposite cone together. Write $w=\operatorname{sgn}q=\pm1$, $\psi=\sqrt{|q|}/L$, $(\alpha,\beta)=wL^2(1,3)/8$. Then $Q=wL^2 e^{w\ell/L^2}$, $m=-X=w/(4L^2)$, $(R,u,v)=w(6,2,0)/L^2$, $f=3/4$, $F=N=0$. Saturation needs $\alpha+\beta=wL^2/2$ on this family, forcing $c\ge3/4$ by the triangle inequality; **not** a general threshold. With $x=\sqrt{|q|}\,y$, $\eta(y,y)=w$, the metric is a product of a logarithmic radial line and the unit hyperboloid scaled by $L^2$, radial sign $w$. Thus $w=-1$ gives time times $H^3$, $w=+1$ space times $dS_3$. Both are geodesically complete by the product equations and hyperquadric argument, with achronal straight null chords. Geodesic completeness also excludes a proper smooth connected isometric extension: a normal neighborhood of a boundary point gives a finite geodesic from inside to first exit. This argument does not assert low-regularity inextendibility. Both have parallel curvature, but fail the certified amplitude cut. Positive sign reaches this balance with $(n_s,n_v)=(58,1)$ in [6] or $(13,1)$ in [7], no fermions, $L^2/\ell_P^2=8/(9\pi)$ or $5/(9\pi)$ respectively. Replication scales $L^2$, not the dimensionless balance. This is not evidence of perturbative control.

Each entry below is **NEC/WEC/DEC/SEC**, Y yes, N no, ? undetermined. For the products $E=-3w g/(2L^2)$ by vanishing null contractions and trace; $L^2 G$ has mixed eigenvalues $-3w$ radially and $-w$ tangentially. A cosmological term could supply this residual, not a realization of the model stress. For the local test $E=120x^\flat\otimes x^\flat+144g$ at the stated point.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| §3 projection alone, all-null sign imposed | ???? | ???? | Y??? |
| Constant witness and inverted flat patch, full convention | YYYY | YYYY | YYYY |
| de Sitter test above | YYYN | YYYN | YYYN |
| Product $w=-1$ | NNNN | NNNN | YNNY |
| Product $w=+1$ | YYYN | YYYY | YYYN |
| Local nilpotent test | NNNN | NNNN | YNNY |

## Dispositions and primary comparisons

* **R17a / R7 — open.** Ledger calls it a companion; §4 does not name the plane origin. Prefer a companion section. Otherwise identify the earlier source there, not only §5. Main:22,100,156,315 shows the reused `riccati_weight`, `comp_kernel` and weight one, not historical precedence. The distinct term is $(2m\theta)^{\displaystyle\cdot}$ with $A\ne B$ in general, unlike the flat cubic in companion (8). Keep both cutoff tests outside formal claims.
* **R17b — optional, open.** [5] with potential $-\log f$, synthetic dimension five in four dimensions gives weighted null curvature $\kappa-\ddot f/f=(T+8\beta m\kappa)/f$. At $\beta=0$ the sign follows. Splitting requires global null completeness, a null line and the weighted bound globally; the jet data do not supply them. No separate potential-completeness assumption in (i) for finite five.
* **R2, R3, R4, R5 — scoped.** Abstract already states the numerical, real-function regime; no physical dictionary or full stress claimed. Keep it so or add the dictionary, scale tests, domain bridge and residual distinction above. The A02-specific optimization, map and extension requests do not transfer. **R6** hemisphere request inapplicable; see de Sitter extension test. **R8** open, human specialist required. **R9** satisfied here: title and abstract do not conflate cosmology with propulsion.
* **S10a–c.** Use a separate companion row and notation key; no identification with flat FRW or P05. For $q<0$ there are open Friedmann slices, for $q>0$ de Sitter slices [6], not one global FRW reduction. Physical interpretation conditional as above; not a public reproducibility result.
* **S11a — unchecked** for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson](https://doi.org/10.1103/PhysRevD.28.271), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X): APS PDFs returned 401, alternate endpoints empty; metadata or blocked full text for Starobinsky. **S11b partial:** [Simon](https://doi.org/10.1103/PhysRevD.41.3720) likewise unavailable. [8–10] do not transfer a perturbative, matter or closed-universe conclusion. These historical gaps remain open for synthesis.
* **S12a–c.** This is the physical report with its own calculation. First report matches the digest; require a separate correctness calculation with command and observed output, not merely the first report's algebra. Projection check below is independent of Lean. Public ordered archive and specialist review still outstanding. No sibling request closed.

Primary passages checked, not abstract evidence:

1. [Afanasev–Katanaev §2 (1)–(4)](https://link.springer.com/article/10.1140/epjc/s10052-026-16100-5#Equ2): $s=-q$, opposite signature, $\Phi(s)=\psi(-s)^{-2}$, minimally coupled scalar; ansatz, not the residual equation.
2. [Folkestad–Hernández-Cuenca §4 Lemmas 1–2, (4.2)](https://arxiv.org/pdf/2106.09037v1): complete background null geodesic in Lemma 1, rescaled NCC, distinct affine measures. Here only rescaled completeness is needed and even NCC is not assumed.
3. [Jacobson–Kang–Myers §5 (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020v1): horizon expansion plus log entropy derivative, positive multiplier and matter sign; $2\theta$ is their area expansion, $f=e^\rho$ at $\beta=0$. No horizon assumed here.
4. [Nakayama (11)–(13), (16)–(18)](https://arxiv.org/pdf/1211.4628v1): removes the derivative anomaly by counterterm and uses non-anomalous NEC on a spatial warp; not the mixed fourth-order problem.
5. [Woolgar–Wylie (1.1), Theorem 1.6(i)](https://arxiv.org/html/1707.09058v2#S1.Thmtheorem6): hypotheses above.
6. [Grisa–Pujolàs (2.2), (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786): de Sitter slicing, state split, Euler and scheme coefficients; (3.10) specializes to a vanishing derivative coefficient, not general $\alpha$.
7. [Gao–Anderson–Link (2.13), (4.2)–(4.3)](https://arxiv.org/pdf/2308.11040): conformal vacuum coefficients and tensor sign above, not a state construction on these domains.
8. [Parker–Simon §3.1 (3.5)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002): radiation FRW, lower-order substitution through first order in $\hbar$; here the fourth jet is retained exactly.
9. [Santos et al. (3), (6)–(9)](https://arxiv.org/pdf/0708.0411): opposite perfect-fluid signature, metric field equation with Hessian of the Lagrangian derivative; the effective null focusing test is not the matter sign by itself.
10. [Hawking–Hertog–Reall (2.10)–(2.18), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232): finite counterterm, Euclidean trace/conservation and continuation to closed de Sitter, not completeness of a stereographic chord.

## Attached calculation — independent exact point tests, not a Lean certificate

Command: `python3 -` with this block on stdin, standard library only; run in isolated Python eval. Signature $-+++$, $x=(t,r,0,0)$, $n=(1,1,0,0)$, unit scales. From the Cartesian conformal Ricci formula take the trace $6p\Box_\eta p-12|dp|_\eta^2$ and differentiate it by Leibniz, independently of $N$. For any radial scalar $U$, the connection gives Hessian coefficients $((2p^2-4qpp_1)U',4U''+8p_1U'/p)$ on $(g,x^\flat x^\flat)$. Contract the matrices before comparing to (1). Columns: $R,\mathrm{Ric}_{nn},E_{nn},\mathrm{tr}_g E$. Last row is a general mixed jet, not a solution.

```python
from fractions import Fraction as F
from math import comb

def check(t,r,j,a,b):
    p,d,e,h,k = j = list(map(F,j))
    q=r*r-t*t; z=(-t,r,0,0); s=(-1,1,1,1); I=range(4)
    def prod(i,l,n): return sum(comb(n,m)*j[i+m]*j[l+n-m] for m in range(n+1))
    def B(n): return prod(0,2,n)-2*prod(1,1,n)
    R,D,H=[24*(2*prod(0,1,n)+q*B(n)+(n*B(n-1) if n else 0)) for n in range(3)]
    g=[i/p**2 for i in s]
    def form(u,w): return [[u*g[i]*(i==l)+w*z[i]*z[l] for l in I] for i in I]
    def tr(A): return sum(A[i][i]/g[i] for i in I)
    C=form(2*p*(2*d)+p*(8*d+4*q*e)-12*q*d*d,8*e/p)
    J=form((2*p*p-4*q*p*d)*D,4*H+8*d*D/p)
    C2=[[sum(C[i][m]*C[m][l]/g[m] for m in I) for l in I] for i in I]
    def nn(A): return A[0][0]+2*A[0][1]+A[1][1]
    m=p*d-q*d*d; X=q*p*e
    N=8*a*q*p**3*k+32*a*p**3*h+p*(2+16*(a-b)*m-40*a*X)*e
    E=nn(C)+a*(nn(J)-R*nn(C))/3+b*(nn(C2)-2*R*nn(C)/3)
    assert tr(C)==R and E==4*(r-t)**2*N/p**2
    print(R,nn(C),E,-R-a*tr(J)+b*(R**2/3-tr(C2)))
for w in (1,-1):
    check(int(w<0),int(w>0),[1,F(w,2),F(-1,4),F(3*w,8),F(-15,16)],F(w,8),F(3*w,8))
for r in (-1,1): check(1,r,[1,0,-1,1,0],1,1)
check(1,2,[2,-1,3,-2,5],F(1,3),F(-1,7))
```

Observed:

```text
6 -2 0 -6
-6 -2 0 6
0 -32 480 576
0 0 0 576
192 12 -31652/21 75648/7
```
