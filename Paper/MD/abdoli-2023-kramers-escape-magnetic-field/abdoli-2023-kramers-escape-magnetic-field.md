---
pdf_source: 'abdoli-2023-kramers-escape-magnetic-field.pdf'
converted_at: '2026-12-24T04:55:21.024879'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 165.06
---



---
> 📄 **Página 1**
---

# Tailoring the escape rate of a Brownian particle by combining a vortex flow with a magnetic field

I. Abdoli,<sup>1,</sup> <sup>a)</sup> H. Löwen,<sup>2</sup> J.-U. Sommer,<sup>1,</sup> <sup>a)</sup> and A. Sharma<sup>1,</sup> <sup>a)</sup>

<sup>1)</sup>Leibniz-Institut für Polymerforschung Dresden, Institut Theorie der Polymere, 01069 Dresden, Germany

<sup>2)</sup>Institut für Theoretische Physik II: Weiche Materie, Heinrich-Heine-Universität Düsseldorf, Düsseldorf, 40225, Germany

(\*Electronic mail: abdoli@ipfdd.de.)

The probability per unit time for a thermally activated Brownian particle to escape over a potential well is in general well-described by Kramers theory. Kramers showed that the escape time decreases exponentially with increasing barrier height. The dynamics slow down when the particle is charged and subjected to a Lorentz force due to an external magnetic field. This is evident via a rescaling of the diffusion coefficient entering as a prefactor in the Kramers escape rate without any impact on the barrier-height-dependent exponent. Here we show that the barrier height can be effectively changed when the charged particle is subjected to an external vortex flow. While the external vortex alone does not affect the mean escape time of the particle, when combined with a magnetic field it effectively pushes the fluctuating particle either radially outside or inside depending on its sign relative to that of the magnetic field. In particular, the effective potential over which the particle escapes can be changed to a flat, a stable, and an unstable potential by tuning the signs and magnitudes of the external vortex and the applied magnetic field. Notably, the last case corresponds to enhanced escape dynamics.

arXiv:2301.00589v1 [cond-mat.stat-mech] 2 Jan 2023

## I. INTRODUCTION

A Brownian particle undergoes erratic motion as a result of its collisions with the solvent molecules. If the particle is being initially put at the bottom of a potential well, the thermal activation of the particle may cause an escape from the potential well over an energetic barrier. Using the flux-overpopulation method<sup>1</sup>, Kramers first derived the escape rate of a Brownian particle over an energy barrier moving in a bistable potential, regardless of what happens after this escape<sup>2</sup>. He showed that the probability per unit time for the particle to escape the potential well exponentially decays with the height of the energy barrier. Kramers derived limiting expressions for weak friction and strong damping and realized a global maximum at some intermediate value of the damping, which is known as Kramers turnover<sup>3–5</sup>. The problem has been generalized to include memory friction<sup>6–8</sup> and athermal fluctuations<sup>9–13</sup> and was extended to quantum field theory<sup>14,15</sup>.

In this work, we study the escape dynamics of a Brownian particle from a harmonic trap which is cut-off at a certain distance in the presence of an external vortex and the Lorentz force due to an external constant magnetic field. Taking advantage of the spatial isotropy in the system we derive an exact expression for the mean first passage time. While the external vortex alone does not affect the escape dynamics, we observe a nontrivial result when an external magnetic field is present: the mean first passage time can be reduced or enhanced. This is attributed to the shape change of the effective potential well. By tuning the external magnetic field or alternatively the strength of the external vortex the effective potential can change shape to a flat, a stable, or an unstable potential. This means that by tuning either parameters the barrier energy over which the particle may escape can be effectively altered to a smaller or larger one whose origin can be understood as follows: the combination of the vortex flow and the magnetic field effectively pushes the fluctuating particle either radially outside or inside depending on their signs. In other words, the combination of the two fields, which individually induces no radial force, gives rise to a radial force.In what follows, we first introduce the model. Next we calculate the mean first passage time, which can be written in terms of an effective potential. We then study the trends of the escape time with respect to the magnetic field strength and the vortex flow and finally we discuss several experimental realizations of the set-up considered here.

