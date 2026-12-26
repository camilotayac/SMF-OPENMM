---
pdf_source: 'vuijk-2019-brownian-lorentz-anomalous-fluxes.pdf'
converted_at: '2026-12-24T12:19:02.253779'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 524.91
---



---
> 📄 **Página 1**
---

# Anomalous fluxes in overdamped Brownian dynamics with Lorentz force

Hidde Derk Vuijk<sup>1</sup>, Joseph Michael Brader<sup>2</sup>, and Abhinav Sharma<sup>1</sup>

<sup>1</sup> Leibniz Institute for Polymer Research, Hohe Str. 6, 01069 Dresden, Germany

University of Fribourg, Chemin du Mus´ee 3, CH-1700 Fribourg, Switzerland

We study the stochastic motion of a particle subject to spatially varying Lorentz force in the smallmass limit. The limiting procedure yields an additional drift term in the overdamped equation that cannot be obtained by simply setting mass to zero in the velocity Langevin equation. We show that whereas the overdamped equation of motion accurately captures the position statistics of the particle, it leads to unphysical fluxes in the system that persist in the long time limit; an anomalous result inconsistent with thermal equilibrium. These fluxes are calculated analytically from the overdamped equation of motion and found to be in quantitative agreement with Brownian dynamics simulations. Our study suggests that the overdamped approximation, though perfectly suited for position statistics, can yield unphysical values for velocity-dependent variables such as flux and entropy production.

arXiv:1812.01298v2 [cond-mat.soft] 29 Aug 2019

## I. INTRODUCTION

The motion of a particle suspended in a solvent can be modeled using the Langevin equation approach [1]. In this approach one writes an equation of motion for a particle, in which its interaction with the other degrees of freedom of the system (solvent) is modeled in terms of a stochastic force with suitable statistical properties. For instance, in absence of hydrodynamics the dynamics of a Brownian particle of mass m can be described by the Langevin equation for its position r and velocity v:

Additional drift also appears in the overdamped Langevin equation when the friction coeficient is posi tion dependent, or more precisely, when the coeficient multiplying the velocity is position dependent. [12, 13]. One particularly interesting case, which is the main focus of this paper, is that of a Brownian particle subject to Lorentz force due to spatially varying magnetic field. The Lorentz force acting on a particle can be written as an antisymmetric matrix acting on v, which, when added to the friction term −γv, results in an equation with position dependent coeficient in front of v. Lorentz force is distinct from other nonconservative forces (e.g. shear) which input energy to the system. Shear forces can drive a system out of equilibrium resulting in nonequilibrium steady states. This stands in contrast to Lorentz force. Although Lorentz force generates particle currents, these are purely rotational and do no work on the system, which is thus not driven out of equilibrium. Being in equilibrium, such a system has (a) a stationary density profile given by the Boltzmann distribution and (b) no fluxes.

$$
{ \dot { \mathbf { } } } ( t ) = \mathbf { } \mathbf { } \mathbf { } \mathbf { } \mathbf { ( } t ) ,
$$

$$
m { \dot { \pmb v } } ( t ) = { \pmb F } ( { \pmb r } ( t ) ) - \gamma { \pmb v } ( t ) + \sqrt { 2 \gamma k _ { B } T } { \pmb \xi } ( t ) ,\tag{1}
$$

where $F ( r )$ is an external force, γ is a friction coeficient, $k _ { B }$ is the Boltzmann constant and T is the temperature. The noise $\pmb \xi ( t )$ is Gaussian with zero mean and time correlation $\langle \pmb { \xi } ( t ) \pmb { \xi } ^ { T } ( t ^ { \prime } ) \rangle = \mathbf { 1 } \delta ( t - t ^ { \prime } )$ . The importance of the Langevin equation approach lies in its applicability to a wide class of nonequilibrium problems [2].

The velocity correlations decay on a time scale $\tau =$ $m / \gamma ,$ which implies that for times $t > > \tau .$ , the inertia term mv˙ (t) is negligible and can be set to zero to obtain an efective equation of motion for r as

$$
\gamma { \dot { \pmb { r } } } ( t ) = { \pmb F } ( { \pmb r } ( t ) ) + \sqrt { 2 \gamma k _ { B } T } \pmb \xi ( t ) .\tag{2}
$$

This equation, referred to as the overdamped equation of motion, is extensively used in theoretical and computational studies of nonequilibrium problems in which the correlation time τ is much smaller than the time scale of difusion the particle [2, 3]. This decoupling of velocity and position on time scales larger than τ makes it easier to find analytical solutions and has the advantage of significantly faster numerical computation. In fact, it has become a common practise to start with the overdamped equation of motion of the particle (Eq. (2)) as the model of the nonequilibrium system under study [4–11].

In this paper, we show that whereas the overdamped equation of motion for a Brownian particle in a spatially varying magnetic field accurately captures the position statistics, it leads to unphysical fluxes in the system. We first obtain the overdamped equation from the velocity Langevin equation using existing methods and show that the trajectory from the velocity Langevin equation converges on the trajectory from the overdamped equation with decreasing mass. We then show that for a particular choice of the spatially varying magnetic field, the overdamped equation fails to satisfy the no flux condition in equilibrium. This anomalous behaviour of the overdamped equation is the main result of this paper. We calculate these unphysical fluxes analytically from the overdamped equation, perform Brownian dynamics simulations of the overdamped equation of motion, measure the fluxes and show that they agree with the analytical predictions.

The overdamped equation of motion is generally obtained in a simple way: set the inertia term to zero in the velocity Langevin equation and rearrange to describe the dynamics of the slow position variable. However, this procedure does not always yield the correct overdamped equation of motion, for instance when the noise is position dependent. In this case one must follow a systematic limiting procedure $( m  0 )$ of Eq. (1) to obtain the appropriate overdamped equation [12, 13]. This procedure yields an an additional drift term often referred to as the noise-induced drift in the literature[11–14]. This additional drift term is absent if one simply sets $m = 0$ in the velocity Langevin equation.



---
> 📄 **Página 2**
---

The anomalous behaviour does not invalidate the overdamped approximation. Rather, it is a manifestation of the subtle nature of the limiting procedure that yields the overdamped equation. The overdamped equation accurately captures the statistics of the position of the particle over finite time intervals [12]. This is seen clearly when one considers the Fokker-Planck equation for the position variable. The Fokker-Planck equation obtained from the overdamped equation is the same as that obtained from an independent alternative route. The computing of flux, however, involves taking the small-mass limit of velocity dependent terms which may result in additional terms. For instance, it has been shown that the overdamped equation does not yield the correct entropy production in the presence of a temperature gradient [15–17].

