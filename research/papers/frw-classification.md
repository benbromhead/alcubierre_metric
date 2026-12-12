# When does a residual null energy condition force null convergence in Friedmann cosmology?

**Abstract.** In a four-dimensional local curvature model, let $Y=\dot H-k/a^2$ and let $F$ be the dimensionless coefficient of null Ricci curvature in the residual tensor $G-T^Q$. For **every** real $k,\beta$ and $\alpha>0$, a positive scale factor on the entire cosmic-time axis satisfies $Y\le0$ if $F>0$ and the residual null energy condition ($N\ge0$) are **required only at times with $Y>0$** (nowhere else required). No positive lower bound on $F$, complete geodesic or integral is assumed. Growth of $a^4Y$ would otherwise force $\dot a\ge c a^{4/3}$ in one time direction. A separate flat identity requires **global** residual NEC ($N_0\ge0$ everywhere) together with $\beta+9\alpha\le0$ to make $\Omega$ nonincreasing (the conditional sign premise of Part I does not suffice), and forces staticity only if $\Omega$ is constant. We compare flat rigidity at curvature amplitudes $\le9/11$ with a closed-universe boundary criterion and with closed examples at $\alpha<0$, $10\le\beta/|\alpha|\le28$. In those open-hemisphere charts $f>F\ge1/500$ and the residual weak energy condition hold, yet a complete achronal null geodesic has a finite negative total average. We quantify how far these examples cross the closed rigidity bound (both via an integral lower bound and analytically $C\Xi(0)>27/5$ at the center) and verify analytically that they fail a joint small-amplitude/slow-variation test ($A>1.8$, $D_1>0.24$, $D_2>0.15$). This is a conditional mathematical classification for a prescribed, unreduced local tensor law—not a quantum-state construction, not a claim about Alcubierre warp metrics, and not a substitute for independent replay or human specialist review.

[Exact A09b challenge](#frozen-statement) · [Proof and scope](#2-the-two-scalar-statements-and-their-proof) · [Internal evidence and replay limits](#6-evidence-and-replay-limits)

## 1. The common null projection

Use signature $(-+++)$, $R_{bd}=R^a{}_{bad}$ with derivative terms $\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}$ in $R^a{}_{bcd}$, and $8\pi G_{\rm N}=1$. Write $G$ for the Einstein tensor. With $\Box=\nabla^a\nabla_a$ define

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23RR_{ab}-\tfrac12g_{ab}R_{cd}R^{cd}+\tfrac14g_{ab}R^2,\\
T^Q&=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)},\qquad S=G,\qquad D=G-T^Q .
\end{aligned}
$$

$S$ is total; $D$ is the **residual tensor**, not an identified matter system. Both must be smooth, symmetric and conserved in the chart applications. For $g=-dt^2+a^2\gamma_k$ with spatial sectional curvature $k$ in $\gamma_k$, set

$$
H=\dot a/a,\quad X=H^2+k/a^2,\quad Y=\dot H-k/a^2,\quad U=Y+2X,
\quad f=1-2\alpha U,\quad F=f-2\beta X .
$$

**Reduction (analytic).** The mixed Christoffel symbols $\Gamma^t_{ij}=Hg_{ij}$, $\Gamma^i_{tj}=H\delta^i_j$ and $\mathrm{Ric}(\gamma_k)=2k\gamma_k$ give Ricci endomorphism eigenvalues $3(X+Y),3X+Y$ (the latter triple), $R=6U$ and Schouten tensor $Xg/2-Y\,dt^2$. Thus $f=1-\alpha R/3$. In the chart test $P=\mu g+d\,\omega\otimes\omega$ for the Schouten tensor, $\mu=X/2$ is unique by rank and $F=f-4\beta\mu$. For null $l$, subtracting the two eigenvalues and their squares gives $G_{ll}=R_{ll}=-2Y(l^t)^2$ and $H^{(3)}_{ll}=-2XR_{ll}$. Since $\nabla_i\nabla_jR=-H\dot Rg_{ij}$,

$$
\boxed{D_{ll}=F R_{ll}-\nabla^2 f(l,l)=N(l^t)^2.}\tag{1}
$$

Here $\rho=D_{tt}$ and $p$ is its isotropic pressure. Substitution of $H^{(1)}_{tt}=-6H\dot R+18YU$, $H^{(3)}_{tt}=-3X^2$ gives

$$
\begin{aligned}
\rho&=3X-3\beta X^2+\alpha(3YU-6H\dot U),\\
N=\rho+p&=-2YF+2\alpha(\ddot U-H\dot U)\\
&=-2YF+2\alpha\{\ddot Y+3H\dot Y+4Y(Y+k/a^2-H^2)\} .\tag{2}
\end{aligned}
$$

Indeed $\dot X=2HY$, $\dot U=\dot Y+4HY$; these identities also give $\dot\rho+3HN=0$ without dividing by $H$. Spatial conservation follows by symmetry; $G$ is conserved by Bianchi. Thus residual NEC is $N\ge0$, total NEC is $Y\le0$. The obstacle to inferring the latter algebraically is that (1) differentiates **$f$, not $F$**.

**Notation summary.** Symbols are kept distinct across sections:

