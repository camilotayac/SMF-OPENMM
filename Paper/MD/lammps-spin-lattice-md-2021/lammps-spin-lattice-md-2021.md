---
pdf_source: 'lammps-spin-lattice-md-2021.pdf'
converted_at: '2026-12-24T13:08:45.463810'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 424.24
---



---
> 📄 **Página 1**
---

# Spin-lattice model for cubic crystals

P. Nieves<sup>1</sup>,<sup>∗</sup> J. Tranchida<sup>2</sup>, S. Arapan<sup>1</sup>, and D. Legut<sup>1</sup>

<sup>1</sup> IT4Innovations, VSB - Technical University of Ostrava,<sup>ˇ</sup>

17. listopadu 2172/15, 70800 Ostrava-Poruba, Czech Republic and

<sup>2</sup> Computational Multiscale Department, Sandia National Laboratories,

P.O. Box 5800, MS 1322, 87185 Albuquerque, NM, United States

(Dated: March 2, 2021)

We present a methodology based on the Neel model to build a classical spin-lattice Hamiltonian for cubic´ crystals capable of describing magnetic properties induced by the spin-orbit coupling like magnetocrystalline anisotropy and anisotropic magnetostriction, as well as exchange magnetostriction. Taking advantage of the analytical solutions of the Neel model, we derive theoretical expressions for the parameterization of the exchange´ integrals and Neel dipole and quadrupole terms that link them to the magnetic properties of the material. This´ approach allows to build accurate spin-lattice models with the desire magnetoelastic properties. We also explore a possible way to model the volume dependence of magnetic moment based on the Landau energy. This new feature can allow to consider the effects of hydrostatic pressure on the saturation magnetization. We apply this method to develop a spin-lattice model for BCC Fe and FCC Ni, and we show that it accurately reproduces the experimental elastic tensor, magnetocrystalline anisotropy under pressure, anisotropic magnetostrictive coefficients, volume magnetostriction and saturation magnetization under pressure at zero-temperature. This work could constitute a step towards large-scale modeling of magnetoelastic phenomena.

arXiv:2012.05076v3 [cond-mat.mtrl-sci] 1 Mar 2021

## I. INTRODUCTION

Magnetoelastic interactions couple the motion of atoms in a magnetic material with atomic magnetic moments, and allow to transfer mechanical and thermal energies between phonon and magnon subsystems<sup>1</sup>. Magnetoelasticity is of great interest for applications, but also from a fundamental point of view. For instance, precise control of magnetization through a mechanical excitation of the motion of atoms in magnetic materials, and vice versa, has enabled the development of a wide range of technological applications such as sensors (torque sensors, motion and position sensors, force and stress sensors) and actuators (sonar transducer, linear motors, rotational motors, and hybrid magnetostrictive/piezoelectric devices)<sup>2–5</sup>. Similarly, the combination of magnetism and heat is exploited in many applications like heat-assisted magnetic recording (HAMR)<sup>6</sup>, thermally assisted magnetic random access memory (MRAMs)<sup>7</sup>, ultrafast all-optically induced magnetization dynamics<sup>8,9</sup>, magnetic refrigeration<sup>10</sup>, and biomedical magnetic hyperthermia<sup>11</sup>.

Magnetoelastic effects can also have a strong influence on the thermo-mechanical properties of materials. This is for example the case of the phononic component of the thermal conductivity. Though magnon-phonon scattering, it can abruptly change through magnetic phase-transitions<sup>12,13</sup>. For metallic oxides presenting strong magnetoelastic effects, and for which accurate thermal conductivity predictions can be of practical importance (such as uranium dioxide<sup>14</sup>), the development of accurate numerical models is still an ongoing process. Similarly, magnetoelastic effects can also play an important role in the thermal expansion of magnetic materials like in Invars, where is large enough to cancel the normal thermal contraction, leading to nearly zero net thermal contraction over a broad range of temperatures<sup>15</sup>.

These new ideas have opened up interesting opportunities and questions about how to model and study magnetocaloric and magneto-elastic phenomena within a multi-scale approach. In particular, the coarse-grained modeling of spinorbit coupling (SOC) through magnetocrystalline anisotropy (MCA) in SD-MD is currently a bottle neck of this issue<sup>27</sup>.

Presently, the theoretical and modeling techniques have reached a great level of development and accuracy to describe the uncoupled dynamics of magnons and phonons at different spatial and time scales. Typically, in magnetic materials this is done by constraining or neglecting either the motion of atomic magnetic moments or atoms. For example, in spin-polarized ab-inito molecular dynamics (AIMD) magnetic moments are constrained in certain directions and only atomic positions are updated in each time step, while in classical atomistic spin dynamics (SD) and molecular dynamics (MD) the motion of atoms or spins are neglected, respectively<sup>16–18</sup>. However, it is still a challenge to find suitable modeling approaches to deal with processes where the interaction between magnons and phonons is essential, like in magneto-caloric and magnetoelastic phenomena. The lack of such models is limiting the multi-scale design of materials suitable for relevant technological applications based on these physical processes. Recently, novel attempts to address this problem have been proposed. Stockem et al. demonstrated that for small supercells, a consistent interface can be designed to couple spin-polarized AIMD and classical SD<sup>19</sup>. Although offering an excellent level of accuracy, this approach presents the space and time scale limitations of first-principles approaches, and does not appear to be suited for running meso-scale magneto-elastic simulations. Another concept, referred to as “spin-lattice dynamics”, is based on the combination of classical spin and molecular dynamics (SD-MD), which includes the spatial dependence of exchange integrals in the spin equation of motion, among other features<sup>20–26</sup>. The computational cost of this classical approach scales linearly with the number of magnetic atoms in the system<sup>26</sup>. Combined to accurate massively parallel algorithms, this enables the simulation of multi-million magnetic atom systems on time scales sufficient to accurately study magnon-phonon relaxation processes<sup>22,26</sup>.



---
> 📄 **Página 2**
---

The single-ion model of MCA is widely used in SD, but unfortunately it does not couple atom and spin degrees of freedom. This drawback can be overcome using the Neel´ model (two-ion model) that reproduces the correct symmetry of MCA, and couples atom and spin motion. Hence, despite some limitations of the Neel model concerning non-magnetic´ atoms and its phenomenological nature<sup>28</sup>, it seems a promising starting point to build a SD-MD model capable of simulating magneto-caloric and magneto-elastic phenomena. In this work, we propose a general procedure to find the parameters of the Neel model within the Bethe-Slater curve ´ <sup>29–31</sup> that reproduces the MCA, isotropic and anisotropic magnetoelastic properties, and magnetization under pressure for cubic crystals at zero-temperature accurately.

## II. METHODOLOGY

## A. Spin-Lattice Hamiltonian

In the following discussion, we consider the spin-lattice Hamiltonian

$$
\mathcal { H } _ { s l } ( \pmb { r } , \pmb { p } , \pmb { s } ) = \mathcal { H } _ { m a g } ( \pmb { r } , \pmb { s } ) + \sum _ { i = 1 } ^ { N } \frac { \pmb { p } _ { i } } { 2 m _ { i } } + \sum _ { i , j = 1 } ^ { N } \mathcal { V } ( r _ { i j } ) ,\tag{1}
$$

where $r _ { i } , p _ { i } , s _ { i } ,$ and $m _ { i }$ stand for the position, momentum, normalized magnetic moment and mass for each atom i in the system, respectively, $\begin{array} { r } { \mathcal { V } ( r _ { i j } ) = \mathcal { V } ( | { \boldsymbol { r } } _ { i } - { \boldsymbol { r } } _ { j } | ) } \end{array}$ is the interatomic potential energy and N is the total number of atoms in the system with total volume V. Here, we include the following interactions in the magnetic energy

$$
\begin{array} { l } { { \displaystyle { \mathcal { H } } _ { m a g } ( { \pmb r } , { \pmb s } ) = - \mu _ { 0 } \sum _ { i = 1 } ^ { N } \mu _ { i } ( { \pmb \nu } ) { \pmb H } \cdot { \pmb s } _ { i } - \frac { 1 } { 2 } \sum _ { i , j = 1 , i \neq j } ^ { N } J ( r _ { i j } ) { \pmb s } _ { i } \cdot { \pmb s } _ { j } } } \\ { { \displaystyle ~ + ~ { \mathcal { H } } _ { L } ( { \pmb \nu } ) + { \mathcal { H } } _ { N e e l } ( { \pmb r } , { \pmb s } ) } , } \end{array}\tag{2}
$$

where $\mu _ { i } ( \nu )$ is the atomic magnetic moment that depends on the volume per atom of the system $\nu = V / N , \mu _ { 0 }$ is the vacuum permeability, H is the external magnetic field, $J ( r _ { i j } )$ is the exchange parameter. The quantity $\mathcal { H } _ { L }$ is the Landau energy<sup>22,32–34</sup>

$$
\mathcal { H } _ { L } ( \nu ) = \sum _ { i = 1 } ^ { N } ( A _ { i } \mu _ { i } ^ { 2 } ( \nu ) + B _ { i } \mu _ { i } ^ { 4 } ( \nu ) + C _ { i } \mu _ { i } ^ { 6 } ( \nu ) ) ,\tag{3}
$$

where $A _ { i } , B _ { i }$ and $C _ { i }$ are parameters, while $\mathcal { H } _ { N \acute { e } e l }$ is the Neel´ interaction

$$
\begin{array} { l } { { \displaystyle { \mathcal H } _ { N \ell e l } = - \frac { 1 } { 2 } \sum _ { i , j = 1 , i \neq j } ^ { N } \{ g ( \boldsymbol { r } _ { i j } ) + l _ { 1 } ( \boldsymbol { r } _ { i j } ) \left[ ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { i } ) ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { j } ) - \frac { \boldsymbol { s } _ { i } \cdot \boldsymbol { s } _ { j } } { 3 } \right] } } \\ { { \displaystyle ~ + q _ { 1 } ( \boldsymbol { r } _ { i j } ) \left[ ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { i } ) ^ { 2 } - \frac { \boldsymbol { s } _ { i } \cdot \boldsymbol { s } _ { j } } { 3 } \right] \left[ ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { j } ) ^ { 2 } - \frac { \boldsymbol { s } _ { i } \cdot \boldsymbol { s } _ { j } } { 3 } \right] } } \\ { { \displaystyle ~ + q _ { 2 } ( \boldsymbol { r } _ { i j } ) \left[ ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { i } ) ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { j } ) ^ { 3 } + ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { j } ) ( \boldsymbol { e } _ { i j } \cdot \boldsymbol { s } _ { i } ) ^ { 3 } \right] \} , } } \end{array}\tag{4}
$$

where $e _ { i j } = { r _ { i j } } / { r _ { i j } }$ , and

$$
\begin{array} { l } { \displaystyle { l _ { 1 } ( r _ { i j } ) = l ( r _ { i j } ) + \frac { 1 2 } { 3 5 } q ( r _ { i j } ) , } } \\ { \displaystyle { q _ { 1 } ( r _ { i j } ) = \frac { 9 } { 5 } q ( r _ { i j } ) , } } \\ { \displaystyle { q _ { 2 } ( r _ { i j } ) = - \frac { 2 } { 5 } q ( r _ { i j } ) . } } \end{array}\tag{5}
$$

In the case of a collinear state $( \pmb { s } _ { i } \parallel \pmb { s } _ { j } )$ , the Eq. 4 is reduced to

$$
\begin{array} { l } { \displaystyle { \mathcal { H } } _ { N \hat { e } e l } = - \frac { 1 } { 2 } \sum _ { i , j = 1 , i \neq j } ^ { N } \{ g ( \boldsymbol { r } _ { i j } ) + l ( \boldsymbol { r } _ { i j } ) \left( \cos ^ { 2 } \Psi _ { i j } - \frac { 1 } { 3 } \right) } \\ { \displaystyle + q ( \boldsymbol { r } _ { i j } ) \left( \cos ^ { 4 } \Psi _ { i j } - \frac { 6 } { 7 } \cos ^ { 2 } \Psi _ { i j } + \frac { 3 } { 3 5 } \right) \} } \end{array}\tag{6}
$$

where cos $\Psi _ { i j } = \pmb { e } _ { i j } \cdot \pmb { s } _ { i }$ . The Neel energy reproduces the cor-´ rect symmetry of MCA and magnetoelastic energy<sup>28</sup>. It is convenient to use $g ( r _ { i j } )$ to offset the exchange and Landau energy in order to allow the forces and pressure become zero at the ground state, as detailed in Ma et $a l . ^ { 2 0 }$ . To do so, we write this function as

$$
g ( r _ { i j } ) = - J ( r _ { i j } ) + \frac { 2 } { N - 1 } ( A _ { i } \mu _ { i } ^ { 2 } ( \nu ) + B _ { i } \mu _ { i } ^ { 4 } ( \nu ) + C _ { i } \mu _ { i } ^ { 6 } ( \nu ) ) .\tag{7}
$$

This offset does not affect the precession dynamics of the spins. However, it allows to offset the corresponding mechanical forces. This particular choice of the offset also implies that the spatial dependence of the exchange and Landau energy is not taken into account in the evaluation of the magnetic energy at the ground state. The exchange and Landau energies determine the value of magnetic moments<sup>32</sup>. In this model, we effectively take into account this fact by parameterizing the volume dependence of magnetic moment using first-principles calculations. The spatial dependence of the exchange and Landau energy would also contribute to the total energy when the lattice parameter is modified, influencing the energy versus volume curve from which the equation of state and elastic properties are derived. However, the lack of this contribution in the model should not compromise its accuracy as long as the interatomic potential $\mathcal { V } ( r _ { i j } )$ correctly reproduces the equation of state and elastic properties. Typically, interatomic potentials are developed and designed for this purpose. As a result of this offset, we see that the second term in Eq.7 cancels with the Landau energy, so that we can simplify the magnetic Hamiltonian Eq.(2) by removing the Landau energy

$$
\begin{array} { l } { \displaystyle \mathcal { H } _ { m a g } ( \pmb { r } , \pmb { s } ) = - \mu _ { 0 } \sum _ { i = 1 } ^ { N } \mu _ { i } ( \nu ) \pmb { H } \cdot \pmb { s } _ { i } - \frac { 1 } { 2 } \sum _ { \substack { i , j = 1 , i \neq j } } ^ { N } J ( r _ { i j } ) \pmb { s } _ { i } \cdot \pmb { s } _ { j } } \\ { \displaystyle \qquad + \mathcal { H } _ { N \bar { e } e l } ( \pmb { r } , \pmb { s } ) , } \end{array}\tag{8}
$$

and setting

$$
g ( r _ { i j } ) = - J ( r _ { i j } ) .\tag{9}
$$

Consequently, this approach has the advantage that it avoids the calculation of the parameters $A _ { i } , \ B _ { i }$ and $C _ { i }$ in the Landau energy (Eq.3). As shown in Section III B, the parameterization of the volume dependence of magnetic moment might be simpler than the calculation of the parameters in the Landau energy<sup>32</sup>. According to the Neel model, function´ $g ( r _ { i j } )$ can be linked to the volume magnetostriction induced by the exchange interactions (isotropic magnetostriction)<sup>35</sup>. The Neel dipole´ $( l ( r _ { i j } ) )$ and quadrupole $( q ( r _ { i j } ) )$ terms can describe the effects induced by SOC and crystal field interactions like MCA and its strain dependence (anisotropic magnetostriction) $) ^ { 3 5 }$ . Here, we take into account the spatial dependence of $J ( r _ { i j } ) , l ( r _ { i j } )$ and $q ( r _ { i j } )$ using the Bethe-Slater curve, as implemented in the SPIN package of LAMMPS<sup>26</sup>