The paper is organized as follows. In Sec. II, we briefly describe how the overdamped Langevin equation is obtained for a charged particle in spatially varying magnetic field. In Sec. III, we consider the special case of uniform magnetic field and demonstrate the existence of unusual curl-like fluxes. In Sec. IV, we show analytically and numerically that the overdamped equation obtained in Sec. II leads to unphysical fluxes in the system. The Fokker-Planck equation for the position variable is derived in Sec. V. Finally we present conclusions and brief discussion in Sec. VI.

## II. LANGEVIN EQUATION

We consider a single charged Brownian particle in a magnetic field $B ( \pmb { r } )$ . The state of the particle is determined by the position vector r and velocity v. Omitting hydrodynamic interactions, the dynamics of the particle are described by the following Langevin equation:

$$
\begin{array} { c } { { \dot { \pmb { r } } ( t ) = \pmb { v } ( t ) , } } \\ { { m \dot { \pmb { v } } ( t ) = - \gamma \pmb { v } + q \pmb { v } \times \pmb { B } ( \pmb { r } ) + \sqrt { 2 \gamma k _ { B } T } \pmb { \xi } ( t ) , } } \end{array}\tag{3}
$$

where m is the mass of the particle, q is the charge, $k _ { B }$ is the Boltzmann constant, $T$ is the temperature and $\pmb \xi ( t )$ is Gaussian white noise with zero mean and time correlation $\langle \pmb { \xi } ( t ) \pmb { \xi } ^ { T } ( t ^ { \prime } ) \rangle = \mathbf { 1 } \delta ( t - t ^ { \prime } )$ . Let n be the unit vector in the direction of the magnetic field, and $B ( \pmb { r } )$ be the magnitude $( \mathrm { i . e . , } B ( r ) = B ( r ) \mathbf { \boldsymbol { n } } )$ . We define a matrix M with elements given by $M _ { \alpha \beta } = - \epsilon _ { \alpha \beta \nu } n _ { \nu } .$ , where $\epsilon _ { \alpha \beta \nu }$ is the totally antisymmetric Levi-Civita symbol in three dimensions and $n _ { \nu }$ is ν-component of n for the Cartesian index ν. The Lorentz force can be written as $q B ( \pmb { r } ) M \pmb { v }$ One can rewrite the equation in terms of the position dependent matrix $\Gamma ( \pmb { r } ) = ( \gamma \mathbf { 1 } + q B ( \pmb { r } ) \pmb { M } )$ as

$$
m { \dot { \pmb v } } ( t ) = - { \Gamma } ( { \pmb r } ) { \pmb v } + \sqrt { 2 \gamma k _ { B } T } { \pmb \xi } ( t ) .\tag{4}
$$

When one is only interested in the slow degree of freedom (i.e. the position of the particle), the simulations are generally performed using an overdamped equation of motion. This equation of motion is obtained by taking the small-mass limit of Eq. (4). The limiting procedure is mathematically involved and is described in detail in [12]. The additional drift term of the overdamped equation corresponding to Eq. (4) is

$$
\pmb { S } ( \pmb { r } ) = \frac { k _ { B } T } { \gamma } \left( \pmb { G } ( \pmb { r } ) \nabla \pmb { G } ( \pmb { r } ) - \nabla \pmb { G } _ { a } ( \pmb { r } ) \right) ,\tag{5}
$$

where $G _ { a } = ( G - G ^ { T } ) / 2$ is the antisymmetric part of $G ,$ and $G \equiv \gamma \mathbf { r } ^ { - 1 }$ which is

$$
\pmb { G } = \mathbf { 1 } - \frac { \gamma q B ( \pmb { r } ) } { \gamma ^ { 2 } + q ^ { 2 } B ^ { 2 } ( \pmb { r } ) } M + \frac { q ^ { 2 } B ^ { 2 } ( \pmb { r } ) } { \gamma ^ { 2 } + q ^ { 2 } B ^ { 2 } ( \pmb { r } ) } M ^ { 2 } .\tag{6}
$$

It is important to note that the drift term (Eq. (5)) depends on whether the overdamped equation is interpreted in Itˆo or Stratonovich sense [3, 14]. Equation (5) gives the additional drift in the Stratonovich interpretation of the overdamped equation which is given as

$$
\dot { \boldsymbol { r } } ( t ) = \frac { k _ { B } T } { \gamma } \left( \boldsymbol { G } ( \boldsymbol { r } ) \nabla \boldsymbol { G } ( \boldsymbol { r } ) - \nabla \boldsymbol { G } _ { a } ( \boldsymbol { r } ) \right) + \sqrt { \frac { 2 k _ { B } T } { \gamma } } \boldsymbol { G } ( \boldsymbol { r } ) \xi ( t ) .\tag{7}
$$

The small-mass limit of the Langevin Eq. (4) involves a subtle limiting procedure which may be appreciated by noting that (a) the integration of Langevin Eq. (4) is independent of the interpretation (Itˆo or Stratonovich) whereas that of the overdamped equation (7) is not and (b) the term $\nabla G _ { a } ( \pmb { r } )$ cannot be eliminated by choosing a diferent integration calculus; that is, this term is independent of the sense in which the overdamped equation is interpreted.

The following conventions are followed throughout the article: $\partial _ { \alpha }$ stands for $\partial / \partial r _ { \alpha }$ , where $r _ { \alpha }$ is the α- component of r. The α-component of ∇G is given as $( \nabla G ) _ { \alpha } = \partial _ { \beta } G _ { \beta \alpha }$ , where repeated index is summed over. Similarly $( \pmb { G } \nabla \pmb { G } ) _ { \alpha } = G _ { \alpha \nu } \partial _ { \beta } G _ { \beta \nu }$

## III. UNIFORM MAGNETIC FIELD

We first consider the case of uniform magnetic field. The overdamped Langevin equation can be obtained from Eq. (7) by setting $\nabla G = 0$ as

$$
\dot { \pmb { r } } ( t ) = \sqrt { \frac { 2 k _ { B } T } { \gamma } } \pmb { G } \pmb { \xi } ( t ) .\tag{8}
$$

In a recent study [18], Chun et. al studied the small-mass limit of the Langevin equation (3) and showed explicitly that the resulting overdamped equation is not given by Eq. (8). They first calculated the noise correlation matrix from the Langevin equation (3) for a finite mass and then took the small-mass limit to obtain the correlation matrix of the noise in the overdamped equation. This procedure yielded the surprising result that the noise appearing in the overdamped equation of motion is a nonwhite Gaussian noise. This is in sharp contrast with the overdamped equation (8) which has a white Gaussian noise.



---
> 📄 **Página 3**
---

![](IMG/271e03414fcd068eeb02976fef24d5fbfea9a01aa402149281f5c522973d2da3.jpg)