| Symbols | Meaning |
|---|---|
| $G,T^Q,D$ | Einstein tensor, local anomaly tensor $-\tfrac\alpha6 H^{(1)}-\beta H^{(3)}$, residual tensor $G-T^Q$ |
| $k,a,H$ | Spatial sectional curvature, positive scale factor, Hubble rate $\dot a/a$ (dots $=d/dt$) |
| $X,Y,U$ | $H^2+k/a^2$, $\dot H-k/a^2$, $Y+2X$ (with $R=6U$ and $R_{ll}=-2Y(l^t)^2$) |
| $f,F$ | $1-2\alpha U=1-\alpha R/3$ and effective coupling $f-2\beta X$ |
| $\rho,p,N$ | Residual energy density $D_{tt}$, isotropic pressure, null sum $\rho+p=D_{ll}/(l^t)^2$ |
| $P_0,r,E,w$ | Part I variables: $a^4Y$, $(\dot Y+4HY)/a$, $X+Y/2$, scaled speed $Ha$ |
| $x,\Omega,Q$ | Part II flat variables: $x>0$ ($\dot x=-Hx$), monotone quantity $\Omega$, companion $Q$ |
| $\eta,(\eta_-,\eta_+),v,u,T$ | §4 closed conformal time ($d\eta=dt/a$), strip $\subseteq(-\pi/2,\pi/2)$, $v=1/a$, $u=v'$, $T=\tan\eta$ |
| $W,C,\Xi,B$ | §4 calibration quantities: $u+vT$, $2\beta+4\alpha$, $(u-vT)^2+2v^2T^2+6v^2$, boundary quantity $B$ |
| $q,u_*,b_*$ | §4–5 A03 denominator polynomial $q(\tanh^2(\sigma t))$, scaled couplings $|\alpha|\sigma^2$, $\beta\sigma^2$ |

## 2. The two scalar statements and their proof

**Theorem (A09b, `FRWRigid.frw_rigidity_kernels`).** All functions in each part are real-valued on $\mathbb R$. Dots mean ordinary pointwise derivatives everywhere, not additional continuity of the highest derivative. The two parts are independently quantified.

**I.** Let $\alpha>0$, $\beta,k\in\mathbb R$. Take $a,H,Y,Y_1,Y_2$ with

$$
a>0,\qquad \dot a=Ha,\qquad \dot H=Y+k/a^2,\qquad \dot Y=Y_1,\qquad \dot Y_1=Y_2.
$$

Use `Feff` for $F$ above and `Ncl` for the last line of (2) with $Y_1,Y_2$ in place of $\dot Y,\ddot Y$. Assume, at every $t$,

$$
Y(t)>0\ \Longrightarrow\ F(t)>0\ \text{and}\ N(t)\ge0 .\tag{3}
$$

Then $Y\le0$ everywhere. In particular neither sign in (3) is asserted on the resulting solution.

**Proof.** Put

$$
P_0=a^4Y,\qquad r=(Y_1+4HY)/a,\qquad E=X+Y/2,\qquad w=Ha.
$$

The product rule gives a chain of identities:

$$
\dot P_0=a^5r,\qquad 2\alpha a\dot r=N+2YF,\qquad
\dot E=ar/2,\qquad \dot w=a(E+Y/2).\tag{4}
$$

Suppose $Y(t_0)>0$. We can take $r(t_0)\ge0$: replacing the functions by $(a,-H,Y,-Y_1,Y_2)$ evaluated at $-t$ preserves the equations, $F,N$ and (3), but reverses $r$. On the positive component of $Y$ to the right of $t_0$, (3) gives $\dot r>0$, so $P_0\ge P_0(t_0)=:p_*>0$. A finite right endpoint would still have $P_0\ge p_*$ by continuity, impossible. Thus on the entire future half-line $Y>0$, and after any fixed $t_1>t_0$ we have $r\ge c:=r(t_1)>0$.

It matters that $X$ may be negative. If $E$ stayed negative after $t_1$, then $k<0$ and $p_*\le a^4Y<2(-k)a^2$. This bounds $a$ away from zero, so $\dot E\ge ca/2$ has a positive constant lower bound, a contradiction. Hence eventually $E\ge0$ and stays so. Now

$$
\dot w\ge P_0/(2a^3)>0.
$$

If $w$ never became positive, $a$ would be nonincreasing and this lower bound would be uniformly positive. Choose $T\ge t_1$ after which $E\ge0$ and $w>0$, including at $T$.

Choose $b=\min\{c/6,(P_0w/a^6)(T)\}>0$. Then

$$
(P_0 w-ba^6)^{\displaystyle\cdot}=a^5w(r-6b)+P_0\dot w\ge0,
$$

so $P_0w\ge ba^6$ and $w\dot w\ge ba^3/2$. Next take $d=\min\{3b/8,(w^3/a^4)(T)\}>0$. Since

$$
(w^3-da^4)^{\displaystyle\cdot}=w(3w\dot w-4da^3)\ge0,
$$

we have $w^3\ge da^4$. Consequently $(a^{-1/3})^{\displaystyle\cdot}\le-d^{1/3}/3$, impossible for a positive function on an infinite half-line. All derivative comparisons use the mean value theorem on compact intervals. This proves I.

**II.** Independently let $\alpha,\beta\in\mathbb R$ and $x,H,H_1,H_2,H_3$ satisfy $x>0$, $\dot x=-Hx$, $\dot H=H_1$, $\dot H_1=H_2$, $\dot H_2=H_3$. Define, in order, `Nflat`, `Om` and `Qf`:

$$
\begin{aligned}
N_0&=-2H_1+4\beta H^2H_1+\alpha(12H_1^2+6HH_2+2H_3),\\
\Omega&=x^3[-2\alpha H_2-12\alpha HH_1+2H-(4\beta/3+12\alpha)H^3],\\
Q&=x^3[1+3\alpha(H_1+9H^2/2)].
\end{aligned}
$$

Then, without sign assumptions on the coefficients,

$$
\dot\Omega=x^3[-N_0-6H^2+4(\beta+9\alpha)H^4],\qquad
\dot Q=-\tfrac32\Omega+(117\alpha/2+2\beta)(\dot x)^3.\tag{5}
$$

If $\beta+9\alpha\le0$ and $N_0\ge0$ everywhere, $\Omega$ is nonincreasing and **if** $\Omega(t)=\Omega(0)$ for all $t$, **then** $H\equiv0$.

**Proof.** Differentiation of $x^3A$ amounts to multiplying $\dot A-3HA$ by $x^3$. For the first bracket the $\alpha H^2H_1$ terms cancel, leaving $-12\alpha H_1^2-6\alpha HH_2-2\alpha H_3$ in addition to $2H_1-4\beta H^2H_1-6H^2+(4\beta+36\alpha)H^4$. The second gives $3\alpha H_2+18\alpha HH_1-3H-81\alpha H^3/2$, as in (5) since $(\dot x)^3=-H^3x^3$. Under the two signs, $\dot\Omega\le-6x^3H^2\le0$, proving both conclusions. For $k=0$, $x=1/a$, (2) gives $N_0=N$. No equality of endpoint limits, constancy of $\Omega$, or complete-geodesic rigidity is deduced by this clause.

