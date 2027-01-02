# R20 · Independent physical-relevance review 24

<!-- review: physics 5d12ddb48bf4f8ac2c846b793dfbb4cb52ac230563336a6a79d9e8b20d9ace05 -->

## Abstract and decision

**Agent verdict: pass for the stated local-law counterexamples and conditional subtractions; hold submission.** I hashed the 149,745 bytes of [v12](cauchy-chart-counterexamples.md) to the marker above. The negative integrable average is of the Einstein total on a two-sided complete achronal line. It coexists with residual WEC on the throat ($\alpha<0,r\ge1$) and shifted wave ($\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$), residual NEC but not WEC on the AdS lens ($\alpha=0,\beta<0$). The three Ricci costs $16r,3/2,3\beta/(4\alpha+2\beta)$ exceed $9/11$ and **each also fails** the $10^{-2}$ relative scalar-Hessian test. Neither a positive linewise curvature coefficient nor small principal stresses turn this into a controlled violation of self-consistent matter ANEC.

I independently recover the strict scalar count $n_0>\max(5760\pi r,44800r^2/9)$ for both curvature tests and all six principal stress pairs on the uncapped throat. The extra [January 2 calculation](../../logs/20270102T020003Z.md#a-joint-bound-for-either-field-list) also passes, separately. At $r=9$ its two vector assignments give exact stress maxima $392/403$ and $1008/961$ for the same 5,200 vectors. These are not measurements by every observer or a prescription-independent criterion.

* **R20v12P1 · scope guard for E1–E2 only, not an error in v12.** Keep “free retuning” explicit, including negative finite couplings. With even the additional convention $\alpha_0\ge0$, the least count at $r=9$ in the $-18$ list becomes **10,088**, not 5,059; pure vectors cannot realize it. See §3 for a sharp integer example with positive subtracted coefficient but negative assigned sum on every crossing. This is a test of assumptions, not a stability postulate or a state construction.
* **R20v12P2 · release hold.** Bind these bytes and both independent reports publicly, reconcile the separate correctness review, obtain independent clean pinned replay and resolve historical build/provenance gaps. Require a **human specialist in quantum field theory on curved spacetime** to assess the state, renormalization, sources, scale and applicability, and explicit human release approval. No automatic sign-off. The additional primary and auxiliary gaps are listed below.

## 1. Reading conventions and physical claim

Equations and references [1]–[13] use v12 numbering. The following key applies throughout this review; $q$ here is **not** $a_q/A$.

| Symbol | Meaning |
|---|---|
| $G,Q,D$ | Einstein total, model (1), residual $G-Q$ |
| $Q_q,Q_{{\rm fin},q},\mathcal M_q$ | assigned field, finite term on right, residual plus field in (20) |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | their scalar-prescription instances in (17) |
| $A,r,\mu,b,w,Z,S$ | throat $-\alpha,\beta/A,\sqrt{8/A}$, radius, $\log\cosh(\mu x),3/2+w,e^{-2w}$ |
| $E,p$ | residual slice density and normal pressure in curvature units |
| $n_0,n_D,n_1,N$ | real scalar, Dirac, vector counts and their sum |
| $W,J,q,\iota,\epsilon_q$ | Euler count, assigned box count, $J/W=a_q/\beta$, $1/r$, $1+rq$ |
| $\alpha_0,\ell_P$ | coefficient of $R^2/2$ in the action and Planck length |
| $f,F,f_q$ | scalar multiplier, restricted Schouten factor, subtracted coefficient $1+(a_q-\alpha)R/3$ |
| $z,D_z,R_z,B$ | $2Z$, $z^2-z-4$, $-z^2+3z+3$, joint envelope in §2; $R_z$ is a polynomial label, not a derivative |
| $s,v,\xi,y,U,h$ | wave null pair, transverse pair, inverse conformal factor, pulse |
| $b_D,Z_D,y_D,z_h,J_D,a_D$ | shifted $\kappa^2,U^2,Z_D/b_D,y_D-1,\tanh(\xi+h)h'',\alpha/\beta$ |
| $C_c,C_{\rm cap}$ | independent traceless load and cap Euler moment, respectively |

**What would have to follow?** With $(-+++)$ and the stated Riemann contraction, the traces of $H^{(1)},H^{(3)}$ are $-6\Box R,R^2/3-\mathrm{tr}(M^2)=E_4/2$ in conformal flatness. In $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, divide curvature stresses by $8\pi G_N$ for physical stresses. Equations (16), (20) amount to
$$
 W=n_0+11n_D+62n_1,\quad J=n_0+6n_D+b_1n_1,\quad b_1=-18\ \text{or}\ 12,
 \qquad (a_q,\beta)=\frac{\ell_P^2}{360\pi}(J,W),\qquad
 \alpha=a_q-48\pi\ell_P^2\alpha_0 .
$$
The half-action convention in [5] puts $+8\pi G_N\alpha_0H^{(1)}$ on the right. Increasing $\alpha_0$ by $n_1/(576\pi^2)$ emulates $+12\to-18$, or compensates the **reverse** switch. On (2), $\alpha_0=(J+W/r)/(17280\pi^2)$. This fixes the net local law, not an observable separation into field and gravitational terms. [13] explicitly adopts a different allocation. No nonnegative counts here yield the negative Euler corner.

**State versus prescription.** On the throat use the spacelike exterior of the Minkowski origin's cones with $\Omega=b e^{-\zeta}$, not the time-reversing planar map. Causal convexity follows because a future causal path cannot leave the future cone or enter the past cone from outside. The planar restriction $X^0+X^3>0$ and the monotone cap clearances on the shifted wave preserve causal convexity. Thus flat compact tests extend by zero and the restricted advanced and retarded solutions retain their support properties. Weight $-1$ per kernel argument with four volume powers yields test weight three. This and [9] support a Hadamard candidate for the massless conformal scalar. The local cutoff of $\log\Omega$ preserves the germ of the transported two-point function **as well as** the metric. With the same local finite prescription and zero flat expectation, [4] before discarding derivatives gives $-\beta(H^{(1)}/6+H^{(3)})$. Neither the trace alone nor the existence of the state gives that prescription. This does not select a vector or Dirac state, fix all other traceless additions, or transport a state to an arbitrary open cut.

**Residual realization.** On (2), $d\psi=\sqrt{E+p}\,dx$ is fixed up to sign for one canonical field. Conservation yields the scalar equation; the potential $(E-p)/2$ has second derivative $\mu^2(1-2/w+O(w^{-2}))$, whereas the field gap is of order $e^{-w}/\sqrt w$. Quadratic attachments give $C^2$, not $C^3$. On (12), the squared gradient is $Z_DN_D$; $\rho_D-Z_DN_D/2\sim-\psi^4/(16\delta)$ over a field range reaching both infinities. For $\Phi=\psi/\sqrt{8\pi G_N}$ the physical quartic is $-\pi G_N/(2\delta)$, giving $-180\pi^2/n_0,-720\pi^2/n_0$ at $\alpha=0,\beta=4\alpha>0$ respectively. The potential is unbounded below. On (10), null directions tangent to a static slice force a single canonical gradient normal to it. Flat-tail constant critical data give a unique constant solution of the regular scalar ODE back through the join, contradicting the adjacent positive normal null margin. This does not exclude general matter. Neither inverse classical scalar is a conformal quantum species.

[6] concerns **ordinary plus induced** stress in a self-consistent semiclassical regime well below Planck curvature. Strict negativity violates either sign convention on that line, but $G$ includes what v12 assigns to gravity. Even a realized residual and the stipulated scalar expectation only produce the chosen higher-derivative equation. At fixed coefficient ratios scaling the coefficients down drives characteristic curvatures up; this is not the regular iterative branch argument of [7]. No controlled fluctuation, higher-order, species-cutoff or stability estimate follows. Conversely the chosen relative test is a diagnostic, not a necessary theorem of [6] or a general exclusion of large-species theories.

## 2. Independent six-tensor reduction and global maximum

**R20v11E1, P1.** In $\mu^{-1}$ units, $b=Z$, $A=8$. Normal and slice Ricci entries are $-3S/b,(2-b)S/b^2$. The normal magnitude dominates and decreases, as does $6S(b-1)/b^2$ by logarithmic differentiation. In Planck units the maxima are $5760\pi r/W,3840\pi r/W$. For the residual $dp/dw=-3(E+p)/Z<0$. At $r=1$ the first four coefficients of $(75/16)(1+2w/3)^4e^{2w}-P$ are $49/4,19/16,159/8,973/18$; higher ones are positive, while $SB(w)$ in (4) never exceeds $49/4$ (here $B(w)$ denotes that equation's polynomial). The increment per $r-1$ in the physical density is proportional to $(7+4w)e^{-4w}/Z^4$, strictly decreasing. Thus the maximum is uniquely at the neck in $w$, **not** by monotonicity of density: the shaped derivative has positive sign at $r=1,w=1/2$ from $23/2+12/e$. The neck residual pair in Planck units is
$$
 \frac{5120r}{9W}(7r-37/16,3r+93/32).
$$
Pressure can be larger only below $167/128$ where the curvature requirement subsumes it. This proves the residual-only test (16a) at $W=n_0$. For $r=j^2,n_0=j^3$ even a DEC residual can grow linearly in Planck units with both curvature maxima falling like $1/j$. At $r=9,n_0=360000$ I get density $971/1125$ but assigned vacuum density $-28/25$; for $n_0=4500r^2$, integers $r\ge9$, the latter stays $-448/405$ while both curvatures tend to zero. These vary the theory, not initial data at fixed couplings.

**R20v11E2 in v12; R20v12E1 (A07i.3aa) separate.** I used **normal pressure plus trace**, not interpolation or the supplied matrix programs. Multiply mixed entries by $4Z^4/S$ in the above length units. For $G,AH^{(1)}/6,AH^{(3)}$, respectively, the scaled normal pressures and traces are
$$
\begin{array}{c|cc}
 &\text{pressure}&\text{trace}\\ \hline
 G&-3z^2&3z^2(z-2)\\
 AH^{(1)}/6&-96(1-S)D_z+24S(4-z^2)&-96z[(1-S)R_z+SD_z/2]\\
 AH^{(3)}&96S&-192z S
\end{array}
$$
Indeed $R=-6S(Z-1)/Z^2$, $dR/dw=3SD_z/Z^3$, and $\Box R=(1-S)(R_{ww}+3R_w/Z)+SR_w$. The normal $H^{(1)}$ contains $-6KR'+R^2/2-2R R^x{}_x$; the normal $H^{(3)}$ is $3S^2/Z^4$. The scaled density is (pressure minus trace)/3, not the mixed slice entry. The first three output lines below recover **all** coefficients of §4.4, density then pressure, each in constant and $S$ rows by ascending powers of $w$.

Take no extra traceless term. In this basis divide the scaled six pairs by $r$. Their weights for $G,D,Q,Q_q,Q_{{\rm fin},q},\mathcal M_q$ are
$$
(\iota,0,0),\ (\iota,-\iota,1),\ (0,\iota,-1),\ (0,-q,-1),\ (0,q+\iota,0),\ (\iota,-q-\iota,0).
$$
For $0\le\iota\le1,-9/31\le q\le1$ the maximum of absolute neck entries is
$$
 B=\max(224-56\iota,96+120\iota,224+56q),
$$
from model density, model pressure and field density. In particular model pressure wins at $(1,-9/31)$. To verify the entire envelope, partition the rectangle by which expression wins. The first and second tie at $8/11$ but are then below the third. The active interfaces are $q=-\iota$ and $56q=120\iota-128$; intersecting these with the edges gives the eight vertices in the calculation including corners. Both signs of every comparison are affine on each piece. $\iota=0$ is a limiting algebraic check only.

For a row $a(w)+Sd(w)$, multiplying by the inverse physical shape and clearing exponentials gives the two tests
$$
 B(1+2w/3)^4e^{4w}\ \pm\ (e^{2w}a(w)+d(w))\ \ge0 .
$$
I tested derivatives **through degree four** at each vertex after clearing $81\cdot3255$. The only negative linear allowance is for minus the sum density at $(1,1)$; the constant through quadratic slack is $(450-10w+20344w^2)/3>0$. All quadratic, cubic and quartic gaps are positive. For every degree $j\ge5$ compare the $i$th monomial contributions separately: $2^{j-i}\ge2^{5-i}$, $31B\ge224\cdot31-56\cdot9$, and the four printed tail margins are strictly positive even using **global** coefficient maxima. The right's extra quartic monomial helps. Hence strict off-neck slack without a search. In particular at $q=1$ the field density magnitude 280 wins uniquely among the pairs (with equal tangential magnitudes). The scalar jet maxima coincide with v12. Restoring $A=W\ell_P^2/(360\pi r)$ and dividing by $8\pi G_N$ gives joint maximum $160r^2B/(9W)$ and thus $44800r^2/(9n_0)$ at $q=1$, switch $81\pi/70$. Equality fails a strict bound. A normal boost gives unbounded $E+(E+p)(V^x)^2$; this is **not** a boost supremum.

## 3. Journal only: how far can the species conclusion go?

**R20v12E2 (A07i.3ab), supported.** Model pressure can control only for $\iota\ge433/465$. There $160(96r+120)/9<5760\pi$; the curvature test subsumes it. Hence the strict joint test becomes
$$
 W>\max\{5760\pi r,(8960/9)r^2[4+\max(q,-1/r)]\}.
$$
At fixed $N$ and freely retuned $r$-law, pure vectors maximize $W$ and minimize the Euler-weighted mean $q$ for either list. At $r=9$ the stress thresholds $313600,10483200/31$ dominate curvature; the minimum counts are 5,059 and 5,455. With $N=5200$ the maxima in the abstract straddle one; the deciding entries are respectively model density and assigned field density. Compensating the change keeps $G,Q,D$ and the geometry fixed. No analogous conclusion for the filled cap or for a fixed bare coupling.

**P1, independent countertest.** As a test only, keep the $-18$ list and $r=9$ but require $\alpha_0\ge0$. This is not an invariant physical requirement. Then $W+9J=10n_0+65n_D-100n_1\ge0$, so $33n_1\le13N$ and $W\le11N+51\lfloor13N/33\rfloor$. At $N=10087$ this gives at most $313580<313600$, excluding all smaller counts too. At $(n_0,n_D,n_1)=(0,6114,3974)$ one has $W=313642,J=-34848$, $W+9J=10$, $\alpha_0=1/(15552\pi^2)$. The strict stress inequality becomes $W^2-80640(4W+J)>0$; the observed margin is 13083364. Curvature passes as well. Thus 10,088 is sharp under this restriction, even with a strictly positive finite term coefficient.

In fact $\epsilon_q=10/313642$ and $\min f_q=1-32\epsilon_q/9>0.9998$. Yet the **assigned sum is negative in every crossing direction**. By the last two output lines, $32N_G=-(45+78w+44w^2+8w^3)$ and $0<N_{\rm th}<31(-N_G)$: for the upper comparison replace only the positive constant coefficient in the $S$ row by 96 and discard its negative monomials, leaving slack $1376+832w+128w^2$. Positivity follows from (19)'s exponential series, whose initial quadratic $19-392w+2590w^2$ has negative discriminant and whose higher terms are positive. Thus $\mathcal N[\mathcal M_q]=N_G+\epsilon_q(N_{\rm th}-N_G)<0$ even for $0\le\epsilon_q\le1/32$. On this mixture $G,Q,Q_q,Q_{{\rm fin},q},\mathcal M_q$ each fail all four global tests, $D$ passes NEC/WEC/DEC but not SEC. $16r=144$, $32r/3=96$ are unchanged. This extra sign result is conditional algebra, not a Dirac/Maxwell expectation or a controlled violation.

For the 5,200-vector comparison at $r=9$, $rq=-81/31,54/31$. The $-18$ row has $\epsilon_q<0$, $f_q>1$ (infimum one), negative sum, and a finite term passing only NEC: negative multiple of $AH^{(1)}/6$, hence positive crossing difference, negative neck density and pressure less than density far out. The $+12$ row has $\min f_q=1-32(85/31)/9<0$, sum passing only NEC and finite term failing all four. Both fields fail all four at the neck, both totals and models fail all four, both residuals pass the first three only. A convention that makes the stress test **harder** here does not make the conditional sum more negative.

## 4. Reproducible calculation

My isolated run used Node.js v24.20.0, no packages or project files. Run the whole command below. Small integer polynomial and jet operations are exact (intermediates below $2^{53}$); the discriminant uses arbitrary precision. The repair output is three times the Taylor slack through degree two. This is a symbolic check and analytic bound, not Lean. I did not execute evidence code.

```sh
node - <<'JS'
console.log(process.version);
// Scaled density/pressure from normal component and trace, z=2Z=3+2w.
const zero=[0,0,0,0], one=[1,0,0,0], z=[3,2,0,0];
const lin=(...terms)=>zero.map((_,i)=>terms.reduce((s,[k,a])=>s+k*a[i],0));
const mul=(a,b)=>zero.map((_,i)=>a.slice(0,i+1).reduce((s,v,j)=>s+v*b[i-j],0));
const zz=mul(z,z), D=lin([1,zz],[-1,z],[-4,one]); // 2(2Z^2-Z-2)
const R=lin([-1,zz],[3,z],[3,one]); // d(2Z^2-Z-2)/dw - 2(2Z^2-Z-2)
const Gp=[lin([-3,zz]),zero], Gtr=[mul(z,lin([3,zz],[-6,z])),zero];
const Hp=[lin([-96,D]),lin([96,D],[96,one],[-24,zz])];
const Htr=[mul(z,lin([-96,R])),mul(z,lin([96,R],[-48,D]))];
const Cp=[zero,lin([96,one])], Ctr=[zero,lin([-192,z])];
const pair=(p,tr)=>[p.map((a,k)=>lin([1,a],[-1,tr[k]]).map(x=>x/3)),p];
const G=pair(Gp,Gtr), H=pair(Hp,Htr), C=pair(Cp,Ctr);
for(const P of [G,H,C]) console.log(P.flat().map(a=>a.join(',')).join(' | '));
const den=3255, lo=-9*den/31;
const pieces=(t,q)=>[224*den-56*t,96*den+120*t,224*den+56*q];
const fact=[1,1,2,6,24], W=[81,216,216,96,16]; // 81(1+2w/3)^4
function jet(a,x,j){let n=0;for(let i=0;i<=j;i++)n+=(a[i]||0)*x**(j-i)*fact[j]/fact[j-i];return n}
const maxima=zero.slice(), low=zero.slice();let count=0, repair=0;
for(const [t,q] of [[0,lo],[0,0],[0,den],[-lo,lo],[433*den/465,lo],[den,lo],[den,-den/7],[den,den]]){
  const B=Math.max(...pieces(t,q));let peak=0;
  for(const [x,y,u] of [[t,0,0],[t,-t,den],[0,t,-den],[0,-q,-den],[0,t+q,0],[t,-t-q,0]])for(let k=0;k<2;k++){
    const [a,b]=[0,1].map(i=>lin([x,G[k][i]],[y,H[k][i]],[u,C[k][i]]));
    peak=Math.max(peak,Math.abs(a[0]+b[0])); count++;
    for(let j=0;j<4;j++){
      maxima[j]=Math.max(maxima[j],Math.abs(a[j])/den);
      if(q===den)low[j]=Math.max(low[j],Math.abs(jet(a,2,j)+fact[j]*b[j])/den);
    }
    for(const sign of [-1,1]){
      const gaps=fact.map((f,j)=>B*jet(W,4,j)-sign*81*(jet(a,2,j)+f*(b[j]||0)));
      const [c,l,h,v,w]=gaps.map(BigInt);
      if(c<0n||h<=0n||v<=0n||w<=0n||l<0n&&l*l>=2n*c*h)throw Error('gap');
      if(l<0n){repair++;console.log('repair',t/den,q/den,k,sign,gaps.slice(0,3).map((e,j)=>e/(27*den*fact[j])).join(','))}
    }
  }
  if(B!==peak)throw Error('neck');
}
// For j >= 5 compare each exponential contribution, globally.
console.log('rows,repairs',count,repair,'polynomial',maxima.join(','),'scalar jets',low.join(','));
console.log('tail margins',maxima.map((x,i)=>(224*31-56*9)*W[i]*2**(5-i)-81*31*x).join(','));
function gcd(a,b){return b?gcd(b,a%b):a}
function frac(a,b){let d=gcd(Math.abs(a),b);return (a/d)+'/'+(b/d)}
for(const v of [-18,12]){const B9=Math.max(62*(224*9-56),62*(96*9+120),9*(224*62+56*v));
 const n=160*B9;console.log(v,frac(n,62),Math.floor(n/(62*62))+1,frac(n,62*62*5200))}
console.log('scalar',frac(160*(224*9-74),360000),frac(-160*9*280,360000));
for(const n of [10087,10088]){
  const v=Math.floor(13*n/33),d=n-v,w=11*d+62*v,a=6*d-18*v;
  console.log('mix',d,v,w,a,w+9*a,w*w-80640*(4*w+a));
}
const m=lin([1,G[0][0]],[1,G[1][0]],[1,G[0][1]],[1,G[1][1]]);
const poly=lin([1,m],[-1,H[0][0]],[-1,H[1][0]]);
const expo=lin([-1,H[0][1]],[-1,H[1][1]]);
console.log('Nth',poly.join(','),expo.join(','));
console.log('margin',lin([-31,m],[-1,poly],[-1,expo.map(x=>Math.max(0,x))]).join(','));
JS
```

Observed output:

```text
v24.20.0
-18,-42,-32,-8 | 0,0,0,0 | -27,-36,-12,0 | 0,0,0,0
224,-704,-896,-256 | -168,1152,1376,384 | -192,-960,-384,0 | 72,672,288,0
0,0,0,0 | 224,128,0,0 | 0,0,0,0 | 96,0,0,0
repair 1 1 0 -1 450,-10,20344
rows,repairs 96 1 polynomial 466,1920,1792,512 scalar jets 280,1870,9600,35328
tail margins 15522354,17435520,6628608,1187328
-18 313600/1 5059 392/403
12 10483200/31 5455 1008/961
scalar 971/1125 -28/25
mix 6114 3973 313580 -34830 110 -7257200
mix 6114 3974 313642 -34848 10 13083364
Nth -77,1586,1236,248 96,-1824,-1664,-384
margin 1376,832,128,0
```

## 5. Sign, scale and extension attacks on the manuscript

**Global tests**, order NEC/WEC/DEC/SEC. 1 means everywhere, 0 a violation somewhere, ? not identified. Last three columns concern only (17); unknown physical fields are not thereby ruled out.

| Geometry | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| (2), planar or full | 0000 | 0000 | 11[$r\ge r_*$]0 | 0000 | 0000 | 1000 |
| (10), lens or larger sign-preserving union | 0000 | 0000 | 1000 | ???? | ???? | ???? |
| (10), full | 0000 | 0000 | 0000 | ???? | ???? | ???? |
| (10), reflected cut only | 0000 | 1000 | 0000 | ???? | ???? | ???? |
| (12), lens or full | 0000 | 0000 | 1100 | 0000 | 0000 | 0000 |
| Separate restricted product (§5), analytical | 0000 | 0000 | 1101 | ???? | ???? | ???? |

**Throat.** For pressures $(p,-E,-E)$ under WEC, DEC and SEC compare $p$ to $E$ in opposite directions. The positive cubic density tail beats quadratic pressure. At $r=2$ the normalized difference at $w=1/2$ is $-12+2/e<0$ despite passing at zero. In §4.1, $A_*/w^2$ increases strictly by its coefficient signs; the Taylor bound on $e^{2w}$ uses a first omitted ratio $<1.46/21$ and subsequent ratios $<1.46/22$. This is an attained inclusive threshold $8.450481829<r_*<8.450481834$, not a sampled minimum. Width $\sqrt{A/8}$ and radius $3\sqrt A/(4\sqrt2)$ give squared Planck scales $W/(2880\pi r),W/(1280\pi r)$. Minima of $f,F,f_q$ in the scalar split are $-23/9,1-64(r+1/2)/9,1-32(1+r)/9$. Neck scalar amplitude $32/3$, normal Hessian cost $32r/3$, trace lower bound $8r/3$ in every frame because $K=0$. Small Planck curvature does not cure any of these.

The $-2Y$ mixed Ricci difference gives (5). An affine derivative integrates out of the crossing; $H^{(3)}_{kk}=2XG_{kk}>0$. In the vacuum integral replacing $(Z+1)/Z^5$ by $3/32$ increases the signed integrand on both sides of $Z=2$; $2w\le\sinh^2(\mu x)$ then gives the upper bound $-\beta\mu^4/8$. By (19) the sum instead has positive null difference, negative density at the neck and negative pressure-minus-density in the tails. For a conserved symmetric traceless load of normal pressure $p_c/b^4$ the load tests are 1101, 0000, 1111 for positive, negative, zero $p_c$. The compensating $D-C_c$ gives 0000 for positive load; negative gives 110 plus SEC iff $2|p_c|/3\ge\sup b^4(E-p)$. This state freedom is distinct from finite subtraction.

At $r=31/9$ the two vector assignments have $rq=-1,2/3$ and normalized neck sum differences $-45/32,185/96$. The second sum density is $-167/48$. The sums are 0000 then 1000, finite terms 1111 then 0000, $G,Q$ and fields 0000, $D$ 1100. The second field has positive leading tail $16w^3/3$ in normalized crossing difference yet still a negative integral: it is a convex combination with weights $6/31,25/31$ of the scalar polynomial and $-\beta H^{(3)}$. Only the **sum** among total, field and sum reverses integrated sign. $\min f_q$ goes from 1 to $1-160/27$. Both neck curvature magnitudes are below one iff $n_1>320\pi$. Uncompensated $+12$ at zero finite action instead gives $\beta/\alpha=31/6$ on the shifted side, field $Q$ and sum $G$ both 0000 and finite zero 1111.

**AdS.** The transverse projector and nilpotent null part in (8) annihilate each other. The polynomial derivative at the repeated eigenvalue gives the $-4\beta B_0''h''$ overlap in (11). On the original pulse $D=3g/(2L^2)$ has negative density; near the static flat join $N_\xi>2p_\xi$ defeats SEC. On the full profile the forbidden interior is precisely $|s|<3^{-1/4},\xi>\log2$. Reflect **only the cut**: then the pulse sees $B_0=1$, $D=G=2h''ds^2/U$, $Q=0$. Static model pressure $3L^2B_0'^4/2$ and normal null difference $2L^2UB_0'^2B_0''$ give NEC but negative density on the linear side and failed SEC near the flat join. This validates v11M1: a negative total need not force a negative model on recuts without residual NEC.

$L^2=-2\beta$, $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the pulse, $f=1$, lens $\min F=0$. The spectrum misses $2Uh''$ in the Cartesian unit frame, with $h(0)=1/e,h''(0)=-2/e$, central frame rate $6U^2-2U/e$ and unit sampling scale $1/U$. Scalar Hessian vanishes on the linear pulse, **not** throughout: at distance $d=\xi_*-\xi\downarrow0$, $R\sim(6e/L)d^{-2}e^{-1/d}$. Differentiating the explicit smooth multiplier gives $\Box R/R\sim d^{-4}$, excluding the relative bound in every frame near, not at, the flat join.

**Shift.** The raised spacelike dyad squares to $Z_D$ times itself, annihilating the square-zero null block. The $ds^2$ coefficient in $H^{(1)}$ is $-24Z_DJ_D-4RJ_D=-48b_DJ_D$; the residual's cancels but the sum retains $12\beta b_D J_D$. The density square in (15) allows equality; transverse pressure minus density is negative at the center and positive far out. Arbitrary null transverse slope tests both nonmetric coefficients in (17a). Orthogonal boosts suppress positive dust in the limit without assuming a rest frame, leaving the stated density and pressure criteria. The five-way DEC endpoint for $Q$ lies below $6/5$ (polynomial at $z_h=1/5$ is $(12a_D-9)/25$ when admissible). Common SEC requires the residual endpoint below the model NEC cutoff, giving $25a_D^2+7a_D-2\ge0$. The finite scalar term fails NEC everywhere.

At $ds=1$ the retained tangent has squared slope $h'^2$, not generally zero. At $s=3^{-1/4}$ the dust vanishes but this slope is positive. For $\xi>-1/e$ use the center for simultaneous negativity of $G,Q_{\rm vac},\mathcal M$; otherwise use $s\to1^-$ where $h'^2/h''\to0$ and $\tanh\xi<0$. Do not extend the positive test to $Q$ at $\alpha=0,\xi=-h(3^{-1/4})$. Integrating $2RUU_{ss}$ by parts gives $(36Z_D-24b_D)U_s^2$ under the integral; subtracting (14) leaves vacuum kernel $2z_h^2-2z_h-1$. At $\alpha=0$ the sum kernel is positive off zeros of $U_s$, not so the vacuum. Lower the unnormalized weight **before** minimizing the variance in (18); $m_1>1/160$, $\vartheta_c<7/200$ give $12(1+\vartheta_c)m_1>2\vartheta_c$. This proves strict convexity at threshold and a unique critical offset, not a full zero count at other tunings. At $\beta=4\alpha>0$ and $15/16\le-\xi\le19/20$, $1/3<z_h<1.21$ gives vacuum negative, sum positive and $f_q>0.895$ for scalars. Division by a positive $f_q$ introduces the negative squared logarithmic derivative integral, **not** a clock change.

The proper central scale is $1/\kappa$, $\min f=\min F_\ell=1-2\alpha b_D$, $\min F_s=2\alpha b_D$; generically rank two remains after subtracting the repeated eigenvalue. No global restricted $F$; scalar $f_q$ unbounded below. $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$ yields central $R\ell_P^2=1080\pi/n_0,720\pi/n_0$ at the two scalar benchmarks. No finite count controls either end. At **every** event, $5\beta>12\alpha$ defeats amplitude, and for nonzero $R$ the trace gives a maximum diagonal cost at least $\beta b_Dy_D/(2|2-y_D|)>3/20$. At $y_D=2$ the trace is $-24b_D^2$; the zero rule fails too. These trace arguments establish v11M2 without selecting a preferred tetrad or treating the test as a Lorentzian norm.

**Domains.** The planar product affine clock rescales by $b^2$. Nonzero planar momentum gives finite past product length with bounded $\zeta$ and $b$; zero momentum permits both crossing orientations. The full hyperboloid has complete projected geodesics and the radius floor bounds normal speed and accumulated fiber time on any finite affine interval. The conformal embedding preserves achronality of null images; zero normal momentum adds zero contractions. Bounded global time controls both normal and spherical travel, hence global hyperbolicity. [12, Thm 1] applies to this timelike-complete $\mathbb R^2\times S^2$ extension only. The connected time-orientation cover lifts the smooth embedding and still omits the lifts of a missing point. This is not properness of the embedding as a map.

In the lenses the monotone cap clearances, clock ratio and transverse variation $\le\sqrt{2\Delta s\Delta v}$ yield interior limits at bounded clock. A vertical null exit costs finite affine length. Bounded $v$, opposite cap limits and the $U$ floor force the complete sheet $v=0,\xi<\log2$; timelike connections strictly change $v$. No timelike path has infinite proper time both ways in a lens. Full profiles permit $y$ tilts; unit incident energy divides the average once by $U_{\rm in}(1+m_y^2)/2$, not twice. The returning frequency is measured by an observer field. The AdS sign-preserving enlargement loses compact diamonds; the full metric retains achronality but loses residual NEC. The finite-affine negative end has a local AdS continuation, with no proof of global signs or achronality farther out. $\xi=s,v=s/2$ for $s\ge2$ on $s>1$ is a future-complete countertest to replacing two-sided completeness by a ray. On the full shift all finite-affine escaping null images have unbounded scalar curvature. Signed short null steps span an open set in a $C^2$ target, so a proper extension would admit a contradictory finite first exit. Outgoing static timelike proper time costs $O(e^{-2\xi})d\xi$; [12, Thm 1] cannot settle $C^0$ extendibility.

For internally linked endpoints, convex interpolation of flat causal paths is closed inside by compactness of the **intrinsic** diamond. Rotating away $y$ slope and adding a short vertical step buys both static intervals of half-width $\sqrt{a_w\varepsilon_w}$ in §3.5. This forces the join or both high-curvature ends **in the domain**, not along one line. In the NEC corner a timelike connection would fund the forbidden transverse excursion at cost $O(1/a_w)$; local supporting null planes follow by using chronological neighbors, not one global plane. Removing the two closed causal shadows gives the sharp connected central coordinate width $3^{1/4}\log^2 2$ on axis. It is not a proper distance or width of every lens. Thus none of these recuts rescues the joint bound or the negative-density AdS case.

## 6. Comparison audit and primary texts

**Companions.** I opened the [§5 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers) and the pinned earlier versions, not just abstracts. SHA-256 prefixes identify the exact inputs.

* A02 `8cae1c568db8` §§7.1–5, 8, especially lines 461–466, 508–532, 556–612, 639–684, 725–806, 853–944. The root gives NEC at every positive ceiling in its wedge, not the analytic scalar-plus-dust DEC (SEC fails). Flat tails permit $\xi$ slopes and an open union, not an open set of directions at one event. At 2.34 tilt .12 changes central $v$ to $-.2808$. Rounded width 1.951676 is for a moving amplitude barrier. Relative tail ratio tends to one despite absolute fixed-order causal transport control with bounded initial boost; the shadow-cut unbounded initial component uses **different** starting points. At $31/6-10^{-4},.0008$ the compensated switch removes the mixed sum signs without flipping the field sign. The mirror root also gives NEC only; the $10^{-18}$ DEC benchmark and one-scalar obstruction are separate. I did not independently reproduce every small-pulse remainder or quadrature.
* A09b `cd46a5b3f3ba` §§2, 5.4: Part I signs only on $Y_F>0$, II **global** NEC and $\beta+9\alpha\le0$ for nonincreasing `Om`, not `Qf`. At $H=-\tau_F^3,(1,-9)$ the first premise is vacuous but $N_0(0)=-12$; constant $H=-1$ at zero coefficients gives increasing `Qf`. The separate direct flat proof needs full Euclidean slices and whole cosmic axis, $\beta=0$, global $f>0$, global residual NEC and a nonzero complete null geodesic. Common affine primitive and minimizing projections supply all-null completeness and a line; the reciprocal blowup uses $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$. No inference of weighted completeness. Flat `a401752f5d10` (3), theorem lines 107–112 requires $9/11$ or nonnegative $\beta$ with positive $F_{\rm flat}$, not just $f$. Closed `b1b174eecc05` lines 69–71 uses the strict strip calibration and both limits. A01 `77d8535576ff` Thm 1 drops Cauchy time; A03 `6d34ca2d004e` Thm 1 keeps both factors positive, not both coefficients; A04 `22173563dcaf` Thm 1 tunes $\Lambda=-3\beta/\alpha^2$.
* R22 `cfe0c3bb4ecc` (2)–(4), lines 247–325, 485–487, 716–718, 738–768, 811–846. The simple normal fixes the leaf radius at a stationary neck: $6+(9/2)(-801/400)=-2409/800\ne-3$. Not an extension. Use absolute Jacobian on **both active visits**; $C_{\rm cap}>B_{\rm cap}>M_{\rm cap}>0$ yields the stated signs for $0\le rq\le r$. The fixed mixed list instead gives $rq=-.647$; the printed enclosures imply $.353(1.544070)-.543966=.00109071>0$ versus $.353(.38496539)-.13600413=-.00011134733<0$ per arm versus half, not common normalization. A sum sign change across metrics, not a field change. I checked these implications, not an independent directed enclosure of all moments or the cap DEC subdivision at 8.5. [R24 v8](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/non-frw-anec-counterexamples.md) `5d399b55bdae` §§4.2–3, 7.1 and [v9](https://github.com/benbromhead/alcubierre_metric/blob/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers/non-frw-anec-counterexamples.md) `874b93c3015d` lines 1035–44 preserve these allocation distinctions.
* [R23 v8](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/frw-anec-classification.md#L388-L414) `dc0da7d800c5` §3.3 and [uniform argument](../../logs/20261229T120003Z.md#L214-L249) `4914ca75e9b1`. The product axis has separate reciprocal-square divergences and integral $-2C_P^2/3$; no inverse-factor floor. The mixed polynomial gives trace $3-8e_2$. Midpoint transverse magnitude $C_P(2+15\sqrt2/4)>11$. The narrowed-diamond argument requires scale times boost bounded by vertex distance up to a constant; near zero link parameter each differentiated regular factor pairs with a vanishing model factor. Near $\sqrt2$ the reflected term is positive linear in vertex distance versus quadratic Schur loss after canceling the mixed null entry. Positive trace with WEC yields SEC, while end pressure exceeds density. [11] gives temporal splitting, not spatial topology. These are analytical comparisons; full independent vertex-remainder and tensor-to-certificate verification remains open. Not a WEC recut of (10).

**Primary sources opened.** Locations refer to PDF pages. No priority conclusion.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11 (2.2–4), (2.11–12), (3.1–10): same slicing, conservation and quadratic pressure. Vanishing radius excludes regular nonzero traceless load; the positive neck need not. The negative-load cutoff argument neglects the anomaly. Majorana counts, $-18$ in (3.8), supersymmetric (3.9).
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), p. 3 (5): static areal-radius shape, not a Lorentzian fiber radius.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16–20): their $-Fdu^2$ gives profile $-2C_0''Y_0$; their nonminimal scalar equations do not follow.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4, 7–8, 10 (5–7), (28–35), (37–38), §V: mixed weight $-4$, $\bar H=-H^{(3)},\bar I=H^{(1)},\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Use (28) before dropping Hessians. Distinguish the excited-state hypotheses, localized perturbation and lack of backreaction.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5a–c), (2.7–15): massless conformal vacuum on flat RW, $+3H^4=-H^{(3)}_{tt}$ here, action half-factor and stress-side sign. Different combined symbols in (2.15); massive (2.4) is not this identification.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1 and discussion: printed strict positivity, complete achronal geodesic, full ordinary and induced stress, well below Planck curvature. Not the source of $9/11$.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10–13): perturbative reduction and branch selection even after order reduction.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 29–31 (VII.2–7): reverse signature, $\bar T=\bar R\bar g/2-\overline{\rm Ric}$. For $b_H^2=x^2+a_H^2$, $R=0$, $Y=-2X=2a_H^2/b_H^4$, so $(1+2\beta X)G_{kk}<0$ far out in v12 conventions. Same slicing, not residual NEC.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Defs 1.1–2 and CLoc, pp. 6–9 (1–3), Lemmas 2.1–4: oriented globally hyperbolic domains, $-\Box+R/6$, weights one and three, propagator and microlocal spectrum, not a stress prescription.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1–4), (3.1–2): $v_{\rm CG}=2V_w$. Their homogeneous radial operator on $2\chi h''$ gives $-4Z_DJ_D$ in dimension four, generally nonzero. New source cancellation, not new coordinates.
11. [Bernal–Sánchez v3](https://arxiv.org/pdf/gr-qc/0401112v3#page=2), p. 2 Thm 1.1: global hyperbolicity gives smooth spacelike Cauchy splitting.
12. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), pp. 1–2 Thms 1–2, pp. 4, 8 conventions: global hyperbolicity and timelike completeness for Thm 1, smooth isometric embedding into same-dimensional continuous time-orientable target; Thm 2 does not imply every incomplete curve has a boundary endpoint.
13. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3–11) and following paragraph: Dirac weights, scheme-dependent box, unchanged Euler coefficient; either allocation allowed, theirs matter. Do not import their Euclidean state or finite-term normalization.

