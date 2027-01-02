<!-- review: correctness 8cae1c568db8b9298beeb73b974cddf734209d65be23edbeb353f1f6614a4d2b -->
# R11 / A02 · independent correctness review of revision 10

## Abstract

**Agent verdict: retain the scoped mathematical claims; minor presentation and record corrections below; HOLD external submission.** LensCorrectTen, GPT-6.3 Astra, correctness role only, not human peer review. I independently hashed the [186639-byte manuscript](small-curvature.md); SHA-256 is in the marker. I found no counterexample to the two chart theorems or the revised mirror and finite-offset estimates. At cap $.01$ the exponential optima are about $.002264617,.001314292$. The $a>0,b=-2a$ mirror at $10^{-18}$ passes the cap and residual DEC, yet its central second incident derivative is $3.79207$ in coefficient units. For the specified equal-positive scalar tuple my independent polynomial calculation gives a unique spacelike-gradient, positive-wave zero for **each** pre-boost $|u|\le1$, $0<\varepsilon\le10^{-45}$ in the ambient plane. Only the axis is guaranteed complete there on the cut. None passes the joint relative test. These refinements are analytical, not comparator results. The corrected **journal only** two-field collar survives my check and does not undo the manuscript's one-field obstruction. Independent clean replay, specialist review and primary-source gaps remain open.

## 1. Evidence and assumptions

Locations refer to the marked bytes. Bracket numbers 1–55 follow §8.1's ensuing reference list; 56 onward are added below. I used the [original objections](small-curvature.review.md) (SHA-256 prefix 74a801efbeac), [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645 and [suffixes](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L67-L77), not any blanket later closure. The actual [52](small-curvature.review15.md) and [53](small-curvature.review16.md) match §8 item 9, including the **v9** digest, not v10. I used [60, closeout and preceding calculations](../../logs/20270101T100003Z.md#small-curvature-review) 16fbb71e04f8, [54](../../logs/20270101T110003Z.md) b84e70d324a9, [55](../../logs/20270101T120003Z.md) 4f910bf8b8f6, [61](../../logs/20270101T130003Z.md#L95) 22c44cff4b48 and the earlier and corrected states of [59](../../logs/20270102T010003Z.md#two-scalars-on-the-mirror) specified in §4. These are research notes, not receipts. No other new assessment consulted. All findings below concern the given local law; no validity assumption about an unreduced quantum equation, no inference of source realization from its trace.

| Symbol | Meaning here |
|---|---|
| $m,r,U,\mathcal F$ | $\lvert a\rvert,mR,e^{-2w},1-aR/3$ in nonzero-$a$ units |
| $X,T^Q,T_q,\mathcal T_q$ | full residual $G-T^Q$, net local term, assigned field, $X+T_q$ |
| $a_q,\Delta a,q_{\rm sh}$ | assigned box coefficient, $a-a_q$, $a_q/m$ |
| $z,\theta,P_m,L_m,\delta_m,\gamma_m$ | mirror local amplitude, phase, first and second dilated log derivatives, divided transverse difference and mixed slope coefficient |
| $A_0,K,C_0,D_0$ | $\hat a,K_J,C_u,C_x$ of §7.6.1 |
| $t_0,\xi,T_f,g_f$ | $\varepsilon/e,\varepsilon f,(1-s^2)^{-1},f'/f$ before the boost |
| $B_0,W_0,H_0,n_0,h_0$ | $\mathcal B_J,\mathcal W_J,\partial^2w,\mathcal B_J/\xi,g_f-Ku/2$ on the plane |
| $\rho,v,D_f$ | $\sqrt\varepsilon,\rho^3u,n_0/u$ in the fold check |
| $\lambda_*,A_*,B_*,D_*$ | collar angular speed, two radial components, $\partial_\theta A_*-\partial_z\lambda_*$ in §4 only |
| $A,B,C,D$ | exponential $DW,D^2W,B-A^2,F\partial_F$ |

Other indexed quantities as in manuscript §2. In the tilt calculation $v$ is a local code variable only; $v$ in the mathematical discussion denotes the scaled fold coordinate. Flat contractions use $-2ds\,du+dx^2+dy^2$. All ordinary derivatives precede restriction or freezing a basis. Unless stated otherwise, energy tests are global on the indicated domain, not at a sampled observer.

## 2. Mirror and exact reduction

**R11v8M1, R11v9P1, R11v9E3 — pass, abstract and §§7.4, 7.6, lines 853–947.** The homothety in original coordinates is $a\sigma_{\rm mir}^2$; all four coordinates are dilated to use $a$. My §8 below starts from the conformal connection, contracts to Ricci and checks all four divergences of each of $G,H^{(1)},H^{(3)}$ for a general $w(s,u,x)$. Specifically set $R=U\bar r$ before the physical homothety. One partial on a slot with one $U$ acts on its polynomial factor as $\partial_i-2w_i$; tracing the resulting scalar Hessian cancels the metric in $g\Box R$. I retain the metric rows. With $z=8t$ the coefficient check gives, after division by $z^2$, writing $q_m=\sin\theta$, $c_m=\cos\theta$,
$$
 X_{ss}: (1+18q_m^2)P_m^2+(-1/2+14q_m^2)L_m,\quad X_{s\theta}:18c_mq_mP_m,\quad X_{\theta\theta}:-3,\quad X_{yy}:-9+18q_m^2
$$
in the **dilated** basis, at order zero. In particular the last two entries differ by $6-18q_m^2$. Missing conjugate derivatives kill contracted longitudinal jets; two free indices use at most two. The synthetic slope and log-curvature probes isolate coefficients even though the real slopes are unbounded. For the two probes the joint jet budget on radius $.001$ is $.010304$; $40+10900e^2<90000$ is sufficient. The divided tail per full slot is below $6.623\,10^{-5}$ by the geometric sum. Even doubling after subtraction leaves the stated bounds; $ .99(5.99)-.004^2>5.92$ and $-.49 L_m>0$ include the longitudinal crest. The pressure uses the **single-slot** error on $X_{\theta\theta}$, not a second independently rounded difference. The null coframe change cancels the two cross terms and the unwanted squared shear, leaving a positive null square, positive nondust density and pressure strictly between its negative and zero. Boost suppression of the square defeats SEC.

