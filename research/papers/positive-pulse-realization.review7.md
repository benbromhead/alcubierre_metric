<!-- review: correctness 8b9dbe44f9723e4ccfc7d168f10221327b5e434bfcfd81ac746ac318b76306c8 -->
# R21 · Correctness review of *One positive kinetic law for a pulsed shift and four signed loadings*

**Independent agent assessment, v5 [1]. Verdict: scoped mathematics passes; hold external submission.** Not peer review, a Lean replay, or a decision on another role's report.

## Abstract

On $(-1,121)\times\mathbb R^3$ with slope $-10^{-3}$ and $\rho=\mu/10^4$, I found no counterexample to the three different quantifier blocks. I recover $\mu<7.2\cdot10^{-8}$ necessarily, and sufficient separate weights $h=10^{-22},\epsilon=10^{-5}$ through $1.9\cdot10^{-12}$ for the specified extensions. A normalized fixed smooth operational time average loses an extra power in the setting difference compared with its individual packet integrals: sharp $O(\epsilon\mu^4)$, not a uniform lower bound. The separate spatial cancellation handoff works with the support qualification below. At $\mu=5\cdot10^{-13}$ and $L/\ell_P=3\cdot10^{17}$ the central relative test passes 1%; the uniform edge tests fail. No complete loaded development, detector, public v5 replay or human approval follows.

| Symbol here | Meaning |
|---|---|
| $a,\Omega,L,\ell_P$ | positive slope magnitude, conformal factor, length unit, Planck length |
| $j,g,N,b$ | operational and Einstein metrics, operational unit normal, positive-direction shift coefficient |
| $s,\sigma,\mu,\rho$ | setting, polarity, integrated on drift, launch radius |
| $H,h,\epsilon$ | material block, selector coefficient, probe loading |
| $D,T,\Pi,\mathfrak w,Z$ | translated distance, sample time, packet kernel, time weight and its integral |
| $k,R,\eta_b$ | spatial wavenumber, shell radius, centered smoothing density |

Equation and section locators without a source number refer to [1]. Request groups below use the original R21 prefixes, not retrospective approval of older drafts [2–3].

## 1. Reduction and formal scope

**R21M3, R21v2M1 — addressed, §§1–4, 6.** I compared [4] lines 8–185, 198–240 with [5] 266–310 and the submitted declarations (Main 7170–7238 and 1842–1960 respectively). The normalized shared definitions through `Loaded` and each root's statement match across the corresponding sources. The spatial cutoff is constrained only at nonnegative radius, not assumed monotone. Comparison uses arbitrary smooth pairs with equal displacement and time derivative and $m\ge0$, an interior forcing time, and a closed reach inequality, not an actual path. Existence allows **real** drift and compact smooth velocity with zero displacement, but requires the equation only on the open slab. The last existential fixes the entire law before both Booleans. `Inputs` includes the plateau through $t<122$, a flat sample only away from the center through 120, and a nonzero seed; the specific seed derivative, calibration, clock, sign tests and **lower** half of (10) are root clauses. `Loaded` uses the componentwise target derivative, not just a trace. The displayed inverse and determinant in (1) give the arrays and density factors; these identifications and the four material equations are not separate root outputs.

Main [4] 7097–7152 chooses a tolerance, takes the minimum against a cap, reconstructs for that drift, trims, then supplies one pair; the earlier call at the cap supplies hypotheses, not the final witness. Receipt 162 assumes inputs and magnitudes for its mission part and exports the general mixed bound. Its modified extensions differ **outside** the slab. Receipt 177 does not export that general bound, arbitrary numerical choices, (10a), or (15)–(23).

