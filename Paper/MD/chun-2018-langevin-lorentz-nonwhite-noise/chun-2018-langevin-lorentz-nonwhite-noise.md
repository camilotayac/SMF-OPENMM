---
pdf_source: 'chun-2018-langevin-lorentz-nonwhite-noise.pdf'
converted_at: '2026-12-24T05:19:10.418911'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 235.78
---



---
> 📄 **Página 1**
---

# Emergence of Nonwhite Noise in Langevin Dynamics with Magnetic Lorentz Force

Hyun-Myung Chun,<sup>1</sup> Xavier Durang,<sup>1</sup> and Jae Dong Noh<sup>1,</sup> <sup>2</sup>

<sup>1</sup>Department of Physics, University of Seoul, Seoul 02504, Korea

<sup>2</sup>School of Physics, Korea Institute for Advanced Study, Seoul 02455, Korea (Dated: August 4, 2018)

We investigate the low mass limit of Langevin dynamics for a charged Brownian particle driven by the magnetic Lorentz force. In the low mass limit, velocity variables relaxing quickly are coarsegrained out to yield efective dynamics for position variables. Without Lorentz force, the low mass limit is equivalent to the high friction limit. Both cases share the same Langevin equation that is obtained by setting the mass to zero in the original Langevin equation. The equivalence breaks down in the presence of the Lorentz force. The low mass limit turns out to be singular. The system in the low mass limit is diferent from the system with zero mass. The low mass limit is also diferent from the large friction limit. We derive the efective equations of motion in the low mass limit. The resulting stochastic diferential equation involves a nonwhite noise whose correlation matrix has antisymmetric components. We demonstrate the importance of the nonwhite noise by investigating the heat dissipation by the Brownian particle.

arXiv:1710.04676v1 [cond-mat.stat-mech] 12 Oct 2017

PACS numbers: 05.40.-a,05,10.Gg,02.50.-r

Recently, dynamics of Brownian particles driven by velocity-dependent forces attracts growing interests. The magnetic Lorentz force is the representative example of the velocity-dependent force [1–13]. It can be realized in experimental systems. In the superionic conductor, $\mathrm { e . g . , A g I , A g ^ { + } }$ ions difuse over the I<sup>−</sup> ions background. The Lorentz force can be applied to the ${ \mathrm { A g } } ^ { + }$ ions with the external magnetic field [14, 15]. The active matters are modeled with velocity-dependent forces. Such phenomenological forces are adopted in order to study collective phenomena of active matters [16–22]. In stochastic thermodynamics, theoretical works focus on the extension of the entropy production, fluctuation theorems, fluctuation-dissipation relations, and the detailed balance to thermal systems driven by velocity-dependent forces [23–27]. In this paper, we investigate the low mass limit and the large friction limit of Langevin dynamics for a charged Brownian particle under the uniform external magnetic field. The magnetic Lorentz force is one of the fundamental forces. We will show that a nonwhite noise emerges in the low mass limit in the presence of the magnetic Lorentz force.

In experimental situations, the damping force usually dominates the other forces [34, 35]. Then, the velocity relaxes quickly in a time scale $\tau _ { r } = m / \gamma$ , and the inertia term mv˙ becomes negligible for $t \gg \tau _ { r }$ . The efective equations of motion in the limit are obtained in the following way: (i) One considers the Fokker-Planck (FP) equation for the probability distribution $P _ { t } ( \pmb { x } , \pmb { v } )$ corresponding to the Langevin equation (1). (ii) One then performs the \$1 / \gamma$ expansion to derive the efective FP equation for the coarse-grained probability distribution $\begin{array} { r } { Q _ { t } ( { \pmb x } ) \equiv \int d { \pmb v } P _ { t } ( { \pmb x } , { \pmb v } ) } \end{array}$ . The expansion can be done systematically by using the Brinkman expansion [29, 36] or the projection operator method [30]. (iii) The FP equation is transformed back to the Langevin equation. The resulting overdamped Langevin equation reads

$$
\gamma \dot { { \pmb x } } ( t ) = { \pmb f } ( { \pmb x } ( t ) ) + { \pmb \xi } ( t ) .\tag{2}
$$

It has the same form as that obtained by setting $m = 0$ in (1). Namely, the systems in the large friction limit, in the low mass limit, and with zero mass are equivalent to each other. They all share the same Langevin equation (2). The overdamped limit of the Langevin equation with multiplicative noises was also studied [37–43].

Without velocity-dependent forces, dynamics of a Brownian particle is described by the Langevin equation for its position x and velocity v:

$$
\begin{array} { c } { { \dot { \pmb { x } } ( t ) = \pmb { v } ( t ) , } } \\ { { m \dot { \pmb { v } } ( t ) = \pmb { f } ( \pmb { x } ( t ) ) - \gamma \pmb { v } ( t ) + \pmb { \xi } ( t ) , } } \end{array}\tag{1}
$$

The large friction limit and the low mass limit of Langevin dynamics has not been studied thoroughly in the presence of velocity-dependent forces. Some literatures study the large friction dynamics of Lorentz force systems by setting m to zero [2, 10–13]. We raise the question whether the equivalence between the low mass limit, the large friction limit, and the zero mass case is still valid in the presence of the magnetic Lorentz force, one of the simplest examples of velocity-dependent forces. We will derive the stochastic diferential equation for the motion in the low mass limit. It turns out that the low mass limit is singular. Dynamics in the low mass limit is diferent from that with zero mass and from that in the large friction limit. We discover that a nonwhite noise emerges in the low mass limit. The nonwhite noise has an intriguing correlation property which has not been studied before. Our work will open up an unexplored avenue in the study of stochastic diferential equations. It may also have an impact on experimental systems such as the superionic conduction mentioned earlier.

