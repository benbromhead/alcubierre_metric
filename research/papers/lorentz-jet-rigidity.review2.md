# A08e — second review: mathematical correctness and formal scope

**Agent verdict: accept §§1–2 as a real-line theorem; hold external submission and public-replay claims.** No counterexample within the stated hypotheses or discrepancy with the frozen declaration found. The null projection in §3 is correct but not formalized. This is not a theorem about a realized quantum state, ANEC, or global spacetime completeness. Human review by a QFT-on-curved-spacetime specialist is still required.

## Evidence and chronology

| Reviewed object | SHA-256 |
|---|---|
| [Draft](lorentz-jet-rigidity.md), 10,157 bytes | `02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10` |
| [First agent report](lorentz-jet-rigidity.review.md) | `347fde697cc2705594c8086a91fc25e7cd0e62d716166d1fc5de9ecf871ea6c9` |
| [Register](../../DISCOVERIES.md), lines 40–87, 229–241, 399–407 | `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` |
| [A08a](flat-frw-rigidity.md), §§1, 3 | `8ad66b1d39e2dabdf6b90a83b8cf7c2b434f8caa4fcba7aa1a874e7dbdb5a50d` |
| `anec-small-lorentz/Challenge.lean`, 3,425 bytes | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` |
| `src/Main.lean`, 18,120 bytes | `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |

Read existing `proof_status` evidence only; removed line prefixes and restored LF including final LF. On 2026-12-12 UTC: project created 05:27:47, intact challenge; submission 183 at 05:28:13 (`proved`, zero errors/sorries, `propext`, `Classical.choice`, `Quot.sound`); plain 144 completed 05:29:08, paranoid 145 completed 05:32:05, both accepted, exit 0, both hashes match. Main equals the stored root code; only Challenge has the warned `sorry` (line 57). Both logs warn of changed Mathlib revision. `lean-toolchain` says `leanprover/lean4:v4.35.0`; `lakefile.toml` requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, **not** evidence of the resolved revision. Status denied access to `lake-manifest.json` and `comparator.json`.