Subtracting solutions gives $N V=\operatorname{div}Z_s-b_x V-P$ for gradient row $Z_s$ and residual $P$. In (5) the two positive longitudinal overshoots have material derivatives $b-mI'$ and $-b$ respectively when active. Their squares are $C^1$ across contact. The inward time derivative of the gap dominates the spatial flux by $|V Z_s|\le\mathcal E$; the three shift terms cost at most $3B_1\mathcal E$, and the value term at most $\mathcal E$. Thus damping wins even when forcing touches the zero-weight boundary. Vertical approach recovers the tip. In (6) projection commutes with differentiation, not variable multiplication. The gradient constraint yields the missing $-\nabla b\,\partial_xW_n$ row. One derivative for the tail and one for the operator explain grade $l+2$. Higher-grade summability permits inversion; no projected support is assumed. Main 3124–3142, 3183ff. cuts off in **time first**, then comparison on the flat annulus obtains the collar; dilation by negative time is valid for the flat equation. The nearest periodic image starts at least $2D_{\rm box}-R_0$ away from the origin.

**R21M1, R21v3M1, R21v2M4 — addressed, §§3–4.** Only the velocity is radial. At the opposite equal-radius point the on field is flat and silent at $t_+$, unlike at $B$. The positive-response infima from launch are not attained. Projecting a causal curve contracts transverse displacement to its radial difference; integrating the continuous shift gives the interior derivative even for absolutely continuous paths. Negative $m=-1/2$ breaks the subinterval inequalities despite the null axis, and negative launch radius invalidates the signed bound derived from a square. Both restrictions are now explicit. For the closed aperture, triangle inequality restores the same $120-w$ outgoing reach and $r^2\le134$. The late axial sample reaches both limiting offsets: on fails strict positivity at radius $\rho$, off remains zero through $\mu-\rho$. Integrating $[\rho/4,\rho/2]$ gives $3\rho^2/32$ before the exponential and distance factors, hence (10a) for probability measures, including a point mass.

## 2. Positivity, scales and extensions

**R21M2, R21v2M2, R21v3M2 — addressed, §§4, 5.3–5.4.** The selector is locally constant wherever the two geometries or wave gradients might differ. Else both branches coincide locally. This explains cancellation and zero force; the gate interpolates **squares**. The calculation below contracts the connection of $\Omega^2j$ directly and then changes frame. At the midpoint transverse wall the operational normal and positive axial null contractions are $-4\mu^2$ and $-16\mu^2-8\mu/35$. At the quarter-time transverse wall the $xy$ correction is $\omega'b_y$; at the quarter-radius wall the background evaluated on $(N,e_1)$ contributes $ba^2/\Omega^2$, not zero. On axis, $\operatorname{Ric}(g)_{11}=b_{tx}+b_x^2+3\omega'b_x+a^2/\Omega^2$ at (20). The rational lower estimate before the quadratic loss exceeds 14.19. Peak core speed $2\mu<1$ first excludes the large branch, then $B_{\rm w}>13.89$ gives the stated ceiling and $2.25\cdot10^{-9}$ for the entry budget. This tests a spacelike direction of the positive pullback, not just NEC.

Projection of the odd integrand's derivative on $1,\sqrt3\nu$ gives $U_t^2+3|\nabla U|^2\le M_v^2$, sharp at the center. The maximizing reciprocal bump argument $(3+\sqrt7)/2$ gives $M_v\simeq0.55223844$. The inverse-background rank-one test thus requires $\epsilon<0.003137$, not sufficiency after selector subtraction. The integer upper sum below divided by $5\cdot10^{14}$ is below 0.14887: right endpoints overestimate the increasing integrand, truncating the positive denominator series and ceiling each quotient also round upward. This gives the universal $5.05\cdot10^{-29}$ ceiling. No extremum of the joint problem is identified.

**R21v2E1, R21v3P4, R21v3M3, R21v3P5 — addressed, §5.4.** The launch sample forces $C\ge1.9785$ in (12); the common taper at the origin gives $a/2+4t_c(1-at_c)>615$. At fixed $y_b=332.6$ the entire cap transition is above 11 where the seed derivative is constant; reflection replaces it exactly by its midpoint. Differentiating that midpoint at fixed position, not following the trim, gives $|q_t|\simeq1454.67$. The last two are off-slab samples for (7), not universal costs. Since the band does not multiply the subtractions, (12) then forces $\epsilon<1.216\cdot10^{-7}$ and magnitude below $4.72\cdot10^{-36}$. The gains above 34 and 82 compare identical unsigned fields against **that recipe**, not against arbitrary $h=\epsilon^2$.

