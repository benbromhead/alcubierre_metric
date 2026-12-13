<!-- review: correctness 92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7 -->
# R22 · Correctness review, cycle 2

**Independent scientific agent · revise and hold.** [A07i.4 v2](null-complete-bag.md), SHA-256 `92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7` (recomputed). I find no counterexample to the chart theorem, the shifted integral bound or the analytical completeness and inextendibility arguments. **The shifted tensor's pointwise row can now be resolved: NEC yes, WEC and DEC no, SEC no.** In particular a positive crossing average does not even imply nonnegative density at the neck. This is a new analytical review calculation, not a comparator clause. No independent replay, human peer review or submission clearance.

## 1. Dispositions on these bytes

| Request | Finding |
|---|---|
| R22M1 | Substantively addressed: proper open image vs unrestricted chart, slice vs two-sphere radius, units, amplitudes, existential threshold and derivative notation. Minor notation item below. |
| R22M2 | Addressed. Orientation, zero lines, crossing multiplicity and affine rescaling all check. |
| R22M3 | Addressed. Off-neck failure through 8 checks; not claiming sufficiency above 8 is correct. Separate existence refinement at 9 checked below. |
| R22M4 | Partial: exact export now public; original history, checker builds, replay and human review still open. |
| R22P1 | Addressed. The two different signs, the strengthened rational bound and the restriction on the box prescription check. |
| R22P2 | Addressed as a **conditional** state comparison, including the opposite retunings. No microscopic source follows. |
| R22P3 | Addressed. Both throat Planck tests, larger-coefficient Hessian and cutoff divergence check. |
| R22P4 | Addressed for the residual, including multiple on-shell scalars and zero exterior. New information for the shifted tensor below. |
| R22P5 | Addressed. No transfer from the older planar chart. The stronger assertions are analytical and [8] applies. |
| R22P6 | Wall precedent, slice notation, units and numbered references addressed; minor notation item remains. |
| R22P7 | Partial, as M4. This report supplies only the correctness role on v2. |

* **R22v2M1 — substantive refinement, §5.3 line 260.** Replace the three “undetermined” cells after independent checking of §3 below. At minimum fix WEC and DEC with the exact neck calculation; retain NEC as open if the extra polynomial/step argument is not adopted. The printed unknowns are not false theorem claims.
* **R22v2M2 — minor, §§1,3.** Reserve $v,n,k$ for absolute speed, Minkowski tangent and affine tangent. Use $\xi_B,d_B,j_B$ for the Bernstein variable, degree and index, and index the Taylor sum separately. Distinguish the local $m$ margin from $m_i$; $d_S$ already avoids the old slope collision. A common abstract heading alone does not settle the series-wide template.
* **R22v2M3 — release hold, §6.** Keep the public-input correction, but require the missing provenance, exact checker environment, independent clean replay, separate same-digest physical calculation and a human QFT-on-curved-spacetime specialist before submission. Re-review material changes. Do not propagate dispositions to Track B.

| Symbol in this review | Meaning |
|---|---|
| $A,r,L$ | $-\alpha>0,\ \beta/A\ge1,\ \sqrt{A/8}$ |
| $G,Q,D,Q_q,\mathcal T$ | Einstein tensor, prescribed (1) term, residual $G-Q$, putative field term, shifted $D+Q_q$ |
| $\kappa$ | $a_q/A$, nonnegative for the shifted test |
| $z,x,V,u,e$ | dimensionless slice radius, normal distance in $L$ units, radius derivative in $x$, potential (3), its branch parameter |
| $S,w,b,y,l$ | exponential in (3), $z-3/2,\ 43/2-z,\ -\log S,\ S'/S$ before cutoff |
| $a,c_1,c_2,c_3,Y$ | $u,zu',z^2u'',z^3u''',u-zu'/2$; primes here are radial |
| $\mathcal R,J_R,K_R$ | $L^2R,z^3\mathcal R',z^4\mathcal R''$ |
| $\Phi_N,\Phi_E,\Pi,\Delta$ | $L^2z^4$ times normal null contraction, density, normal pressure and density minus normal pressure, respectively, for $D$ unless labeled |
| $\mathcal N_0,\mathcal E_0$ | same scaled null contraction and density for $G-AH^{(1)}/6$ |
| $\sigma,n,a_*,\lambda,\ell$ | Minkowski norm squared, line tangent, $\eta(X_0,n)$, paper and formal affine parameters |
| $v,\mu,M,B$ | $\sqrt{1-u}$, positive layer measure and its moments in (9) |
| $f,F$ | scalar factor and algebraic null Ricci factor, not kinetic propagators |