While Kramers’ framework and its extensions have been thoroughly studied with the relevant deterministic potential force fields<sup>16–21</sup>, much less is known when the deterministic force is nonconservative, namely when it is not of potential type<sup>22–24</sup>. Recently, by taking into account a nonconservative force in the form of Lorentz force, we have studied the escape dynamics of a two-dimensional Brownian system with broken spatial symmetry via two noises with different strengths<sup>25</sup>. We have shown that while the escape process becomes anisotropic (i.e. particles tend to escape the potential well more along the axis with larger noise strength) due to two different noises, when subjected to an external magnetic field, the spatial symmetry can be restored<sup>25</sup>. However, to our knowledge, it is expected that the escape process is reduced (or unaffected in the direction of the applied magnetic field) by external constant magnetic fields<sup>24,25</sup> which is evident via a rescaling of the diffusion coefficient. It has been shown that the combined influence of a nonconservative force and a magnetic field may cause an instability in the system<sup>26</sup>. Here, taking advantage of such an instability, we show that the Lorentz force due to a constant magnetic field can result in enhanced escape dynamics.

<sup>a)</sup>Also at Technische Universität Dresden, Institut für Theoretische Physik, 01069 Dresden, Germany



---
> 📄 **Página 2**
---

![](IMG/b981cfbb7bf1753fc390d5974ee7604c2cb5d7ae524d841d2edb8427e31a67b8.jpg)  
FIG. 1. A single charged particle diffusing in a two-dimensional harmonic potential $U ( x , \mathbf { \bar { y } } ) \overset { \cdot } { = } k ( x ^ { 2 } + y ^ { 2 } ) / 2$ , shown by concentric contours, with k being its stiffness. The particle is subjected to an external magnetic field B in the −zˆ direction and a nonconservative force $\bar { F _ { n c } } = \varepsilon ( - y , x )$ with ε being its strength. The nonconservative force is shown for $\varepsilon > 0 .$ . The particle can escape the trap when reaches the boundary, truncated at $r = a ,$ , shown by dashed circle, where $r = \sqrt { x ^ { 2 } + y ^ { 2 } }$ is the distance from the origin.

## II. MODEL

We consider an overdamped charged Brownian particle with the charge q subjected to an external magnetic field B in the −zˆ direction. Since the Lorentz force due to the field does not affect the motion of the particle in the z direction, we effectively reduce the system to a two-dimensional one and study the motion of the particle in the xy plane. The particle is trapped in an isotropic potential $U ( x , \mathbf { \bar { y } } ) = k ( x ^ { 2 } + \mathbf { \bar { y } } ^ { 2 } ) / 2$ and undergoes a vortex flow due to the nonconservative force $\begin{array} { r } { { F } _ { n c } = \pmb { \varepsilon } ( - y , x ) ^ { \top } } \end{array}$ . Here k and ε are the stiffness of the potential and the strength of the nonconservative force, respectively. A schematic of the system is shown in Fig. 1. It is experimentally and theoretically known that even statically optically trapped Brownian particles in the overdamped limit represent nonequilibrium behavior characterized by Brownian vortices. This is due to the nonconservative forces generated by optical scattering forces<sup>27–30</sup>. Moreover, by applying a prescribed external vortex flow field such as a rotating bucket to an underdamped Brownian particle one can induce similar terms to the nonconservative force, i.e. −εy and $\varepsilon x ^ { 3 1 }$

It has been shown that the overdamped dynamics of the particle derived by simply setting the inertia term to zero can yield an incorrect description in the presence of a magnetic $\mathrm { \dot { f } e l d } ^ { 3 2 }$ . In this case, the overdamped Langevin equation describing dynamics of the system can be derived using the lowmass approach<sup>25,33,34</sup>, which can be written as

$$
\dot { x } = \frac { 1 } { \gamma ( 1 + \kappa ^ { 2 } ) } \left[ - k x - \varepsilon y + k \kappa y - \varepsilon \kappa x \right] + \xi _ { x } ( t ) ,\tag{1}
$$

$$
\dot { y } = \frac { 1 } { \gamma ( 1 + \kappa ^ { 2 } ) } \left[ - k y + \varepsilon x - k \kappa x - \varepsilon \kappa y \right] + \xi _ { y } ( t ) ,\tag{2}
$$

![](IMG/8523ac6f8bf22fafbdaedeb125d9bb3dca99b241a7c2c7c98c961ba124511ec0.jpg)  
FIG. 2. The effective potential from Eq. (4) for different values of the stiffness $k _ { e f f } = k + \varepsilon \kappa$ . By varying the parameter κ (or ε) the effective potential can change shape to a stable one if $k _ { e f f } > 0 ,$ , a flat one if $k _ { e f f } = 0$ , or to an unstable one if $k _ { e f f } < 0$