where f(x) is an external force, γ is a friction coeficient, and ξ(t) is the Gaussian white noise satisfying $\langle \xi _ { i } ( t ) \rangle = 0$ and $\langle \xi _ { i } ( t ) \xi _ { j } ( s ) \rangle = 2 \gamma T \delta _ { i j } \delta ( t - s )$ with the temperature T of the environment. We set the Boltzmann constant to unity. Since the last century, the Langevin equation has served as a framework for the study of equilibrium and nonequilibrium dynamics of thermal systems [28–31]. It also plays a crucial role in the recent development of stochastic thermodynamics, the statistical physics theory at the level of microscopic stochastic trajectories [32, 33].



---
> 📄 **Página 2**
---

Suppose that the magnetic field is directed to the z direction, $\boldsymbol { B } = B _ { 0 } \boldsymbol { \hat { z } }$ . The Lorentz force does not have the z component. Thus, we focus on the two dimensional motion of the Brownian particle. The position and the velocity are denoted by the column vectors ${ \pmb x } = ( x _ { 1 } , x _ { 2 } ) ^ { T }$ and $\pmb { v } = ( v _ { 1 } , v _ { 2 } ) ^ { T }$ , where the superscript <sup>T</sup> stands for the transpose. The Langevin equation becomes ${ \dot { \mathbf { x } } } = v$ and

$$
m { \dot { \pmb v } } ( t ) = { \pmb f } ( { \pmb x } ( t ) ) - { \sf G } { \pmb v } ( t ) + { \pmb \xi } ( t ) ,\tag{3}
$$

where the \$2 \times 2$ matrix G is defined as

$$
\mathsf { G } = \left( \begin{array} { l l } { \gamma } & { - B } \\ { B } & { \gamma } \end{array} \right)\tag{4}
$$

with $\begin{array} { r l r } { B } & { { } = } & { q B _ { 0 } } \end{array}$ The external force $\begin{array} { r l } { \pmb { f } ( \pmb { x } ) } & { { } = } \end{array}$ $( f _ { 1 } ( { \pmb x } ) , f _ { 2 } ( { \pmb x } ) ) ^ { T }$ and the white noise ${ \pmb \xi } ( t ) = ( \xi _ { 1 } ( t ) , \dot { \xi } _ { 2 } ( t ) ) ^ { T }$ are also denoted by the two dimensional column vectors.

The equations of motion in the low mass limit may be obtained indirectly by using the FP equation representation. This method works well for systems without velocity-dependent force [29]. The probability distribution $P _ { t } ( v , x )$ satisfies the FP or Kramer equation

$$
\partial _ { t } P _ { t } ( { \bf x } , { \pmb v } ) = \left( L _ { r e v } + L _ { i r r } \right) P _ { t } ( { \bf x } , { \pmb v } ) ,\tag{5}
$$

where $L _ { r e v } \ \left( L _ { i r r } \right)$ is the reversible (irreversible) part of the time evolution operator. They are given by

$$
\begin{array} { l } { { \displaystyle { \cal L } _ { r e v } = - \pmb { v } \cdot \pmb { \nabla } _ { \pmb { x } } - \frac { \pmb f } { m } \cdot \pmb { \nabla } _ { \pmb { v } } - \frac { q } { m } \pmb { \nabla } _ { \pmb { v } } \cdot ( \pmb { v } \times \pmb { B } ) } } \\ { { \displaystyle { \cal L } _ { i r r } = \frac { \gamma } { m } \pmb { \nabla } _ { \pmb { v } } \cdot \left( \pmb { v } + \frac { T } { m } \pmb { \nabla } _ { \pmb { v } } \right) \ . } } \end{array}\tag{6}
$$

We use the shorthand notation $\partial _ { \alpha }$ for the partial derivative with respective to a variable α. When one takes the cross product, a two-dimensional vector should be regarded as a three-dimensional one with null z component.

Following the standard procedure [29], we first rewrite (5) in terms of $\bar { P } _ { t } ( { \pmb x } , { \pmb v } ) = [ \psi _ { 0 } ( v _ { 1 } ) \psi _ { 0 } ( v _ { 2 } ) ] ^ { - 1 } P _ { t } ( { \pmb x } , { \pmb v } )$ and $\bar { L } _ { r e v , i r r } = [ \psi _ { 0 } ( v _ { 1 } ) \psi _ { 0 } ( v _ { 2 } ) ] ^ { - \bar { 1 } } L _ { r e v , i r r } [ \psi _ { 0 } ( v _ { 1 } ) \psi _ { 0 } ( v _ { 2 } ) ] ^ { 1 }$ with $\begin{array} { l } { \psi _ { 0 } ( v ) } & { \equiv \ ( 2 \pi T / m ) ^ { - 1 / 4 } e ^ { - m v ^ { 2 } / ( 4 T ) } } \end{array}$ Then, the transformed distribution is expanded as

$$
\bar { P } _ { t } ( { \pmb x } , { \pmb v } ) = \sum _ { n _ { 1 } , n _ { 2 } = 0 } ^ { \infty } c _ { n _ { 1 } , n _ { 2 } } ( { \pmb x } , t ) \psi _ { n _ { 1 } } ( v _ { 1 } ) \psi _ { n _ { 2 } } ( v _ { 2 } )\tag{7}
$$