**Necessity of global residual NEC in II (analytic).** The conditional hypothesis (3) of Part I does **not** suffice for Part II's monotonicity: take $k=0$, $\alpha=1$, $\beta=-9$, $a=e^{-t^4/4}$, $x=1/a$, $H=-t^3$. Then $Y=-3t^2\le0$ and $F=1+6t^2+14t^6>0$ everywhere, so (3) holds vacuously; yet $N_0(0)=-12$ gives $\dot\Omega(0)=12>0$, while $N_0(1)=246$ gives $\dot\Omega(1)=-252e^{3/4}<0$, refuting monotonicity in either direction. Similarly, Part I requires the whole cosmic axis: on $|t|<1/2$ with $k=\beta=0$, $\alpha=1/4$, $a=e^{t^2/2}$, $H=t$, one has $Y=1>0$, $F=1/2-t^2>0$, and $N=1>0$.

## 3. What the signs classify

The geometry in this section is analytic, not part of A09b. A nonzero null tangent with affine parameter $s$ satisfies $(a\,dt/ds)_{,s}=0$ by the time geodesic equation. Normalize $d\ell=a\,dt=a^2d\eta$ with $d\eta=dt/a$. A two-sided complete null geodesic visits all cosmic times and requires both integrals of $a\,dt$ to diverge. A **null line** here is such a geodesic with achronal image: no two of its points admit an absolutely continuous, future timelike almost-everywhere connection. The chart ANEC test requires $G_{ll}\in L^1(d\ell)$ for $l=d/d\ell$ and asks whether $\mathcal I=\int G_{ll}\,d\ell\ge0$. Part I gives pointwise nonnegativity before these qualifications. For $\alpha=0$ the same implication follows directly from $N=-2YF$.

**Consequences of $Y\le0$ on the whole cosmic axis.**

* **Open, $k<0$.** No such positive scale factor exists. Since $\dot H\le k/a^2<0$, reverse time if necessary to have $H(t_0)>0$. To the past $H\ge H(t_0)$, hence $a\to0$ exponentially or faster. There $\dot X=2HY\le0$, so $\dot a^2\ge -k+X(t_0)a^2\ge-k/2$ far enough back. Positive speed bounded away from zero contradicts positivity on the infinite past.
* **Flat.** $H$ is nonincreasing. Any positive value makes $\int a\,dt$ finite to the past by the same exponential estimate; any negative value does so to the future. Thus one complete null geodesic forces $H=0$. Whole cosmic time alone does not: $a=e^{ht}$, $h>0$, has $Y=0$ but finite past affine length.
* **Closed, normalized to $k=1$.** On the full round sphere a null line forces conformal duration $L\le\pi$: the spatial projection has unit speed in $\eta$, and an arc longer than $\pi$ admits a timelike shortcut by the spherical distance bound. Center the interval at zero and set $v=1/a$. Then $v'=-H$, $Y=-v(v''+v)$ with primes in $\eta$. As a function of $z=\tan\eta$, $v/\cos\eta$ has derivative $v'\cos\eta+v\sin\eta$, nondecreasing since its $\eta$ derivative is $(v''+v)\cos\eta\ge0$. For $L<\pi$, $\int d\eta/v=\infty$ at each end supplies sequences with $v\to0$ there; convexity between them contradicts positivity. For $L=\pi$ a positive slope anywhere would force at least linear growth to the right, bounding $v$ away from zero there; a negative slope does the same to the left. Both contradict infinite cosmic time. Thus $v=h\cos\eta$, $h>0$, the closed de Sitter profile. This uses the full sphere for the shortcut, not an arbitrary subchart.