where γ is the friction coefficient and $\kappa = q B / \gamma$ is the diffusive Hall parameter quantifying the strength of the Lorentz force relative to the frictional force. We note that κ can be positive or negative depending on the sign of the applied magnetic field. Here $\pmb { \xi } ( t ) ^ { \bullet } = ( \pmb { \xi } _ { x } , \mathbf { \check { \xi } } _ { y } ) ^ { \top }$ is Gaussian nonwhite noise with zero mean and time correlation $\langle \pmb { \xi } ( t ) \pmb { \xi } ^ { \top } ( t ^ { \prime } ) \rangle =$ $T G ^ { - 1 } \delta _ { + } ( t - t ^ { \prime } ) + T ( G ^ { - 1 } ) ^ { \top } \delta _ { - } ( t - t ^ { \prime } )$ where T is the temperature, $G = \gamma \binom { 1 } { - \kappa 1 }$ , and the notations $\delta _ { \pm } ( s = t - t ^ { \prime } )$ are the modified Dirac delta functions which are zero for $s \neq 0$ while $\begin{array} { r } { \int _ { 0 } ^ { \infty } \mathrm { d } s \delta _ { + } ( s ) = \int _ { - \infty } ^ { 0 } \mathrm { d } s \delta _ { - } ( s ) = 1 } \end{array}$ and $\begin{array} { r l } { \int _ { 0 } ^ { \infty } \mathrm { d } s \delta _ { - } ( s ) = } \end{array}$ $\begin{array} { r } { \int _ { - \infty } ^ { 0 } \mathrm { d } s \delta _ { + } ( s ) = 0 } \end{array}$ . Throughout this work we set the Boltzmann constant k to unity. Length and time are measured in units of $\sqrt { T / k }$ and $\gamma / k$ , respectively.

We use Itô calculus to reduce the Langevin equations in Eq. (1) and Eq. (2) to a one-dimensional problem for the variable $r = \sqrt { x ^ { 2 } + y ^ { 2 } }$ , which is given as<sup>35</sup>

$$
\mathrm { d } r = \frac { 1 } { 1 + \kappa ^ { 2 } } \left[ - \frac { k + \varepsilon \kappa } { \gamma } r + \frac { D } { r } \right] \mathrm { d } t + \sqrt { \frac { 2 D } { 1 + \kappa ^ { 2 } } } \eta \left( t \right) \mathrm { d } t ,\tag{3}
$$

where $D = T / \gamma$ is the coefficient of a freely diffusing particle and $\eta ( t )$ is Gaussian white noise with zero mean and the Dirac delta time correlation $\langle \eta ( t ) \eta ( t ^ { \prime } ) \rangle = \delta ( t - t ^ { \prime } )$ . The terms in the square brackets on the right hand side of Eq.(3) describe the force on the the particle due to an effective potential, given as

$$
U _ { e f f } ( r ) = \frac { k _ { e f f } } { 2 \gamma ( 1 + \kappa ^ { 2 } ) } r ^ { 2 } - \frac { D } { 1 + \kappa ^ { 2 } } \log ( r ) ,\tag{4}
$$

where $k _ { e f f } = k + \varepsilon \kappa$ is the stiffness of the effective potential. As it is evident from the effective stiffness, in the absence of the vortex flow the potential simply gets rescaled by the factor \$1 / ( 1 + \kappa ^ { 2 } )$ , as we have shown in the supplemental information of $\mathrm { R e f . } ^ { 2 5 }$ . Moreover, in the absence of the magnetic field there is no effect of the vortex flow on the effective potential and Eq. (4) reduces to the well known results in $\mathrm { R e f . } ^ { 3 5 }$ for a rotationally symmetric Ornstein-Uhlenbeck process in two dimensions. The second term on the right and side comes from the transformation to r and corresponds to an extremely repulsive potential at the origin due to reduced number of states on the circle of radius r. This term influences the motion of the particle only near the origin and is negligible for larger distances as compared to the first term.



---
> 📄 **Página 3**
---

![](IMG/5e0112fecdbb501735728a1434b238ba67301c20e85f5d82ec08aaaa8a01516a.jpg)  
FIG. 3. The mean escape time as a function of the diffusive Hall parameter κ from Eq. (5) and Eq. (7) for different values of the scaled barrier height $\beta \Delta E$ with $\beta = 1 . 0 , \gamma = 1 . 0$ and $\varepsilon = 0 . 2$ . Obviously the mean escape time increases with increasing the barrier height. It can increase or decrease by tuning the parameter κ: the presence of an external vortex field can work together with the applied magnetic field to effectively push the fluctuating particle either radially outside, if $\kappa < - k / \varepsilon$ , or inside, if $\kappa > - k / \varepsilon$ . The former corresponds to the case in which the combination helps the particle to escape. The point $\kappa = 0$ corresponds to unaffected escape time by the external vortex $( \mathrm { i . e . } k _ { e f f } = k )$ . In the inset, we show the mean escape time which is scaled by the mean escape time in the absence of the external vortex $\left. t _ { 0 } \right.$ where the subscript 0 indicates zero strength length of the vortex flow. It implies that the mean escape time can decrease with increasing κ as compared to the mean escape time without the vortex flow.