in terms of the orthonormal basis functions $\psi _ { n } ( v ) \equiv$ $\begin{array} { r } { \left( - \sqrt { \frac { T } { m } } \partial _ { v } + \frac { 1 } { 2 } \sqrt { \frac { m } { T } } v _ { i } \right) ^ { n } \psi _ { 0 } ( v ) / \sqrt { n ! } . } \end{array}$ The FP equation yields the coupled diferential equations for the coefficients $\left\{ c _ { n _ { 1 } , n _ { 2 } } \right\}$ , called the Brinkman’s hierarchy [29]. Among all the coeficients, $c _ { 0 , 0 } ( \pmb { x } , t )$ is the most important one since it is equal to the marginal distribution $\begin{array} { r } { Q _ { t } ( { \pmb x } ) = \int d { \pmb v } P _ { t } ( { \pmb x } , { \pmb v } ) } \end{array}$ . Orthonormality of $\{ \psi _ { n } ( v ) \}$ ensures the equality $c _ { 0 , 0 } ( { \pmb x } , t ) = Q _ { t } ( { \pmb x } )$ . In the low mass limit, the hierarchy is closed within the set of three coeficients $\{ c _ { 0 , 0 } , c _ { 1 , 0 } , c _ { 0 , 1 } \}$ Introducing the notation ${ \pmb { c } } = ( c _ { 1 , 0 } , c _ { 0 , 1 } ) ^ { T }$ , it becomes $\partial _ { t } c _ { 0 , 0 } = - \nabla _ { x } \cdot \left( \sqrt { \frac { T } { m } } c \right)$ and $\begin{array} { r } { \sqrt { \frac { T } { m } } c = \mathsf { G } ^ { - 1 } ( \pmb { f } - T \pmb { \nabla } _ { \pmb { x } } ) c _ { 0 , 0 } + O ( m ) } \end{array}$ . Combining these equations, we obtain the efective FP equation

$$
\partial _ { t } Q _ { t } ( { \pmb x } ) = - { \pmb \nabla } _ { \pmb x } \cdot { \pmb J }\tag{8}
$$

with the probability current

$$
\pmb { J } = \left[ \mathsf { G } ^ { - 1 } \pmb { f } ( \pmb { x } ) - T \mathsf { G } ^ { - 1 } \pmb { \nabla } _ { \pmb { x } } \right] \mathsf { Q } _ { t } ( \pmb { x } ) \ .\tag{9}
$$

The first term represents the drift current and the second term the difusion current. Details of the derivation are presented elsewhere [44].

The difusion current has an abnormal form. For the Langevin system, the difusion current is given by the product of a symmetric difusion matrix and the gradient of the probability distribution [29–31]. By contrast, the matrix $G ^ { - 1 }$ has antisymmetric components $\left( \mathsf { G } ^ { - 1 } \right) _ { 1 2 } \ =$ $- ( \mathsf { G } ^ { - 1 } ) _ { 2 1 }$ . Such a difusion current cannot be realized by any Langevin system. As a remedy, one may replace the probability current J with $\pmb { J } _ { s } = \mathsf { G } ^ { - 1 } \pmb { f } - T \mathsf { G } _ { s } ^ { - 1 } \bar { \pmb { \nabla } } _ { \pmb { x } } Q$ using the symmetrized matrix $\mathsf { G } _ { s } ^ { - 1 } \equiv [ \mathsf { G } ^ { - 1 } + ( \mathsf { G } ^ { - 1 } ) ^ { T } ] / 2$ Noting that $\pmb { \nabla } _ { \pmb { x } } \cdot \mathsf { G } ^ { - 1 } \pmb { \nabla } _ { \pmb { x } } = \pmb { \nabla } _ { \pmb { x } } \cdot \mathsf { G } _ { s } ^ { - 1 } \dot { \pmb { \nabla } } _ { \pmb { x } }$ , one finds that the symmetrized current leaves the FP equation (8) unchanged. The symmetrized FP equation is equivalent to the Langevin equation

$$
{ \dot { \pmb x } } ( t ) = { \mathsf { G } } ^ { - 1 } { \pmb f } ( { \pmb x } ( t ) ) + { \dot { \varsigma } } ( t )\tag{10}
$$

where $\zeta ( t )$ is the white noise satisfying $\langle \boldsymbol { \zeta } ( t ) \rangle = 0$ and $\langle \zeta ( t ) \zeta ( s ) ^ { T } \rangle = 2 T \mathsf { G } _ { s } ^ { - 1 } \delta ( t - s )$

We notice the equality $\mathsf { G } _ { s } ^ { - 1 } = \gamma \mathsf { G } ^ { - 1 } ( \mathsf { G } ^ { - 1 } ) ^ { T }$ for the specific matrix G in (4). It implies that the noise $\zeta ( t )$ has the same statistical property as ${ \sf G } ^ { - 1 } \pmb { \xi } ( t )$ with the white noise ξ(t) in (3). Thus, the efective Langevin equation (10) is equivalent to the one obtained by setting m to zero from the original Langevin equation (3). One may be tempted to conclude that the low mass limit is also equivalent to the mass zero system in the presence of the Lorentz force. However, the Langevin equation (10) does not reproduce the probability current (9). Furthermore, as will be shown later, the dissipations in the system (10) and (3) are diferent from each other in the $m  0$ limit. These observations strongly suggest that the Langevin equation in (10) is not the proper low mass limit.

