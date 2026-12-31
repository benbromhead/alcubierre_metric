# Physics review · anomaly classification v9

<!-- review: physics dcdfcf3be5ab371c072e32fc397e39e42423010f25339320ef8c042505ea1dee -->

**Abstract — retain the local-law classification; hold external submission.** I matched the indicated digest. The new flat comparison is consistent, but its zero-residual constraint actually excludes the proposed nondegenerate flat turn without an added source. Neither saturation is small on both coefficient scales: curvature/variation costs are 2.791/3.070 (scalar) and 7.44/2.48 (conditional vector). Both have positive scalar coupling but negative infimum of the null multiplier. This is not a controlled counterexample to [1, Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2). Agent review only; human curved-spacetime QFT review required.

References follow [v9](anomaly-classification.md); request IDs follow the [v8 ledger](../../logs/20261230T160002Z.md#rechecks-on-v8).

| Symbol | Meaning |
|---|---|
| $s,A,B$ | base sign $\varepsilon$, signed coefficients $s\alpha,s\beta$ |
| $w,H,X,Y,F$ | warp, logarithmic derivative, $H^2+j/w^2$, $H'-j/w^2$, $2X+Y$ |
| $\Pi,N$ | residual base component and null coefficient per squared base velocity |
| $D,f_R,J$ | larger absolute coefficient, $1-2AF$, $f_R-2BX$ |
| $p,a_\star,b_\star$ | flat rate ratio, $Ah^2,Bh^2$ |
| $\kappa,d_0,\eta$ | $8\pi G_N$, $G_N/(360\pi)$, full matter-action $R^2$ coefficient |

## 1. New comparison and a physical exclusion

**R10v8E1 — accept with a suggested strengthening.** [34, pp. 3–6, (1)–(3), (8)–(10); pp. 8–10, (18)–(23), Thm 1](https://arxiv.org/pdf/2112.15050v2#page=8) uses $-+++$ but minus our box, and changes from conformal primes to cosmic dots. For mass zero, conformal coupling and vanishing moment tower, $k_2=0$, $k_1=12(3c_3+c_4)+1/(480\pi^2)$, $k_3=1/(240\pi^2)$, $k_4=6/\kappa$. Hence $(\alpha,\beta)=(k_1/k_4,k_3/(2k_4))=(d_0+2\kappa(3c_3+c_4),d_0)$, i.e. $\eta=-(3c_3+c_4)/6$. Section 5 below checks both equations without dividing by $H$. At $H=0$, (21) becomes $-k_1\ddot w^2/2=0$. For the theorem's $k_1\ne0$ this forces $\ddot w=0$, whereas the paper needs $\Pi=3\alpha(H')^2=\Lambda>0$ there. **R10v9P1 (minor): add this one-line obstruction** near lines 960–967; even the lower-root profile cannot simply be cited as their solution. Their constant-rate nonzero root has $H^2=1/\beta$.

Positive initial scale and three derivatives give local uniqueness for the trace ODE; the constraint propagates only if imposed. The separate state assertion is substantial, not a trace argument. The switch on pp. 9–10 specifies the flat past via $t_i$, not the later $t_f$ printed in the vacuum sentence. Use finite switch times in the interval and propagate back from the common collar. Neither global existence nor universality of subtraction follows. No priority claim for the flat zero-source dynamics.

## 2. Stress prescription and states

**R2, S01.6, S10b/6.** [12, p. 7, (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives trace weights $d,-a$; absorb $(\kappa d,2\kappa a)$. Per real scalar, Dirac and vector in $d_0$ units: $(1,1),(6,11),(12,62)$ or $(-18,62)$. Thus no nonempty free list gives nonpositive $\beta$. Minus twice inverse-metric variation of $+\eta I_2$ adds $2\eta H^{(1)}$ physically: $\Delta\alpha=-12\kappa\eta$, half for the half action [21, (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13). Compensate the downward vector switch by **decreasing** $\eta$ by $N_v/(1152\pi^2)$. Neither changing sides nor changing subtraction with compensation is retuning the law.

**R10v5P2b, v6P3, v7P1, v8P2.** The causal flat strip has Cauchy slices; the massless conformal wave equation and volume give weight $w^3$ on tests [24, Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6). In [31, (21)–(23), (61), (68)–(71), (83), (101), (109)–(111)](https://arxiv.org/pdf/gr-qc/0512118v2#page=8) the spacelike pole of $-iG^F$ is $1/(8\pi^2\sigma_g)$; the conformal trace gives $+\Box R/(2880\pi^2)$ and the Euler term in (1). With the conserved prescription fixed, an isotropic traceless remainder has constant $w^4\Delta\rho$; a smooth auxiliary flat past kills it locally by equality of kernels and subtractions. This is stronger than symmetry alone. **Hold:** two-column extraction obscures the sign at (70) and index placement at (6), (136a); check typeset pages against the expanded operators before asserting printing errors. [29, Appendix A (57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=24) warrants the pole caution, not a ruling on the journal. No independent absolute round subtraction here. [30, (20)–(21),(32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=5) gives unit lowest frequency and a positive cosine increment; $7200/(169\cdot1440)=5/169$ is occupation, not a vacuum normalization.

**R10v8M3/P1/P3, v5P2/a, v6P2/E1, S11b.3.** [32, Def. 3.9, Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=12) supplies the test map, weight $-2$ with factor $1/w$ on the causally convex strip, trivial first and second cohomology. Keep [27, (22)–(24), pairing before (29), M3–4, (36),(38),(67), Thm A.1 (A2)](https://arxiv.org/pdf/gr-qc/0303106v1) on **both** sides: $-i$ times past minus future acting on test two. Do not mix commutators. Spectral weight is constant per eigenspace; $w^2$ varies. The two collars require potential bisolutions, not merely a field-strength wavefront estimate. These textual fixes work. [33, (13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) gives Euclidean energies $37/240,11/120$, hence cylinder coefficients $222,132$. [5, (2.13a,b),(4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=14) flips the third tensor and its sign, allows radiation and rejects the divergent upper branch at fixed $\Lambda$. The round match has $\beta C=31/50$, not $19/50$, and $K/C=13/37$, not de Sitter. **Open:** a common local, isometry-covariant conserved Lorentzian observable with absolute vacuum value, splice trace and applicable Ward/ghost cancellation. No state or branch stability follows from this calibration.

## 3. Admissibility, scales and geometry

**R10v8M1/M2, R10b/c, R10-P1–4, v7M2/E1.** Line 134 correctly separates membership ($S-T^Q$) from the on-shell residual ($G-T^Q$); constant dust is decisive. Sphere tail and cylinder pressure now distinct. For $3/2<p<3$ the maximum attainable smaller bracket at fixed $Dh^2$ comes from both products positive maximal. The two active factors intersect at $1+\sqrt{2/3}$; left derivative cost decreases (sign $2-3p$), right increases, and outer amplitudes are at least six. Tight limiting bracket forces both products maximal. Thus lines 620–632 correctly state uniqueness and strict infima, not a new all-history optimum. The whole-axis positive comparison for $|Y'|$ does not cover cuts or crossings.

Analytic suprema, not samples: (17) costs $>3,>4$; (20) at $\alpha=0$ has amplitude $[13.5,18)$, variation 6, floors $(1,-2)$. Homogeneous flat costs $(48,256/3)D/|\alpha|$, minimum $f_R=-15$; curved $(96,32)$ with limiting $J=-15-32A/B$. General curved (19) forces $BC>1/2$. Slow control $(24,0.32)$ has floors $(-7,-11)$. None passes both unit cuts. Convert by $G_N/D$; §5 gives bare Planck thresholds, not higher-order suppression. A large cylinder passes scale tests but loses achronality past the antipode. Transferring the Hessian leaves an affine boundary term vanishing at both ends; a negative $f_R$ throughout reverses the average sign. Never divide at its zeros.

**R5, R10-P2.** Flags NEC/WEC/DEC/SEC, 1 pass, 0 global failure. General residual 1???, others ????; zero tensors 1111. On both physical saturations residual $-\Lambda g$ is 1110; $G,T^Q,Q_1,Q_3,S_{\rm tr}$ each 0000. On strict witnesses $G,T^Q$ 0000; $Q_1$ 0000 unless zero; $Q_3$ 0000 for positive $B$, 1001 cosmologically or 1110 statically for negative $B$. Transfer satisfying (21) gives 1110/1001 respectively, otherwise 0000. Strict residuals admit profile-dependent $\psi'=\sqrt N$, $V=s(\Pi-N/2)$ by conservation; no division through zeros. For any such residual the remaining flags test $(\Pi,2\Pi-N,3N-2\Pi)$ or $(N-\Pi,N-2\Pi,2\Pi-N)$ globally. Not a fixed matter theory. Radiation alone 1111 for nonnegative density, else 0000.

**R6, v6M2.** $d\lambda=w\,dr$ protects the selected line, not the hemisphere face or Poincaré horizon. Full sphere distance and lifted wall optical distance equal the line time separation below $\pi$; never wrap time. Complete fibres and bounded $w^{-1}$ control continued geodesics. Full cosmologies are globally hyperbolic [19, Thm 1](https://arxiv.org/pdf/1704.00353v4); static diamonds escape. For the static slab and lifted spherical wedge short arcs stay inside; prefix surplus yields divergent distance by waiting near a finite boundary or the growing square-root bound at infinite time. Thus [25, Prop. 2.3, Thm 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=4) applies in both directions, not to the cuts. These are analytical, not Lean conclusions.

## 4. Provenance and holds

**R1, v8M4.** Matched all nine local blob IDs to the [public tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/8c403a4e258fbed3b7d139e198120925b7c16d23?recursive=1), all seven SHA-256 inputs, Challenge 1–242 and 253–257 to Main 1–242 and 6094–6098. Challenge 13–64,103–134,154–173,181–221 match signed tensors, nonzero complete geodesic, a.e. strict AC competitors, signature, conservation, all-component equation, domain factor, NEC and integrability. First conjunct only. Lean 4.35.0, nine resolved pins including Mathlib `56a00585`, nanoda and three allowed axioms; receipts 67 then 71 report exit zero. Statement and solution appeared together. [Paper history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md) returned oldest first when reversed: `09bb91e fdf8f32 8eb2ceb d5ee605 59de0c0 946e26e 1fd4175`; no public v9 established. Audit 84, warning, submission 85 and historical environment internal-only, not replayable. No builds.

**R7–10, S10–12:** retain distinct signed-chart result, no propulsion claim. Hold clean replay, specialist review, full prior-art priority and journal/erratum comparisons (including Anderson, Simon, Parker–Simon, Brown–Cassidy, Starobinsky); not independently checked. No transfer of earlier approval.

## 5. Independent runnable calculation

`node -` with this block on stdin; ran in isolated JS. At a point use normalized warp derivatives `a,b,c,d` of orders 1–4, `z` slice term, `u,v` derivatives of $F$. Mixed Ricci eigenvalues `l,m` have multiplicities 1,3; `L,M` are mixed Hessian eigenvalues of $R$. Construct (1) before testing (7),(10) and [34] divided by $k_4$ (energy also by $w^2$). Exact small integers/halves on the grid, not a continuum proof; last rows use floating point.

```js
let n=0,flat=0;
for(let s of [-1,1]) for(let z of [0,1,2])
for(let a=-2;a<=2;a++) for(let b=-1;b<=1;b++)
for(let c=0;c<=1;c++) for(let d=0;d<=1;d++){
 let x=a*a+z,y=b-x,f=b+x,r=6*s*f;
 let u=c+a*b-2*a**3-2*a*z,
 v=d+b*b-8*a*a*b+6*a**4+(6*a*a-2*b)*z;
 let l=3*s*b,m=s*(b+2*x),t=l*l+3*m*m;
 let L=-6*v,M=-6*a*u;
 let h=(j,k)=>2*k-2*(L+3*M)+r*r/2-2*r*j;
 let g=j=>j*j-2*r*j/3-t/2+r*r/4;
 for(let [A,B] of [[0,0],[1,0],[0,1]]){
 let P=(j,k)=>j-r/2+s*(A*h(j,k)/6+B*g(j));
 let i=P(l,L),o=P(m,M),e=-s*i;
 if(e!==3*x+A*(3*f*y-6*a*u)-3*B*x*x ||
 s*(o-i)!==-2*y+2*A*(v-a*u+2*f*y)+4*B*x*y)throw Error('blocks');
 n++;
 if(s===1&&z===0){
 let E=A*(a*c-b*b/2+a*a*b-1.5*a**4)+B*a**4/2-a*a/2;
 let T=-A*(d+3*a*c+b*b-5*a*a*b)-2*B*a*a*b+a*a+b;
 if(e!==-6*E || i+3*o!==-6*T)throw Error('GRS');flat++;
 }
 }
}
console.log(n,flat);
let p=1+Math.sqrt(2/3),q=1/(2*p*(3-p));
for(let [a,b,c,m] of [[q,q,4*p*p,1],[.12,.62,4,62]]){
 let x=12*b,y=c*b;
 console.log([x,y,1-4*a,1-4*a-2*b,Math.ceil(360*Math.PI*Math.max(x,y)/m)].map(v=>+v.toFixed(8)).join(' '));
}
```

Actual output: block and flat counts; scalar then vector costs, coupling infima, minimum species count.

```text
1080 180
2.79091846 3.06969385 0.06969385 -0.39545923 3472
7.44 2.48 0.52 -0.72 136
```
