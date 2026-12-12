# Rigidity of null-complete flat Friedmann cosmologies with a local anomaly stress

**Abstract.** Consider the four-dimensional Einstein equation with a prescribed local curvature stress and a conserved classical remainder satisfying the null energy condition. In a spatially flat Friedmann–Robertson–Walker chart, one two-sided complete null geodesic forces the scale factor to be constant under either of two tests. The first bounds the scalar curvature and the real Ricci eigenvalues in their respective anomaly units by $9/11$, for either sign of each coefficient. The second requires a positive effective null Ricci coefficient and a nonnegative coefficient $\beta$ in the convention $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$. A cubic correction to the expansion gives an affine Riccati inequality in both cases. No sign or integrability of the total null energy is assumed. Its average vanishes because only Minkowski space remains.

## 1. The model and the two tests

For a complete flat Friedmann cosmology, a nonnegative average of the **total** null energy is already a strong restriction. The question here is whether one can force staticity by imposing positivity only on what remains **after subtracting** a curvature stress. In particular, the subtraction contains a second derivative of scalar curvature whose sign is not controlled by either test below.

Use $8\pi G_{\rm N}=1$, signature $(-+++)$ and

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd},\qquad \Box=\nabla^a\nabla_a.
$$

Write $R=g^{ab}R_{ab}$ and $G_{ab}=R_{ab}-Rg_{ab}/2$. For constants $\alpha,\beta\in\mathbb R$, set

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_b R-2g_{ab}\Box R+\tfrac12 g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23 RR_{ab}
              -\tfrac12 g_{ab}R_{cd}R^{cd}+\tfrac14 g_{ab}R^2,\\
T^Q&=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)},\qquad
G=S=S_{\rm cl}+T^Q .
\end{aligned}
\tag{1}
$$

The last equality holds in every component. Both sources $S$ and $S_{\rm cl}$ are smooth, symmetric and covariantly conserved. The classical null energy condition (NEC) is $S_{\rm cl}(v,v)\ge0$ at every point for every null $v$. No equation of state is prescribed. Equation (1) defines the full local stress used here, not just its trace. It is not order reduced, and no realization by a quantum state is assumed.

Work on $\mathbb R\times\mathbb R^3$ with

$$
g=-dt^2+a(t)^2d\mathbf x^2,\qquad a\in C^\infty(\mathbb R),\quad a>0,
\qquad H=\dot a/a .
\tag{2}
$$

Dots denote cosmic-time derivatives. This is a smooth Lorentzian chart with $g^{tt}=-1$. The map $(t,\mathbf x)\mapsto(\int_0^t a(s)^{-1}ds,\mathbf x)$ realizes $g$ as $a^2$ times a pullback of the Minkowski metric; the conformal time need not range over $\mathbb R$.

The following tests depend only on the metric. Put $f=1-\alpha R/3$.

* **Scalar and spectral bound $\mathcal A_{\rm small}(c)$.** At every point, $|\alpha|\,|R|\le c$ and $|\beta|\,|\lambda|\le c$ for each **real** $\lambda$ such that $R_{ab}v^b=\lambda g_{ab}v^b$ for some nonzero real $v$.
* **Positive effective coupling $\mathcal A_F$.** At each point there exist real $\mu,d$ and a covector $w$ such that the Schouten tensor satisfies

$$
P_{ab}:=\tfrac12(R_{ab}-Rg_{ab}/6)=\mu g_{ab}+d w_a w_b,
\qquad f-4\beta\mu>0.
\tag{3}
$$

There is no restriction on the causal type of $w$. The spectral bound is not a bound on curvature derivatives or on components in arbitrary frames. In a general Lorentzian metric it would not even detect the size of a nilpotent Ricci operator. In (2) the operator is diagonal.

**Theorem (flat FRW rigidity).** Suppose (1)–(2) and the classical NEC hold and there is a null geodesic with nowhere zero tangent, affinely parametrized on all of $\mathbb R$. Each of the following hypotheses suffices for $\dot a\equiv0$:

1. $\mathcal A_{\rm small}(c)$ for $c\le9/11$, with arbitrary $\alpha,\beta$;
2. $\mathcal A_F$ with $\beta\ge0$, with arbitrary $\alpha$.

In the first case the test is exactly the three inequalities

$$
 |\alpha|\,|6(\dot H+2H^2)|\le c,\qquad
 |\beta|\,|3(\dot H+H^2)|\le c,\qquad
 |\beta|\,|\dot H+3H^2|\le c
\tag{4}
$$

at all times. In the second it is exactly

$$
 F:=f-2\beta H^2=1-2\alpha(\dot H+2H^2)-2\beta H^2>0
\tag{5}
$$

at all times, with no uniform positive lower bound required. These equivalences hold independently of the field equation.

