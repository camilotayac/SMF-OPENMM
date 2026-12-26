---
pdf_source: 'vuijk-2019-lorentz-anisotropic-diffusion.pdf'
converted_at: '2026-12-24T05:23:44.512105'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 154.31
---



---
> 📄 **Página 1**
---

# Nondifusive Fluxes in Brownian System with Lorentz Force

I. Abdoli,<sup>1</sup> H.D. Vuijk,<sup>1</sup> J.U. Sommer,<sup>1,</sup> <sup>2</sup> J.M. Brader,<sup>3</sup> and A. Sharma<sup>1,</sup> <sup>2,</sup> <sup>∗</sup>

<sup>1</sup>Leibniz-Institut f¨ur Polymerforschung Dresden, Institut Theorie der Polymere, 01069 Dresden, Deutschland <sup>2</sup>Technische Universit¨at Dresden, Institut f¨ur Theoretische Physik, 01069 Dresden, Deutschland <sup>3</sup>Department de Physique, Universit´e de Fribourg, CH-1700 Fribourg, Suisse

The Fokker-Planck equation provides complete statistical description of a particle undergoing random motion in a solvent. In the presence of Lorentz force due to an external magnetic field, the Fokker-Planck equation picks up a tensorial coeficient, which reflects the anisotropy of the particle’s motion. This tensor, however, can not be interpreted as a difusion tensor; there are antisymmetric terms which give rise to fluxes perpendicular to the density gradients. Here, we show that for an inhomogeneous magnetic field these nondifusive fluxes have finite divergence and therefore afect the density evolution of the system. Only in the special cases of a uniform magnetic field or carefully chosen initial condition with the same symmetry as the magnetic field can these fluxes be ignored in the density evolution.

arXiv:1908.03101v1 [cond-mat.stat-mech] 8 Aug 2019

## I. INTRODUCTION

Often one is interested in the slow degree of freedom, which in this case is the position of the particle. The time scale at which velocity correlations decay, $\tau = m / \gamma$ is generally much smaller than the difusion time scale of the particle. Since for times $t > > \tau$ the velocity decouples with the position, an equation for the position degrees of freedom alone can be obtained. This equation, referred to as the overdamped equation, is obtained by taking the small-mass limit of Eq. (1) [4–7]. It has become common practise to start with the overdamped equation of motion as the model of the system under study [8–13]. Whereas the Langevin equations are convenient for simulations, a statistical description is often preferred for theoretical analysis. To this end one derives the Fokker-Planck equation for the position degrees of freedom, which for a Brownian particle subject to inhomogeneous Lorentz force, is given as [2, 5]

While the efect of the Lorentz force on the properties of materials has been thoroughly studied in the context of solid-state physics, much less is known about its influence on soft-matter systems which are dominated by overdamped dynamics. This becomes particularly interesting in light of the recent finding that the Lorentz force induces a particle flux perpendicular to density gradients, thus preventing a difusive description of the dynamics [1, 2]. In this paper, we study the unusual fluxes induced by the Lorentz force and their efect on the nonequilibrium dynamics of the system.

Consider a single charged Brownian particle in a magnetic field B(r). Let n be the unit vector in the direction of the magnetic field, and $B ( \pmb { r } )$ be the magnitude. Due to the magnetic field, the particle is subjected to the Lorentz force $q { \pmb v } \times { \pmb B } ( { \pmb r } )$ , where v is its velocity. The dynamics of the particle are described by the following Langevin equation [3]:

$$
\frac { \partial P ( \pmb { r } , t ) } { \partial t } = \nabla \cdot \big [ \pmb { D } ( \pmb { r } ) \nabla P ( \pmb { r } , t ) \big ] ,\tag{3}
$$

$$
\begin{array} { c } { { \dot { \pmb { r } } ( t ) = \pmb { v } ( t ) , } } \\ { { m \dot { \pmb { v } } ( t ) = - \gamma \pmb { v } + q \pmb { v } \times \pmb { B } ( \pmb { r } ) + \sqrt { 2 \gamma k _ { B } T } \pmb { \xi } ( t ) , } } \end{array}\tag{1}
$$