[Public tree at 6d93a11](https://github.com/benbromhead/alcubierre_metric/tree/6d93a11/research/papers) lists draft and first report together; both local file histories have that single commit. Their within-commit order is not documented. No linked public Lean bundle or matching artifacts in the checkout; recursive public API/history queries returned 403. `small6.md`, `audit-G.md`, the plane project's source lineage and original six-draft review unchecked. **Internal-only, not independently replayable.**

## Proof audit

| Draft | Meaning / Main specialization |
|---|---|
| $Q,p,p_j$ | Real-line functions; $D=p^{-2}d/d\ell$, not a dot; $Dp_j=p_{j+1}$ through $j=3$ |
| $m,X,N$ | `mL, XL, NL`, lines 9–18; $T=p^2N$ is scalar |
| $f,\theta,\kappa$ | $1-\alpha R/3,-pp_1,2p^3p_2$; `f1` is $\dot f=p^2\,\mathrm{dfL}$ |
| $A,B$ | $2(m-X),2m$; kernel $\tau=4m$, weight one |
| $F$ (review only) | $f-8\beta m$, coefficient of $\kappa$, not the differentiated multiplier |

Challenge 1–19 and 36–56 equal Main 1–19 and 215–235 respectively. Clause 1 quantifies over all real coefficients and six total functions with strict positivity, five `HasDerivAt` laws, three absolute bounds, cutoff and sign. Clause 2 checks only the identity derivative, scalar bound and sign for $c\ge0$, despite the broader source comment. The other witness checks are immediate, but all hypotheses hold together only for $0\le c\le3/11$. No hidden onto assumption: Main 313–320 takes the primitive of **one**.

* Main 238–285: in $D[p^2(3(p-Qp_1)p_2+Qpp_3)]$ the $Qp^2p_1p_3$ terms cancel. In $2Fpp_2-D(p^2Df)$ the $\alpha m,\alpha X$ coefficients are $-32+48=16,-16-24=-40$. Thus $\ddot f=F\kappa-p^2N$. Independently $\theta\dot m+m\kappa/2=Qp^3p_1^2p_2=X\theta^2$, giving (5) even at $Q=0$. The product correction cancels $-8\beta m\kappa$; the quotient leaves **positive** $e\sigma\theta$.
* Main 100–192, 286–334: $24m=3u-v$, $8X=v-u$ give $f\ge10/11$, $F\ge1-5c/3\ge6/11$, $|e|\le2/5$, $|h|\le1$. Even $|e|\le1$ gives (7) and $Z^2\le10(\sigma^2+\theta^2)$. The reciprocal increases at least at rate $1/20$ on the negative right or positive left ray, contradicting its sign. Pointwise differentiability suffices by MVT; no continuity of $p_4$ needed. Reuse (7), not just $Z=0$, to force both squares to vanish. Then $\kappa=0$. Further, $p$ is constant and $Q$ affine onto by (2), **consequences**, not hypotheses.
* **Analytical only:** the first report's determinant bound $2-10t-4t^2$ with $t=c/(3-c)$ is $32/289$ at $9/20$; trace $\le3+10t$ gives uniform coercivity. At $3/4$, $Q=-e^{-\ell}, p=\sqrt{-Q}$ gives $p_1=-1/(2p),p_2=-1/(4p^3)$, $(m,X)=(-1/4,1/4)$, $(R,u,v)=(-6,-2,0)$. With $(\alpha,\beta)=(-1/8,-3/8)$, $f=3/4$, $F=0$, hence $N=0$. Neither test is a certificate or a sharp cutoff.

## Geometry and stress tests outside the root

From $\Box_\eta\psi=8\psi'+4q\psi''$ one gets the asserted Ricci tensor. The mixed rank-one addition squares to $8X$ times itself, even when nonzero nilpotent at $q=0$. The quadratic null bracket is $(2u+8X-2R/3)\mathrm{Ric}_{nn}=-8m\mathrm{Ric}_{nn}$. The connection adds $2b^2\psi'f'/\psi$ to the flat Hessian. Thus $E_{nn}=b^2N/p^2$. For a straight null ray $b$ is constant; only for $b\ne0$ can one normalize its tangent to $b=1$, then $dx/d\ell=p^2 n$ gives (2). Achronality follows within a conformal Minkowski domain, not automatically across an extension. At $q=0$, $\psi=1-q^2/2+q^3/6$, $\alpha=\beta=1$ gives $N=30$, $\kappa=-2$ with zero spectral amplitudes: no local convergence shortcut or component bound.

For the following checks only, complete the null projection using A08a (1), $E=G-T^Q$ the **residual**, not realized matter. Entries in order NEC/WEC/DEC/SEC (`+` holds, `−` fails, `?` undetermined):

| Geometry | Total $G$ | $T^Q$ | Residual $E$ |
|---|---|---|---|
| Constant or half-line flat examples | ++++ | ++++ | ++++ |
| $3/4$ test above | −−−− | −−−− | +−−+ |
| Local sign test on $q=0$, $x\ne0$ | −−−− | −−−− | +−−+ |
| General §3 point under $N\ge0$ alone | ???? | ???? | +??? |

In the local sign test $R'=-72$, $R''=96$ at zero. With $J_{ab}=x_ax_b$, $G=-8J$, $T^Q=-144\eta-128J$, $E=144\eta+120J$. Timelike unit observers can make $J$ arbitrarily small by a boost; the residual fails WEC but its trace reversal obeys SEC. No relative slow-variation conclusion at this scalar zero.

The half-line example $\psi=-q$ on a timelike cone is flat by inversion $x\mapsto x/q$, extendible into Minkowski; the jet blows up at $\ell=0$. It fails even with zero curvature and derivatives, $F=f=1$, **only after dropping the two-ended domain**. The $3/4$ test on a full timelike cone is $-d(\log\sqrt{-q})^2+dH_3^2$ (unit hyperbolic space). The factors give geodesic completeness, hence no proper smooth connected isometric extension (a normal neighborhood at a boundary would give an escaping finite geodesic); hyperbolic geodesics minimize globally, hence null lines are achronal. In an orthonormal frame $(\rho,P)$ are $(-3,1),(-3/2,-1/2),(-3/2,3/2)$ respectively. Curvature is parallel, so all absolute covariant derivative tests pass, yet the amplitude fails. At the certified cutoff adding derivative bounds cannot restore nonconstant examples. Relative tests at zeros need a convention.

## Requests and sources

1. **R1 open.** Publish exact Challenge first, Main, resolved lock, toolchain, comparator config/version, logs, ordered revisions and replay instructions. Statement match passes, not replay.
2. **R2 scoped, open for physics.** The abstract gives the dimensionless cutoff. With $[q]=L^2$, $[p]=1$, $[\alpha]=[\beta]=L^2$. A conditional dictionary: A08a (1) traces to $\alpha\Box R-\beta\mathcal E_4/2$ on conformally flat metrics ($\mathcal E_4$ Euler density). With $\ell_P^2=G_N\hbar$ and light speed one, [Duff (14)–(17), Table 1, (20)](https://arxiv.org/pdf/2003.02688) gives $\beta/\ell_P^2=(2n_0+11n_W+124n_1)/(720\pi)$ for free conformal real scalars, Weyl spinors and vectors. For a $+d\Box R/(4\pi)^2$ trace term, $\alpha/\ell_P^2=d/(2\pi)$; $d$ is counterterm dependent. E.g. one scalar gives a Ricci cutoff $1080\pi/11$ in inverse Planck area, not a guarantee of sub-Planckian curvature. Negative $\beta$ in the relaxed test is outside this assignment. No species assumed by the root.
3. **R3 scoped:** derivative checks above, no slow-variation premise or order reduction. **R4 scoped:** domain and extension distinguished above. **R5 partial:** table conditional on the full model; null data alone cannot determine trace terms. **R6 inapplicable:** no sphere.
4. **R7 / R17a open.** Use an A08a companion section or identify the earlier plane calculation in §4 with an inspectable source, not only §5. A08a (8)–(9) uses a cubic and one normalized coefficient; here $h-e=-8\beta X/f$. Share the final focusing proof, not the reductions. **R17b optional, decline as a prerequisite:** [Woolgar–Wylie (1.1), Def. 1.2, Thm. 1.6(i)](https://arxiv.org/html/1707.09058v2) with dimension four, synthetic dimension five and potential $-\log f$ gives $\kappa-\ddot f/f=(T+8\beta m\kappa)/f$. Only at $\beta=0$ is the extra term identically absent for general jets; a complete spacetime, null line and global weighted condition are not assumed here.
5. **R8 hold** for human specialist. **R9 passes** for the title and separation from Alcubierre work. **New R17c (minor):** name $N\ge0$ and (2) explicitly alongside the three bounds in the abstract; qualify §4's retained fourth derivative by $\alpha\ne0$ (coefficient also vanishes at $Q=0$). Bounds alone fail: $\alpha=\beta=0$, $\psi(q)=2+\sin q$, $\ell=\int_0^q\psi(s)^{-2}ds$ covers the line, but $N$ changes sign.
6. **S10a** FRW synthesis outside this root; use one notation table and numbered references, avoiding A08a's conflicting $Q,m,X$ and dot convention. **S10b** conditional dictionary above, no state claim. **S10c** separate P05; this is mathematics, not a public replay method. **S11a,b** broader cosmology sources unchecked, not premises; leave open for synthesis. Direct §4 checks:
   * [Afanasev–Katanaev §2 (1)–(3)](https://link.springer.com/article/10.1140/epjc/s10052-026-16100-5#Equ2): opposite signature, $s=-q$, minimally coupled scalar. [Folkestad–Hernández-Cuenca §4 Lemmas 1–2, (4.2)](https://arxiv.org/pdf/2106.09037v1): complete background ray in Lemma 1, rescaled NCC, not this affine-domain premise.
   * [Jacobson–Kang–Myers §5 (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020v1): horizon expansion $2\theta$, multiplier $e^\rho=f$, reciprocal estimate not the uniform $1/20$. [Nakayama (2), discussion around (11)–(13), (16)–(18)](https://arxiv.org/pdf/1211.4628v1): spatial warp, non-anomalous NEC, removable coefficient set to zero; no reliance on (15).
7. **S12a** this is the correctness half only; require a separate digest-matched physics report. **S12b partial:** independent check below and chronology above, not a proof archive. **S12c open:** dispositions do not replace revised text or human review.

## Independent runnable calculation

Python 3, standard library; run `python3 -` with the block on stdin. Executed in isolated Python eval. Test $\psi=2-q+3q^2-q^3+q^4$, null $n=(5,3,4,0)$, $(\alpha,\beta)=(-2/3,5/7)$. `C` computes $p\Gamma$ from first derivatives, `L` computes $p^2\partial\Gamma$, `K` computes $p^2\mathrm{Ric}$ by contraction. Along $x+jn$, $q$ is affine and $f$ has degree at most seven, so Newton forward differences recover its first and second derivatives exactly. Output columns: $q,b,p^2 E_{nn}-b^2N$. Four point checks, not a general symbolic proof or Lean certificate.

```python
from fractions import Fraction as F
I=range(4); d=(-1,1,1,1); n=(5,3,4,0)
a,b=F(-2,3),F(5,7)
def dot(x,y): return sum(d[i]*x[i]*y[i] for i in I)
def calc(x):
    q=dot(x,x); t=2*dot(x,n)
    p=2-q+3*q**2-q**3+q**4
    r=-1+6*q-3*q**2+4*q**3; s=6-6*q+12*q**2
    z=[2*d[i]*x[i] for i in I]; w=[r*y for y in z]
    def C(v,k,i,j): return (i==j)*d[i]*d[k]*v[k]-(k==i)*v[j]-(k==j)*v[i]
    def L(h,k,i,j):
        v=[s*z[h]*z[l]+2*r*d[h]*(h==l) for l in I]
        return p*C(v,k,i,j)-w[h]*C(w,k,i,j)
    def K(i,j):
        return sum(L(k,k,i,j)-L(j,k,i,k)+sum(
            C(w,k,k,l)*C(w,l,i,j)-C(w,k,j,l)*C(w,l,i,k) for l in I) for k in I)
    M=[[K(i,j) for j in I] for i in I]
    R=sum(d[i]*M[i][i] for i in I)
    y=[sum(M[i][j]*n[j] for j in I) for i in I]
    m=p*r-q*r*r; X=q*p*s
    N=8*a*p**3*(24*q+4*(24*q-6))+p*(2+16*(a-b)*m-40*a*X)*s
    assert all(M[i][j]==(i==j)*d[i]*(12*m+4*X)+2*p*s*z[i]*z[j] for i in I for j in I)
    return 1-a*R/3,p,t*r,sum(n[i]*y[i] for i in I),dot(y,y),R,t*t*N
for x in [(2,1,0,0),(0,0,2,1),(1,0,1,0),(0,0,0,1)]:
    f,p,w,U,V,R,T=calc(x)
    A=[calc([x[i]+j*n[i] for i in I])[0] for j in range(8)]
    D=H=h=F(0)
    for j in range(1,8):
        A=[v-u for u,v in zip(A,A[1:])]
        c=(-1)**(j-1)*A[0]/j
        D+=c; H-=2*h*c; h+=F(1,j)
    print(dot(x,x),2*dot(x,n),f*U+b*(V-F(2,3)*R*U)-p*p*H-2*p*w*D-T)
```

Observed:

```text
-3 -14 0
5 16 0
0 -2 0
1 0 0
```