As the FP equation approach fails, we derive the low mass limit from the equations of motion directly. We start with the formal solution

$$
{ \pmb v } ( t ) = \frac { 1 } { m } \int _ { 0 } ^ { t } d t ^ { \prime } e ^ { - { \pmb G } ( t - t ^ { \prime } ) / m } \left[ { \pmb f } ( { \pmb x } ( t ^ { \prime } ) ) + { \pmb \xi } ( t ^ { \prime } ) \right]\tag{11}
$$



---
> 📄 **Página 3**
---

of the Langevin equation (3). We omitted the transient term $e ^ { - { \frac { \mathsf { G } } { m } } t } { \pmb v } ( 0 )$ because it is negligible for finite t in the small m limit. The transient term will always be neglected. The formal solution leads to the stochastic integro-diferential equation for ${ \mathbf { } } x ( t )$

$$
\dot { \pmb { x } } ( t ) = \frac { 1 } { m } \int _ { 0 } ^ { t } d t ^ { \prime } \ e ^ { - \mathsf { G } ( t - t ^ { \prime } ) / m } \pmb { f } ( \pmb { x } ( t ^ { \prime } ) ) + \pmb { \eta _ { m } } ( t ) \ ,\tag{12}
$$

where the noise is given by

$$
\eta _ { m } ( t ) = \frac { 1 } { m } \int _ { 0 } ^ { t } d t ^ { \prime } \ e ^ { - \mathsf { G } ( t - t ^ { \prime } ) / m } \pmb { \xi } ( t ^ { \prime } ) \ .\tag{13}
$$

We first reveal the statistical property of the noise. The noise $\eta _ { m }$ is Gaussian distributed with $\langle \eta _ { m } ( t ) \rangle ~ =$ 0 and $\langle \pmb { \eta } _ { m } ( t ) \pmb { \eta } _ { m } ( s ) ^ { T } \rangle = \mathsf { C } _ { m } ( t , s )$ , where the correlation matrix is given by