Figure. 2 represents the scaled effective potential from Eq. (4) for different values of the parameter $k _ { e f f }$ without the logarithmic term. By tuning the diffusive Hall parameter or alternatively the strength of the nonconservative force, the effective potential changes shape: the potential is stable if $k _ { e f f } > 0$ flat if $k _ { e f f } = 0$ , and unstable if $k _ { e f f } < 0$ . It becomes simple quadratic potential in the absence of ε or/and κ.

## III. MEAN ESCAPE TIME

We consider a particle which is trapped in an isotropic potential $U ( x , y )$ which taking advantage of the spatial symmetry whose distance from the origin, $r = | \boldsymbol { r } |$ , can be described by Eq. (3). We are interested in the mean time at which the particle reaches the boundary, truncated at $r = a ,$ , as shown in Fig. 1. As we show in the Appendix A, the mean escape time can be exactly calculated from Eq. (3) which reads

$$
\left. t \right. = \frac { \gamma ( 1 + \kappa ^ { 2 } ) } { 2 k _ { e f f } } \left[ \mathrm { E i } \left( \beta \Delta E _ { e f f } \right) - \log \left( \beta \Delta E _ { e f f } \right) - \gamma _ { E M } \right] ,\tag{5}
$$

![](IMG/5dc4f65bf831114d2b383ba8097b1aa5dc0112c22d28d04039fd2c06c2955505.jpg)  
FIG. 4. The mean escape time with respect to the strength of the conservative force ε from Eq. (5) and Eq. (7) for different values of the scaled barrier heights with $\beta = 1 . 0$ and $\gamma = 1 . 0 .$ The lines with circles and squares correspond to the results with $\kappa = 2 . 0$ and $\kappa =$ $- 2 . 0 ,$ , respectively. The mean escape time can increase or decrease with increasing the strength of the vortex flow, which depends on its sign relative to that of κ and their magnitude compared to the stiffness of the potential k.

if $k _ { e f f } > 0$ corresponding to the effective stable potential and

$$
\langle t \rangle = \frac { \gamma ( 1 + \kappa ^ { 2 } ) } { 2 k _ { e f f } } \left[ - \mathrm { E i } \left( - \beta | \Delta E _ { e f f } | \right) + \log \left( \beta | \Delta E _ { e f f } | \right) + \gamma _ { E M } \right] ,\tag{6}
$$

if $k _ { e f f } < 0$ corresponding to the unstable effective potential where $\beta$ is the inverse of the temperature, $\gamma _ { E M }$ is the Euler-Mascheroni constant, and $\operatorname { E i } ( x )$ is the exponential integral. Here $\Delta E _ { e f f } = \Delta E + \varepsilon \kappa a ^ { 2 } / 2$ is the effective barrier energy which is the real barrier height $\Delta E = k a ^ { 2 } / 2$ augmented by the coupling between the magnitude of the applied magnetic field and the strength of the external vortex. Using the series expansion of the exponential integral at $k _ { e f f } = 0$ for Eq. (5) and Eq. (6), the mean escape time for the effective flat potential reads

$$
\langle t \rangle \sim \frac { ( 1 + \kappa ^ { 2 } ) } { 4 D } a ^ { 2 } ,\tag{7}
$$

which is the mean escape time for a freely diffusing particle scaled by \$1 + \kappa ^ { 2 }$ . In the limit of large barrier heights the exponential integral in Eq. (5) can be expanded and as a consequence the mean escape time reduces to $\langle t \rangle \sim \gamma ( 1 +$ $\kappa ^ { 2 } ) \exp ( \bar { \beta } \Delta E _ { e f f } ) / ( 2 k _ { e f f } \bar { \beta } \Delta \bar { E _ { e f f } } )$ . In the absence of the external vortex, which corresponds to $\varepsilon = 0$ , the result reduces to the Kramers result rescaled by \$1 + \kappa ^ { 2 }$ arising from the trivial rescaling of the diffusion coefficient. The expression becomes the same as the Kramers one when the magnetic field is absent $\kappa = 0$ . This confirms that the external vortex field alone does not affect the mean escape time. The intuitive reason for that is that, for $\kappa = 0 .$ , the presence of a vortex field only changes the azimuthal motion but not the radial one which leaves the redial particle escape unaffected.

