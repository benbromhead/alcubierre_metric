# Rigidity of null-complete flat Friedmann cosmologies with a local anomaly stress

**Abstract.** Consider the four-dimensional Einstein equation with a prescribed local curvature stress $T^Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ and a conserved residual stress tensor $S_{\rm cl}=G-T^Q$ satisfying the null energy condition. On a complete spatially flat Friedmann–Robertson–Walker chart over the whole cosmic-time axis, one two-sided complete affine null geodesic within the chart forces the scale factor to be constant under either of two tests. The first bounds the scalar curvature and the real Ricci eigenvalues in their respective anomaly units by $9/11$, for either sign of each coefficient. The second requires a positive effective null Ricci coefficient $F=1-\alpha R/3-2\beta H^2>0$ and $\beta\ge0$ (for arbitrary $\alpha$). On the full cosmic axis, the first test implies $F\ge2/11>0$, so the second test subsumes the first whenever $\beta\ge0$. The expanding flat de Sitter patch is excluded by past affine incompleteness in the flat chart rather than by curvature. A cubic correction to the expansion gives an affine Riccati inequality in both cases. No sign or integrability of the total null energy, and no realization by a quantum state or matter system, is assumed; the total average vanishes because only Minkowski space remains.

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

The last equality holds in every component. Both tensors $S$ and $S_{\rm cl}=G-T^Q$ are smooth, symmetric and covariantly conserved. Here $S_{\rm cl}$ is the **residual stress tensor** (named `Scl` in the formalization); no physical matter realization or equation of state is prescribed. The residual null energy condition (NEC) is $S_{\rm cl}(v,v)\ge0$ at every point for every null $v$. Equation (1) defines the full local stress used here, not just its trace. It is not order reduced, and no realization by a quantum state is assumed.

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

**Theorem (flat FRW rigidity).** Suppose (1)–(2) and the residual NEC hold and there is a two-sided complete affine null geodesic in the chart (defined on all of $\mathbb R$ with nowhere zero tangent). Each of the following hypotheses suffices for $\dot a\equiv0$:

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

The spatial Hessian of $R$ is $-H\dot Rg_{ij}$, so $H^{(1)}_{vv}=2(\ddot R-H\dot R)(v^t)^2-2R R_{vv}$. In particular the residual null projection is $F R_{vv}-\nabla^2 f(v,v)$: the coefficient multiplying Ricci is **not** the scalar being differentiated when $\beta H^2\ne0$.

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

**Overlap and analytical refinements (outside the Lean certificates).** Only the cutoff $c\le9/11$ in test 1 and the positive-coupling criterion in test 2 are certified by the formal receipts in §6. Analytically, the two tests overlap strongly on the full cosmic-time axis. For $\beta\ne0$, put $b^2=c/(3|\beta|)$. The spatial Ricci bound $|\beta(\dot H+3H^2)|\le c$ in (4) implies $\dot H\le3(b^2-H^2)$ everywhere on $\mathbb R$. If $H(t_0)<-b$, then $y=-H$ obeys $\dot y\ge3(y^2-b^2)$ and blows up in finite forward cosmic time since $\int_{y_0}^\infty dy/[3(y^2-b^2)]<\infty$ (including $b=0$); if $H(t_0)>b$, time reversal gives finite past blowup. Thus $3|\beta|H^2\le c$ globally (trivial also for $\beta=0$), which uses the entire cosmic-time axis rather than null completeness. Consequently,

$$
 F=1-\frac{\alpha R}{3}-2\beta H^2\ge1-\frac{c}{3}-\frac{2c}{3}=1-c .
$$

At $c\le9/11$ this gives $F\ge2/11>0$, so for $\beta\ge0$ test 2 strictly subsumes test 1 on the whole cosmic axis. The same bound gives $|m|\le4c/(9-3c)$ for $0\le c<3$, extending the proof of (9) by hand to $c\le9/7$ (where $|m|\le1$). Further analytical refinements recorded in the claim register (`A08a.2–A08a.5`: differentiating $W_r/(af^s)$ with partial cubic subtraction and ratio-coupled eigenvalue bounds for $\alpha,\beta>0$, together with a translated-average monotonicity argument for $\alpha\le0$) extend sufficiency to $c\le144/73$ for all coefficient signs, while showing that this constant-parameter pointwise quadratic method cannot survive at $c=189/95$. Combined with the $c_*=8/3$ family example in §4, the sharp global amplitude threshold over all nonstatic complete flat solutions remains open in $[144/73,8/3]$ analytically (and strictly above the certified $9/11$).

