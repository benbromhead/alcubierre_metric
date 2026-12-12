# A01 · correctness review 3

**Agent verdict: HOLD for revision and human QFT-on-curved-spacetime review.** Theorem 1 survives for the stated unrestricted chart law. I found no missing ray or sign error in the proof. This is not a result for realized matter, a slow-variation regime or globally hyperbolic spacetimes throughout the plane. The proposed scale “maximum 18” is an **unattained supremum for one prescription only**. The certificate is internal-only, not publicly replayable on the evidence below.

## Evidence and scope

SHA-256 of [reviewed draft](anomaly-classification.md), 554 lines: `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a`. The [first report](anomaly-classification.review.md) (`5f7a3484d6e54b309f5204e2743111620351eef5a839e43192d562e5138e43e1`) concerns `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a` (historical attribution, not rehashed here). The [second](anomaly-classification.review2.md) (`06a539b9078462c1e77b2be6eddb185ddf43a805f2f36d1bb4e2587c04ea8fd6`) concerns the current digest. [Ledger](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, S01, S10–12, R1–10, A01b. The supplied six-paper review is represented here by its ledger requests, not independently authenticated. Below, bare equation numbers refer to the draft; bracketed numbers retain its bibliography and continue it.

| Symbol | Meaning here |
|---|---|
| $A,B$ | $\varepsilon\alpha,\varepsilon\beta$ as in (4) |
| $P,n$ | residual base component (10), null coefficient $N$ in (7) |
| $p,z$ | flat rate ratio $\mu/h$, profile variable $\xi$ |
| $a,b$ | $Ah^2,Bh^2$ flat; use $a_c=AK,b_c=BK$ curved |
| $L^2,\mathcal C$ | $\max(\|\alpha\|,\|\beta\|)$, $1-\alpha R/3$ |

## Mathematical checks

**Reduction and cover.** The radial and fibre sectional curvatures from the connection are $\varepsilon(H'+H^2)$ and $\varepsilon X$. Hence the mixed Ricci eigenvalues are $u_r=3\varepsilon(X+Y)$ and $u_f=\varepsilon(3X+Y)$. A mixed eigenvalue difference contributes $-\varepsilon(u_r-u_f)$ to the null coefficient. For the quadratic tensor multiply that expression by $u_r+u_f-2R/3=-2\varepsilon X$; for the Hessian the contraction is $R''-HR'$. This reproduces (7), including fibre-null saturation; all multiples of the metric must be restored for (10). The divergence reduces to $P'+3Hn=0$: $X'=2HY$ cancels the Einstein and $B$ parts individually, and the $A$ part is $3F(Y'+4HY)-3FF'=0$. No division by $H$ or by a vanishing coupling.

For flat slices the endpoint requirements force $Ap(3-p)>0$ and $B+Ap(2p-3)>0$; the difference from $B+9A$ is $A(3-p)(2p+3)>0$. The loss in (17) is at most $9As$ or $11|A|s$, respectively, strictly below $d/2$; $p>2$ secures the centre. For $C=2K$ the two curved endpoint increments above $-2$ are $4K(B+5A),8K(B-A)$. Both signs agree on each exceptional ray after the indicated flip, including $\beta=-9\alpha\ne0$. The alternative cover has endpoint minima at least $2/3$ on both branches, assigning equality $|\beta|=6|\alpha|$ to flat. At the origin total NEC suffices. In §6 a plateau at $\pm b$ cannot evade the argument: any forbidden crossing traverses two strictly interior levels upwards, and a one-sided exponential bound contradicts surjectivity of the affine primitive $\int w\,dt$.

**Lines and extensions (analytical, not receipt claims).** Differentiating (11) gives $\ddot r=-H/w^2$, $\ddot\theta=-2H/w^3$; these cancel the base and fibre accelerations. In (12) the round great circle and AdS unit timelike geodesic stay inside the cuts. Their images are respectively along $T=-X$ and $T=Y_{\rm Mink}$ at fixed transverse position. Smooth cone-preserving maps on compact competitor images preserve absolute continuity; integrating the strict speed inequality excludes shortcuts. Since $d\lambda=w\,dr$, the negative absolute-integrable contractions give (14) and (18) by $dT=\mu(1-T^2)dr$ or $c(1-T^2)dr$, not by treating conformal time as affine.

* Flat cosmology and the **full** round extension are globally hyperbolic: in conformal time the product has complete spatial metric, so finite-speed inextendible causal curves span the time interval. On $S^3$ every segment projects to a minimizing arc: $\Delta\theta<\pi/(cw_0)<\pi$. A timelike competitor would have spatial length strictly less than this distance. Energy tests below hold unchanged everywhere. The hemisphere itself loses other geodesics at the equator in finite affine time and has noncompact small diamonds against that face. The extension is not the certified single chart.
* Both static images fail global hyperbolicity by §6's omitted-face diamonds. The Poincaré fibre also loses null geodesics (in $Z=e^y$ a fibre null line $t=Z$ reaches $Z=\infty$ with finite $\int dZ/Z^2$ at fixed $r$). Replace it by universal-cover AdS$_3$. In global coordinates $\sec^2\rho(-dT^2+d\rho^2+\sin^2\rho\,d\psi^2)$ the fibre path is the centre, $T=\theta$ (Poincaré $t=\tan T,Z=\sec T$). A timelike competitor in $d\theta^2+\gamma$ needs projected proper time greater than $\delta=\Delta\theta<\pi$. Shift the first centre event to $T=0$. Its timelike diamond has $\rho<\min(T,\delta-T)$; there $\arccos(\cos T/\cos\rho)$ has unit timelike gradient and increases to $\delta$, bounding projected proper time by $\delta$ by reverse Cauchy–Schwarz. Thus no shortcut. The extended static model still has noncompact diamonds approaching $\rho=\pi/2$ at fixed base coordinate.
* For **complete fibres** (including the flat static slab's Minkowski fibre), reparametrize the fibre geodesic by $d\tau/d\lambda=w^{-2}$; its squared speed $J$ is constant. Then $-\varepsilon\dot r^2=g(k,k)-J/w^2$. Both rates are bounded since $w\ge w_*>0$; finite-parameter continuation follows for all causal types, including spacelike. Global AdS completeness follows also from the quadric: ambient geodesic acceleration is constant squared speed times position, a linear equation, and geodesics lift to the cover. Thus these complete models admit no smooth proper extension (a normal-neighbourhood geodesic could otherwise exit). For the two globally hyperbolic cosmologies [11, Theorem 1](https://arxiv.org/pdf/1704.00353) applies: smooth time-oriented, timelike complete, globally hyperbolic implies $C^0$-inextendible. **Unknown here** at $C^0$ for the complete static models.

## Quantitative and matter checks

**S01a/R2.** From (8), $|R|=6h^2[p+(2-p)z]$ flat, $6K(3+z)$ curved. Thus $\inf\mathcal C=1-2\max(ap,2a)$ or $1-2\max(3a_c,4a_c)$; specify infimum when a tail determines it. This is the $f_R$ factor for $f=R-\alpha R^2/6$, not a stability test. On (17) with $A>0$, $2ap\ge1/(3-p)>1$; the homogeneous flat minimum is $-15$. For $A=0$ curved, $\mathcal C=1$ but the algebraic multiplier $1-2BX$ in (7) tends to $1-4b_c$. On (20) with $A=0$, $b_c=3/4$ and $|\beta R|\in[27/2,18)$; the homogeneous prescription gives $[72,96)$ instead. Neither has a maximum.

One explicit joint smallness test is $L^2\sup|R|<1$ and $L^2\sup|Y''/Y|<1$, proper unit base direction, $Y>0$ at all finite points (no division at infinity). $Y''/Y=2\nu^2(3z-1)$ with $\nu=\mu,c$ respectively. All displayed recipes fail **both** tests. For (17), $2<p<4$, $2|a|p|3-p|\ge1$, so $6|a|p>3$ and $4|a|p^2>4$. The homogeneous flat values at the $|\alpha|$ scale are $48,256/3$. In (20), $B>0,-1/5<A/B<1$ gives $b_c>1/12+5/24$; the two diagnostics are at least $24b_c,8b_c$, also large for homogeneous $b_c=4$. This excludes these recipes only, not all metrics or other cutoff definitions.

With $c_{\rm light}=1$, $\ell_P^2=\hbar G_N$, define $q=\ell_P^2/(360\pi)$ after multiplying by $8\pi G_N$. For real scalars, Dirac fermions and vectors the local trace slots are $\beta=q(N_s+11N_D+62N_v)$, $\alpha=q(N_s+6N_D+vN_v)+\Delta\alpha$ with $v=12$ or $-18$ and arbitrary finite scheme shift. See [3, (28)–(32)](https://arxiv.org/html/0910.5925v2#S3) for one scalar, [5, PDF (2.13), (4.2)–(4.3)](https://arxiv.org/pdf/2308.11040) for $+12$ and reversed third tensor, [12, (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232) for both conventions. A shift can tune $\alpha=0$ but not negative $\beta$ for these counts. At that tuning (20) gives $\sup\ell_P^2|R|=6480\pi/(N_s+11N_D+62N_v)$; large counts do not reduce the coefficient-scaled diagnostic. No state or independent matter equations follow.

**R5.** Global tests in order NEC/WEC/DEC/SEC; + holds, − fails somewhere. $G$ and $T^Q$ each give **−/−/−/−** on all four witness families since their null coefficients are $-2Y$ and $-2Y-n$. All zero tensors in the Minkowski control pass. Residual results:

| Residual example | Cosmological | Static |
|---|---|---|
| Flat (17) or homogeneous | + / $b\le1$ / $b\le1$ / $b\ge1\ \land\ 3n_0\ge2P_0$ | + / $b\ge1\ \land\ n_0\ge P_0$ / $A<0$ / $b\le1$ |
| Curved (20), $A=0$ | +/−/−/+ | +/+/−/− |
| Curved (20), $B=-9A$, or homogeneous curved | +/−/−/+ | +/+/+/− |

Indeed the orthonormal density and principal pressures are $(P;n-P,n-P,n-P)$ or $(n-P;P,P-n,P-n)$. Given $n\ge0$, test respectively $P,2P-n,3n-2P$ or $n-P,n-2P,2P-n$ for nonnegativity. These are quadratics in $z$; for any additional curved overlap use endpoints plus any interior convex vertex. Flat $P_0=3ah^2p^2$, $P_1=3h^2(1-b)$ (limit), $P_z=-3h^2\mathcal L/2$, $n=h^2p(1-z)\mathcal L$ with $\mathcal L$ the positive affine interpolation in (15). Both $3n-2P$ and $n-P$ are concave for increasing $\mathcal L$, decreasing otherwise. For $A<0$, $P<0$ throughout. For $A>0$, $p<3$, $2P_0>n_0$; $2P-n$ is concave for decreasing $\mathcal L$, decreasing otherwise. Curved $P_0/K=3(1+3a_c-b_c)$ is negative on the last row and $P$ decreases. On the middle row $P/K=3/4-3z/2-9z^2/4$, $n/K=(1-z)(1+3z)$. These are algebraic tests, not sampled classifications.

## Dispositions on this digest

* **R1 / R10d open** (archive); **R2 open** (put numbers, conventions and derivative tests above into paper and quantitative regime in abstract); **R3, R4** A02 only, not closed here. **R5, R6 / S01b open** for incorporation despite analytical checks above: say “residual”, separate full sphere from static throats and chart results. **R7 / S10a,c** distinct non-FRW sign reversal and complete chart-plane cover justify separate treatment; no new FRW synthesis or P05 claim. **S10b open** per R2/R5. **R8 open**, human specialist mandatory. **R9 satisfied** for this title and abstract; no propulsion claim.
* **R10a closed as normalization only; S01c open.** [9, PDF (2), (6)–(7), (10)–(12), (15)–(18)](https://arxiv.org/pdf/1211.4628) and [HTML (22)–(24), (27)–(29)](https://arxiv.org/html/1211.4628v1) distinguish trace, tensor and reduced equation. The radial difference for $-H^{(3)}$ is $4f'^2f''$; the displayed multiplier $2a_{\rm Nak}$ doubles it. Matching (16) alone is not a normalization of the tensor. Remove the implied correction to (15) pending human review. The trace in §1.1 agrees with (1); [10, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) takes the negative Weyl derivative of the action, explaining the opposite sign to its variation. **R10b,c closed** (§6 rigidity, §5 alternative rates); **S01a open** with supremum correction above.
* **S11a unchecked**, no reliance: primary texts of [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) and [4, Anderson](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) returned 401, [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) metadata only. **S11b partial**: [Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.41.3720) 401. [13, Parker–Simon (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) reduce radiation plus $\Lambda$ to first order in $\hbar$, dividing by $\dot a$ in (3.8); not the unrestricted bounce test. [14, Santos et al. (6)–(14)](https://arxiv.org/pdf/0708.0411) distinguish matter from effective focusing via division by $f_R$, unsafe across zeros here. [12, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232) has $C=K$, hence $Y=0$, not the negative average.
* Context: [1, Condition 1](https://arxiv.org/html/0705.3193v2#S1) tests a semiclassical solution; [2, (1.10) and following positivity discussion](https://arxiv.org/pdf/gr-qc/9602052) uses perturbative transverse averaging. [6, §II (3)–(5)](https://arxiv.org/pdf/2510.13971) assumes bounded curvature; [7, Theorem 1 (10)–(11)](https://arxiv.org/html/2605.18965v2#S3) uses complete slices and two-sided null completeness with independent endpoints. Applicable to flat cosmology, neither supplies residual NEC. [8, (2)–(6)](https://arxiv.org/pdf/hep-th/0602260) reverses curvature and scalar potential, not the anomaly law.
* **S12a–c partial**: this is only the correctness side. Require independent physical review on the same hash, public history and R8. **New A01-C1 (minor):** adopt one notation table and split §2's $p=P_{rr}$ from §4's $p=\mu/h$, §3's curve $q$ from §2's tensor coefficient and (5)'s $F$ from any effective coupling. Keep numbered references and PDF/HTML labels distinct.

## Formal audit · existing records only

`proof_status`, `anec-m2-iff`, `MasterConjecture.m2_iff`. Reconstructed numbered files with final LF; both receipts and stored root solution agree:

1. `Challenge.lean` (260 lines, integrity intact): `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`.
2. `src/Main.lean` (6,129 lines): `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`.

Lines 1–242 coincide. Challenge 19–64 fixes signs; 103–134 covers all-real affinely parametrized curves, nonzero null velocity, componentwise AC competitors and Lebesgue integral; 154–173, 181–191, 196–221 impose signature, timelike $dt$, conservation, field equation, integrability, domain factor and all-null residual NEC. Challenge 253–254 matches Main 6094–6095; the target hole at 258 is not the proof. Main 6099–6114 uses N1 (2621), A3 (4353), H3 (5949) and zero. Neither other WEC conjunct is the claimed iff. This first conjunct alone does not assert pointwise strict negativity, exact integrals, scale tests, rigidity or extensions.

2026-12-11 UTC: project 21:48:25 → failed audit 84 at 21:51:09 (rc −15, stale Mathlib manifest warning) → accepted 85 at 21:54:43 (`propext`, `Classical.choice`, `Quot.sound`) → plain 67 finished 21:57:51 → paranoid 71 finished 22:05:24, both accepted/exit 0. `lean-toolchain` v4.35.0; `lakefile.toml` requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Requested is not resolved: status denied `lake-manifest.json` and `comparator.json`. No evidence that the earlier warning invalidates acceptance or was resolved. The [public review tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/09bb91e?recursive=1) contained no corresponding Lean sources or replay package; later HEAD lookup incomplete (403). Supply exact statements first, proofs, resolved pins, comparator configuration, logs, replay instructions and ordered revision links. No kernel run or public priority inference.

## Independent calculation · not a Lean certificate

Command: `python3 -` with the block on stdin (run in isolated Python eval, standard library). Starting from the two sectional curvatures derived above, use mixed Ricci and Hessian eigenvalues directly in (1), not the reduced null expression. Exact finite checks at both signs, four finite profile values, arbitrary test coefficients including non-witnesses; not a general proof or a coordinate CAS derivation. Last two lines evaluate analytical endpoints, not a grid search.

```python
from fractions import Fraction as Q
from itertools import product
count=0
for e,j,t,A,B in product((-1,1),(0,1),map(Q,('-4/5','0','1/3','9/10')),(-2,0,3),(-1,4)):
    h,m,K=(Q(2),Q(2),Q(2)) if j else (Q(3),Q(8),Q(0))
    z=t*t; H=h*t; D=h*m*(1-z); E=-2*m*t*D; J=2*m*m*(3*z-1)*D
    U=K*(1-z); X=H*H+U; Y=D-U; F=2*X+Y
    # Contract the radial and tangential sectional curvatures in a unit frame.
    kr=e*(D+H*H); kt=e*(H*H+U)
    a,b=3*kr,kr+2*kt; R=a+3*b; Z=a*a+3*b*b
    Rp=6*e*(E+4*H*D-2*H*U)
    Rpp=6*e*(J+4*D*D+4*H*E+(4*H*H-2*D)*U)
    box=-e*(Rpp+3*H*Rp)
    def mixed(x,y):
        I=2*y-2*box+R*R/2-2*R*x
        L=x*x-2*R*x/3-Z/2+R*R/4
        return x-R/2+e*(A*I/6+B*L)
    p=-e*mixed(a,-e*Rpp); n=p+e*mixed(b,-e*H*Rp)
    assert p==3*X+A*(3*F*Y-e*H*Rp)-3*B*X*X
    l,r=((-2+4*K*(B+5*A),-2+8*K*(B-A)) if j else
         (-2+4*A*m*(3*h-m),-2+4*B*h*h+4*A*m*(2*m-3*h)))
    assert n==Y*((1-z)*l+z*r)
    count+=1
print(count,'exact matches')
for b in (Q(3,4),Q(4)):
    print('BK, center, limit, derivative supremum:',b,18*b,24*b,8*b)
```

Observed:

```text
96 exact matches
BK, center, limit, derivative supremum: 3/4 27/2 18 6
BK, center, limit, derivative supremum: 4 72 96 32
```