Figure 3 shows the mean escape time with respect to the diffusive Hall parameter κ. Obviously it takes the particle longer time to escape over larger barrier heights as is evident in the figure. The magnetic field together with the vortex flow creates additional fluctuations in radial direction which can be directed either outwards or inwards depending on its sign. The former corresponds to the case in which the combination of the vortex flow and the magnetic field helps the particle to escape. The inset shows the mean escape time scaled by the mean escape time in the absence of the external vortex, which is indicated by the subscript 0. The mean escape time can decrease with increasing magnetic field as compared to the mean escape time without the vortex flow and remains almost constant for small barrier height.



---
> 📄 **Página 4**
---

In Fig.4, we show that tuning the strength of the vortex flow is an alternative way to vary the mean escape time which is evident in Eq.(5) and Eq.(6) via the production of the two parameters, i.e. εκ. Therefore the similar trends are expected. The figure represents the mean escape time with respect to the parameter ε for a system with κ = 2.0, denoted by lines with circles, and a system with κ = −2.0, denoted by lines with squares. Our results imply that the mean escape time can be decreased or increased by tuning the vortex flow strength depending on its sign relative to that of the magnetic field and their magnitude compared to the stiffness of the potential k.

## IV. DISCUSSION

In this work, we studied the effect of a vortex flow on the escape dynamics of a Brownian magneto-system made of single charged Brownian particle subjected to an external magnetic field. We expressed the potential in an effective form which can change shape to a stable, a flat, or an unstable potential depending on the stiffness of the effective potential. Taking advantage of the spatial isotropy in the system we obtained an exact expression for the mean escape time. In the absence of the external vortex, exerted by the nonconservative force, the Lorentz force due to the external magnetic field slows down the dynamics of the system without any qualitative change, which is evident via the trivial rescaling of the diffusion coefficient. We showed that while the external vortex alone does not affect the mean escape time, when coupled to the magnetic field it can enhance or reduce the escape time: this is intuitive as the magnetic field together with the vortex flow creates additional fluctuations in radial direction which can be directed either outwards or inwards depending on its sign. In other words, the combination of the two fields, which individually induces no radial force, gives rise to a radial force. We showed that the barrier over which the particle escapes can be effectively changed to a larger or smaller one depending on the relative signs of the strength of the vortex flow and the applied magnetic field as well as their magnitude compared to the stiffness of the potential in which the particle is trapped. Moreover, the trap can be effectively switched-off by an appropriate sign and value of the magnetic field.

A possible experimental realisation is to trap the particle using optical tweezers either in a radio-frequency plasma sheath with a vertical magnetic field<sup>37,38</sup> or in a rotating frame of reference. By rotating the reference frame a Coriolis force can be induced which acts the same as the Lorentz force due to an external magnetic field<sup>39–41</sup>. As it has been shown that even statically optically trapped Brownian particles undergoe a nonconservative force induced by optical scattering forces<sup>27–30,36</sup>, we expect that the study of the enhanced escape dynamics does not require an additional external vortex. Another possibility is to apply a rotating bucket to an underdamped Brownian particle which induces similar terms to the nonconservative force in the overdamped limit<sup>31</sup>.

From a future perspective, it could be interesting to study the escape dynamics of an opposite charged dimer<sup>42</sup>. In the limit of low persistence length, an active chiral particle follows curved trajectories, similar to the Brownian motion of a charged particle<sup>43,44</sup> under a magnetic field. Therefore, another study of interest would be the escape dynamics of a chiral active Brownian particle in the presence of an external vortex. Finally, it could be interesting to study how an external magnetic field can affect an active turnover for an active particle in a bistable potential<sup>45</sup>–an optimal correlation time where the transition rate is maximized– and how an external vortex influences new turnovers observed in the presence of a fluctuating magnetic field<sup>22,23</sup>.

## ACKNOWLEDGMENTS

A. Sharma and H. Löwen acknowledge the support by the Deutsche Forschungsgemeinschaft (DFG) within the projects SH 1275/3-1 (A.S.) and LO 418/25-1 (H.L.).

## DATA AVAILABILITY STATEMENT

The data that support the findings of this study are available from the corresponding author upon reasonable request.

## AUTHOR DECLARATIONS

The authors have no conflicts to disclose.

## Appendix A: Derivation of the mean escape time

The main purpose of this section is to derive the mean escape time in Eq. (5) to Eq. (7). We start with the underdamped Langevin equation describing the dynamics of a charged Brownian particle with mass m and charge q subjected to a magnetic field B in the −zˆ direction. The velocity Langevin equation for the position $\pmb { r } = ( x , y ) ^ { \top }$ and the velocity $\pmb { v } = ( \bar { \nu _ { x } } , \bar { \nu _ { y } } ) ^ { \top }$ of the particle under the effect of the linear nonconservative force $\begin{array} { r } { { F } _ { n c } = \pmb { \varepsilon } ( - y , x ) ^ { \top } } \end{array}$ and the conservative force $\pmb { F } _ { c } = - k ( x , y ) ^ { \top }$ due to the isotropic potential $U ( x , y ) = k ( x ^ { 2 } + y ^ { 2 } ) / 2 .$ , can be written as