where $P ( \pmb { r } , t )$ is the probability density and the tensor $D ( r )$ is given as

$$
\begin{array} { l } { { \displaystyle { D ( \pmb { r } ) = D \left[ \left( { \bf 1 } + \frac { \kappa ^ { 2 } ( { \pmb { r } } ) } { 1 + \kappa ^ { 2 } ( { \pmb { r } } ) } { \cal M } ^ { 2 } \right) - \frac { \kappa ( { \pmb { r } } ) } { 1 + \kappa ^ { 2 } ( { \pmb { r } } ) } { \cal M } \right] } } } \\ { { \mathrm { } ~ = D _ { s } ( { \pmb { r } } ) + D _ { a } ( { \pmb { r } } ) } , } \end{array}\tag{4}
$$

where r is the position of the particle, m is the mass of the particle, q is the charge, γ is the friction coeficient, $k _ { B }$ is the Boltzmann constant, T is the temperature and ξ(t) is Gaussian white noise with zero mean and time correlation $\langle \pmb { \xi } ( t ) \pmb { \xi } ^ { T } ( t ^ { \prime } ) \rangle = \mathbf { 1 } \delta ( t - t ^ { \prime } )$ . One can rewrite the Langevin equation in terms of the position dependent matrix ${ \boldsymbol { \Gamma } } ( { \boldsymbol { r } } ) = \gamma \mathbf { 1 } + q B ( { \boldsymbol { r } } ) M$ as

where $D = k _ { B } T / \gamma$ is the coeficient of a freely difusing particle and $\kappa ( { \pmb r } ) = q B ( { \pmb r } ) / \gamma$ is a parameter quantifying the strength of Lorentz force relative to frictional force [14]. D and $D _ { a }$ are the symmetric and antisymmetric parts of the tensor D, which refer to the first and second terms of Eq. (3), respectively. The flux in the system is [1, 2]

$$
m \dot { \pmb { v } } ( t ) = - \Gamma ( \pmb { r } ) \pmb { v } + \sqrt { 2 \gamma k _ { B } T } \pmb { \xi } ( t ) ,\tag{2}
$$

where M is a matrix with elements $M _ { \alpha \beta } = - \epsilon _ { \alpha \beta \nu } n _ { \nu } ,$ with $\epsilon _ { \alpha \beta \nu }$ the totally antisymmetric Levi-Civita symbol in three dimensions and $n _ { \nu }$ is ν-component of n for the Cartesian index ν.

$$
\begin{array} { r } { \boldsymbol { J } ( \boldsymbol { r } , t ) = - \boldsymbol { D } ( \boldsymbol { r } ) \nabla \boldsymbol { P } ( \boldsymbol { r } , t ) . } \end{array}\tag{5}
$$

The symmetric tensor $\ b { D _ { s } }$ is the difusion tensor and gives rise to the difusive fluxes $\begin{array} { r l } { J _ { s } ( \pmb { r } , t ) } & { { } = } \end{array}$ $- D _ { s } ( \pmb { r } ) \nabla P ( \pmb { r } , t )$ along the density gradient. It is known that the motion of a Brownian particle is anisotropic in presence of magnetic field [15]. The components of $D _ { s }$ along and perpendicular to the field are D and $D / ( 1 + \kappa ^ { 2 } )$ , respectively.

∗ sharma@ipfdd.de



---
> 📄 **Página 2**
---

The Fokker-Planck equation (3) is unusual due to the presence of the antisymmetric tensor $D _ { a }$ . This tensor captures the physical property of the Lorentz force that it curves the trajectory of a moving charge without performing work on it. More precisely, there exist fluxes $J _ { a } ( \pmb { r } , t ) = - D _ { a } ( \pmb { r } ) \nabla P ( \pmb { r } , t )$ , which are perpendicular to the density gradient [1, 2]. The presence of these nondiffusive fluxes makes the dynamics fundamentally diferent from purely difusive. In this paper, we study the efect of these fluxes on the nonequilibrium dynamics of a system whose probability density evolves according to Eq. (3). We show that for inhomogeneous magnetic field, nondiffusive fluxes can significantly afect the density evolution. This is the main result of the paper. Only in the special cases of the uniform magnetic field or carefully chosen initial condition with the same symmetry as the magnetic field, can these fluxes be ignored in the dynamics of the probability distribution.