**Unchecked texts:** APS PDFs returned 401 for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) and [published Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339); [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) did not supply a readable PDF. The [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower item, retracts broad probability-finiteness statements following (3.3); not the original derivation. No inference from abstracts.

## 7. Evidence order and limits of verification

I checked [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, the [January 1 closeout](../../logs/20270101T110003Z.md#cauchy-chart-review) `b84e70d324a9` and [later evidence](../../logs/20270101T120003Z.md#from-residual-bounds-to-a-joint-stress-bound) `4f910bf8b8f6`. Only the first section of [January 2](../../logs/20270102T020003Z.md#a-joint-bound-for-either-field-list) `5527a02e2161` concerns E1–E2 above; **not v12**. The original read-only checkout's manuscript is v11. The [public path history](https://github.com/benbromhead/alcubierre_metric/commits/9443518cef22d995c357e6f40ddbd3c869c381eb/research/papers/cauchy-chart-counterexamples.md) I saw ends at v11, not this local digest. I hashed the public revision texts, compared reports 5–22 with the public v11 blobs and checked their stated target hashes. v1 reconstruction not independently recovered; v2 `73387c733` → `8d43cbdf2bfc`. SHA-256 prefixes:

| v | public revision | manuscript | correctness / physics |
|---|---|---|---|
| 3 | `a1d557c74` | `31ceb7f62550` | 5/6 `b8c73adef09d` / `5af7e2dc8f4b` |
| 4 | `c1b15f5dd` | `94d748ebf8d8` | 7/8 `e1f7b3bd59b4` / `f3619a045167` |
| 5 | `e0714ad13` | `1593bded85df` | 9/10 `515d5da8cfb3` / `428f552d12f6` |
| 6 | `fd14648b7` | `5044d0a0b4fa` | 11/12 `b7a3729fd4f1` / `29ce2ad4ca55` |
| 7 | `e640c8110` | `e5a502844497` | 13/14 `4dae21ceeea4` / `0ecd9f4ee094` |
| 8 | `09422c6ca` | `d6c474055ddc` | 15/16 `d9decd8ae246` / `27f722682c05` |
| 9 | `3c3deef79` | `20f98017e605` | 17/18 `c66c96822437` / `d9a370ea7731` |
| 10 | `259d91172` | `1569533a7ea2` | 19/20 `4b5c60ee3d6a` / `9fcfe96b3a64` |
| 11 | `9443518ce` | `236eff816ee2` | 21/22 `f93a12c5c01d` / `aeee49f33cd1` |

**H1.** The [immediate parent](https://github.com/benbromhead/alcubierre_metric/blob/70115021407ca2fe25ea69b602308cf72bdfece2/research/papers/cauchy-chart-counterexamples.md) hashes to `1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd`. [Public v11](https://github.com/benbromhead/alcubierre_metric/commit/9443518cef22d995c357e6f40ddbd3c869c381eb) and reports [21](cauchy-chart-counterexamples.review21.md), [22](cauchy-chart-counterexamples.review22.md) agree with the full digests in v12 §6. That does not bind the present review publicly.

**Inputs.** For the four roots plus the separate corner certificate I fetched raw `Challenge.lean` and `src/Main.lean` at [1b88a664](https://github.com/benbromhead/alcubierre_metric/tree/1b88a664e3eb4698080826048881fd823fdd6fc6/research/proofs); bytes agree with the read-only exports. At that snapshot and v11, the public framed blob hashes of all nine files per project match for all 12 projects below. I compared seven raw SHA-256 values with each checksum file and receipt map, statement/proof bindings, modes, exit codes, checker lists and configurations. I checked the chronology by read-only status for the following five projects: challenge integrity intact; internal creation, proved attempt and plain/paranoid finish, UTC 2026-12-12 except cert on Dec 13, not signed public chronology.

| Project, Challenge/Main root lines | SHA-256 prefixes | Created → attempt → plain / paranoid |
|---|---|---|
| [wedge](../proofs/anec-m2gh-wedge/) 270/2451 | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59 |
| [corner](../proofs/anec-corner-nec-gh/) 269/3918 | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15 |
| [G3](../proofs/anec-m2gh-wec-gap/) 272/2078 | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17 |
| [shift](../proofs/anec-m2gh-dswave/) 273/4446 | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14 |
| [cert](../proofs/anec-corner-cert/) 57/134 | `621531f0e5a3` / `b4eb2041eccf` | 02:43:31 → 362 02:43:58 → 352 02:45:15 / 355 02:52:01 |

The four core paths start in the [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs); only three receipt files differ there from the [update](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs), G3 unchanged. All 36 core blobs match at `7e939fc1` and 72 including four corner auxiliaries at `ac594619` and `09422c6c`. The private pre-backfill revisions and attempts are internal-only where recorded, otherwise unavailable, **not publicly replayable**.

All 12 exports give Lean `leanprover/lean4:v4.35.0`, Mathlib input `v4.35.0`, resolved revision, Lake pin and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. The eight resolved transitives agree with the [upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible `dfa4f3819`, LeanSearchClient `d6b4c7be5`, importGraph `a41f0e9a4`, proofwidgets `df72b022e`, aesop `4a174c490`, Qq `dce0ad79c`, batteries `66e469188`, Cli `c24fe6078`. Configurations: `Challenge` versus `Main`, one named theorem each, nanoda enabled; only `Classical.choice`, `Quot.sound`, `propext`. Plain lists nanoda and lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Records accepted, exit 0. [Archive limits](../proofs.md) `75d5b37ce8ae`: this is not independent replay or authentication of historical caches, checker builds or package contents. Reconcile the manifest warning.

**Definitions.** Common Challenge 1–221 identical, Riemann and (1) at 19–64; affine nonzero null curve on the whole real line, AC timelike exclusion and integral 103–134; smooth Lorentzian chart, timelike coordinate differential, symmetry, conservation, all-component field equation and integrability of the **total** 158–191; one smooth positive conformal pullback without surjectivity and residual NEC 199–221. WEC includes null at 225–237, bounded-clock endpoint tests on locally AC future causal curves with positive time speed a.e. at 247–265 (corner 242–260). Challenge holes are statements, not proofs. Wedge Main 1724–30, 2451–59 swaps roles with negated inputs, density `pO`; corner 3714–18, 3771–85, 3918–42 uses the integrated step, overlap term and NEC only. G3 2078–93 includes $\beta=0$ (first endpoint zero), excludes $-\alpha$; open FRW comparison only. Shift 3852–62 has `LD` multiplying $\eta$, hence $-\rho_D/Z_D$; 4446–86 uses the **same** pulled-back witness for WEC and NEC. Wedge/G3 only negate the WEC version directly. No state, split, extension, derivative, whole-sheet, DEC or SEC certification.

Cert 31–57 supplies scalar inequalities, interval integral and whole-interval nonintegrability only. Further accepted pairs: `anec-corner-{plane,sym,interface}` 234/248, 250/257, 266/267 for restricted algebra/endpoint tests; `anec-wgh-full` 139/140, `anec-wgh-mirror` 374/376 for amplitude plus Cauchy under NEC; `anec-wedge-bag` 188/190 uses `A_complete` for every nonzero null datum, not `A_gh`; `anec-frw-rigidity-kernels` 150/152 scalar only. I inspected v12 §6.1's metric reduction including the $12q$ clearing local to its code, mixed square, trace Hessian, divergence and joins. Factors $4,2,2b_D$ are constant under the supplied derivations; $d[U^2(1-\tanh^2\chi)]=0$ in the shift, and the AdS metric contribution retains $p_\xi-N_\xi$ in the overlap. This supplies a reproducible reduction, not a proof about global domains. No supplied programs or Lean jobs were run.

## 8. Request dispositions on this digest

Historical R20 prefix implicit. Pass means only for the stated result on these bytes. Other papers retain their own decisions.

| Requests | Disposition |
|---|---|
| v11M1 | Incorporated §4.1. Retain residual NEC qualifier; reflected cut in §5 above disproves its deletion. |
| v11M2 | Incorporated §4.2. Trace obstruction global on throat and corner, every event on shift only. |
| v11M3 | Partial: evidence and reductions available; release open under v12P2. |
| v11P1 | Incorporated §§4.3–4.4. Explicit countertest and separate residual/six-way tests check out. |
| v11P2 | Open under v12P2, especially human assessment and exact-digest reconciliation. |
| v11E1 | Pass (16a), maxima not monotonicity, strict inequality and no observer supremum, §2 above. |
| v11E2 | Pass §4.4 by independent trace calculation, including exceptional linear term, neck equality and threshold switch. |
| v11H1 | Pass for v11 and its parent only, §7 above. |
| v11H2 | Resolved in the manuscript key: $C_c$ is the extra traceless stress, $C_{\rm cap}$ a different moment; do not carry over report 22's collision. |
| v12E1, v12E2 | Separate evidence supported in §§2–4; do not ascribe the general lists, constrained variant P1, or any certificate to v12. |
| v10M1/P1, v10P2, v10M2/E1, v10P3 | Pass §§2–5: one-ended countertest, embedding convention, all-frame shift and growing stress at small curvature. v10E2/E3 separate; no Lipschitz or sharp spatial result needed or transferred. |
| v9M2, v9P1/P2, v9E2, v8P1 | Pass §§3.4, 4.3–4: timelike escape, neck versus integral, positive field tail and compensated assignment. |
| v9M3/E1/E3/E4, R22v6E3/v7E1, R24v7E3/E6 | Preserve contact radius versus two leaves, field ratio $q$ versus sum ratio $rq$, zero compensator at $rq=-1$ and floor contact $rq=-23/32$ versus integral zero. No independent certification of stronger cap subdivisions, Jacobi or continuous-extension claims. |
| M2/P4, v2M2/P2, v3M2/P3, v5M1, v8E3, S08e/S10e | Local pass: scoped numerical abstract, one notation key, numbered sources, planar versus wave and Friedmann clocks, $\xi_{\rm int}$; null generator does not require null differential ($-2C_0''Y_0^3/L^2$). Not a series-wide rendering check. |
| M3/P3, v3M1, v4M3/M3a, v5M2, R2/R3, S10b/10.1/10.6 | Pass quantitative scales, zeros, minima and joint exclusion for these witnesses only. |
| M4/P5, v4P3/P3a/P3b, v6P1, v7M2 geometry, v8E4, C13.1–2, R4/R11b/S02a, R24v6E6 | Pass §§2–3.5, proper image, two-sided lines, forced intervals and local plane. R6/R16c/S01b: Lorentzian fiber, no spatial hemisphere conclusion. |
| P2/E1, v2M1/P1/P2.1, v3P1/P2, v5P1, R5/R11a/S02b/S03c–d/S10d/10.7 | Pass conditional dictionary, split signs, scalar normalization and limited source tests. Decline state, massive-field or stability inference. |
| v3M3, v4P2b, v5P2/P2.1 | Pass inclusive DEC, vacuum and traceless test. Reject old 1509, −1728; independently obtained 1586, −1824 in (19). |
| v4M3b/P2/P2a, v6M2, v7M2 stress/P1/P2/E2, C13.3–4, v8E1/E2, R24v6E5 | Pass (17a–b), (18), tangent exception, incident energy and weighted contrast. v7E3 shooting strip and additional zero counts remain separately unchecked. |
| M1/P1, v3P3, v4M1, v8P2, R14a–c, R19a/a.1/b, S08a–d | Scoped hypotheses in §5 pass, not an application of weighted splitting here or a sharp universal ceiling. |
| v4P1, v7E1, v8E5, R7/R9, S02c/d/d.1, A02-N1, S10a/c/10.2/10.3/10.8/10.10 | Retain as non-Friedmann companion evidence within Track B. No analytical WEC priority over A02, general optimization, propulsion, pipeline or fourth non-Friedmann chart. Product bridge qualified in §6 above. Keep P05 separate. |
| R22v4M1/P1, R22v5M1, R24v5P3/E6 | Distinct stationary neck and signed comparison pass subject to cited cap bounds; no DEC or scale transfer. |
| R1/R11c, v3M4, v4M2/P4, v5P3, v6M1/P2, v7M1/P3, v8M1/P3, v9M1/P3, v10M3/P4, R8, S10.4/10.5, S12a–c | Partial/open v12P2. Public inputs are not independent clean replay, authenticated history, reconciliation or human approval. |
| S11a/a.1, S10.9, S11b/b.1/b.2/b.2a–f/b.3/b.4 | Partial/open. Primary-text gaps above, standalone Simon, full radiation/branch reconciliation, off-shell lapse variation, Jordan-frame focusing and stability not established. R10, R12–13, R15–18, R19c–f, S01a/c/d, S03a/b/e, S04a–d, S05a–d and remaining sibling tasks stay with their drafts. |

**Bottom line.** The results distinguish the geometry, a conditional assigned matter sum and a controlled semiclassical prediction. Only the first two are supported in the stated senses. Neither this agent review nor the additional example is a release decision.
