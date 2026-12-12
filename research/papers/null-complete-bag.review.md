# R22 · Independent correctness review, cycle 1

**Agent verdict: the chart theorem passes; minor revision, hold submission.** [A07i.4 v1](null-complete-bag.md), SHA-256 `726fe599f13f7e589e7a2f16f1f331262d0459a50c2c5b15234b04187e10fa07` (matched). I checked the reduction, interval proof, full geodesic argument and frozen scope. I find no counterexample to the stated theorem. I do find **off-throat DEC failure even at $r=8$**, and a sufficient DEC regime after restricting the existential cap choice. Those are analytical review results, not Lean clauses. This is not peer review, a priority determination or a replay.

## Requests on this digest

1. **R22M1 — minor, open, abstract and §§1–3.** Say “de Sitter curvature radius at the neck”: its two-spheres have radius $(3L/2)\cosh\tau$, not always $3L/2$, and the cap reaches smaller $Z$. Name the proper conformal image $\sigma>-1$ in the abstract alongside the unrestricted chart. Keep the numerical amplitudes, existential cap bound and Cauchy qualifier. Add $D,Q,\mathcal R,Y$ to the key; distinguish local polynomial $m$ (margin) from §5's $m$ (log-slope), and use $W_\sigma$ in §4 instead of switching the prime variable. Define the units of $E,p,N$ as **numbers after multiplication by $L^2$**. Equations (1)–(6) and references [1]–[5] are consistent. The abstract heading matches [R20](cauchy-chart-counterexamples.md), not the inline [FRW synthesis](frw-classification.md); a common series template remains open.
2. **R22M2 — minor, open, §§4,6.** State the constant affine rescaling between (6) and `geo_gB` below. Add the time-orientation calculation and separate “all data” from “every line has negative average”: there are zero-average lines. No sign or completeness correction needed.
3. **R22M3 — optional strengthening, §5.** The stated DEC range is true, not sharp. Consider the additional bounds below after independent recheck; otherwise retain “undetermined here.” Do not assign the refined upper threshold a numerical value or attribute these bounds to receipts 188/190.
4. **R22M4 — open, §6, R1/R8/S12.** Preserve the internal-only qualifier until immutable public inputs, recoverable revision history and independent clean replay are documented. Retain separate same-digest physical assessment and a **human QFT-on-curved-spacetime specialist before submission**. No decision here closes a prior version's requests.

## Tensor and sign audit

Use $L$ units and write $(a,B,C,H)=(u,zu',z^2u'',z^3u''')$, $T_*=6a+3B$, $J_*=3C+3B-12a$, $K_*=3H-18B+36a$. Warping by a unit-curvature Lorentzian three-slice gives $-3Z_{xx}/Z$ normally and $2(1-V^2)/Z^2-Z_{xx}/Z$ tangentially. Thus $z^2(m_x,m_s)=(3B/2,2a+B/2)$; $(T_*,J_*,K_*)$ are $\mathcal R,\mathcal R',\mathcal R''$ times $z^2,z^3,z^4$. The scaled Hessians are $(1-a)K_*-BJ_*/2$ and $(1-a)J_*$. The normal $H^{(3)}$ entry times $z^4$ is $3a^2$. I obtain independently