$$
\begin{array} { l } { \displaystyle \mathsf { C } _ { m } ( t , s ) = \frac { T } { m } e ^ { - \frac { 1 } { m } \left( \mathsf { G } t + \mathsf { G } ^ { T } s \right) + \frac { 1 } { m } \left( \mathsf { G } + \mathsf { G } ^ { T } \right) \operatorname* { m i n } ( t , s ) } } \\ { \displaystyle = \left\{ \begin{array} { l l } { \displaystyle \frac { T } { m } e ^ { - \frac { \mathsf { G } } { m } ( t - s ) } } & { \mathrm { i f } t \geq s } \\ { \displaystyle \frac { T } { m } e ^ { - \frac { \mathsf { G } ^ { T } } { m } ( s - t ) } } & { \mathrm { i f } t < s . } \end{array} \right. } \end{array}\tag{14}
$$

As it depends on $( t - s )$ , we will use the notation $\mathsf C _ { m } ( t - s )$ for the correlation matrix. It satisfies $\mathsf C _ { m } ( - u ) = \mathsf C _ { m } ( u ) ^ { T }$ The elements are given by

$$
\mathsf C _ { m } ( u ) = \frac { T } { m } e ^ { - \frac { \gamma } { m } | u | } \left( \begin{array} { l l } { \cos \left( \frac { B } { m } u \right) } & { \sin \left( \frac { B } { m } u \right) } \\ { - \sin \left( \frac { B } { m } u \right) } & { \cos \left( \frac { B } { m } u \right) } \end{array} \right) .\tag{15}
$$

The magnetic field generates oscillating antisymmetric of-diagonal components.

The correlation functions oscillate with an amplitude decaying exponentially. As m decreases, they become singular with diverging oscillation frequency $B / m$ , vanishing decay time $m / \gamma$ , and diverging amplitude $T / m$ In order to extract the limiting behavior, we consider the integral $\begin{array} { r } { I _ { \alpha } \equiv \frac { 1 } { m } \int _ { 0 } ^ { \infty } } \end{array}$ du $u ^ { \alpha } e ^ { - \frac { \gamma + i B } { m } u }$ for $\alpha \geq 0$ . A straightforward algebra yields that

$$
I _ { \alpha } = \frac { \Gamma ( 1 + \alpha ) } { ( \gamma + i B ) ^ { 1 + \alpha } } m ^ { \alpha }\tag{16}
$$

with the Gamma function $\textstyle \Gamma ( z ) = \int _ { 0 } ^ { \infty } d x \ x ^ { z - 1 } e ^ { - x }$ . In the $m  0$ limit, only $I _ { 0 } = ( \gamma - i B ) / \overset { \sim } ( \gamma ^ { 2 } + B ^ { 2 } )$ converges to a nonzero value while all $I _ { \alpha > 0 }$ vanishes. This property yields that

$$
\begin{array} { l } { \displaystyle \operatorname* { l i m } _ { m \to 0 } \int _ { 0 } ^ { \infty } d u \ h ( u ) \mathsf { C } _ { m } ( u ) = h ( 0 ) T \ \mathsf { G } ^ { - 1 } } \\ { \displaystyle \operatorname* { l i m } _ { m \to 0 } \int _ { - \infty } ^ { 0 } d u \ h ( u ) \mathsf { C } _ { m } ( u ) = h ( 0 ) T \ ( \mathsf { G } ^ { - 1 } ) ^ { T } } \end{array}\tag{17}
$$

for any function $h ( u )$ having a nonsingular expansion around $u = 0$ . The second equality comes from the symmetry property $\mathsf C _ { m } ( - u ) = \mathsf { \bar { C } } _ { m } ( \bar { u } ) ^ { T }$ . We introduce the notations $\delta _ { \pm } ( u )$ as the variants of the Dirac δ function. They are equal to zero for $u \ne 0$ while $\textstyle \int _ { 0 } ^ { \infty }$ du $\delta _ { + } ( u ) = $ $\begin{array} { r } { \int _ { - \infty } ^ { 0 } d u \delta _ { - } ( u ) = 1 } \end{array}$ and $\begin{array} { r } { \int _ { 0 } ^ { \infty } d u \delta _ { - } ( u ) = \int _ { - \infty } ^ { 0 } d u \delta _ { + } ( u ) = 0 } \end{array}$ Then, the correlation matrix in the $m  0$ limit is represented as

$$
\mathsf { C } ( u ) \equiv \operatorname* { l i m } _ { m \to 0 } \mathsf { C } _ { m } ( u ) = T \mathsf { G } ^ { - 1 } \delta _ { + } ( u ) + T ( \mathsf { G } ^ { - 1 } ) ^ { T } \delta _ { - } ( u ) .\tag{18}
$$

We next consider the first term in the right hand side of (12). When one changes the integration variable from $t ^ { \prime }$ to $u = ( t - t ^ { \prime } )$ , it is written as $\begin{array} { r } { { \frac { 1 } { T } } \int _ { 0 } ^ { t } d u \ \mathsf { C } _ { m } ( u ) f ( \pmb { x } ( t - } \end{array}$ $u ) )$ . It converges to ${ \mathsf { G } } ^ { - 1 } f ( { \pmb x } ( t ) )$ from (17). Therefore, we finally obtain the efective equations of motion in the low mass limit:

$$
{ \dot { \pmb x } } ( t ) = { \mathsf { G } } ^ { - 1 } { \pmb f } ( { \pmb x } ( t ) ) + { \pmb \eta } ( t ) \ ,\tag{19}
$$

where the noise $\pmb { \eta } ( t )$ has the correlation matrix C in (18). It is a nonwhite noise whose correlation matrix C is nonsymmetric. The antisymmetric components of C makes (19) diferent from (10) fundamentally.

By analogy with the Wiener process $\begin{array} { r } { { \bf W } ( t ) = \int _ { 0 } ^ { t } d t ^ { \prime } \pmb { \xi } ( t ^ { \prime } ) } \end{array}$ with a white noise ξ(t), one may consider the timeintegrated quantity $\begin{array} { r } { \Omega ( t ) = \int _ { 0 } ^ { t } d t ^ { \prime } \eta ( t ^ { \prime } ) } \end{array}$ . It will be called the Ω process. The statistical properties of the Ω process are summarized as

$$
\langle \Omega ( t ) \Omega ( s ) ^ { T } \rangle = \frac { 2 \gamma T } { \gamma ^ { 2 } + B ^ { 2 } } \operatorname* { m i n } ( t , s ) |\tag{20}
$$

$$
\langle \Omega ( t ) \eta ( s ) ^ { T } \rangle = { \left\{ \begin{array} { l l } { { \displaystyle { \frac { 2 \gamma T } { \gamma ^ { 2 } + B ^ { 2 } } } \vert \ , \ \mathrm { i f } \ t > s } } \\ { { \displaystyle T ( \mathsf { G } ^ { - 1 } ) ^ { T } \ , \ \mathrm { i f } \ t = s } } \\ { { \qquad 0 \ \qquad , \ \mathrm { o t h e r w i s e } } } \end{array} \right. }\tag{21}
$$

with the identity matrix I. These are derived by taking the $m \to 0$ limit of the corresponding quantities with $\eta _ { m }$

Because of the nonwhite noise $\pmb { \eta } ( t )$ , the stochastic equation (19) does not have the corresponding $\mathrm { F P }$ equation. Nevertheless, the equation governing the time evolution of the probability distribution can be derived by using the functional derivative method [37, 45–47]. The probability distribution is given by $Q _ { t } ( { \pmb x } ) = \langle \delta ( { \pmb x } ( t ) - { \pmb x } ) \rangle$ where ${ \mathbf { } } x ( t )$ is a functional of the noise $\{ \pmb \eta ( s ) | 0 < s < t \}$ and $\langle \rangle$ denotes the average over the noise realizations. The time derivative of $Q _ { t } ( \pmb { x } )$ involves $\partial _ { t } \delta ( { \pmb x } ( t ) - { \pmb x } ) =$ $\left[ { \dot { \pmb x } } ( t ) \cdot { \pmb V } _ { x ( t ) } \right] \delta ( { \pmb x } ( t ) - { \pmb x } ) = - { \pmb V } _ { x } \cdot [ { \dot { \pmb x } } ( t ) \delta ( { \pmb x } ( t ) - { \pmb x } ) ]$ where the last equality is obtained by using the property of the δ function. Thus, the time evolution of $Q _ { t } ( \pmb { x } )$ is governed by $\partial _ { t } Q _ { t } ( { \pmb x } ) ~ = ~ - { \pmb V } _ { \pmb x } \cdot { \pmb J } ( { \pmb x } , t )$ with $J ( { \pmb x } , t ) = \langle \dot { \pmb x } ( t ) \delta ( { \pmb x } ( t ) - { \pmb x } ) \rangle$ . Eliminating ${ \dot { \mathbf { x } } } ( t )$ using (19), one obtains

$$
\pmb { J } ( \pmb { x } , t ) = \mathsf { G } ^ { - 1 } \pmb { f } ( \pmb { x } ) Q _ { t } ( \pmb { x } ) + \langle \pmb { \eta } ( t ) \delta ( \pmb { x } ( t ) - \pmb { x } ) \rangle \ .\tag{22}
$$

In order to evaluate $\langle \pmb { \eta } ( t ) \delta ( \pmb { x } ( t ) - \pmb { x } ) \rangle$ , we use the Novikov relation [48]

$$
\left. \eta _ { i } ( t ) F [ \eta ] \right. = \sum _ { j } \int _ { 0 } ^ { t } d s \ C _ { i j } ( t - s ) \left. \frac { \delta F [ \eta ] } { \delta \eta _ { j } ( s ) } \right.\tag{23}
$$



---
> 📄 **Página 4**
---



---
> 📄 **Página 5** *(aprox)*
---

for any functional $F [ \eta ]$ with the noise-noise correlation matrix $C _ { i j }$ . Taking $F [ \pmb { \eta } ] = \delta ( \pmb { x } ( t ) - \pmb { x } )$ and noting that ${ \mathbf { } } x ( t )$ is a functional of $\eta ,$ we have

$$
\begin{array} { c } { { \displaystyle \langle \eta _ { i } ( t ) \delta ( { \pmb x } ( t ) - { \pmb x } ) \rangle = - \sum _ { j , k } \int _ { 0 } ^ { t } d s ~ C _ { i j } ( t - s ) } } \\ { { \displaystyle \qquad \times \frac { \partial } { \partial x _ { k } } \left. \frac { \delta x _ { k } ( t ) } { \delta \eta _ { j } ( s ) } \delta ( { \pmb x } ( t ) - { \pmb x } ) \right. . } } \end{array}\tag{24}
$$

It is a formidable task to find a closed form expression for the functional derivative $\delta x _ { k } ( t ) / \delta \eta _ { j } ( s )$ at arbitrary values of t and $s .$ Fortunately, owing to the property of C in (18), it sufices to consider the functional derivative at $s = t ^ { - }$ . It is given by lim $\boldsymbol { \mathrm { \mathrm { 1 } } } _ { s \to t ^ { - } } \delta \boldsymbol { x } _ { k } ( t ) / \delta \eta _ { j } ( s ) = \delta _ { j k }$ Consequently, the probability current in (22) is the same as that in (9). It confirms that the stochastic diferential equations (19) are indeed the proper equations of motion in the low mass limit.

We add a remark on the large friction limit. In the large γ limit, the quantity in (16) is given by $I _ { \alpha } \ = \ \Gamma ( 1 + \alpha ) m ^ { \alpha } / \gamma ^ { 1 + \alpha } ( 1 + O ( B / \gamma ) )$ . It yields that $\begin{array} { r } { \mathsf { C } _ { m } ( u ) = \frac { T } { \gamma } ( \delta _ { + } ( u ) + \delta _ { - } ( u ) ) \mathsf { I } + O ( \gamma ^ { - 2 } ) } \end{array}$ . Thus, in the leading order in \$1 / \gamma$ , the equations of motion are given by $\gamma { \dot { \pmb x } } ( t ) = { \pmb f } ( { \pmb x } ( t ) ) + { \pmb \xi } ( t )$ with the white noise $\pmb { \xi } ( t )$ with the variance \$2 \gamma T$ . The Lorentz force contributes as a $O ( B / \gamma ^ { 2 } )$ correction, and is discarded in the leading order. It shows that the large friction limit is diferent from the low mass limit.

We demonstrate the crucial role of the nonwhite noise $\pmb { \eta } ( t )$ with a linear system. Consider a two-dimensional motion of a Brownian particle of charge $q$ in the xy plane. It is trapped by a conservative harmonic force ${ f _ { c } ( \mathbf { x } ) \mathbf { \Psi } = \mathbf { \Psi } - k \mathbf { x } }$ and driven by a nonconservative rotating force $f _ { n c } ( { \pmb x } ) = \epsilon { \pmb x } \times \hat { \pmb z }$ . The uniform magnetic field $\boldsymbol { B } = B _ { 0 } \boldsymbol { \hat { z } }$ is applied to the z direction. The Langevin equation reads ${ \dot { \pmb { x } } } ( t ) = { \pmb { v } }$ and

$$
m { \dot { \pmb v } } ( t ) = - { \mathsf { K } } { \pmb x } ( t ) - { \mathsf { G } } { \pmb v } ( t ) + { \pmb \xi } ( t ) ,\tag{25}
$$

where the force matrix K is given by

$$
\mathsf { K } = \left( \begin{array} { l l } { k } & { - \epsilon } \\ { \epsilon } & { \ k } \end{array} \right) .\tag{26}
$$

and the matrix G is given in (4) with $B \ : = \ : q B _ { 0 }$ The nonconservative force performs a work on the particle and the injected energy is dissipated into the heat bath as a heat. The linear system has been studied extensively for its nontrivial steady state properties and nonequilibrium fluctuation theorems of the work and heat [49–53].

We focus on the average power $w \ = \ \langle f _ { n c } \cdot v \rangle _ { s } \ =$ $\epsilon \langle ( { \pmb x } \times \hat { \pmb z } ) \cdot { \pmb v } \rangle _ { s } = - \epsilon \langle ( x _ { 1 } v _ { 2 } - x _ { 2 } v _ { 1 } ) \rangle _ { s }$ of the work done by the nonconservative force ${ f } _ { n c }$ in the steady state. $\langle \rangle _ { s }$ denotes the steady state average. It is equal to the heat dissipation rate in the steady state. We calculate the power for three systems: $w _ { \mathrm { f m } }$ from the original Langevin equation in (25) with finite m, $w _ { \mathrm { z m } }$ from (10) where m is set to zero, and $w _ { \mathrm { l m } }$ from the low mass limit in (19). Since the equations of motion are linear, the average powers can be obtained analytically. They are given by

$$
w _ { \mathrm { f m } } = { \frac { 2 \epsilon ^ { 2 } T } { \gamma k + \epsilon B - m \epsilon ^ { 2 } / \gamma } } \ ,\tag{27}
$$

$$
w _ { \mathrm { z m } } = \frac { 2 \epsilon ^ { 2 } T } { \gamma k + \epsilon B } - \frac { 2 \epsilon B T } { \gamma ^ { 2 } + B ^ { 2 } } ,\tag{28}
$$

$$
w _ { \mathrm { l m } } = \frac { 2 \epsilon ^ { 2 } T } { \gamma k + \epsilon B } \ ,\tag{29}
$$

whose derivations are presented elsewhere [44]. One notices that the $m  0$ limit of $w _ { \mathrm { f m } }$ converges to $w _ { \mathrm { l m } }$ but not to $w _ { \mathrm { z m } }$ . It manifests the singular nature of the low mass limit.

We can pinpoint the origin for the discrepancy between $w _ { \mathrm { z m } }$ and $w _ { \mathrm { l m } }$ . The equations of motion (19), ${ \dot { \pmb x } } ( t ) = - { \mathsf { A } } { \pmb x } + { \pmb \eta } ( t )$ with $\mathsf { A } \equiv \mathsf { G } ^ { - 1 } \mathsf { K }$ , have the formal solution $\begin{array} { r } { { \pmb x } ( t ) = \int _ { 0 } ^ { t } d s ~ e ^ { - { \bf A } ( t - s ) } { \pmb \eta } ( s ) } \end{array}$ . The power involves the correlation matrix $\left. { \pmb x } ( t ) \dot { \pmb x } ( t ) ^ { T } \right. _ { s } = - \left. { \pmb x } ( t ) { \pmb x } ( t ) ^ { T } \right. _ { s } { \sf A } ^ { T } +$ $\langle \pmb { x } ( t ) \pmb { \eta } ( t ) ^ { T } \rangle _ { s }$ We can use the formal solution to evaluate the correlation functions in terms of the noise-noise correlation matrix C. Especially, the second term becomes $\begin{array} { r } { \langle \pmb { x } ( t ) \pmb { \eta } ( t ) ^ { T } \rangle _ { s } = \int _ { 0 } ^ { t } d s \stackrel {  } { e } ^ { \mathbf { A } ( t - s ) } \pmb { C } ( s - t ) = T ( \mathsf { G } ^ { - 1 } ) ^ { T } } \end{array}$ using (18). On the contrary, if one adopts the equations of motion (10), one obtains $\langle \pmb { x } ( t ) \pmb { \zeta } ( t ) ^ { T } \rangle _ { s } = T ( \mathsf { G } _ { s } ^ { - 1 } ) ^ { T }$ which misses the antisymmetric component of $G ^ { - 1 }$ . It makes $w _ { \mathrm { z m } }$ deviate from $w _ { \mathrm { l m } } ~ = ~ \operatorname* { l i m } _ { m  0 } w _ { \mathrm { f m } }$ . This example demonstrates the importance of the nonwhite nature of the stochastic noise η.

In summary, we discover a novel type of stochastic dynamics from the low mass limit of Langevin dynamics in the presence of the magnetic Lorentz force. One cannot obtain the limiting dynamics by setting the mass to zero. The low mass limit is also diferent from the large friction limit. The stochastic dynamics in the low mass limit is characterized by the nonwhite noise whose correlation matrix has antisymmetric components. Importance of the noise correlation is demonstrated in a linear driven system. The dissipation is correctly accounted for by the nonsymmetric noise correlations. Our discovery will be relevant for the study of driven charged Brownian particles. The stochastic noise η and the corresponding Ω process are diferent from the white noise and the Wiener process. It will be interesting to study the extent to which the Ω process and the Wiener process are diferent. We hope that our paper trigger thorough and rigorous study on the property of the nonwhite noise and the associated stochastic diferential equation.

This work was supported by the the National Research Foundation of Korea (NRF) grant funded by the Korea government (MSIP) (No. 2016R1A2B2013972). We thank Prof. Hyunggyu Park, Prof. Chulan Kwon, and Prof. Su-Chan Park for helpful discussions.

[1] B. Sabass, Phys. Rev. E 96, 022109 (2017).

[2] J. I. Jim´enez-Aquino, R. M. Velasco, and F. J. Uribe, Phys. Rev. E 77, 051105 (2008).

[3] J. I. Jim´enez-Aquino, J. Phys. A 44, 295002 (2011).

[4] B. Kur¸sunoˇglu, Ann. Phys. 17, 259 (1962).

[5] A. Baura, S. Ray, M. Kumar Sen, and B. Chandra Bag, J. Appl. Phys. 113, 124905 (2013).

[6] R. Czopnik and P. Garbaczewski, Phys. Rev. E 63, 021105 (2001).

[7] T. A. Kaplan and S. D. Mahanti, EPL 87, 17002 (2009).

[8] N. Kumar and K. Vijay Kumar, EPL 86, 17001 (2009).

[9] P. Pradhan and U. Seifert, EPL 89, 37001 (2010).

[10] A. M. Jayannavar and M. Sahoo, Phys. Rev. E 75, 032102 (2007).

[11] J. I. Jim´enez-Aquino, F. J. Uribe, and R. M. Velasco, J. Phys. A: Math. Theor. 43, 255001 (2010).

[12] D. Chatterjee and B. J. Cherayil, J. Stat. Mech.: Theor. Exp. 2011, P03010 (2011).

[13] T. Chen, X.-B. Wang, and T. Yu, Phys. Rev. E 90, 022101 (2014).

[14] L. Gagliardi and S. Bonella, Phys. Rev. B 94, 134426 (2016).

[15] S. Bonella, A. Coretti, L. Rondoni, and G. Ciccotti, Phys. Rev. E 96, 012160 (2017).

[16] P. Romanczuk and U. Erdmann, Eur. Phys. J. Spec. Top. 187, 127 (2010).

[17] P. Romanczuk, M. B¨ar, W. Ebeling, B. Lindner, and L. Schimansky-Geier, Eur. Phys. J. Spec. Top. 202, 1 (2012).

[18] R. Großmann, L. Schimansky-Geier, and P. Romanczuk, New J. Phys. 14, 073033 (2012).

[19] M. C. Marchetti, J. F. Joanny, S. Ramaswamy, T. B. Liverpool, J. Prost, M. Rao, and R. A. Simha, Rev. Mod. Phys. 85, 1143 (2013).

[20] F. J. Sevilla, V. Dossetti, and A. Heiblum-Robles, J. Stat. Mech.: Theor. Exp. 2014, P12025 (2014).

[21] V. Dossetti and F. J. Sevilla, Phys. Rev. Lett. 115, 058301 (2015).

[22] P. S. Shim, H.-M. Chun, and J. D. Noh, Phys. Rev. E 93, 012113 (2016).

[23] C. Ganguly and D. Chaudhuri, Phys. Rev. E 88, 032102 (2013).

[24] D. Chaudhuri, Phys. Rev. E 90, 022131 (2014).

[25] C. Kwon, J. Yeo, H. K. Lee, and H. Park, J. Korean

Phys. Soc. 68, 633 (2016).

[26] D. Chaudhuri, Phys. Rev. E 94, 032603 (2016).

[27] H. K. Lee, S. Lahiri, and H. Park, Phys. Rev. E 96, 022134 (2017).

[28] R. Zwanzig, Nonequilibrium Statistical Mechanics (Oxford University Press, New York, 2001).

[29] H. Risken, The Fokker-Planck Equation: Methods of Solution and Applications (Springer-Verlag, Berlin, 1996), 2nd ed.

[30] C. Gardiner, Stochastic Methods: A Handbook for the Natural and Social Sciences (Springer, New York, 2010), 4th ed.

[31] N. G. Van Kampen, Stochastic Processes in Physics and Chemistry (Elsevier, New York, 2011), 3rd ed.

[32] J. Kurchan, J. Phys. A 31, 3719 (1998).

[33] U. Seifert, Phys. Rev. Lett. 95, 040602 (2005).

[34] J. K. G. Dhont, An Introduction to Dynamics of Colloids (Elsevier, Amsterdam, 1996).

[35] M. Gavrilov, Experiments on the Thermodynamics of Information Processing, Springer Theses (Springer, Cham, 2017).

[36] H. C. Brinkman, Physica 22, 29 (1956).

[37] J. M. Sancho, M. S. Miguel, and D. D¨urr, J. Stat. Phys. 28, 291 (1982).

[39] K. Sekimoto, J. Phys. Soc. Jpn. 68, 1448 (1999).

[38] U. M. Titulaer and M. E. Widder, Physica A 154, 452 (1989).

[40] M. Matsuo and S. Sasa, Physica A 276, 188 (2000).

[41] P. Ao, C. Kwon, and H. Qian, Complexity 12, 19 (2007).

[42] M. Yang and M. Ripoll, Phys. Rev. E 87, 062110 (2013).

[43] X. Durang, C. Kwon, and H. Park, Phys. Rev. E 91, 062118 (2015).

[44] J. D. Noh, X. Durang, and H. M. Chun, (unpub.) (2017).

[45] P. H¨anggi, Z. Phys. B 31, 407 (1978).

[46] P. H¨anggi and P. Jung, Adv. Chem. Phys. 89, 239 (1995).

[47] J. Luczka, Chaos 15, 026107 (2005).

[48] E. A. Novikov, Sov. Phys. JETP 20, 1290 (1965).

[49] C. Kwon, J. D. Noh, and H. Park, Phys. Rev. E 83, 061145 (2011).

[50] J. D. Noh and J.-M. Park, Phys. Rev. Lett. 108, 240603 (2012).

[51] J.-M. Park, H.-M. Chun, and J. D. Noh, Phys. Rev. E 94, 012127 (2016).

[52] A. B´erut, A. Imparato, A. Petrosyan, and S. Ciliberto, Phys. Rev. Lett. 116, 068301 (2016).

[53] A. B´erut, A. Imparato, A. Petrosyan, and S. Ciliberto, Phys. Rev. E 94, 052148 (2016).