We have intentionally omitted writing overdamped equation obtained from the small-mass limit of Eq. (1). The overdamped equation has been derived in the past and shown to describe accurately the position statistics of the particle [5, 16, 17]. However, it has been shown recently that the overdamped equation is not suited for velocity-dependent quantities like flux and entropy production [2]. This is a subtle consequence of the smallmass limit [5] and was the main focus of Ref. [2]. The Fokker-Planck equation, however, provides an accurate description of both the position statistics and the fluxes in the system.

We take the following approach: We initialise the system into a nonequilibrium configuration and let it evolve in time according to Eq. (3). We numerically obtain the total fluxes, difusive fluxes, and nondifusive fluxes. We then only retain the symmetric part of the tensor D and let the system evolve in time. Since in the latter the nondifusive fluxes are ignored, a comparison of the density evolution provides insight into the role of these fluxes in the dynamical evolution of the system.

## II. NONDIFFUSIVE FLUXES IN MAGNETIC FIELD

Here we consider a system with reflecting boundaries; The particles can not escape the confining geometry R, hence we require $\pmb { n } _ { b } \cdot \pmb { J } ( \pmb { r } , t ) = 0$ for $\pmb { r } \in S .$ , the boundary of $R ,$ where $\mathbf { \nabla } _ { \mathbf { \eta } ^ { n _ { b } } }$ is normal to S [4]. The magnetic field is applied in the z direction. Because the Lorentz force does not afect the motion in the z direction, we restrict our analysis to the motion in the xy plane. This efectively reduces the problem to two dimensions. All the results are obtained by numerically solving the Fokker-Planck equation (3). Using a central diference method we discretise the Fokker-Planck equation as follows:

$$
\begin{array} { r l } & { \frac { P \left( i \Delta x , j \Delta y ; t + \Delta t \right) - P \left( i \Delta x , j \Delta y ; t \right) } { \Delta t } = } \\ & { - \left[ \frac { J _ { x } \left( \left( i + 1 \right) \Delta x , j \Delta y ; t \right) - J _ { x } \left( \left( i - 1 \right) \Delta x , j \Delta y ; t \right) } { 2 \Delta x } \right. } \\ & { + \left. \frac { J _ { y } \left( i \Delta x , \left( j + 1 \right) \Delta y ; t \right) - J _ { y } \left( i \Delta x , \left( j - 1 \right) \Delta y ; t \right) } { 2 \Delta y } \right] } \end{array}\tag{6}
$$

where i and $j$ are integers, $\Delta x$ and $\Delta y$ are, respectively, the grid sizes in x and y directions, and $\Delta t$ is the integration time step which is fixed to $\Delta t = 5 \times 1 0 ^ { - 5 }$ in this paper. At the boundaries of the system we use forward and backward diferences. Our system is a rectangular box of size $L _ { x } \times L _ { y }$ , where $L _ { x }$ and $L _ { y }$ are the lengths in x and $y$ directions, respectively. Similarly, the fluxes are calculated numerically as

$$
\begin{array} { r l } & { J _ { x } ( i \Delta x , j \Delta y ; t ) = } \\ & { - \left[ D _ { x x } \frac { P \left( ( i + 1 ) \Delta x , j \Delta y ; t \right) - P \left( ( i - 1 ) \Delta x , j \Delta y ; t \right) } { 2 \Delta x } \right. } \\ & { \left. + D _ { x y } \frac { P \left( i \Delta x , ( j + 1 ) \Delta y ; t \right) - P \left( i \Delta x , ( j - 1 ) \Delta y ; t \right) } { 2 \Delta y } \right] } \end{array}\tag{a}
$$

$$
\begin{array} { r l } & { J _ { y } ( i \Delta x , j \Delta y ; t ) = } \\ & { - \left[ D _ { y x } \frac { P \left( ( i + 1 ) \Delta x , j \Delta y ; t \right) - P \left( ( i - 1 ) \Delta x , j \Delta y ; t \right) } { 2 \Delta x } \right. } \\ & { \left. + D _ { y y } \frac { P \left( i \Delta x , ( j + 1 ) \Delta y ; t \right) - P \left( i \Delta x , ( j - 1 ) \Delta y ; t \right) } { 2 \Delta y } \right] } \end{array}\tag{}
$$