![](IMG/bb6131f7a9327b5cdb4479438431f299b3957ae1285e136418b851ef0610b94a.jpg)

![](IMG/b11a2fc5e9033392926192b9717a18adc046bdcc1842dd5b531412fda773bfa8.jpg)  
FIG. 1. (a) Density distribution at time $t = 0 . 0 5$ calculated by numerically integrating Eq. (3) with $m = 2 \times 1 0 ^ { - 3 }$ and $\boldsymbol { B } = 5 \hat { \boldsymbol { z } }$ At time $t = 0 ,$ particles are uniformly distributed in the region with \$1 \leq x , y \leq 3 .$ . At $t = 0 . 0 5$ density gradients exist only nea the edges of the square region. (b) Flux in the x-direction. (c) Flux in the y-direction. Fluxes exist where the density gradient is large. The difusive flux is parallel to the density gradient; the curl flux is perpendicular to the density gradient. The cur flux is along the edges of the region. This flux is divergence free and does not contribute to the time evolution of the density.

It was also shown in Ref. [18] that the flux $\boldsymbol { J } ( \boldsymbol { r } , t )$ 2 obtained from the correct overdamped equation, is

$$
J ( \pmb { r } , t ) = - \frac { k _ { B } T } { \gamma } \pmb { G } \nabla Q ( \pmb { r } , t ) ,\tag{9}
$$

where $Q ( \pmb { r } , t )$ is the probability density. This flux is unusual because the matrix G cannot be interpreted as the difusion matrix: it is not symmetric whereas a difusion matrix is always symmetric. The flux can be written as sum of two terms: ${ G } _ { s } \nabla Q ( t )$ , which we call the difusive flux determined by the symmetric part $G _ { s } = ( G { + } G ^ { T } ) / 2$ of G and ${ \cal G } _ { a } \nabla { \cal Q } ( t )$ , which we refer to as the curl flux determined by the antisymmetric part of G. We note that Eq. (8) cannot give rise to curl flux. From Eq. (8), one only obtains the difusive flux.

The unusual flux is a consequence of the nonwhite noise that appears in the overdamped equation [18]. Chun et. al studied how the nonwhite noise impacts dissipation in a system subject to nonconservative force that couples to the position. However, a direct demonstration of these fluxes was not presented. We show below that the curl flux can be measured in numerical simulations by starting with a nonequilibrium density distribution and measuring the fluxes, which arise from the density gradient. Ideally, this would be done using the overdamped equation with the nonwhite noise reported in Ref. [18]; however, at present it is not known how to generate the nonwhite noise that appears in this equation. Therefore, we demonstrate the presence of curl flux by numerically integrating the Langevin equation (3) with a small mass. We consider noninteracting particles that are ini tially uniformly distributed in the region \$1 \leq x , y \leq 3$ with $z = 0$ . We then numerically integrate the Langevin equation (3) with mass $m = 2 \times 1 0 ^ { - 3 } , B = 5 \hat { z }$ , and integration step $d t = 5 \times 1 0 ^ { - 6 }$ . Throughout the article we have used $k _ { B } T = 1 , \gamma = 1$ , and $q = 1$ . The density distribution and flux are shown in Fig. 1 at time $t = 0 . 0 5$ . The velocity autocorrelation time, $\bar { m } / \gamma = 2 \times 1 0 ^ { - 3 }$ , is much shorter than this time. As can be seen in Fig. 1 (a), density distribution becomes nonzero in the neighbourhood of the square region. The change in the distribution is due to the difusive flux of the particles which is perpendicular to the edges of the square region. In addition to the difusive flux there is also curl flux, which is shown in Figs. 1 (b) and (c). This flux, which is along the edges of the square region, is divergence free and therefore does not influence the time evolution of the density.

That the flux has a curl like component has also been reported in Refs. [19, 20]. However, the flux was obtained following the Fokker-Planck approach (shown below in Sec. V) which does not require the overdamped Langevin equation.



---
> 📄 **Página 4**
---

![](IMG/c2a0ae3d5afd8d6dda2970dbedcef287de00fd3edbe484dee0c4693e56c0bd1a.jpg)

![](IMG/0ae12d5e01260d77b15875cef644f89af05bc5b7f86579daf8d799098e36c237.jpg)  
FIG. 2. The x and y coordinates as a function of time calculated from Eq. (3) for diferent masses (red, blue, and green curves) and from the overdamped equation (7) (black curve). (a, b) The particle starts at $x = y = z = 5$ and the magnetic field is $\pmb { B } = 5 \sin ( \pi y / 5 ) \hat { z }$ . The trajectories calculated from Eq. (3) converge with the trajectory of the overdamped equation as the mass is decreased. (c, d) The particle starts at $x = y = z = 5$ and the magnetic field is \$1 . 6 ( y - 5 )$ . In addition, there is a harmonic potential $( y - 5 ) ^ { 2 }$ . The x-trajectories from Eq. (3) converge with the trajectory of the overdamped equation (7) with decreasing mass. Since the magnetic field points in the z-direction, only the dynamics in the $x { - } y$ plane are afected by the Lorentz force.

## IV. INHOMOGENEOUS MAGNETIC FIELD

The overdamped motion of a charged particle in an inhomogeneous magnetic field has been studied in the past [12, 21, 22]. In this case, the overdamped Langevin equation (7) of a particle has an additional drift term. We show below that whereas this equation accurately describes the position of the particle and therefore the correct density distribution in the long-time limit, there are fluxes in steady state. We take the following approach: we compare the trajectory of the particle obtained from Eq. (3) with a small mass to the trajectory obtained from integrating Eq. (7). With decreasing mass the trajectories should converge. Figure $^ { 2 ( \mathrm { a , b } ) }$ shows trajectories obtained from Eq. (3) with diferent masses and a trajectory obtained from Eq. (7), with magnetic field $\pmb { { \cal B } } = 8 \sin ( 2 \pi y / L ) \hat { z }$ , where L is the size of the simulation box. We apply periodic boundary conditions in all directions. Figure \$2 ( \mathrm { c } , \mathrm { d } )$ shows the comparison of trajectories in presence of a harmonic potential $( y - 5 ) ^ { 2 }$ . The magnetic field is $\pmb { B } = 1 . 6 ( y - 5 ) \hat { z }$ . As can be seen in the Fig. 2, the trajectory from Eq. (3) seems to converge on the trajectory from Eq. (7) with decreasing mass.