$$
\begin{array} { r l r } & { } & { J ( r _ { i j } ) = 4 \alpha _ { J } \left( \frac { r _ { i j } } { \delta _ { J } } \right) ^ { 2 } \left[ 1 - \gamma _ { n } \left( \frac { r _ { i j } } { \delta _ { J } } \right) ^ { 2 } \right] e ^ { - \left( \frac { r _ { i j } } { \delta _ { J } } \right) ^ { 2 } } \Theta ( R _ { c , J } - r _ { i j } ) , } \\ & { } & { l ( r _ { i j } ) = 4 \alpha _ { l } \left( \frac { r _ { i j } } { \delta _ { l } } \right) ^ { 2 } \left[ 1 - \gamma _ { l } \left( \frac { r _ { i j } } { \delta _ { l } } \right) ^ { 2 } \right] e ^ { - \left( \frac { r _ { i j } } { \delta _ { l } } \right) ^ { 2 } } \Theta ( R _ { c , l } - r _ { i j } ) , } \\ & { } & { q ( r _ { i j } ) = 4 \alpha _ { q } \left( \frac { r _ { i j } } { \delta _ { q } } \right) ^ { 2 } \left[ 1 - \gamma _ { q } \left( \frac { r _ { i j } } { \delta _ { q } } \right) ^ { 2 } \right] e ^ { - \left( \frac { r _ { i j } } { \delta _ { q } } \right) ^ { 2 } } \Theta ( R _ { c , q } - r _ { i j } ) , } \end{array}\tag{10}
$$


---
> 📄 **Página 3**
---


where $\Theta ( R _ { c , n } - r _ { i j } )$ is the Heaviside step function and $R _ { c , n }$ $( n = J , l , q )$ is the cut-off radius. The parameters $\alpha _ { n } .$ , γ<sub>n</sub>, and $\delta _ { n } \ ( n = J , l , q )$ must be determined in order to reproduce the Curie temperature $( T _ { C } )$ and volume magnetostriction (ω<sub>s</sub>) via $J ( r _ { i j } )$ , as well as anisotropic magnetostriction and MCA through $l ( r _ { i j } )$ and $q ( r _ { i j } )$ . The parameterization of $J ( r _ { i j } )$ with the Bethe-Slater curve is a well established procedure. For instance, to find the values of $\mathrm { { \Omega } } \mathrm { { \bf { { \Psi } } } } , \mathrm { { \bf { { \Psi } } } } \mathrm { { \bf { { \Psi } } } }$ , and $\ S _ { J }$ , one can fit the Bethe-Slater curve to exchange parameters calculated with Density Functional Theory (DFT) at fixed equilibrium positions at zero-temperature<sup>26</sup>. However, in some cases this procedure might lead to spin-lattice models that don’t reproduce correctly either $T _ { C }$ or ${ \mathfrak { O } } _ { s }$ . Hence, a strategy to parameterize $J ( r _ { i j } )$ using the Bethe-Slater function in order to simulate correctly these properties is highly desirable. Similarly, the parameterization of $l ( r _ { i j } )$ and $q ( r _ { i j } )$ with the Bethe-Slater curve is a quite new approach, so that it is not clear how to obtain the values of these parameters yet. In Section II B, we propose a general procedure to obtain these parameters for cubic crystals based on the theoretical analysis of the Neel model´ <sup>35</sup>. In Section III B we explore a possible parameterization of the volume dependence of magnetic moment using the Landau energy. In the present work, we study this model only at zerotemperature. The equations of motion of this model at finitetemperature are those implemented in the SPIN package of LAMMPS<sup>18,26</sup>. A detailed description of these equations can be found in Ref. 26.

## B. Procedure to calculate the Bethe-Slater parameters of Neel´ interaction for cubic crystals

The basic idea to calculate the Bethe-Slater parameters for the Neel interaction is to find the theoretical relations that link´ Eq. (6) to both the MCA and magnetoelastic energies. To illustrate this method, we will apply it to simple cubic (SC), body-centered cubic (BCC) and face-centered cubic (FCC)

crystals. The MCA energy for cubic systems reads<sup>36</sup>

$$
\mathcal { H } _ { M C A } ^ { c u b } ( \mathbf { \boldsymbol { \alpha } } , r ) = V K _ { 1 } ( r ) ( \alpha _ { x } ^ { 2 } \alpha _ { y } ^ { 2 } + \alpha _ { x } ^ { 2 } \alpha _ { z } ^ { 2 } + \alpha _ { y } ^ { 2 } \alpha _ { z } ^ { 2 } ) ,\tag{11}
$$

where $K _ { 1 }$ is the first MCA constant with units of energy per volume, r is the distance to the first nearest neighbor, V is the volume of the system, and $\alpha _ { i } ( i = x , y , z )$ are the direction cosines of magnetization. From this equation we have

$$
V K _ { 1 } ( r ) = 4 \left[ \mathcal { H } _ { M C A } ^ { c u b } \left( \frac { 1 } { \sqrt { 2 } } , \frac { 1 } { \sqrt { 2 } } , 0 , r \right) - \mathcal { H } _ { M C A } ^ { c u b } ( 1 , 0 , 0 , r ) \right] .\tag{12}
$$

Next, we evaluate the Eq. 6 with magnetic moment directions $\begin{array} { r } { \pmb { s } = \left( \frac { 1 } { \sqrt { 2 } } , \frac { 1 } { \sqrt { 2 } } , 0 \right) } \end{array}$ and $\pmb { s } = ( 1 , 0 , 0 )$ up to first nearest neighbors, and we replace it in Eq. 12 in order to ensure that the Neel´ energy gives the correct MCA energy. And by doing so, we find the following relations for SC, BCC and $\bar { \mathrm { F C C } ^ { 3 7 } }$

$$
\begin{array} { l } { \displaystyle { S C : q ( \boldsymbol { r } _ { 0 } ) = \frac { V _ { 0 } K _ { 1 } ( \boldsymbol { r } _ { 0 } ) } { 2 N } = \frac { 1 } { 2 } r _ { 0 } ^ { 3 } K _ { 1 } ( \boldsymbol { r } _ { 0 } ) , } } \\ { \displaystyle { B C C : q ( \boldsymbol { r } _ { 0 } ) = - \frac { 9 V _ { 0 } K _ { 1 } ( \boldsymbol { r } _ { 0 } ) } { 1 6 N } = - \frac { \sqrt { 3 } } { 4 } r _ { 0 } ^ { 3 } K _ { 1 } ( \boldsymbol { r } _ { 0 } ) , } } \\ { \displaystyle { F C C : q ( \boldsymbol { r } _ { 0 } ) = - \frac { V _ { 0 } K _ { 1 } ( \boldsymbol { r } _ { 0 } ) } { N } = - \frac { 1 } { \sqrt { 2 } } r _ { 0 } ^ { 3 } K _ { 1 } ( \boldsymbol { r } _ { 0 } ) , } } \end{array}\tag{13}
$$

where $r _ { 0 }$ is the equilibrium distance to the first nearest neighbors, and N is the number of atoms in the equilibrium volume $V _ { 0 } .$ . Here, $q ( r _ { 0 } )$ has units of energy per atom. In Appendix A we show that the derivative of $q ( r )$ with respect to r can be written as

$$
\begin{array} { l } { { S C : r _ { 0 } \displaystyle \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = \frac { 3 } { 2 } r _ { 0 } ^ { 3 } K _ { 1 } ( r _ { 0 } ) \left[ 1 - \frac { B } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P } \right] _ { r = r _ { 0 } } , } } \\ { { B C C : r _ { 0 } \displaystyle \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { 3 \sqrt { 3 } } { 4 } r _ { 0 } ^ { 3 } K _ { 1 } ( r _ { 0 } ) \left[ 1 - \frac { B } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P } \right] _ { r = r _ { 0 } } , } } \\ { { F C C : r _ { 0 } \displaystyle \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { 3 } { \sqrt { 2 } } r _ { 0 } ^ { 3 } K _ { 1 } ( r _ { 0 } ) \left[ 1 - \frac { B } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P } \right] _ { r = r _ { 0 } } , } } \end{array}\tag{14}
$$

where B is the bulk modulus and P is pressure. Here again, $r _ { 0 } \partial q / \partial r$ has units of energy per atom. Note that the dipole term in $\operatorname { E q . }$ 6 cancels out after summing all first nearest neighbors, so that it does not contribute to the MCA in the cubic crystal symmetry. Since we are only considering Neel inter-´ actions up to the first nearest neighbors, we set the cut-off radius $R _ { c , q }$ in between the first and second nearest neighbors in Eq. 10, that is

$$
q ( r _ { 0 } ) = 4 \alpha _ { q } \left( \frac { r _ { 0 } } { \delta _ { q } } \right) ^ { 2 } \left[ 1 - \gamma _ { q } \left( \frac { r _ { 0 } } { \delta _ { q } } \right) ^ { 2 } \right] e ^ { - \left( \frac { r _ { 0 } } { \delta _ { q } } \right) ^ { 2 } } .\tag{15}
$$

The derivative of this function with respect to r is

$$
\left. \frac { \partial q } { \partial r } \right| _ { r = r _ { 0 } } = \frac { 8 \alpha _ { q } r _ { 0 } e ^ { - \left( \frac { r _ { 0 } } { \delta _ { q } } \right) ^ { 2 } } } { \ S _ { q } ^ { 6 } } \left[ \gamma _ { q } r _ { 0 } ^ { 4 } - ( 1 + 2 \gamma _ { q } ) \ S _ { q } ^ { 2 } r _ { 0 } ^ { 2 } + \delta _ { q } ^ { 4 } \right] .\tag{16}
$$

Hence, we have two equations with three unknown variables $\alpha _ { q } , \gamma _ { q } .$ , and $\delta _ { q } .$ . A reasonable strategy to reduce the number of unknown variables is to set $\delta _ { q }$ equal to the equilibrium distance to the first nearest neighbors $r _ { 0 } ( \delta _ { q } = r _ { 0 } )$ because it has unit of distance and can be easily estimated. Hence, solving Eqs. 15 and 16 gives

$$
\begin{array} { l } { { \displaystyle \delta _ { q } = r _ { 0 } , } } \\ { { \displaystyle \alpha _ { q } = \frac { e } { 8 } \left[ 2 q ( r _ { 0 } ) - r _ { 0 } \frac { \partial q } { \partial r } \Big \vert _ { r = r _ { 0 } } \right] , } } \\ { { \displaystyle \gamma _ { q } = \frac { \left. r _ { 0 } \frac { \partial q } { \partial r } \right. _ { r = r _ { 0 } } } { r _ { 0 } \frac { \partial q } { \partial r } \Big \vert _ { r = r _ { 0 } } - 2 q ( r _ { 0 } ) } . } } \end{array}\tag{17}
$$


---
> 📄 **Página 4**
---


These are the Bethe-Slater parameters in terms of $K _ { 1 }$ and $\partial K _ { 1 } / \partial P$ (via Eqs. 13 and 14) to model the physics of MCA within the Neel model.´

Let’s now find the values of the Bethe-Slater parameters that simulate magnetostriction. The magnetoelastic energy for cubic systems (point groups 432, 43<sup>¯</sup> m, m3<sup>¯</sup>m) reads<sup>38,39</sup>

$$
\begin{array} { r l r } {  { \frac { \mathcal { H } _ { m e } ^ { c u b } } { V _ { 0 } } = b _ { 0 } ( \pounds _ { x x } + \pounds _ { y y } + \pounds _ { z z } ) + b _ { 1 } ( \alpha _ { x } ^ { 2 } \pounds _ { x x } + \alpha _ { y } ^ { 2 } \pounds _ { y y } + \alpha _ { z } ^ { 2 } \pounds _ { z z } ) } } \\ & { } & { + \ 2 b _ { 2 } ( \alpha _ { x } \alpha _ { y } \pounds _ { x y } + \alpha _ { x } \alpha _ { z } \pounds _ { x z } + \alpha _ { y } \alpha _ { z } \varepsilon _ { y z } ) , } \end{array}\tag{18}
$$

where $b _ { 0 } , \ b _ { 1 }$ and $b _ { 2 }$ are the magnetoelastic constants with units of energy per volume, and $\varepsilon _ { i j }$ are the elements of the strain tensor. For small deformations (infinitesimal strain theory), the strain tensor can be expressed in terms of the displacement vector u as<sup>40,41</sup>

$$
\pmb { \mathrm { \varepsilon } } _ { i j } = \frac { 1 } { 2 } \left( \frac { \partial u _ { i } } { \partial r _ { j } } + \frac { \partial u _ { j } } { \partial r _ { i } } \right) , \qquad i , j = x , y , z\tag{19}
$$

where $\partial u _ { i } / \partial r _ { j }$ is called the displacement gradient. For this definition of the strain tensor, the elastic energy for cubic crystal reads<sup>40,41</sup>

$$
\begin{array} { l } { \displaystyle \frac { \mathcal { H } _ { e l } ^ { c u b } } { V _ { 0 } } = \displaystyle \frac { c _ { 1 1 } } { 2 } ( \mathfrak { E } _ { x x } ^ { 2 } + \mathfrak { E } _ { y y } ^ { 2 } + \mathfrak { E } _ { z z } ^ { 2 } ) + c _ { 1 2 } \big ( \mathfrak { E } _ { x x } \mathfrak { E } _ { y y } + \mathfrak { E } _ { x x } \mathfrak { E } _ { z z } + \mathfrak { E } _ { y y } \mathfrak { E } _ { z z } \big ) } \\ { \displaystyle \qquad + 2 c _ { 4 4 } ( \mathfrak { E } _ { x y } ^ { 2 } + \mathfrak { E } _ { y z } ^ { 2 } + \mathfrak { E } _ { x z } ^ { 2 } ) , } \end{array}\tag{20}
$$

where $c _ { 1 1 } , c _ { 1 2 }$ and $c _ { 4 4 }$ are the elastic constants. After evaluating the Neel energy (Eq.6) for a strained cubic crystal up to´ first nearest neighbors, and equalizing it to Eq.18, one finds for SC, BCC and FCC<sup>35,36</sup>

$$
\begin{array} { l } { { S C : l ( r _ { 0 } ) = - \displaystyle \frac { V _ { 0 } b _ { 2 } } { 2 N } , \left. r _ { 0 } \frac { \partial l } { \partial r } \right| _ { r = r _ { 0 } } = - \displaystyle \frac { V _ { 0 } b _ { 1 } } { N } , } } \\ { { B C C : l ( r _ { 0 } ) = - \displaystyle \frac { 3 V _ { 0 } b _ { 1 } } { 8 N } , \left. r _ { 0 } \frac { \partial l } { \partial r } \right| _ { r = r _ { 0 } } = \displaystyle \frac { 3 V _ { 0 } } { 8 N } ( b _ { 1 } - 3 b _ { 2 } ) , } } \\ { { F C C : l ( r _ { 0 } ) = \displaystyle \frac { V _ { 0 } } { 2 N } \left( \frac { b _ { 2 } } { 2 } - b _ { 1 } \right) , \left. r _ { 0 } \frac { \partial l } { \partial r } \right| _ { r = r _ { 0 } } = \displaystyle \frac { V _ { 0 } } { N } \left( b _ { 1 } - \frac { 3 b _ { 2 } } { 2 } \right) . } } \end{array}\tag{21}
$$