In either case $S=0$. In particular on every complete achronal null geodesic with affine tangent $k$, the averaged null energy condition (ANEC) holds with equality:

$$
 \int_{\mathbb R} S(k,k)\,d\ell=0 .
$$

Here achronal means that no two points of the image can be joined by an absolutely continuous curve that is future directed and timelike almost everywhere. Neither achronality nor $S(k,k)\in L^1(d\ell)$ is a premise of the rigidity assertion.

## 2. Tensor reduction

The only nonzero Christoffel symbols up to symmetry are $\Gamma^t_{ij}=Hg_{ij}$ and $\Gamma^i_{tj}=H\delta^i_j$, with spatial indices $i,j$. Substitution gives $R_{tt}=-3\dot H-3H^2$, $R_{ti}=0$ and $R_{ij}=\partial_t(Hg_{ij})+H^2g_{ij}=(\dot H+3H^2)g_{ij}$. Thus, writing

$$
 A=3(\dot H+H^2),\qquad B=\dot H+3H^2,\qquad U=\dot H+2H^2,
$$

we have $R^a{}_b=\operatorname{diag}(A,B,B,B)$, $R=A+3B=6U$, $G_{tt}=3H^2$ and $G_{ij}=-(2\dot H+3H^2)g_{ij}$. This proves (4), including when $A=B$. Moreover

$$
 P=\tfrac12 H^2g-\dot H\,dt\otimes dt .
$$

Any two representations in (3) must have the same $\mu$: otherwise their difference expresses a rank-four tensor as a difference of two tensors of rank at most one. Thus $\mu=H^2/2$, proving (5) even when $\dot H=0$.

For null $v$, $g_{ij}v^iv^j=(v^t)^2$. Hence $R_{vv}=(B-A)(v^t)^2=-2\dot H(v^t)^2$ and

$$
 H^{(3)}_{vv}=\big[B^2-A^2-\tfrac23 R(B-A)\big](v^t)^2
             =-2H^2 R_{vv} .
$$

The spatial Hessian of $R$ is $-H\dot Rg_{ij}$, so $H^{(1)}_{vv}=2(\ddot R-H\dot R)(v^t)^2-2R R_{vv}$. In particular the classical null projection is $F R_{vv}-\nabla^2 f(v,v)$: the coefficient multiplying Ricci is **not** the scalar being differentiated when $\beta H^2\ne0$.

For completeness, $\Box R=-\ddot R-3H\dot R$ and $R_{cd}R^{cd}=A^2+3B^2$ give

$$
\begin{aligned}
H^{(1)}_{tt}&=-6H\dot R-R^2/2+2RA=-6H\dot R+18U\dot H,\\
H^{(3)}_{tt}&=-A^2+\tfrac23 RA+\tfrac12(A^2+3B^2)-R^2/4=-3H^4.
\end{aligned}
$$

All mixed time-space components vanish and the spatial parts are isotropic. Consequently $S_{\rm cl}=G-T^Q=\rho\,dt^2+p\,a^2 d\mathbf x^2$, where

$$
\begin{aligned}
 \rho&=3H^2-3\beta H^4+\alpha(3U\dot H-6H\dot U),\\
 N:=\rho+p&=-2\dot H F-\ddot f+H\dot f\\
 &=-2\dot H+4\beta H^2\dot H
   +\alpha(12\dot H^2+6H\ddot H+2\dddot H).
\end{aligned}
\tag{6}
$$

The conservation equation $\dot\rho+3HN=0$ follows by substitution: the terms independent of $\alpha$ cancel, and its coefficient is $3U(\ddot H+4H\dot H-\dot U)=0$. The spatial divergence equations hold by homogeneity, and $S=G$ is conserved by the Bianchi identity. No division by $H$ is needed. The imposed sign is exactly $N\ge0$, since $S_{\rm cl}(v,v)=N(v^t)^2$. In contrast $S(v,v)=-2\dot H(v^t)^2$.

## 3. One corrected expansion, two estimates

Let $s$ be the given affine parameter. The time geodesic equation and nullity give

$$
 \frac{d^2t}{ds^2}=-H a^2\left|\frac{d\mathbf x}{ds}\right|^2
 =-H\left(\frac{dt}{ds}\right)^2,
 \qquad a(t)\frac{dt}{ds}=q
$$

for a constant $q\ne0$; otherwise the tangent vanishes. Thus $\ell(t)=\int_0^t a(u)\,du$ equals $qs+\text{constant}$ along the geodesic. Completeness makes $\ell:\mathbb R\to\mathbb R$ onto, and $a>0$ makes it strictly increasing with smooth inverse. We may therefore use $\ell$ as affine parameter on the whole line and write $' = a^{-1}d/dt$. With $k=d\Gamma/d\ell$ and $\theta=H/a=(\log a)'$,