For sufficiency the frame counts $1348,1608,1316$ plus conformal change fit $1700|m|$; two basis changes and the shifted background cost at most $(9\cdot1700\cdot1.002^2+6a^2)|m|$ after scaling. Third spatial partials cost at most $2\mu(20000+600/17+12/17^2)<10^{-6}$. For all-time pre-trim linear solutions [6], the gradient defect transports homogeneously. Compact strip support removes boundary terms. At derivative order $p\le2$, $j_{\rm hit}\ge1$ coefficient hits in advection leave $p+1-j_{\rm hit}$ derivatives and weight $(\rho/4)^{j_{\rm hit}-1}$; zero-order hits leave exponent $j_{\rm hit}$. The block norm is at most $\sqrt3$ times the coefficient bound, not a sum of four maxima. Leibniz totals $3,4$ and ten rows give $1/2+\sqrt{10}(3+4\sqrt3)<33$ for the norm growth through one pulse. For $z_i=(\rho\xi_i/4)^2$, twice the multi-index weight minus $(1+\sum z_i)^2$ is $1+\sum z_i^2$. The reciprocal majorant and the displacement gradient weight integrate to $2\pi^2/(\rho/4)^3$ and $2\pi^2/(\rho/4)$; the latter pole is integrable. The resulting pre-trim bounds below leave room for the $2000$ product-rule cost. The trimmed bounds $17,10^7$ justify both $C=10^{18}$ and independent scaled costs $(3.04,1,2.89)\cdot10^{-8}$ including curvature. Each fits $a^2/32$. The slab minimum is $h$ for either choice, whole-target infimum zero. The point and shrinking-aperture suprema are $\Theta(\mu^2)$ by (20b) and launch positivity, varying the law.

**R21P1, R21v2P2, R2–3, S10b,d/.1/.6 — addressed.** The last three output rows test (21) together, including the linear null term. Both choices pass at packet radius 15 Planck lengths; the untied point interval rounds outward to $[3.43\cdot10^{-42},1.92\cdot10^{-41}]$. Neither $v''/v$ inside the edge nor $\partial_y^2\mathcal W/\mathcal W\sim4/(18-y)^4$ is uniformly controlled at finite scale. No division at a zero or global bound inferred from a sample.

**R21P3, R21v2P1, R21v3P3, R5 — addressed, §§5.1–5.3.** In $(-+++)$ the four coordinate scalars plus selector and probe carry the negative action sign with positive kinetic matrix. No potential, cosmological, anomaly or finite curvature terms, quantum species assignment or order reduction. Frame stresses in Planck units scale by $1/[8\pi(L/\ell_P)^2]$. Hessian symmetry cancels both differentiated-gradient terms in (15); the remaining target derivative includes the $-F'(\partial\psi)^2/2$ force. Only after both auxiliary equations does invertibility of the material differential finish the Bianchi argument. The exterior density $3M_*^2a^2/(L^2\Omega^4)$ has infinite proper-volume integral.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each kinetic block and sum even off shell; both slab Einstein tensors of $g$; slab residual; flat operational tensor | yes | yes | yes | yes |
| On operational tensor on either domain; both all-time Einstein tensors of $g$ and their specified residuals | no | no | no | no |
| Unspecified operational matter or quantum split/residual | unknown | unknown | unknown | unknown |

Diagonalization gives null and trace-reversed timelike squares and density bounding flux. One negative null contraction defeats all four global tests by continuity. Subtracting nonnegative kinetic null stress cannot repair it. The residual is not new matter.