Here $D _ { x x }$ and $D _ { y y }$ are the symmetric diagonal terms which together with the antisymmetric terms $D _ { x y }$ and $D _ { y x }$ form tensor D. For the numerical calculations we fix the difusion coeficient $D = 1$ and $\Delta x = \Delta y = 0 . 0 1$ throughout this paper. Time is measured in units of $\gamma / k _ { B } T$ , which is the time the particle takes to difuse over a unit distance.

After initialising the system into a nonequilibrium configuration, we let it evolve in time according to Eq. (3) and numerically obtain the fluxes (i.e., the total fluxes, difusive and nondifusive fluxes) in the system.

## A. Constant Magnetic Field

We first consider a system subjected to a constant magnetic field. The particles are initially uniformly distributed in a circle of radius 1 centred at , respectively origin. For a constant magnetic field only the difusive fluxes contribute to the time evolution of the density probability. This is due to the antisymmetry of $D _ { a }$ which implies that $\nabla \cdot J _ { a } ( r , t ) = D _ { a } \nabla ^ { 2 } \dot { P } ( r , t ) = 0$ , that is the nondifusive fluxes have a zero-divergence.

Figures 1(a) and (b) show, respectively, the results for the density and fluxes in the system at time $t = 1 . 0$



---
> 📄 **Página 3**
---

![](IMG/74b6176e3b5a38832f251b755f435fa611f41110abff013629ac7a1d59785d4d.jpg)

![](IMG/43361ab218ad72cab09cae6b867f011107dc5abef9e4816d4ecb0f3151205d20.jpg)

![](IMG/5602df60c88965763505695acbb6f5ada8e07c1b80fe71be59bd38e703be7354.jpg)

![](IMG/1bd03f6f158bc3d735627d73c609041681e7973d53875678c1e664cedd63010a.jpg)  
FIG. 1. Constant magnetic field. (a) Density distribution in the system at time $t = 1 . 0$ obtained from $\operatorname { E q } .$ (3) with $\kappa = 2$ . The system size is \$5 \times 5$ . (b) Total fluxes in the system (Eq. (5)). The decomposition of the total flux into difusive and nondifusive components is shown in (c) and (d), respectively. The nondifusive fluxes are perpendicular to the density gradients and purely rotational. Since these fluxes are divergence free, they do not afect the time evolution of the probability density.

Clearly the flux has radial and rotational components. The radial component corresponds to the difusive fluxes in the system which exist along the density gradients (see Fig. 1(c)). The rotational component corresponds to the nondifusive fluxes which are perpendicular to the density gradients (see Fig. 1(d)). Since these nondifusive fluxes are divergence free, they do not afect the density evolution. This, however, does not mean that the dy namics of this system are the same as that of a system with only the symmetric tensor. In fact, that there are nondifusive fluxes present in the system, makes the dynamics distinct from a purely difusive system. For the particular case of constant magnetic field, nondifusive fluxes can be ignored in studying the density evolution in the system. This has been previously shown by some of the coauthors of this study in Ref. [2] by integrating the Langevin equation (1) with a small mass. Interestingly, the nondifusive fluxes are reminiscent of the Corbino effect in conductors [18] (see Fig. 1(d)): When a disc carrying radial current is subjected to magnetic field in the direction perpendicular to its plane, (additional) circular fluxes are generated.

## B. Radially Symmetric Magnetic Field

Figure 2 shows the density and fluxes in the system at time $t ~ = ~ 1 . 0$ for a radially symmetric, Gaussian shaped magnetic field centred at the origin. The particles are initially uniformly distributed in a circle of radius 1 centred at the origin. With this choice, the initial condition and the magnetic field have the same symmetry. This symmetry implies that $P ( r , t ) \equiv P ( r , t )$ where r is the distance from the origin. It then follows that $\nabla \cdot J _ { a } ( r , t ) = \nabla D _ { a } \cdot \nabla P = 0$ because $\nabla D _ { a } ( \pmb r )$ is perpendicular to $\nabla P ( r , t )$ . This means that despite a spatially inhomogeneous magnetic field, the nondifusive fluxes have no contribution to the evolution of the probability density. In this case, one obtains the same density distribution in the system if one considers only the symmetric part of the tensor D. The fluxes, shown in Fig. 2(b), are decomposed into difusive and nondifusive parts in Fig. 2 (c) and (d), respectively. In this case the time evolution of the density distribution is not influ enced by the nondifusive fluxes.