## 4. Scope, counterexamples and comparison with companion results

For any constant $a_0>0$, (2) with both sources zero has $f=F=1$ and satisfies the spectral test for all $c\ge0$. The straight line $(s,s/a_0,0,0)$ is a two-sided complete affine null geodesic. It is achronal: along any future timelike competitor $dt/ds>a_0|d\mathbf x/ds|$ almost everywhere, which after integration excludes its endpoints. Thus the ANEC implication has actual instances, but **no dynamical ones with a two-sided complete null geodesic**. For $c<0$ the scalar bound alone is impossible.

The whole cosmic-time axis does not substitute for two-sided completeness in the flat chart. In units with $a=e^t$, take $\alpha=\beta=1/20$. Then $R=12$, $A=B=3$, $f=4/5$ and $F=7/10$. Both tests hold with $c=3/5$; (6) gives $N=0$ and $S_{\rm cl}=-(57/20)g$. Yet $\ell=e^t-1\in(-1,\infty)$ is bounded below: null geodesics in this chart are future-complete half-rays only. Geometrically this chart embeds as the $U>0$ half-space of the geodesically complete closed de Sitter hyperboloid ($a_{\rm closed}=\cosh t$ on $S^3$), which preserves the constant-curvature tensors and both invariant tests but is **not** a global flat chart (2). Completeness here always refers to the specified chart, not to a possible extension.

**Strictness and upper barriers (analytical).** Write $c_*=\sup_t\max(|\alpha R|,|\beta A|,|\beta B|)$. The following complete ($a\ge1$, hence $\ell(\mathbb R)=\mathbb R$) nonstatic flat examples satisfy (1)–(2) and $N\ge0$ with finite negative total ANEC, showing the necessity of strict positivity and bounding any possible relaxation of $c$:

* *Weakening $F>0$ to $F\ge0$ fails:* $a=\sqrt{\cosh t}$, $\alpha=1$, $\beta=0$ gives $H=\tfrac12\tanh t$, $R=3$, $f=F=0$, $N=0$, $S_{\rm cl}=-\tfrac34 g$, and $c_*=3$.
* *Upper barrier on the amplitude threshold:* $a=\cosh^{2/3}t$, $\alpha=1/2$, $\beta=9/8$ gives $N=0$, $S_{\rm cl}=-\tfrac23 g$, $F=(3-11\tanh^2 t)/9$ (infimum $-8/9$), and $c_*=8/3$, which is minimal within the power-cosh family $a=\cosh^p(ht)$.
* *Radiation residual:* $a=\cosh t$, $\alpha=1/2$, $\beta=1$ gives $\rho=\tfrac32\operatorname{sech}^4 t$, $p=\rho/3$, $N=2\operatorname{sech}^4 t$, $f=-\tanh^2 t$, $F=-3\tanh^2 t$, $c_*=6$, and total ANEC $-\pi$. Dropping the residual NEC allows the same geometry at $\alpha=\beta=0$ with $S_{\rm cl}=G$, $c_*=0$, $F=1$.

Global energy conditions across these examples (in order **NEC / WEC / DEC / SEC**, with Y = holds everywhere, N = fails somewhere):

| Profile and $(\alpha,\beta)$ | $c_*$; $\inf F$ | Total $G$ | Residual $S_{\rm cl}$ | Local term $T^Q$ |
| --- | --- | --- | --- | --- |
| Constant $a_0>0$, any $(\alpha,\beta)$ | $0$; $1$ | Y/Y/Y/Y | Y/Y/Y/Y | Y/Y/Y/Y |
| $a=e^t$, $(1/20,1/20)$ (incomplete past) | $3/5$; $7/10$ | Y/Y/Y/N | Y/Y/Y/N | Y/Y/Y/N |
| $a=\sqrt{\cosh t}$, $(1,0)$ | $3$; $0$ | N/N/N/N | Y/Y/Y/N | N/N/N/N |
| $a=\cosh^{2/3}t$, $(1/2,9/8)$ | $8/3$; $-8/9$ | N/N/N/N | Y/Y/Y/N | N/N/N/N |
| $a=\cosh t$, $(1/2,1)$ | $6$; $-3$ | N/N/N/N | Y/Y/Y/Y | N/N/N/N |