**R21P2, R21v2M3, R21v2P3, R4, S10.7 — addressed, §5.6.** Longitudinal saturation excludes timelike competition on every axis segment. Both slab cuts are finite in both affine measures and extendible. Bounded speed gives Cauchy slices; the geodesic log-speed estimate and divergent tail integrals give causal completeness only on the specified continuations. [7] then gives $C^0$ inextendibility. At 123.25 the Einstein null contraction is approximately $-2.484$; integrating by parts on the complete axis leaves $-2\int(\Omega')^2/\Omega^4\,dt$, not a loaded violation. Reciprocal-factor convexity limits future affine reach to 679.151439 only in the fixed-cone chart. Separately the radius-2000 sphere has both expansions negative. [8] reverses curvature order and contraction together; its averaged normal pairs as minus half the expansion. Noncompact Cauchy surface, retained achronality, time orientation and null convergence are essential for that application, not an identification of the incomplete ray.

**R21v2P4, R21v3P2, R21M4, R21P5, R21v2E2, S08e/S10e/.8 — addressed.** The named index, radial variable, grade, drift, tolerance, profile and box collisions are resolved. Operational increments at a mark and fixed interior coordinate differ by $\sqrt{1-b^2}$; Einstein increments add $\Omega$. For (7) the untapered sphere at $B$ gives $sS(t-10)$ before the pulse. Switching is not localized at launch; polarity is invisible in stress. At rider arrival the offset $\mu/2>\rho$ silences both settings. No detector or late decision.

## 3. Fixed windows and separate P12t.24–24b

**R21v5M1 — §5.8 passes, analytical only.** The cylinder goes beyond both formal cutoffs. The weight still misses the sides since $120.5<121$; compare with the untrimmed translate. The forcing point would have $-1.6\le Y_1\le2.5$ and squared radius at most $6.25+20.6^2-16.5^2=158.36<289$. Integrating (22) supplies a third power of $\rho$, not two. Interchanging integrals gives the even moments in (23); the $T$ weight cancels distance because the odd moment vanishes. Constant and quadratic plateaus give opposite strict contrasts since the latter derivative is $\mathfrak c_0-\rho^2\mathfrak c_2/D^2>0$. The distance drop lies between $0.99\mu$ and $\mu$; the derivative estimate is uniform for a fixed weight. For the constant plateau I get the limiting coefficient $2.43755\cdot10^{-18}$ before normalization and a conservative normalized upper bound $1.354\cdot10^{-71}$ at the example. This is not uniform over increasingly narrow windows. [9] uses displacement, not velocity data.

On the diameter, convergence of the differentiated kernel average forces $(\mathfrak w(D)/D)'=0$ under pointwise little-oh cancellation. The compact-sub-ball converse avoids endpoint leakage. At the center subtract the linear part **without renormalizing**. In the first surviving Taylor term $|-1+\xi/10^4|>|\xi/10^4|$, so the sign is $(-1)^n$ times the coefficient. A one-sided flat remainder is missed on and seen off, strictly, while bounded by $e^{-1/\rho^2}$ on that half-packet. Thus formal jet vanishing cannot imply exact cancellation.

**R21v5M2 — outside draft, handoff passes with a minor wording qualification.** Multiply $T+\sin(kT)$, $k=20\pi$, by the same plateau cutoff. The scaled reading $Z\sigma\bar\psi_s/(\epsilon\rho^3)$ equals $\mathfrak c_0+A_\rho\sin(kD)/D$, with $A_\rho=\int\Pi(\xi)\cos(k\rho\xi)d\xi>0$ since $k\rho\le20\pi\cdot10^{-6}$. At $B$ the scaled difference is $-A_\rho\sin(k\mu)/(120-\mu)<0$. For center distance $D>R$, substitute $l^2=D^2+R^2+2DRu$ in the uniform cosine integral. This gives
$$
\frac1{2DR}\int_{D-R}^{D+R}\sin(kl)\,dl=\frac{\sin(kD)}D\operatorname{sinc}(kR).
$$
A second radial average multiplies by $\int\eta_b(x)\operatorname{sinc}(k|x|)d^3x>0$ since $|x|\le.005$. Thus at $.04,.05,.06$ the averaged signs are negative, zero, positive; polarity survives even at the zero. Maximum support radius $.065$ fits. Say **smooth nonnegative**, positive in the open annulus for an interior-positive bump, not strictly positive throughout the ball or on the closed support boundary. This disproves uniqueness from a single spatial average, not open-ball rigidity. [10] §1 (2) inverts a factor singular at the zero; (4)–(5) instead give precisely this forward multiplier in three dimensions for Helmholtz solutions. Only the sine term solves that equation. No novelty of the mean theorem or detector claim.

## 4. Evidence and remaining dispositions

**R21M5, R21P4, R21v3P1 — addressed, §5.7.** [11] already gives the unconstrained identity-graph Ricci action, $1/\kappa=M_*^2$, and invertible Bianchi step. [12] changes the covariant variation sign in v2 (3); tracing (16) at zero multipliers and potential gives $\mathsf A=-M_*^2\operatorname{Ric}$ with the opposite kinetic convention, without using ill-defined off-diagonal quotients. [13] has moving center, ADM shift $-b$, opposite extrinsic curvature and stress rather than Einstein normalization. [14] fixes causal equations; projected density and momentum are not all scalar data. [6] uses past-directed temporal gradient, positive symbol on the cone of $dt$; here its least eigenvalue is $\xi_0+b\xi_1-|\boldsymbol\xi|$. Theorem 5.3 controls the actual past before the tip; closed support alone would not give an intermediate nonzero forcing point. The contribution is simultaneous positive encoding, not general propagation or reconstruction priority.

**R21M6, R21P6, R21v2M5, R21v2P5, R21v3M4, R21v3P6, R1, S05a analogue, S12b/S10.4 — partial; R21v5M3 release hold.** The unsupported register attribution is gone. I checked public HTTP file hashes and revision metadata [15], not historical execution. Both pairs at backfill matched; v1 and its two adverse reports were added together in its child, still v1 at `1e9312c8`; its child adds v2 and reports 3–4. V3 adds reports 5–6; v4 has no completed pair. Public `main` returned v4, not this v5. Draft SHA-256 prefixes in order: `3edc85796c347a6e`, `f6cfc38a83a70756`, `939c8f749dc31a66`, `0929bb01ef70c825`, then the exact marker above. All six local report hashes and corresponding public versions agree with §6.

| Receipt | Challenge, Main, receipt SHA-256 respectively |
|---|---|
| 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0` · `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` · `657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70` |
| 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679` · `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` · `ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce` |

Both v3 and v4 public snapshots match all seven inputs per project, checksum lists and receipts. Both maps agree with the bytes including `Statements`. Plain accepted exit 0, `nanoda` and `lean-default` are **reported**. Configurations compare `Challenge` to `Main` for `Mission.one` and `Mission.positive_realized` separately, permitting `Classical.choice`, `Quot.sound`, `propext`. Lean v4.35.0; identical nine resolved records in [4–5], Mathlib `inputRev` v4.35.0 versus Lake request, resolution and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. [16] matches the bump definitions. Attempts 195 error → 196 proved and 208 proved are reported history only. Failed submissions, original caches, dependency checkouts and full checker logs are unavailable here. Require public candidate history, clean independent replay with actual revisions and checker versions, logs and manifest-warning reconciliation [17].

**R21P7, R8, S12a,c/S10.5 — open.** This is one role only. Require a distinct same-digest physical assessment and calculation, reconciliation and dated human QFT-on-curved-spacetime specialist review before submission. **R6–7, R9, S10a,c/.2/.3/.10, S11a,b/S10.9:** keep this classical pulse separate; no missing hemisphere, anomaly species, Jordan-frame matter or reduction-of-order hypothesis. Decline importing cosmology or stationary tests (S01–04, S05b–d, S08a–d, R10–19); no sibling dispositions changed.

## 5. Independent runnable calculation

Command: `bun check.js` with the following standalone block as `check.js`; executed in isolated Bun 1.5.0 JS cells. No project code or packages. Polynomial keys are sorted jet letters: `B` shift, `a`–`d` first derivatives, uppercase from `E` symmetric second derivatives, `w,W` log-scale derivatives. Cancel the conformal factor before differentiating twice-Christoffel `G`; `R` is four times Ricci, `K,O` twice the frame matrices. Integer coefficient arithmetic is small; the upper sum uses BigInt. Remaining rows are floating illustrations, not bounds. The shell check uses an enlarged phase offset $0.2/k$ for conditioning, **not** an admissible joint witness; the tiny nonzero quadrature residual at $.05$ is not evidence against the exact integral. This symbolic check is not a Lean certificate.

```js
const I=[0,1,2,3], S=I.slice(1), eq=(i,j)=>+(i===j)
const terms=p=>Object.entries(typeof p==='number'?{'':p}:p)
function add(...ps){const h={}; for(const p of ps)for(const [m,c] of terms(p)){h[m]=(h[m]||0)+c;if(!h[m]) delete h[m]}return h}
const sum=(a,f)=>add(...a.map(f)), v=m=>({[m]:1}), mul=(...ps)=>ps.reduce((a,p)=>sum(terms(a),([m,n])=>sum(terms(p),([r,s])=>({[[...m,...r].sort().join('')]:n*s}))),1)
const b=v('B'),w=v('w'),W=v('W'),d=i=>'abcd'[i],h=(i,j)=>String.fromCharCode(65+4+4*Math.min(i,j)+Math.max(i,j))
function D(i,p){return sum(terms(p),([m,n])=>sum([...m],(x,k)=>{
 const j='abcd'.indexOf(x), y=x==='B'?d(i):j>=0?h(i,j):x==='w'&&!i?'W':''
 return y?mul(n,v(y),v(m.slice(0,k)+m.slice(k+1))):0}))}
const M=f=>I.map(i=>I.map(j=>f(i,j))), J=s=>M((i,j)=>add((i?1:-1)*eq(i,j),mul(-eq(i+j,1),b),mul(s? -eq(i,1)*eq(j,1):eq(i+j,0),b,b)))
const g=J(0),inv=J(1),dg=(i,j,k)=>add(D(i,g[j][k]),mul(2*eq(i,0),w,g[j][k]))
const G=I.map(k=>M((i,j)=>sum(I,l=>mul(inv[k][l],add(dg(i,j,l),dg(j,l,i),mul(-1,dg(l,i,j)))))))
const R=M((i,j)=>sum(I,k=>add(mul(2,D(k,G[k][i][j])),mul(-2,D(j,G[k][i][k])),sum(I,l=>add(mul(G[k][i][j],G[l][k][l]),mul(-1,G[k][i][l],G[l][k][j]))))))
const frame=M((i,j)=>add(eq(i,j),mul(eq(i,0)*eq(j,1),b))), A=M((i,j)=>sum(I,k=>sum(I,l=>mul(frame[i][k],R[k][l],frame[j][l]))))
const K=M((i,j)=>add(mul(eq(j,1),D(i,b)),mul(eq(i,1),D(j,b)))),O=M((i,j)=>add(K[i][j],mul(-2*eq(j,1),D(i,b)))),t=D(1,b),N=p=>add(D(0,p),mul(b,D(1,p)))
const F=M((i,j)=>!i&&!j?add(mul(-4,N(t)),mul(-1,sum(S,k=>sum(S,l=>mul(K[k][l],K[l][k])))),mul(-12,W),mul(-4,t,w)):
 !i||!j?add(mul(2,sum(S,k=>D(k,K[k][i+j]))),mul(-4,D(i+j,t))):
 add(mul(2,N(K[i][j])),sum(S,k=>add(mul(K[i][k],O[k][j]),mul(-1,O[i][k],K[k][j]))),mul(2,t,K[i][j]),mul(4,w,K[i][j]),mul(4*eq(i,j),add(W,mul(t,w),mul(2,w,w)))))
const bad=M((i,j)=>add(A[i][j],mul(-1,F[i][j]))).flat().filter(p=>terms(p).length)
console.log('Ricci mismatches',bad.length)
const {sqrt,exp,PI,sin,hypot}=Math,out=(...xs)=>console.log(xs.map(x=>x.toPrecision(7)).join(' '))
let fac=1n,count=0n;for(let i=1n;i<=14n;i++)fac*=i
for(let n=1n;n<=500n;n++){
 let Q=0n,f=1n;for(let j=0n;j<=14n;j++){if(j)f*=j;Q+=fac/f*500n**j*n**(14n-j)}
 count+=(10n**12n*fac*n**14n+Q-1n)/Q}
console.log(count.toString())
const y=332.6,T=sqrt(500**2-.5-y*y),c=(190**2+y*y-T*T-.5)/(2*y)
out(T,c,4*T*(1-.0005*(c-y+T))-.00025*(T/y-1))
const E=exp(33e-6)*sqrt((4*PI/3)*(exp(-2)+3*(1.1/4)**2+6*(20/16)**2))
out(E,4*E/sqrt(PI),E/sqrt(PI),1.5*((3+500*sqrt(3)*2580)+1500*(.249/.876+2000))/.876)
const bump=x=>exp(-1/(1-x*x)),k=20*PI
for(const n of [512,4096]){
 let tail=0,m=0,z=0;for(let i=n-1;i>=0;i--){let x=(i+.5)/n,p=x*bump(x)/n; m+=(tail+p/2)/n;z+=x*x*(tail+p/2)/n;tail+=p}
 out(m,z,m/(120**2*1e12))}
const mid=(n,f)=>{let s=0;for(let i=0;i<n;i++)s+=f((i+.5)/n);return s/n}
const wt=x=>x*x*bump(x),sinc=x=>sin(x)/x,C=mid(4096,wt)
const avg=f=>mid(128,x=>wt(x)*f(.005*x))/C
const shell=(r,D,f)=>mid(512,u=>f(hypot(D+r*(2*u-1),2*r*sqrt(u*(1-u)))))
const D0=120-.2/k
for(const r of [.04,.05,.06]){
 const direct=avg(a=>shell(a,D0,D=>shell(r,D,x=>sin(k*(x-120))/x)))
 const factor=-sin(.2)/D0*sinc(k*r)*avg(a=>sinc(k*a))
 out(r,direct,factor)}
const mu=5e-13,rho=mu/1e4,L=3e17
for(const e of [sqrt(1e-6/32/(1+1e36)),1e-5])out(e*exp(-4/3)*rho**2/1920,e/Math.E*rho**2/(4*(120-mu)),e*exp(-4/3)*rho**2/2560,e/Math.E/L,2*e/Math.E/rho**2/L**3)
out(3e-6/.879**4/L**2,(16*mu**2+8*mu/35)/L**2,2/(rho*L)**2)
```

Observed output: tensor discrepancies, integer sum, trim event, energy/row/displacement/selector constants, two kernel grids, three direct versus factored shell averages, two amplitude/derivative rows, curvature and relative tests.

```text
Ricci mismatches 0
74432024105890
373.3319 11.04257 1454.670
6.386691 14.41322 3.603305 8963656
0.03510074 0.003920622 2.437551e-18
0.03510074 0.003920600 2.437551e-18
0.04000000 -0.0003850760 -0.0003850744
0.05000000 -1.352075e-11 -6.418400e-20
0.06000000 0.0002567186 0.0002567163
6.067426e-59 3.387110e-58 4.550569e-59 2.167750e-40 1.926889e-42
3.432254e-42 1.916039e-41 2.574191e-42 1.226265e-23 1.090013e-25
5.583715e-41 1.269841e-48 0.008888889
```

## 6. References and evidence locators

1. [Draft v5](positive-pulse-realization.md), SHA-256 in marker. [Fixed windows](../../logs/20261229T140002Z.md#L1-L29) LF slice SHA-256 `ed376ab578a78a1edef189199fc718849f6404f76008337298f3433333ee58c9`; [central jets](../../logs/20261229T190002Z.md#L54-L74) `b1660fe91f50398800ad694b7ff092729012c3c05c3e4a9a5bba1efa2abab948`. P12t.24–24b assessed as supplied, not a manuscript revision.
2. [Six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c5803a2`, [register](../../logs/003-review-requests.md) `f7b883ed06451fad`, [E1–2](../../logs/20261228T080002Z.md#L202-L203) `5aabd6f3c3e7f9fe`, [v4 disposition](../../logs/20261229T140002Z.md#L189-L254) `0afe9e77d5949120` (file SHA-256 prefixes).
3. Prior reports [1](positive-pulse-realization.review.md), [2](positive-pulse-realization.review2.md), [3](positive-pulse-realization.review3.md), [4](positive-pulse-realization.review4.md), [5](positive-pulse-realization.review5.md), [6](positive-pulse-realization.review6.md), hashes as in [1] §6.
4. [Positive challenge](../proofs/positive-pulse-realization/Challenge.lean), [Main](../proofs/positive-pulse-realization/src/Main.lean), [manifest](../proofs/positive-pulse-realization/lake-manifest.json), [177](../proofs/positive-pulse-realization/receipts.json).
5. [Intrinsic challenge](../proofs/intrinsic-causal-mission/Challenge.lean), [Main](../proofs/intrinsic-causal-mission/src/Main.lean), [manifest](../proofs/intrinsic-causal-mission/lake-manifest.json), [162](../proofs/intrinsic-causal-mission/receipts.json).
6. [Bär v2](https://arxiv.org/html/1310.0738v2), §1.1, Definition 5.1, Example 5.2, Theorems 5.3, 5.6, Corollaries 5.4 (12), 5.5.
7. [Galloway–Ling–Sbierski v4](https://arxiv.org/html/1704.00353v4), Theorem 1, globally hyperbolic timelike complete smooth metrics.
8. [Kunzinger–Steinbauer–Vickers v2](https://arxiv.org/html/1502.00287v2), Theorem 1.1, Remark 1.2(a,b), §1 curvature conventions.
9. [Kuchment–Kunyansky v1](https://arxiv.org/html/0912.2022v1), §2.2 (5)–(7), normalized spherical mean.
10. [Kuznetsov v1](https://arxiv.org/html/2004.03433v1), §1 (1), (2), (4), (5).
11. [Vasilić v6](https://arxiv.org/html/1507.03093v6), end §I, §II (1)–(6), Ricci after (10).
12. Nashed–Nojiri [v1](https://arxiv.org/html/2402.12860v1) and [v2](https://arxiv.org/html/2402.12860v2) (3), v2 (14)–(22).
13. [Alcubierre](https://arxiv.org/html/gr-qc/0009013), (2)–(10), (18)–(19).
14. [Low v1](https://arxiv.org/html/gr-qc/9812067v1), (2.2)–(2.3), Theorem 2.4, text after Corollary 2.5, §4 Corollary 4.1.
15. Public [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23), [v1](https://github.com/benbromhead/alcubierre_metric/tree/a1d557c745da75adde325e13337354989fd598c7), [pre-v2](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56), [v2](https://github.com/benbromhead/alcubierre_metric/tree/765f487609875dcc4dee51ec59e087584bc4f439), [v3](https://github.com/benbromhead/alcubierre_metric/tree/39b544fb5eb94667673eef753e96070ec3c9559d), [v4](https://github.com/benbromhead/alcubierre_metric/tree/e86e4b11cb4846e64c6e32d6ac19fa8003974573).
16. [Mathlib SmoothTransition](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean), `expNegInvGlue`, `Real.smoothTransition`.
17. [Archive limits](../proofs.md#what-the-archive-establishes), SHA-256 prefix `75d5b37ce8ae017b`.