---
> 📄 **Página 4**
---

![](IMG/36d736ba6ba31328ece92b36502a6e8b376b6d45bc02013739014845f63fab38.jpg)

![](IMG/f405ceebeb178f4bfa030544dab0fedf91d58e9d6f9809dfa6a4321a3102af68.jpg)

![](IMG/9adbe047475843d95379dec4266a966e42cda8f86c818dc345e60c86e59c66e7.jpg)

![](IMG/e1c345d2902a4cf20258f46b47a1dd398a9ff5c4c04dbe3e5815b8abb61b6592.jpg)  
FIG. 2. Radially symmetric magnetic field. (a) Density distribution in the system at time t = 1.0 obtained from Eq. (3) with $\kappa = 4 e ^ { - r ^ { 2 } }$ , where r is the distance from the origin. The system size is \$5 \times 5 .$ (b) Total fluxes in the system $\left( \mathrm { E q . \ ( 5 ) } \right)$ . The decomposition of the total flux into difusive and nondifusive components is shown in (c) and (d), respectively. In this special case, the nondifusive fluxes do not influence the density evolution. This implies that on retaining only the symmetric part of D in Eq. (3), the same density distribution is obtained as in (a).

We now show that on slightly displacing the initial configuration with respect to the magnetic field, the nondiffusive fluxes afect the time evolution of the density distribution in the system. Whereas the applied magnetic field is the same as in the previous case, the center of the (circular) initial condition is displaced to (-0.3, -0.3). Figures 3 (a) and (b) show the density of the system at time t = 4.0 obtained from solving Eq. (3) with and without the antisymmetric part of D, respectively. The diference between these two is shown in Fig. 3 (c) which shows that the nondifusive fluxes afect the density evolution. The total flux in the system and its decomposition into difusive and nondifusive fluxes are shown in Figs. (d-e).



---
> 📄 **Página 5**
---

![](IMG/2ab637a147981d614b20970af6de9a77c46fcecdcce97d459cac18f4a9c10fb7.jpg)

![](IMG/8fbea51b2b1ad6ab11f84956ceb23f95cd318f5e50aa51721100686bb19f06dd.jpg)

![](IMG/039c046f54b40f2598e424c8861dcf56cbaeea64d4378a629cfe8d33da428748.jpg)

![](IMG/415aea6bfbcad2acf030061ecf25425ba9f594e093b84492a778059bc0a6a644.jpg)

![](IMG/780667a21cf03ba1b9bd2075d7478ea473c465237a6dcad9a16fdf44a54b7846.jpg)

![](IMG/0c16822548a83c93e33380ca6618db6efe15ac74f0f747fb6367df63efacd9c9.jpg)  
FIG. 3. Radially symmetric magnetic field (same as in Fig. 2) and displaced initial condition. Density and fluxes in the system at time $t = 4 . 0$ obtained from $\operatorname { E q } .$ . (3) with $\kappa = 4 e ^ { - r ^ { 2 } }$ are shown in (a) and (d-f), respectively. The system size is \$5 \times 5 .$ (b) The density distribution obtained from dynamics in which only the symmetric part of the tensor is retained. We have slightly displaced the circular initial condition from the origin (in Fig. 2) to (-0.3, -0.3) here. That the two systems have diferent density distribution is due to the nondifusive fluxes. This diference between the two density distributions is shown in (c). The decomposition of the total flux into difusive and nondifusive components is shown in (e) and (f), respectively. Note that for better visualization, we have chosen larger time here than the previous case.

## C. Rectangular Initial Distribution

