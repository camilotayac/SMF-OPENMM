---
pdf_source: 'bohr-van-leeuwen-2d-coulomb-magnetic-md-2023.pdf'
converted_at: '2026-12-24T05:00:59.624992'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 331.59
---



---
> 📄 **Página 1**
---

# Self-Diffusion and Structure of a Quasi Two-Dimensional, Classical Coulomb Gas Under Increasing Magnetic Field and Temperature

J. D. Hernández Velázquez<sup>1</sup>, Z. Nussinov<sup>2,</sup> <sup>3</sup>, and A. Gama Goicochea<sup>1\*</sup>

<sup>1</sup>Tecnológico Nacional de México, Tecnológico de Estudios Superiores de Ecatepec, División de Ingeniería Química y Bioquímica, Ecatepec de Morelos, Estado de México 55210, Mexico

<sup>2</sup>Department of Physics, Washington University, St. Louis, Missouri 63130, USA

<sup>3</sup>Rudolf Peierls Centre for Theoretical Physics, University of Oxford, Oxford 0X1 3PU, United Kingdom

## Abstract

The influence of a magnetic field applied perpendicularly to the plane of a quasi-twodimensional, low density classical Coulomb gas, with interparticle potential $U ( r ) \sim 1 / r ,$ is studied using momentum-conserving dissipative particle dynamics simulations. The self-diffusion and structure of the gas are studied as functions of temperature and strength of the magnetic field. It is found that the gas undergoes a topological phase transition when the temperature is varied with, in accord with the Bohr-van Leeuwen (BvL) theorem, the structural properties being unaffected, resembling those of the strictly twodimensional Kosterlitz-Thouless transition, with 𝑈(𝑟) \~ ln(𝑟). Consistent with the BvL theorem, the transition temperature and the melting process of the condensed phase are unchanged by the field. Conversely, the self-diffusion coefficient of the gas is strongly reduced by the magnetic field. At the largest values of the cyclotron frequency, the selfdiffusion coefficient is inversely proportional to the applied magnetic field. The implications of these results are discussed.

Keywords: topological phase transition, Kosterlitz-Thouless transition, two-dimensional Coulomb gas, magnetic field, dissipative particle dynamics

\* Corresponding author. Email: agama@alumni.stanford.edu



---
> 📄 **Página 2**
---

## I INTRODUCTION

The globally neutral, two-dimensional (2d) Coulomb gas is a system with equal number of positively and negatively charged disks whose electrostatic interaction is given by $U ( r ) \sim q ^ { 2 } \ln ( r )$ , with 𝑞 being the charge on the disks, as follows from solving Poisson’s equation in 2d. Kosterlitz and Thouless (KT) showed that a topological phase transition takes place in this type of system at temperature $T _ { C } = q ^ { 2 } / 4$ [1]. Above $T _ { C }$ the gas is conducting while below $T _ { C }$ , is a dielectric. This transition is also characterized by the lack of a well-defined order parameter and no symmetry is broken at the phase transition. A peak in the specific heat appears at a temperature slightly above $T _ { C }$ , and the spatial correlation function of the disks decays algebraically below $T _ { C }$ with a temperature dependent exponent $\eta ( T )$ such that $\eta ( T _ { C } ) = 1 / 4 [ 1 ]$ . Above $T _ { C }$ the correlation function decays exponentially. This is the basic phenomenology of the KT transition [2,3].

In this contribution we focus on studying the effects of applying a magnetic field, perpendicularly to the plane of a quasi-2d Coulomb gas having electrostatic interactions of the $U ( r ) \sim 1 / r$ type, as the temperature and strength of the magnetic field are varied. Recent work [4] demonstrates that an overall neutral system of charged spheres under quasi-2d confinement undergoes a topological phase transition similar to that of its strictly-2d counterpart. In particular, the critical temperature is given by the KT prediction divided by a constant length scale, the correlation functions decay algebraically with distance below $T _ { C }$ , albeit with an exponent larger than \$1 / 4$ at $T _ { C }$ . Above $T _ { C }$ , the correlations decay exponentially. There is a maximum in the specific heat close to $T _ { C } ;$ the translational order parameter is size dependent and disappears in the thermodynamic limit. As the thickness of the quasi-2d Coulomb gas increases and the system becomes fully three-dimensional, the topological phase transition disappears [4].



---
> 📄 **Página 3**
---

The importance of these types of studies lies in the need to better understand low- The importance of these types of studies lies in the need to better understand lowdimensional (quasi-2d) systems, since there are no truly two-dimensional materials. Recent examples are quasi-2d electron gases (q2DEG) found at the interfaces of rareearth oxide heterostructures such as LaTiO3-SrTiO3 [5,6], LaAlO3-SrTiO3 [7–9] and LaAlO3-EuTiO3-SrTiO3 [10]. They have generated interest in the last 20 years because of their remarkable electronic and magnetic properties. In some experiments, the q2DEG can be confined within a layer up to 2 nm thick [5]. On the other hand, there exists experimental evidence showing that the magnetoresistance of the q2DEG in oxide heterointerfaces can be modulated with the orientation of the external magnetic field [11,12], displaying rather different behavior from its three-dimensional counterpart [11]. The purpose of this work is to determine to what extent the properties of such a topological phase transition are modified when a magnetic field is applied. This problem is important not only because of its relevance in energy storage, materials design, and device engineering [13–15], but also because several aspects at the basic science level remain poorly understood. Firstly, the question arises as to what extent are the structural properties of a quasi-2d Coulomb gas affected by the presence of a perpendicular magnetic field. It is also of crucial importance to determine how the thermodynamic and transport properties of this type of system are modified by a transverse magnetic field, as it happens with more ordinary phase transitions, such as in superconductors. Also, this knowledge can potentially increase the number of applications. The Bohr-van Leeuwen (BvL) theorem, applicable to general classical systems, states that the free energy of the equilibrium system is invariant under the application of an external magnetic field. The well-proof of the BvL theorem by a trivial shift of momentum space integration variables in the partition function integral [16] can be replicated when the Hamiltonian is augmented by external fields. This invariance also holds when additional external fields of infinitesimal strength are added to the Hamiltonian. The derivatives of the free energy relative to such additional fields yield general correlation functions which, by the BvL theorem, must similarly be invariant under the application of an external magnetic field. This includes, in particular, also correlation functions that provide structural measures. Thus, a trivial generalization of the BvL theorem implies that general equilibrium correlation functions including correlation functions associated with structural measures must, rigorously, remain invariant when a magnetic field is present. This conclusion relates to thermodynamic and such general time independent equilibrium correlations structural properties. The free energy cannot provide information on time dependent correlation functions such as the velocity autocorrelation function (whose integral yields, by the Green-Kubo relation, the self-diffusion constant). Thus, while the long time average equilibrium properties are invariant (by the BvL theorem and the trivial generalization thereof discussed above) under the application of the magnetic field, no such general statements follow for general time dependent quantities. Studying the effect of the magnetic field on the system dynamics is a central objective of our work. In what follows, we first illustrate that our numerical results for long time averaged static equilibrium quantities remain invariant under the application of the magnetic field as required by the BvL theorem. Following this verification of our in silico results, we then proceed to explicitly study, for the first time, the effects of an applied external magnetic field on the dynamical properties (principally, the self-diffusion coefficient) of these quasi-2d systems.



---
> 📄 **Página 4**
---



---
> 📄 **Página 5** *(aprox)*
---