Here, we neglected the quadrupole contribution to the magnetoelastic energy<sup>37</sup>. This approximation is reasonable when $q ( r _ { 0 } ) \ll l ( r _ { 0 } )$ . In Section III, we show that BCC Fe and FCC Ni fulfill this condition. Next, as we did previously, inserting Eq.21 into the Bethe-Slater curve and its derivative, and setting $\delta _ { l } = r _ { 0 }$ allow us to obtain

$$
\begin{array} { l } { { \displaystyle \delta _ { l } = r _ { 0 } , } } \\ { { \displaystyle \alpha _ { l } = \frac { e } { 8 } \left[ 2 l ( r _ { 0 } ) - r _ { 0 } \frac { \partial l } { \partial r } \Big | _ { r = r _ { 0 } } \right] , } } \\ { { \displaystyle \gamma _ { l } = \frac { \left. r _ { 0 } \frac { \partial l } { \partial r } \right| _ { r = r _ { 0 } } } { r _ { 0 } \frac { \partial l } { \partial r } \Big | _ { r = r _ { 0 } } - 2 l ( r _ { 0 } ) } . } } \end{array}\tag{22}
$$


---
> 📄 **Página 5**
---


These are the Bethe-Slater parameters in terms of $b _ { 1 }$ and $b _ { 2 }$ (via Eq. 21) to model the anisotropic magnetostriction within the Neel model.´

Lastly, we show the parameterization of the exchange interaction via the first term in the Neel model (Eq.9) to simulate´ $T _ { C }$ and ${ \mathfrak { O } } _ { s }$ . From the analysis of the Neel model up to first´ nearest-neighbours one finds<sup>35</sup>

$$
\begin{array} { l } { { S C : J ( r _ { 0 } ) = \displaystyle \frac { k _ { B } T _ { C } } { 2 } ,   r _ { 0 } \frac { \partial J } { \partial r } | _ { r = r _ { 0 } } = \displaystyle \frac { \mathfrak { O } _ { s } ( c _ { 1 1 } + 2 c _ { 1 2 } ) V _ { 0 } } { 3 N } , } } \\ { { B C C : J ( r _ { 0 } ) = \displaystyle \frac { 3 k _ { B } T _ { C } } { 8 } ,   r _ { 0 } \frac { \partial J } { \partial r } | _ { r = r _ { 0 } } = \displaystyle \frac { \mathfrak { O } _ { s } ( c _ { 1 1 } + 2 c _ { 1 2 } ) V _ { 0 } } { 4 N } , } } \\ { { F C C : J ( r _ { 0 } ) = \displaystyle \frac { k _ { B } T _ { C } } { 4 } ,  r _ { 0 } \frac { \partial J } { \partial r } | _ { r = r _ { 0 } } = \displaystyle \frac { \mathfrak { O } _ { s } ( c _ { 1 1 } + 2 c _ { 1 2 } ) V _ { 0 } } { 6 N } , } } \end{array}\tag{23}
$$

where $k _ { B }$ is the Boltzmann constant. The relation between $J ( r _ { 0 } )$ and $T _ { C }$ was obtained using the Mean-Field Approximation (MFA). Inserting Eq.23 into the Bethe-Slater curve and its derivative, and setting $\delta _ { J } = r _ { 0 }$ allow us to obtain

$$
\begin{array} { l } { { \displaystyle \delta _ { J } = r _ { 0 } } , } \\ { { \displaystyle \alpha _ { J } = \frac { e } { 8 } \left[ 2 J ( r _ { 0 } ) - r _ { 0 } \frac { \partial J } { \partial r } \Big | _ { r = r _ { 0 } } \right] , } } \\ { { \displaystyle \gamma _ { J } = \frac { \left. r _ { 0 } \frac { \partial J } { \partial r } \right| _ { r = r _ { 0 } } } { r _ { 0 } \frac { \partial J } { \partial r } \Big | _ { r = r _ { 0 } } - 2 J ( r _ { 0 } ) } } , } \end{array}\tag{24}
$$

where the cut-off radius $R _ { c , J }$ must be in between the first and second nearest neighbors. Notice that a similar procedure to this one could be used if a function with three parameters different to the Bethe-Slater curve is chosen to describe the functions $l ( r ) , q ( r )$ and $J ( r )$ in SD-MD simulations.

## C. Volume dependence of magnetic moment

A widely used approximation in SD consists to constrain the magnitude of atomic magnetic moments to a constant value<sup>16,17</sup>, which is a good approximation for many practical applications. However, the magnitude of the atomic magnetic moments can change significantly when the volume of the system changes greatly. This effect can be analyzed in terms of the Landau expansion around the critical point where the magnetization becomes zero<sup>42</sup>. The Landau expansion contains only even powers of magnetization to fulfill the timereversal symmetry. For instance, the Curie temperature $( T _ { c } )$ is a critical point where the magnetization becomes zero due to the disorder of magnetic moments induced by thermal fluctuations. Another critical point is the volume per atom $\nu _ { c }$ where magnetic moment collapses $( \mu ( \nu _ { c } ) = 0 ) ^ { 3 \hat { 3 } }$ . Moruzzi identified three types of transitions for the magnetic moment collapse<sup>33,34</sup>. Here, we discuss about type I transition where the behavior is continuous across $\nu _ { c }$ . In particular, we explore a possible parameterization of the magnetic moments based on the Landau energy to take into account its volume dependence. For a system with N atoms with equal magnetic moments $\mu$ we can write the Landau expansion close to $\nu _ { c }$ as

$$
\begin{array} { l } { { \displaystyle { \mathcal { H } } _ { L } ( \nu ) = \sum _ { i = 1 } ^ { N } ( A _ { i } \mu _ { i } ^ { 2 } ( \nu ) + B _ { i } \mu _ { i } ^ { 4 } ( \nu ) ) + O ( \mu ^ { 6 } ) } } \\ { { \displaystyle ~ = N ( A \mu ^ { 2 } ( \nu ) + B \mu ^ { 4 } ( \nu ) ) , } } \end{array}\tag{25}
$$

where A and $B$ are parameters, and v is the volume per atom of the system. The analysis of the Landau expansion yields<sup>33,34</sup>

$$
\mu ( \nu ) \propto \sqrt { \nu - \nu _ { c } } .\tag{26}
$$

This square root dependence describes well the magnetic moment behaviour very close to $\nu _ { c }$ . However, for many practical applications the equilibrium volume is significantly far from $\nu _ { c } ,$ so that one needs to include additional terms in Eq.26. In order to do so, we perform a Taylor expansion of the square of magnetic moment $\mu ^ { 2 }$ around $\nu _ { c } .$ , that is

$$
\begin{array} { l } { { \displaystyle \mu ^ { 2 } ( \nu ) = \mu ^ { 2 } ( \nu _ { c } ) + \frac { \partial \mu ^ { 2 } } { \partial \nu } \bigg \vert _ { \nu = \nu _ { c } } ( \nu - \nu _ { c } ) } } \\ { { \displaystyle \qquad + \frac { 1 } { 2 } \frac { \partial ^ { 2 } \mu ^ { 2 } } { \partial \nu ^ { 2 } } \bigg \vert _ { \nu = \nu _ { c } } ( \nu - \nu _ { c } ) ^ { 2 } } } \\ { { \displaystyle \qquad + \frac { 1 } { 6 } \frac { \partial ^ { 3 } \mu ^ { 2 } } { \partial \nu ^ { 3 } } \bigg \vert _ { \nu = \nu _ { c } } ( \nu - \nu _ { c } ) ^ { 3 } + { \cal O } ( ( \nu - \nu _ { c } ) ^ { 4 } ) , } } \end{array}\tag{27}
$$

where $\mu ^ { 2 } ( \nu _ { c } ) = 0$ . Making a square root on both sides of this equation we have

$$
\begin{array} { r } { \mu ( \nu ) = \sqrt { \alpha _ { \mu } ( \nu - \nu _ { c } ) + \beta _ { \mu } ( \nu - \nu _ { c } ) ^ { 2 } + \gamma _ { \mu } ( \nu - \nu _ { c } ) ^ { 3 } } } \\ { \cdot \Theta ( \nu - \nu _ { c } ) , \qquad } \end{array}\tag{28}
$$

where

$$
\begin{array} { l } { \displaystyle \alpha _ { \mu } = \frac { \partial \mu ^ { 2 } } { \partial \nu } \Bigg | _ { \nu = \nu _ { c } } } \\ { \displaystyle \beta _ { \mu } = \frac { 1 } { 2 } \frac { \partial ^ { 2 } \mu ^ { 2 } } { \partial \nu ^ { 2 } } \Bigg | _ { \nu = \nu _ { c } } } \\ { \displaystyle \gamma _ { \mu } = \frac { 1 } { 6 } \frac { \partial ^ { 3 } \mu ^ { 2 } } { \partial \nu ^ { 3 } } \Bigg | _ { \nu = \nu _ { c } } . } \end{array}\tag{29}
$$

The Heaviside step function $\Theta ( \nu - \nu _ { c } )$ was introduced in Eq. 28 to ensure that the magnetic moment is zero at volumes lower than $\nu _ { c }$ . The Taylor expansion was considered up to the third order which is enough to correctly describe the magnetic moment of BCC Fe and FCC Ni within the range of volume per atom discussed in this work $( \nu < 2 0 \mathbb { A } ^ { 3 } / \mathrm { a t o m } )$ . For cases with larger volume per atom than 20A<sup>˚ 3</sup>/atom one might need to include higher order terms in the Taylor expansion. In the vicinity of the critical volume $( ( \nu - \nu _ { c } ) / \nu _ { c } \ll 1 )$ Eq. 28 becomes Eq.26, so that the result derived from the Landau expansion is recovered<sup>33</sup>.

Alternatively, instead of considering the volume dependence for the parameterization of the magnetic moment $\mu ( \nu )$ one could consider the pressure dependence of magnetic moment $\mu ( P )$ . In this case, one could apply the same procedure but now performing the Taylor expansion around the critical pressure $P _ { c }$ where the magnetic moment collapses. Note that the function $\mu ( P )$ could only be evaluated in this way from $P _ { c }$ up to the negative pressure $P ^ { \prime }$ at which the pressure is reversed due to the large interatomic distance, see Fig. 1. In this model, longitudinal fluctuations of magnetic moments at finite temperature would naturally emerge from the fluctuations of the volume per atom or pressure.

![](IMG/p1_214fafc4c88cc276817e55ebc5108aebedcea1d6f1886dfd595b2bf1770f53fb.jpg)  
FIG. 1. Schematic of the volume and hydrostatic pressure dependence of magnetic moment. Symbols $\mu _ { b }$ and $\mu _ { i }$ represent the magnetic moment for bulk at zero-pressure and isolated atom, respectively.

## III. SPIN-LATTICE MODEL FOR BCC FE AND FCC NI

In this section, we build a SD-MD model for BCC Fe and FCC Ni based on the methodology presented in Section II. The construction of the model is splitted into the following stages in order to systematically compute each term in Eq.1, where the magnetic Hamiltonian is given by Eq.8.

## A. Interatomic potential

In the model we set the modified embedded atom method (MEAM) potentials developed by Asadi et $\mathrm { a l . } ^ { 4 3 }$ and Lee et al.<sup>44</sup> for the interatomic potential $\mathcal { V } ( r _ { i j } )$ of BCC Fe and FCC Ni, respectively. These potentials give an elastic tensor very close to the experimental one at zero-temperature. In this first stage, it is convenient to find the equilibrium volume and bulk modulus given by the model including only the MEAM potential. To do so, we compute the energy of a set of conventional unit cells with different volume using the software LAMMPS<sup>18</sup> with the SPIN package<sup>26</sup>, and we fit it to the Murnaghan equation of state $\mathrm { ( E O S ) } ^ { 4 5 , 4 6 }$ . We verify that the pressure in the selected equilibrium state is lower than \$5 \times 1 0 ^ { - 5 }$ GPa. In Fig.2, we present the calculation of the energy versus volume curve for the conventional unit cell (2 atoms/cell for BCC Fe and 4 atoms/cell for FCC Ni). The equilibrium volume and bulk modulus found with this procedure is v = 11.586754 A<sup>˚ 3</sup>/atom and $B = 1 6 6 . 7 3 \mathrm { \ G P a }$ for BCC Fe, and $\nu _ { 0 } = 1 0 . 9 0 3 5 4$ 5 $\mathrm { \AA } ^ { 3 } / \mathrm { a t o m }$ and $B = 1 8 8 . 8 5$ GPa for FCC Ni. Hence, the equilibrium distance to the first nearest neighbor is $r _ { 0 } = 2 . 4 6 9 0 3 8 6 \mathring { \mathrm { A } }$ for BCC Fe, and 2.4890153 A for FCC Ni. At this stage, it is also convenient to compute<sup>˚</sup> the elastic constants. To do so, we evaluate the elastic tensor with software $\mathrm { \Delta A E L A S ^ { 4 7 } }$ interfaced with LAMMPS at the equilibrium volume $\nu _ { 0 }$ including the MEAM potential. The developed interface between AELAS and LAMMPS is available on GitHub repository<sup>48</sup>. Here, we make use of the program Atomsk to convert some input $\mathrm { \hbar \mathrm { l e s } ^ { 4 9 } }$ The calculated values and experimental ones are shown in Table II. We see that these interatomic potentials gives a very similar elastic tensor to the experiment.



---
> 📄 **Página 6**
---

![](IMG/p1_901eaf69ef2d6b14c916799abbc1b71194e2c6d1faf70e7d7989205afd087f5b.jpg)

![](IMG/p1_ca7a2fc0f0a7795310b0e100e89926232d48b3e69f1c0f688c93d182bfadc610.jpg)  
FIG. 2. Calculation of the equation of the state for (top) BCC Fe and (bottom) FCC Ni with the SD-MD model including only the MEAM potential.

## B. Magnetic moment

Next, we find the parameterization of the volume dependence of magnetic moment $\mu ( \nu )$ . Here, we estimate it using

DFT. Namely, the parameters $\nu _ { c } , \mathsf {  { \alpha } } _ { \mu } , \mathsf {  { \beta } } _ { \mu }$ and $\gamma _ { \mu }$ in Eq.28 are obtained by fitting this equation to the magnetic moment versus volume curve given by DFT. The DFT calculations are performed with VASP $\mathrm { c o d e } ^ { 5 0 - 5 2 }$ , which is an implementation of the projector augmented wave (PAW) method<sup>53</sup>. We use the interaction potentials generated for the Perdew-Burke-Ernzerhof (PBE) version<sup>54</sup> of the Generalized Gradient Approximation (GGA). We set an automatic Monkhorst-Pack kmesh<sup>55</sup> gamma-centered grid with length parameter $R _ { k } = 6 0$ The interactions were described by a PAW potential with 14 and 16 valence electrons for BCC Fe and FCC Ni, respectively.

![](IMG/p1_4fc024b51e7f730f20558efef693758d8b460cb1f115a98d718e90b3ba7c6c8b.jpg)

