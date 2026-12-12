# Scaled endpoint selection and a strict two-screen deficit

**Abstract.** Let $T,\delta,R>0$, and let a relation $S\subset\mathbb R^3\times\mathbb R^3$ admit a displacement of at least $T+\delta$ from the origin, but at most $T+\delta/4$ from starts of norm at least $R$. On the compact part with starts of norm at most $R$, maximize $\|y-rx\|$ with $r=1+\delta/(2R)$. The maximizing direction supports the pair $(x,y)$ against competitors in the **whole** relation. For every admissible unit-speed endpoint variation, the same scaling forces a uniform lower bound $\|Y'(0)-rX'(0)\|\ge r-1>0$ on the **scaled** velocity difference, even when $X'(0)=Y'(0)$. Given the prescribed flux boundary identities below, this yields $L\int_a^b(k_U(t)+k_W(t))\,dt\le -2(r-1)^2=-\delta^2/(2R^2)<0$ for every pair of variations, where $L=\|y-rx\|$ cannot be omitted. The theorem concerns Euclidean endpoint data and prescribed scalar fluxes, not spacetime geometry, causality, or energy conditions.

## 1. Statement

Write $V=\mathbb R^3$ with its Euclidean inner product. For $S\subset V\times V$, $p=(x,y)$ and $r\in\mathbb R$, put

$$
 K_R=\{(u,v)\in S:\|u\|\le R\},\qquad d_r(p)=y-rx,\qquad L_r(p)=\|d_r(p)\|.
$$

A unit vector $e$ **supports** $p$ if for every $(u,v)\in S$,

$$
 e\cdot u\le e\cdot x,\qquad e\cdot v\ge e\cdot y
 \quad\Longrightarrow\quad e\cdot u=e\cdot x,\qquad e\cdot v=e\cdot y.
 \tag{1}
$$

Thus simultaneous improvement, strict on at least one side, is excluded. Equality of projections is not equality of endpoints.

A **screen** at $(p,e,r)$ on $[a,b]$, $a<b$, consists of the following data:

* Differentiable $X,Y:\mathbb R\to V$ with $(X(0),Y(0))=p$ and $(X(s),Y(s))\in S$ for all $s$ in a neighborhood of zero. The velocities $X',Y'$ exist everywhere, have unit norm at zero, and are differentiable at zero with derivatives $A=X''(0)$ and $B=Y''(0)$.
* Functions $F,k:\mathbb R\to\mathbb R$ with $k$ continuous on $[a,b]$ and ordinary derivative $F'(t)=k(t)$ at every $t\in[a,b]$, including the endpoints, satisfying

  $$
  F(a)=r\,e\cdot A,\qquad F(b)=e\cdot B. \tag{2}
  $$

Here $s$ varies the endpoints; $t$ parametrizes the flux. For two screens $U,W$ on the same interval, **orthogonality** means $X'_U(0)\cdot X'_W(0)=Y'_U(0)\cdot Y'_W(0)=0$. No orthogonality to $e$ is stipulated.

**Theorem (`Arrival.advance`).** Let $T,\delta,R>0$. Assume:

1. $K_R$ is compact.
2. There is a $(0,y_0)\in S$ with $\|y_0\|\ge T+\delta$.
3. Every $(u,v)\in S$ with $\|u\|\ge R$ satisfies $\|v-u\|\le T+\delta/4$.
4. For **every** real $r>1$, every $p=(x,y)\in S$ with $\|x\|<R$ maximizing $L_r$ on $K_R$, and every unit $e$ with $d_r(p)=L_r(p)e$, there exist $a<b$ and two orthogonal screens at $(p,e,r)$ on $[a,b]$.

Set $r=1+\delta/(2R)$. There exist $p=(x,y)\in S$ and a unit $e$ such that $\|x\|<R$, $p$ maximizes $L_r$ on $K_R$, $d_r(p)=Le$ with $L=L_r(p)$, and

$$
 e\cdot(y-x)\ge T+\delta/2,\qquad e\text{ supports }p\text{ in }S.