Past studies have also relied on the comparison of trajectories to establish the accuracy of the overdamped Langevin equation of motion [13, 20, 23]. This would seem to be a perfectly reasonable approach to establish the validity of the overdamped equation. If the two trajectories are matching, the overdamped equation of motion is accurately capturing the dynamics of the position of the particle. However, despite the matching trajectories, the two equations yield diferent particle fluxes in steady state. The flux obtained from the Langevin equation (3) with a small mass is identically zero at every spatial location; however, the flux obtained from the overdamped Langevin equation is nonzero in steady state; see Fig. 3. From an equilibrium thermodynamics standpoint, the steady state should be characterized by a Boltzmann probability density with no net fluxes. The Langevin equation (3) is consistent with thermodynamic equilibrium whereas the overdamped equation (7) is not. Nevertheless, as we discuss below, this inconsistency with equilibrium does not invalidate the overdamped stochastic diferential equation.

The steady state flux can be obtained analytically by evaluating

$$
\bar { \pmb { J } } ( \pmb { r } , t ) = \left. \dot { \pmb { r } } ( t ) \delta ^ { ( 3 ) } ( \pmb { r } ( t ) - \pmb { r } ) \right. ,\tag{10}
$$

where $\mathbf { } _ { \pmb { r } ( t ) }$ is the position of the particle at time t and ${ \dot { \mathbf { } } } ( t )$ is the velocity, which is given by Eq. (7). In order to avoid any confusion, we clarify that $\mathbf { } _ { \mathbf { } } ^ { r ( t ) }$ is denoting the position of the particle and r is the position in space at which the fux is calculated. The flux can be calculated by substituting Eq. (7) for ${ \dot { \pmb { r } } } ( t )$ in Eq. (10). The term containing $\langle \pmb { \xi } ( \pmb { t } ) \delta ^ { ( 3 ) } ( \pmb { r } ( t ) - \pmb { r } ) \rangle$ i can be evaluated using the Novikov identity [24]

$$
\langle \xi _ { \alpha } ( t ) R [ \pmb { \xi } ] \rangle = \int d s \langle \xi _ { \alpha } ( t ) \xi _ { \beta } ( s ) \rangle \left. \frac { \delta R [ \pmb { \xi } ] } { \delta \xi _ { \beta } ( s ) } \right. ,\tag{11}
$$


---
> 📄 **Página 5**
---


where $\boldsymbol { \xi }$ is Gaussian noise, $\alpha , \beta$ denote the x, y or z component, and $R [ \xi ]$ is a functional of the noise. The details of the calculation are shown in the appendix A. The final expression for the flux is

$$
\bar { \pmb J } ( { \pmb r } , t ) = - \frac { k _ { B } T } { \gamma } \left( \nabla G _ { a } ( { \pmb r } ) \bar { Q } ( { \pmb r } , t ) + { \pmb G } _ { s } ( { \pmb r } ) \nabla \bar { Q } ( { \pmb r } , t ) \right) ,\tag{12}
$$

where $\bar { Q } ( { \boldsymbol r } , t )$ is the probability density of the particle corresponding to the equation (7). The second term in the expression for the flux is a difusive flux with the position-dependent difusion coeficient $k _ { B } T G _ { s } ,$ where we have used $G _ { s } = G G ^ { T }$ We consider the long time limit in which the probability density is homogeneously distributed implying that the difusive flux is identically zero. It follows from $\operatorname { E q }$ . (12) that for the particular choice of the magnetic field there should be a flux in the x-direction and no fluxes in the other directions. The x-component of the flux, obtained from Eq. (12), is

$$
\bar { J } _ { x } ( y ) = \rho _ { b } k _ { B } T \frac { \partial B } { \partial y } \frac { \gamma ^ { 2 } - ( q B ) ^ { 2 } } { ( \gamma ^ { 2 } + ( q B ) ^ { 2 } ) ^ { 2 } } ,\tag{13}
$$

where $\rho _ { b }$ is the bulk probability density. Clearly, the numerically obtained flux is in excellent agreement with the analytical prediction (see Fig. 3).

That there are fluxes in the system is clearly inconsistent with thermal equilibrium. However, it does not invalidate the overdamped approximation. Rather, it is a manifestation of the subtle nature of the limiting procedure that yields the overdamped equation. When dealing with singular limits of equations, one can not speak broadly about the correct limiting equation in an absolute sense because the correct limit depends on the observable that one wishes to study with the limiting equation. In the case of the overdamped equation (7), the observable is the position of the particle [12]. It is clear from Fig. 2 that indeed the overdamped equation accurately captures the position statistics of the particle. The computing of flux, however, involves taking the small mass-limit of velocity dependent terms which may result in additional contributions in the limiting procedure which are not present in the overdamped equation. Another observable which involves taking the small-mass limit of velocity dependent terms is entropy production. Previous studies have shown that the overdamped equation does not yield the correct entropy production in the presence of a temperature gradient [15–17].

Since the uniform magnetic field in Sec. III is a special limit of the inhomogeneous magnetic field, we believe that nonwhite noise would also emerge in the case of spatially varying magnetic field. It would be ideal to obtain the correlation matrix of the noise for a spatially varying magnetic field following the same approach as in [18]. However, at present our eforts have not been successful.

![](IMG/8ba427e43618115f69ad241e8f0142db1176f11a843351817524d80771c2b1d4.jpg)  
FIG. 3. Steady state flux in the x-direction as a function of y calculated from Eq. (3) (open squares) with $m = 2 \times 1 0 ^ { - 3 }$ from the overdamped equation (7) (open circles), and from Eq. (13) (red curve). The magnetic field is $B = 8 \sin ( \pi y / 5 ) \div$ zˆ. The flux is calculated by averaging the number of crossings a particle makes per unit area per unit time. The flux from the Langevin equation (3) is identically zero and the probability density is uniform. The overdamped equation violates the equilibrium condition of zero flux. The x and y components of flux are identically zero (not shown).

## V. FOKKER PLANCK EQUATION

The Fokker-Planck equation corresponding to the overdamped equation (7) can be derived using standard methods [3] and is given as

$$
\frac { \partial } { \partial t } Q ( \pmb { r } , t ) = \frac { k _ { B } T } { \gamma } \nabla \cdot ( \pmb { G } ( \pmb { r } ) \nabla Q ( \pmb { r } , t ) ) ,\tag{14}
$$

where $Q ( r , t )$ is the probability density of finding the particle at location r at time t. Alternatively, the Fokker-Planck equation can be obtained by an independent route which does not require the knowledge of the overdamped equation. The derivation, using the method described in Ref. [25], is presented in the appendix B and yields the same equation as in Eq. (14).

That one obtains the same Fokker-Planck equation establishes the validity of the overdamped equation (7) as the correct description of the position of the particle. The advantage of this alternative method of deriving the Fokker-Planck equation is that it also yields an expression for the flux $\boldsymbol { J } ( \boldsymbol { r } , t )$ in the small-mass limit:

$$
\pmb { \boldsymbol { J } } ( \pmb { r } , t ) = - \frac { k _ { B } T } { \gamma } \pmb { G } ( \pmb { r } ) \nabla \boldsymbol { Q } ( \pmb { r } , t ) .\tag{15}
$$


---
> 📄 **Página 6**
---


Though the two fluxes, Eqs. (15) and (12) have diferent dependence on G and $Q ,$ , their divergence is the same which is why both yield the same Fokker-Planck equation. The steady state density distribution can be obtained from Eq. (14) as a uniform distribution. Consistent with thermal equilibrium, the flux in Eq. (15) is identically zero for a uniformly distributed density. This is in contrast to the predictions of $\operatorname { E q . }$ (12) which yields finite fluxes in a uniformly distributed system.

Note that the flux has exactly the same form as in Eq. (9) but with position dependent G. It may seem that one can read of the expression for flux from Eq. (14) by casting the Fokker-Planck equation in the form of a continuity equation $\partial Q / \partial t + \nabla \cdot \boldsymbol J = 0$ . Though this approach yields the correct flux in most of the cases, there can be exceptions where it would not work. For instance if the flux has a constant divergence-free part, which would leave the Fokker-Planck equation unchanged, one cannot uniquely determine the flux from the Fokker-Planck equation alone. This is clearly seen in the case of uniform magnetic field: the Fokker-Planck equation, which is given as $\partial Q / \partial t = k _ { B } T / \gamma \nabla \cdot ( G _ { s } \nabla Q )$ , remains unchanged due to the divergence-free flux $G _ { a } \nabla Q ( \boldsymbol { r } , t )$ (see Fig. 1).

## VI. DISCUSSION AND CONCLUSIONS

In this paper we studied the motion of a Brownian particle subject to Lorentz force in the small-mass limit. We specifically considered the case in which the Lorentz force is position dependent; that is, the applied magnetic field is spatially varying. Spatially varying Lorentz force manifests itself as a position dependent coeficient in the Langevin equation for the velocity variable. One cannot then simply set the mass of the particle to zero to obtain the overdamped equation of motion [12]. When the coeficient multiplying the velocity is position dependent, the small-mass limit of the Langevin equation yields an overdamped equation of motion which has an additional drift term that depends on the gradient of the coeficient. Using existing techniques, we obtained the overdamped Langevin equation of motion of the particle with the additional drift term. We compared the trajectory obtained from the overdamped equation of motion with the trajectory from the velocity Langevin equation in the limit of small mass. We found that whereas the overdamped equation of motion accurately captures the position statistics of the particle, it leads to unphysical fluxes in the system.

That there are unphysical fluxes in the system is clearly inconsistent with thermal equilibrium. However, it does not invalidate the overdamped equation (7). The subtle limiting procedure used to obtain the overdamped equation ensures that the statistics of the position observable are accurately captured [12]. However, it is not suitable for studying velocity-dependent observables such as flux. Previously, It has been shown that the overdamped equation does not yield the correct entropy production in the presence of a temperature gradient [15–17]

The Fokker-Planck equation for the position variable can be obtained by an independent route which does not require the overdamped equation. We find that the Fokker-Planck equation obtained from this method is the same as that from the overdamped equation of motion. This establishes the validity of the overdamped equation as the corect description of the position of the particle. The flux entering the Fokker-Planck equation (Eq. (14)) is unusual in the sense that a density gradient gives rise not only to a flux parallel to it (difusive) but also per pendicular to it (curl like). The unusual form of the flux in Eq. (15) was most recently reported in Ref. [18] in which the authors obtained the overdamped Langevin equation of motion for a Brownian particle in a uniform magnetic field. The authors elegantly demonstrated that this equation has nonwhite noise whose correlation matrix has antisymmetric components. Unfortunately, it is presently not known how to generate such a noise process. We have not been successful to obtain the correla tion matrix of the noise in the case of spatially varying magnetic field.

Although the unusual form of flux has been previously reported, an unambiguous demonstration of such a flux using numerical simulations has been lacking. By numerically integrating the Langevin Eq. (3) with a small mass, we measured the flux directly and confirmed the theoretical predictions. When the magnetic field is uniform, the curl flux is divergence free and does not afect the time evolution of the probability distribution. By only retaining the difusive flux, the resulting Fokker-Planck equation has a (difusion) tensor which is symmetric. However, in a spatially varying magnetic field, the curl flux is not divergence free. Therefore, one has to retain the full tensor in the Fokker-Planck equation. This tensor can not be regarded as a difusion tensor due to the antisymmetric components.

The Fokker-Planck equation often serves as the starting point for theoretical description of nonequilibrium problems such as spinodal decomposition [26, 27], linear response [7, 10, 28], and first passage time problems [29]. It will be very interesting to investigate how the presence of these unusual curl like fluxes afects the dynamics of these phenomena.

## APPENDIX A: CALCULATION OF FLUX

Here we calculate the flux resulting from the overdamped equation of motion (7) using the Novikov rela tion [24]. We denote the position of the particle at time t as r(t) to distinguish it from the spatial position r at which we calculate the flux. The Stratonovich stochastic diferential equation for the position $\mathbf { } r ( t )$ is given as (Eq. (7))

$$
\dot { \pmb { r } } ( t ) = \frac { k _ { B } T } { \gamma } \left( G \nabla G - \nabla G _ { a } \right) + \sqrt { \frac { 2 k _ { B } T } { \gamma } } \pmb { G } ( \pmb { r } ( t ) ) \pmb { \xi } ( t ) .\tag{16}
$$


---
> 📄 **Página 7**
---


The flux is calculated using $\begin{array} { r l } { \bar { \boldsymbol { J } } ( \boldsymbol { r } , t ) } & { { } = } \end{array}$ $\left. \dot { \pmb { r } } ( t ) \delta ^ { ( 3 ) } ( \pmb { r } ( t ) - \pmb { r } ) \right. = \bar { \pmb { J } } ^ { ( 1 ) } ( \pmb { r } ) + \bar { \pmb { J } } ^ { ( 2 ) } ( \pmb { r } )$ , where $\bar { \pmb J } ^ { ( 1 ) }$ is the contribution to the flux from the deterministic part of the equation for ${ \dot { \pmb { r } } } ( t )$ and $\bar { \boldsymbol { J } } ^ { ( 2 ) }$ from the stochastic part. $\bar { \mathbf { J } } ^ { ( 1 ) }$ can be calculated in a straightforward fashion

as