## 2. Independent reduction and attempts to break the theorem

**Warp and signs.** From $X=\exp(\zeta)$ times the unit spacelike hyperboloid, the radial line element is $dx=Z\,d\zeta$ in $L$ units. The normal and slice sectional curvatures are $-Z_{xx}/Z=u'/(2z)$ and $(1-V^2)/Z^2=u/z^2$: the mixed connections are $-Vg_{ij}/(L^2Z)$ and $V\delta^i_j/Z$, and the unit slice has curvature $+1$. Thus twice the mixed Ricci entries times $z^2$ are $3c_1,4a+c_1$, and
$$
z^2\mathcal R=6a+3c_1,\quad J_R=3c_2+3c_1-12a,\quad K_R=3c_3-18c_1+36a.
$$
Twice the scaled Hessians times $z^4$ are $2(1-a)K_R-c_1J_R$ and $2(1-a)J_R$. Inserting the entries into (1), taking the trace with the slice repeated **three** times, gives
$$
\Pi=-3az^2+8(1-a)J_R+24(r-1)a^2+6c_1^2,\qquad
\Phi_N=(4\Pi-z\Pi')/3,\qquad\Phi_E=\Phi_N-\Pi .
$$
For the derivative use $z c_1'=c_1+c_2$, $z c_2'=2c_2+c_3$. Multiplication by $V$ proves conservation through the turn, without dividing by $V$. There $u'=-801/400$ so the turning integral has only an inverse-square-root singularity and $V_\zeta>0$. The two potentials agree on a neighborhood, and the incoming match is in the quadratic regime with $Z>43/2$; outgoing flatness is exact since $V=1$. Inside the cone, substituting $W_\sigma=-1/(1+\sigma)$ gives $\mathrm{Ric}=3\epsilon g/L^2$ and $D=-3\epsilon(1-8r\epsilon)g/L^2$, including the origin. No radial spacelike-frame continuation across zero is needed.

I reproduce **all sixteen** §3 polynomial degrees and leaf counts from the two tensor entries in §4 below. The pure tail must be peeled off: it has $\partial_r\Phi_E=-24e^2z^4$; the remaining linear and quadratic coefficients have the four nonnegative slopes printed in §3. On $[2,3]$ strict positivity of the zero-step margins, $Y$ and $u-2zu'$ survives uniformly by compactness, then the actual slopes $32uY,8u(u-2zu')$ work there. No numerical value follows for $\epsilon_0$. The [register](../../DISCOVERIES.md#r22--null-complete-chart) lines 601, 738, 900–902 distinguish the earlier 61-point interpolations from this profile. They are not interval bounds.

**Geodesic and domain tests.** The spatial coefficient of $dT$ in (2) has norm strictly below one, the coefficient of $dt$ is positive, so both clocks give the same orientation. Integrating $dT>|d\mathbf x|$ on compact AC timelike segments excludes a shortcut even in all Minkowski space. The straight null line has $\sigma=\sigma_0+2a_*s$; for $a_*=0$ it stays inside forever, with zero contraction (e.g. through the origin). Otherwise cutting at zero costs finite affine time locally, and the actual cap extends through that cut with WEC. At $-1$ the cost diverges as $(1+\sigma)^{-2}|d\sigma|$, and the flat end costs infinity. Both signs of initial velocity work: scale $n$ by $L\exp(2W_0)$ relative to the initial image velocity. The conformal Ricci null term is $-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)=-2a_*^2Y/\sigma^2$ on the layers; using $|ds|=\sigma |d\zeta|/|a_*|$ gives $|a_*|$ times (6), compactly supported in affine time. The displayed past-directed witness has $a_*=1$. With the same $n$, $d\ell=L\,d\lambda$ so the formal integral is the paper integral divided by $L$.