$$

At this same $(p,e,r)$ an orthogonal pair exists on some interval. Moreover, **for every** $a<b$ and **every** two screens $U,W$ there on $[a,b]$,

$$
 \boxed{\displaystyle L\int_a^b (k_U(t)+k_W(t))\,dt
 \le -2(r-1)^2=-\frac{\delta^2}{2R^2}<0.} \tag{3}
$$

The pair in (3) need not be orthogonal or even distinct. Hypothesis 4 is stronger than existence at the selected scale alone; the proof calls it only at that scale. It ensures that the universal conclusion has an orthogonal instance.

## 2. Proof

**Selection.** The witness belongs to $K_R$, so continuity and compactness give a maximizer $p$ with $L\ge T+\delta>0$. Set $e=d_r(p)/L$. Since $(r-1)R=\delta/2$,

$$
 e\cdot(y-x)=L+(r-1)e\cdot x\ge L-(r-1)R\ge T+\delta/2. \tag{4}
$$

Any $(u,v)\in S$ attaining this lower bound on $e\cdot(v-u)$ must have $\|u\|<R$: otherwise Cauchy–Schwarz and hypothesis 3 bound that projection by $T+\delta/4$. This applies to $p$ and to every competitor satisfying the two inequalities in (1). For such a competitor, maximality now gives

$$
 0\le e\cdot(v-y)+r\,e\cdot(x-u)
 =e\cdot(v-ru)-L\le L_r(u,v)-L\le0.
$$

Both summands vanish because each is nonnegative and $r>0$. This proves global support without maximizing $L_r$ outside $K_R$. Hypothesis 4 supplies the asserted orthogonal pair.

**One screen.** Take any admissible screen on any $[a,b]$. By continuity of $X$ and strict interiority, its feasible pairs lie in $K_R$ near zero. Thus $g(s)=\|Z(s)\|^2$ with $Z=Y-rX$ has a local maximum at zero. We have $g'(0)=0$ and $g''(0)\le0$: if the latter derivative were positive, $g'(s)>0$ for all sufficiently small positive $s$, contradicting maximality by the mean value theorem. This requires no continuity of the second derivatives. With $Z(0)=Le$ the product rule gives

$$
 0\ge\tfrac12 g''(0)=\|Y'(0)-rX'(0)\|^2+L\,e\cdot(B-rA).
$$

The fundamental theorem of calculus and (2) identify the last projection with $\int_a^b k(t)\,dt$. For unit velocities $v=X'(0)$ and $w=Y'(0)$, the exact identity $\|w-rv\|^2=(r-1)^2+r\|w-v\|^2$ (or the reverse triangle inequality) gives $\|Y'(0)-rX'(0)\|\ge r-1$. Consequently the **per-screen** bound is

$$
 L\int_a^b k(t)\,dt\le-\|Y'(0)-rX'(0)\|^2\le-(r-1)^2. \tag{5}
$$

**Two screens.** Add (5) twice and use linearity of integration. This proves (3). The factor two counts two separate estimates; it does not come from orthogonality or a tensor trace. Strict negativity comes from the scaled speed mismatch $\|w-rv\|\ge r-1>0$, even when $v=w$. The inequality against the negative bound is non-strict. ∎

## 3. Checking the all-scale hypothesis

The following example is independent of the formal proof. Take $T=\delta=1$, $R=2$ (so $\delta/R=1/2$, $r=5/4$), fix a unit $n$, and let

$$
 S=\{(x,x+2n):\|x\|\le1\}\ \cup\ \{(x,x):\|x\|\ge2\}.
$$

The truncated set is the union of two continuous images of compact sets, a closed ball and a sphere. The witness is $(0,2n)$, and the tail displacement is zero. On the outer sphere $L_r=2(r-1)$, whereas the inner ball has maximum $2+(r-1)$, uniquely at $x=-n$ by equality in the triangle inequality. Thus for $1<r\le3$ the only maximizer with start norm strictly below $R$ is $p=(-n,n)$, with $e=n$; at $r=3$ there are also boundary maximizers. For $r>3$ no interior maximizer exists, so hypothesis 4 holds **vacuously** above $3$ (screens can still be written down there, but none are required).