$$
\begin{aligned}
P_*:=z^4p&=-3az^2+8(1-a)J_*+24(r-1)a^2+6B^2,\\
\Phi_N&=(B-2a)(z^2+8T_*/3-16ra)-\tfrac83[(1-a)(K_*-J_*)-BJ_*/2]\\
&=(4P_*-zP_*')/3,\qquad \Phi_E=\Phi_N-P_* .
\end{aligned}
$$

The last identity gives conservation even at $V=0$ by multiplying by $V$, not dividing. At $a=ez^2$ only $\Phi_E=3ez^4(1-8er)$ survives; the constant-curvature calculation extends this stress through the cone without continuing a spacelike frame. The turn is regular since $V_\zeta=801Z/800$ there, the potentials agree near it, and the incoming cap joins where $u=\epsilon z^2$. Smoothness of the cutoff gives no surface term. The two $r$ slopes are $32aY,8a(a-2B)$. The step requires the separate strict compact-interval argument at $r=1$, not substitution of $1/50000$ for its unknown threshold. The exact calculation below reproduces **all sixteen** degree/count entries. The A07i.1 samples do not enter.

### Additional DEC test

For $G$ and $Q$, NEC/WEC/DEC/SEC all fail: the same negative null contraction works since $Q=G-D$. For $D$, NEC/WEC hold; SEC fails since the outgoing leading terms give $N/E\to1$ from the interior. With pressures $(p,-E,-E)$ the remaining DEC test is $M=2\Phi_E-\Phi_N\ge0$. The throat deficit $-M$ at $r=1$ is $1284759747/128000000$ with slope $-8015/250$ as printed. Away from the throat:

* **Failure for $1\le r\le8$.** On the outgoing branch at $z=9/4$ the calculation at $r=8$ gives $M/S=(-366394842998257+1489277851638032 S)/6669516162848<0$: $y>3/2$ implies $S<16/67$ by the cubic Taylor bound. Here $\partial_r M=-16a(a+B)>0$. This works for every admissible cap, including the printed throat-equality ratio.
* **Sufficiency for $r\ge9$, after possibly shrinking $\epsilon_0$.** At $r=9$, the last three rows of the calculation prove $(M[S+ez^2]-M[ez^2])/S\ge1$ on $[3/2,3]$ for $e=0$ and $[3,43/2)$ for $0\le e\le1/50000$ by affinity. On $[2,3]$ strict $M>0$ and $a+B<0$ at $e=0$ persist for the actual switched profile for all sufficiently small $e$, uniformly by compactness. This keeps $\partial_r M>0$ there and the same slope sign holds below 2. Above 3, writing $l=S'/S$, the **subtracted** slope is $-16[(1+zl)S^2+(4+zl)ez^2 S]\ge0$ before cutoff, while $M[ez^2]=6ez^4(1-8er)\ge0$ including the pure cap. The exterior is zero. This is an existence refinement, not a proof for arbitrary step size; $8<r<9$ is not classified by these bounds.

### Runnable exact check

Independent JavaScript, integer arithmetic. Executed in isolated Bun JS eval as `Function(bagcheck)()`, where `bagcheck` is exactly the body below (equivalently save just that body as `check.cjs` and run `node check.cjs`). The code's $x=4w$, $b=4(20-w)$, $z=4z_{\rm paper}$, $e=50000e_{\rm paper}$ are integers at interpolation nodes. `jet` uses the pressure route, checks the direct Hessian route, and returns $12d^2$ times $\Phi_N,\Phi_E,M$ respectively. Polarization at amplitudes $0,\pm1$ extracts linear and quadratic terms. Endpoint codes $h>0,h<0$ use $T_h(-y),1/T_{|h|}(y)$, with special $0,16$ for $0,1/16$. Clearing $b^6$ and the Taylor denominator leaves degree at most $6+3+2|h|$ for $e=0$, or $6+5+2|h|$ otherwise (special codes add zero), at most 19 for these rows. Indeed jets have at most six inverse powers in each product, and grow at most cubically for the exponential part or quadratically for the background. Thus the 20 Newton nodes **recover polynomials**, not sampled signs. For each interval $[x/c,y/c]$ the code forms $n![c(1+t)]^n$ times the recovered polynomial at $(x+yt)/(c(1+t))$; coefficient signs equal Bernstein signs. Output is degree:accepted leaves, then the two endpoint defect test. This is not a Lean certificate.

```js
const fac=n=>n<2?1n:BigInt(n)*fac(n-1)
function poly(x,e,r,k,h,m){
  const b=80n-x,z=x+6n,d=64n*50000n*b**6n,l=-2n*b*b-16n
  function jet(q){
    const u=q*d,v=e*z*z*d/800000n,a=u+v,
      B=u*z*l/(4n*b*b)+2n*v,C=u*z*z*(l*l-128n*b)/(16n*b**4n)+2n*v,
      D=u*z**3n*(l**3n-384n*l*b-1536n*b*b)/(64n*b**6n),J=3n*C+3n*B-12n*a,
      P=-3n*a*z*z*d/4n+32n*(d-a)*J+96n*(r-1n)*a*a+24n*B*B,
      L=-3n*z*z*(B+2n*a)*d/4n+32n*((d-a)*(3n*D+9n*C-9n*B)-B*J)
        +192n*(r-1n)*a*B+48n*B*(B+C),
      N=4n*P-L,E=N-3n*P
    const K=3n*D-18n*B+36n*a,T=6n*a+3n*B
    if(N!==(B-2n*a)*(3n*z*z*d/4n+32n*T-192n*r*a)
        -32n*(d-a)*(K-J)+16n*B*J)throw Error('tensor mismatch')
    return [N,E,2n*E-N][k]
  }
  const p=jet(1n),s=jet(-1n),A=p-s-24n*d*d*m,Q=p+s-2n*jet(0n)
  let num=h===16?1n:0n,den=h===16?16n:1n
  if(h&&h!==16){
    const j=Math.abs(h),Y=x*(10n*b+1n)*(h>0?-1n:1n)
    den=fac(j)*(20n*b)**BigInt(j)
    for(let i=0;i<=j;i++)num+=Y**BigInt(i)*(20n*b)**BigInt(j-i)*(fac(j)/fac(i))
    if(h<0)[num,den]=[den,num]
  }
  const t=den*A+num*Q
  if(t%b**6n)throw Error('nonintegral')
  return t/b**6n
}
function certify(a,b,...params){
  const q=[],v=Array.from({length:20},(_,i)=>poly(-BigInt(i),...params))
  while(v.length){q.push(v[0]);for(let i=1;i<v.length;i++)v[i-1]=v[i]-v[i-1];v.pop()}
  while(q.length&&!q.at(-1))q.pop()
  const n=q.length-1
  function count(x,y,c){
    if(c>4096n)throw Error('unresolved')
    const s=Array(n+1).fill(0n)
    for(let i=0;i<=n;i++){
      let t=[q[i]*(fac(n)/fac(i))]
      for(let j=0;j<n;j++){
        const X=j<i?-x-BigInt(j)*c:c,Y=j<i?-y-BigInt(j)*c:c
        t=Array.from({length:j+2},(_,l)=>X*(t[l]||0n)+Y*(t[l-1]||0n))
      }
      for(let j=0;j<=n;j++)s[j]+=t[j]
    }
    return s.every(t=>t>=0n)?1:count(2n*x,x+y,2n*c)+count(x+y,2n*y,2n*c)
  }
  return n+':'+count(a,b,1n)
}
function row(a,b,e,r,ks,hs,m){
  console.log(ks.flatMap(k=>hs.map(h=>certify(a,b,e,r,k,h,m))).join(' '))
}
row(0n,2n,0n,1n,[0,1],[3,-4],0n)
row(2n,6n,0n,1n,[0,1],[0,-2],1n)
for(const e of [0n,1n])row(6n,80n,e,1n,[0,1],[0,16],0n)
row(0n,6n,0n,9n,[2],[5,-2],1n)
for(const e of [0n,1n])row(6n,80n,e,9n,[2],[0,-2],1n)
console.log([0,-3].every(h=>poly(3n,0n,8n,2,h,0n)<0n))
```

Observed:

```text
15:1 17:1 15:2 17:2
9:1 13:1 9:1 13:1
9:7 9:7 9:7 9:9
11:7 11:7 11:7 11:9
19:2 13:1
9:7 13:7
11:7 15:7
true
```

## Domain, causal curves and extension

The map in (2) has $dT=\sqrt{1+|\mathbf x|^2}\,\mathrm{sech}^2t\,dt+\tanh t\,\mathbf x\cdot d\mathbf x/\sqrt{1+|\mathbf x|^2}$. The spatial coefficient has norm below one, proving the asserted orientation and timelike $dt$. On compact segments the smooth chart map preserves absolute continuity. Integrating the strict timelike inequality rules out a shortcut in the full ambient Minkowski space. For causal curves $T\pm\sqrt{1+|\mathbf x|^2}$ increase; bounded future $t$ forces bounded $T$ by the speed bound, then a spatial limit and neither boundary. Time reversal handles the past. This also checks the analytical Cauchy claim, not a second certified root.

For $a_*=\eta(X_0,n)\ne0$ the full line portion traverses all $-1<\sigma<\infty$ with $d\sigma=2a_*ds$. The cap costs infinite affine length at $-1$, the constant exterior costs infinity at the other end, and cutting at zero would cost only finite length locally. The cap is a smooth WEC continuation there. With (6)'s normalization, $G(n,n)=-2a_*^2Y/\sigma^2$ on the layers, so the integral is **$|a_*|$ times (6)**, strictly negative with compact affine support. For $a_*=0$ the whole line is complete with zero contraction, e.g. $X_0=0$. These statements follow analytically, not from quantifying the negative sign over all data. [BagGeo 995–1003](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L995) uses $ds/d\ell=\exp(-2W_{\rm Lean})$ with $W_{\rm Lean}=W+\log L$ at assembly: $d\ell=L\,d\lambda$. Thus its selected-line integral is (6) divided by $L$, no sign discrepancy.

For the extra spacetime claim, $q=\eta(P,X)$ satisfies $\dot q=h(1+2\sigma W_\sigma)$, giving $\dot\sigma^2=4e^{-4W}(C_*+h\sigma e^{2W})$. The cap and exterior estimates hold also if $h=0$ or either end is forbidden. Bounded $\sigma$ alone would not bound the coordinates (noncompact hyperboloids); on any finite affine interval bounded away from $-1$ and infinity the $(X,P)$ system has bounded coefficients, so Grönwall bounds **both** variables and ensures continuation. A putative proper open isometric image in a connected same-dimensional $C^2$ extension has a boundary point. Join a nearby interior point to it inside a convex normal neighborhood. Uniqueness identifies this finite geodesic up to first exit with the image of the complete intrinsic one, impossible at the exit. No $C^0$ claim. This is a different metric from [R20 §2](cauchy-chart-counterexamples.md#2-a-spacelike-normal-and-de-sitter-slices-a07i) (`31ceb7f6`): fixed-normal planar null motion there costs $\int e^\tau d\tau$ to the past and the full-slice completion has $S^2$ topology in its angular factor. The bag is not that extension.

## Scales, physical limits and primary texts

The null projection gives $f=1+8\mathcal R/3$ and $F=f-16ru/z^2$. For the pure layer the derivative test in §5 works (for $b<1$, $m^2-2/b^3-m=2+b^{-2}[(b^{-1}-1)^2+2]$); the step adds $32e\theta+8ez\theta'$ to $f$, and $Y\ge0$ controls $u/z^2$. Thus $f_{\min}=-578/225$, $F_{\min}=f_{\min}-64r/9$, excluding a positive floor. With $u'=-801/400$, $u''=(801/400)^2-1/4000$, $\mathcal R_{xx}=-u'\mathcal R'/2=114956761/64000000$ at the neck. Amplitudes $803/75,801r/50$ both exceed $9/11$ and the normal relative Hessian at scale $\max(A,\beta)$ is $344870283r/32120000$, not $\le0.1$ (length $0.30518\sqrt A$ approximately). No issue about zeros can rescue this simultaneous test. $D$ remains a residual: a canonical on-shell scalar would have zero tangential gradient by slice-null saturation and constant flat-side critical data, then be constant by normal ODE uniqueness. This is not a general matter exclusion.

Primary comparisons checked in the texts, using the draft's numbering:

1. [Carlson et al., pp. 11–13, (2.1),(2.5),(2.7)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=11): MTW, flat Robertson–Walker conformal vacuum, positive $3H^4$ opposite our $H^{(3)}_{tt}$; $+\alpha_0 H^{(1)}$ on the stress side. Multiplication by $8\pi G_{\rm N}$ gives $\alpha/\ell_P^2=(n_0+6n_D+12n_1)/(360\pi)-48\pi\alpha_0$, $\beta/\ell_P^2=(n_0+11n_D+62n_1)/(360\pi)$. The scalar prescription gives $L^2/\ell_P^2=n_0/(2880\pi r)$, so the scalar and normal Ricci Planck tests separately need $n_0>19272\pi r/5$ and $n_0>28836\pi r/5$ at the throat. Neither proves an everywhere bound.
2. [Grisa–Pujolàs, pp. 9–11, (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=9): two Majoranas per Dirac; the $-18$ vector box weight shifts the above $\alpha_0$ by $+n_1/(576\pi^2)$ for equivalence. Their symmetric-wall $d=0$ specialization is not this nonzero box law. Here $\mathrm{tr}\,H^{(1)}=-6\Box R$, $\mathrm{tr}\,H^{(3)}=E_4/2$ in conformal flatness.
3. [Graham–Olum, pp. 2–3, Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2): total self-consistent stress in the sub-Planckian semiclassical regime. Coefficient matching supplies neither a state nor order reduction or fluctuation control. No disproof.
4. [Bachelot, p. 2 and pp. 30–31, (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682v3#page=30): opposite signature and reversed Einstein-tensor expression. In our conventions the two-ended metric gives $u=z^{-2}$, $\mathcal R=0$, $m_x-m_s=-4/z^4$; $F=1-16r/z^4$ leaves residual NEC false sufficiently far out.
5. [Mehdizadeh–Ziaie–Lobo, pp. 3–4, (1)–(10)](https://arxiv.org/pdf/2509.04049v2#page=3): static ansatz, classical stress zero after (8), trace with $8\pi G_{\rm N}\tilde\alpha=\beta/2$; not this full local tensor equation.

## Exact evidence and dispositions

[Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) 278–280 is the placeholder specification; [Main](../proofs/anec-wedge-bag/src/Main.lean#L64) 64–130 proves `MasterConjecture.wedge_bag_acomplete` for all real $\alpha<0,\beta\ge-\alpha$. I compared the first 272 specification lines byte-for-byte with [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean): equal. Lines 19–64 fix the curvature contractions and signs; 103–134 give all-real affine motion, nowhere-zero null tangent, AC future timelike exclusion and integral; 158–191 require Lorentz congruence, inverse time sign, tensor regularity/symmetry/divergence, all sixteen equations and integrability of **total** stress. Lines 209–237 demand one positive conformal pullback (not injectivity by definition) and a conserved residual nonnegative on all causal vectors. Lines 270–272 prescribe a global affine solution for each nonzero null datum; metric compatibility and uniqueness propagate nullness and nonvanishing. The distinguished line has its own `IsNull`. Neither `A_gh` (243–265), all-type completeness, extension, (6)'s normalization nor §5 is the root conclusion.

[BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L1545) 11–46, 1210/1226/1258, 1433, 1545 and [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) 645–668 match the signs, cap threshold and two-potential profile. Lean's `PhiY` is the paper's $Y$ despite the older $z^2Y$ comment. [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41) 41–49, 218, 374, 449, 704, 759, 961–1002 match $(-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2)$ on the layers, cap separately, membership, crossing line and rescaling. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L1081) 139–141, 439, 842, 1081, 1182 cover the chart and all data, including constant $\sigma$, and achronality.

* [Register](../../DISCOVERIES.md) SHA-256 `19aeed9e631ab08237e7890b5b16252aa8b49c5862c854ffd0c8a69643b8a6dd`; [replay notes](../proofs.md) `8b8e85ae4a1e7767c60bf9f497f591bf8763affa58426aa7d698338f102304ab`. Register 845–849 distinguishes earlier samples, stub and superseded profile (`6dca2c13`) from the final assembly. AuditI 1983 is reported, not an authenticated receipt.
* 2026-12-12 UTC, checked by read-only project records: [kernel](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) plain 174 / paranoid 175 accepted exit 0, challenge `d5d4f7a65d7d345822071699aff560990eb2e01722e2346423866b02e6bd6bf7`, Main = BagK1 `9e21cfa57ee8e2740e1070932a2b22dd3c3255023ac6f50ac9ec386be7ff76b6`. Root created 09:45:45 → proved attempt 216 at 09:49:19 → [plain 188 / paranoid 190](../proofs/anec-wedge-bag/receipts.json) finished 09:51:34 / 09:58:09, both accepted exit 0. Intact Challenge `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`, submitted Main `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` match both and the staged bytes.
* Rehashed all 12 staged inputs against both receipt map and [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) (`3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02`), including final BagC1 `28e14e76b68fdae14ddc9105d85383084652f900bbdd170939350efe621888a6`. Receipts file `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf` records matching build sidecar. [Comparator](../proofs/anec-wedge-bag/comparator.json): Challenge versus Main, only this root, nanoda on, `propext`, `Classical.choice`, `Quot.sound`. [Toolchain](../proofs/anec-wedge-bag/lean-toolchain) v4.35.0; [manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec` resolves eight transitive pins and Mathlib input `v4.35.0` to `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching [Lake](../proofs/anec-wedge-bag/lakefile.toml) and recorded export HEAD. Retain the archive's historical manifest warning; no historical cache or import attestation.
* [Public index at 8c403a4](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs?ref=8c403a4e258fbed3b7d139e198120925b7c16d23) and [default-branch listing](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs) at inspection showed only the bag **kernel**, not the exact root bundle. Root links above target the staged layout: **internal-only, not publicly replayable there**. No ordered public history of original revisions established; no jobs rerun.

**Crosswalk.** R2–R6 and S10b applied here only: scales and slow-variation exclusion, cut/continuation, residual and energy tests above; no spherical antipodal-cut argument needed in this ambient Minkowski image. R7/R9/S10a,c: the all-data chart is a distinct mathematical result, not another FRW classification or pulse claim. S01–S05, S08 and R10–R21 concern other drafts; no dispositions transfer. S11a,b older cosmology and reduction-of-order comparisons remain unchecked here. S12a: this role and calculation only; S12b: reduction supplied, chronology partial; S12c/R1/R8: R22M4 open. No submission.