$$
m \dot { \pmb v } = - K r - G \pmb v ( t ) + \sqrt { 2 \gamma T } \pmb \eta ( t ) ,\tag{A1}
$$

where $\pmb { \eta } ( t ) = ( \eta _ { x } ( t ) , \eta _ { y } ( t ) ) ^ { \top }$ is the Gaussian white noise with zero mean and Dirac delta correlation $\langle \pmb { \eta } ( t ) \pmb { \eta } ^ { \top } ( t ^ { \prime } ) \rangle = \delta ( t - t ^ { \prime } )$



---
> 📄 **Página 5**
---



---
> 📄 **Página 6** *(aprox)*
---

with γ being the friction coefficient and T the temperature. The matrices G and K are defined as

$$
\begin{array} { r } { \boldsymbol { G } = \gamma \left( \begin{array} { c c } { 1 } & { \kappa } \\ { - \kappa } & { 1 } \end{array} \right) , \ K = \left( \begin{array} { c c } { k } & { \varepsilon } \\ { - \varepsilon } & { k } \end{array} \right) , } \end{array}\tag{A2}
$$

with $\kappa { = } q B / \gamma$ being the diffusive Hall parameter which quantifies the strength of the Lorentz force relative to the frictional force. Using the low-mass approach, the corresponding overdamped Langevin equation can be written $\mathrm { a s } ^ { 2 5 , 3 3 , 3 4 }$

$$
\dot { \pmb { r } } = \pmb { A } \pmb { r } + \pmb { \xi } ( t ) ,\tag{A3}
$$

where $\pmb { A } = \pmb { G } ^ { - 1 } \pmb { K }$ and $\pmb { \xi } ( t ) = ( \xi _ { x } , \xi _ { y } ) ^ { \top }$ is Gaussian nonwhite noise with

$$
\langle \pmb { \xi } ( t ) \rangle = 0 ,\tag{A4}
$$

$$
\langle \pmb { \xi } ( t ) \pmb { \xi } ^ { \top } ( t ^ { \prime } ) \rangle = T \pmb { G } ^ { - 1 } \delta _ { + } ( t - t ^ { \prime } ) + T ( \pmb { G } ^ { - 1 } ) ^ { \top } \delta _ { - } ( t - t ^ { \prime } ) ,\tag{A5}
$$

where $\delta _ { \pm } ( s = t - t ^ { \prime } )$ are the modified Dirac delta functions which are zero for s $\neq 0$ while $\begin{array} { r } { \int _ { 0 } ^ { \infty } \mathrm { d } s \delta _ { + } ( s ) = \int _ { - \infty } ^ { 0 } \mathrm { d } s \delta _ { - } ( s ) = 1 } \end{array}$ and $\begin{array} { r } { \int _ { 0 } ^ { \infty } \mathrm { d } s \delta _ { - } ( s ) = \int _ { - \infty } ^ { 0 } \mathrm { d } s \delta _ { + } ( s ) = 0 } \end{array}$

Equation (A3) can be rewritten as Eq. (1) and Eq. (2) in the Cartesian coordinates and thereafter using Itô calculus can be reduced to a one-dimensional equation for the variable $r ,$ which is the distance from the origin and is given by Eq. (3). The mean time for the particle to escape the trap, truncated at $r = a ,$ can be obtained by the following equation

$$
\left. t \right. = \frac { 1 + \kappa ^ { 2 } } { D } \int _ { 0 } ^ { a } y ^ { - 1 } \exp { \left[ \frac { k _ { e f f } } { 2 \gamma D } y ^ { 2 } \right] } d y \int _ { 0 } ^ { y } z \exp { \left[ - \frac { k _ { e f f } } { 2 \gamma D } z ^ { 2 } \right] } d z ,\tag{A6}
$$

where $D = T / \gamma$ is the diffusion coefficient for a freely moving particle. This equation can be exactly solved: using a change of variables the second integral on the right hand side gives $\left( \gamma D / k _ { e f f } \right) \left[ 1 - \exp \left( - k _ { e f f } y ^ { \widetilde { 2 } } / 2 \gamma D \right) \right]$ . By substitution of this solution into Eq. (A6), the resulting integral can be exactly solved which gives Eq. (5) and Eq. (6).

## REFERENCES