Until now we have considered inhomogeneous magnetic field with radial symmetry. We showed that with carefully chosen initial conditions, one can ignore nondifusive fluxes in the density evolution. We now consider the case in which the magnetic field varies along the y direction $\kappa ( y ) = - 1 0 \sin ( \frac { \pi y } { 4 } )$ The particles are initially uniformly distributed in the rectangular region $x \in [ - 1 . 5 , 1 . 5 ] , \ y \in [ - 1 , 1 ]$ in a system of size \$5 \times 4$ Figure 4 shows the density and fluxes at time $t = 1 . 0$ obtained from the full dynamics in (a) and (d-f) and from difusive dynamics in (b), respectively. The total fluxes shown in $\mathrm { F i g . 4 ( d ) }$ , obtained from full dynamics, however appear to be predominantly nondifusive in nature. As can be clearly seen in Fig.4 (e), difusive fluxes are parallel to the density gradient. The efect of the nondifusive fluxes is strikingly evident in the density distribution (see $\mathrm { F i g . ~ 4 ~ ( c ) ) }$ : it becomes distorted under full dynamics in contrast to (b) which remains rectangular.



---
> 📄 **Página 6**
---

![](IMG/93256c1a6ce6c4b1a9b78bd38da7c56b3150810f834d2de236aa6ac5b1b41b36.jpg)

![](IMG/e73e3906b3a699db94d9ef9d328f069564b723a1a1982dfe410db8420581a3c1.jpg)

![](IMG/baeb2135a22e191173fe06135cbdfdb1281f6e101ae1cdc3d76fb6b2da5054d3.jpg)

![](IMG/36ffbfb13297ee065bb4692183fec7060820ac4b12763e533f9f7c43ad5ef25a.jpg)

![](IMG/9bc896e9edfcd5d10c6ecbb87f556eb9e49ee4b0e7b414313633e12fd003ab4b.jpg)

![](IMG/ccd0ce18681f2fb9c1f16f6bf16b9ae65bdf4e3320c24d25a8eff52ee9a231d1.jpg)  
FIG. 4. Magnetic field along y and rectangular initial distribution. Density and fluxes in the system at time $t = 1 . 0$ obtained from Eq. (3) with $\kappa ( y ) = - 1 0 \sin ( \pi y / 4 )$ are shown in (a) and (d-f), respectively. The particles are initially uniformly distributed in the region $x \in [ - 1 . 5 , 1 . 5 ] , \ y \in [ - 1 , 1 ]$ in a system of size \$5 \times 4 .$ The density distribution becomes distorted due to the nondifusive fluxes. (b) The density distribution obtained from dynamics in which only the symmetric part of the tensor is retained. Whereas the difusive fluxes in (e) are perpendicular to the density gradient, nondifusive fluxes, shown in (f), are parallel to the density gradient. The total fluxes, shown in (d), are predominantly nondifusive.

Note that the equilibrium density distribution of the system is independent of the applied magnetic field. For any chosen initial configuration and magnetic field, a uniform probability distribution is obtained in the long-time limit. The same holds for a time-dependent magnetic field. In the supplementary material we show a video which shows the fluxes for a time-dependent, spatially constant magnetic field. For a slowly varying magnetic field, the nondifusive fluxes reverse direction with the polarity of the magnetic field. However, the direction of the difusive fluxes is constant as the system approaches equilibrium.



---
> 📄 **Página 7**
---

## III. DISCUSSION AND CONCLUSION

A charged, Brownian particle, subjected to Lorentz force due to an external magnetic field performs anisotropic motion; the rate of difusion in the plane perpendicular to the magnetic field is reduced whereas the difusion along the direction of the magnetic field is unchanged. On a statistical level, the anisotropy is encoded in the tensorial coeficient of the Fokker-Planck equation for the probability density of the particle. The tensor, however, is not a difusion tensor due to the presence of antisymmetric terms[1, 2]. This feature which is unique to Lorentz force, gives rise to unusual nondifusive fluxes in the system. Density gradients in the system not only result in difusive fluxes along the gradient but also fluxes perpendicular to the gradients. In this paper we studied how these nondifusive fluxes afect the dynamics of the system. We showed that these fluxes make the dynamics distinct from purely difusive dynamics. In particular, we showed that for an inhomogeneous magnetic field these nondifusive fluxes have finite divergence and therefore afect the time evolution of the density. Only in the special cases of a uniform magnetic field or initial condition with the same symmetry as the magnetic field, can these fluxes be ignored in the density evolution.