![](IMG/p1_251c1d20bd5b17f6934a479a8483f3823060291a8913cd513dd233b487ffd7f2.jpg)  
FIG. 3. Calculation of the magnetic moment versus volume under normal deformations obtained with DFT (blue dots) for BCC Fe and FCC Ni. Red line stands for the fitting curve.

The results of these calculations and corresponding fitting curves are shown in Fig.3. Very similar results were previously reported by Moruzzi et al. using the augmented spherical wave (ASW) method<sup>56</sup>. We see that the form of Eq.28 describes quite well the data obtained by DFT. In the case of FCC Ni the deviation between the fitted curves and DFT data is slightly larger than for BCC Fe. A better fit could be achieved by adding higher order terms in Eq.27. The values of the fitting parameters $\nu _ { c } , \mathsf {  { \alpha } } _ { \mu } , \mathsf {  { \beta } } _ { \mu }$ and $\gamma _ { \mu }$ are presented in Table I. Inserting these values into Eq.28 allows us to compute the magnetic moment at the equilibrium volume given by the SD-MD model including only MAEM potential obtained in Section III A (v<sub>0</sub> = 11.586754 A<sup>˚ 3</sup>/atom for BCC Fe, and $\nu _ { 0 } = 1 0 . 9 0 3 5 4 5$ A<sup>˚ 3</sup>/atom for FCC Ni). This calculation gives $\mu ( \nu _ { 0 } ) = 2 . 3 4 \mu _ { B }$ for Fe, and $\mu ( \nu _ { 0 } ) = 0 . 6 7 \mu _ { B }$ for Ni, while the experimental values are \$2 . 2 2 \mu _ { B }$ and \$0 . 6 0 6 \mu _ { B }$ for Fe and $\mathrm { N i } .$ , respectively<sup>36</sup>. We see that this procedure overestimates slightly the magnetic moment.

The volume dependence of magnetic moment will allow us to study how magnetization changes under hydrostatic pressure (normal deformation). Note that in this model the magni tude of the magnetic moment will not change under volumeconserving deformations. To check the validity of this approximation, we run some additional DFT calculations with VASP using the same setting as before to obtain the magnetic moment under volume-conserving tetragonal deformation<sup>57</sup> for BCC Fe. The results are plotted in Fig.4. We observe that a significant change of the magnetic moment only takes place at large tetragonal deformations. We verify that a similar trend is also observed for other types of volume-conserving deformations like trigonal deformation<sup>57</sup>. Therefore, to some extent, the model might be able to describe the behaviour of magnetic moment and magnetization under deformations that combines an arbitrarily large normal deformation (which changes the volume preserving the cubic symmetry) with a small volumeconserving deformation that changes the crystal symmetry.



---
> 📄 **Página 7**
---

![](IMG/p1_659937469d0823fe74ccebb329cb0b0015b48f7d0908a51d46c7d8d065620579.jpg)  
FIG. 4. Magnetic moment under a volume-conserving tetragonal deformation of BCC Fe $( c / a = 1 )$ calculated with DFT.

## C. Exchange interaction

Let’s now compute the parameterization of $J ( r )$ . Firstly, note that the equilibrium interatomic distance, EOS and elastic constants of the ground state (collinear state) are unchanged after the exchange interaction is added to the SD-MD model thanks to the offset in the exchange energy. It is interesting to analyze the influence of different types of parameterization of $J ( r )$ on the volume magnetostriction ${ \mathfrak { O } } _ { s }$ . Hence, for the parameterization of $J ( r )$ we consider the following two sets of parameters for $\mathrm { \bf q } _ { J } , \gamma _ { J } , \delta _ { J }$ and $R _ { c , J }$

## 1. Set I: Effective short range exchange

The set I is calculated following the procedure described in Section II B, so that it leads to an effective short range exchange interaction. As mentioned above, the equilibrium distance to the first nearest neighbor at the ground state is not changed by the exchange interaction due to the offset in the exchange energy, so that according to Eq.24 we set $\delta _ { J } ^ { ( I ) } = r _ { 0 } = 2 . 4 6 9 0 3 8 6 \AA$ for BCC Fe, and $\delta _ { J } ^ { ( I ) } = 2 . 4 8 9 0 1 5 3 \mathrm { \AA }$ for FCC Ni. Next, we see in Eq. 23 that we need as inputs $T _ { C } ,$ $c _ { 1 1 } , \ : c _ { 1 2 }$ and ${ \mathfrak { O } } _ { s }$ to compute the $J ( r _ { 0 } )$ and $\partial J / \partial r$ . In general, these inputs can be obtained by theory or experiment. For instance, here we use the experimental value of $T _ { C } ~ ( 1 0 4 3$ K for BCC Fe and 627 K for FCC $\mathrm { N i } ) ^ { 3 6 }$ . For the elastic constants, we will make use of the theoretical values obtained by the SD-MD model itself using only the MEAM potential (see Table II). The experimental measurement of volume magnetostriction is difficult, and one can find significant discrepancies between different $\mathrm { w o r k s } ^ { 1 5 , 5 8 }$ . Hence, we will use the theoretical value of ${ \mathfrak { O } } _ { s }$ at zero-temperature calculated by Shuimizu using the itinerant electron model<sup>58</sup>, that is $\mathfrak { w } _ { s } = 1 . 1 6 \times 1 0 ^ { - 2 }$ for BCC Fe and \$3 . 7 5 \times 1 0 ^ { - 4 }$ for FCC Ni. Inserting these quantities into Eq.24 via Eq.23 gives $\alpha _ { J } ^ { ( I ) } = - 1 2 . 5 9 2 1$ meV/atom and $\gamma _ { J } ^ { ( I ) } = 2 . 8 1 8 9 7$ for BCC Fe, and $\alpha _ { J } ^ { ( I ) } = 8 . 3 5 8 4 7$ meV/atom and $\gamma _ { J } ^ { ( I ) } = - 0 . 0 9 8 2 1 7$ for FCC Ni.

## 2. Set II: Long range exchange

The second set of parameters (set II) is obtained by fitting the Bethe-Slater function to the exchange integrals given by first-principles calculations<sup>26</sup>. The fitted parameters $( \alpha _ { J } ^ { ( I I ) }$ $\gamma _ { J } ^ { ( I I ) }$ and $\delta _ { J } ^ { ( I I ) } )$ are shown in Table I. The value of $\alpha _ { J } ^ { ( I I ) }$ taken from $\mathrm { R e f . } ^ { 2 6 }$ has been multiplied by 2 due to the factor \$1 / 2$ in the exchange energy given by Eq.8. Here, we set a large cut-off $R _ { c J } ^ { ( I I ) } = 4 . 5 \mathrm { \AA }$ to take into account the exchange interactions beyond first nearest neighbors (long range exchange interaction). The Bethe-Slater function with parameters from set I and II is plotted in Fig.5. This figure will be analyzed in the context of volume magnetostriction in Section IV B 4.

## D. Neel energy´

Now, we are in a position to calculate the Bethe-Slater parameters for the dipole and quadrupole terms of the Neel in-´ teraction given by Eqs.22 and 17, respectively. Firstly, we notice that a key quantity in these equations is the equilibrium distance to the first nearest neighbors $r _ { 0 } .$ , which obviously depends on the Neel interaction. Fortunately, the en-´ ergy of the dipole and quadrupole terms of the Neel interac-´ tion for Fe and Ni are of the order of µeV/atom (see Fig.7), so that they are much lower than the total energy (eV/atom). As a result, these terms only induce a very small change in $r _ { 0 }$ when they are included in the SD-MD model. This fact allows us to use $r _ { 0 }$ given by the SD-MD model including only the MEAM potential and exchange interaction to calculate the Bethe-Slater parameters for the dipole and quadrupole terms of the Neel interaction. Hence, according to Eqs.17 and 22,´ we can set $\delta _ { l } = \delta _ { q } = r _ { 0 } = 2 . 4 6 9 0 3 8 6$ A for BCC Fe, and<sup>˚</sup> $\delta _ { l } = \delta _ { q } = 2$ .4890153 $\textrm { \AA }$ for FCC Ni.

Once $r _ { 0 }$ is determined, we calculate $\alpha _ { q }$ and $\gamma _ { q }$ using Eqs. 13, 14 and 17. Here, we set the experimental values of $K _ { 1 }$ and $( 1 / K _ { 1 } ) ( \partial K _ { 1 } / \partial P )$ approximately at zero-temperature, that ${ \mathrm { i s } } ,$ $\dot { K _ { 1 } } = 5 5 ~ \mathrm { K J } / \mathrm { m } ^ { 3 }$ and $( 1 / K _ { 1 } ) ( \partial \dot { K } _ { 1 } / \partial P ) = - 7 . \dot { 3 } \times 1 0 ^ { - 2 } ~ \mathrm { G P a ^ { - 1 } }$ for BCC Fe, and $K _ { 1 } = - 1 2 6 ~ \mathrm { K J } / \mathrm { m } ^ { 3 }$ and $( 1 / K _ { 1 } ) ( \partial K _ { 1 } / \partial P ) =$ $- 2 . 8 \times 1 0 ^ { - 2 } ~ \mathrm { G P a ^ { - 1 } }$ for FCC $\mathrm { N i } ^ { 5 9 , 6 0 }$ . As we see in $\mathrm { E q . l 7 , }$ we also need the bulk modulus. In principle we could set its experimental value or the one given by the EOS of this SD-MD model that was obtained in Section III A. In this work we choose the second option in order to describe more accurately the relation between volume and pressure of the SD-MD model. Inserting all these quantities in Eq.17 via Eqs. 13 and 14 leads to $\alpha _ { q } = 2 8 . 5 1 8 9 \mu \mathrm { e V / a t o m }$ and $\gamma _ { q } = 1 . 0 5 3 3 1$ for



---
> 📄 **Página 8**
---

![](IMG/p1_52a67041b534eaea69877d9717a521a826afc671ad500d099be580a27b612446.jpg)

![](IMG/p1_8c3ccd9d5b67ce3b7526185ee2f54c0d20918636271f709f39f4d0fac7ea663e.jpg)  
FIG. 5. Calculation of the Bethe-Slater function $J ( r )$ and $q ( r )$ for (top) BCC Fe and (bottom) FCC Ni using the two set of parameters given in Table I. Vertical dash line stands for the equilibrium distance of the first nearest neighbors $r _ { 0 }$

BCC Fe, and $\alpha _ { q } = - 4 9 . 1 3 3 5 \mu \mathrm { e V / a t o m }$ and $\gamma _ { q } = 1 . 1 1 8 6$ for FCC Ni.