$$
\begin{array} { l } { { \displaystyle { \boldsymbol { J } } ^ { ( 1 ) } ( { \boldsymbol { r } } ) = \frac { k _ { B } T } { \gamma } \left. \left( G ( { \boldsymbol { r } } ( t ) ) \nabla G ( { \boldsymbol { r } } ( t ) ) - \nabla G _ { a } ( { \boldsymbol { r } } ( t ) ) \right) \delta ^ { ( 3 ) } \left( { \boldsymbol { r } } ( t ) - { \boldsymbol { r } } \right) \right. } } \\ { { \displaystyle ~ = \frac { k _ { B } T } { \gamma } \left( G ( { \boldsymbol { r } } ) \nabla G ( { \boldsymbol { r } } ) - \nabla G _ { a } ( { \boldsymbol { r } } ) \right) \bar { Q } ( { \boldsymbol { r } } , t ) , \qquad ( 1 7 ) } } \end{array}
$$

where ${ \bar { Q } } ( \pmb { r } , t ) = \left. \delta ^ { ( 3 ) } ( \pmb { r } ( t ) - \pmb { r } ) \right.$ is the probability density at r.

The calculation of $\bar { \pmb J } ^ { ( 2 ) }$ uses the Novikov relation and is presented below. In the derivation below we have used the following [30]:

$$
\frac { \delta } { \delta \xi _ { \alpha } ( t ) } \int _ { 0 } ^ { t } d s G _ { \nu \beta } ( \pmb { r } ( s ) ) \xi _ { \beta } ( s ) = \frac { 1 } { 2 } G _ { \nu \alpha } ( \pmb { r } ( t ) ) .\tag{18}
$$

We calculate the flux component wise. The α-component of the flux $\bar { \boldsymbol { J } } ^ { ( 2 ) }$ can be written as