<sup>1</sup>L. Farkas, “Keimbildungsgeschwindigkeit in übersättigten Dämpfen,” Zeitschrift für physikalische Chemie 125, 236–242 (1927).

<sup>2</sup>H. A. Kramers, “Brownian motion in a field of force and the diffusion model of chemical reactions,” Physica 7, 284–304 (1940).

<sup>3</sup>H. Grabert and S. Linkwitz, “Effect of time-delayed friction on the escape from a metastable well,” Physical Review A 37, 963 (1988).

<sup>4</sup>L. I. McCann, M. Dykman, and B. Golding, “Thermally activated transitions in a bistable three-dimensional optical trap,” Nature 402, 785–787 (1999).

<sup>5</sup>L. Rondin, J. Gieseler, F. Ricci, R. Quidant, C. Dellago, and L. Novotny, “Direct measurement of Kramers turnover with a levitated nanoparticle,” Nature Nanotechnology 12, 1130–1133 (2017).

<sup>6</sup>R. F. Grote and J. T. Hynes, “The stable states picture of chemical reactions. ii. rate constants for condensed and gas phase reaction models,” The Journal of Chemical Physics 73, 2715–2732 (1980).

<sup>7</sup>B. Carmeli and A. Nitzan, “Non-Markoffian theory of activated rate processes,” Physical Review Letters 49, 423 (1982).

<sup>8</sup>R. Ianconescu and E. Pollak, “A study of Kramers’ turnover theory in the presence of exponential memory friction,” The Journal of Chemical Physics 143, 104104 (2015).

<sup>9</sup>P. Hänggi, F. Marchesoni, and P. Grigolini, “Bistable flow driven by coloured Gaussian noise: a critical study,” Zeitschrift für Physik B Condensed Matter 56, 333–339 (1984).

<sup>10</sup>P. Jung and P. Hänggi, “Bistability and colored noise in nonequilibrium systems: theory versus precise numerics,” Physical Review Letters 61, 11 (1988).

<sup>11</sup>A. Sharma, R. Wittmann, and J. M. Brader, “Escape rate of active particles in the effective equilibrium approach,” Physical Review E 95, 012115 (2017).

<sup>12</sup>A. Scacchi, J. M. Brader, and A. Sharma, “Escape rate of transiently active Brownian particle in one dimension,” Physical Review E 100, 012601 (2019).

<sup>13</sup>L. Caprini, U. Marini Bettolo Marconi, A. Puglisi, and A. Vulpiani, “Active escape dynamics: The effect of persistence on barrier crossing,” The Journal of Chemical Physics 150, 024902 (2019).

<sup>14</sup>A. Berera, J. Mabillard, B. W. Mintz, and R. O. Ramos, “Formulating the Kramers problem in field theory,” Physical Review D 100, 076005 (2019).

<sup>15</sup>L. Darmé, J. Jaeckel, and M. Lewicki, “Generalized escape paths for dynamical tunneling in qft,” Physical Review D 100, 096012 (2019).

<sup>16</sup>G. R. Fleming and P. Hänggi, Activated Barrier Crossing: applications in physics, chemistry and biology, Vol. 4 (World Scientific, 1993).

<sup>17</sup>P. Talkner and P. Hänggi, New trends in Kramers’ reaction rate theory, Vol. 11 (Springer Science & Business Media, 1995).

<sup>18</sup>P. Hänggi and F. Mojtabai, “Thermally activated escape rate in presence of long-time memory,” Physical Review A 26, 1168 (1982).

<sup>19</sup>E. Pollak, “Theory of activated rate processes: A new derivation of Kramers’ expression,” The Journal of Chemical Physics 85, 865–867 (1986).

<sup>20</sup>E. Pollak, H. Grabert, and P. Hänggi, “Theory of activated rate processes for arbitrary frequency dependent friction: Solution of the turnover problem,” The Journal of Chemical Physics 91, 4073–4087 (1989).

<sup>21</sup>E. Pollak and J. Ankerhold, “Improvements to Kramers turnover theory,” The Journal of Chemical Physics 138, 164116 (2013).

<sup>22</sup>A. Baura, S. Ray, and B. C. Bag, “Tuning of barrier crossing time of a particle by time dependent magnetic field,” The Journal of Chemical Physics 138, 244110 (2013).

<sup>23</sup>S. Mondal, A. Baura, S. Das, and B. C. Bag, “A generic signature of a fluctuating magnetic field: An additional turnover prior to the Kramers’ one,” Physica A: Statistical Mechanics and its Applications 502, 58–76 (2018).

<sup>24</sup>R. Filliger and P. Reimann, “Kramers escape rate for a charged particle in a magnetic field,” EPL (Europhysics Letters) 77, 30008 (2007).