For the aperture comparison [journal](../../logs/20270101T050003Z.md#mirror-endpoint), the slope determinant is $6-234q_m^2$ and the other contact is $q_m^2=1/28$. The benchmark has $q_m^2<1/6400^2\ll1/39$; the sufficient estimate needs **no** sharp-contact or equality assertion. $w=z c_m-z^2(27/8+c_m^2/2)$ gives $w_{\theta\theta}=-zc_m+z^2(2c_m^2-1)$. Triangularity gives the simple spectral cost $6U|w_{\theta\theta}|$ and the triple one $2U|w_{\theta\theta}+2w_\theta^2|$. The bracket in $aR/(6Uz)$ is increasing in $c_m$ with derivative $>.99$ and positive $>.98$ on this band; differentiating $U$ cannot reverse either monotonicity of $aR$ at $z\le10^{-18}/e$. Hence both costs are $<2.3\,10^{-18}$; the attained minimum is $1-2z_*(1-z_*)e^{-2z_*+31z_*^2/4}$, $z_*=10^{-18}/e$, deficit $7.35759\,10^{-19}$, not exactly zero.

The flat incident parameter is $\sqrt a\,\sigma_{\rm mir}\lambda/2$. At the center $(z^2)^{(4)}=0$, $w^{(4)}=-12z_*$, $w''=-2z_*+15.5z_*^2$ using original $s$. Differentiating the two tangent factors in $-8U^2(w''-w'^2)/\sigma_{\rm mir}^2$ gives the **six** multiplying $(w'')^2$ in line 939's calculation. I obtain $\mathscr D_0\simeq9.644\,10^{-10}$ and $\mathscr D_2>3.79$. In the parallel incoming tetrad $R_{0k0k}=R_{1k1k}$ for $k=e_0+e_1$ also after two covariant derivatives with fixed slots. The two trace terms cancel. Thus $32$ rather than $64$ slots suffice; some absolute entry exceeds $.118$. No maximum claimed. A one-percent second-jet test already fails. The transverse crest **at a longitudinal edge** instead has signed wave ratio tending to $-1$; a gradient tending to zero there cannot save the joint criterion. At fixed frequency further reduction in amplitude still controls absolute finite jets.

**R11v9P2 — pass, lines 898–918 versus §7.2.** The vanishing $uu$ row forces $\varphi_u=0$ and positive dust along $ds_m$. The zero mixed transverse row and positive difference force $\varphi_y=0$. Now $J_m=\varphi_\theta^2$, $D_m=\varphi_{s_m}\varphi_\theta$ as **undivided covariant** entries. Differentiation gives $J_m(J_m)_{s_m}-2J_m(D_m)_\theta+D_m(J_m)_\theta=0$. The tensor is analytic on a connected active strip; its identity would propagate there even for a merely $C^2$ scalar. Reflection gives $D_m=0$ at zero phase; at the edge the two remaining derivatives divided by $P_mz^2$ approach 12 and 36, respectively. Analyticity of the divided coefficients, not differentiation of a bare big-O estimate, justifies this step. Only the stated one-canonical-field class is excluded.

## 3. Two-null profile and finite offsets

**R11v9P3, R11v9E4 — pass, lines 1185–1229.** The modified equal-positive tuple uses $(A_0,K,C_0,D_0)=(1,-3,40109/4,10065)$. The linear transverse Hessian on the plane is $\xi(2g_f-3u/2)$; retaining it before restricting gives $\mathfrak q$ exactly as printed. The absolute jet majorants of $g_f$ may be taken as $2,10,72,696$ times $T_f^{2+i}$: the last derivative is $-24T_f^3-288s^2T_f^4-384s^4T_f^5$. The second derivative of $g_f^2$ costs at most $488T_f^6$. The $10^9$ bound for the degree-four coefficients and their two derivatives follows even summing the $g'_f$ and $g_f^2$ costs separately. The largest product derivative of the longitudinal correction costs at most $(1+20+4+2+8)10^9\xi T_f^8$. Maximizing $T_f^{12}e^{-T_f}$ controls these products, not $g_f$ itself. The stated $10^{-24}$ and $2\,10^{-33}$ margins are conservative.

**Independent uniform check (appendix; stronger bounds here are report only).** I compute $8w,8w_{xx},8w_{xxxx}$ directly from the two coefficient functions, keeping $s,T_f,u,\xi$ as formal variables. In particular $8w_{xxxx}=(-40g_f+12u)\xi$. Form $64 B_0$ and $64(B_0)_{xx}$ by the product rule. At zeros an alternative wave polynomial is
$$
 \widetilde W=\Box_\eta B_0+B_0-2dw\cdot dB_0=-e^{4w}m^2\Box_gR/6.
$$
The added $B_0$ cancels the first order **off** the zero, without using the manuscript's replacement of the fourth derivative. The two wave polynomials need agree only at a zero. For a monomial $s^i u^l T_f^k\xi^j$, $j\ge1$, its absolute value is at most $\varepsilon^j(3k/(8j))^k$ with zeroth power one, by unrestricted maximization and $e>8/3$. The code rounds each positive allowance upwards. Thus throughout $|u|\le1$, $0<\varepsilon\le10^{-45}$,
$$
 (|n_0+h_0|,|\partial_s(n_0+h_0)|,|\partial_u(n_0+h_0)|)\le (4104102,328602882,45132)\varepsilon.
$$
There is exactly one zero by $-g_f'\ge2$ and the opposite infinite limits. Its displacement from the unique zero of $h_0$ is at most $2052051\varepsilon$ by the mean value theorem; $-2(n_0)_s(n_0)_u>0$. There $|g_f|<1.51$, $T_f<2$. The polynomial $256\widetilde W/\xi^2$ has constant-in-$\xi$ part which at $u=-2g_f/3$ equals
$$
 256[-3g_f'-(110332/3)g_f^2-10065].
$$
The constant part's $u$ derivative costs $82114048$ and the remaining polynomial divided by $\xi$ costs $8065798126203871963674112$ on $T_f,|u|\le2$, $|s|,\xi\le1$. So the normalized error after removing 256 is $<3.2\,10^{-23}$, including the shift $|2h_0/3|$. This independently gives the claimed sign. Moreover $m^3g^{-1}(dR,dR)/\xi^2=-72e^{-6w}(n_0)_s(n_0)_u>215$ **at those roots**, since the derivatives are within $10^{-30}$ of $-g_f',-3/2$ and $|w|<10^{-30}$ there.

At $u=0,s=\chi_J t_0$ the constant term of $B_0/\xi^2$ at the crest is $-170495$, including $+6$ from the gradient. On $85247\le\chi_J\le85248$, $|s|<10^{-39}$, $|g_f'+2|,|g_f/s+2|,|\xi/t_0-1|<10^{-75}$ by the rational derivative and exponential formula. The resulting $-170501$ in $\mathfrak q$ has error below $10^{-69}$, and the product of the two normalized derivatives gives $+6$ to within $10^{-21}$. The endpoint signs $-1,+1$ persist. At the enclosed root $W_0/t_0^2$ differs from $-10059$ by less than $2\,10^{-15}$; the positive physical wave has $m^2\Box_gR/t_0^2=60354$ to within $10^{-10}$. The reciprocal boost preserves the entire axis, **not** the whole tested offset band. No energy inference there.

**v8E3–4, R11v9M1 — pass, lines 1119–1183.** The finite polynomial restriction now includes $\phi_J$ explicitly. Both displayed fixed corrections work; smooth wave identities alone do not. I get $[u^3]B_0=-2C_0^2g_f\xi^4$, and at the crest $[u^2]B_0=16A_0C_0^2t_0^4$. No exceptional slice erases a continuum. For $K\ne0$ the discriminant starts at $A_0 C_0^2K^3g_f\xi^7$. For $K=0$ the three participating terms give $4C_0^4g_f^4(128C_0-27)$ at order ten; at eleven the $1344C_0g_f'$ contribution inside the bracket survives any fourth-pole cancellation. In particular the freely allowed $27/128$ is not a loophole. For $K=0$, $\xi u$ stays bounded and $H_0:H_0=2w_{ss}w_{uu}+2w_{su}^2+w_{xx}^2$; there is no $w_{ss}^2$. Both Hessian contractions are $O(\xi^2)$, leaving $g_f\xi$ at each root. For $K\ne0$ the remote roots have $\xi^3u^2\to A_0 K/(4C_0^2g_f)$ and $2w_{xx}^2$ dominates at order $\xi^{-1}$. The finite-root wave divided by $\xi^2$ starts at
$$
 A_0 K g_f'+(3K^2-A_0D_0+8A_0C_0/K)g_f^2-A_0D_0.
$$
Multiplication by the two remote factors and the fourth power of the cubic leading coefficient gives the printed order 16, versus 19 at $K=0$. A formal small-$\xi$ calculation here is after differentiation, not a limit of actual tilted rays.

For the third resultant an identically vanishing product forces one simple analytic branch to be constant, impossible by either edge. The leading rational coefficient at each edge dominates all later bump powers. Thus only finitely many exceptional interior slices, each excluding finitely many offsets; shrink the retained compact rectangle in $u$ to discard even the nearest nonzero exception. The two poles on the punctured slice have powers two and one by simplicity. The added smooth longitudinal primitive in line 1183 really can defeat finiteness: $w_u(0,0)=-Kt_0/2\ne0$, the perturbed bracket has a zero along the flat oscillatory graph, and at its infinitely many nonzero extrema its partial $s$ derivative vanishes. This does not perturb the theorem's ansatz.

**Outside the manuscript — R11v9E2, R11v9E5, R11v9E6 and A02e.14o.**

* [60, .14m–n] At fixed offset $B_0/\xi$ has four $e^{-jT_f}$ blocks of pair degrees $2,4,6,8$ or less. The odd part has a factor $T_f$ even after differentiating by $2sT_f^2\partial_{T_f}$ and reducing $s^2=1-1/T_f$. Multiplying opposite preimages gives seven polynomial degrees at most $4,6,\ldots,16$; the leading block $K^2u^2/4-4T_f^3(T_f-1)$ cannot vanish identically. Successive exponential division and Rolle with multiplicity give $77-1=76$ zeros at most, cf. the real-exponent induction of [58, Theorem 9, p. 7](https://arxiv.org/pdf/0805.1618#page=7) on each compact interval. At $T_f=1$ a crest zero of order $j$ contributes $2j$ in $s$, hence **$j$** in $T_f$. Opposite edge signs cut the bound to 75 in the full continuation. Away from finitely many offsets, ordered roots continue analytically with derivative $-(B_0)_u/(B_0)_s\ne0$, using uniform edge signs over compact offsets. A cut may terminate branches, losing existence and parity, not increasing the bound.
* [52, §3; 54] For the padded derivative eliminant, the finite factor starts with $-A_0g_f'\xi$, the remote factors with $-A_0K(g_f'/g_f+3g_f)\xi u/2$. Multiplying gives $-C_0^4K^3g_f'(g_f'+3g_f^2)^2/2$ at order 12. At $K=0$ replace each derivative factor by $g_fu(B_0)_u+O(\xi^2)$; the product gives $2A_0C_0^2g_f^5\xi^5$ times the discriminant to leading order. At the double tuning the discriminant in the scaled cubic is the original divided by $\xi^{10}$, with a simple zero for generic $s$; the two $\xi^{3/2}$ factors still dominate their errors. The manuscript wisely needs only nonidentity.
* [54–55, .14t–u] For fixed $K\ne0,C_0>0$ I recover $D_f=A_0K/2-2C_0^2g_f f^3v^2-2KC_0g_f f^2v\rho+O(\rho^2)$ on compact interior, nonzero scaled offsets, with two derivatives. Each mixed product contributes half the order-$\rho$ correction. The log derivative of $|g_f|f^3$ has numerator $1-4s^2-3s^4$, giving one nondegenerate maximum on the relevant half. Both folds shift by $-K\rho/(2C_0 f_0)$, $f_0$ the bump at that maximum. For bounded $u$, uniform $C^1$ error $O(\varepsilon)$ preserves one root. For diverging $|u|$ with bounded $v$, subtract $A_0K/2-A_0g_f/u$: the remainder and its end $T_f$ derivative are polynomial times exponential uniformly since $\varepsilon^3u^2,\varepsilon^2u$ stay bounded. The only possible edge strip has $g_f$ of sign $Ku$ and $3|K|/8\le |g_f/u|\le5|K|/8$; $T_f\asymp\sqrt{|u|}$ and the leading $T_f$ slope is of order $1/T_f$, so exactly one simple edge root survives. A compact limit $v=0$ leaves no further root; otherwise the simple zeros and two local folds account for the rest. This justifies the first one-to-three transition **only on bounded scaled ranges**.
* [55; 61, .14v–w] At the limiting double root $\partial_u n_0=D_f+v\partial_vD_f\to-A_0K$, while $\partial_s^2n_0$ has sign $u A_0K$. The gradient is nonzero null there, spacelike on the larger-$s$ branch for positive offset and on the smaller for negative offset, timelike on the other. Null raising makes the gradient-Hessian products $O(1)$; the first wave term costs $O(\rho^{-1})$, and $\rho^2 W_0\to K^2 f_0^2 v^2/2$ at the limiting fold. My scalar limiting values are $.4639508994$, $|v|=.0004758343215$, shift coefficient $+.0005349674401$, scaled wave $.00000007966878130$. These are not finite-amplitude threshold enclosures or events in the cut.

**R11v10E2 (optional strengthening, lines 1052, 1185–1229).** One can state a uniform *retained* band too. On the undilated mirror chart at transverse zero, $|s|\le1$, both graph arguments give $\rho_+=\rho_-=e^{-2}/6$. In the formula for $H$ the denominator is $<13$, so $\min(h_+,-h_-)>1/300$. The dilation and inverse field boost multiply these admissible conjugate offsets by $\delta_J^2$ before evaluation. Hence for any **fixed** indicated $X_0$, every pre-boost $|u|\le\delta_J^2/300$ retains the entire closed longitudinal support, for all the stated amplitudes. This is a claim about finite segments; no new complete lines. At each of their zeros both undivided tests already fail, regardless of the behavior at the edge. No need to change the ambient statement.

## 4. January 2 analytical leads only — not a change to §7.6 or either target

[59, lines 9–56](../../logs/20270102T010003Z.md#L9-L56). The earlier state (prefix c1fb2c086759) had an extra factor of $z$ in the tangential radial component. That would miss the mixed stress and incorrectly make the leading vectors orthogonal. I assessed **the correction** ($A_*=\gamma_m/\sqrt{\delta_m}$, snapshots a763680bc5b4 and dd1bf6926d2f), not the discarded version. I use $X$ for the **full** residual even here; [59] uses it for the subtracted block.

**A02c.6 — locally sufficient with variable potential.** [56, (2.1)–(2.5), pp. 3–4](https://arxiv.org/pdf/gr-qc/0611009#page=3) uses $-gV$ and $\Box_g\varphi=V'$. Sum the kinetic parts, not the potential. Positivity in the $uu$ row gives $\Phi_u=0$ and dust along $ds_m$ for *every* positive stream. Then $X_{yy}+X_{su}=0$ removes all $y$ derivatives by positivity. Consequently $a e^{2w}V=-z^2(T_m+\delta_m/2)>0$. For $\lambda_*=z\sqrt{\delta_m}$ and an oriented frame $(e,n)$ of angle $\tau$, $\Phi_\theta=\lambda_* e$, $\Phi_z=A_*e+B_* n$ give $zP_m A_*\lambda_*=z^2P_m\gamma_m$, including the required power of $z$. Mixed partials give
$$
 B_*\tau_\theta=D_*,\qquad (B_*)_\theta=\lambda_*\tau_z-A_*\tau_\theta.
$$
At the edge, zero phase, $D_*=2\sqrt6$; no need to divide by it. This is normal form, first-order analytic in $z,\theta$, the unknowns and first $z$ derivatives near $B_*=1/2$. The first-order case of [57, (1.1.1)–(1.1.2), Theorem 1.2.1, pp. 3–4](https://people.sissa.it/~dubrovin/fm1_web.pdf#page=3) suffices with constant data along a fixed angle. I would not invoke an unrestricted higher-order version with arbitrary tangential orders. Integrate the closed vector form on a small rectangle. The map is locally invertible for $z>0$ since the determinant is $-\lambda_* B_*$. With $0<B_*<.75$, the remaining $ss$ coefficient divided by $z^2$ exceeds $.42P_m^2+.49|L_m|$. This works even at $P_m=0$. The dust divergence vanishes by $u$ independence. Conservation now yields the two scalar equations where the differentials have rank two (off the crest); take continuity, not a rank argument, at the crest. Local reconstruction does not imply a single smooth theory across images or edges.

**A02c.7 — obstruction passes.** On a closed subinterval of the angular collar, bounded coefficients and $L_m/P_m^2\to0$ imply $|\Phi_s|\le C|z_s|$ near an edge. Thus the limit is uniform, error $O(z)$, and independent of angle since $|\Phi_\theta|=O(z)$. Integrating $\Phi_{\theta\theta}+2w_\theta\Phi_\theta=a e^{2w}\nabla V$ first forces $\nabla V(\Phi_*)=0$. Dividing next by $z$, the normalized fields have bounded second angular derivative. Finite target dimension and compactness give a $C^1$ convergent subsequence. The equation passes uniformly to $F''=a\,\mathrm{Hess}\,V(\Phi_*)F$; the real analytic solution on the entire real line must have $|F'|^2=6-18\sin^2\theta$ there, impossible at $\pi/2$. No assumption of analyticity of the original matter at the endpoint. In fact the same argument needs only a continuous gradient with a Fréchet derivative **at** the tip: the remainder divided by $z$ tends uniformly to zero by the same $O(z)$ estimate. This stronger version is my inference, not a cited result. A shrinking angular interval or indefinite kinetic metric is not tested.

**A02c.8 — regularity threshold survives.** At $z=0$, $F_0=(\Phi-\Phi_*)/z$ continued gives $F_0=A_*e+B_*n$, $(F_0)_\theta=\sqrt{\delta_m}e$. The determinant of these two vectors is $-B_*\sqrt{\delta_m}$; that of $(z,\theta)\mapsto(z|F_0|,\arg F_0)$ is $-B_*\sqrt{\delta_m}/|F_0|$. These are different nonzero quantities. On a smaller sector one can preserve a radial neighborhood of zero and an angular subinterval while cutting off the analytic factor multiplying the squared radius. The Cartesian Hessian is bounded off the origin and the gradient is $O(r_{\rm pol})$ at polar radius $r_{\rm pol}$; split segments through zero there. This is $C^{1,1}$, not $C^2$ by .7. The spacetime composition is smooth: $z^2P_m^2=z_s^2$, $z^2L_m=zz_{ss}-z_s^2$ and the exterior has constant scalars, zero potential, zero gradient and zero dust. The local collar is a **new realization of the residual**, not of $T^Q$, not a global extension theorem, and not contrary to v9P2.

## 5. Inherited requests checked against the current sections

The following are dispositions, not a transfer of the historical verdicts. Unless qualified, the stated **analytical** scope survives. Bare suffixes below are R11; named cross-draft suffixes identify the shared question only.

### 5.1 Dictionary, model and witnesses

* **R2, R11a, S02.6, S10b/.6, v3P1, §§2–3.** In $(-+++)$ and gravitational stress units multiply physical stress by $8\pi G_{\rm N}$. Traces are $-6\Box R$ for $H^{(1)}$ and half the Euler density for $H^{(3)}$ on a conformally flat metric. Thus $T^Q$ has trace $a\Box R-bE_4/2$. For $u_{\rm P}=\ell_{\rm P}^2/(360\pi)$, the $(a_q,b)$ weights are $(1,1)$ real conformal scalar, $(6,11)$ massless Dirac, $(-18,62)$ or $(12,62)$ Maxwell. Varying $+\hbar\kappa_{\rm act}\int R^2$ in the given inverse-metric convention gives $-H^{(1)}$ before the stress factor $-2$, hence $\Delta a=-96\pi\ell_{\rm P}^2\kappa_{\rm act}$. Switching vector assignments at fixed law costs $-30N_v u_{\rm P}$ in the shift. No negative Euler weight from this list. For the exponential, scalar shift $-2b$ and zero-shift negative-box vectors give $\sqrt m/\ell_{\rm P}=\sqrt{N_s/(360\pi)},\sqrt{N_v/(20\pi)}$; least counts for one and ten Planck lengths are $(1131,113098),(63,6284)$. Unshifted scalars instead fit the finite two-null example. Entirely real spectrum suffices for $b|R|\le4c$; the complex block at line 144 defeats the shortcut to a uniform assigned floor from the predicate alone. This is a trace dictionary, not state data.
* **S02c/.5, A02-N1, R24v4D1, §§3, 5–7.1, 8.1.** From the conformal connection $\mathrm{Ric}=-2\partial^2w+2dw^2-\eta(\Box_\eta w+2|dw|^2)$. Its divergence identity and the Schouten Codazzi identity cancel the $H^{(3)}$ divergence; commuting the scalar gradient cancels the $H^{(1)}$ divergence. For $w=W(\varepsilon e^xf)$ only the two screen derivatives survive flat scalar contractions. The two mixed eigenvalues in normalized units are $-3UB$ (simple) and $-UJ$ (triple), irrespective of Jordan terms. The two independent nonmetric forms after contraction use $d\log F$ and $ds$; the Hessian contribution differentiates **both** the scalar and its logarithmic basis. I obtain the leading residual coefficients $4d-3$ and $3/2-2d$. At the crest, test a null vector with small $ds$ then one with arbitrarily large $ds$ at unit $dx$; these require $P\ge0,Q\le0$ since $L<0$. Nonzero aligned dust and a nonzero transverse term are different tests. The vanishing-amplitude proof is uniform by the bounded active image, not a numerical sign search. The printed §8.1 script is a reproducibility aid, not a receipt; I did not run it. The appendix here uses its own connection reduction and exact independent two-null and mirror substitutions.
* **§7.1.** Increasing $F$ to the controlling root uses the strict derivative bounds only on the benchmark interval. Larger amplitudes reach immediately forbidden values by continuity from the tail even if the violating function later decreases. At $c=.01$, $(d,\varepsilon_{\rm sup},\inf\mathcal F)$ are approximately $(1,.00226461696,.996666667)$ and $(31/9,.00131429176,.9980626445)$; the extreme active transverse boundary is open. My one-sided axis sums with reflection give about $-4.1998862\,10^{-6},-1.4152422\,10^{-6}$ in the stated clock, samples not extremal integrals. Assigned floors for $q_{\rm sh}=1$ and vector $-1,2/3$ are respectively $.9933333,1,\simeq.99677$. For the mirror $\sqrt a/12800$ reaches one Planck length at $a/\ell_{\rm P}^2=163840000$, without a field-count interpretation.
* **R5, S01d/.2, S10d/.7, A02-P1, §7.2.** Conservation gives $D[U(H_\eta+P)]=-3UAP$ for the nondust pressure. Integrating $D\varphi=\sqrt P$ and using $\mathcal V=-U(H_\eta+P/2)/m$ gives $\mathcal V''(0)=1/m$; the canonical physical field divides by $\sqrt{8\pi G_{\rm N}}$. The null-gradient generator differentiates only in $u$ and the bump absorbs the rational edge factors to all orders. Conservation gives the scalar equation on the active region, not by division at zero. This is an engineered classical residual on the chosen range, not one of the massless species.

### 5.2 Geometry, cuts and regularity

* **R4, R11b, S02a/.1/.4, v3P6, v5E1, v6C1/E2, R24v6M1/P1/E1/E3–4, §§4, 6, 7.3.** With the displayed plateau at least one cutoff is $1/2$. The one-variable $H$ inequality and $\rho_x^2\le4\rho$ give $2h_s+h_x^2\le0$. The vertical gaps cannot be lost at a finite clock limit: compare the monotone gaps, the bounded chart-to-image coordinates and the inverse map, using absolute continuity on compacts. This is a global chart onto a strict open subset, **not** a proper map to the entire flat space. On the cut the conformal factor has two-sided bounds, so complete null rays are entire flat lines. Bounded $u$ forces zero transverse drift, opposite graph limits then force $u=0$. Their union is three-dimensional; future timelike curves strictly increase $u$, including in the full continuation. With $d\lambda=e^{2w}ds$, $2\int e^{-w}(e^{-w})''ds=-2\int[(e^{-w})']^2ds$, finite and strictly negative for these nontrivial generators. Other null directions have finite endpoints; short timelike geodesics also cross the smooth graphs. A global Cauchy chart is neither whole-spacetime geodesic completeness nor inextendibility.
* The coordinate width $.0112146$ centrally, permissible common graph multiplier about $8.70491$ and alternative sharp central cost about $1.951676$ concern different families. Maximizing $e^{-z_g}z_g^2(z_g-1)^2/6$ controls the second; the last uses infima of flat transport costs, not an arbitrary rescaling. A linked causal pair in a GH open restriction retains the ambient diamond: homotope spatial paths at fixed time, using openness of inclusion of a compact path and closedness from the compact intrinsic diamond. Without a linked path the argument would fail. Two different complete directions through a point force access to the forbidden $C=0$ surface; the transverse pressure there is negative by the decreasing cubic, independently of $u$. The tilted image attains one per event, not an open cone of complete directions. The pair of tilt samples are through **different events**. The normalized Riccati bound on transverse proper distance needs the translation/product assumptions for a spacelike geodesic conclusion. It is not a null completeness test.
* Full exponential: lower bound on $e^w$ gives null completeness; timelike first integrals with cyclic $u,y$ bound transverse velocity and control $s$ on finite proper intervals. Timelike completeness alone excludes a proper connected smooth isometric extension via short timelike chains in convex normal neighborhoods. These are not proofs of spacelike completeness. The $C=0$ test defeats residual NEC; crossing the benchmark ceiling also defeats the optimized cap. The periodic mirror is bounded with bounded first derivatives. In fact its geodesics of any type have bounded $s$ velocity from the cyclic momentum and bounded derivatives of all momenta on finite affine intervals from constant geodesic norm times $\partial_i w$. Thus completeness here is not evidence for the cut. The mirror extension loses NEC at $\pi/2$.
* **R3, S02.2, S10.1, v3P2, v4C1/P1, v7C1/P1/E3/E5, §7.4.** The four exponential relative ratios tend to one along the left tail for every nonzero amplitude. The $u=0$ edge path is null; $u=(s-1)/2$ probes one timelike observer. Uniform smallness of fixed-order **absolute** derivatives along future causal transport from bounded initial boosts uses an integrated connection bound: finite active time, or exponential decay in $|u|$ on the tilted cut with monotone null coordinates. The estimate fails for unrestricted loops by iteration of a nontrivial null rotation. The full sharp cut even admits large longitudinal jets at fixed subcritical $F$ (approach $x=X_c-\log2,u=-1/8$ at the appropriate edge). The outward running minimum, not the instantaneous ceiling, governs the bounded-jet test. Each longitudinal derivative costs two inverse edge powers, hence exponent $2j+4$ at order $j$. The leading width loss comes from minimizing at $2/3$ of the shrinking interval ($27/32$ cost coefficient); logarithmic narrowing preserves center width but not the sharp edge costs. No uniformity in initial boost, order or shrinking cut. At fixed cut and finite orders one can shrink the amplitude of the exponential, mirror or two-null pulse to pass absolute tests with vanishing negative margin. The relative criteria are not thereby satisfied. The pure Euler endpoint below is a different, large-curvature case.

### 5.3 Splits, two-null boxes, endpoints

* **v3C2/E1, v4P2, v5P1/E4, v6P1/E4, v7E6, R24v4E1, §7.5.** An integration by parts with the positive normalized weight gives $\mathcal K=\langle r-Dr/A\rangle$ and sum-to-total ratio $1+(1+q_{\rm sh})\mathcal K/3$. The cancellation is at $-1-3/\mathcal K$, not $-1$. The benchmark comparisons straddle 6, so $3+2q_{\rm sh}$ cannot be used exactly. The pointwise tail test has both signs for any fixed nonzero assigned ratio, and the zero-ratio sum uses the negative integral. For vectors at $d=7$ the sum is positive on the line since $\mathcal K>3$, not a pointwise energy theorem. At $d=31/6-.0001$, $\varepsilon=.0008$ my fixed-point sums give the opposite signs and all six least-count results of lines 817–832. $80-5k_D$ is a **positive** change of box weight; the action coefficient increases to compensate. The $n\ge2$ lower bound $570n/11$ excludes a smaller change. These are compensated changes of field list, not different states at fixed matter. The printed seventh-degree panel moment test and the Cauchy estimate give the stated $<6\,10^{-27}$ analytic quadrature error; my independent computation below uses a different rule. Neither ratio nor a pair of roots counts zeros over tilt.
* **S02d/.1/.7, v3P3, §7.6.** The cubic conditions at $d=3/4$ require $\tau_3\ge5/24$ and $\tau_3\le11/96$. This excludes the specified analytic exponential ansatz only. A fixed changed real decay rate fails by the sign of $(1-\nu_x^2)(\nu_x^2-2\omega^2)$ on the tail; other transverse shapes are not ruled out.
* **v3C1, v4C3, R24v3E2/E6, §§7.6–7.6.1.** [16](../anec/round2/smallrest.md) §§2–3 has a useful off-crest budget but the old jet envelope cannot be a unit bound including $-3000$. The composed third derivative includes $6d^2[J',J_2]$ in addition to the third differential. The replacement smallness estimate is conditional on a separate uniform quadratic margin. [25, §4] uses the **doubled** cutoff, not just another plateau; a reciprocal boost cannot narrow $x$. I do not certify the old general proposals.
* **v4C2/E1, v5C2/C3/P2, v7P2/E2, R24v4E3.** The appendix verifies the full second-order tensor on the unboosted axis for free $K,C_0,D_0,\hat b$ and both signs, not just the null representative. $M_{su}=Z_{su}+Z_{yy}$; $\partial_{D_0}Z=2J_J(dx^2-\eta)$ raises the gap by $J_J$ without changing $Z_{xx}$. With $ss\ge1/32$, $uu=32(L_J^2+1)$ and $|su|\le L_J$, determinant is at least one; the trace yields $(48+2C_0)^{-1}$. The holomorphic radius comes **after** fixing $D_0$; quadratic coefficient and higher remainder allowances are $M_*/\rho_J^2,2M_*t_J/\rho_J^3$. Counting only three active contraction slots still preserves the metric trace; $13+(900+2322)e^2<30000$. The five-entry row cost includes subtraction of the $yy$ slot, the potential gap loses at most three entry allowances. For the equal-positive example $(X_0,\varepsilon)=(10^{-47},10^{-65})$ and $(10^{-33},10^{-45})$ suffice, floors respectively above $1-1.28\,10^{-46}$ and $1-10^{-32}$, **not minima**. The length $X_0\sqrt m/\operatorname{arcosh}2$ needs about $1.96\,10^{97}$ and $1.96\,10^{69}$ scalars for one Planck length. Event values of $\ell_{\rm P}^2R_{kk}$ about $-3.63\,10^{33}/N_s,-3.63\,10^{25}/N_s$ are not extrema. Both fail relative tests, independently of these scales.
* The historical tuple $(-1,-1/2,6,3000,1)$ in order $(\hat a,\hat b,K,C_0,D_0)$ gives $T_0=-2h_4+18j_2-125j_1^2$. My exact Bernstein floors below are $1,23643,569$ and all derivative floors nonnegative. The three-row perturbation $3(130000)(5\,10^{-8})=.0195$ and the separate $yy$ remainder are necessary. At $\lambda_h=.96$ the two margins are $.0155$ and at least $.00545$. The SEC failure test vector has $-2(6)(1/12)=-1$. At $X_0=5\,10^{-8},\varepsilon=10^{-60}$ the floor exceeds $1-7\,10^{-42}$ and the length multiplier is about $3.797\,10^{-8}$. No positive species count fits the Euler sign. This recovers one box, not [16]'s general constant.
* **v6P2/E1/E3, v7E1.** The leading nearby gradient is $-72Kt_0^2$ in coefficient units. At $K=0,A_0=-1,C_0=32,D_0=513$ the missing quartic in the squared bump matters: $r_u\sim-594816t_0^5$. Together with the $-768$ tuning derivative it gives $D_0=513-774.5t_0^2+O(t_0^4)$. A null gradient there is allowed; the limiting normalized wave is $-3078$, and the rescaled mixed derivative tends to $1536$, not zero. A general claim that the axial gradient alone always obstructs smallness would be false. The simultaneous **nearby** nonnull and nonzero-wave proof in §3 above is stronger in the correct sense.
* **v4P3, v6E5, R24v7E1.** In the full two-null continuation the off-crest fifth coefficient is proportional to $2(3\hat a-\hat b)D_b'D_b^3$, with the alternative resonant slope proportional to $-6\hat a D_b'D_b$. The crest sign uses the sufficient amplitude rule: $64-2/(C_0t_0^2)<0$ there, not necessarily outside it; at resonance $K^2=25/9$ the remaining constant has the requisite sign. NEC fails, not necessarily along $\partial_u$ on both tails. A negative leading Gaussian exponent gives finite null affine cost with divergent curvature. On the reflection plane the timelike slope remains positive, is bounded by an integrable Gaussian and keeps $s$ in the chosen compact strip; proper time is finite. This tests those ends, not overall inextendibility. Null lines retained by a cut remain achronal in the conformal ambient space.
* **v4E2, v5C1/P3/E2/E3, R24v5E1/E5.** For $b=0,c<3$ the positive $\mathcal F$ log comparison rules out the proposed negative average. For $a=0$ the scalar cap is vacuous, $\mathcal F=1$. At $b>0$, $c<1/2$, the real-branch gap multiplier is $\ge1-2c$ and an IV pair cannot collide with the real spectrum under the cap. A **real-spectrum point** on the connected chart is essential. At IV resonance both screen gaps are positive; DEC needs both $\le2\rho_E$ (the $.27,-.27,.01$ case has only one exceeding), SEC needs their pressure sum nonnegative. This is algebraic, not an IV metric. Negative $b$ excludes IV by the plane signs or negative gaps. A bad real gap requires $4c\ge3+2h_E$, WEC forces $4c\ge6$; the equality configurations on an open set would give a parallel timelike eigendirection by Codazzi with nonzero timelike Ricci, impossible. DEC strengthens to $c<3$ via $d_0+9/d_0\ge6$. At $c=3$ the endpoint $U_E=1+x-s^2$ has scalar $-12/|b|$, derivative multiplier $P'_E(-3)=-1$, positive dust and integral $-16/3$ in the stated scale. The screen momentum argument keeps all geodesics complete; the simple chord ends are at infinite affine distance. The smooth spacetime is inextendible but not GH; a linked flat diamond near the timelike boundary precludes retaining a complete changing chord in a GH cut. Here the scalar is constant, yet this is **not** a small-cap witness.

### 5.4 Energy ledger (R5 and descendants)

Order is **NEC / WEC / DEC / SEC**. Y = holds, N = refuted somewhere, ? = not established, C = conditional. Each tensor named in a row has that row independently. A single negative null contraction defeats all four by continuity and the standard implications. The identity of the tested total in §§3–7 is $G$ by the field equation.

| Domain and tensor | Tests | Reason / limitation |
|---|---|---|
| Active small exponential cuts with stated signs, controlled mirror cut, two-null recipe and recovered box: $G$, $T^Q$ each | NNNN | negative total integral and nonnegative residual |
| Same cuts: $X$ | YYYN | metric pressure included; SEC counter-observer, not just null positivity |
| Exponential reconstructed scalar; mirror nondust block; [59] scalar sum on each valid patch | YYYN | positive potential / pressure test, suppress longitudinal focusing by boost |
| Exponential dust; mirror null square; [59] dust | YYYY | positive affine null flux; zero outside |
| §7.5 exponential lenses: $T_q$, $\mathcal T_q$, nonzero compensator each | NNNN | two-sided linear tail or integrated test; even when the shifted sum has positive average on one ray |
| Zero compensator; all vanishing tensors on flat exteriors | YYYY | equality |
| Full exponential, periodic mirror and displayed two-null continuations: $G,T^Q,X$ each | NNNN | retain violating ray; residual fails separately; no extrapolation of scalar matter |
| Other [16] proposals: $X$; $G,T^Q$ | C???; NNNN conditional | unverified general NEC and negative integral assumed in second entry |
| IV positive resonance: $X$; $G,T^Q$ | YYCC; NNNN | gap inequalities and screen pressure sum above; opposite plane null signs for last two |
| IV negative sign: $X$ | NNNN | plane obstruction or negative gap |
| Pure Euler endpoint: $X$; $G,T^Q$ | YYYY; NNNN | positive dust versus negative crossing |
| [48] under this local split: $T^Q$; $G,X$ | YYYY; NNNN | vanishing local term, negative total |
| Independent quantum state; individual interacting target components without a potential split; unconstructed global matter continuations | ???? | neither fixed nor implied by the model |

## 6. Primary comparisons and remaining scope

**S02b/.3, S11b.1–4/.2a–f, S10.9, v8E1, §§2, 7.4, 7.7.** I inspected the following passages, not just abstracts. They are not independent proofs of the pulse.

* [1, (1), Condition 1, pp. 2–3](https://arxiv.org/pdf/0705.3193) has a strict positive display and semiclassical self-consistency, well below Planck scales. [13, (83), p. 28](https://arxiv.org/pdf/2003.01815#page=28) uses the nonnegative, absolutely convergent version. Negative **finite** total is not an equality loophole; [4, (22)](https://arxiv.org/pdf/1002.4689) still requires the actual state plus classical source on the same geometry.
* [3, §III (28)–(35), (37)–(40)](https://arxiv.org/pdf/0910.5925): mixed weight $-4$ gives covariant $-2$, their barred curvature-square tensor has the opposite $H^{(3)}$ sign, the other is $H^{(1)}$, and $\gamma=-2\beta=1/(2880\pi^2)$. A Hessian can drop out after the affine boundary calculation, not from a pointwise law. On the Gaussian test the quartic $4ab_0/r_0^2$ survives in the linear profile after the transverse wave operator, and the subsequent second $v$ derivative changes sign at the two indicated events. [17, definitions 1.1–1.2, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803) uses oriented causally compatible conformal embedding and massless $-\Box+R/6$, inverse weight on each point leg versus weight three on test functions. Propagation and Hadamard structure do not fix the finite stress.
* [9, (2.2) n. 2, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232): positive signature, positive sphere curvature, **minus** Euler coefficient, Dirac multiplicity and vector scheme as in §5.1; the equatorial closed de Sitter example is not the lens. [2, (2.8)–(2.9), §I.C (1.10)–(1.12), Table I p. 52](https://arxiv.org/pdf/gr-qc/9602052) has printed $B_{ab}=H^{(1)}_{ab}$ and free finite terms; separate pure/mixed, unsmeared, long-wave and transverse smoothing assumptions. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) uses a trace variation with $+12\alpha$, not the Lorentzian action-to-source sign above.
* [5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) compares null-complete zero-null-curvature geometries and the bounded or one-sided conformal hypotheses, not residual NEC. The lens is incomplete and the full exponent lacks the upper bound; total null convergence fails. [6, II.A–C (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297) uses a causally isolated tubular neighborhood with **parallel-generated** geodesics, null convergence, curvature/transverse derivative hypotheses through order three and a minimally coupled Hadamard field. A negative line or the tilted family with different generators does not supply that uniform negative convergence theorem's hypotheses.
* I compared [10, p. 3730, §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), [14, p. 3314 around (26)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) and [15, p. 1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) for perturbative restrictions, removal of extra modes to retained order versus stability, and correction to an existing cosmological term. I did not rely on OCR signs for a quantitative identification. [11, preprint §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002#page=14) differentiates the radiation equation and explicitly divides by the scale velocity at (3.8), not at a turning point. [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411) uses a different fluid signature and positive gravity derivative in an FLRW effective focusing problem. None certifies the rapidly varying homogeneous geometric mode here.
* [30, §2.1 (2.9), (2.11), (2.16), (2.18)](https://arxiv.org/pdf/1702.05915) has contravariant forms; lower an index before the Lorentzian spectral arguments. [31, §4 (33)–(35)](https://arxiv.org/pdf/0812.4944) matches the endpoint after $r_E=U_E$, $u=v_E+2sr_E+2s^3/3$, linear profile $-4r_E$ and $2\lambda_{\rm Siklos}^2=1$, not an added cosmological source. [33, §2 (8), (11), (14)](https://arxiv.org/pdf/gr-qc/0404068) provides the flat rotating-plane comparison after $(x,u,v)\mapsto(r_c,-v_c,s/(2r_c))$, not a completeness or sign theorem for this cut. I checked [36, §§3.2, 6.2](https://github.com/benbromhead/alcubierre_metric/blob/c608b37020a47f4b010d6860a273367b4362dccb/research/papers/non-frw-anec-counterexamples.md) at SHA-256 prefix 4269cb3878d7 for the exponential direction and transport comparison only.
* [48, provisional (1)–(7), (13), (20), (A1)](https://www.alphaxiv.org/abs/2612.negative-energy-self-consistent-null-lines.pdf): fixed $NG_{\rm N}$ and a specified observer field, not all boosts or this fixed trace law. For inverse factor $f_W$ the Ricci form $2f_W''du^2/f_W$ has zero scalar and square-zero endomorphism. The affine conversion gives $-2\int(f_W')^2du$ with vanishing end term. One opposite direction is finite in the open rectangle; the toroidal case is not this chart. No certification of the proposed quantum states, provenance, completeness beyond those tests or priority.
* **S11a/.1, v3P4 — open.** No readable primary equations obtained for [7](https://doi.org/10.1103/PhysRevD.16.1712), [18](https://doi.org/10.1103/PhysRevD.20.1757), [19](https://doi.org/10.1103/PhysRevD.28.271), [20](https://doi.org/10.1103/PhysRevD.29.615), [21](https://doi.org/10.1016/0370-2693(80)90670-X) or the [published edition of 11](https://doi.org/10.1103/PhysRevD.47.1339). Landing pages, abstracts and metadata are **unchecked**, not evidence of absence of overlap. Obtain originals for equation, state, subtraction, branch and priority checks.

## 7. Formal, archival and editorial gates

**R1, R11c, v3C3/C4/P5, S08e/.8, S10e/.4/.5/.8, S12a–b — static checks pass; independent replay OPEN.** I retrieved anonymous immutable public [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) inputs. All nine files in each export were accessible. My digests of the seven listed files per project agree with the receipt map and checksum lists. Challenge and solution prefixes agree through line 260 across all four files. I did **not** execute any supplied script, proof or checker.

| SHA-256 | Full | Mirror |
|---|---|---|
| Challenge.lean | 7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242 | 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 |
| src/Main.lean | af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907 | b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b |
| receipts.json | 449f6d8569918a32f5aa4255d67490e2fa48e3bf3acde2108951f72e7e62b333 | c021c805e6abe0c56852969e7f8e6f2fc851e28f6c33f8dcdd6c853ba182fbbd |
| comparator.json | 1c14e6f7ca8742a2e3688078fadfe08c7d2bc61ffbac2760944f45054d88d08e | 170f1c205f4ca6cbec479cd7e13b62006e3c4f079ea75bd1c12cb28b891554d9 |

* [Full specification](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/Challenge.lean#L19-L273), lines 19–64: connection, partial derivatives, $H^{(1)},H^{(3)}$ and both negative source signs. Lines 104–134: locally AC on compact intervals, strict timelike a.e., endpoints anywhere on the image, nonvanishing affine null tangent on the real line. Lines 158–191: Lorentz congruence, smoothness, inverse time sign, separate full equation, integrability of the **total** before sign. Lines 199–221: global conformal pullback, not onto all flat space; symmetric smooth conserved total and residual, all-null residual inequality. Lines 228–260: **nonzero real eigenvectors**, not complex pairs, frame norms or Jordan bounds; strict forward clock derivative a.e., endpoint tests at both ends. Auxiliary homogeneous definitions are not added hypotheses. The final quantified root on lines 271–273 is a specification with a proof hole, not the comparator solution. One witness per triple, not one metric for all tolerances.
* [Full solution, 4509–4572](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/src/Main.lean#L4509-L4572) uses $k=-a$, $b/k>3/4$, $c>0$. [Mirror statement](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror/Challenge.lean#L271-L273) and [solution](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror/src/Main.lean#L4435-L4519) use $a>0,b<-3a/2,c>0$, scale $a\sigma^2$. Main 1131–1143, 2126–2134, 2614–2633, 2740 and 2952–2959 give the angular safeguard $400d_{\rm mir}\sin^2\theta\le(2d_{\rm mir}-3)\cos^2\theta$ and $1-q\cosh x$ map with plateau $1/2$. Neither root covers the sharp constants, additional energy tests, actual quantum fields, relative or incident jets, width and extension results, classification, offsets, journal claims or this report's calculations.
* Toolchain leanprover/lean4:v4.35.0. Lake's requested Mathlib commit equals the manifest resolved revision and recorded HEAD 56a005855ea17e0b0958f73ec801ae140b0a1679; the manifest inputRev tag v4.35.0 versus Lake commit warning still matters. I compared the other eight resolved commits to the [pinned upstream manifest](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607 (prefixes). This does not inspect historical package working trees.
* **R11v10E1 — record correction, not a manuscript error.** [60, line 24](../../logs/20270101T100003Z.md#L24) calls the manifests identical and assigns the full hash to both. Replace with “same nine resolved packages, different root names and file hashes.” I get full a5f87977c774feb8ba529c15b69a5045ea771ea0284ecabd5ba6ffabf74bb9ec and mirror 05e9af3bd5650040c411ece83da43049d65e0e55875f4f42fcfa9a22f728636b. Parsed objects differ only at name (anec_wgh_full versus anec_wgh_mirror). §8 correctly limits the equality.
* Comparator selects **only** MasterConjecture.wgh_full or MasterConjecture.wgh_mirror respectively, nanoda enabled, allowed propext, Classical.choice, Quot.sound. Receipts report plain/paranoid 139/140 and 374/376 accepted/0, nanoda and lean-default, with leanchecker-paranoid, lean4lean, con-leche and con-ron additionally in paranoid. The unsigned historical runs remain **internal-only, not replayable as recorded environments** from these files alone: no complete checker binaries/build provenance, package-tree evidence, raw logs or full intermediate chronology. Before relying on them, independently rebuild both exact targets in both modes with resolved package heads logged, reconcile the warning, check axioms, comparison output and the semantic bridge to the geometric definitions. Public inputs permit an attempt; I did not authenticate the records or reprove the scripts.
* **v7E4, v8E2, R11v9E1, S12a.** I queried the public [path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/small-curvature.md) and hashed immutable manuscript texts. In order, commit:SHA-256 prefixes are 09bb91e9:07679616 → fdf8f323:26d03a1e → 1fa871da:e71d079a → b61cee2e:9ec42c65 → b379879e:ba5c5f3b → 1520b905:4b04cd0f → d1e9625b:852acfa7 → d7af7017:9cdd61fd → [70115021:e855eae7](https://github.com/benbromhead/alcubierre_metric/tree/70115021407ca2fe25ea69b602308cf72bdfece2), whose parent 30e801a9 carries v8. Recorded December 12 UTC finishes 04:21/04:27 precede v1 and public full backfill 8c403a4e at 09:11, then intermediate v2; December 13 mirror finishes 05:59/06:07 precede e867c769 at 07:27. Each public proof history examined gave a single export; timestamps are not authenticated creation times. V8's missing physics role is not supplied retroactively. I matched public v9 reports 15/16 (10038b73ea89, db704a76d157) to the actual predecessors. **Pass through v9**, not public evidence for local v10. Repeat immutable transition and both report checks after publication.
* **R11v9M2 — arithmetic pass; R11v10M1 minor typesetting, lines 573, 1003.** The two bracket-times-parenthesis products now contain no accidental inline links. My Bun Markdown check found no href for either, but a non-math pass consumed the backslash of the thin space, displaying a comma. For renderer independence use an explicit multiplication dot between the factors or verify the actual math-aware publication path. No installed independent TeX/KaTeX/MathJax renderer here; final visual check **open**. This is not evidence that a math-aware renderer fails.
* **R6** N/A, no hemisphere. **R7, S08d/.3, S10a/.2:** technical support for R24, not a second homogeneous classification; R23 and the radial problem remain separate. Pin changed comparisons (R24v8E4–6). No sibling approval. **R9, S10c/.3/.10:** local mathematical physics, not propulsion or a reproducible discovery-pipeline claim. The revised abstract gives scope and quantitative regimes. Other draft-specific actions remain with their owners.
* **R8, S12c — HOLD.** This report supplies one same-digest correctness calculation only. Require independent same-byte physical assessment, a human QFT-on-curved-spacetime specialist on subtraction, state, fluctuations, dynamical consistency, order reduction and prior work, source gaps resolved and independent replay. No external submission or sign-off.

## 8. Independent runnable calculation

I wrote this from the connection and profile definitions in isolated eval. No supplied code executed. Save this single block as review.js in an empty directory and run **bun review.js** (Bun 1.5.0 here, no imports). Equivalently evaluate the block as a fresh function body, as I did with console output captured. Integer polynomial tests are exact; a failed identity throws. In the tensor portion G is twelve times Einstein, A and B multiply the two couplings in twelve times the residual after extracting one $U$. Truncation after order two occurs only for profile substitution, not the band. The band norm lines are upper bounds in the units indicated above. For the historical check the last ten integers are Bernstein lower floors for $2^i\pm j_i$. The tilt run uses a $10^{-60}$ fixed-point grid, periodic 3072-node sum, cutoff 96, degree 48 after division by 128 and seven squarings. The displayed analytic integration estimate uses the line-834 disc majorant with 18 derivatives and $2\zeta(18)<4$ in the periodic Fourier tail, $\pi>3$. It bounds integration error only; this is an independent numerical cross-check, not a certified rounding enclosure. The benchmark sums and final event/limiting values use floating point, not proved extrema. The last six numbers before the Bernstein line are the mirror floor deficit, second incident derivative, fold position magnitude, scaled offset magnitude, shift coefficient and scaled wave.

```javascript
// Bun, no imports. Sparse integer polynomials; variable names contain no spaces.
let degree=Infinity;
const V=x=>x instanceof Map?x:new Map([typeof x==='string'?[x,1n]:['',BigInt(x)]]);
function put(p,k,v){let n=(p.get(k)||0n)+v;if(n)p.set(k,n);else p.delete(k)}
function S(...args){let p=new Map;for(let a of args)for(let [k,v] of V(a))put(p,k,v);return p}
const vars=k=>k?k.split(' '):[], count=(k,t)=>vars(k).filter(x=>x===t).length;
function M(...args){let p=V(1);for(let a of args){let r=new Map;for(let [i,b] of p)for(let [j,c] of V(a)){
 if(degree<Infinity&&count(i,'t')+count(j,'t')>degree)continue;
 put(r,[...vars(i),...vars(j)].sort().join(' '),b*c)}p=r}return p}
const sq=x=>M(x,x), neg=x=>M(-1,x);
function act(p,f,d=false){let r=new Map;for(let [k,v] of V(p)){let a=vars(k);
 if(d)for(let i=0;i<a.length;i++)r=S(r,M(v,...a.slice(0,i),f(a[i]),...a.slice(i+1)));
 else r=S(r,M(v,...a.map(f)))}return r}
function eq(a,b=0){let r=S(a,neg(b));if(r.size)throw Error(String([...r].slice(0,8)))}
const I=[0,1,2,3], all=f=>S(...I.map(f)), mat=f=>I.map(i=>I.map(j=>f(i,j))),
 dual=[1,0,2,3],sg=[-1,-1,1,1], eta=(i,j)=>dual[i]===j?sg[i]:0,
 tr=A=>all(i=>M(sg[i],A[i][dual[i]])),w=i=>'w'+i,
 diff=(p,i)=>i===3?V(0):act(p,x=>'w'+[...x.slice(1),i].sort().join(''),true),
 conn=I.map(k=>mat((i,j)=>S(M(+(k===i),w(j)),M(+(k===j),w(i)),M(-eta(i,j)*sg[k],w(dual[k]))))),
 Gm=(k,i,j)=>act(conn[k][i][j],x=>x==='w3'?0:x);
// Christoffel contraction; y-independent, arbitrary s,u,x. R=U*r, U=exp(-2w).
const R=mat((i,j)=>all(k=>S(diff(Gm(k,i,j),k),neg(diff(Gm(k,i,k),j)),
 all(l=>S(M(Gm(k,k,l),Gm(l,i,j)),M(-1,Gm(k,j,l),Gm(l,i,k))))))),r=tr(R),
 E=(p,i)=>S(diff(p,i),M(-2,i===3?0:w(i),p)),
 H=mat((i,j)=>S(E(E(r,i),j),neg(all(k=>M(Gm(k,i,j),E(r,k)))))),
 Q=mat((i,j)=>all(k=>M(sg[k],R[i][k],R[dual[k]][j]))),T=tr(H),Q0=tr(Q),
 G=mat((i,j)=>S(M(12,R[i][j]),M(-6*eta(i,j),r))),
 A=mat((i,j)=>S(M(4,H[i][j]),M(-4*eta(i,j),T),M(eta(i,j),r,r),M(-4,r,R[i][j]))),
 B=mat((i,j)=>S(M(12,Q[i][j]),M(-8,r,R[i][j]),M(eta(i,j),S(M(3,r,r),M(-6,Q0)))));
for(let X of [G,A,B])for(let j of I)eq(all(i=>{let l=dual[i];return M(sg[i],S((X===G?diff:E)(X[i][j],l),
 neg(all(k=>S(M(Gm(k,l,i),X[k][j]),M(Gm(k,l,j),X[i][k]))))))}));
console.log('div G, H1, H3: 12 identities');
// 12 times residual = G+U*(a*A+b*B). The two corrections have no constant term.
function check(jet,a,b,target,reduce=x=>x){const sub=x=>{let k=[...x.slice(1)];return jet(...[0,1,2].map(i=>k.filter(t=>+t===i).length))};
 let U=S(1,M(-2,jet(0,0,0)));for(let i of I)for(let j of I){let at=X=>act(X[i][j],sub);
 eq(reduce(S(at(G),M(U,S(M(a,at(A)),M(b,at(B)))),M(-12,target[i][j]))))}}
degree=2;
const Z=M(8,'t'),c='c',q='q',P='P',L='L',tt=sq(q),ang={c:neg(q),q:c},
 zc=M(Z,c),mirror=S(zc,M(-216,'t','t'),M(-32,'t','t',c,c)),
 rep=(p,n,f)=>{while(n--)p=act(p,x=>f[x]||0,true);return p},
 jetM=(i,j,k)=>j?0:rep(rep(mirror,i,{t:M('t',P),P:L}),k,ang),
 Y=S(-9,M(18,tt)),D=M(18,c,q,P),X=S(M(S(1,M(18,tt)),P,P),M(14,tt,L));
const ss=S(M(64,X),M(-32,L)),
 targetM=mat((i,j)=>M('t','t',[[ss,M(-64,Y),M(64,D),0],[M(-64,Y),0,0,0],[M(64,D),0,-192,0],[0,0,0,M(64,Y)]][i][j]));
function unit(p){let out=V(0);for(let [k,v] of p){let a=vars(k).filter(x=>x!==c),n=count(k,c);out=S(out,M(v,...a,...Array(n>>1).fill(S(1,neg(tt))),n%2?c:1))}return out}
check(jetM,1,-2,targetM,unit);console.log('mirror: 16 identities, z = 8t');
// Unboosted axis, eps=8t. Arbitrary beta=b and K, scale=-3-2b(K+a).
for(let a of [1,-1]){
 const K='K',b='b',C='C',F='F',f='f0',h='f1',l='f2',k2=sq(K),ka=S(K,a),scale=S(-3,M(-2,b,ka));
 const der=(p,n=1)=>{while(n--)p=act(p,x=>x[0]==='f'?'f'+(+x.slice(1)+1):0,true);return p},
 p=M(-64,C,f,f),q=M(-64,F,S(sq(f),sq(h))),phi=S(M(-64*a,K,f,l),M(64,S(M(b,ka),-1),h,h),M(-32,scale,f,f));
 function jet(i,j,k){if(k%2||j>2)return 0;
  const o=(-a)**(k/2),linear=j===2?0:j?M(-4*o,K,f):M(o,S(8,M(4*a*k,K)),h),
  quad=k?(k===2&&!j?q:0):j===2?p:j?M(2*a,der(p)):S(phi,M(-a,q),M(4,der(p,2)));
  return der(S(M('t',linear),M('t','t',quad)),i)}
 let yy=S(M(2,q),M(192,K,f,l),M(64,S(-7*a,M(2,b)),h,h),M(S(2*a,neg(b)),S(k2,M(2,ka,ka)),64,h,h)),
 su=S(M(64,S(M(5,K),M(a,k2)),f,l),M(64,S(M(2,K),M(a,k2),M(-1,b,K,S(K,2*a))),h,h),neg(yy)),
 xx=S(yy,M(-2,q),M(64,S(M(4,K),M(2*a,k2)),f,l),M(256,K,ka,S(b,-a),h,h)),
 uu=S(M(-2,p),M(-160,k2,f,f)),ss=M(128,scale,S(sq(l),sq(h),M(f,l)));
 check(jet,a,b,mat((i,j)=>M('t','t',[[ss,su,0,0],[su,uu,0,0],[0,0,xx,0],[0,0,0,yy]][i][j])));
 console.log('a =',a,'two-null: 16 polynomial identities');}
// Finite scalar band. Here t=xi, T=tau_f, |u|<=1. Integer polynomials, no truncation.
degree=Infinity;
const s='s',u='u',t='t',T0='T',g=M(-2,s,T0,T0),ds=p=>act(p,x=>({s:1,T:M(2,s,T0,T0),t:M(t,g)})[x]||0,true),du=p=>act(p,x=>+(x===u),true),
 a0=M(8,ds(t)),a1=M(12,u,t),p8=M(-80218,t,t),q8=M(-80520,S(sq(t),sq(ds(t)))),
 W8=S(a0,a1,M(24,t,ds(ds(t))),M(-24,sq(ds(t))),M(-4,t,t),M(-40109,t,t,u,u),neg(q8),M(4,ds(ds(p8))),M(2,u,ds(p8))),
 X8=S(M(2,a0),neg(a1),q8),X48=S(M(-5,a0),a1),ws=ds(W8),wu=du(W8),
 B64=S(M(8,X8),M(-16,ds(wu)),M(-2,ws,wu)),
 Bxx64=S(M(8,X48),M(-16,ds(du(X8))),M(2,X8,X8),M(-2,ds(X8),wu),M(-2,du(X8),ws)),
 W256=S(M(4,S(Bxx64,M(-2,ds(du(B64))),B64)),M(ws,du(B64)),M(wu,ds(B64)));
function remove(p,k){let out=new Map;for(let [j,v] of p){if(count(j,t)<k)throw Error('low degree');let a=vars(j);for(let i=0;i<k;i++)a.splice(a.indexOf(t),1);put(out,a.join(' '),v)}return out}
const n64=remove(B64,1),error=S(n64,M(64,g),M(96,u)),wave=remove(W256,2);
// ceil bound times 10^45 for error with t>=0, epsilon<=10^-45:
// t^j T^k <= 10^(-45j) (3k/(8j))^k for k>0, j>=1.
const pow=(x,n)=>BigInt(x)**BigInt(n),abs=v=>v<0?-v:v;
function norm(p){let sum=0n;for(let [m,v] of p){let j=count(m,t),k=count(m,T0);if(!j)throw Error('constant');let d=64n*pow(8*j,k)*pow(10,45*(j-1));sum+=(abs(v)*pow(3*k,k)+d-1n)/d}return sum}
console.log('band times 1e45:',[error,ds(error),du(error)].map(norm).join(' '));
const L0=act(wave,x=>x===t?0:x);
// Evaluate leading wave at u=-2g/3, clearing denominator by 9.
let on=V(0);for(let [m,v] of L0){let j=count(m,u);if(j>2)throw Error('degree');on=S(on,M(v,pow(3,2-j),...vars(m).map(x=>x===u?M(-2,g):x)))}
eq(on,M(256,3,S(M(-9,ds(g)),M(-110332,g,g),-30195)));
const box=p=>[...p].reduce((a,[m,v])=>a+abs(v)*pow(2,count(m,T0)+count(m,u)),0n);
console.log('wave numerator 256: derivative, tail',String(box(du(L0))),String(box(remove(S(wave,neg(L0)),1))));
const atOrigin=p=>act(p,x=>+(x===T0));
console.log('B/xi^2 at s=u=0:',String(atOrigin(remove(error,1)).get('')/64n));
{
// Separate checks: complex-disc periodic rule for tilt. Fixed point, 60 decimals.
const Qf=10n**60n,r=(n,d=1)=>BigInt(n)*Qf/BigInt(d),mul=(a,b)=>a*b/Qf,div=(a,b)=>a*Qf/b;
function em(x){let y=Qf;for(let k=48n;k;k--)y=Qf-mul(x,y)/(128n*k);for(let k=0;k<7;k++)y=mul(y,y);return y}
const ratio=r(31,6)-r(1,10000),gamma=r(1,8)+ratio/6n,N=3072n;
for(let v of [0n,r(3,25)]){let J=0n,K=0n;
 for(let i=1n;i<N;i++){
  let z=2n*i-N,y=r(N*N,N*N-z*z);if(y>=r(96))continue;
  let s=r(z,N),F=em(y+r(46,25)-mul(v,s))/1250n,h=mul(gamma,F),
  a=mul(F,Qf+2n*h),b=mul(F,Qf+4n*h),U=em(2n*mul(F,Qf+h)),
  H=mul(U,div(Qf+8n*h,Qf+2n*h)-b-3n*mul(a,a)),p=v-2n*mul(s,mul(y,y)),
  base=-4n*div(mul(U,mul(mul(a,a),mul(p,p))),Qf+mul(v,v));
  K+=2n*mul(H,base);J+=mul(base,Qf+2n*mul(Qf-9n*ratio/31n,H));
 }
 console.log('tilt x1e35',String(2n*J/(N*10n**25n)),String(2n*K/(N*10n**25n)));
 if(v)console.log('least',Array.from({length:6},(_,i)=>String(1n-BigInt(80-5*i)*ratio*K/(62n*Qf*J))).join(' '));
}
let fac=1;for(let k=1;k<=18;k++)fac*=k;
console.log('integration error', (8*.001*2**18*fac*(33/2.7)**22/9216**18).toExponential(4));
const {exp,E}=Math;
for(let d of [1,31/9]){let g=1/8+d/6,lo=0,hi=.002;
 function data(f){let a=f+2*g*f*f,b=2*a-f,U=exp(-f-a);return [6*U*(b+a*a),3*d*U*b,U*a*a]}
 for(let j=0;j<60;j++){let m=(lo+hi)/2,[x,y]=data(m);if(Math.max(x,y)<.01)lo=m;else hi=m}
 let e=lo*E/2,I=0;for(let j=1;j<4096;j++){let s=j/4096,h=1/(1-s*s);I-=data(e*exp(-h))[2]*(2*s*h*h)**2/1024}
 console.log([e,1-data(lo)[0]/3,I].map(x=>x.toPrecision(10)).join(' '))}
let zm=1e-18/E,inv=12800,V0=exp(-2*zm+31*zm**2/4),sm=Math.sqrt((Math.sqrt(7)-2)/3),ym=1/(1-sm**2),fm=exp(-ym),vm=Math.sqrt(3/(8*10027.25**2*sm*ym**2*fm**3));
console.log([2*zm*(1-zm)*V0,32*(inv*V0)**4*(12*zm+6*(-2*zm+15.5*zm**2)**2),sm,vm,3/(2*10027.25*fm),9*fm**2*vm**2/2].map(x=>x.toPrecision(10)).join(' '));
}
{
// Historical Bernstein controls; use t=s^2 first, then t=s for envelope jets.
const h=S(1,M(-1,'t')),h4=M(h,h,h,h),m2=S(M(6,'t','t'),-2),m1=M(4,'t'),
 p=S(M(40,S(sq(m2),M(h4,S(m1,m2)))),-1),q=S(M(-6,m2),M(-12,m1),-1),
 b=S(M(20,h4),M(620,m1),M(-480,m2),9);
function bin(n,k){let a=1n;for(let j=1;j<=k;j++)a=a*BigInt(n-j+1)/BigInt(j);return a}
function floorControl(p,n){let m;for(let i=0;i<32;i++)for(let k=0;k<=n;k++){
 let r=0n;for(let [x,v] of p){let l=count(x,'t');if(l>n)throw Error('degree');for(let j=0;j<=Math.min(l,k);j++)r+=v*bin(l,j)*bin(k,j)*pow(i,l-j)*pow(32,n-l)*(6227020800n/bin(n,j))}
 if(m===undefined||r<m)m=r}
 let d=6227020800n*pow(32,n);return m/d-(m<0n&&m%d?1n:0n)}
let v=[floorControl(p,6),floorControl(S(M(59099,p),M(-100,sq(q))),6),floorControl(b,4)];
let je=V(1);for(let i=0;i<=4;i++){
 v.push(floorControl(S(2**i,je),3*i),floorControl(S(2**i,neg(je)),3*i));let h=S(1,M(-1,'t','t'));
 je=S(M(h,h,act(je,()=>1,true)),M('t',S(M(4*i,h),-2),je))}
console.log('historical floors:',v.join(' '));
}
```

**Observed output** (isolated JavaScript eval, Bun 1.5.0):

```text
div G, H1, H3: 12 identities
mirror: 16 identities, z = 8t
a = 1 two-null: 16 polynomial identities
a = -1 two-null: 16 polynomial identities
band times 1e45: 4104102 328602882 45132
wave numerator 256: derivative, tail 82114048 8065798126203871963674112
B/xi^2 at s=u=0: -170495
tilt x1e35 -376572613480881860155 -5289984822466095975385281282
tilt x1e35 374592979385837411830 -5259582023878717989710594335
least 93603467 87753251 81903034 76052817 70202601 64352384
integration error 4.8251e-29
0.002264616961 0.9966666667 -0.000004199886233
0.001314291758 0.9980626445 -0.000001415242232
7.357588823e-19 3.792072405 0.4639508994 0.0004758343215 0.0005349674401 7.966878130e-8
historical floors: 1 23643 569 2 0 0 2 2 0 0 6 4 0
```