Lastly, we calculate the Bethe-Slater parameters for the dipole term $( { \bf { \alpha } } _ { } \mathrm { { \alpha } } _ { } \mathrm { { \left( { \alpha } _ { } \mathrm { { \alpha } } \right. } }$ and $\gamma _ { l } )$ using Eqs. 21 and 22. In this case we need the values of the anisotropic magnetoelastic constants $b _ { 1 }$ and $b _ { 2 }$ . These constants are related to the magnetostrictive coefficients $( \lambda _ { 0 0 1 }$ and $\lambda _ { 1 1 1 } )$ and elastic constants $\dot { ( c _ { i j } ) } \mathrm { \ v i a } ^ { 3 8 , 3 9 }$

$$
\begin{array} { l } { { b _ { 1 } = - \displaystyle \frac { 3 } { 2 } \lambda _ { 0 0 1 } ( c _ { 1 1 } - c _ { 1 2 } ) , } } \\ { { b _ { 2 } = - 3 \lambda _ { 1 1 1 } c _ { 4 4 } . } } \end{array}\tag{30}
$$

To calculate $b _ { 1 }$ and $b _ { 2 }$ we use the experimental magnetostrictive coefficients $\lambda _ { 0 0 1 } = 2 6 \times 1 0 ^ { - 6 }$ and $\lambda _ { 1 1 1 } = - 3 0 \overset { - } { \times } 1 0 ^ { - 6 }$ for BCC Fe, and $\lambda _ { 0 0 1 } = - 6 0 \times 1 0 ^ { - 6 }$ and $\lambda _ { 1 1 1 } = - 3 5 \times 1 0 ^ { - 6 }$ for FCC Ni at zero-temperature<sup>36</sup>. For the values of the elastic constants we choose the calculated ones with the SD-MD model including only the MEAM potential (see Table II). Doing so, we get $b _ { 1 } = - 3 . 7 4 1 6 6 ~ \mathrm { \dot { M } J / m ^ { 3 } }$ and $b _ { 2 } = 1 0 . 4 6 4 3$ $\mathrm { M J } / \mathrm { m } ^ { 3 }$ for BCC Fe, and $b _ { 1 } = 1 0 . 0 6 1 1 ~ \mathrm { M J } / \mathrm { m } ^ { 3 }$ and $b _ { 2 } =$ 13.9398 $\mathrm { M J } / \mathrm { m } ^ { 3 }$ for FCC Ni. If we insert these values in Eq.22 via $\operatorname { E q } . 2 1 $ , then we obtain $\alpha _ { l } = 3 9 2 . 7 4 7 \mu \mathrm { e V / a t o m }$ and $\gamma _ { l } = 0 . 8 2 4 4 0 9$ for BCC Fe, and $\alpha _ { l } = 1 7 9 . 3 9 6 \mu \mathrm { e V / a t o m }$ and $\gamma _ { l } = 1 . 3 9 8 4 8$ for FCC Ni.

TABLE I. Parameters of the SD-MD model for BCC Fe and FCC Ni.
<table><tr><td>SD-MD model parameters</td><td>BCC Fe</td><td>FCC Ni</td></tr><tr><td> $\alpha _ { \mu } ( \mu _ { B } ^ { 2 } { \cdot } \mathrm { a t o m } / \mathring { \mathrm { A } } ^ { 3 } )$   $\bar { \beta _ { \mu } } ( \mu _ { B } ^ { 2 } { \cdot } \mathrm { a t o m } ^ { 2 } / \mathring { \mathrm { A } } ^ { 6 } )$   $\dot { \gamma _ { \mu } } ( \mu _ { B } ^ { \bar { 2 } } { \cdot } { \mathrm { a t o m } ^ { 3 } } / \mathring { \mathrm { A } } ^ { 9 } )$   $\nu _ { c } ( \mathring { \mathrm { A } } ^ { 3 } / \mathrm { a t o m } )$ </td><td>1.49057 -0.0978406 0.0026366 6.39848</td><td>0.172931 -0.021997 0.00096755 5.36535</td></tr><tr><td> $\alpha _ { J } ^ { ( I ) } \ ( \mathrm { m e V / a t o m } )$   $\gamma _ { J } ^ { ( I ) }$   $\ S _ { I } ^ { ( I ) } \left( \mathring { \mathbf { A } } \right)$   $R _ { c , J } ^ { \left( I \right) } \left( \mathring { \mathbf { A } } \right)$ </td><td>-12.5921 2.81897 2.4690386 2.6</td><td>8.35847 -0.098217 2.4890153 2.6</td></tr><tr><td> $\alpha _ { J } ^ { ( I I ) } \ ( \mathrm { m e V / a t o m } )$   $\surd ( I I )$  YJ  $\delta _ { I } ^ { ( I \bar { I } ) } ( \bar { \mathrm { A } } )$   $R _ { c , J } ^ { \left( I I \right) } \left( \mathring { \mathbf { A } } \right)$ </td><td>50.996ª 0.281ª 1.999a  \$4 . 5 ^ { a }$ </td><td> \$1 9 . 4 6 ^ { a }$  0.00011ª 1.233ª  \$4 . 5 ^ { a }$ </td></tr><tr><td> $\alpha _ { l } \left( \mu \mathrm { e V / a t o m } \right)$   $\gamma _ { l }$   $\delta _ { l } \ ( \mathrm { \AA } )$   $R _ { c , l } \left( \mathring { \mathrm { A } } \right)$   $\alpha _ { q } \left( \mu \mathrm { e V } / \mathrm { a t o m } \right)$ </td><td>392.747 0.824409 2.4690386 2.6</td><td>179.396 1.39848 2.4890153 2.6</td></tr><tr><td> $\gamma _ { q }$   $\delta _ { q } ( \mathring { \mathrm { A } } )$   $R _ { c , q } ( \mathring { \mathrm { A } } )$   $\overline { { a _ { \mathrm { R e f . } } 2 6 } }$ </td><td>28.5189 1.05331 2.4690386 2.6</td><td>-49.1335 1.1186 2.4890153 2.6</td></tr></table>

The Bethe-Slater parameters for the constructed SD-MD models are shown in Table I, while the corresponding Bethe-Slater functions for $l ( r )$ and $q ( r )$ using these parameters are plotted in $\mathrm { F i g } . 6$ . We see that $l ( r _ { 0 } )$ is approximately two order of magnitude greater than $q ( r _ { 0 } )$ . However, note that after taking into account all first nearest neighbors the Neel´ quadrupole and dipole energies can be of the same order of magnitude close to the cubic symmetry (see Section IV A). Fig.6 also contains interesting information about the dependence of MCA and magnetoelasticity on the distance between first nearest neighbors. For instance, we see that if we decrease the distance between first nearest neighbors from the equilibrium value $r _ { 0 }$ (high hydrostatic pressure regime) for both BCC Fe and FCC Ni, then the sign of $q ( r )$ changes, which implies a change in the sign of $K _ { 1 }$ , see $\mathrm { E q . 1 3 }$ . Similarly, if we increase the distance between first nearest neighbors for BCC Fe $( r _ { 0 } > 3 \mathrm { \AA } )$ , then the sign of $l ( r )$ changes switching the sign of $b _ { 1 }$ , see Eq.21. In general, the physical interpretation of $q ( r )$ and $l ( r )$ far from the equilibrium value $r _ { 0 }$ should be done with caution since we only involved up to the first derivative of these functions evaluated at $r _ { 0 }$ in their parameterization. In this sense, the only meaningful region around $r _ { 0 }$ may be where first order Taylor expansion at $r _ { 0 }$ of the Bethe-Slater functions of $q ( r )$ and $l ( r )$ is a good approximation. Including up the first derivative of $q ( r )$ and $l ( r )$ in their parameterization might be enough for many practical purposes since the distance between first nearest neighbors oscillates close to the equilibrium value at finite temperature below the melting point.



---
> 📄 **Página 9**
---

![](IMG/p1_07103f3f257fd33996dcefc9ab5bf5900f92827b96c540d95875579126d278db.jpg)

![](IMG/p1_9c2c7dfd59cf5684cb30754156c4d556db8f9f0b3ada9356617b1a495e4bc09e.jpg)  
FIG. 6. Calculation of the Bethe-Slater function $l ( r )$ and $q ( r )$ for (top) BCC Fe and (bottom) FCC Ni using the parameters given in Table I. Vertical dash line stands for the equilibrium distance of the first nearest neighbors $r _ { 0 }$

## IV. RESULTS

## A. Tests of the Neel interaction´

Before evaluating the magnetoelastic properties of the SD-MD model, it is convenient to check that the implementation of the Neel interaction Eq.4 in the SD-MD simulation is cor-´ rect. To this end, we propose some tests by comparing the numerical results of the SD-MD simulation with simple analytical solutions. For instance, if we consider a BCC structure with Neel interactions up to first nearest neighbor in a´ collinear state along $\pmb { s } = ( 0 , 0 , 1 )$ , then from Eq.6 we have

$$
\mathcal { H } _ { N \ell e l } ( 0 , 0 , 1 ) = \frac { 1 6 N q ( r _ { 0 } ) } { 4 5 } ,\tag{31}
$$

where $N$ is the number of atoms in the system, $r _ { 0 }$ is the distance to nearest neighbor that is related to the lattice parameter a via $r _ { 0 } = a \sqrt { 3 } / 2$ This equation allows to verify the quadrupole term. Let’s now apply to this system with $\pmb { s } = ( 0 , 0 , 1 )$ a tetragonal deformation along the z-axis, where the lattice parameter is c in this direction, and a along both x-axis and y-axis. From Eq.6 we obtain

$$
\begin{array} { c } { { \mathcal { H } _ { N e e l } ( 0 , 0 , 1 ) = - 4 N l ( r _ { 0 } ) \left[ \displaystyle \frac { \left( \frac { c } { a } \right) ^ { 2 } } { 2 + \left( \frac { c } { a } \right) ^ { 2 } } - \frac { 1 } { 3 } \right] } } \\ { { - \displaystyle \frac { 1 6 N q ( r _ { 0 } ) \left[ 2 \left( \frac { c } { a } \right) ^ { 4 } - 1 2 \left( \frac { c } { a } \right) ^ { 2 } + 3 \right] } { 3 5 \left[ 2 + \left( \frac { c } { a } \right) ^ { 2 } \right] ^ { 2 } } , } } \end{array}\tag{32}
$$

where

$$
r _ { 0 } = { \frac { a } { 2 } } { \sqrt { 2 + \left( { \frac { c } { a } } \right) ^ { 2 } } } .\tag{33}
$$

This equation allows to check both the dipole and quadrupole terms. In the limit $c / a  1$ , the Eq.32 becomes Eq.31 ensuring the continuity of the Neel energy under structure defor-´ mation. In Fig.7, we verify that the calculation of the Neel´ energy with LAMMPS is the same to Eqs.31 and 32 using the Bethe-Slater parameters of BCC Fe given in Table I. Similar tests could also be performed for other magnetic moment directions and deformations.

![](IMG/p1_42b7e807492f7cf827775b3231e27267e2dcc69b37f6f0830783f76af59f256d.jpg)

![](IMG/p1_7122c4cd7e59d65dc579683a9a4a7a355f1f972ba3cdc938c171154465e0a1ce.jpg)  
FIG. 7. Calculation of the Neel energy with LAMMPS and (top)´ Eq.32 and (bottom) $\operatorname { E q } . 3 1 $ for different values of the lattice parameters.

## B. Magnetic properties at zero-temperature

In this section, we evaluate the magnetization and MCA under pressure, anisotropic magnetostrictive coefficients, vol-



---
> 📄 **Página 10**
---

TABLE II. Calculated and experimental elastic constants, magnetostrictive coefficients, MCA, and MCA under hydrostatic pressure for BCC Fe and FCC Ni at zero-temperature.
<table><tr><td>Material</td><td>Elastic constants</td><td>SD-MD (GPa)</td><td>Expt. (GPa)</td><td>|Magnetostrictive SD-MD coefficients</td><td> $( \times 1 0 ^ { - 6 } ) ~ ( \times 1 0 ^ { - 6 } )$ </td><td>Expt.</td><td>MCA</td><td>SD-MD (KJ/m³)</td><td>Expt.  $( \mathbf { K J } / \mathbf { m } ^ { 3 } )$ </td><td>MCA vs P</td><td>SD-MD</td><td>Expt.  $( \bf G P a ^ { - 1 } ) \psi ( \bf G P a ^ { - 1 } )$ </td></tr><tr><td>BCC Fe</td><td> $c _ { 1 1 }$ </td><td>230.0 134.1</td><td>230ª  \$1 3 5 ^ { a }$ </td><td> $\lambda _ { 0 0 1 }$ </td><td>25.9</td><td> \$2 6 ^ { c }$ </td><td> $K _ { 1 }$ </td><td>54.995</td><td> \$5 5 ^ { d }$ </td><td> $\frac { 1 } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P }$ </td><td>-0.0727</td><td> $- 0 . 0 7 3 ^ { e }$ </td></tr><tr><td rowspan="4">FCC Ni</td><td> $c _ { 1 2 }$  C44</td><td>116.3</td><td> \$1 1 7 ^ { a }$ </td><td> $\lambda _ { 1 1 1 }$ </td><td>-30.3</td><td> $- 3 0 ^ { c }$ </td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr><td> $c _ { 1 1 }$ </td><td>263.9</td><td> \$2 6 1 . 2 ^ { b }$   \$1 5 0 . 8 ^ { b }$ </td><td> $\lambda _ { 0 0 1 }$ </td><td>-61.9</td><td> $- 6 0 ^ { c }$   $- 3 5 ^ { c }$ </td><td></td><td> $K _ { 1 } \quad - 1 2 5 . 9 9 6 \quad - 1 2 6 ^ { d }$ </td><td></td><td> $\frac { 1 } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P }$ </td><td>-0.0279</td><td> $- 0 . 0 2 8 ^ { e }$ </td></tr><tr><td>c12 C44</td><td>152.1 132.8</td><td> \$1 3 1 . 7 ^ { b }$ </td><td> $\lambda _ { 1 1 1 }$ </td><td>-35.4</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr></table>

${ \overline { { ^ { a } { \mathrm { R e f . } } ^ { 4 3 } } } } ,$ <sup>b</sup>Ref.<sup>44</sup>, <sup>c</sup>Ref.<sup>36</sup>,  
$^ { d } { \mathrm { R e f . } } ^ { 5 9 } ,$ $^ { e } \mathrm { R e f . } ^ { 6 0 }$

ume magnetostriction and saturation magnetization at zerotemperature given by the developed SD-MD models for BCC Fe and FCC Ni in Section III. We include MEAM potentials, exchange and Neel energies, and volume-dependent magnetic´ moment in the following calculations. Magnetic collinear states will be used since we are interested in properties at zerotemperature. All simulations are performed with the SPIN package of LAMMPS<sup>26</sup>.

## 1. Ground state

Firstly, we determine the equilibrium volume of the full SD-MD model (including the Neel interaction) for the con-´ ventional unit cell of BCC Fe and FCC Ni. To this end, we calculate the energy versus volume curve, and we fit it to the Murnaghan EOS in the same way as it was done in Fig.2 previously. Here, we also set the magnetic moments along the easy direction ([1, 0, 0] for BCC Fe and [1, 1, 1] for FCC Ni) in order to get the minimum energy of the quadrupole term of Neel interaction. The equilibrium volume found with´ this procedure is $\nu _ { 0 } = 1 1$ .5867635 A<sup>˚ 3</sup>/atom for BCC Fe, and $\nu _ { 0 } = 1 0 . 9 0 3 5 4 4 5$ A<sup>˚ 3</sup>/atom for FCC Ni. We verify that pressure is lower than \$5 \times 1 0 ^ { - 5 }$ GPa in these equilibrium states. As we anticipated in Section III, the dipole and quadrupole Neel interactions induce a very small change in the equilib-´ rium volume when is included in the SD-MD model.

## 2. Magnetocrystalline anisotropy

![](IMG/p2_a92e6caa600b45ae43655fff24bef2d35dfd3abd5023d30a0831c89907148192.jpg)

Next, we compute the MCA energy at this equilibrium volume by setting the magnetic moment along different directions in the XY plane. In Fig.8 we show a comparison between the MCA energy calculated by SD-MD simulations with LAMMPS and Eq.11 using the experimental value $( K _ { 1 } = 5 5 ~ \mathrm { K J } / \mathrm { m } ^ { 3 }$ for BCC Fe and $K _ { 1 } = - 1 2 \dot { 6 } \mathrm { K J } / \mathrm { m } ^ { 3 } ) ^ { 5 9 }$ . The direct evaluation of $K _ { 1 }$ with the SD-MD model through Eq.12 gives 54.995 $\mathrm { K J } / \mathrm { m } ^ { 3 }$ for BCC Fe and $- 1 2 5 . 9 9 6 ~ \mathrm { K \bar { J } / m ^ { 3 } }$ for FCC Ni. As we see, the SD-MD model with the Bethe-Slater parameters given by Table I reproduces very well the firstorder experimental MCA.

![](IMG/p2_958d233f8f7663ed18c41e7f6fe4b155355a9b47eb7d67227b0a46ce53c5f7e9.jpg)  
FIG. 8. Calculation of the MCA energy for BCC Fe and FCC Ni with SD-MD simulation (blue points) and Eq.11 using the experimental $K _ { 1 }$ (red line). Magnetic moments are constrained on the XY plane.

![](IMG/p2_6fd5c86a106231622a10cfcf7471c92c41df78927bfc9fc11fe79f3f90410272.jpg)

![](IMG/p2_3334fa167e395ed7d60cbb153f1768f563bc78da009200f2ca5a6a8a7cbeb53e.jpg)  
FIG. 9. Calculation of $K _ { 1 } ( P ) / K _ { 1 } ( 0 )$ under hydrostatic pressure using the developed SD-MD model (blue dots) for BCC Fe and FCC Ni. The green and red lines stand for the experimental behaviour given by Eq.35 and its low-pressure approximation Eq.36, respectively<sup>60</sup>.

Now we study the effects of hydrostatic pressure on the MCA for this SD-MD model. To facilitate the comparison between the model and experiment, we first convert $( 1 / K _ { 1 } ) ( \partial K _ { 1 } / \partial P )$ to an integral form, that is,

$$
\frac { 1 } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P } = \zeta \quad \longrightarrow \quad \int _ { K _ { 1 } ( 0 ) } ^ { K _ { 1 } ( P ) } \frac { d K _ { 1 } } { K _ { 1 } } = \int _ { 0 } ^ { P } \zeta d P ,\tag{34}
$$

where $\zeta = - 7 . 3 \times 1 0 ^ { - 2 } \mathrm { G P a ^ { - 1 } }$ is the experimental value measured up to $P = 0 . 5$ GPa at T=77K for BCC $\mathrm { F e } ^ { 6 0 }$ , while for FCC Ni is $\zeta = - 2 . 8 \times 1 0 ^ { - 2 } \mathrm { { G P a } ^ { - 1 } }$ . Solving this integral we have

$$
\frac { K _ { 1 } ( P ) } { K _ { 1 } ( 0 ) } = e ^ { \zeta P } ,\tag{35}
$$


---
> 📄 **Página 11**
---


where in the low pressure regime $( \zeta P \ll 1 )$ it can be written

$$
\frac { K _ { 1 } ( P ) } { K _ { 1 } ( 0 ) } \approx 1 + \zeta P + O ( P ^ { 2 } ) .\tag{36}
$$

In Fig.9 we show the ratio $K _ { 1 } ( P ) / K ( 0 )$ versus pressure generated by the SD-MD model of Fe and Ni, and the experimental behaviour given by Eq.35 and its low-pressure approximation Eq.36. The linear fitting to the data generated by the SD-MD model up to $P = 0 . 5 \mathrm { G P a }$ gives $( 1 \bar { / } K _ { 1 } ) ( \partial K _ { 1 } / \partial \bar { P } ) =$ $- 7 . 2 7 \times 1 0 ^ { - 2 } \ \mathrm { G } \bar { \mathrm { P a } } ^ { - 1 }$ for BCC Fe, and $- 2 . 7 9 \times 1 0 ^ { - 2 } \mathrm { G P a ^ { - 1 } }$ for FCC Ni, which is in very good agreement with the experimental values<sup>60</sup>. Note that Eq.35 and MCA results of the model beyond the range of pressure between 0GPa and 0.5GPa should be taken with caution due to the lack of experimental data.