[1] H.-M. Chun, X. Durang, and J. D. Noh, Emergence of nonwhite noise in langevin dynamics with magnetic lorentz force, Physical Review E 97, 032117 (2018).

[2] H. D. Vuijk, J. M. Brader, and A. Sharma, Anomalous fluxes in overdamped brownian dynamics with lorentz force, Journal of Statistical Mechanics: Theory and Experiment 2019, 063203 (2019).

[3] P. Langevin, Sur la th´eorie du mouvement Brownien, C. R. Acad. Sci. 146, 530 (1908).

[4] C. Gardiner, Stochastic Methods (Springer Berlin, 2009).

[5] S. Hottovy, A. McDaniel, G. Volpe, and J. Wehr, The smoluchowski-kramers limit of stochastic diferential equations with arbitrary state-dependent friction, Communications in Mathematical Physics 336, 1259 (2015).

[6] G. Volpe and J. Wehr, Efective drifts in dynamical systems with multiplicative noise: a review of recent progress, Reports on Progress in Physics 79, 053901 (2016).

[7] H. D. Vuijk, A. Sharma, D. Mondal, J.-U. Sommer, and H. Merlitz, Pseudochemotaxis in inhomogeneous active brownian systems, Physical Review E 97, 042612 (2018).

[8] M. E. Cates and J. Tailleur, When are active brownian particles and run-and-tumble particles equivalent? consequences for motility-induced phase separation, EPL (Europhysics Letters) 101, 20010 (2013).

[9] T. F. Farage, P. Krinninger, and J. M. Brader, Efective interactions in active brownian suspensions, Physical Review E 91, 042310 (2015).

[10] A. Sharma and J. M. Brader, Communication: Greenkubo approach to the average swim speed in active brownian systems (2016).

There are several interesting directions in which this work can be extended. The Fokker-Planck approach can be generalised to a system of interacting particles subjected to an inhomogeneous magnetic field. It is then straightforward to derive a coarse-grained equation for the one-body density and its time evolution within the framework of dynamical density functional theory [19, 20]. It will be interesting to study how nondifusive fluxes afect the phase transition dynamics of a fluid system. It has recently been shown that Lorentz force can induce unusual nonequilibrium steady state in a system of active Brownian particles [14]. It would be interesting to study the dynamics leading to the nonequi librium steady state in such a system.

[11] J. Stenhammar, R. Wittkowski, D. Marenduzzo, and M. E. Cates, Light-induced self-assembly of active rectification devices, Science advances 2, e1501850 (2016).

[12] A. Sharma, R. Wittmann, and J. M. Brader, Escape rate of active particles in the efective equilibrium approach, Physical Review E 95, 012115 (2017).

[13] A. Sharma and J. M. Brader, Brownian systems with spatially inhomogeneous activity, Physical review E 96, 032604 (2017).

[14] H. D. Vuijk, J. U. Sommer, H. Merlitz, J. M. Brader, and A. Sharma, Lorentz forces induce inhomogeneity and fluxes in active systems, arXiv 1908.02577 (2019).

[15] V. Balakrishnan, Elements of Nonequilibrium Statistical Mechanics (Ane Books, 2008).

[16] S. Cerrai and M. Freidlin, Small mass asymptotics for a charged particle in a magnetic field and long-time influence of small perturbations, Journal of Statistical Physics 144, 101 (2011).

[17] M. Freidlin and M. Weber, Perturbations of the motion of a charged particle in a noisy magnetic field, Journal of Statistical Physics 147, 565 (2012).

[18] E. Adams, The hall and corbino efects, in Proc. Am. Phil. Soc, Vol. 54 (1915) pp. 47–51.

[19] A. J. Archer and R. Evans, Dynamical density functional theory and its application to spinodal decomposition, The Journal of chemical physics 121, 4246 (2004).

[20] H. D. Vuijk, J. M. Brader, and A. Sharma, Efect of anisotropic difusion on spinodal decomposition, Soft matter 15, 1319 (2019).