Both boundary functions increase, so ambient causal diamonds remain inside. Bounded future $t$ excludes $T\to\infty$ by $|\mathbf x|\le T+O(1)$; finite $T$ gives a spatial limit by the speed bound, and neither boundary can be the limit. Reverse for the past. This yields Cauchy time, and causal convexity plus Minkowski strong causality and compact diamonds give global hyperbolicity. For arbitrary geodesics the Euler–Lagrange equation gives $\dot P=2hW_\sigma X$ with $P=\exp(2W)\dot X$, $h=\eta(P,\dot X)$ constant; hence $\eta(P,X)^2-h\sigma\exp(2W)$ is constant. The resulting speed estimates $O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at infinity exclude escape even without monotone radial motion. Bounded $\sigma$ alone would not exclude boosts; bounded coefficients of the linear system for $(X,P)$ on compact radial ranges do. ODE continuation gives spacetime completeness for every type. A finite first exit in a convex normal neighborhood would contradict intrinsic continuation and uniqueness in a connected same-dimensional $C^2$ extension. The stronger $C^0$ result uses [8, Theorem 1], not just null completeness. No sphere cut or additional quotient is implicit.

**Shifted moments.** On either side, $H^{(1)}_{kk}=2\ddot R-2RG_{kk}$ with zero endpoint derivatives. The absolute radial Jacobian gives (9), not a cancellation of the two branches. The identity $d\mu=d(v/z^2)+(1/v+v)dz/z^3$ keeps the upper endpoint contribution. On $0<w\le1/4$, concavity gives $v^2\ge3w/2$; beyond, $u<16/25$. The positive curvature contribution is restricted only after using $Y\ge0$. On the first quarter $v\le(3/2)\sqrt w$ and $S^2(z_0/z)^3\ge(1-2.1w)^2(1-2w)\ge1-6.2w$. Substitute the bound on $1/v$ **before** replacing the product by the possibly negative linear bound. The latter integrates to $29/60$ against $dw/\sqrt w$. On the step $z\,d\mu/dz\le4.15/2.4<2$, and $\int\theta'=1$. I obtain $M<0.758525137$ (rounded display; exact upper bound in §4), $B>0.847845663$ and ratio of the exact bounds $>1.1177$, so the weaker $1.0984$ is safe. This proves strict shifted positivity for every crossing at $\kappa\ge0$, not every prescription: $\kappa=-1$ restores the negative sign.

## 3. Pointwise attack and scale limits

| Tensor, global | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $Q$ | no | no | no | no |
| $D$ | yes | yes | no through 8; unknown here above 8 for the stated threshold | no |
| $Q_q$ under (7) | no | no | no | no |
| $\mathcal T$ for $\kappa\ge0$ (review result) | yes | no | no | no |

For $G,Q$ use $Q_{kk}\le G_{kk}<0$ at the neck. For $Q_q$ its scaled null test there is $(2039221853/128000000)\kappa-32rY$, negative since $0\le\kappa\le r$ and $Y>5/2$. Each of the other three conditions implies NEC. For $D$ the principal pressures are $p,-E,-E$; given WEC, DEC requires $\Delta\ge0$ and SEC requires $\Delta\le0$. The leading outgoing $8z^3S/b^6$ in both numerators gives $N/E\to1$, violating SEC. At $z=9/4$, the outward intervals for $j_i$ give upper bounds $-54.449625,224.0568$ on the two coefficients at 8, so even the paper's looser $-54+225(16/67)<0$ suffices. The slope $-16S^2(1+j_1)>0$ extends failure to 1, including the neck-equality ratio $5388439747/4103680000$.

The last three polynomial lines in §4 independently check the optional $r=9$ test on $[3/2,3]$ and the tail, with margin one after subtraction and division by $S$. Near the switch $a+c_1<0$ and strict margin at $e=0$ persist **after possibly reducing the threshold**. On the tail the subtracted slope is $-16[(1+zl)S^2+(4+zl)ez^2S]\ge0$, and the pure term $6ez^4(1-8er)\ge0$. Thus there is an existence refinement for $r\ge9$, not a sufficiency proof for an arbitrary WEC threshold. No classification of $(8,9)$ follows.

### New check: shifted energy conditions (R22v2M1)

Write $\mathcal T=(1+\kappa)(G-AH^{(1)}/6)-\kappa G$. **Setting the polynomial parameter $r=0$ here only evaluates the first tensor at the same geometry**; it does not change the cap choice or assert a new root. At the turn $\mathcal E_0=-2395148947/128000000$ while the corresponding $G$ density is $z_0^2(a+c_1)=-14427/3200$. Thus the scaled shifted density is
$$
-\frac{2395148947+1818068947\kappa}{128000000}<0 .
$$
This rules out WEC and DEC; $\mathcal T=G$ on the positive-curvature cap rules out SEC.