![](IMG/p2_41d698932ebdf9f5ff8399b68d7ef09f52f8d76a8edb57796166026721b0e296.jpg)  
Cell length along [0,0,1] (Å)

![](IMG/p2_4058f52f4305899f7deea39178ad9a1d163b3476d1009ce9bb38995e70b47fb7.jpg)  
FIG. 10. Calculation of $\lambda _ { 0 0 1 }$ for BCC Fe using MAELAS interfaced with LAMMPS. (top) Quadratic curve fit to the energy versus cell length along $\bar { \mathbf { \beta } } = \bar { ( } 0 , 0 , 1 )$ with spin direction $\pmb { s } _ { 1 } = ( 0 , 0 , 1 )$ under a volume-conserving tetragonal deformation. (bottom) Energy difference between states with spin directions ${ \pmb s } _ { 2 } = ( 1 , 0 , 0 )$ and $\pmb { s } _ { 1 } = ( 0 , 0 , 1 )$ against the cell length along $\pmb { \beta } = ( 0 , 0 , 1 )$ .

## 3. Anisotropic magnetostriction

Now, we compute the anisotropic magnetostrictive coefficients using the SD-MD model. To this end, we apply the method proposed by Wu and Freeman<sup>61,62</sup> as implemented in the program $\mathbf { M A E L A S ^ { 4 1 , 5 7 } }$ . In this method, the anisotropic magnetostrictive coefficients for cubic systems (point groups 432, 43<sup>¯</sup> m, m3<sup>¯</sup>m) are calculated $\mathrm { a s } ^ { 5 7 }$

![](IMG/p2_bd5046a4d58240971433d70629fc480b7341ab92126c114b883cd91bf512de34.jpg)

![](IMG/p2_1f542716413796f4ba1930aca563843e36cc2011068510b9f4ccd55dbf2e043d.jpg)  
FIG. 11. Calculation of $\lambda _ { 1 1 1 }$ for BCC Fe using MAELAS interfaced with LAMMPS. (top) Quadratic curve fit to the energy versus cell length along $\ B = \mathrm { \tilde { ( } } 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } )$ with spin direction $\pmb { \mathscr { s } } _ { 1 } = \left( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } \right)$ under a volume-conserving trigonal deformation. (bottom) Energy difference between states with spin directions $\pmb { s } _ { 2 } = \left( 1 / \sqrt { 2 } , 0 , - 1 / \sqrt { 2 } \right)$ and $\pmb { s } _ { 1 } = \left( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } \right)$ against the cell length along $\ B = \left( 1 / { \sqrt { 3 } } , 1 / { \sqrt { 3 } } , 1 / { \sqrt { 3 } } \right)$

$$
\lambda _ { 0 0 1 } = \frac { 4 ( l _ { 1 } ^ { 0 0 1 } - l _ { 2 } ^ { 0 0 1 } ) } { 3 ( l _ { 1 } ^ { 0 0 1 } + l _ { 2 } ^ { 0 0 1 } ) } , \quad \lambda _ { 1 1 1 } = \frac { 4 ( l _ { 1 } ^ { 1 1 1 } - l _ { 2 } ^ { 1 1 1 } ) } { 3 ( l _ { 1 } ^ { 1 1 1 } + l _ { 2 } ^ { 1 1 1 } ) } ,\tag{37}
$$

where $l _ { 1 } ^ { 0 0 1 }$ and $l _ { 2 } ^ { 0 0 1 }$ are the equilibrium cell lengths along the length measuring direction $\pmb { \beta } = ( 0 , 0 , 1 )$ under a tetragonal deformation with collinear magnetic moment directions $\pmb { s } _ { 1 } = ( 0 , 0 , 1 )$ and ${ \pmb s } _ { 2 } = ( 1 , 0 , 0 )$ , respectively. Similarly, $l _ { 1 } ^ { \bar { 1 } 1 1 }$ and ${ l } _ { 2 } ^ { \mathrm { 1 1 \bar { 1 } } }$ are the equilibrium cell lengths along the length measuring direction $\pmb { \beta } = ( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } )$ under a trigonal deformation with magnetic moment direction $\pmb { s } _ { 1 } = \left( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } \right)$ and $\pmb { s } _ { 2 } = \left( 1 / \sqrt { 2 } , 0 , - 1 / \sqrt { 2 } \right)$ , respectively. In order to obtain the equilibrium cell lengths $l _ { 1 } ^ { 0 0 1 }$ and $l _ { 2 } ^ { 0 0 1 }$ , one needs to evaluate the energy for a set of volumeconserving tetragonal distorted unit cells. Next, the energy versus the cell length along $\pmb { \beta } = ( 0 , 0 , 1 )$ for each magnetic moment direction $\pmb { s } _ { 1 } = ( 0 , 0 , 1 )$ and $\pmb { s } _ { 2 } = ( 1 , 0 , 0 )$ is fitted to a



---
> 📄 **Página 12**
---

quadratic function

$$
E ( x ) \left| \begin{array} { l l } { s _ { j } } & { } \\ { \qquad } & { = \tilde { a } _ { j } x ^ { 2 } + \tilde { b } _ { j } x + \tilde { c } _ { j } , \quad j = 1 , 2 } \\ { \qquad } & { } \\ { ⨏ _ { \left\{ 0 , 0 , 1 \right\} } } \end{array} \right.\tag{38}
$$

where $\tilde { a } _ { j } , \tilde { b } _ { j }$ and $\tilde { c } _ { j }$ are fitting parameters. The minimum of this quadratic function for magnetic moment direction $\pmb { s } _ { 1 ( 2 ) }$ corresponds to $l _ { 1 ( 2 ) } ^ { 0 0 1 } = - \tilde { b } _ { 1 ( 2 ) } / ( 2 \tilde { a } _ { 1 ( 2 ) } )$ , and it is the equilibrium cell length. Similarly, the equilibrium cell lengths $l _ { 1 } ^ { 1 1 1 }$ and $l _ { ? } ^ { 1 1 1 }$ are obtained by applying a set of volume-conserving trigonal deformations, and performing a quadratic fitting of the energy versus the cell length along $\pmb { \dot { \beta } } = \left( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } \right)$ with magnetic moment directions $\pmb { s } _ { 1 } = \left( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } \right)$ and $\pmb { \mathscr { s } } _ { 2 } = \left( 1 / \sqrt { 2 } , 0 , - 1 / \sqrt { 2 } \right)$

![](IMG/p2_c7b2ae1a87a64f8e0463504dcaa2ca18bab138cc7899bbf77f4152e5b9a6cf43.jpg)  
Cell length along [0,0,1] (Å)

![](IMG/p2_5afd60f7eb18e067521eb3842cf39731b3821f6f7f39d0afd38538dd9f9f5137.jpg)  
FIG. 12. Calculation of $\lambda _ { 0 0 1 }$ for FCC Ni using MAELAS interfaced with LAMMPS. (top) Quadratic curve fit to the energy versus cell length along $\bar { \mathbf { \beta } } = \bar { ( } 0 , 0 , 1 )$ with spin direction $\pmb { s } _ { 1 } = ( 0 , 0 , 1 )$ under a volume-conserving tetragonal deformation. (bottom) Energy difference between states with spin directions ${ \pmb s } _ { 2 } = ( 1 , 0 , 0 )$ and $\pmb { s } _ { 1 } = ( 0 , 0 , 1 )$ against the cell length along $\pmb { \beta } = ( 0 , 0 , 1 )$

We have developed an interface between the software $\mathbf { M A E L A S ^ { 5 7 } }$ and $\mathrm { L } \dot { \bf A } \mathbf { M } \mathbf { M } \mathrm { P S } ^ { 2 6 }$ in order to apply this method and extract the magnetostrictive coefficients easily. This interface is publicly available on GitHub repositor $\mathrm { y } ^ { 6 \bar { 3 } }$ . In Fig.10 we show the quadratic curve fit to the energy versus cell length along [0, 0, 1] with magnetic moment direction $\pmb { \mathscr { s } } _ { 1 } = ( 0 , 0 , 1 )$ to calculate $\lambda _ { 0 0 1 }$ for BCC Fe. We also plot the energy difference between states with spin directions ${ \pmb s } _ { 1 } = ( 1 , 0 , 0 )$ and $\pmb { s } _ { 2 } = ( 0 , 0 , 1 )$ ) against the cell length along $[ 0 , 0 , 1 ]$ . The corresponding plot for $\lambda _ { 1 1 1 }$ is presented in Fig.11. We obtain $\lambda _ { 0 0 1 } = 2 5 . 9 \times 1 0 ^ { - 6 }$ and $\lambda _ { 1 1 1 } = - 3 0 . 3 \times 1 0 ^ { - 6 }$ , while the experimental $\mathrm { \ v a l u e s } ^ { 3 6 }$ at $T = 4 . 2 \mathrm { K }$ are $\lambda _ { 0 0 1 } = 2 6 \times 1 0 ^ { - 6 }$ and $\bar { \lambda } _ { 1 1 1 } = - 3 0 \times 1 0 ^ { - 6 }$ The results for FCC Ni are plotted in Figs. 12 and 13. Here, we get $\lambda _ { 0 0 1 } = - 6 1 . 9 \stackrel { - } { \times } 1 0 ^ { - 6 }$ and $\lambda _ { 1 1 1 } = - 3 5 . 4 \times 1 0 ^ { - 6 }$ , while the experimental values<sup>36</sup> at $T = 4 . 2 \mathrm { K }$ are $\lambda _ { 0 0 1 } = - 6 0 \times 1 0 ^ { - 6 }$ and $\lambda _ { 1 1 1 } = - 3 5 \times 1 0 ^ { - 6 }$ Therefore, the developed SD-MD model for Fe and Ni also exhibits magnetostrictive properties very similar to the experiment. Additionally, this calculation reveals that the method proposed by Wu and Freeman<sup>61,62</sup> is an excellent approach to obtain the magnetostrictive coefficients as long as both the elastic and magnetoelastic energies are properly described by the model. This fact could not be verified before for $\lambda _ { 1 1 1 }$ of BCC Fe due to a possible failure of Density Function Theory calculations<sup>57,64–66</sup>. In Table II we present a summary of the results given by the SD-MD model for the MCA, MCA under hydrostatic pressure, and anisotropic magnetostrictive coefficients.

![](IMG/p2_832b46fda239e6e85f912f82262d69bcd2a34ecb0175cccdb36b9f399951b9b7.jpg)

![](IMG/p2_708b1fe9e0590a7308e69fb8800102f92c21c5b8f862dbb3dea9b27cb1a69e15.jpg)  
FIG. 13. Calculation of $\lambda _ { 1 1 1 }$ for FCC Ni using MAELAS interfaced with LAMMPS. (top) Quadratic curve fit to the energy versus cell length along $\ B = \left( 1 / { \sqrt { 3 } } , 1 / { \sqrt { 3 } } , 1 / { \sqrt { 3 } } \right)$ with spin direction $\pmb { s } _ { 1 } = \left( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } \right)$ under a volume-conserving trigonal deformation. (bottom) Energy difference between states with spin directions $\pmb { \mathscr { s } } _ { 2 } = \left( 1 / \sqrt { 2 } , 0 , - 1 / \sqrt { 2 } \right)$ and $\pmb { s } _ { 1 } = \left( 1 / \sqrt { 3 } , 1 / \sqrt { 3 } , 1 / \sqrt { 3 } \right)$ against the cell length along $\ B = \left( 1 / { \sqrt { 3 } } , 1 / { \sqrt { 3 } } , 1 / { \sqrt { 3 } } \right)$



---
> 📄 **Página 13**
---

![](IMG/p2_453264a6a60665e77fccf206787168e19d0e2261783e4a000f1d450ec23a536b.jpg)

TABLE III. Calculated volume magnetostriction ${ \mathfrak { O } } _ { S }$ with the SD-MD model for BCC Fe and FCC Ni using the set I and II of parameters in Table I to describe $J ( r )$ . Theoretical and experimental results found in literature are also shown for comparison.
<table><tr><td></td><td>SD-MD SD-MD set I set II  $( \times 1 0 ^ { - 4 } )$   $( \times 1 0 ^ { - 4 } )$ </td><td>Theory  $( \times 1 0 ^ { - 4 } )$ </td><td>Expt.</td></tr><tr><td>BCC Fe</td><td>118</td><td>-235 116ª 683c</td><td> $( \times 1 0 ^ { - 4 } )$   \$4 ^ { b }$ </td></tr><tr><td>FCC Ni</td><td>3.71</td><td>-53.7 3.75ª 45.7c</td><td> \$3 . 6 5 ^ { e }$   \$3 . 2 4 ^ { f }$   $- 5 . 1 ^ { d }$ </td></tr><tr><td> $^ { a } \mathrm { R e f . } ^ { 5 8 } , ^ { b } \mathrm { R e f . } ^ { 6 7 } ,$   $^ { c } \mathrm { R e f . } ^ { 6 8 } , ^ { d } \mathrm { R e f . } ^ { 6 9 } ,$   $^ { e } \mathrm { R e f . } ^ { 7 0 } , { ^ { f } \mathrm { R e f . } ^ { 7 1 } }$ </td><td></td><td></td><td> $- 2 . 7 ^ { b }$ </td></tr></table>

## 4. Volume magnetostriction

The volume magnetostriction is generated by the presence of ferromagnetism in the magnetic material (exchange magnetostriction). It can be calculated $\mathrm { a s } ^ { 7 2 }$

$$
{ \mathfrak { w } } _ { s } ( T ) = { \frac { \nu _ { 0 } ( M _ { s } ( T ) ) - \nu _ { 0 } ( 0 ) } { \nu _ { 0 } ( 0 ) } } ,\tag{39}
$$