$$
 R_{kk}=-2(\theta'+\theta^2)=-2\dot H/a^2,
 \qquad N/a^2=F R_{kk}-f''.
\tag{7}
$$

For $\beta=0$ and $f>0$, the derivative of $2\theta+f'/f$ cancels the Ricci term in (7). For general $\beta$, the extra term in (6) is $4\beta H^2\dot H$, a cosmic-time derivative. This determines the cubic subtraction in

$$
 W=\dot f+2H f-\tfrac{4\beta}{3}H^3,
 \qquad \dot W=\ddot f+2F\dot H+2H\dot f=-N+3H\dot f .
\tag{8}
$$

Where $f>0$ put

$$
 \sigma=\frac{f'}{f},\qquad m=\frac{4\beta H^2}{3f},\qquad
 Z=\frac{W}{af}=\sigma+(2-m)\theta .
$$

Differentiating the quotient using (8) gives the exact affine identity

$$
\begin{aligned}
 Z'&=-\frac{N}{a^2 f}+3\theta\sigma-(\theta+\sigma)Z
     =-\frac{N}{a^2 f}-Q,\\
 Q&=\sigma^2-m\sigma\theta+(2-m)\theta^2 .
\end{aligned}
\tag{9}
$$

**Scalar and spectral bound.** The hypotheses imply $c\ge0$. Since $B-A/3=2H^2$, (4) gives $2|\beta|H^2\le c+c/3$. Thus

$$
 f\ge1-c/3\ge8/11,\qquad
 |m|\le\frac{8c}{9-3c}\le1 .
$$

Neither $F>0$ nor a sign choice for $\beta$ was used. The mixed term obeys $|m\sigma\theta|\le(\sigma^2+\theta^2)/2$, while $1\le2-m\le3$. Consequently

$$
 Q\ge\tfrac12(\sigma^2+\theta^2),\qquad
 Z^2\le[1+(2-m)^2](\sigma^2+\theta^2)\le10(\sigma^2+\theta^2).
$$

Equation (9) yields $Z'\le-Z^2/20$, including at $c=9/11$.

**Positive effective coupling.** Now $f=F+2\beta H^2>0$ and $0\le m<2/3$ since $2-3m=2F/f$. Completing the square in (9) gives

$$
 Q-\frac{11}{36}Z^2
 =\frac{25}{36}\left(\sigma-\frac{22+7m}{25}\theta\right)^2
  +\frac{3}{25}(1+m)(2-3m)\theta^2 .
\tag{10}
$$

Thus $Z'\le-(11/36)Z^2$. The last coefficient in (10) is strictly positive at each finite time; no control of its limit is needed.

**Conclusion.** In both cases $Z$ is differentiable on $\mathbb R$ and $Z'\le-\delta Z^2$ for a constant $\delta>0$. Hence $Z$ is nonincreasing. If $Z(\ell_0)<0$, then it stays negative to the right, where $(1/Z)'\ge\delta$ forces $1/Z$ to become positive in finite affine time. If $Z(\ell_0)>0$, the same inequality integrated to the left forces $1/Z$ to become negative while $Z$ remains positive. Both are impossible. Thus $Z\equiv0$, and (9) forces $Q=0$ since both terms on its right are nonpositive. The first estimate or (10) now implies $\theta=0$ everywhere. Surjectivity and invertibility of the affine change of variable give $H\equiv0$ on the entire cosmic-time axis. A constant spatial rescaling identifies (2) with Minkowski space, so (1) gives $S=T^Q=S_{\rm cl}=0$. This proves the theorem.

## 4. Scope and nonvacuity

For any constant $a_0>0$, (2) with both sources zero has $f=F=1$ and satisfies the spectral test for all $c\ge0$. The straight line $(s,s/a_0,0,0)$ is a complete affine null geodesic. It is achronal: along any future timelike competitor $dt/ds>a_0|d\mathbf x/ds|$ almost everywhere, which after integration excludes its endpoints. Thus the ANEC implication has actual instances, but **no dynamical ones with a complete ray**. For $c<0$ the scalar bound alone is impossible.

The whole cosmic-time axis does not substitute for completeness. In units with $a=e^t$, take $\alpha=\beta=1/20$. Then $R=12$, $A=B=3$, $f=4/5$ and $F=7/10$. Both tests hold with $c=3/5$; (6) gives $N=0$ and $S_{\rm cl}=-(57/20)g$. Yet $\ell=e^t-1$ is bounded below. Completeness here always refers to the specified chart, not to a possible extension.

The result is specific to the spatially flat ansatz (2). It gives sufficient criteria, not optimal thresholds. In particular the positivity criterion is stated only for $\beta\ge0$. No stability conclusion, long-wavelength approximation or assertion about general semiclassical matter follows.

## 5. Relation to prior work

**Geometric focusing.** [Burwig and Easson](https://arxiv.org/pdf/2510.13971) and their [affine treatment, Eqs. (2.1)–(2.6) and Theorem 1](https://arxiv.org/pdf/2605.18965v2) give the flat/open FRW obstruction to completeness with total ANEC. In the flat case their optical variable is $H/a$; they also control a lower limit when the independent-endpoint integral fails to exist. [Zhang and Zhou, §§III–IV and VI, Theorem 1](https://arxiv.org/pdf/2608.29556v4) treat Bianchi I and prove staticity from one complete ray with null convergence along it and in a transverse direction at each time. In (2) these curvature signs reduce to $\dot H\le0$. The present argument assumes neither that inequality nor a nonnegative total average. It obtains rigidity directly from $N\ge0$ with (4) or (5). In the special case $\alpha=0$, $F>0$, (6) already gives null convergence, so ordinary focusing suffices there.

**Modified expansion.** For $\beta=0$, $Z=2\theta+(\log f)'$ is the generalized expansion of [Jacobson, Kang and Myers, §5, Eqs. (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020), specialized to transverse area proportional to $a^2$ and curvature polynomial $R-\alpha R^2/6$. Their application is horizon entropy. [Nakayama, Eqs. (2), (7), (11)–(18)](https://arxiv.org/pdf/1211.4628) already uses the NEC of non-anomalous matter to control an anomaly-corrected monotone quantity for a spatial warp coordinate with flat Lorentzian slices, removing the $\Box R$ anomaly by a counterterm. Here the $H^{(1)}$ contribution is retained. The issue when both terms are present is that $f''$ and $F R_{kk}$ involve different coefficients. The correction $-m\theta$ in (9) handles their difference without an endpoint condition on $f'$.

**Anomaly cosmology.** Flat homogeneous backreaction with classical radiation was studied by [Fischetti, Hartle and Hu (1979)](https://doi.org/10.1103/PhysRevD.20.1757) and [Anderson (1983)](https://doi.org/10.1103/PhysRevD.28.271); Anderson selects solutions approaching general relativity at late times. [Starobinsky (1980)](https://doi.org/10.1016/0370-2693(80)90670-X) describes nonsingular isotropic solutions with an initial de Sitter regime. These historical comparisons are based on the abstracts. More specifically, [Starobinsky (1981), Eq. (7) and p. 441](http://jetpletters.ru/ps/1520/article_23236.pdf) already singles out the coefficient of the second time derivative of a tensor perturbation. Denoting his constant scale by $H_*$, it is $1-R_*/(3M^2)+(R_*-2R_*{}^0{}_0)/(3H_*^2)$. With the opposite metric signature, $R_*=-R$ and $R_*{}^0{}_0=-A$; since $R-2A=6H^2$, this is (5) for $\alpha=-M^{-2}$, $\beta=H_*^{-2}$. The use here is a background null-projection inequality, not a perturbation analysis. See also [Cesar e Silva and Shapiro, Eqs. (9)–(20)](https://arxiv.org/pdf/2012.10554) on anomaly-driven bounces and the finite $R^2$ ambiguity. The classical source in (1) is not restricted to radiation, and we prescribe no asymptotic phase. The comparison concerns the two sufficient conditions and their common affine proof, not priority for the coefficient, the expansion method or the geometric ANEC obstruction.

The distinction between total and partial stress is central to [Graham and Olum, Condition 1](https://arxiv.org/pdf/0705.3193). The vanishing average here is a consequence of the specified tensor law and rigidity, not a proof of their quantum conjecture.

## 6. Formal scope and provenance

**A08a, cross-listed under A09.** The two alternatives are one rigidity result. The following local Lean comparator receipts concern the full roots; only the indicated conjuncts are used here. The frozen files are `Challenge.lean`, the submitted sources `src/Main.lean`. Digests are SHA-256.

* `anec-small-curvature` — `MasterConjecture.small_curvature_rung`, clauses **1–3** (lines 291–305): spectral equivalence, rigidity and the ANEC implication. Plain **#79**, paranoid **#91**.
  * Frozen: `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab`
  * Submitted: `f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec`
* `anec-effective-coupling` — `MasterConjecture.effective_coupling_rung`, clauses **2–4** (lines 277–285): effective-coupling equivalence, the ANEC implication and rigidity. Plain **#57**, paranoid **#58** and **#60**.
  * Frozen: `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590`
  * Submitted: `c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc`

All five receipts record `accepted`, exit code `0`, with intact challenge hashes. Both root axiom lists are `propext`, `Classical.choice`, `Quot.sound`. The formal ANEC implications include achronality and integrability; the separate staticity clauses do not. The submissions use the cosmic-time form $\dot Z\le-\delta a Z^2$ of the bounds derived from (9). These are records of existing checks, not a new replay or a public source archive. The proof above is independent of access to the records.