For NEC, $G$ is nonpositive on nulls by the $Y$ sign, and $\mathcal N_0$ controls all directions by slice symmetry. The second block of §4 proves $\mathcal N_0\ge0$ off the switch (pure quadratic contribution zero) and **$\mathcal N_0[S]\ge4z^5S$ on $[2,3]$**. Here is an explicit bound to handle the actual step, without shrinking the WEC threshold. Expanding the normal-minus-slice test gives
$$
\mathcal N_0=96a^2-72ac_1-8ac_2+8ac_3-2az^2-128a+12c_1^2+4c_1c_2+(z^2+56)c_1+8c_2-8c_3.
$$

For clarity the derivative bounds used below are reproducible rational inequalities. By reflection take $0<t_s\le1/2$ for the step argument; set $g_s=\theta(1-\theta)$, $p_s=t_s^{-2}+(1-t_s)^{-2}$, $q_s=2t_s^{-3}$, $d_s=6[t_s^{-4}+(1-t_s)^{-4}]$. Differentiating the logistic form gives $\theta'=g_s p_s$, $\theta''=g_s[p_s'+(1-2\theta)p_s^2]$, and $\theta'''=g_s[d_s+3(1-2\theta)p_s p_s'+(1-6g_s)p_s^3]$. Since $-q_s\le p_s'\le0$ and $0\le\theta\le1/2$, absolute bounds are
$$
g_s\big(p_s,\ \max(q_s,p_s^2),\ \max(d_s+p_s^3,3p_sq_s+p_s^3/2)\big).
$$
For $t_s\le1/4$ use $p_s\le(10/9)t_s^{-2}$, $d_s\le(164/27)t_s^{-4}$ and $g_s\le\exp(4/3-1/t_s)$. For $j=4,5,6$, $g_s t_s^{-j}\le j^j/T_{12}(j-4/3)<18,80,440$ respectively by maximizing the exponential product; $T_{12}$ is the Taylor polynomial in §3 of the paper. For the rest take successive endpoints $1/4,27/100,3/10,7/20,1/2$. On each interval evaluate the decreasing $p_s,q_s,d_s$ at the left and bound $g_s$ by $U/(1+U)^2$ with $U=T_{12}(1/t_s-1/(1-t_s))$ at the right. The third-derivative bounds are respectively below $777,750,677,515$; the first two are below $3,29$. Including the first portion and reflection gives the safe uniform bounds $(4,32,850)$.

For $2\le z\le3$, $1/22<S<3/8$ (use $1\le y<3.05$ and $\exp(3.05)\le T_{12}(3.05)+(3.05)^{13}/[13!(1-3.05/14)]<22$). Differentiating $ez^2\theta$ now bounds the four changes in $(a,c_1,c_2,c_3)$ by $ez^5(1/8,5/4,81/4,952)$. Along the interpolation the absolute jets are bounded by $(0.4,2,8,32)$: use decreasing $z^j\exp(-2w)$ for $0\le j\le3$, $|l|<2.01$, $b\ge18.5$ and add the above changes. The absolute partials of $\mathcal N_0$ are consequently bounded by $(700,180,16,8)$, since $0\le a<1$. The correction costs at most $8252.5ez^5<4z^5/22$ for $e\le1/50000$. Thus $\mathcal N_0>0$ on the switch too. Cap and flat null tests vanish. This proves the shifted NEC claim, independently of the sign of its average.

**Residual and scales.** Zero exterior forbids a strictly positive density floor. Slice-null saturation for finitely many positive canonical scalars kills each tangential derivative by the sum of squares and spanning. Zero stress on the flat side then kills the normal derivatives; the smooth on-shell system forces critical constant data, hence constant continuation by ODE uniqueness. This excludes that particular realization, not general sources. For Schouten equal to $\nu g$ plus a rank-one term the algebraic null coefficient is $F=f-4\beta\nu$ with $f=1-\alpha R/3$, $\nu=u/(2L^2z^2)$ on the layers. For $S$ alone the sign test for $f'$ follows from $4z^2-3z-4>0$ when $b\ge1$ and $d_S^2-2/b^3>d_S$ when $b<1$, $d_S=-l$. The step only raises $f$ and $(u/z^2)'=-2Y/z^3$. Checking the cap separately gives the actual minima $-578/225$ and $-578/225-64r/9$; neither zero nor $1/2$ is a floor.

At the neck $\mathcal R=-803/600$, $m_x=-801/400$, $\mathcal R_{xx}=114956761/64000000$. Hence $803/75$ and $801r/50$ both fail $9/11$, and the larger-coefficient normal Hessian ratio $344870283r/32120000$ fails $0.1$ (length $0.3052\sqrt A$ approximately). At the outgoing join $\mathcal R\sim-3S/(zb^2)$, so the second normal derivative relative to $\mathcal R$ diverges like $b^{-4}$ even with vanishing absolute derivatives. This is not an artifact of evaluating at a zero. No simultaneous small-and-slow example results.

## 4. Independent runnable calculation

Command run in isolated `functions.eval` JS: `Function(exact)()`, where `exact` is exactly the block below (or save just the block as `check.cjs` and run `node check.cjs`). No imports, external inputs or Lean. Integer arrays are increasing powers of code `x` $=2b$, code `z` $=2z_{\rm paper}$, `e` $=50000e_{\rm paper}$. For amplitude `q`, replace the exponential jet by `q` times its normalized jet, adding the unswitched quadratic. Code `d` clears denominators; `X,Y` are twice the Ricci entries times $z_{\rm paper}^2$ and `d`, `H,I` twice the Hessian entries times $z_{\rm paper}^4$ and `d` squared. `jet` returns $24$ times `d` squared times $(\Phi_N,\Phi_E,\Delta)$ selected by `i`. Polarization subtracts the pure term and extracts the linear and quadratic coefficients. `m` encodes eight times the required margin. Endpoint codes $0,16$ mean $0,1/16$; other positive and negative codes mean $T_h(-y)$ and $1/T_{|h|}(y)$. Clearing the Taylor denominators and removing the common $x^6$ gives the polynomial tests. Homogenized substitution $x=(a_B+b_B t_B)/(c_B(1+t_B))$, $t_B\ge0$, tests the Bernstein signs exactly; failures force bisection. No sign is inferred from sampled values.

```js
{
const add=(...ps)=>Array.from({length:Math.max(...ps.map(p=>p.length))},(_,i)=>ps.reduce((v,p)=>v+(p[i]??0n),0n));
const mul=(...ps)=>ps.reduce((p,q)=>{if(typeof q==='bigint')return p.map(a=>a*q);
 const v=Array(p.length+q.length-1).fill(0n);p.forEach((a,i)=>q.forEach((b,j)=>v[i+j]+=a*b));return v},[1n]);
const pow=(p,n)=>n?mul(p,pow(p,n-1)):[1n], x=[0n,1n],z=[43n,-1n],l=[-2n,0n,-1n],g=pow(x,6),d=mul(200000n,g);
function jet(q,e,r,i){
 const s=mul(200000n*q),a0=mul(e,g,z,z),a=add(mul(q,d),a0),B=add(mul(s,z,l,pow(x,4)),mul(2n,a0)),
 C=add(mul(s,z,z,x,x,add(mul(l,l),mul(-4n,x))),mul(2n,a0)),
 D=mul(s,pow(z,3),add(pow(l,3),mul(-12n,l,x),mul(-12n,x,x))),
 T=add(mul(6n,a),mul(3n,B)),J=add(mul(3n,C),mul(3n,B),mul(-12n,a)),K=add(mul(3n,D),mul(-18n,B),mul(36n,a)),
 V=add(d,mul(-1n,a)),X=mul(3n,B),Y=add(mul(4n,a),B),H=add(mul(2n,V,K),mul(-1n,B,J)),I=mul(2n,V,J),
 tr=add(H,mul(3n,I)),sq=add(mul(X,X),mul(3n,Y,Y));
 function entry(m,h){return add(mul(3n,z,z,d,add(m,mul(-1n,T))),mul(-32n,add(h,mul(-1n,tr),mul(-1n,T,m))),mul(-16n,T,T),
 mul(r,add(mul(48n,m,m),mul(-64n,T,m),mul(48n,T,T),mul(-24n,sq))))}
 const P=entry(X,H),E=mul(-1n,entry(Y,I)),N=add(P,E);
 return [N,E,add(E,mul(-1n,P))][i]
}
function test(lo,hi,e,r,i,h,m){
 const f=q=>jet(q,e,r,i),p=f(1n),n=f(-1n),A=add(p,mul(-1n,n),mul(-6n,d,d,m)),B=add(p,n,mul(-2n,f(0n)));
 let U=[0n],V=[1n];
 if(h===16){U=[1n];V=[16n]}else if(h){
  U=[1n];const y=mul(h>0?-1n:1n,[40n,799n,-20n]);
  for(let j=Math.abs(h);j>0;j--){V=mul(V,20n*BigInt(j),x);U=add(V,mul(U,y))}
  if(h<0)[U,V]=[V,U];
 }
 const v=add(mul(A,V),mul(B,U));if(v.slice(0,6).some(Boolean))throw Error('pole');
 const w=v.slice(6);while(w.length&&!w.at(-1))w.pop();
 function leaves(a,b,c){if(c>4096n)throw Error('no bound');let p=[w.at(-1)],q=[1n];
  for(let j=w.length-2;j>=0;j--){q=mul(q,[c,c]);p=add(mul(p,[a,b]),mul(w[j],q))}
  return p.every(v=>v>=0n)?1:leaves(2n*a,a+b,2n*c)+leaves(a+b,2n*b,2n*c)
 }
 return (w.length-1)+':'+leaves(lo,hi,1n)
}
function rows(r,ids,mid){for(const [a,b,e,hs,m] of [[39n,40n,0n,[3,-4],[0n]],[37n,39n,0n,[0,-2],mid],[0n,37n,0n,[0,16],[0n]],[0n,37n,1n,[0,16],[0n]]])
 console.log(ids.flatMap(i=>hs.map(h=>test(a,b,e,r,i,h,m))).join(' '))}
rows(1n,[0,1],[8n]);
rows(0n,[0],pow(z,5));
for(const [a,b,e,hs] of [[37n,40n,0n,[5,-2]],[0n,37n,0n,[0,-2]],[0n,37n,1n,[0,-2]]])
 console.log(hs.map(h=>test(a,b,e,9n,2,h,[8n])).join(' '));
const at=(p,t)=>p.reduceRight((a,b)=>a*t+b,0n),den=24n*at(d,40n)**2n;
for(const i of [0,1,2])console.log(String(at(jet(1n,0n,0n,i),40n)*1000000000n/den));
const U=4/1849+(5/6+1/4)*8/27+(5/3+1)*8/49;
const low=8*(4/9)*(5/2)*(16/81)*(29/60)-8*(4*U+2)/50000;
console.log([U,low,low/U].map(t=>t.toFixed(9)).join(' '))
}
```

Observed, in order: four WEC rows, four shifted-null rows, three optional DEC rows (degree:accepted leaves), then the scaled $r=0$ neck tests times $10^9$ truncated toward zero, then the two analytical bounds and their ratio (only this last display uses floating point).

```text
15:1 17:1 15:2 17:2
9:1 13:1 9:1 13:1
9:7 9:7 9:7 9:9
11:7 11:7 11:7 11:9
15:2 17:2
11:1 15:1
9:7 9:7
11:7 11:7
19:2 13:1
9:7 13:7
11:7 15:7
4672983226
-18712101148
-42097185523
0.758525136 0.847845664 1.117755529
```

## 5. Primary checks, keyed to v2's numbers

1. [Carlson et al., pp. 11–13, (2.1), (2.5), (2.7)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=11). MTW, flat Robertson–Walker conformal-vacuum density: $+3H^4=-H^{(3)}_{tt}$ here; (2.9a) agrees with $H^{(1)}$. The half in the $R^2$ action gives $+\alpha_0H^{(1)}$ on the stress side. With $\hbar=c=1$, $\ell_P^2=G_N$, divide curvature stress by $8\pi G_N$ to recover physical stress. Multiplying field coefficients by $8\pi G_N$ gives $a_q,\beta=\ell_P^2/(360\pi)$ times the respective weighted counts $(1,6,12),(1,11,62)$ for real scalars, Dirac fermions, vectors; $\alpha=a_q-48\pi\ell_P^2\alpha_0$. Indeed $\operatorname{tr}Q=\alpha\Box R-\beta E_4/2$ by conformal flatness. For scalars $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ and $L^2/\ell_P^2=n_0/(2880\pi r)$ give $n_0>19272\pi r/5$ for scalar curvature and $>28836\pi r/5$ for both local tests. Not a global bound or a wall-state theorem.
2. [Grisa–Pujolàs, pp. 5,7,9–11, (2.2)–(2.4), (2.11)–(2.12), (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=5). Same transverse conservation, radius $LZ$, normal distance $Lx$, traceless pressure proportional to $(LZ)^{-4}$ before horizon regularity. Reflection symmetry and the zero-box specialization are different. Two Majoranas per Dirac, vector box $-18$ rather than $+12$: emulate by adding $n_1/(576\pi^2)$ to $\alpha_0$, but subtract it to retain fixed $\alpha$ when changing from [1] to [2].
3. [Graham–Olum, pp. 2–3, Condition 1 and qualification](https://arxiv.org/pdf/0705.3193v2#page=2). Full self-consistent semiclassical system well below Planck curvature, not a prescribed local split with an unrealized residual. No disproof.
4. [Bachelot, p. 2 and pp. 30–31, (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682v3#page=30). Opposite metric sign and reversed Einstein expression. Recompute $u=z^{-2}$, $\mathcal R=0$, $(-4/z^4)(1-16r/z^4)<0$ sufficiently far out: this two-ended throat fails residual NEC.
5. [Mehdizadeh–Ziaie–Lobo, pp. 3–4, (1)–(10)](https://arxiv.org/pdf/2509.04049v2#page=3). Static Morris–Thorne, zero classical contribution after (8), $8\pi G_N\tilde\alpha=\beta/2$ for the Euler term, not a specification of (1).
6. [Pinamonti, Definitions 1.1–1.2 and Lemmas 2.1–2.4, pp. 3–8](https://arxiv.org/pdf/0806.0803v2#page=3). Restriction to the causally convex globally hyperbolic image, then orientation-preserving identity to the rescaled metric: wave and propagator weights one/three and microlocal transport apply. Test smearing gains $\Omega^3$ per argument including the volume change, preserving positivity and giving $1/\Omega$ per point in the kernel.
7. [Urban–Olum, (5)–(7), (28)–(32)](https://arxiv.org/html/0910.5925v2#S3.E28). The local mixed-tensor law has $\bar H=-H^{(3)},\bar I=H^{(1)},\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$, yielding $a_q=\beta$ for real scalars with zero starting Minkowski stress. Their bounded compact deformation is not the cap. This candidate does not supply the finite term, residual or fluctuation control.
8. [Galloway–Ling–Sbierski, p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353#page=1). Smooth (at least $C^2$), time-oriented, timelike geodesically complete and globally hyperbolic; all four hypotheses established analytically above.
9. [Parker–Simon, pp. 9–11, following (2.9), (2.10)–(2.13)](https://arxiv.org/pdf/gr-qc/9211002v1#page=9). Select perturbatively expandable solutions; even reduced equations can retain spurious branches. Fixed-$r$ neck curvature diverges as $1/A$. No use of the later disputed radiation sign.
10. [Lobo–Oliveira, (1)–(2), (19)–(20)](https://arxiv.org/pdf/0909.5539#page=2). Their Jordan equation uses the action derivative on Ricci and its Hessian, not the additional $-4\beta\nu$; dividing by a positive factor cannot pass through the zeros here.
11. [Hawking–Hertog–Reall, pp. 7–8 and 11, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232#page=7). Dirac counts and both vector prescriptions explicit; finite counterterm in their Euclidean convention, not [1]'s Lorentzian action normalization. Equatorial continuation gives closed de Sitter, not this interpolation.

## 6. Formal scope, evidence and remaining requests

**Revisions.** Recomputed the [public v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/papers/null-complete-bag.md) digest `726fe599f13f7e589e7a2f16f1f331262d0459a50c2c5b15234b04187e10fa07` and read both actual reports: [correctness](null-complete-bag.review.md) `3b28df6a82e77b3438f97e779c15b39f16b87b3591e409041c3dd07fe9addf4c`, [physics](null-complete-bag.review2.md) `7cc2812d2f5dac3aa18b8c5b15d310224fc8a745ac675deb7f40d9002ffde00a`. [Register](../../DISCOVERIES.md) `6ca8f7c835ac592bfdf7321acd397bb37350c10968be34bbc9eac4c0f2a048af`, especially 103–127, 166–169, 887, 900–902, 957–980, 1042–1046, 1140, 1566–1576, 1628–1643. Later public availability supersedes v1's source limitation; later checks do not supersede the actual review requests.

**Specification and construction.** [Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) 19–64 agrees with (1); 103–134 require everywhere affine motion, nonzero null tangent, exclusion of AC future timelike connections and the integral. Lines 158–191 require smooth Lorentz congruence, inverse-time sign, conservation, sixteen field components and integrability of the **total** contraction. Lines 209–214, 225–237 impose one positive smooth conformal pullback (not a global bijection) and causal-vector WEC for the conserved residual. Lines 243–265 define an unused Cauchy test. Lines 270–272 require all-real affine solutions for all specified nonzero null initial data; metric compatibility and uniqueness preserve nullness and nonvanishing. The placeholder 278–280 is not the proof. [Main](../proofs/anec-wedge-bag/src/Main.lean#L64) 64–130 assembles the negation for every $\alpha<0,\beta\ge-\alpha$, choosing the **minimum** with $1/(8r)$.

[BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) first 272 lines match bytewise, with radial Ricci and WEC at 1353 and 1725. [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L1545) 11–46,1545–1555 defines $Y$ despite the stale $z^2Y$ comment; [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) 645–668 matches both branches. [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41) 41,218,374,449,704,759,961 matches the layer triple $(-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2)$, cap, signs, membership, witness and scaling. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L995) 139,842,995,1081,1182 matches the chart, affine parameter, all data and achronality. Neither the additional geometric conclusions nor the bounds, matter or state analysis in §5 are extra root conclusions.

**Public evidence versus replay.** The [old root Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag/Challenge.lean) returned 404; [kernel 174/175](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) accepted exit zero, solution matches BagK1 `9e21cfa5…`. The register reports stub 335 → 408 and BagC1 `6dca2c13…` → `28e14e76…`; AuditI 1983 is not a receipt. Read-only existing project status shows intact challenge, 2026-12-12 UTC creation 09:45:45 → proved attempt 216 at 09:49:19 → plain 188 / paranoid 190 accepted exit zero at 09:51:34 / 09:58:09. At [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag) I matched public blob IDs of **all 14 files** against local bytes and the twelve input SHA-256 values against both [map](../proofs/anec-wedge-bag/SHA256SUMS) and [receipts](../proofs/anec-wedge-bag/receipts.json). Direct public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean) `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` match both records. [Path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) showed only backfill at 10:22:01 UTC.

[Comparator](../proofs/anec-wedge-bag/comparator.json): Challenge vs Main, only `MasterConjecture.wedge_bag_acomplete`, nanoda enabled; `Classical.choice`, `Quot.sound`, `propext`. Reported nanoda and Lean default, plus leanchecker-paranoid, lean4lean, con-leche and con-ron in 190. [Lean](../proofs/anec-wedge-bag/lean-toolchain) v4.35.0; [manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec` resolves eight transitives and Mathlib input v4.35.0 to `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching [Lake](../proofs/anec-wedge-bag/lakefile.toml) and recorded export HEAD. Sidecar match reported. [Replay limits](../proofs.md) `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb` apply. **Public final inputs, not independently replayed**; original ordered revisions, historical imports/caches and exact comparator/checker builds remain internal-only or missing, not publicly replayable as a historical run.

**Overlap and requests.** [Track B](non-frw-anec-counterexamples.md) `56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4` §5.1's blanket slope reduction fails even just before the incoming cutoff by continuity from the quadratic tail. Section 5.2's (24) needs $|a_*|$ off the normalized witness; the sign survives. Its $0.8332$ lower bound and conditional DEC result are distinct from v2's strengthened moment estimate and deliberately limited DEC range. [A02 §§7–8](small-curvature.md) `26d03a1e…` already gives analytical WEC/DEC on a cut lens ([root](../proofs/anec-wgh-full/Challenge.lean) NEC, amplitude and Cauchy time). [R20 §2](cauchy-chart-counterexamples.md) `94d748eb…` has [WEC and Cauchy time](../proofs/anec-m2gh-wedge/Challenge.lean), but fixed-normal planar nulls cost only $\int_{-\infty}^0\exp(\tau)d\tau$ to the past. Full hyperboloids change topology to $\mathbb R^2\times S^2$; even the neck invariant $32/3$ differs from $803/75$. R22 adds a different **all-null-data chart**, not a second certification of these other metrics.

R2–6, S01d, S03a–d, S08e and S10b,d,e applied to this witness only; see M1–2 above. R7/R9, S10a,c: one distinct completeness cell, not a new coefficient classification, warp result or pipeline. S11a older cosmology and the separate Simon comparison in S11b are unchecked here; only the primary texts above support this report. No transfer to S01–05, S08, R10–21 or the wider synthesis. S12a: this agent role only. S12b/R1: reduction and final source checks supplied, chronology and clean replay incomplete. S12c/R8: retain the individual holds and human specialist requirement. **No submission.**