where $\nu _ { 0 } ( M _ { s } ( T ) )$ and $\nu _ { 0 } ( 0 )$ are the equilibrium volume per atom in the magnetized and demagnetized (paramagnetic) states, respectively. In the magnetized state, the magnetization is equal to the saturation magnetization $M _ { s }$ at temperature T. Hence, the quantity $\nu _ { 0 } ( M _ { s } ( T ) )$ at zero-temperature was already calculated in Section IV B 1. To compute $\nu _ { 0 } ( 0 )$ we apply a similar procedure. Namely, we first calculate the energy of a supercell with magnetic moments oriented randomly (demagnetized state) for different values of the lattice parameter a, preserving the cubic crystal symmetry. Next, we fit the energy versus volume curve to the Murnaghan EOS. We use a supercell with 20x20x20 conventional unit cells with periodic boundary conditions for both BCC Fe (16000 atoms) and FCC Ni (32000 atoms). We perform this calculation using the set I and II of parameters given in Table I to describe the exchange interaction $J ( r )$ . The results are depicted in Fig. 14. The set I gives $\mathfrak { G } _ { s } = 1 . \overset { \cdot } { 1 8 } \times 1 0 ^ { - 2 }$ for BCC Fe and \$3 . 7 1 \times 1 0 ^ { - 4 }$ for FCC $\mathrm { N i }$ , reproducing fairly well the theoretical values calculated by Shimizu<sup>5</sup> $^ 3 ( \mathfrak { w } _ { s } = 1 . 1 \dot { 6 } \times 1 0 ^ { - 2 }$ for BCC Fe and \$3 . 7 5 \times 1 0 ^ { - 4 }$ for FCC Ni) that we used to compute the Bethe-Slater parameters for $J ( r )$ in Section III C. The set II leads to $\mathfrak { G } _ { s } = - \bar { 2 . } 2 3 \times 1 0 ^ { - 2 }$ for BCC Fe and $- 5 . 3 7 \times 1 0 ^ { - 3 }$ for FCC Ni, so they have the opposite sign to the results given by set I. According to Eq. 23, these results may be understood in terms of $\partial J / \partial r$ at the first-nearest neighbors $( r = r _ { 0 } )$ since ${ \bf { \omega } } _ { \mathrm { { s } } } \propto \partial J / \partial r$ . In ${ \mathrm { F i g . } } 5 ,$ we observe that set I gives $\partial J / \partial r > 0$ at $r = r _ { 0 }$ for both Fe and Ni, while set II gives $\partial J / \partial r < 0 \mathrm { a t } r = r _ { 0 }$ . Note that Eq. 23 is derived assuming only exchange interactions up to firstnearest neighbors, and set II has a large cut-off that includes exchange interactions beyond first-nearest neighbors. Wang et al. performed first-principles calculations of $J ( r )$ finding a change in the sign of $\partial J / \partial r$ close to $r = r _ { 0 } .$ and $\partial J / \partial r > 0$ for the second nearest neighbors<sup>73</sup>. Previous theoretical and experimental works reported a positive volume magnetostriction for BCC $\mathrm { F e } ^ { 5 8 , 6 7 , 6 8 }$ , while for FCC Ni one can find contradictory results with positive<sup>58,68,70,71</sup> and negative<sup>67,69</sup> values. A summary of these results is presented in Table III. As seen in Fig.5, there is a maximum of $J ( r )$ close to $r _ { 0 }$ for Ni using the set I, so that a small increase in the lattice parameter would change the sign of $\partial J / \partial r ,$ and consequently the sign of ${ \mathfrak { O } } _ { s }$ Lastly, we point out that the isotropic magnetostrictive coefficient of cubic crystals $( \lambda ^ { \alpha } )$ and magnetoelastic constant $b _ { 0 }$ are related to the volume magnetostriction $\mathrm { a s } ^ { 5 7 , 7 4 }$

$$
\lambda ^ { \mathrm { \scriptsize { \alpha } } } = \frac { - b _ { 0 } - \frac { 1 } { 3 } b _ { 1 } } { c _ { 1 1 } + 2 c _ { 1 2 } } = \frac { { \mathfrak { O } } _ { s } } { 3 } .\tag{40}
$$

Hence, we see that the isotropic magnetostriction is greater than the anisotropic one for both BCC Fe and FCC Ni.

![](IMG/p2_82d4b7c442db1eb706f79f44137bbbccacd0abe61000f07a552191dd0c24b941.jpg)  
FIG. 14. Calculation of ${ \mathfrak { O } } _ { S }$ with the SD-MD model for ((a)-(b)) BCC Fe and ((c)-(d)) FCC Ni using the two set of parameters given in Table I to describe the exchange interaction $J ( r )$

## 5. Saturation magnetization

The saturation magnetization at zero-temperature is computed using the following equation

$$
\mu _ { 0 } M _ { s } ( \nu ) = \frac { \mu _ { 0 } \mu ( \nu ) } { \nu } ,\tag{41}
$$

where $\mu ( \nu )$ is calculated using the Eq.28 with the parameters shown in Table I. At the equilibrium volume of the SD-MD model it gives $\mu _ { 0 } M _ { s } ( \nu _ { 0 } ) = 2 . 3 5 \mathrm { T }$ for BCC Fe, and 0.71T for FCC Ni. The experimental values at zero-temperature are $\mu _ { 0 } M _ { s } = 2 . 1 9 \mathrm { T }$ for BCC Fe, and 0.64T for $\mathrm { F C C } \mathrm { \Delta N i } ^ { 3 6 }$ . We see that the model slightly overestimates the saturation magnetization. Next, we evaluate $M _ { s }$ for different volumes applying normal deformations. The results of this calculation are shown in Fig.15. Here, we also included the data given by DFT that we obtained in Section III B. We observe that the overall behaviour of $M _ { s }$ is well described by the model. As we increase the volume above the equilibrium volume $\nu _ { 0 } .$ , the pressure becomes negative and $M _ { s }$ is decreasing. The condition that causes $M _ { s }$ to decrease with volume is

$$
\frac { \partial M _ { s } } { \partial \nu } < 0 \quad \longrightarrow \quad \frac { \partial \mu } { \partial \nu } < \frac { \mu } { \nu } .\tag{42}
$$


---
> 📄 **Página 14**
---


On the other hand, if we decrease the volume below the equilibrium volume then the pressure is positive. At high positive pressure, $M _ { s }$ becomes zero when the volume per atom is lower than the critical volume $( \nu < \nu _ { c } )$ where magnetic moment collapses $( \mu = 0 )$

![](IMG/p2_11a406b9b7f15d68aadfb4f49d1d466048be92634d4f91fe1440e3e74efda7f0.jpg)

![](IMG/p2_de2db957ee8ea3c65905506177bb77d866b119daca5db8cd6001c84e640c91a6.jpg)

![](IMG/p2_30907ccb9af3d094c0865da837adbe9cfac1d70c16ca3a9264afcda13929ce40.jpg)

![](IMG/p2_60fd922f8a086222971f189466281d61bd5815296af4310000331fec075947fa.jpg)  
FIG. 15. Saturation magnetization against volume and pressure calculated with the SD-MD model including a volume-dependent magnetic moment (red squares) for BCC Fe and FCC Ni. Blue dots and green triangles stand for DFT and experimental data, respectively.

## V. CONCLUSIONS

Many aspects of magnetoelastic phenomena are not fully understood yet due to the complexity of the materials at large scale. Advanced modeling techniques and associated numerical tools based on a bottom-up multiscale approach could help to get a better understanding of magnetoelastic phenomena in magnetic materials across length scales. In this sense the SD-MD simulations using the Neel model could play an important´ role linking the atomic and macroscopic scales. Aiming at exploring this possibility, we showed a general methodology to build SD-MD models to describe MCA under hydrostatic pressure, anisotropic magnetostriction, volume magnetostriction and saturation magnetization. To illustrate the method, we successfully applied it to BCC Fe and FCC Ni at zerotemperature.

We aim at transposing our methodology to other materials and crystal structures. For example, in magnetic oxides and 4-f magnets, the MCA can correspond to energies orders of magnitude larger than in magnetic 3-d metals. Our approach could be used to map the subsequent interactions and build meso-scale models that will help reveal the influence of magnetism on large-scale thermo-elastic materials properties. Possible extensions of these models might be also useful to study morphic effects<sup>75,76</sup>.

Although this work focused on bulk magnetoelasticity, similar effects have been shown to be important for smaller scale, finite-size systems<sup>21</sup>. Previous studies have been investigating the relevance of the Neel model to simulate surface ef-´ fects in 3-d magnetic metals<sup>77,78</sup>. Future work could leverage our framework to develop surface interaction models for spin-lattice simulations of magnetic nanoparticles<sup>79</sup>, as well as models for magnetic alloys<sup>35,80</sup>.

The results presented in this work also raise interesting questions for future research on how these models will perform at finite temperature, and under magnetic field and stress. In particular, it would be interesting to study the possible correlations between the thermal variation of the magnetoelastic constants and the magnetization given by these models<sup>81–83</sup>.

## ACKNOWLEDGEMENT

This work was supported by the ERDF in the IT4Innovations national supercomputing center - path to exascale project (CZ.02.1.01/0.0/0.0/16-013/0001791) within the OPRDE. This work was supported by The Ministry of Education, Youth and Sports from the Large Infrastructures for Research, Experimental Development, and Innovations project “e-INFRA CZ - LM2018140”. This work was also supported by the Donau project No. 8X20050. P.N., D.L., and S.A. acknowledge support from the H2020-FETOPEN no. 863155 s-NEBULA project. Sandia National Laboratories is a multimission laboratory managed and operated by National Technology and Engineering Solutions of Sandia, LLC., a wholly owned subsidiary of Honeywell International, Inc., for the U.S. Department of Energy’s National Nuclear Security Administration under contract DE-NA-0003525. This paper describes objective technical results and analysis. Any subjective views or opinions that might be expressed in the paper do not necessarily represent the views of the U.S. Department of Energy or the United States Government.

## APPENDIX

## Appendix A: Derivation of ∂q/∂r

In this appendix we show the steps to obtain the final expression for ∂q/∂r given by Eq. 14. Firstly, we write the derivative of $q ( r )$ with respect to the first nearest neighbor distance r in Eq. 13 as

$$
q ( r ) = - \frac { \xi V K _ { 1 } } { N } \longrightarrow r _ { 0 } \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { \xi _ { r _ { 0 } } } { N } \frac { \partial ( V K _ { 1 } ) } { \partial r } \Big | _ { r = r _ { 0 } } ,\tag{A1}
$$

where $r _ { 0 }$ is the equilibrium distance to the first nearest neighbors, N is the number of atoms in the volume $V ,$ , and $\xi$ is equal



---
> 📄 **Página 15**
---



---
> 📄 **Página 16** *(aprox)*
---



---
> 📄 **Página 17** *(aprox)*
---

$\mathrm { \bf t o } - 1 / 2 , 9 / 1 6 ,$ and 1 for SC, BCC and FCC, respectively. Next, we work out this equation in the following way

$$
\begin{array} { l } { \displaystyle r _ { 0 } \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { \xi { r _ { 0 } } } { N } \frac { \partial ( V K _ { 1 } ) } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { \xi { r _ { 0 } } } { N } \left[ K _ { 1 } \frac { \partial V } { \partial r } + V \frac { \partial K _ { 1 } } { \partial r } \right] _ { r = r _ { 0 } } } \\ { \displaystyle = - \frac { \xi { r _ { 0 } } } { N } \frac { \partial V } { \partial r } \Big | _ { r = r _ { 0 } } \left[ K _ { 1 } + V \frac { \partial K _ { 1 } } { \partial V } \right] _ { r = r _ { 0 } } } \\ { \displaystyle = - \frac { \xi { r _ { 0 } } } { N } \frac { \partial V } { \partial r } \Big | _ { r = r _ { 0 } } \left[ K _ { 1 } + V \frac { \partial P } { \partial V } \frac { \partial K _ { 1 } } { \partial P } \right] _ { r = r _ { 0 } } , } \end{array}
$$

where

(A2)

$$
\begin{array} { r l } { S C : } & { { } ~ \displaystyle \frac { \xi r _ { 0 } } { N } \frac { \partial V } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { 3 } { 2 } r _ { 0 } ^ { 3 } , } \\ { B C C : } & { { } ~ \displaystyle \frac { \xi r _ { 0 } } { N } \frac { \partial V } { \partial r } \Big | _ { r = r _ { 0 } } = \frac { 3 \sqrt { 3 } } { 4 } r _ { 0 } ^ { 3 } , } \\ { F C C : } & { { } ~ \displaystyle \frac { \xi r _ { 0 } } { N } \frac { \partial V } { \partial r } \Big | _ { r = r _ { 0 } } = \frac { 3 } { \sqrt { 2 } } r _ { 0 } ^ { 3 } . } \end{array}\tag{A3}
$$

∗ Corresponding author: pablo.nieves.cordones@vsb.cz

<sup>1</sup> P.-W. Ma and S. Dudarev, Handbook of Materials Modeling: Methods: Theory and Modeling pp. 1017–1035 (2020).

<sup>2</sup> F. T. Calkins, A. B. Flatau, and M. J. Dapino, Journal of Intelligent Material Systems and Structures 18, 1057 (2007), https://doi.org/10.1177/1045389X06072358, URL https://doi.org/10.1177/1045389X06072358.

N. Ekreem, A. Olabi, T. Prescott, A. Rafferty, and M. Hashmi, Journal of Materials Processing Technology 191, 96 (2007), ISSN 0924-0136, advances in Materials and Processing Technologies, July 30th - August 3rd 2006, Las Vegas, Nevada, URL http://www.sciencedirect.com/science/ article/pii/S0924013607002889.

<sup>4</sup> V. Apicella, C. S. Clemente, D. Davino, D. Leone, and C. Visone, Actuators 8 (2019), ISSN 2076-0825, URL https://www.mdpi. com/2076-0825/8/2/45.

<sup>5</sup> M. Dapino, Encyclopedia of Smart Materials (John Wiley and Sons, Inc., New York, 2000).

M. H. Kryder, E. C. Gage, T. W. McDaniel, W. A. Challener, R. E. Rottmayer, G. Ju, Y. Hsia, and M. F. Erden, Proceedings of the IEEE 96, 1810 (2008).