For each of two orthonormal vectors $h$ spanning $n^\perp$, take

$$
 X(s)=-n\cos s+h\sin s,\qquad Y(s)=X(s)+2n,\qquad
 F(t)=r-(r-1)t,\qquad k(t)=1-r
$$

on the common flux interval $[0,1]$, using these formulas on all of $\mathbb R$. The pairs stay in $S$, both velocities at zero are $h$ (showing that the unit velocities themselves need not be separated), and $A=B=n$, giving (2). This verifies the full scale quantifier. At the selected $r=5/4$, $L=9/4$ and the left side of (3) is $-9/8$, below $-1/8$. In contrast, at $r=1$ these same variations have zero flux difference. Also, for every $r>1$ the scaled objective is unbounded on the full diagonal tail: the distinction between truncated maximization and global support is essential here.

### Analytical remarks: sharpness and scale choice (outside receipt 149)

- **Sharpness and role of $L$.** Keep $T=\delta=1$, $R=2$, set $q=5/4$, and fix any $C\ge2$. Define $S=\{(x,qx+z):\|x\|\le1,\ \|z\|=C-\|x\|^4\}\cup\{(x,x):\|x\|\ge3\}$. For every $r>1$ all maximizers on $K_R$ are interior: for $r\ne q$, the radial envelope $C-\rho^4+|q-r|\rho$ peaks at $\rho>0$ with collinear $x,z$ along $e$, admitting transverse circle variations with $X'(0)=Y'(0)=h$ and linearly interpolated fluxes on $[0,1]$; at $r=q$, every maximizer has $x=0,z=Ce$, and taking $X(s)=sh$, $Y(s)=qX(s)+(C-s^4)(e\cos\omega s+h\sin\omega s)$ with $\omega=(1-q)/C$ yields $X'(0)=Y'(0)=h$ and $e\cdot(Y''(0)-qX''(0))=-(q-1)^2/C$. Multiplying by $L=C$ and summing two orthogonal screens gives **exact equality** $L\int_0^1(k_U+k_W)\,dt=-2(q-1)^2=-1/8$. Letting $C\to\infty$ also shows that $(T,\delta,R)$ alone imply no uniform strictly negative upper bound on the unmultiplied integral $\int_a^b(k_U+k_W)\,dt$.
- **Scale parameter.** The choice $r=1+\delta/(2R)$ is not unique: setting $r=1+c\delta/R$ for any $0<c<3/4$ retains projected displacement $\ge T+(1-c)\delta>T+\delta/4$ and yields the bound $-2c^2\delta^2/R^2$. For $c>3/4$, interior maximization can fail (shrinking the inner ball radius in §3 to small $d>0$ and raising the tail displacement to $5/4$ forces only boundary maximizers once $d<2-3/(2c)$).

## 4. Scope and comparison