<sup>25</sup>I. Abdoli, J.-U. Sommer, H. Löwen, and A. Sharma, “Escape dynamics in an anisotropically driven Brownian magneto-system,” EPL (Europhysics Letters) 139, 21003 (2022).

<sup>26</sup>S. Lee and C. Kwon, “Nonequilibrium driven by an external torque in the presence of a magnetic field,” Physical Review E 99, 052142 (2019).

<sup>27</sup>B. Sun, D. G. Grier, and A. Y. Grosberg, “Minimal model for Brownian vortexes,” Physical Review E 82, 021123 (2010).

<sup>28</sup>B. Sun, J. Lin, E. Darby, A. Y. Grosberg, and D. G. Grier, “Brownian vortexes,” Physical Review E 80, 010401 (2009).

<sup>29</sup>Y. Roichman, B. Sun, A. Stolarski, and D. G. Grier, “Influence of nonconservative optical forces on the dynamics of optically trapped colloidal spheres: the fountain of probability,” Physical Review Letters 101, 128301 (2008).

<sup>30</sup>H. W. Moyses, R. O. Bauer, A. Y. Grosberg, and D. G. Grier, “Perturbative theory for Brownian vortexes,” Physical Review E 91, 062144 (2015).

<sup>31</sup>B. Liebchen and H. Löwen, “Optimal navigation strategies for active particles,” EPL (Europhysics Letters) 127, 34003 (2019).

<sup>32</sup>H. D. Vuijk, J. M. Brader, and A. Sharma, “Anomalous fluxes in overdamped Brownian dynamics with Lorentz force,” Journal of Statistical Mechanics: Theory and Experiment 2019, 063203 (2019).

<sup>33</sup>H.-M. Chun, X. Durang, and J. D. Noh, “Emergence of nonwhite noise in Langevin dynamics with magnetic Lorentz force,” Physical Review E 97, 032117 (2018).

<sup>34</sup>I. Abdoli, R. Wittmann, J. M. Brader, J.-U. Sommer, H. Löwen, and A. Sharma, “Tunable Brownian magneto heat pump,” Scientific Reports 12, 1–10 (2022).

<sup>35</sup>C. Gardiner, Stochastic methods, Vol. 4 (Springer Berlin, 2009).

<sup>36</sup>M. Mangeat, Y. Amarouchene, Y. Louyer, T. Guérin, and D. S. Dean, “Role of nonconservative scattering forces and damping on Brownian particles in optical traps,” Physical Review E 99, 052107 (2019).

<sup>37</sup>J. Carstensen, F. Greiner, L.-J. Hou, H. Maurer, and A. Piel, “Effect of neutral gas motion on the rotation of dust clusters in an axial magnetic field,” Physics of Plasmas 16, 013702 (2009).

<sup>38</sup>A. Piel, Plasma physics: an introduction to laboratory, space, and fusion plasmas (Springer, 2017).

<sup>39</sup>H. Kählert, J. Carstensen, M. Bonitz, H. Löwen, F. Greiner, and A. Piel, “Magnetizing a complex plasma without a magnetic field,” Physical Review Letters 109, 155003 (2012).

<sup>40</sup>P. Hartmann, Z. Donkó, T. Ott, H. Kählert, and M. Bonitz, “Magnetoplasmons in rotating dusty plasmas,” Physical Review Letters 111, 155002

(2013).

<sup>41</sup>P. Hartmann, J. C. Reyes, E. G. Kostadinova, L. S. Matthews, T. W. Hyde, R. U. Masheyeva, K. N. Dzhumagulova, T. S. Ramazanov, T. Ott, H. Kählert, et al., “Self-diffusion in two-dimensional quasimagnetized rotating dusty plasmas,” Physical Review E 99, 013203 (2019).

<sup>42</sup>R. Shinde, J. U. Sommer, H. Löwen, and A. Sharma, “Strongly enhanced dynamics of a charged rouse dimer by an external magnetic field,” PNAS Nexus 1, pgac119 (2022).

<sup>43</sup>S. Van Teeffelen and H. Löwen, “Dynamics of a Brownian circle swimmer,” Physical Review E 78, 020101 (2008).

<sup>44</sup>C. Scholz, A. Ldov, T. Pöschel, M. Engel, and H. Löwen, “Surfactants and rotelles in active chiral fluids,” Science Advances 7, eabf8998 (2021).

<sup>45</sup>A. Militaru, M. Innerbichler, M. Frimmer, F. Tebbenjohanns, L. Novotny, and C. Dellago, “Escape dynamics of active particles in multistable potentials,” Nature Communications 12, 1–6 (2021).