<sup>7</sup> I. L. Prejbeanu, M. Kerekes, R. C. Sousa, H. Sibuet, O. Redon, B. Dieny, and J. P. Nozieres, Journal of Physics: Condensed\` Matter 19, 165218 (2007), URL https://doi.org/10.1088% 2F0953-8984%2F19%2F16%2F165218.

8 E. Beaurepaire, J.-C. Merle, A. Daunois, and J.-Y. Bigot, Phys. Rev. Lett. 76, 4250 (1996), URL https://link.aps.org/doi/ 10.1103/PhysRevLett.76.4250.

<sup>9</sup> T. A. Ostler, J. Barker, R. F. L. Evans, R. W. Chantrell, U. Atxitia, O. Chubykalo-Fesenko, S. El Moussaoui, L. Le Guyader, E. Mengotti, L. J. Heyderman, et al., Nature Communications 3, 666 (2012), ISSN 2041-1723, URL https://doi.org/10. 1038/ncomms1666.

10 A. Kitanovski, J. Tusek, U. Tomc, U. Plaznik, M. O ˇ zbolt, andˇ A. Poredos,ˇ Magnetocaloric Energy Conversion (Springer International Publishing, 2015), URL https://doi.org/10.1007% 2F978-3-319-08741-2.

<sup>11</sup> E. C. Abenojar, S. Wickramasinghe, J. Bas-Concepcion, and A. C. S. Samia, Progress in Natural Science: Materials International 26, 440 (2016), ISSN 1002-0071, special Issue for Nano Materials, URL http://www.sciencedirect.com/science/

Lastly, we make use of the definition of the bulk modulus $B = - \dot { V } ( \partial P / \partial V )$ in Eq.A2. Doing so, we obtain

$$
\begin{array} { l } { { S C : r _ { 0 } \displaystyle \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = \frac { 3 } { 2 } r _ { 0 } ^ { 3 } K _ { 1 } ( r _ { 0 } ) \left[ 1 - \frac { B } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P } \right] _ { r = r _ { 0 } } , } } \\ { { B C C : r _ { 0 } \displaystyle \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { 3 \sqrt { 3 } } { 4 } r _ { 0 } ^ { 3 } K _ { 1 } ( r _ { 0 } ) \left[ 1 - \frac { B } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P } \right] _ { r = r _ { 0 } } , } } \\ { { F C C : r _ { 0 } \displaystyle \frac { \partial q } { \partial r } \Big | _ { r = r _ { 0 } } = - \frac { 3 } { \sqrt { 2 } } r _ { 0 } ^ { 3 } K _ { 1 } ( r _ { 0 } ) \left[ 1 - \frac { B } { K _ { 1 } } \frac { \partial K _ { 1 } } { \partial P } \right] _ { r = r _ { 0 } } . } } \end{array}\tag{A4}
$$

article/pii/S1002007116300995.

<sup>12</sup> Y. Zhou, J. Tranchida, Y. Ge, J. Murthy, and T. S. Fisher, Physical Review B 101, 224303 (2020).

<sup>13</sup> N. Backlund, Journal of Physics and Chemistry of Solids¨ 20, 1 (1961).

<sup>14</sup> M. Jaime, A. Saul, M. Salamon, V. Zapf, N. Harrison, T. Durakiewicz, J. Lashley, D. Andersson, C. Stanek, J. Smith, et al., Nature communications 8, 1 (2017).

<sup>15</sup> E. Wasserman (Elsevier, 1990), vol. 5 of Handbook of Ferromagnetic Materials, pp. 237 – 322, URL http://www.sciencedirect.com/science/article/pii/ S157493040580063X.

<sup>16</sup> R. F. L. Evans, W. J. Fan, P. Chureemart, T. A. Ostler, M. O. A. Ellis, and R. W. Chantrell, Journal of Physics: Condensed Matter 26, 103202 (2014), URL https://doi.org/10.1088% 2F0953-8984%2F26%2F10%2F103202.

17 O. Eriksson, A. Bergman, L. Bergqvist, and J. Hellsvik, Atomistic Spin Dynamics (Oxford University Press, 2017), URL https: //doi.org/10.1093%2Foso%2F9780198788669.001.0001.

18 S. Plimpton, Journal of Computational Physics 117, 1 (1995), ISSN 0021-9991, URL http://www.sciencedirect.com/ science/article/pii/S002199918571039X.

19 I. Stockem, A. Bergman, A. Glensk, T. Hickel, F. Kormann,¨ B. Grabowski, J. Neugebauer, and B. Alling, Phys. Rev. Lett. 121, 125902 (2018), URL https://link.aps.org/doi/10.1103/ PhysRevLett.121.125902.

20 P.-W. Ma, C. H. Woo, and S. L. Dudarev, Phys. Rev. B 78, 024434 (2008), URL https://link.aps.org/doi/10.1103/ PhysRevB.78.024434.

21 D. Beaujouan, P. Thibaudeau, and C. Barreteau, Phys. Rev. B 86, 174409 (2012), URL https://link.aps.org/doi/10.1103/ PhysRevB.86.174409.

<sup>22</sup> P.-W. Ma, S. Dudarev, and C. Woo, Computer Physics Communications 207, 350 (2016), ISSN 0010-4655, URL http://www.sciencedirect.com/science/article/pii/ S0010465516301412.

<sup>23</sup> X. Wu, Z. Liu, and T. Luo, Journal of Applied Physics 123, 085109 (2018), https://doi.org/10.1063/1.5020611, URL https: //doi.org/10.1063/1.5020611.

<sup>24</sup> J. Fransson, D. Thonig, P. F. Bessarab, S. Bhattacharjee, J. Hellsvik, and L. Nordstrom, Phys. Rev. Materials¨ 1,

074404 (2017), URL https://link.aps.org/doi/10.1103/ PhysRevMaterials.1.074404.

25 D. Perera, D. M. Nicholson, M. Eisenbach, G. M. Stocks, and D. P. Landau, Phys. Rev. B 95, 014431 (2017), URL https:// link.aps.org/doi/10.1103/PhysRevB.95.014431.

<sup>26</sup> J. Tranchida, S. Plimpton, P. Thibaudeau, and A. Thompson, Journal of Computational Physics 372, 406 (2018), ISSN 0021-9991, URL http://www.sciencedirect.com/science/ article/pii/S0021999118304200.

27 D. Perera, M. Eisenbach, D. M. Nicholson, G. M. Stocks, and D. P. Landau, Phys. Rev. B 93, 060402(R) (2016), URL https: //link.aps.org/doi/10.1103/PhysRevB.93.060402.

<sup>28</sup> R. Skomski, Simple Models of Magnetism (Oxford University Press, USA, 2008).

<sup>29</sup> J. C. Slater, Phys. Rev. 35, 509 (1930), URL https://link. aps.org/doi/10.1103/PhysRev.35.509.

<sup>30</sup> J. C. Slater, Phys. Rev. 36, 57 (1930), URL https://link.aps. org/doi/10.1103/PhysRev.36.57.

<sup>31</sup> A. Sommerfeld and H. Bethe, in Aufbau Der Zusammenhangenden Materie ¨ (Springer Berlin Heidelberg, 1933), pp. 333–622, URL https://doi.org/10.1007% 2F978-3-642-91116-3\_3.

<sup>32</sup> P.-W. Ma and S. L. Dudarev, Phys. Rev. B 86, 054416 (2012), URL https://link.aps.org/doi/10.1103/PhysRevB.86. 054416.

<sup>33</sup> V. L. Moruzzi, Phys. Rev. Lett. 57, 2211 (1986), URL https: //link.aps.org/doi/10.1103/PhysRevLett.57.2211.

<sup>34</sup> J. Kubler, ¨ Theory of itinerant electron magnetism (Oxford University Press, New York, 2009).

<sup>35</sup> S. Chikazumi, Physics of Ferromagnetism (Oxford University Press, 2009).

<sup>36</sup> R. C. O’Handley (Wiley, 2000).

<sup>37</sup> D. S. Chuang, C. A. Ballentine, and R. C. O’Handley, Phys. Rev. B 49, 15084 (1994), URL https://link.aps.org/doi/ 10.1103/PhysRevB.49.15084.

38 A. Clark (Elsevier, 1980), vol. 1 of Handbook of Ferromagnetic Materials, pp. 531 – 589, URL http://www.sciencedirect. com/science/article/pii/S1574930405801221.

39 J. R. Cullen, A. E. Clark, and K. B. Hathaway (VCH Publishings, 1994), chap. 16 - Magnetostrictive Materials, pp. 529–565.

<sup>40</sup> L. D. Landau and E. M. Lifshitz, Theory of elasticity / by L. D. Landau and E. M. Lifshitz ; translatedfrom the Russian by J. B. Sykes and W. H. Reid (Pergamon London, 1959).

<sup>41</sup> https://github.com/pnieves2019/MAELAS.

<sup>42</sup> L. LANDAU and E. LIFSHITZ, in Electrodynamics of Continuous Media (Second Edition), edited by L. LANDAU and E. LIFSHITZ (Pergamon, Amsterdam, 1984), vol. 8 of Course of Theoretical Physics, pp. 130 – 179, second edition ed., ISBN 978-0-08-030275-1, URL http://www.sciencedirect.com/ science/article/pii/B9780080302751500114.

43 E. Asadi, M. Asle Zaeem, S. Nouranian, and M. I. Baskes, Phys. Rev. B 91, 024105 (2015), URL https://link.aps.org/doi/ 10.1103/PhysRevB.91.024105.

<sup>44</sup> B.-J. Lee, J.-H. Shim, and M. I. Baskes, Phys. Rev. B 68, 144112 (2003), URL https://link.aps.org/doi/10.1103/ PhysRevB.68.144112.

<sup>45</sup> F. D. Murnaghan, Proceedings of the National Academy of Sciences of the United States of America 30, 244 (1944), ISSN 0027-8424, 16588651[pmid], URL https://pubmed. ncbi.nlm.nih.gov/16588651.

<sup>46</sup> C. L. Fu and K. M. Ho, Phys. Rev. B 28, 5480 (1983), URL https://link.aps.org/doi/10.1103/PhysRevB.28.5480.

<sup>47</sup> S. Zhang and R. Zhang, Computer Physics Communications 220, 403 (2017), ISSN 0010-4655, URL

http://www.sciencedirect.com/science/article/pii/ S0010465517302400.

48 https://github.com/pnieves2019/MAELAS/tree/master/ Examples/LAMMPS/AELAS.

49 P. Hirel, Computer Physics Communications 197, 212 (2015), ISSN 0010-4655, URL http://www.sciencedirect.com/ science/article/pii/S0010465515002817.

<sup>50</sup> G. Kresse and J. Hafner, Phys. Rev. B 47, 558 (1993), URL https://link.aps.org/doi/10.1103/PhysRevB.47.558.

<sup>51</sup> G. Kresse and J. Furthmuller, Computational Mate- ¨ rials Science 6, 15 (1996), ISSN 0927-0256, URL http://www.sciencedirect.com/science/article/pii/ 0927025696000080.

<sup>52</sup> G. Kresse and J. Furthmuller, Phys. Rev. B ¨ 54, 11169 (1996), URL https://link.aps.org/doi/10.1103/PhysRevB.54. 11169.

<sup>53</sup> G. Kresse and D. Joubert, Phys. Rev. B 59, 1758 (1999), URL https://link.aps.org/doi/10.1103/PhysRevB.59.1758.

<sup>54</sup> J. P. Perdew, K. Burke, and M. Ernzerhof, Phys. Rev. Lett. 77, 3865 (1996), URL https://link.aps.org/doi/10.1103/ PhysRevLett.77.3865.

55 H. J. Monkhorst and J. D. Pack, Phys. Rev. B 13, 5188 (1976), URL https://link.aps.org/doi/10.1103/ PhysRevB.13.5188.

<sup>56</sup> V. Moruzzi and P. Marcus (Elsevier, 1993), vol. 7 of Handbook of Magnetic Materials, pp. 97 – 137, URL http://www.sciencedirect.com/science/article/pii/ S1567271905800435.

<sup>57</sup> P. Nieves, S. Arapan, S. H. Zhang, A. P. Kadzielawa, R. F. Zhang, and D. Legut, ArXiv e-prints (2020), 2009.01638, URL https: //arxiv.org/abs/2009.01638.

<sup>58</sup> M. Shimizu, Journal of the Physical Society of Japan 44, 792 (1978), https://doi.org/10.1143/JPSJ.44.792, URL https: //doi.org/10.1143/JPSJ.44.792.

<sup>59</sup> M. Getzlaff (Springer, Berlin, Heidelberg, 2008).

60 A. Sawaoka, Journal of Physics and Chemistry of Solids 36, 267 (1975), ISSN 0022-3697, URL http://www.sciencedirect. com/science/article/pii/0022369775900207.

61 R. Wu and A. J. Freeman, Journal of Applied Physics 79, 6209 (1996), https://aip.scitation.org/doi/pdf/10.1063/1.362073, URL https://aip.scitation.org/doi/abs/10.1063/1.362073.

<sup>62</sup> R. Wu, L. Chen, and A. Freeman, Journal of Magnetism and Magnetic Materials 170, 103 (1997), ISSN 0304-8853, URL http://www.sciencedirect.com/science/ article/pii/S0304885397000048.

63 https://github.com/pnieves2019/MAELAS/tree/master/ Examples/LAMMPS/MAELAS.

<sup>64</sup> M. Fahnle, M. Komelj, R. Q. Wu, and G. Y. Guo, Phys. Rev.¨ B 65, 144436 (2002), URL https://link.aps.org/doi/10. 1103/PhysRevB.65.144436.

65 N. J. Jones, G. Petculescu, M. Wun-Fogle, J. B. Restorff, A. E. Clark, K. B. Hathaway, D. Schlagel, and T. A. Lograsso, Journal of Applied Physics 117, 17A913 (2015), https://doi.org/10.1063/1.4916541, URL https://doi.org/10. 1063/1.4916541.

<sup>66</sup> T. Burkert, O. Eriksson, P. James, S. I. Simak, B. Johansson, and L. Nordstrom, Phys. Rev. B¨ 69, 104426 (2004), URL https:// link.aps.org/doi/10.1103/PhysRevB.69.104426.

67 F. Richter and U. Lotter, physica status solidi (b) 34, K149 (1969), https://onlinelibrary.wiley.com/doi/pdf/10.1002/pssb.19690340261, URL https://onlinelibrary.wiley.com/doi/abs/10. 1002/pssb.19690340261.

<sup>68</sup> J. F. Janak and A. R. Williams, Phys. Rev. B 14, 4199 (1976), URL https://link.aps.org/doi/10.1103/PhysRevB.14.

4199.

69 Y. Tanji, Journal of the Physical Society of Japan 31, 1366 (1971), https://doi.org/10.1143/JPSJ.31.1366, URL https://doi.org/ 10.1143/JPSJ.31.1366.

<sup>70</sup> F. C. Nix and D. MacNair, Phys. Rev. 60, 597 (1941), URL https://link.aps.org/doi/10.1103/PhysRev.60.597.

<sup>71</sup> C. Williams, Phys. Rev. 46, 1011 (1934), URL https://link. aps.org/doi/10.1103/PhysRev.46.1011.

72 S. Khmelevskyi and P. Mohn, Phys. Rev. B 69, 140404(R) (2004), URL https://link.aps.org/doi/10.1103/PhysRevB.69. 140404.

73 H. Wang, P.-W. Ma, and C. H. Woo, Phys. Rev. B 82, 144304 (2010), URL https://link.aps.org/doi/10.1103/ PhysRevB.82.144304.

74 A. Andreev (Elsevier, 1995), vol. 8 of Handbook ofMagnetic Materials, pp. 59 – 187, URL http://www.sciencedirect.com/ science/article/pii/S1567271905800319.

75 J. Rouchy and E. du Tremolet de Lacheisserie, Zeitschrift fur¨ Physik B Condensed Matter 36, 67 (1979), ISSN 1431-584X, URL https://doi.org/10.1007/BF01333955.

<sup>76</sup> E. du Tremolet de Lacheisserie and J. Rouchy, Journal of Magnetism and Magnetic Materials 28, 77 (1982), ISSN 0304-8853, URL https://www.sciencedirect.com/science/article/

pii/0304885382900312.

77 R. Yanes, O. Chubykalo-Fesenko, H. Kachkachi, D. A. Garanin, R. Evans, and R. W. Chantrell, Phys. Rev. B 76, 064416 (2007), URL https://link.aps.org/doi/10.1103/ PhysRevB.76.064416.

<sup>78</sup> R. Skomski, IEEE transactions on magnetics 34, 1207 (1998).

79 G. Dos Santos, R. Aparicio, D. Linares, E. N. Miranda, J. Tranchida, G. M. Pastor, and E. M. Bringa, Phys. Rev. B 102, 184426 (2020), URL https://link.aps.org/doi/10.1103/ PhysRevB.102.184426.

<sup>80</sup> Neel, Louis, J. Phys. Radium ´ 15, 225 (1954), URL https:// doi.org/10.1051/jphysrad:01954001504022500.

81 E. du Tremolet de Lacheisserie and R. Mendia Monterroso, Journal of Magnetism and Magnetic Materials 31-34, 837 (1983), ISSN 0304-8853, URL https://www.sciencedirect.com/ science/article/pii/0304885383907047.

82 R. F. L. Evans, U. Atxitia, and R. W. Chantrell, Phys. Rev. B 91, 144425 (2015), URL https://link.aps.org/doi/10.1103/ PhysRevB.91.144425.

83 R. F. L. Evans, L. Rozsa, S. Jenkins, and U. Atxitia, Phys. Rev.´ B 102, 020412(R) (2020), URL https://link.aps.org/doi/ 10.1103/PhysRevB.102.020412.