[Olum, *Phys. Rev. Lett.* 81, 3567 (1998), gr-qc/9805003, Condition 1 and Eqs. (3)–(8)](https://arxiv.org/pdf/gr-qc/9805003) starts with a causal path and two surfaces for which only the designated pair is causally related, using null expansion and a genericity condition. [Gao and Wald, *Class. Quantum Grav.* 17, 4999 (2000), gr-qc/0007021](https://arxiv.org/abs/gr-qc/0007021) prove general gravitational time-delay theorems in null-complete spacetimes obeying the null energy and generic conditions. [Graham and Olum, *Achronal averaged null energy condition*, §IV.1](https://arxiv.org/html/0705.3193v2#S4.SS1) discuss a fastest curve by ordering departure and arrival at null infinity, and explain why restricting competitors by homotopy can matter. Here the order is on two scalar projections, ties are allowed, and the competitor set is precisely the supplied $S$. There is no assertion that $S$ records all causal connections, or even that a pair is joined by a curve. Support alone proves neither causal optimality nor achronality.

[Fewster and Kontou, *Class. Quantum Grav.* 37, 065010 (2020), arXiv:1907.13604, §2.2, Eqs. (19)–(22)](https://arxiv.org/html/1907.13604v1#S2.SS2) derive a null energy-functional Hessian with boundary terms and sum over parallel transported orthonormal directions to obtain a Ricci contraction. Here the Hessian is the elementary squared-distance block Hessian evaluated on $(rv,w)$ (compare [Crandall, Ishii and Lions, §3, display preceding (3.9)](https://arxiv.org/pdf/math/9207212)). The flux law (2) and $F'=k$ are **inputs**. Indeed, for given endpoint accelerations one can simply interpolate the two flux values linearly and take $k$ constant. Adding a smooth function vanishing at both ends to $F$ and its derivative to $k$ preserves the integral. Continuity forces each integrand to be negative somewhere in $(a,b)$, but **no sign at a prescribed point** (nor pointwise negativity everywhere) and no geometric identification follows. Even for the orthogonal witnesses, the two-screen sum is not a tensor trace without a common tensor and a suitable frame. There is no curvature or energy-condition conclusion.

In particular, embedding §3's endpoint pairs into flat Minkowski spacetime $g=-d\tau^2+|d\mathbf x-b(\tau)n\,d\tau|^2$ (with $\int_0^1 b(\tau)\,d\tau=1$) makes both displacements $2n$ and $0$ null-related and places $(-n,n)$ on a complete achronal inertial null line, yet the genuine affine time-speed ratio is $1$ rather than $r$ and the curvature is identically zero (while the full causal relation violates the tail cap). Thus the negative deficit in (3) is driven by the prescribed weight $r>1$ in (2), not by Ricci focusing. Any spacetime application requires an independent geometric derivation of global causal competition, first-variation affine speed matching, and a second-variation curvature trace.

The specific mathematical content is the use of one scale both to retain enough projected displacement to exclude exterior competitors and to force a uniform scaled velocity mismatch $\|w-rv\|\ge r-1$ in every arm. The bound controls the integral **multiplied by** $L$; a lower bound on $L$ cannot replace it in the denominator of a negative upper bound.

## 5. Formal record (P07f)

Project [`achronal-endpoint-deficit`](../proofs/achronal-endpoint-deficit/) (replay guide: [`research/proofs.md`](../proofs.md)), theorem `Arrival.advance`, frozen statement `Challenge.lean:51–65`, submitted theorem `src/Main.lean:106–120`. The submitted proof includes the private per-screen lemma `screen_bound`; the root conclusion is the selection, existence and universal two-screen assertion of §1. The Lean identifier `tidal` and docstring phrase “integrated trace” denote only scalar functions and their sum, imposing no tensor or curvature law. The §3 examples, sharpness remarks, and §4 literature/flat-spacetime comparisons are not part of the formal receipt.

* `Challenge.lean` SHA-256: `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`
* Submitted `src/Main.lean` SHA-256: `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`

Submission **186** records zero errors and zero sorries, with axioms `propext`, `Classical.choice`, `Quot.sound`. Comparator **149**, mode **plain** ([`receipts.json`](../proofs/achronal-endpoint-deficit/receipts.json)), records `accepted`, exit code `0`, for these hashes with `nanoda` and `lean-default`. The `sorry` warning concerns the frozen challenge; the archived inputs (`lean-toolchain`: `leanprover/lean4:v4.35.0`, `lakefile.toml`, `lake-manifest.json`, `comparator.json`, `SHA256SUMS`) preserve the warning that the manifest `inputRev` (`v4.35.0`) differed from the `lakefile.toml` commit pin (`56a005855ea17e0b0958f73ec801ae140b0a1679`). This is an existing local receipt, not an independent clean replay or a paranoid check. Audit task references **238**, **241**, **248** are not additional kernel receipts. No human specialist review has been performed.