$$
\begin{array} { r l } & { \bar { J } _ { \mathrm { c o } } ^ { ( 2 ) } ( \boldsymbol { r } , t ) = \sqrt { \frac { 2 k _ { B } T } { \gamma } } \left. C _ { \mathrm { c o s } } ( \boldsymbol { r } ( t ) ) \xi _ { s } ( t ) \delta ^ { ( 3 ) } ( \boldsymbol { r } ( t ) - \boldsymbol { r } ) \right. } \\ & { \quad \quad = \sqrt { \frac { 2 k _ { B } T } { \gamma } } \left. \frac { \delta } { \delta \delta ( \delta ( t ) ) } \left( G _ { \mathrm { c o s } } ( \boldsymbol { r } ( t ) ) \delta ^ { ( 3 ) } ( \boldsymbol { r } ( t ) - \boldsymbol { r } ) \right) \right. } \\ & { \quad \quad = \sqrt { \frac { 2 k _ { B } T } { \gamma } } \left. \frac { \delta \rho _ { \mathrm { v o l } } ( t ) } { \delta \delta ( \delta ( t ) ) } \frac { \delta } { \rho ( \delta ( t ) ) } ( G _ { \mathrm { c o s } } ( \boldsymbol { r } ( t ) ) \delta ^ { ( 3 ) } ( \boldsymbol { r } ( t ) - \boldsymbol { r } ) \right. \right. } \\ & { \quad \quad = \frac { k _ { B } T } { \gamma } \left. G _ { \mathrm { c o s } } ( \boldsymbol { r } ( t ) ) \left( G ^ { ( 3 ) } ( \boldsymbol { r } ( t ) - \boldsymbol { r } ) \frac { \delta } { \rho _ { \mathrm { v o l } } ( t ) } G _ { \mathrm { c o s } } ( \boldsymbol { r } ( t ) ) + G _ { \mathrm { c o s } } ( \boldsymbol { r } ( t ) ) \frac { \delta } { \partial \boldsymbol { r } ( t ) } \delta ^ { ( 3 ) } ( \boldsymbol { r } ( t ) - \boldsymbol { r } ) \right. \right. } \\ &  \quad \quad = \frac { k _ { B } T } { \gamma } \left. [ G _ { \mathrm { c o s } } ( \boldsymbol { r } ) \partial _ { s } G _ { \mathrm { c o s } } ( \boldsymbol { r } ) ] G ( \boldsymbol { r } , t ) - \delta _ { \mathrm { c o s } } ( G _ { \mathrm { c o s } } ( \boldsymbol { r } ) G _ { \mathrm { c o s } } ( \boldsymbol { r } ( t ) ) + G _ { \mathrm { c o s } } ( \end{array}\tag{19}
$$

where $\operatorname { E q } .$ . (18) is used in the fourth step of the derivation. Equation (19) can be cast in vector notation as

$$
\bar { \pmb { J } } ^ { ( 2 ) } ( \pmb { r } , t ) = - \frac { k _ { B } T } { \gamma } \left[ \left( \pmb { G } ( \pmb { r } ) \nabla \pmb { G } ( \pmb { r } ) \right) \bar { Q } ( \pmb { r } , t ) + \pmb { G } _ { s } ( \pmb { r } ) \nabla \bar { Q } ( \pmb { r } , t ) \right]\tag{20}
$$

Adding Eqs. (17) and (19), we get

$$
\bar { \pmb J } ( { \pmb r } , t ) = - \frac { k _ { B } T } { \gamma } \left( \nabla G _ { a } ( { \pmb r } ) \bar { Q } ( { \pmb r } , t ) + { \pmb G } _ { s } ( { \pmb r } ) \nabla \bar { Q } ( { \pmb r } , t ) \right) ,\tag{21}
$$

## APPENDIX B: FOKKER-PLANCK DERIVATION

It follows exactly from the Langevin equation (3) that the probability distribution $P ( t ) \equiv P ( r , \boldsymbol { v } , t )$ evolves in time according to [3]

$$
\frac { \partial } { \partial t } P ( t ) = ( L _ { r e v } + L _ { i r r } ) P ( t ) ,\tag{22}
$$

where the time-evolution operator has been split up in a reversible part

$$
L _ { r e v } P ( t ) = - \pmb { v } \cdot \nabla P ( t ) + \frac { q } { m } B ( \pmb { r } ) \nabla _ { \pmb { v } } \cdot [ M \pmb { v } P ( t ) ]\tag{23}
$$

and an irreversible part

$$
L _ { i r r } P ( t ) = \frac { \gamma } { m } \nabla _ { \pmb { v } } \cdot \bigg [ \pmb { v } P ( t ) + \frac { k _ { B } T } { m } \nabla _ { \pmb { v } } P ( t ) \bigg ] .\tag{24}
$$

To derive the Fokker-Planck equation for the position of the particle, we follow the method described in Ref.



---
> 📄 **Página 8**
---

[18, 25]. We first recast Fokker-Planck equation equation (22) as

$$
\frac { \partial } { \partial t } \bar { P } ( t ) = \left( \bar { L } _ { r e v } + \bar { L } _ { i r r } \right) \bar { P } ( t ) ,\tag{25}
$$

where

$$
\bar { P } ( t ) = P ( t ) R ( \pmb { v } ) ^ { - 1 / 2 }\tag{26}
$$

and

$$
\begin{array} { r } { \bar { L } = R ( { \pmb v } ) ^ { - 1 / 2 } L R ( { \pmb v } ) ^ { 1 / 2 } , } \end{array}\tag{27}
$$

where L can be either of the operators in $\operatorname { E q . }$ (22), and

$$
R ( { \pmb v } ) = \bigg ( \frac { m } { 2 \pi k _ { B } T } \bigg ) ^ { 3 / 2 } e ^ { - \frac { m } { 2 k _ { B } T } { \pmb v } ^ { 2 } }\tag{28}
$$

is the solution to $L _ { i r r } R ( \pmb { v } ) = 0$ , normalized such that the integral over v is one. The transformed operators are

$$
\bar { L } _ { i r r } = - \frac { \gamma } { m } { \pmb b } ^ { \dagger } \cdot { \pmb b } ,\tag{29}
$$

$$
\bar { L } _ { r e v } = - \sqrt { \frac { k _ { B } T } { m } } \nabla \cdot \Big ( { b ^ { \dagger } + b } \Big ) + \frac { q } { m } B ( r ) \cdot \Big ( { b ^ { \dagger } \times b } \Big )\tag{30}
$$

where

$$
\pmb { b } = \sqrt { \frac { k _ { B } T } { m } } \nabla _ { \pmb { v } } + \frac { 1 } { 2 } \sqrt { \frac { m } { k _ { B } T } } \pmb { v } ,\tag{31}
$$

$$
\pmb { b } ^ { \dagger } = - \sqrt { \frac { k _ { B } T } { m } } \nabla _ { \pmb { v } } + \frac { 1 } { 2 } \sqrt { \frac { m } { k _ { B } T } } \pmb { v } .\tag{32}
$$

The eigenfunctions of the operator $b _ { \alpha } ^ { \dagger } b _ { \alpha }$ , where α is either $x , y \mathrm { \ o r \ } z .$ are

$$
\psi _ { 0 } ( v _ { \alpha } ) = \left( \frac { m } { 2 \pi k _ { B } T } \right) ^ { 1 / 4 } e ^ { - \frac { m } { 4 k _ { B } T } v _ { \alpha } ^ { 2 } } ,\tag{33}
$$

and

$$
\psi _ { n } ( v _ { \alpha } ) = \frac { \psi _ { 0 } ( v _ { \alpha } ) } { \sqrt { n ! 2 ^ { n } } } H _ { n } \left( \sqrt { \frac { m } { 2 k _ { B } T } } v _ { \alpha } \right) ,\tag{34}
$$

where $H _ { n }$ are Hermite polynomials. The operators $b _ { \alpha } ^ { \dagger }$ and $b _ { \alpha }$ are the raising and lowering operators of the eigenfunctions: $b _ { \alpha } ^ { \dagger } \psi _ { n } \bar { ( } v _ { \alpha } \bar { ) = } \sqrt { n + 1 } \psi _ { n + 1 } \bar { ( } v _ { \alpha } \bar { ) }$ and $b _ { \alpha } \psi _ { n } ( v _ { \alpha } ) =$ ${ \sqrt { n } } \psi _ { n - 1 } ( v _ { \alpha } )$ . The eigenfunctions are orthonormal,

$$
\int _ { - \infty } ^ { \infty } d x \psi _ { n } ( x ) \psi _ { m } ( x ) = \delta _ { n , m } ,\tag{35}
$$

and can be used to expand $\bar { P } ( t )$ :

$$
\bar { P } ( t ) = \sum _ { n _ { x } , n _ { y } , n _ { z } = 0 } ^ { \infty } c _ { n _ { x } , n _ { y } , n _ { z } } \psi _ { n _ { x } } ( v _ { x } ) \psi _ { n _ { y } } ( v _ { y } ) \psi _ { n _ { z } } ( v _ { z } ) ,\tag{36}
$$

where $c _ { n _ { x } , n _ { y } , n _ { z } } = c _ { n _ { x } , n _ { y } , n _ { z } } ( \pmb { r } , \pmb { p } , t )$

Without loss of generality, the magnetic field is oriented along the z direction and $\boldsymbol { B } ( \boldsymbol { r } ) = \boldsymbol { B } ( \boldsymbol { r } ) \boldsymbol { \hat { z } }$ . Equation (25) together with the orthonormality of the eigenfunctions yields an hierarchy of equations for the functions $c _ { n _ { x } , n _ { y } , n _ { z } }$ called a Brinkman hierarchy [31]:

$$
\begin{array} { l } { \displaystyle \frac { \partial } { \partial t } c _ { n _ { x } , n _ { y } , n _ { z } } = - \frac { \gamma } { m } c _ { n _ { x } , n _ { y } , n _ { z } } ( n _ { x } + n _ { y } + n _ { z } ) - D \cdot \left[ \sqrt [ ] { n _ { y } + 1 } c _ { n _ { x } , n _ { y } + 1 , n _ { z } } \right] - D \cdot \left[ \sqrt [ ] { \sqrt { n _ { z } } } c _ { n _ { x } , n _ { y } - 1 , n _ { z } } \right] } \\ { \displaystyle + \frac { q B ( r ) } { m } \sqrt { n _ { x } ( n _ { y } + 1 ) } c _ { n _ { x } - 1 , n _ { y } + 1 , n _ { z } } - \frac { q B ( r ) } { m } \sqrt { ( n _ { x } + 1 ) n _ { y } } c _ { n _ { x } + 1 , n _ { y } - 1 , n _ { z } } , } \end{array}\tag{37}
$$

where $\begin{array} { r } { D = \sqrt { \frac { k _ { B } T } { m } } \nabla } \end{array}$

The probability density for the position and orientation, $Q ( t ) \equiv Q ( r , t )$ , is given by the first expansion coefficient:

$$
\begin{array} { l } { \displaystyle Q ( t ) = \int d v P ( t ) } \\ { \displaystyle \ } \\ { \displaystyle = \int d v \bar { P } ( t ) \psi _ { 0 } ( v _ { x } ) \psi _ { 0 } ( v _ { y } ) \psi _ { 0 } ( v _ { z } ) } \\ { \displaystyle \ } \\ { \displaystyle = c _ { 0 , 0 , 0 } . } \end{array}\tag{38}
$$

The order of the coeficient functions $\begin{array} { r l } { c _ { n _ { x } , n _ { y } , n _ { z } } } & { { } = } \end{array}$

$\mathcal { O } ( m ^ { \frac { 1 } { 2 } ( n _ { x } + n _ { y } + n _ { z } ) } )$ and up to leading order in m, $\partial _ { t } c _ { n _ { x } , n _ { y } , n _ { z } } ~ = ~ 0$ for $n _ { x } + n _ { y } + n _ { z } > 0$ . Up to leading order in m Eq. (37) is closed and can now be written as

$$
\frac { \partial } { \partial t } c _ { 0 , 0 , 0 } = - \sqrt { \frac { k _ { B } T } { m } } \nabla \cdot \mathbf { c } _ { 1 } ,\tag{39}
$$

and

$$
\Gamma \pmb { c } _ { 1 } = - \sqrt { m k _ { B } T } \nabla c _ { 0 , 0 , 0 } ,\tag{40}
$$

where

$$
\pmb { c } _ { 1 } = \left[ \begin{array} { c } { c c c c } { c _ { 1 , 0 , 0 } } \\ { c _ { 0 , 1 , 0 } } \\ { c _ { 0 , 0 , 1 } } \end{array} \right] \mathrm { ~ a n d ~ } \Gamma = \left[ \begin{array} { c c c c } { \gamma } & { - q B ( r ) } & { 0 } \\ { q B ( r ) } & { \gamma } & { 0 } \\ { 0 } & { 0 } & { \gamma } \end{array} \right] .
$$


---
> 📄 **Página 9**
---


The matrix Γ is the sum of γ1 and the cross product with $B ( \pmb { r } )$ , where in this case $\boldsymbol { B } ( \boldsymbol { r } ) ~ = ~ B ( r ) \hat { \boldsymbol { z } }$ . In the general case of magnetic field as $B ( r ) ~ = ~ B ( r ) n$ where n is a unit vector, the friction matrix is given as $\Gamma ( r ) = ( \gamma { \bf 1 } + q B ( r ) M )$ . The elements of the matrix M are given as $M _ { \alpha \beta } = - \epsilon _ { \alpha \beta \nu } n _ { \nu }$ , where $\epsilon _ { \alpha \beta \nu }$ is the totally antisymmetric Levi-Civita symbol in three dimensions and $n _ { \nu }$ is ν-component of n for the Cartesian index ν.

[1] P. Langevin, Compt. Rendus 146, 530 (1908).

[2] V. Balakrishnan, Elements of nonequilibrium statistical mechanics (Ane Books, 2008).

[3] C. Gardiner, Stochastic methods, 4th ed. (springer Berlin, 2009) Chap. 4.

[4] J. M. Brader and M. Kr¨uger, Molecular Physics 109, 1029 (2011).

[5] M. E. Cates and J. Tailleur, Epl 101, 1 (2013).

[6] T. F. Farage, P. Krinninger, and J. M. Brader, Physical Review E 91, 1 (2015).

[7] A. Sharma and J. M. Brader, Journal of Chemical Physics 145, 161101 (2016).

[8] J. Stenhammar, R. Wittkowski, D. Marenduzzo, and M. E. Cates, Science Advances 2, 1 (2016).

[9] A. Sharma, R. Wittmann, and J. M. Brader, Physical Review E 95, 012115 (2017).

[10] A. Sharma and J. M. Brader, Physical Review E 96, 032604 (2017).

[11] H. D. Vuijk, A. Sharma, D. Mondal, J. U. Sommer, and H. Merlitz, Physical Review E 97, 1 (2018).

[12] S. Hottovy, A. McDaniel, G. Volpe, and J. Wehr, Communications in Mathematical Physics 336, 1259 (2015).

[13] G. Volpe and J. Wehr, Reports on Progress in Physics 79, 053901 (2016).

[14] A. W. C. Lau and T. C. Lubensky, Physical Review E 76 (2007).

[15] A. Celani, S. Bo, R. Eichhorn, and E. Aurell, Physical review letters 109, 260603 (2012).

[16] R. Marino, R. Eichhorn, and E. Aurell, Physical Review

The flux in position space is

$$
J ( \pmb { r } , t ) = \int d \pmb { v } \pmb { v } P ( \pmb { r } , \pmb { v } , t )\tag{41}
$$

which can be calculated by using Eq. (36) and $\begin{array} { r } { v _ { \alpha } \psi _ { 0 } ( v _ { \alpha } ) = \sqrt { \frac { T } { m } } \psi _ { 1 } ( v _ { \alpha } ) \colon } \end{array}$

$$
\begin{array} { l } { \displaystyle { J ( \boldsymbol { r } , t ) = \sqrt { \frac { k _ { B } T } { m } } c _ { 1 } ( \boldsymbol { r } , t ) } } \\ { = \displaystyle { - k _ { B } T \Gamma ^ { - 1 } \nabla Q ( t ) } } \end{array}\tag{42}
$$

So the equation for the probability density $Q ( t ) \equiv Q ( r , t )$ is

$$
\begin{array} { l } { \displaystyle \frac { \partial } { \partial t } Q ( t ) = - \nabla \cdot J ( r , t ) } \\ { \displaystyle = k _ { B } T \nabla \cdot \left( \Gamma ^ { - 1 } \nabla Q ( t ) \right) , } \end{array}\tag{43}
$$

where $\Gamma ^ { - 1 } ( r )$ is given by Eq. (6).

E 93, 012132 (2016).

[17] J. Birrell, Journal of Statistical Physics 173, 1549 (2018).

[18] H. M. Chun, X. Durang, and J. D. Noh, Physical Review E 97, 1 (2018).

[19] C. Kwon, P. Ao, and D. J. Thouless, Proceedings of the National Academy of Sciences of the United States of America 102, 13029 (2005).

[20] J. Wang and B. Yuan, Physica A: Statistical Mechanics and its Applications 462, 898 (2016).

[21] S. Cerrai and M. Freidlin, Journal of Statistical Physics 144, 101 (2011).

[22] M. Freidlin and M. Weber, Journal of Statistical Physics 147, 565 (2012).

[23] S. Hottovy, G. Volpe, and J. Wehr, Journal of Statistical Physics 146, 762 (2012).

[24] E. Novikov, Sov. Phys. JETP 20, 1290 (1965).

[25] H. Risken, The Fokker-planck Equation, 2nd ed. (Springer, 1989) Chap. 10.

[26] A. J. Archer and R. Evans, Journal of Chemical Physics 121, 4246 (2004).

[27] H. D. Vuijk, J. M. Brader, and A. Sharma, arXiv preprint arXiv:1810.01714 (2018).

[28] H. Merlitz, H. D. Vuijk, J. Brader, A. Sharma, and J. U. Sommer, Journal of Chemical Physics 148, 194116 (2018).

[29] H. D. Vuijk, J. M. Brader, and A. Sharma, Soft matter 15, 1319 (2019).

[30] R. Fox, Physical Review A 33, 467 (1986).

[31] H. Brinkman, Physica 22, 29 (1956).