| Result | Geometry and hypotheses | Conclusion and scope |
|---|---|---|
| A09b I | Whole cosmic axis, any $k,\beta$, $\alpha>0$, conditional (3) on $\{Y>0\}$ | $Y\le0$; scalar theorem. The three consequences above require the stated geometric inputs. |
| A09b II | Flat jets, $\beta+9\alpha\le0$, **global** $N_0\ge0$ | (5), monotonicity and conditional equality case; no $F$ assumption. |
| [A08a](flat-frw-rigidity.md) | Smooth positive flat $a$ on $\mathbb R$, residual NEC everywhere, one complete null geodesic; either $\beta\ge0,F>0$ everywhere or $\lvert\alpha R\rvert,\lvert\beta\lambda\rvert\le9/11$ for every real Ricci eigenvalue | Constant $a$, either sign of $\alpha$; neither achronality nor integrability needed for staticity. |
| [A07d](closed-frw-rigidity.md) | Unit closed reduction, strip $(\eta_-,\eta_+)\subseteq(-\pi/2,\pi/2)$ and endpoint data below, $\alpha\le0$, global $N\ge0$, $C\Xi<3$ | Cosine on the specified interval; scalar theorem, not completeness. |
| [A03](positive-coupling.md) | Closed hemisphere, $\alpha<0$, $10\le\beta/\lvert\alpha\rvert\le28$, residual WEC, $f>F>0$ | For **each** pair a negative integrable total average on a null line. |
| [A03 mirror](positive-coupling.md#6-the-static-mirror) | Reverse both signs and use a spacelike warp normal; residual NEC, $f>F>0$ | Same negative average; not FRW and not residual WEC. |
| *[A01](anomaly-classification.md) (sibling)* | Unrestricted conformally flat chart model, residual NEC, no extra coupling/amplitude cap | Universal achronal ANEC holds **iff** $\alpha=\beta=0$; some witnesses are extendible or non-FRW. |
| *[A02](small-curvature.md) (sibling)* | Extendible non-FRW Cauchy chart, $\alpha<0$, $\beta>3\lvert\alpha\rvert/4$, arbitrary $c>0$ | Negative ANEC with $\lvert\alpha R\rvert,\lvert\beta\lambda\rvert\le c$ (amplitude only; fails slow variation). |
| *[A04](open-vacuum-bounce.md) (sibling)* | Open FRW ($k=-1$), every $\alpha,\beta<0$, pure residual $-\Lambda g$ ($\Lambda=-3\beta/\alpha^2>0$) | Global bounce with Cauchy time and negative ANEC (outside free conformal-field $\beta>0$ sign). |

**Open cells.** Several regimes in this table remain unresolved: (i) flat or closed complete FRW with $\alpha<0$, $\beta<0$, and $F>0$ outside the strip/calibration hypotheses of A07d; (ii) whether the $9/11$ flat amplitude cutoff of A08a is sharp (or extends analytically); (iii) closed positive-$F$ behavior outside $10\le\beta/|\alpha|\le28$ (in particular $0<\beta/|\alpha|<10$ and $\beta/|\alpha|>28$); and (iv) the central open physical question of whether any negative-ANEC counterexample in this model survives **both** small curvature amplitude and slow variation simultaneously (see §5). Non-cosmological Alcubierre trace obstructions (such as P05) are kept separate and are not part of this FRW classification.

**Overlap.** For $\alpha>0$ the flat positive-$F$ case follows here for either sign of $\beta$. A08a also handles negative $\alpha$. Its corrected expansion is $Z=(d\log f/d\ell)+(2-4\beta H^2/(3f))H/a$, not $\Omega$. The two A08a tests overlap: if the amplitude bound is $c\le9/11$ and $\beta\ne0$, then $\dot H\le c/|\beta|-3H^2$ forces $3|\beta|H^2\le c$ globally. Otherwise $y=-H$ or its time reverse starts above $b=\sqrt{c/(3|\beta|)}$ and grows at least as $3(y^2-b^2)$, reaching infinity in finite time. Hence $F\ge1-c>0$ (also for $\beta=0$). This [analytic comparison](flat-frw-rigidity.review.md) does not change the certified cutoff.

**Strictness.** The same [flat comparison](flat-frw-rigidity.review.md) gives $a=\sqrt{\cosh(2ht)}$, $h>0$, $4\alpha h^2=1$, $\beta=0$. Here $H=h\tanh(2ht)$, $Y=2h^2\operatorname{sech}^2(2ht)>0$, $R=12h^2$, $F=f=0$, $D=-3h^2 g$. Straight conformal null lines are achronal and complete since $a\ge1$, and $-2\int Y\,dt/a$ is finite and negative. Thus replacing $F>0$ by $F\ge0$ fails.

## 4. Where the closed examples cross the rigidity bound

The same $r$ as in (4) occurs in [A07d](closed-frw-rigidity.md). On $(\eta_-,\eta_+)\subseteq(-\pi/2,\pi/2)$, allow endpoints at the poles. With four successive derivatives of $v$ on the interior, put

$$
\begin{aligned}
u&=v',\quad T=\tan\eta,\quad W=u+vT,\quad C=2\beta+4\alpha,\\
\Xi&=(u-vT)^2+2v^2T^2+6v^2,\qquad r=v^2Y'-4vuY,\\
B&=2\alpha r+2vW-2C[vu^3/3+v^3u+(T^3/3+T)v^4].
\end{aligned}
$$

Here $X=u^2+v^2$, $Y=-v(v''+v)$ and $N=-2YF+2\alpha r'$. Differentiating $vW$ gives $W^2-Y$ and differentiating the bracket gives $W^2\Xi/3-XY$. Hence

$$
B'=N+\tfrac23(3-C\Xi)W^2-4\alpha Y^2.\tag{6}
$$

For $\alpha\le0$, global $N\ge0$, $C\Xi<3$ (automatic for $\beta\le-2\alpha$), and **both one-sided limits of $B$ zero**, monotonicity forces $B=0$, then $W=0$ and $v=h\cos\eta$. No positivity of $v$ is required in that scalar statement. A shorter positive cosine still works unless $v\to0$ is required at an interior end. For $v>0$ on the entire cosmic axis the cosine needs the full strip.

**Counterexamples and a quantitative separation (analytic).** [A03, Tables 1–2](positive-coupling.md#4-three-scale-factors-and-an-exact-sign-certificate) supplies three profiles $a=K\cosh(\sigma t)/(\sigma q(\tanh^2(\sigma t)))$ with $180\le q\le1000$. In order of ratio intervals $[10,14],[14,20],[20,28]$, $L/\pi$ equals $174023/174080,194423/194560,52535/52544$. Its rational sign certificates establish $\rho,N\ge0$, $f>F\ge1/500$. In contrast to a general strip, $T$ is bounded up to both ends. The profiles give bounded $H,Y,\dot Y$, with $v\to0$, hence $r,B\to0$. The great circle $(\cos\eta,\sin\eta,0,0)$ stays inside the hemisphere; $a$ is bounded below so its affine parameter covers $\mathbb R$. Bounded $Y$ and finite $L$ ensure absolute integrability. With the normalization of §3,

$$
\mathcal I=-2\int Y\,d\eta=2\int(v^2-u^2)\,d\eta=-2\int W^2\,d\eta<0.
$$

The boundary terms $vu,v^2T$ vanish; equality would give a positive cosine vanishing at interior ends. Also $\int N\,d\eta=-2\int FY\,d\eta\ge0$ so $Y$ changes sign. Integrating (6) now identifies exactly why $F>0$ does not replace the calibration bound:

$$
\sup C\Xi\ \ge\ \frac{\int C\Xi W^2}{\int W^2}
=3+\frac{\tfrac32\int N+6|\alpha|\int Y^2}{\int W^2}
\ \ge\ 3+\frac{3|\alpha|\,|\mathcal I|}{L}>3 .\tag{7}
$$

All integrals in (7) are in $\eta$; the last step uses Cauchy–Schwarz and $\int Y=\int W^2$. Independently, at the even center $t=0$ ($u=T=0$), $C\Xi(0)=12(b_*-2u_*)(1000/K)^2$; because $(u_*,b_*)$ interpolates the six row endpoints affinely, evaluating the six exact rational endpoints gives **$C\Xi(0)>27/5$** uniformly across all three A03 rows (well above the calibration threshold $3$). Both (7) and this central bound are analytical consequences combining the earlier arguments; neither is a new comparator conclusion or a sharp threshold in $\beta/|\alpha|$.

**Domains.** For any two points of the designated geodesic, their conformal separation is $<L<\pi$ and equals their full round distance. A timelike competitor would have strictly smaller spatial length, impossible even outside the hemisphere. Other geodesics in the chart can reach the omitted equator in finite affine time. On the natural $\mathbb R\times S^3$ extension the same local tensor signs hold everywhere by isotropy. Slices are Cauchy by the unit conformal speed bound and compactness. Along any affine geodesic the spatial momentum norm $J=a^2|d\mathbf p/ds|_\gamma$ is constant by the spatial equation and $(dt/ds)^2=J^2/a^2-g(\dot\Gamma,\dot\Gamma)$. The lower bound for $a$ bounds both speeds, so at a finite affine end position and tangent stay in a compact set and the geodesic equation continues. This proves completeness of that extension, not of the chart. In particular it excludes a proper smooth connected isometric extension of the full sphere spacetime: a short geodesic in a convex normal neighborhood from inside to a boundary point would contradict completeness. These are analytic statements, not formal full-sphere, low-regularity extension or general inextendibility results.

**Static comparison.** [A03 §6](positive-coupling.md#6-the-static-mirror) instead uses $ds^2+b(s)^2y^{-2}(-d\tau^2+dy^2+dz^2)$, $y>0$, $b$ the same profile, with both coefficients reversed. The curvature scalar and Schouten metric coefficient flip signs, preserving $f,F$. For $\eta=\int_0^s du/b(u)$ the chart is conformal to the Minkowski sector with spatial coordinates $(y\cos\eta,y\sin\eta,z)$. The straight segment $(1,\tau,0)$ is achronal, $d\ell=b\,ds$ makes it complete and $G_{ll}=-2Y/b^2$ gives the same integral. The Poincaré-patch chart has two distinct domain defects: causal diamonds can approach the missing timelike boundary $y=0$, and on the totally geodesic slice $s=0$ the null ray $\tau=y,z=0$ reaches the Poincaré horizon $y=\infty$ in finite affine parameter $\propto\int^\infty y^{-2}\,dy$. Analytically, replacing the Poincaré fiber by the universal cover of $\mathrm{AdS}_3$ extends the chart smoothly with unchanged local tensor signs (by fiber symmetry) and preserves achronality of the designated line (any timelike competitor projects to a timelike fiber curve constrained by the unit spatial speed bound). Because $\inf b>0$ and the $\mathrm{AdS}_3$ cover is geodesically complete, every affine geodesic continues indefinitely, so the extended spacetime is geodesically complete and smoothly inextendible—though **not** globally hyperbolic (fixed-$s$ AdS diamonds still approach conformal infinity). Neither completeness of all chart geodesics nor maximality is part of the A03 Lean certificate.

## 5. Energy conditions and physical limits

For an orthonormal type-I tensor with density $e$ and pressures $p_i$, NEC requires $e+p_i\ge0$ for every $i$; WEC adds $e\ge0$, DEC requires $e\ge|p_i|$, SEC adds $e+\sum p_i\ge0$ to NEC. Entries are **global** in order **NEC / WEC / DEC / SEC**, with Y = holds, N = fails somewhere. The table is analytic; the Lean receipts do not certify all its entries (in particular, the starred entries `Y*` are established analytically by exact rational Bernstein enclosures across all three A03 rows, outside the A03 Lean receipts).

| Example | Total $G$ | Residual $D$ | Local term $T^Q$ |
|---|---|---|---|
| Flat constant $a$ | Y/Y/Y/Y | Y/Y/Y/Y | Y/Y/Y/Y |
| Closed cosine or flat exponential, rate $h>0$ | Y/Y/Y/N | $V(1-\beta h^2)$ | $V(\beta)$ |
| Flat $F=0$ example | N/N/N/N | Y/Y/Y/N | N/N/N/N |
| Each of the three A03 closed families | N/N/N/N | Y/Y/Y*/N | N/N/N/N |
| Each corresponding static mirror | N/N/N/N | Y/N/N/Y* | N/N/N/N |

$V(d)$ denotes Y / $(d\ge0)$ / $(d\ge0)$ / $(d\le0)$: on de Sitter $D=-3h^2(1-\beta h^2)g$, $T^Q=-3\beta h^4g$. A negative total integral implies pointwise NEC failure somewhere for $G$ and, by residual NEC, for $T^Q$ too. In A03 let $b_*=\beta\sigma^2$ on the closed side. At either end $N\to0$, $\rho\to3\sigma^2(1-b_*)>0$, so residual SEC fails. The mirror has density $p$ and pressures $(\rho,-p,-p)$ in terms of the closed residual, hence negative density (WEC/DEC failure) at the ends, while its SEC sum is $\rho-p=2\rho-N$. Exact rational Bernstein enclosures on $x=\tanh^2(\sigma t)\in[0,1]$ at all six paired row endpoints (extended affinely across each row) establish $\rho/\sigma^2\ge1.9$ and $(\rho-p)/\sigma^2\ge3$, proving closed residual DEC and mirror residual SEC throughout all three families (analytic only). Moreover, on each closed profile one can reverse-engineer a profile-specific canonical minimally coupled scalar ($\dot\phi=\sqrt{N}$, $V=\rho-N/2$) reproducing $D$; this is a per-profile reconstruction, not a common prescribed matter theory and not a realization of $T^Q$.

**Scheme before scale.** With $\hbar=c_{\rm light}=1$, restore $\ell_P^2=G_{\rm N}$ and absorb $8\pi G_{\rm N}$ into the stress. Then $\alpha,\beta$ have dimensions of length squared. In conformally flat geometry $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$, $E_4=2R^2/3-2R_{ab}R^{ab}$. For real conformal scalars, Majorana fermions and vectors counted by $(n_s,n_M,n_v)$, the **trace** dictionary of [Grisa–Pujolàs, (3.2)–(3.9)](https://arxiv.org/pdf/0712.2786#page=10) is

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0).
$$

$\Delta\alpha=0$ denotes their prescription; a finite $R^2$ counterterm shifts the first coefficient, not the Euler term. Note also the vector-weight prescription ambiguity discussed in [Hawking–Hertog–Reall, around (2.9)](https://arxiv.org/abs/hep-th/0010232): replacing the vector coefficient $-18$ by $+12$ sends $(12,0,1)$ from $(-6,74)$ to $(24,74)$, requiring $\Delta\alpha=-n\ell_P^2/(12\pi)$ to reach the same ratio $37/3$. One scalar gives equal positive coefficients; no nonempty such list gives the mirror Euler sign. For $n$ copies of $(12,0,1)$ at ratio $37/3$ (with $\Delta\alpha=0$ in the $-18$ prescription), the linear interpolation gives $u_*=|\alpha|\sigma^2\simeq0.02083$ and $b_*\simeq0.2569$ (within the first A03 row $u_*\in[0.01813,0.02631]$), so the asymptotic Hubble scale $H_\infty^2\ell_P^2=60\pi u_*/n\simeq3.93/n$ (ranging from $3.4/n$ to $5.0/n$ across the row), while the central curvature scalar is much larger: **$R(0)\ell_P^2\simeq113.1/n$**. One copy is well above Planckian in these units; even for many copies $2\beta X\to2b_*>1/2$ asymptotically (and exceeds $1$ near the bounce). A trace match fixes neither a traceless state/radiation contribution nor a realization of $D$.

**Variation and truncation.** The $9/11$ test bounds amplitudes, not derivatives. To test small amplitude and slow variation jointly, define

$$
A=\sup\max\bigl(|\alpha R|,\,\max_i|\beta\lambda_i|\bigr),\qquad
D_j=|\alpha|^{j/2}\|\partial_t^j Y\|_\infty/\|Y\|_\infty\quad(j=1,2),
$$

with mixed Ricci eigenvalues $\lambda_i$ and proper normal distance in place of $t$ for the mirror. Exact rational Bernstein enclosures across all three A03 rows (and their mirrors) yield:

$$
0.0065\le\inf F<0.04,\qquad 1.06<\sup 2|\beta|X\le1.20,\qquad |\alpha R|\le0.77,
$$
$$
1.8<A\le2.1,\qquad D_1>0.24,\qquad D_2>0.15.
$$

Thus no A03 witness satisfies a half-unit coupling floor $F\ge1/2$, the $9/11$ amplitude bound, or a joint small-amplitude/slow-variation regime. Because $Y=\sigma^2\widehat Y(\sigma t)$, all these ratios depend only on $(u_*,b_*)$ and are independent of species multiplicity $n$ at fixed profile; large $n$ alone gives no parametric long-wave limit. Likewise, the flat $F=0$ example of §3 has $|\alpha R|=3$, $D_1=4/(3\sqrt3)$, $D_2=2$. Constant-curvature solutions have $D_j=0$ and arbitrarily small $A$ as $h\to0$, but give nonnegative (zero) total ANEC. No control of omitted higher-order terms, order reduction, stability or stress fluctuations is implied.

**Relation to prior work.**

- *Total affine ANEC and directional rigidity:* [Burwig–Easson, (2.6) and Theorem 1](https://arxiv.org/pdf/2605.18965v2) analyze the **total** affine integral, including endpoint terms; [Zhang–Zhou, §VI Theorem 1](https://arxiv.org/abs/2608.29556) prove one-complete-direction rigidity in Bianchi I under geometric null convergence along the complete direction **and** a transverse direction. Neither geometric premise is automatic from residual NEC; isotropy supplies the transverse condition only *after* Part I yields $Y\le0$.
- *Weighted splitting and direct flat $\beta=0$ rigidity:* For $\beta=0$ and $f>0$, the modified expansion $Z=\theta+\partial_\ell\log f$ ($\theta=2H/a$) appears in [Jacobson–Kang–Myers, (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020) for horizons. On smooth full flat $\mathbb R^3$ slices with $\beta=0$, **global** $f>0$ and $N\ge0$, and one two-sided complete null geodesic (which makes every null geodesic complete via the common affine primitive $d\ell=a\,dt$ and gives achronal straight null lines in the conformal slab), setting $\psi=-\log f$ gives $\mathrm{Ric}^5_\psi(l,l)=R_{ll}-\nabla^2 f(l,l)/f=D_{ll}/f\ge0$. Comparing with [Woolgar–Wylie, Theorem 1.6(i)](https://arxiv.org/pdf/1707.09058) at synthetic dimension $5>4$ requires care: although their Theorem 1.6(i) prints no extra weighted-completeness assumption for $N>n$, their §5 proof invokes weighted completeness ($\int f\,d\ell=\infty$ at both ends via (4.5), (4.7)), which does not follow from $f>0$ alone—and Part I's conditional hypothesis (3) does not supply global $f>0$ or $N\ge0$. In the flat $\beta=0$ case, however, a direct analytic proof avoids weighted completeness altogether: with $v_f=\partial_\ell\log f$, (1) gives $\partial_\ell Z=-N/(a^2f)-\theta^2/2-v_f^2\le-Z^2/3$; any nonzero $Z$ blows up in finite affine parameter along the sign-preserving end, contradicting two-sided completeness and forcing $Z=0$, hence $H\equiv0$. At $\beta\ne0$, the extra term $2\beta X R_{ll}/f$ is not sign-definite.
- *Closed conformal height, de Sitter uniqueness, and conformal rescaling:* [Leblond–Marolf–Myers, §5.2](https://arxiv.org/abs/hep-th/0202094) compare spherical conformal height against $\pi$; [Gao–Wald, Corollary 1](https://arxiv.org/abs/gr-qc/0007021) assume compact Cauchy surfaces, global hyperbolicity, null completeness, geometric convergence, and **null genericity** (which de Sitter fails); [Galloway–Solis, Theorem 1.2](https://arxiv.org/abs/gr-qc/0703131) obtain an **open subset** of de Sitter containing a Cauchy surface under globally hyperbolic asymptotically de Sitter vacuum positive-$\Lambda$ hypotheses (and restricted matter in Theorem 4.1); [Folkestad–Hernández-Cuenca, Theorem 1](https://arxiv.org/abs/2106.09037) force constant rescaling for bounded $C^2$ $\log(\cos\eta/v)$ on the full de Sitter strip under geometric null convergence. By contrast, Part I and A07d start from residual NEC rather than geometric null convergence.
- *Spatial warps, $f(R)$ gravity, scalaron sign, and semiclassical backreaction:* [Skenderis–Townsend](https://arxiv.org/abs/hep-th/0602260) relate cosmology to domain walls by flipping normal signature and potential signs; [Pujolàs](https://arxiv.org/abs/0809.0005) studies AdS-sliced walls with a conformal interval and boundary/state contributions; [Nakayama](https://arxiv.org/pdf/1211.4628) uses a spatial warp after removing the derivative anomaly. Retaining the $\alpha$-derivative sector in (4) and comparing to (6)—while keeping temporal FRW cosmologies distinct from spatial walls—is the point here. At $\beta=0$, the Jordan-frame Lagrangian $f(R)=R-\alpha R^2/6$ reproduces (1), with trace equation $\operatorname{tr}D=-R-\alpha\Box R=\alpha(\ddot R+3H\dot R-\alpha^{-1}R)$, giving scalaron mass-squared $M^2=-1/\alpha$. Consequently, Part I's $\alpha>0$ regime is the **tachyonic-scalaron sign** ($f''(R)<0$, $M^2<0$, matching one unshifted real conformal scalar in the $\Delta\alpha=0$ convention), where positive curvature excursions drive a finite-time runaway on $\mathbb R$; by contrast, A07d and A03 occupy the **non-tachyonic Starobinsky sign** $\alpha<0$ ($M^2>0$), studied in trace-anomaly cosmology and nonsingular bounces by [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757) (*Phys. Rev. D* 20, 1757, 1979), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) (*Phys. Lett. B* 91, 99, 1980), [Anderson](https://doi.org/10.1103/PhysRevD.28.271) (*Phys. Rev. D* 28, 271, 1983; 29, 615, 1984), and [Cesar e Silva–Shapiro](https://arxiv.org/abs/2402.18785) (*Phys. Rev. D* 110, 043540, 2024). On energy conditions in modified/extended gravity, [Santos et al.](https://arxiv.org/abs/0708.0411) impose separate matter and derivative inequalities in Jordan-frame $f(R)$ gravity (in opposite scalar-curvature convention), while [Capozziello–Lobo–Mimoso](https://arxiv.org/abs/1312.0784) ([2015](https://arxiv.org/abs/1407.7293)) emphasize the general distinction between matter/residual and effective geometric energy conditions; for a broader survey of classical and quantum energy conditions (including ANEC and QEIs), see [Kontou–Sanders](https://arxiv.org/abs/2003.01815). [Parker–Simon](https://arxiv.org/abs/gr-qc/9211002) and [Gao–Anderson–Link](https://arxiv.org/abs/2308.11040) study perturbative order reduction and state-dependent backreaction (simply deleting $\alpha$ on unchanged metrics is not order reduction); the fixed unreduced tensor law here does not settle [Graham–Olum's semiclassical conjecture](https://arxiv.org/abs/0705.3193).

## 6. Evidence and replay limits

**Local verification records and exported archive.** The [frozen statement below](#frozen-statement) is followed here in §2: definitions at lines 10–29, clause I at 39–47, clause II at 48–61, matching [`research/proofs/anec-frw-rigidity-kernels/Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean) byte-for-byte. The exported [`src/Main.lean`](../proofs/anec-frw-rigidity-kernels/src/Main.lean) has the same definitions and theorem type; `forward` starts at 73, `alpha_pos_kernel_aux` at 428, `flat_kernel` at 478 and the conjunction at 578. Submission **187** in [`anec-frw-rigidity-kernels`](../proofs/anec-frw-rigidity-kernels/) records `propext`, `Classical.choice` and `Quot.sound`. Both local comparator records **#150** (plain) and **#152** (paranoid) in [`receipts.json`](../proofs/anec-frw-rigidity-kernels/receipts.json) report `accepted`, exit **0**. SHA-256 of the frozen text and of the exported `src/Main.lean` match both records:

| A09b file | SHA-256 |
|---|---|
| [`Challenge.lean`](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c` |
| [`src/Main.lean`](../proofs/anec-frw-rigidity-kernels/src/Main.lean) | `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6` |

Earlier records below are for the linked drafts' own statements, not a certification of their synthesis. The links include their separate challenge and Main digests. Numbers are plain / paranoid, all recorded accepted, exit 0.

| Prior scope | Project | Receipts |
|---|---|---|
| [A08a, clauses 1–3](flat-frw-rigidity.md#6-formal-scope-and-provenance) | [`anec-small-curvature`](../proofs/anec-small-curvature/) | 79 / 91 |
| [A08a, clauses 2–4](flat-frw-rigidity.md#6-formal-scope-and-provenance) | [`anec-effective-coupling`](../proofs/anec-effective-coupling/) | 57 / 58, 60 |
| [A07d, scalar calibration](closed-frw-rigidity.md#formal-record) | [`anec-m2-gh-6`](../proofs/anec-m2-gh-6/) | 146 / 148 |
| [A03, chart negations with residual WEC or NEC](positive-coupling.md#7-scope-and-formal-certificates) | [`anec-effective-coupling-wide`](../proofs/anec-effective-coupling-wide/) | 120 / 121 |
| [A03, chart negations with residual NEC](positive-coupling.md#7-scope-and-formal-certificates) | [`anec-effective-coupling-static-wide`](../proofs/anec-effective-coupling-static-wide/) | 123 / 128 |

A03's roots negate universal chart implications; they do not state uniqueness, full-sphere conclusions, closed DEC, mirror SEC, or the mirror's WEC failure. The chart law uses a smooth Lorentzian metric on $\mathbb R^4$ with timelike coordinate-time gradient, one smooth positive conformal factor and a chart-wide pullback of Minkowski, conserved sources and componentwise Einstein equation. There is no formal tensor or geodesic premise in A09b.

The six exported project directories under [`research/proofs/`](../proofs/README.md) include `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `receipts.json`, and `SHA256SUMS` (see [replay instructions and provenance limits](../proofs.md)). All six specify [Lean 4.35.0](https://github.com/leanprover/lean4/releases/tag/v4.35.0), [Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679), and both implicit-variable options off. As documented in [`proofs.md`](../proofs.md), `lake-manifest.json` records `inputRev = "v4.35.0"` while `lakefile.toml` pins the full commit hash (matching the manifest's resolved `rev`), which caused the historical A09b comparator logs to emit a stale-manifest warning. A09b plain lists `nanoda` and `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche` and `con-ron`.

**Replay and review limits.** The exported files enable local inspection and replay following [`research/proofs.md`](../proofs.md) (verifying `SHA256SUMS`, restoring dependencies without updating the manifest, running `lake comparator` in plain and `--paranoid` modes, and checking declarations, axioms, and exit status). However, `SHA256SUMS` covers the exported inputs rather than historical build caches or raw logs, and **no independent external clean replay has been performed**. All analytical sections (§1, §3–§5, including the Bernstein enclosures and extension arguments) lie outside the Lean certificates. Human specialist review in quantum field theory on curved spacetime is required before submission.

## Frozen statement

<details>
<summary>A09b · exact Challenge.lean (UTF-8, LF, including the final newline)</summary>

The final proof hole belongs to the comparison target, not to the submitted proof.

```lean
import Mathlib

open Set

noncomputable section
namespace FRWRigid

/-- Effective coupling on FRW_k: `F = 1 - 2β X - 2α (Y + 2X)`, `X = H² + k/a²`,
`Y = Ḣ - k/a²` (`R = 6(Y + 2X)`, Schouten slice eigenvalue `X/2`). -/
def Feff (α β k : ℝ) (a H Y : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + k / a t ^ 2) - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2))

/-- `(ρ + p)` of the classical part on FRW_k:
`N = -2 Y F + 2α (Ÿ + 3 H Ẏ + 4 Y (Ḣ - H²))`, `Ḣ = Y + k/a²`. -/
def Ncl (α β k : ℝ) (a H Y Y1 Y2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * Y t * Feff α β k a H Y t
    + 2 * α * (Y2 t + 3 * H t * Y1 t + 4 * Y t * (Y t + k / a t ^ 2 - H t ^ 2))

/-- `(ρ + p)` of the classical part on flat FRW in terms of `H` and its derivatives. -/
def Nflat (α β : ℝ) (H H1 H2 H3 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * H1 t + 4 * β * H t ^ 2 * H1 t + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t)

/-- The monotone quantity `Ω` of flat FRW (`x = 1/a`). -/
def Om (α β : ℝ) (x H H1 H2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  (-2 * α * H2 t - 12 * α * H t * H1 t + 2 * H t - (4 * β / 3 + 12 * α) * H t ^ 3) * x t ^ 3

/-- The companion quantity `Q = x³ (1 + 3α (Ḣ + (9/2) H²))`. -/
def Qf (α : ℝ) (x H H1 : ℝ → ℝ) (t : ℝ) : ℝ :=
  x t ^ 3 * (1 + 3 * α * (H1 t + 9 / 2 * H t ^ 2))

/-- **β-independent rigidity kernels for the trace-anomaly law on FRW.**
(1) FRW_k, any real `k`, `α > 0`, any `β`: scale factor `a > 0` on all of `ℝ`, `H = ȧ/a`,
`Y = Ḣ - k/a²` (on a null vector `R_kk = -2 Y (k^t)²`). If at every time with `Y > 0` the
effective coupling `F` is positive and `N = (ρ + p)_cl ≥ 0`, then `Y ≤ 0` at all times.
(2) Flat FRW, `x = 1/a`: `Ω' = -N x³ - 6 H² x³ + 4(β + 9α) H⁴ x³`,
`Q' = -(3/2) Ω + (117α/2 + 2β) ẋ³`; if `β + 9α ≤ 0` and `N ≥ 0` then `Ω` is nonincreasing, and
`Ω` constant forces `H ≡ 0`. -/
theorem frw_rigidity_kernels :
    (∀ (α β k : ℝ), 0 < α → ∀ (a H Y Y1 Y2 : ℝ → ℝ),
      (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) →
      (∀ t, HasDerivAt H (Y t + k / a t ^ 2) t) →
      (∀ t, HasDerivAt Y (Y1 t) t) →
      (∀ t, HasDerivAt Y1 (Y2 t) t) →
      (∀ t, 0 < Y t → 0 < Feff α β k a H Y t) →
      (∀ t, 0 < Y t → 0 ≤ Ncl α β k a H Y Y1 Y2 t) →
      ∀ t, Y t ≤ 0) ∧
    (∀ (α β : ℝ) (x H H1 H2 H3 : ℝ → ℝ),
      (∀ t, 0 < x t) →
      (∀ t, HasDerivAt x (-(H t * x t)) t) →
      (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) →
      (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt (Om α β x H H1 H2)
        (-(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3) t) ∧
      (∀ t, HasDerivAt (Qf α x H H1)
        (-(3 / 2) * Om α β x H H1 H2 t + (117 * α / 2 + 2 * β) * (-(H t * x t)) ^ 3) t) ∧
      (β + 9 * α ≤ 0 → (∀ t, 0 ≤ Nflat α β H H1 H2 H3 t) →
        Antitone (Om α β x H H1 H2) ∧
        ((∀ t, Om α β x H H1 H2 t = Om α β x H H1 H2 0) → ∀ t, H t = 0))) := by
  sorry

end FRWRigid
```

</details>