There are only a few reports concerning the low density, 2d-Coulomb gas under a transverse magnetic field. One of first is the work of Hansen and collaborators [17], who calculated the self-diffusion coefficient of a system of negatively charged disks in a positive background. The self-diffusion coefficient 𝐷 was obtained for several values of the coupling constant, Γ (defined as the ratio of the electrostatic energy to the thermal the coupling constant, Γ (defined as the ratio of the electrostatic energy to the thermal energy), finding that smaller values of Γ yielded larger values of 𝐷. They concluded that the magnetic field did not affect the self-diffusion coefficient of the charged disks [17]. This result is not expected, since the circular motion of the charges produced by the magnetic field precludes diffusion. Yamada and Ferry [18] found that structural properties, such as the radial distribution function, displayed no change when the intensity of the magnetic field was increased. Dubey and Gumbs [19] modeled a low density set of negatively charged particles in a positive background in 2d, using molecular dynamics. Neither the structure nor the thermodynamics of their system were qualitatively affected by magnetic fields, though the self-diffusion coefficient was not calculated. A follow-up publication [20] studied a 2d system of negative charges in a positive background under a 2d modulating potential in the xy-plane subject to a perpendicular magnetic field. In the absence of the latter potential, 𝐷 decreased monotonically with magnetic field; both cases were studied at fixed temperature [20]. Other studies have modeled 2d charges under a perpendicular magnetic field, with the electrostatic interaction given by $U ( r ) \sim 1 / r$ , such as that of Ranganathan and coworkers [21]. Their self-diffusion coefficient decreases monotonically when the magnetic field is increased up to 5 T [21]. Feng and collaborators [22] find that the self-diffusion coefficient decays as the transverse magnetic field increases, as $D \sim 1 / ( 1 + c \beta ^ { 2 } )$ . Here, $\beta = \omega _ { C } / \omega _ { P }$ is the ratio of the cyclotron frequency over the plasma frequency and 𝑐 is a constant [22]. Similar systems are modeled by Ott et al. [23], whose self-diffusion coefficient is seen to decays as $D \sim 1 / \beta$ under strong transversal magnetic field [23], in contradiction to Feng et al.’s predictions [22]. In most of these works, the authors modeled charged disks in strictly 2d, with logarithmic electrostatic interactions. However, to compare with experiments and to predict properties that are useful for applications of quasi-2d systems, one should model spheres instead of disks, since no material is truly two dimensional. That is the focus of this work.



---
> 📄 **Página 6**
---

## II MODELS, METHODS, AND SIMULATION DETAILS

The system studied here is a low density, quasi – 2d Coulomb gas of spheres confined to move in a box whose thickness is small but finite, by means of numerical simulations. The motion of the particles is obtained from the solution of the dissipative particle dynamics (DPD) force field [24,25], complemented with the 3d-Ewald sums for confined systems, to account for the long-range nature of the electrostatic interactions [26]. The charged spheres are restricted to move under quasi-2d confinement by effective, shortrange wall forces acting only along the z-axis, which is the confining direction [27]. All quantities are reported in reduced units, unless stated otherwise, and are represented by asterisked symbols. The number density of the gas is set to $\rho ^ { * } = 0 . 0 3$ for all cases reported here. The volume of the simulation box is $L _ { x } ^ { * } \times L _ { y } ^ { * } \times L _ { z } ^ { * } = 8 0 \times 8 0 \times 1 r _ { C } ^ { * 3 }$ where $r _ { C } ^ { * } = 1$ is the length scale in DPD [28]. In all cases, the charge on the particles is fixed to $| q ^ { * } | = 4$ and the total number of particles is $N = 2 0 0$ , unless stated otherwise. Lengths are reduced by the DPD forces’ cutoff radius, $r _ { C } = 6 . 4 6 \mathring { \mathrm { A } }$ [28], so that $L ^ { * } =$ $L / r _ { C }$ , and similarly for all other units [29]. All simulations are run for at least \$1 0 ^ { 7 }$ time steps. The magnetic field is varied from $B _ { Z } ^ { * } = 0 \mathrm { u p }$ to $B _ { Z } ^ { * } = 0 . 1 \ [ 2 9 ]$ . The contribution of the perpendicular magnetic field to the dynamics of the system is introduced through the Lorentz force. Full details have been provided elsewhere [4] and are therefore omitted here for brevity. All additional details pertinent to this work can be found in the Supplemental Material [29].

## III RESULTS AND DISCUSSION



---
> 📄 **Página 7**
---

As we briefly reviewed in the Introduction, by the BvL theorem and a trivial extension thereof, the thermodynamic and structural properties of our system must remain invariant under the application of an external magnetic field. In what follows, we begin by demonstrating that our numerical results indicate that thermodynamic and structural measures are indeed independent of the applied field. Armed with these results, we then turn to our main objective of studying the system dynamics and illustrate that the diffusion constant is strongly dependent on the applied field. To track changes in the structure of the quasi-2d Coulomb gas when the strength of the transverse magnetic field and the temperature are increased, the translational order parameter (TOP), is calculated as follows [30]:

$$
\begin{array} { r } { \Psi _ { T } = \frac { 1 } { N } \langle \left| \sum _ { j = 1 } ^ { N } e ^ { i \vec { K } \cdot \vec { r ^ { * } } _ { j } } \right| \rangle . } \end{array}\tag{1}
$$

In eq. (1), 𝑁 is the total number of charged particles, $\vec { K }$ is the first shell reciprocal lattice vector, and the angular brackets represent an average over time. To determine $T _ { C } ^ { * }$ , the TOP is calculated for temperatures in the range \$0 . 3 7 5 \leq T ^ { * } / T _ { C } ^ { * } \leq 1 1 . 1 4$ , defining $T _ { C } ^ { * }$ as the temperature at which the TOP has the steepest change [4]. The $T _ { C } ^ { * }$ obtained with this approach is found to be in excellent agreement with the KT prediction, $T _ { C } ^ { * } = { q ^ { * } } ^ { 2 } / 4 r _ { C } ^ { * } \ : [ 1 ]$ This procedure is conducted for transverse magnetic field in the range \$0 . 0 0 \leq B _ { Z } ^ { * } \leq 0 . 1 0$ The results are presented in Fig. 1, showing that the TOP is close to one below $T _ { C } ^ { * }$ , where the charges are condensed into a single structure, independently of the strength of the magnetic field. The temperatures are normalized by the value of $T _ { C } ^ { * }$ , found as previously described. Above $T _ { C } ^ { * }$ , most of the charges are unpaired and the TOP is close to zero. The magnetic field does not change the critical temperature, $T _ { C } ^ { * }$ , of a low density, quasi-2d Coulomb gas. This is one of our main conclusions.



---
> 📄 **Página 8**
---

![](IMG/9c66b91c145d63f95bdb1ea30cbdf869bca6295c8fed1ad9092fe2d36c9ba27b.jpg)  
Figure 1. The translational order parameter, $\Psi _ { T }$ , as a function of the normalized temperature, $T ^ { * } / T _ { C } ^ { * }$ for increasing values of the external magnetic field, $B _ { z } ^ { * }$ , applied perpendicularly to the xy-plane of the slit on which the charged spheres move. The dashed lines are guides for the eye. The data for $B _ { Z } ^ { * } = 0 . 0$ were taken from [4].

To study the structure and the spatial correlations of the quasi-2d Coulomb gas, the radial distribution function (RDF), $g ( r )$ , is calculated as the temperature is increased, for particles of opposite charge, under the influence of a constant magnetic field. Figure 2 shows the RDF at a temperature (a) below $T _ { C } ^ { * }$ and (b) above $T _ { C } ^ { * }$ . For simplicity, only results for the minimum and maximum values of $B _ { z } ^ { * }$ are shown. For charged spheres with no external field, spatial correlations decay algebraically with relative distance at $T ^ { * } <$ $T _ { C } ^ { * }$ , in agreement with predictions for strictly-2d charges [1,4]. This is afforded in Fig. 2(a) by a comparison between the raw data (black curve) and the power law fit (dashed red line). Consistent with the BvL theorem, the application of the maximum transverse field used in this work introduces (up to negligible numerical error) somewhat sharper oscillations. However, it does not change this algebraic-decay behavior, as displayed in Fig. 2(a) by the blue line.



---
> 📄 **Página 9**
---

![](IMG/3de18c63ac8927d02067172afb4fe62b8d09edcb7e7c4c56a0775ce4c1300310.jpg)

![](IMG/3926418a35e76b308b38ba92a3a62466bcd6229419cbf13336afc032df6e4d8a.jpg)  
Figure 2. Radial distribution functions, $g ( r ^ { * } ) - 1$ , between charges of opposite sign at (a) $T ^ { * } = 0 . 7 5 T _ { C } ^ { * }$ , and at (b) $T ^ { * } = 7 . 5 T _ { C } ^ { * }$ , as functions of relative distance, $r ^ { * }$ , in reduced units. Only data for the maximum and minimum strengths of the applied magnetic field are shown, for simplicity. The data are plotted in semi-log scale, rather than log-log scale, to avoid having broken lines along the y-axis when $g ( r ^ { * } ) - 1$ becomes negative. The dashed blue lines in (a) and (b) are best fits to algebraic and exponential decays, respectively. In all cases, there are $N = 3 \times 1 0 ^ { 4 }$ charged spheres, with number density $\rho ^ { * } = 0 . 0 3$ and charge $| q ^ { * } | = 4 . 0$ . The data for $B _ { Z } ^ { * } = 0 . 0$ were taken from [4].

Above the critical temperature of this topological phase transition, the spatial correlations decay exponentially [4], as in the 2d KT-transition [1]; see Fig. 2(b). At $T > T _ { C } ^ { * }$ , the charged spheres dissociate and the gas becomes conducting. The application of a transverse magnetic field does not change the structure of the quasi-2d Coulomb gas above its $T _ { C } ^ { * }$ , as shown by the blue line in Fig. 2(b), just as it did not change it below $T _ { C } ^ { * }$ This relative insensitivity of the RDF to the applied magnetic field agrees with previous findings [19,20], using molecular dynamics simulations for a strictly-2d Coulomb gas under a perpendicular magnetic field.

The melting of the low-temperature condensed phase is also unaffected by the application of a transverse magnetic field, as shown in Fig. 3. Here $n _ { F }$ represents the number density of free charges, namely, those that are not forming dipole pairs. The solid red line in $\operatorname { F i g }$



---
> 📄 **Página 10**
---

3 is an approximate analytical solution, $n _ { F } = \rho ^ { * } ( r _ { 0 } / \lambda ) ^ { 1 / 2 ( T / T _ { C } ) }$ , found by Minnhagen [3], for the strictly-2d Coulomb gas. Here, $\rho ^ { * }$ is the number density, $r _ { 0 }$ is maximum extension of the charge distribution and 𝜆 is the screening length. As the temperature is raised, progressively more dipole pairs disintegrate yet the magnetic field does not modify the density of free particles, as seen in Fig. 3. The melting process of the condensed phase is not affected by the magnetic field. This is another one of our main conclusions, which is supported by experiments [31], as well as by the data shown in Fig. 1.

![](IMG/7bc87344d5a03736063180c422c5581ba38f17dd3f4763cd238ba5ccf3f1ae02.jpg)  
Figure 3. The melting of the system, measured by the proliferation of the number density of free charges, $n _ { F }$ , as the temperature is raised and for increasing strength of the applied magnetic field. The data for $B _ { Z } ^ { * } = 0 . 0$ were taken from [4]. The solid red line is an approximate analytical expression for strictly-2d disks [3], $n _ { F } = \rho ^ { * } ( r _ { 0 } / \lambda ) ^ { 1 / 2 ( T / T _ { C } ) }$ where $\rho ^ { * } = 0 . 0 3$ is the absolute number density, $r _ { 0 }$ is maximal extension of the charge distribution and 𝜆 is the charge screening length, with $( r _ { 0 } / \lambda ) = 0 . 6$ . See text for details.

We now turn to our central objective of studying the system dynamics. Starting from the

calculation of the mean square displacement of the charged particles, their self-diffusion coefficient, $D ^ { * }$ , is obtained [29]. At temperatures $T ^ { * } \leq T _ { C } ^ { * }$ , the data show that $D ^ { * }$ is almost negligible for all values of the applied magnetic field; see Fig. 4. The magnetic field strongly reduces the self-diffusion coefficient, specially at low temperatures, as seen in Fig. 4. At $T ^ { * } / T _ { C } ^ { * } < 1$ the diffusion is negligible, which is expected because at those temperatures the system is condensed, see Fig. S1(a) in [29], hence the Lorentz force is zero. For $T ^ { * } / T _ { C } ^ { * } > 1$ there is diffusion that increases with increasing temperature, but it is strongly suppressed by the magnetic field. The growing cyclotron frequency favors circular motion of the charges over their diffusion. A large increase in the self-diffusion coefficient is found at $T ^ { * } = 6 T _ { C } ^ { * }$ for $B _ { Z } ^ { * } = 0$ in Fig. 4. This is a consequence of the fact that, around that temperature, the number of free (unbound) charges per unit volume has almost reached the value of the global number density, see Fig. 3. Since most charges are unpaired, the temperature is high and there is no magnetic field to induce circular motion, their diffusion is maximized.



---
> 📄 **Página 11**
---

![](IMG/02aefe45635fbb2803b3f34011abbff7e8b75eab64bcb33731d8965c45bcab00.jpg)



---
> 📄 **Página 12**
---

Figure 4. The self-diffusion coefficient of the charged spheres, $D ^ { * }$ , as a function of the reduced temperature, $T ^ { * } / T _ { C } ^ { * }$ , for increasing strength of the transverse magnetic field, $B _ { Z } ^ { * }$ The dashed lines are only guides for the eye.

To compare our results with previously published work on dusty plasmas in strictly 2d [22,23,32], we plot $D ^ { * }$ , normalized by its value for $B _ { Z } ^ { * } = 0$ at $T ^ { * } / T _ { C } ^ { * } = 7 . 5$ , called $D _ { 0 } ^ { * }$ as a function of $\beta ^ { * } = \omega _ { C } ^ { * } / \omega _ { P } ^ { * }$ , in Fig. 5. The self-diffusion coefficient $D ^ { * }$ is reduced when increasing $\Gamma ^ { * }$ and $\beta ^ { * }$ , with $\Gamma ^ { * } = q ^ { * 2 } / a ^ { * } T ^ { * }$ being the coupling constant, and $a ^ { * } =$ $( 4 \pi \rho ^ { * } / 3 ) ^ { - 1 / 3 }$ is the Wigner-Seitz radius. The results follow the same trend seen in experiments on dusty plasmas under strong magnetic field [31]. The solid lines in the main panel in Fig. 5 are best fits to $D ^ { * } { \sim } 1 / \beta ^ { * }$ , which is approximately fulfilled for all four $\Gamma ^ { * }$ values. This so-called Bohm diffusion type [33] has also been observed in one component and binary charged systems in strictly 2d with Yukawa interactions [23]. A strong drop in the self-diffusion coefficient with increasing magnetic field has been observed in molecular dynamics simulations of 3d plasmas by Vidal and Baalrud [34]. They report that data on the component of the self-diffusion coefficient perpendicular to the magnetic field $( D _ { \perp } )$ , which also follows approximately Bohm’s diffusion for relatively high magnetic fields $( \beta \gtrsim 0 . 1 )$ [34]; see the inset in Fig. 5.



---
> 📄 **Página 13**
---

![](IMG/cf122ac95795d23899630874eb4e470d017bb599dec23f4f778a75a723fbc8bd.jpg)  
Figure 5. Self-diffusion coefficient, $D ^ { * }$ , normalized by its value without magnetic field at $T ^ { * } / T _ { C } ^ { * } = 7 . 5 , D _ { 0 } ^ { * }$ , as a function of the parameter $\beta ^ { * } = \omega _ { C } ^ { * } / \omega _ { P } ^ { * }$ , for four values of the coupling constant, $\Gamma ^ { * }$ , for $T ^ { * } / T _ { C } ^ { * } > 1$ in all cases. Here, $\omega _ { C } ^ { * }$ and $\omega _ { P } ^ { * }$ are the cyclotron and plasma frequencies, respectively. The inset shows the normalized self-diffusion coefficient, perpendicular to the magnetic field $( D _ { \perp } / D _ { 0 } )$ reported by Vidal and Baalrud [34], for a system of $N = 5 \times 1 0 ^ { 3 }$ particles and $\Gamma = 1 0$ . The solid lines are the best fits to the function $D ^ { * } / D _ { 0 } ^ { * } = \alpha / \beta ^ { * } + \delta$ , where $\alpha$ and $\delta$ are fitting parameters.

In Fig. 6 one finds the dependence on reduced temperature of the fitting parameter $\alpha ,$ used to fit the dependence of the diffusion coefficient on the parameter $\beta ^ { * } = \omega _ { C } ^ { * } / \omega _ { P } ^ { * }$ where $\omega _ { C } ^ { * }$ and $\omega _ { P } ^ { * }$ are the cyclotron and plasma frequencies, respectively. The data and the solid blue line in Fig. 6 show that $D ^ { * } \propto T ^ { * }$ , for $T ^ { * } / T _ { C } ^ { * } > 1$ for weak coupling and for the values of the cyclotron frequency used in this work.



---
> 📄 **Página 14**
---

![](IMG/b4b3dc16194ea43858fd17a4e48478f98f69ccf342389f0e780be2be97f5b82f.jpg)  
Figure 6. Temperature dependence of the parameter $\alpha$ used to fit the self-diffusion constant, $D ^ { * }$ , to the equation $D ^ { * } / D _ { 0 } ^ { * } = \alpha \beta ^ { * - 1 } + \delta$ (see also Fig. 5), where $\beta ^ { * } = \omega _ { C } ^ { * } / \omega _ { P } ^ { * }$ and $\delta$ is a fitting parameter. Here, $\omega _ { C } ^ { * }$ and $\omega _ { P } ^ { * }$ are the cyclotron and plasma frequencies, respectively. The solid blue line is the best linear fit.

Below $T _ { C } ^ { * }$ all charges are condensed into a single structure with $q ^ { * } = 0$ , thus there is no contribution to the dynamics from the Lorentz force. Therefore, we focus on the properties of $D ^ { * }$ for increasing magnetic field, at $T ^ { * } > T _ { C } ^ { * }$ . To extract the influence of the magnetic field and temperature on the average self-diffusion coefficient of the charged spheres, $D ^ { * }$ is plotted as a function of the coupling constant, $\Gamma ^ { * }$ , for increasing $\beta ^ { * }$ , in Fig. 7. Since the charge, mass and number density remain constant, increasing $\Gamma ^ { * }$ is equivalent to reducing the temperature, while larger $\beta ^ { * }$ corresponds to stronger magnetic field. The solid lines in Figs. 7(a)-7(f) are the best fits to the function

$$
\begin{array} { r } { D ^ { * } = \frac { A } { \Gamma ^ { * } } e ^ { - b \Gamma ^ { * } } + c , } \end{array}\tag{2}
$$



---
> 📄 **Página 15**
---

obtained by Daligault [35] for 3d one-component plasmas whose diffusion is driven by thermally activated jumps between equilibrium configurations (“cages”) separated by energy barriers. 𝐴, 𝑏 and 𝑐 in eq. (2) represent adjustable parameters. Lowering the temperature and increasing the magnetic field (higher values of $\Gamma ^ { * }$ and $\beta ^ { * }$ , respectively) results in a pronounced decrease in the self-diffusion coefficient. The fits to eq. (2) in Fig. 7 show that at high temperature (low Γ<sup>∗</sup>), $D ^ { * } { \sim } ( A a ^ { * } / q ^ { * 2 } ) T ^ { * }$ , which agrees with the temperature dependence found for the self-diffusion coefficient of strictly 2d, unmagnetized charges [32,36].

![](IMG/827242cb90b0523735ccafd10f2c80d52ed5b3364d503b2c118ad9528236951d.jpg)

![](IMG/657606719741eaf9eb33e508db7d8fb1d7fb57cd1cd0b4aa3572093c3a5b0d7c.jpg)

![](IMG/efe4afd138fc506260ef01ae8e04550306ce1011083375ef613893f4d133d871.jpg)

![](IMG/e8353f48e27221654c60ac0403463aa4de75dde865bfbc71b36a404f0872048a.jpg)

![](IMG/0964a783c6ef9448188e595a7df1e091aa42e8f307f1a4094d603c27c7efe12e.jpg)

![](IMG/2aefa7b3309a65f07423aad614da55093c12386590bf6f97af15b9a5c8bb4278.jpg)  
Figure 7. The average self-diffusion coefficient of all the charged spheres, $D ^ { * }$ , as a function of the coupling constant, $\Gamma ^ { * }$ , for increasing values of the parameter $\beta ^ { * } = \omega _ { C } ^ { * } / \omega _ { P } ^ { * }$



---
> 📄 **Página 16**
---

for $T ^ { * } / T _ { C } ^ { * } > 1$ in all cases. The data from the simulations are shown in solid (red) circles. The solid (blue) lines are the best fit to eq. (2). Here, $\omega _ { C } ^ { * }$ and $\omega _ { P } ^ { * }$ are the cyclotron and plasma frequencies, respectively.

## IV CONCLUSIONS

Consistent with the BvL theorem for static and thermodynamic properties, our numerical results indicate that a transverse magnetic field applied to a quasi-2d neutral set of charged spheres influences mostly their diffusion, with the structural properties turning out to be almost insensitive to the field. In particular, the critical or melting temperature is unaffected by the presence of the magnetic field, as is the melting process itself, for low density systems. The spatial correlations below and above the critical temperature under the applied magnetic field conserve their behavior as it was without field. The rate of dipole-pair breaking under a transverse magnetic field with temperature follows the same trend as that found without magnetic field. The BvL theorem does not apply to dynamic properties which we explore here for the first time. These exhibit marked changes as a result of the application of the external field. The self-diffusion coefficient is strongly influenced by the magnetic field. As the magnitude of the magnetic field grows, the selfdiffusion coefficient decays as the inverse of the field (Bohm diffusion) for relatively weak coupling, in agreement with experiments on dusty plasmas. To the best of our knowledge, this is the first work that explores the influence of magnetic field on the structural and dynamical properties of a low density, quasi-2d topological phase transition in a Coulomb gas and should afford a better comparison with experiments, which are never carried out in strictly 2d.

## V ACKNOWLEDGEMENTS



---
> 📄 **Página 17**
---



---
> 📄 **Página 18** *(aprox)*
---



---
> 📄 **Página 19** *(aprox)*
---

This project was sponsored by CONAHCYT through grant number 320197. J.D.H.V. also thanks CONAHCYT for a postdoctoral scholarship. Z. N. was partially supported by a Leverhulme Trust International Professorship grant (No. LIP-2020-014).

## REFERENCES

[1] J. M. Kosterlitz and D. J. Thouless, Ordering, Metastability and Phase Transitions in Two-Dimensional Systems, J. Phys. C 6, 1181 (1973).

[2] J. M. Kosterlitz, Kosterlitz–Thouless Physics: A Review of Key Issues, Rep. Prog. Phys. 79, 026001 (2016).

[3] P. Minnhagen, The Two-Dimensional Coulomb Gas, Vortex Unbinding, and Superfluid-Superconducting Films, Rev. Mod. Phys. 59, 1001 (1987).

[4] A. Gama Goicochea and Z. Nussinov, Topological Phase Transition in a Quasi-Two-Dimensional Coulomb Gas, Phys. Rev. E 107, 014104 (2023).

[5] A. Ohtomo, D. A. Muller, J. L. Grazul, and H. Y. Hwang, Artificial Charge-Modulation in Atomic-Scale Perovskite Titanate Superlattices, Nature 419, 378 (2002).

[6] F. Wen, Y. Cao, X. Liu, B. Pal, S. Middey, M. Kareev, and J. Chakhalian, Evolution of Ferromagnetism in Two-Dimensional Electron Gas of LaTiO3/SrTiO3, Appl. Phys. Lett. 112, 122405 (2018).

[7] A. Ohtomo and H. Y. Hwang, A High-Mobility Electron Gas at the LaAlO3/SrTiO3 Heterointerface, Nature 427, 423 (2004).

[8] S. Thiel, G. Hammerl, A. Schmehl, C. W. Schneider, and J. Mannhart, Tunable Quasi-Two-Dimensional Electron Gases in Oxide Heterostructures, Science 313, 1942 (2006).

[9] H. Lee, N. Campbell, S. Ryu, W. Chang, J. Irwin, S. Lindemann, M. K. Mahanthappa, M. S. Rzchowski, and C. B. Eom, Reversible Tuning of Two-Dimensional Electron Gases in Oxide Heterostructures by Chemical Surface Modification, Appl. Phys. Lett. 109, 191604 (2016).

[10] Y. Chen et al., Ferromagnetic Quasi-Two-Dimensional Electron Gas with Trigonal Crystal Field Splitting, ACS Appl. Electron. Mater. 4, 3226 (2022).

[11] X. Wang, W. M. Lü, A. Annadi, Z. Q. Liu, K. Gopinadhan, S. Dhar, T. Venkatesan, and Ariando, Magnetoresistance of Two-Dimensional and Three-Dimensional Electron Gas in LaAlO3/SrTiO3 Heterostructures: Influence of Magnetic Ordering, Interface Scattering, and Dimensionality, Phys. Rev. B 84, 075312 (2011).

[12] D. V. Christensen, F. Trier, W. Niu, Y. Gan, Y. Zhang, T. S. Jespersen, Y. Chen, and N. Pryds, Stimulating Oxide Heterostructures: A Review on Controlling SrTiO3‐Based Heterointerfaces with External Stimuli, Adv. Mater. Interfaces 6, 1900772 (2019).

[13] P. Kumar, H. Abuhimd, W. Wahyudi, M. Li, J. Ming, and L.-J. Li, Review—Two-Dimensional Layered Materials for Energy Storage Applications, ECS J. Solid State SC 5, Q3021 (2016).

[14] N. O. Weiss, H. Zhou, L. Liao, Y. Liu, S. Jiang, Y. Huang, and X. Duan, Graphene: An Emerging Electronic Material, Adv. Mater. 24, 5782 (2012).

[15] P. Avouris, Z. Chen, and V. Perebeinos, Carbon-Based Electronics, Nat. Nanotechnol. 2, 605 (2007).

[16] B. Savoie, A Rigorous Proof of the Bohr–van Leeuwen Theorem in the Semiclassical Limit, Rev. Math. Phys. 27, 1550019 (2015).

[17] J. P. Hansen, D. Levesque, and J. J. Weis, Self-Diffusion in the Two-Dimensional, Classical Electron Gas, Phys. Rev. Lett. 43, 979 (1979).

[18] T. Yamada and D. K. Ferry, Magnetotransport Properties of Lateral-Surface Superlattices by Molecular-Dynamics Monte Carlo Simulation, Phys. Rev. B 47, 1444 (1993).

[19] G. S. Dubey and G. Gumbs, Melting and Dynamics of Two-Dimensional Coulomb Systems in the Presence of a Magnetic Field, Phys. Rev. B 56, 2957 (1997).

[20] G. Gumbs and G. S. Dubey, Effect of Modulation and Magnetic Field on the Properties of Two-Dimensional Coulomb Systems, Phys. Rev. B 57, 3769 (1998).

[21] S. Ranganathan, R. E. Johnson, and K. N. Pathak, Molecular Dynamics Study of Diffusion in a Bilayer Electron Gas, Phys. Rev. E Stat. Phys. Plasmas Fluids Relat. Interdiscip. Topics 65, 5 (2002).

[22] Y. Feng, J. Goree, B. Liu, T. P. Intrator, and M. S. Murillo, Superdiffusion of Two-Dimensional Yukawa Liquids Due to a Perpendicular Magnetic Field, Phys. Rev. E Stat. Nonlin. Soft Matter Phys. 90, 013105 (2014).

[23] T. Ott, H. Löwen, and M. Bonitz, Dynamics of Two-Dimensional One-Component and Binary Yukawa Systems in a Magnetic Field, Phys. Rev. E Stat. Nonlin. Soft Matter Phys. 89, 013105 (2014).

[24] P. J. Hoogerbrugge and J. M. V. A. Koelman, Simulating Microscopic Hydrodynamic Phenomena with Dissipative Particle Dynamics, Europhys. Lett. 19, 155 (1992).

[25] P. Español and P. Warren, Statistical Mechanics of Dissipative Particle Dynamics, Europhys. Lett. 30, 191 (1995).

[26] F. Alarcón, E. Pérez, and A. Gama Goicochea, Dissipative Particle Dynamics Simulations of Weak Polyelectrolyte Adsorption on Charged and Neutral Surfaces as a Function of the Degree of Ionization, Soft Matter 9, 3777 (2013).

[27] A. Gama Goicochea, Adsorption and Disjoining Pressure Isotherms of Confined Polymers Using Dissipative Particle Dynamics, Langmuir 23, 11656 (2007).

[28] R. D. Groot and P. B. Warren, Dissipative Particle Dynamics: Bridging the Gap between Atomistic and Mesoscopic Simulation, J. Chem. Phys. 107, 4423 (1997).



---
> 📄 **Página 20**
---

[29] Supplemental Material.

[30] M. P. Allen and D. J. Tildesley, Computer Simulations of Liquids (Oxford University Press, New York, 1987).

[31] A. O. Stone, M. J. Lea, P. Fozooni, and J. Frost, The Melting Temperature of a Two-Dimensional Electron Solid on Helium in a Magnetic Field, J. Phys.-Condens. Mat. 2, 485 (1990).

[32] P. Hartmann et al., Self-Diffusion in Two-Dimensional Quasimagnetized Rotating Dusty Plasmas, Phys. Rev. E 99, 075312 (2019).

[33] L. Spitzer, Particle Diffusion across a Magnetic Field, Phys. Fluids 3, 659 (1960).

[34] K. R. Vidal and S. D. Baalrud, Extended Space and Time Correlations in Strongly Magnetized Plasmas, Phys. Plasmas 28, 042103 (2021).

[35] J. Daligault, Practical Model for the Self-Diffusion Coefficient in Yukawa One-Component Plasmas, Phys. Rev. E 86, 047401 (2012).

[36] J. Clerouin, J.-P. Hansen, and B. Piller, Two-Dimensional Classical Electron Gas in a Periodic Field: Delocalization and Dielectric-Plasma Transition, Phys. Rev. A (Coll Park) 36, 2793 (1987).

Supplemental Material

for

# Self-Diffusion and Structure of a Quasi Two-Dimensional, Classical Coulomb Gas Under Increasing Magnetic Field and Temperature

J. D. Hernández Velázquez<sup>1</sup>, Z. Nussinov<sup>2,3</sup>, and A. Gama Goicochea<sup>1\*</sup>

<sup>1</sup>Tecnológico Nacional de México, Tecnológico de Estudios Superiores de Ecatepec, División de Ingeniería Química y Bioquímica, Ecatepec de Morelos, Estado de México 55210, Mexico

<sup>2</sup>Department of Physics, Washington University, St. Louis, Missouri 63130, USA

<sup>3</sup>Rudolf Peierls Centre for Theoretical Physics, University of Oxford, Oxford 0X1 3PU, United Kingdom

## Abstract

Here, full details are provided about the dissipative particle dynamics force field used to solve the motion of the charged spheres. Numerical simulation details are also provided, as well as snapshots of the system and some additional results.

\* Corresponding author. Email: agama@alumni.stanford.edu



---
> 📄 **Página 21**
---

## I. Dissipative particle dynamics

In the DPD model, the total force of each particle is the sum of three fundamental forces, a conservative $( \mathbf { F } _ { i j } ^ { C } )$ , a dissipative $( \mathbf { F } _ { i j } ^ { D } )$ and a random force $( \mathbf { F } _ { i j } ^ { R } )$ :

$$
\mathbf { F } _ { i j } = \sum _ { i \neq j } [ \mathbf { F } _ { i j } ^ { C } + \mathbf { F } _ { i j } ^ { D } + \mathbf { F } _ { i j } ^ { R } ] .\tag{S1}
$$

The conservative force is given by a soft, linearly decaying repulsive function:

$$
\mathbf { F } _ { i j } ^ { C } = \left\{ \begin{array} { l l } { a _ { i j } \big ( 1 - r _ { i j } \big ) \hat { \mathbf { r } } _ { i j } } & { \quad r _ { i j } \leq r _ { c } ^ { * } } \\ { 0 } & { \quad r _ { i j } > r _ { c } ^ { * } } \end{array} \right. ,\tag{S2}
$$

let $\mathbf { r } _ { i j } = \mathbf { r } _ { i } - \mathbf { r } _ { j } , \ r _ { i j } = | \mathbf { r } _ { i j } | , \ \hat { \mathbf { r } } _ { i j } = \mathbf { r } _ { i j } / r _ { i j }$ , where ${ \bf r } _ { i j }$ the relative position vector between the i-th and j-th particles, and the parameter $a _ { i j }$ is the maximum repulsion strength between the i-th and j-th particles. The dissipative and the random forces are, respectively:

$$
\mathbf { F } _ { i j } ^ { D } = \mathbf { \nabla } - \gamma \omega ^ { D } ( r _ { i j } ) [ \mathbf { r } _ { i j } \cdot \mathbf { v } _ { i j } ] \hat { \mathbf { r } } _ { i j }\tag{S3}
$$

$$
\mathbf { F } _ { i j } ^ { R } = \ \sigma \omega ^ { R } ( r _ { i j } ) \xi _ { i j } \hat { \mathbf { r } } _ { i j } ,\tag{S4}
$$

where $\sigma$ and $\gamma ,$ are the noise amplitude and the friction coefficient indicating the maximum strength of the dissipative and random force, respectively. These two parameters are related through the relationship: $k _ { B } T = \sigma ^ { 2 } / 2 \gamma$ ; where $k _ { B }$ is Boltzmann’s constant and $T$ the absolute temperature. In eq. (S3), $\mathbf { v } _ { i j } = \mathbf { v } _ { i } - \mathbf { v } _ { j }$ is the relative velocity vector between the i-th and j-th particles, whereas in eq. (S4) $\xi _ { i j } = \xi _ { j i }$ is a random number uniformly distributed between 0 and 1 with unit variance. The weight functions $\omega ^ { D } \big ( r _ { i j } \big )$ and $\omega ^ { R } \big ( r _ { i j } \big )$ depend on distance and vanish for $r _ { i j } > r _ { c }$ , and are chosen for computational convenience to be (see [1,2]):

$$
\begin{array} { r } { \omega ^ { D } \big ( r _ { i j } \big ) = [ \omega ^ { R } ( r _ { i j } ) ] ^ { 2 } = m a x \Big \{ \Big ( 1 - \frac { r _ { i j } } { r _ { c } ^ { * } } \Big ) ^ { 2 } \ , 0 \Big \} , } \end{array}\tag{S5}
$$


---
> 📄 **Página 22**
---


where $r _ { c }$ the cutoff radius of the three forces (eqs. (S2)-(S4)).

In the DPD model, $r _ { c } ^ { * }$ is the inherent length scale and it is regularly chosen as the reduced unit of length, $r _ { c } ^ { * } = 1$ . Additionally, the values of the parameters of the dissipative and the random forces are chosen as $\gamma = 4 . 5$ and $\sigma = 3$ , respectively; so that the internal temperature of the system is $T ^ { * } = 1$ , this latter is used as the reduced unit of energy in DPD model [3].

To achieve the high degree of confinement at which all systems were subjected to obtain a quasi-two-dimensional regime, the systems were flanked by two implicit square surfaces placed at the ends of the z-direction of the simulation box. The force exerted over all particles by the effective walls is represented by a unidirectional, linearly decaying force law [4], in much the same spirit as the DPD conservative force and is shown in eq. (S2):

$$
\begin{array} { r } { \mathbf { F } _ { w a l l } ( z _ { i w } ) = \left\{ \begin{array} { l l } { a _ { w } ( 1 - z _ { i } / z _ { c } ^ { * } ) \hat { \mathbf { z } } \quad } & { z _ { i w } \leq z _ { c } ^ { * } } \\ { 0 \quad } & { z _ { i w } > z _ { c } ^ { * } } \end{array} \right. } \end{array}\tag{S6}
$$

where $a _ { w } = 1 2 0 . 0$ is the maximum repulsive strength exerted by any of the two walls over each DPD particle, which depends on the separation distance between the i-th particle and the wall, $z _ { i w }$ , and the cutoff distance, $z _ { c } ^ { * } = 1 r _ { c } ^ { * }$ ; 𝒛̂ is the unit vector along the z-axis. This soft, repulsive force model has been implemented successfully in DPD simulations to study different phenomena under confinement [4–7].

The electrostatic interaction between particles is modeled by the implementation of the Ewald sums method [8,9] using charge distributions instead of point charges [10]. The charge distributions are defined as a Slater-type, radially decaying charge density function, given by

$$
\begin{array} { r } { \rho _ { \boldsymbol { q } ^ { * } } ( \boldsymbol { r } ^ { * } ) = \frac { \boldsymbol { q } ^ { * } } { \pi \lambda ^ { 3 } } e ^ { - 2 \boldsymbol { r } ^ { * } / \lambda } , } \end{array}\tag{S7}
$$


---
> 📄 **Página 23**
---


where 𝜆 is the decay length of the charge [10,11]. When the charge density, $\rho _ { q ^ { * } }$ in eq. (S7) is integrated over space one finds that the total charge in the particle is $q ^ { * }$ . In general, the forces between charge distributions cannot be calculated analytically. However, for the model given by eq. (S7) there is an accurate approximate expression that has been successfully tested in various applications [11–15]. The magnitude of the electrostatic potential between two charge distributions is defined by [10,11]:

$$
\begin{array} { r } { U ( r ^ { * } ) = \frac { \Gamma } { 4 \pi } \Big ( \frac { q _ { i } ^ { * } q _ { j } ^ { * } } { r ^ { * } } \Big ) \big [ 1 - ( 1 + \kappa r ^ { * } ) e ^ { - 2 \kappa r ^ { * } } \big ] , } \end{array}\tag{S8}
$$

while the force derived from it is given by

$$
\begin{array} { r } { \mathbf { F } _ { i j } ^ { E } ( r ^ { * } ) = \frac { \Gamma } { 4 \pi } \Big ( \frac { q _ { i } ^ { * } q _ { j } ^ { * } } { r ^ { * 2 } } \Big ) \left[ 1 - ( 1 + 2 \kappa r \{ 1 + \kappa r ^ { * } \} ) e ^ { - 2 \kappa r ^ { * } } \right] \hat { \mathbf { r } } _ { i j } } \end{array}\tag{S9}
$$

where, $\Gamma = e ^ { 2 } / k _ { B } T \varepsilon _ { 0 } \varepsilon _ { T } r _ { c }$ and $\kappa = r _ { c } / \lambda ;$ 𝑒 is the electron charge, and the constants $\varepsilon _ { 0 }$ and $\varepsilon _ { T }$ are the dielectric constants of vacuum and water at room temperature, respectively. When Ewald sums are applied to confined systems, as is our case, additional care must be taken because the Fourier transforms involved cannot be performed straightforwardly due to the lack of three-dimensional periodicity [16]. This problem can be overcome by applying an additional force along the z-axis to all the charged particles:

$$
\begin{array} { r } { \mathbf { F } _ { i } ^ { M } ( z ) = - \frac { \Gamma } { V } q _ { i } ^ { * } M _ { z } \hat { \mathbf { z } } , } \end{array}\tag{S10}
$$

where

$$
\begin{array} { r } { M _ { z } = \sum _ { i = 1 } ^ { N } q _ { i } ^ { * } z _ { i } . } \end{array}\tag{S11}
$$


---
> 📄 **Página 24**
---


In eq. (S10) 𝑉 is the volume of the simulation cell and $M _ { z }$ is the total dipole moment, see eq. (S11), which must be removed out of the simulation cell for each particle. If the force in eq. (S10) is applied to each DPD particle [12,16], one can successfully implement the three-dimensional Ewald sums to confined DPD particles with charge distributions. Full details can be found in the work of Alarcón et al. [12].

The contribution of the external magnetic field applied in the z-direction of the simulation box, $\mathbf { B } ^ { * } = B _ { Z } ^ { * } \hat { \mathbf { z } }$ , where the Lorentz force has its usual form:

$$
\mathbf { F } _ { i } ^ { B } = q _ { i } ^ { * } ( \mathbf { v } _ { i } \times \mathbf { B } ^ { * } )\tag{S12}
$$

where, the magnitude of the magnetic field, $B _ { Z } ^ { * }$ , goes from $B _ { Z } ^ { * } = 0$ to $B _ { Z } ^ { * } = 0 . 1$

## II. Simulation details

All the simulations reported here are performed in reduced units and under canonical ensemble conditions (𝑁𝑉𝑇). The total number of particles, 𝑁, in the systems modeled is \$2 \times 1 0 ^ { 2 }$ , except for the calculation of the radial distribution functions, where \$3 \times 1 0 ^ { 4 }$ DPD particles were used in the simulation box. The volume of the simulation box is $V = L _ { x } ^ { * } \times L _ { y } ^ { * } \times L _ { z } ^ { * } = 8 0 \times 8 0 \times 1 \ : r _ { c } ^ { * 3 }$ , for $N = 2 \times 1 0 ^ { 2 }$ , and $V = 1 0 ^ { 3 } \times 1 0 ^ { 3 } \times 1 \ : r _ { c } ^ { * 3 }$ for $N = 3 \times 1 0 ^ { 4 }$ . Periodic boundary conditions are applied along the x- and y-directions of the simulation box but not along the z-direction because the system is confined in that direction. To integrate the equations of motion we use a version of the Velocity-Verlet algorithm adapted to DPD model [17]. The time step chosen to integrate the equation of motion is $\Delta t ^ { * } = 0 . 0 3 \tau . \mathrm { A l l }$ simulations were run for at least \$1 \times 1 0 ^ { 7 }$ time steps and up to \$4 \times 1 0 ^ { 7 }$ time steps, with the first half used to reach equilibrium and the second half used for the production phase. The simulations are carried out using a code developed by the group of one of us (A.G.G.), which has been benchmarked and thoroughly tested [12].



---
> 📄 **Página 25**
---

The real part of the Ewald sums is cut off at $r _ { E } ^ { * } = 3 . 0 r _ { c } ^ { * }$ , and $\alpha _ { 0 } = 0 . 1 5 \mathring { \mathrm { A } } ^ { - 1 }$ . The latter is the factor that determines the contribution in real space of the Ewald sums [10]. The value for 𝜆 and $q ^ { * }$ in eq. (S7) are chosen in all cases as $\lambda = 6 . 9 5 \mathrm { ~ \AA ~ }$ and $q ^ { * } = 4 e$ . For the part of the Coulomb interaction calculated in Fourier space, a maximum reciprocal vector $\vec { \pmb { k } } ^ { m a x } = ( 5 , 5 , 5 )$ is chosen. The constants 𝜅 and Γ in eq. (S9) are chosen as $\kappa =$ 0.929 and $\Gamma = 1 3 . 8 7$ , following Terrón-Mejía et al. [10] and Groot [18], respectively. Because there are equal numbers of positively and negatively charged particles, the net charge in the system is always zero.

The self-diffusion coefficient, 𝐷, was calculated through the averaged mean-square displacements (MSD) of all DPD particles:

$$
\begin{array} { r } { \mathrm { M S D } = \left. \frac { 1 } { N } \sum _ { i = 1 } ^ { N } | \mathbf { r } _ { i } ( t ) - \mathbf { r } _ { i } ( 0 ) | ^ { 2 } \right. = 6 D t , } \end{array}\tag{S13}
$$

using the last \$1 0 ^ { 5 }$ time steps of each simulation to calculate the MSD.

The physical units of all quantities used in the simulations, have a conversion factor to SI units, which are related to the DPD units of mass (𝑚), length $( r _ { c } )$ , energy $( k _ { B } T )$ charge (𝑞) and time (𝜏). For instance, to attach physical units to the value of the magnetic field given in reduced units, the magnitude of the Lorentz force is used:

$$
\begin{array} { r } { B _ { 0 } = \frac { F _ { 0 } } { e v _ { 0 } } , } \end{array}\tag{S14}
$$

where the units of force are given by $F _ { 0 } = k _ { B } T _ { 0 } / r _ { C }$ . The units of velocity are $v _ { 0 } =$ $r _ { c } / \tau$ . Using $T _ { 0 } = 1 K$ , as in typical relevant experiments [19,20], $r _ { c } = 6 . 4 6 \AA$ [3] and the characteristic time $\tau = 3 p s$ , one finds that $B _ { 0 } = 6 1 9 . 2 6 T$ . Thus, the magnetic field



---
> 📄 **Página 26**
---

used in our simulations is $B _ { Z } = B _ { 0 } B _ { Z } ^ { * } ;$ given the range of $B _ { Z } ^ { * }$ values used in this work, we find that \$0 \leq B _ { Z } \leq 6 1 . 9 2 T$ . Table 1 displays the values of the main DPD units used in the current work, and their conversion factors to SI units.

Table 1. Table of the main reduced DPD units used in this work, and their conversion factors to SI units.
<table><tr><td>DPD unit</td><td>SI conversion factor</td></tr><tr><td>Mass,  $m ^ { * } = 1$  [m]</td><td> \$9 \times 1 0 ^ { - 2 3 } \mathrm { g }$ </td></tr><tr><td>Length,  $r _ { c } ^ { * } = 1$   $[ r _ { c } ]$ </td><td> \$6 . 4 6 \times 1 0 ^ { - 1 0 } \mathrm { m }$ </td></tr><tr><td>Energy,  $E ^ { * } = 1$   $[ k _ { B } T ]$ </td><td> \$4 . 1 4 \times 1 0 ^ { - 2 1 } \mathrm { ~ J }$ </td></tr><tr><td>Charge,  $q ^ { * } = 4$  [e]</td><td> \$1 . 6 0 2 \times 1 0 ^ { - 1 9 } \mathrm { C }$ </td></tr><tr><td>Time,  $\Delta t ^ { * } = 0 . 0 3$  [τ]</td><td> \$3 . 0 1 2 \times 1 0 ^ { - 1 2 } s$ </td></tr><tr><td>Magnetic field strength,  $\left[ B _ { 0 } \right]$   $\boldsymbol { B _ { z } ^ { * } } = 0 . 0 1 , 0 . 0 2 5 , 0 . 0 5 , 0 . 0 7 5 , 0 . 1$ </td><td>619.26 T</td></tr><tr><td>Self-diffusion coefficient,  $D ^ { * }$   $[ r _ { c } ^ { 2 } / \tau ]$ </td><td> \$1 . 3 9 2 \times 1 0 ^ { - 7 } \mathrm { m } ^ { 2 } / s$ </td></tr></table>

The cyclotron and plasma frequencies are given by their usual definitions, namely $\begin{array} { r } { \omega _ { c } ^ { * } = \frac { q ^ { * } B _ { Z } ^ { * } } { m ^ { * } } } \end{array}$ and $\begin{array} { r } { \omega _ { p } ^ { * 2 } = \frac { \rho ^ { * } q ^ { * 2 } } { \varepsilon _ { 0 } m ^ { * } a ^ { * } } } \end{array}$ , respectively.

## III. Additional results

(a)  
![](IMG/4e9b870116790305b5ffceea2e3e29de4a7c86a9c1cd104375656c29dd01bbad.jpg)

(b)  
![](IMG/ce4821e451cd3c6c8dcd6d077cd9b4f32415baf5360124f70f47b406424cff4c.jpg)



---
> 📄 **Página 27**
---

Figure S1. Snapshots on the xy-plane of the system of $N = 2 0 0$ charged spheres restricted to move under quasi-2d conditions (a) below $T _ { C } ^ { * }$ and (b) above $T _ { C } ^ { \ast } ~ ( T ^ { \ast } / T _ { C } ^ { \ast } =$ 0.75 and $T ^ { * } / T _ { C } ^ { * } = 3 . 7 5$ , respectively). Red spheres represent positively charged particles, while blue spheres are negatively charged. For both cases, the magnetic field applied is $B _ { Z } ^ { * } = 0 . 1$ . The snapshots were obtained using OVITO [21].

In Fig. S1 one finds snapshots of the quasi-2d system of charged spheres (a) below, and (b) above the transition temperature, under the maximum strength of the magnetic field modeled in this work. All particles are condensed into a single structure below $T _ { C } ^ { * }$ , while most of them are unpaired above it. See also [13].

![](IMG/248a48d195d47f81275ac17c69073a2466d10b3f5e442a5c732abb3ce883b3de.jpg)  
Figure S2. Specific heat dependence on temperature for the system, as the intensity of the magnetic field is increased. The temperature is normalized by $T _ { C } ^ { * }$ . The dashed lines are only guides for the eye. The data for $B _ { Z } ^ { * } = 0 . 0$ were taken from [13].

The specific heat $C _ { V } ^ { * }$ dependence of reduced temperature under increasing magnetic field is shown in Fig. S2. To obtain $C _ { V } ^ { * }$ , the total energy was calculated for all temperatures and its numerical derivative was acquired as differences in energy over differences in temperature, [13]. The application of the magnetic field does not change the melting temperature of the system, which always occurs slightly above $T _ { C } ^ { * }$ , as in the unmagnetized systems [13].



---
> 📄 **Página 28**
---



---
> 📄 **Página 29** *(aprox)*
---



---
> 📄 **Página 30** *(aprox)*
---

![](IMG/cfd64a7ef19c49911bc26b7e32ada58e0058090cf133772ead0047de10b17ce9.jpg)  
Figure S3. Map of the self-diffusion constant as a function of the coupling constant $\Gamma ^ { * }$ and the parameter $\beta ^ { * } = \omega _ { C } ^ { * } / \omega _ { P } ^ { * }$ . The color bar on the right shows the range of values of the self-diffusion parameter in logarithmic scale, for clarity.

Lastly, in Fig. S3 there is a map showing how the self-diffusion coefficient changes as a function of the variables $\Gamma ^ { * }$ and $\beta ^ { * }$ , simultaneously. The bar on the right of the figure shows the range of values of the self-diffusion coefficient, in logarithmic scale. The highest values of $D ^ { * }$ are obtained in the region of low $\beta ^ { * }$ and low $\Gamma ^ { * }$ , i.e., for small values of the magnetic field and at high temperatures, respectively.

## REFERENCES

[1] P. J. Hoogerbrugge and J. M. V. A. Koelman, Simulating Microscopic Hydrodynamic Phenomena with Dissipative Particle Dynamics, Europhys. Lett. 19, 155 (1992).

[2] P. Español and P. Warren, Statistical Mechanics of Dissipative Particle Dynamics, Europhys. Lett. 30, 191 (1995).

[3] R. D. Groot and P. B. Warren, Dissipative Particle Dynamics: Bridging the Gap between Atomistic and Mesoscopic Simulation, J. Chem. Phys. 107, 4423 (1997).

[4] A. Gama Goicochea, Adsorption and Disjoining Pressure Isotherms of Confined Polymers Using Dissipative Particle Dynamics, Langmuir 23, 11656 (2007).

[5] Z. Li, X. Bian, Y.-H. Tang, and G. E. Karniadakis, A Dissipative Particle Dynamics Method for Arbitrarily Complex Geometries, J. Comput. Phys. 355, 534 (2018).

[6] E. Mayoral, J. D. Hernández Velázquez, and A. Gama Goicochea, The Viscosity of Polyelectrolyte Solutions and Its Dependence on Their Persistence Length, Concentration and Solvent Quality, RSC Adv. 12, 35494 (2022).

[7] J. D. Hernández Velázquez and A. Gama Goicochea, Hyperscaling of the Correlation Length, Interfacial Tension, and Specific Heat in Two-Dimensional and Quasi-Two-Dimensional Liquids, J. Chem. Phys. 158, (2023).

[8] M. P. Allen and D. J. Tildesley, Computer Simulations of Liquids (Oxford University Press, New York, 1987).

[9] F. Alarcón, G. Pérez-Hernández, E. Pérez, and A. Gama Goicochea, Coarse-Grained Simulations of the Salt Dependence of the Radius of Gyration of Polyelectrolytes as Models for Biomolecules in Aqueous Solution, Eur. Biophys. J. 42, 661 (2013).

[10] M. González-Melchor, E. Mayoral, M. E. Velázquez, and J. Alejandre, Electrostatic Interactions in Dissipative Particle Dynamics Using the Ewald Sums, J. Chem. Phys. 125, 224107 (2006).

[11] C. Ibergay, P. Malfreyt, and D. J. Tildesley, Electrostatic Interactions in Dissipative Particle Dynamics: Toward a Mesoscale Modeling of the Polyelectrolyte Brushes, J. Chem .Theory Comput. 5, 3245 (2009).

[12] F. Alarcón, E. Pérez, and A. Gama Goicochea, Dissipative Particle Dynamics Simulations of Weak Polyelectrolyte Adsorption on Charged and Neutral Surfaces as a Function of the Degree of Ionization, Soft Matter 9, 3777 (2013).

[13] A. Gama Goicochea and Z. Nussinov, Topological Phase Transition in a Quasi-Two-Dimensional Coulomb Gas, Phys. Rev. E 107, 014104 (2023).

[14] I. M. Telles and A. P. dos Santos, Electroosmotic Flow Grows with Electrostatic Coupling in Confining Charged Dielectric Surfaces, Langmuir 37, 2104 (2021).

[15] K. Procházka, Z. Limpouchová, M. Štěpánek, K. Šindelka, and M. Lísal, DPD Modelling of the Self- and Co-Assembly of Polymers and Polyelectrolytes in Aqueous Media: Impact on Polymer Science, Polymers (Basel) 14, 404 (2022).

[16] I.-C. Yeh and M. L. Berkowitz, Ewald Summation for Systems with Slab Geometry, J. Chem. Phys. 111, 3155 (1999).

[17] I. Vattulainen, M. Karttunen, G. Besold, and J. M. Polson, Integration Schemes for Dissipative Particle Dynamics Simulations: From Softly Interacting Systems towards Hybrid Models, J. Chem. Phys. 116, 3967 (2002).

[18] R. D. Groot, Electrostatic Interactions in Dissipative Particle Dynamics-Simulation of Polyelectrolytes and Anionic Surfactants, J. Chem. Phys. 118, 11265 (2003).

[19] A. O. Stone, M. J. Lea, P. Fozooni, and J. Frost, The Melting Temperature of a Two-Dimensional Electron Solid on Helium in a Magnetic Field, J. Phys-Condens. Matt. 2, 485 (1990).

[20] Z. Hu et al., Evidence of the Berezinskii-Kosterlitz-Thouless Phase in a Frustrated Magnet, Nat. Commun. 11, 5631 (2020).

[21] A. Stukowski, Visualization and Analysis of Atomistic Simulation Data with OVITO– the Open Visualization Tool, Model. Simul. Mat. Sci. Eng. 18, 015012 (2010).