**Physical scales (trace matching only).** In units $\hbar=c_{\rm light}=1$ with $\ell_P^2=G_{\rm N}$ and $8\pi G_{\rm N}$ absorbed into the stress, $\alpha$ and $\beta$ have dimensions of length squared. On conformally flat metrics $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$ with Euler density $E_4=2R^2/3-2R_{ab}R^{ab}$. Matching only the trace to free conformal matter—$n_s$ real scalars, $n_M$ Majorana fermions and $n_v$ vectors—gives $(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M+\chi n_v,\,n_s+\tfrac{11}{2}n_M+62n_v)+(\Delta\alpha,0)$, where $\chi=-18$ in the point-splitting/zeta convention of [Grisa and Pujolàs, Eqs. (3.2)–(3.9)](https://arxiv.org/pdf/0712.2786) and $\chi=+12$ in the dimensional prescription of [Hawking, Hertog and Reall, Eqs. (2.3)–(2.11)](https://arxiv.org/pdf/hep-th/0010232), and $\Delta\alpha$ is the finite $R^2$-counterterm shift. Any nonempty free conformal spectrum has $\beta>0$; negative $\beta$ is a mathematical branch outside that spectrum. Trace matching fixes neither the traceless state/radiation contribution nor a Hadamard state, and a single scalar allows $|R|\ell_P^2$ up to $360\pi\cdot(9/11)$ under test 1, so small curvature in anomaly units is not automatically sub-Planckian at small multiplicity.

**Relation to companion FRW and small-curvature results.** The theorem is specific to the spatially flat ansatz (2) with a two-sided complete null geodesic in the chart.

* *Negative-$\beta$ coupling and closed slices:* In the all-curvature synthesis [frw-classification.md](frw-classification.md) (A09b I), $\alpha>0$ with $F>0$ and $N\ge0$ (assumed only where $\dot H-k/a^2>0$) implies $\dot H-k/a^2\le0$ for all real $k,\beta$; on flat slices with a two-sided complete null geodesic this forces $\dot a\equiv0$ for either sign of $\beta$. For $\alpha=0$, $N=-2F\dot H$ gives $\dot H\le0$ directly. By contrast, for $\alpha<0,\beta<0$, unrestricted positive-$F$ rigidity does not follow from A09b II (which requires global $N\ge0$ and $\beta+9\alpha\le0$ for monotonicity, plus constancy for its equality clause) nor from clause 8 of `anec-effective-coupling` (which assumes $f>0$ and opposite asymptotic signs of $\dot a$). On closed slices, [closed-frw-rigidity.md](closed-frw-rigidity.md) (A07d) uses a closed conformal strip with $\alpha\le0$, residual NEC, vanishing endpoint limits of a calibration function and $(2\beta+4\alpha)\Xi<3$, yielding cosine profiles (not necessarily static); no general closed-slice amplitude threshold follows from A08a.
* *Dropped hypotheses in counterexamples:* [small-curvature.md](small-curvature.md) (A02) achieves arbitrarily small spectral amplitude at $\alpha<0$, $\beta>3|\alpha|/4$ by dropping FRW homogeneity and global chart completeness (using a transverse profile on an extendible cut domain whose normalized transverse second derivative tends to $1$, not a slow-variation limit). [positive-coupling.md](positive-coupling.md) (A03) achieves negative ANEC with residual WEC and $f>F\ge1/500$ at $\alpha<0$, $10\le\beta/|\alpha|\le28$ by dropping spatial flatness ($k=+1$ closed bounces, which cross A07d's calibration bound).

No stability conclusion, long-wavelength approximation or assertion about general semiclassical matter follows.

## 5. Relation to prior work

**Geometric focusing and weakened energy conditions.** [Galloway (2000)](https://arxiv.org/abs/math/9909158) (*Ann. Henri Poincaré* 1, 543–567) established the Lorentzian null splitting theorem for null geodesically complete spacetimes obeying the null convergence condition. Extensions of focusing and singularity theorems to averaged or quantum-energy-inequality lower bounds on the *total* null Ricci contraction are developed in [Fewster and Galloway (2011)](https://arxiv.org/abs/1012.6038), [Fewster and Kontou (2020)](https://arxiv.org/abs/1907.13604), and reviewed in [Kontou and Sanders (2020)](https://arxiv.org/abs/2003.01815). In cosmology specifically, [Burwig and Easson](https://arxiv.org/pdf/2510.13971) and their [affine treatment, Eqs. (2.1)–(2.6) and Theorem 1](https://arxiv.org/pdf/2605.18965v2) give the flat/open FRW obstruction to completeness with total ANEC. In the flat case their optical variable is $H/a$; they also control a lower limit when the independent-endpoint integral fails to exist. [Zhang and Zhou, §§III–IV and VI, Theorem 1](https://arxiv.org/pdf/2608.29556v4) treat Bianchi I and prove staticity from one two-sided complete null geodesic with null convergence along it and in a transverse direction at each time. In (2) these curvature signs reduce to $\dot H\le0$. The present argument assumes neither that inequality nor any averaged or QEI-type lower bound on the total Ricci contraction; it obtains rigidity directly from $N\ge0$ on the residual $G-T^Q$ with (4) or (5). In the special case $\alpha=0$, $F>0$, (6) already gives null convergence, so ordinary focusing suffices there.

**Modified expansion and Bakry–Émery weighted splitting.** For $\beta=0$, $Z=2\theta+(\log f)'$ is the generalized expansion of [Jacobson, Kang and Myers, §5, Eqs. (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020), specialized to transverse area proportional to $a^2$ and curvature polynomial $R-\alpha R^2/6$; their application is horizon entropy. In Lorentzian geometry with a scalar weight (such as Jordan-frame scalar-tensor or $f(R)$ gravity), Bakry–Émery singularity and splitting theorems were developed by [Case (2010)](https://arxiv.org/abs/0712.1321), [Galloway and Woolgar (2014)](https://arxiv.org/abs/1312.3410), and [Woolgar and Wylie (2018), Eq. (1.1), Def. 1.3 and Theorem 1.6(i)](https://arxiv.org/pdf/1707.09058). In the $\beta=0$, $f>0$ case, setting $\psi=-\log f$ in dimension $n=4$ with synthetic dimension $5$ gives the Bakry–Émery null Ricci contraction $\mathrm{Ric}^5_\psi(k,k)=R_{kk}-f''/f=N/(a^2 f)\ge0$. On full flat slices with one two-sided complete null geodesic, all null geodesics are complete and straight conformal null lines are achronal, so constancy of $\psi$ reduces rigidity to ordinary focusing. However, while the statement of Theorem 1.6(i) appears to waive $\psi$-weighted completeness for finite synthetic dimension $>n$, its subsequent remark and §5 conformal-rescaling proof (via Def. 1.3 and Eq. (4.7)) invoke divergence of the weighted affine element $f\,d\ell$ at both ends; that condition holds immediately under a uniform lower bound $f\ge\varepsilon>0$ (as in test 1, where $f\ge8/11$), whereas under pointwise $f>0$ alone (test 2) the direct Riccati proof here avoids any weighted-completeness step. When $\beta\ne0$, $\mathrm{Ric}^5_\psi(k,k)$ retains an extra term $2\beta H^2 R_{kk}/f$ of uncontrolled sign. [Nakayama, Eqs. (2), (7), (11)–(18)](https://arxiv.org/pdf/1211.4628) uses the NEC of non-anomalous matter to control an anomaly-corrected monotone quantity for a spatial warp coordinate with flat Lorentzian slices, removing the $\Box R$ anomaly by a counterterm. Here the $H^{(1)}$ contribution is retained. The issue when both terms are present is that $f''$ and $F R_{kk}$ involve different coefficients. The correction $-m\theta$ in (9) handles their difference without an endpoint condition on $f'$.

**Anomaly cosmology and higher-derivative equations.** Flat homogeneous backreaction with classical radiation was studied by [Fischetti, Hartle and Hu (1979)](https://doi.org/10.1103/PhysRevD.20.1757) and [Anderson (1983)](https://doi.org/10.1103/PhysRevD.28.271); Anderson finds nonsingular time-symmetric flat-FRW radiation bounces for a range of regularization parameters, which the theorem here shows must violate both $c\le9/11$ and (for $\beta\ge0$) $F>0$ whenever a two-sided complete null geodesic exists. [Starobinsky (1980)](https://doi.org/10.1016/0370-2693(80)90670-X) describes nonsingular isotropic solutions with an initial de Sitter regime. These historical comparisons are based on abstracts and bibliographic summaries only; full texts were not retrieved for this draft. More specifically, [Starobinsky (1981), Eq. (7) and p. 441](http://jetpletters.ru/ps/1520/article_23236.pdf) is quoted as singling out the coefficient $1-R_*/(3M^2)+(R_*-2R_*{}^0{}_0)/(3H_*^2)$ of the second time derivative of a tensor perturbation; under opposite metric signature ($R_*=-R$, $R_*{}^0{}_0=-A$), since $R-2A=6H^2$, this matches (5) algebraically for $\alpha=-M^{-2}$, $\beta=H_*^{-2}$ (the primary scan was not re-read in full here, so this match is conditional on the quoted conventions). The use here is a background null-projection inequality, not a perturbation analysis. In contrast to perturbative reduction-of-order approaches ([Simon (1990)](https://doi.org/10.1103/PhysRevD.41.3720); [Parker and Simon, §3](https://arxiv.org/pdf/gr-qc/9211002)), which restrict to perturbatively expandable solutions via lower-order substitution, (1) retains the fourth-order derivative term unreduced. In Jordan-frame metric $f(R)$ gravity ($\beta=0$), [Santos et al., Eqs. (6)–(9)](https://arxiv.org/pdf/0708.0411) obtain the same null projection with $f=f_{\rm action}'$ but impose an additional derivative sign alongside matter NEC. See also [Cesar e Silva and Shapiro, Eqs. (9)–(20)](https://arxiv.org/pdf/2012.10554) and [Cesar e Silva, Bertini and Shapiro (2026)](https://arxiv.org/abs/2608.09720) on anomaly-driven bounces, low-energy auxiliary-field formulations and the finite $R^2$ ambiguity. The residual source in (1) is not restricted to radiation, and we prescribe no asymptotic phase. The comparison concerns the two sufficient conditions and their common affine proof, not priority for the coefficient, the expansion method or the geometric ANEC obstruction.

The distinction between total and partial stress is central to [Graham and Olum, Condition 1](https://arxiv.org/pdf/0705.3193). The vanishing average here is a consequence of the specified tensor law and rigidity, not a proof of their quantum conjecture.

## 6. Formal scope and provenance

**A08a, cross-listed under A09.** The two alternatives are one rigidity result. The following local Lean comparator receipts concern the full roots; only the indicated conjuncts are used here. Frozen statements, submitted proofs, dependency pins and receipt metadata are exported under [research/proofs/](../proofs/README.md) (see [replay instructions and archive limits](../proofs.md)). In the frozen files the residual stress tensor $S_{\rm cl}$ is named `Scl` (in `T_clNEC`). Digests are SHA-256.

* `anec-small-curvature` ([Challenge.lean](../proofs/anec-small-curvature/Challenge.lean), [src/Main.lean](../proofs/anec-small-curvature/src/Main.lean), [receipts.json](../proofs/anec-small-curvature/receipts.json)) — `MasterConjecture.small_curvature_rung`, clauses **1–3** (lines 291–305): spectral equivalence, rigidity at $c\le9/11$ and the ANEC implication. Plain **#79**, paranoid **#91**.
  * Frozen: `3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab`
  * Submitted: `f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec`
* `anec-effective-coupling` ([Challenge.lean](../proofs/anec-effective-coupling/Challenge.lean), [src/Main.lean](../proofs/anec-effective-coupling/src/Main.lean), [receipts.json](../proofs/anec-effective-coupling/receipts.json)) — `MasterConjecture.effective_coupling_rung`, clauses **2–4** (lines 277–285): effective-coupling equivalence, the ANEC implication and rigidity for $\beta\ge0$. Plain **#57**, paranoid **#58** and **#60**.
  * Frozen: `1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590`
  * Submitted: `c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc`

All five receipts record `accepted`, exit code `0`, with intact challenge hashes. Both root axiom lists are `propext`, `Classical.choice`, `Quot.sound`. The formal ANEC implications (`MC`) include achronality and integrability; the separate staticity clauses do not. The submissions use the cosmic-time form $\dot Z\le-\delta a Z^2$ of the bounds derived from (9). Historical comparator logs emitted a Mathlib manifest warning (resolved commit `56a005855ea17e0b0958f73ec801ae140b0a1679` under Lean `v4.35.0`; see [proofs.md](../proofs.md)). These are records of existing local checks, not a fresh independent replay. The analytical overlap and threshold extensions ($9/7$, $144/73$, $189/95$), the nonstatic examples and energy-condition table in §4, and the literature comparisons in §5 are outside the certified clauses. The proof in §§2–3 is self-contained and independent of access to the records.
