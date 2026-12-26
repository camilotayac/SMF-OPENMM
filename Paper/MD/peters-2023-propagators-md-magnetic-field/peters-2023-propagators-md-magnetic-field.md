---
pdf_source: 'peters-2023-propagators-md-magnetic-field.pdf'
converted_at: '2026-12-24T12:29:08.095373'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 387.78
---



---
> 📄 **Página 1**
---

# Propagators for molecular dynamics in a magnetic field

Laurens D. M. Peters,<sup>1,</sup> <sup>a)</sup> Erik I. Tellgren,<sup>1</sup> and Trygve Helgaker<sup>1</sup>

Hylleraas Centre for Quantum Molecular Sciences, Department of Chemistry, University of Oslo, P.O. Box 1033 Blindern, N-0315 Oslo, Norway

(Dated: 16 June 2023)

Ab initio molecular dynamics in a magnetic field requires solving equations of motion with velocity-dependent forces—namely, the Lorentz force arising from the nuclear charges moving in a magnetic field and the Berry force arising from the shielding of these charges from the magnetic field by the surrounding electrons. In this work, we revisit two existing propagators for these equations of motion, the auxiliary-coordinates-andmomenta (ACM) propagator and the Tajima propagator (TAJ), and compare them with a new exponential (EXP) propagator based on the Magnus expansion. Additionally, we explore limits (for example, the zero-shielding limit), the implementation of higher-order integration schemes, and series truncation to reduce computational cost by carrying out simulations of a HeH<sup>+</sup> model system for a wide range of field strengths. While being as eficient as the TAJ propagator, the EXP propagator is the only propagator that converges to both the schemes of Spreiter and Walter (derived for systems without shielding of the Lorentz force) and to the exact cyclotronic motion of a charged particle. Since it also performs best in our model simu lations, we conclude that the EXP propagator is the recommended propagator for molecules in magnetic fields.

arXiv:2306.08332v1 [physics.chem-ph] 14 Jun 2023

![](IMG/f380ff8b1bffdf497d2a7786b49f22e11385e93b2265e2d833d3584072748443.jpg)

## I. INTRODUCTION

E(x) and the corresponding gradient are usually determined using force-field or (for smaller systems) ab initio methods, while the equations of motion are solved using propagators such as the velocity Verlet algorithm<sup>10,11</sup> or higher-order schemes.<sup>12,13</sup>

Since the first simulations more than 50 years ago,<sup>1,2</sup> molecular dynamics has become a ubiquitous tool in computational chemistry, allowing for the calculation of reaction rates and energies,<sup>3</sup> the exploration of reaction networks,<sup>4,5</sup> and the prediction of vibrational spectra,<sup>6–9</sup> including infrared, Raman, and circular dichroism spectroscopies. The principal idea is to solve the equations of motion

In a magnetic field B, a classical particle of charge q<sub>I</sub> experiences an additional Lorentz force:

$$
m _ { I } { \ddot { \mathbf { x } } } _ { I } = - { \frac { \mathrm { d } E ( \mathbf { x } ) } { \mathrm { d } \mathbf { x } _ { I } } } - q _ { I } \mathbf { B } \times { \dot { \mathbf { x } } } _ { I } .\tag{2}
$$

$$
m _ { I } { \ddot { \mathbf { x } } } _ { I } = - { \frac { \mathrm { d } E ( \mathbf { x } ) } { \mathrm { d } \mathbf { x } _ { I } } } , \qquad \mathbf { x } = \left( { \begin{array} { c } { \mathbf { x } _ { 1 } } \\ { \vdots } \\ { \mathbf { x } _ { N } } \end{array} } \right) ,\tag{1}
$$

More than 20 years ago, Spreiter and Walter recognized that the appearance of this velocity-dependent force requires a modification of the velocity Verlet scheme.<sup>14</sup> Their algorithm, which relies on a Taylor expansion, has been incorporated into well-known software packages<sup>15,16</sup> and has been employed in diverse applications.<sup>17–19</sup>

to determine the motion of a set of N nuclei with masses $\displaystyle m _ { 1 } , \ldots m _ { N }$ and positions $\mathbf { x } _ { 1 } ( t ) , \ldots \mathbf { x } _ { N } ( t )$ . The potential

Taking into account the electrons as quantum particles within the Born–Oppenheimer approximation, the energy becomes dependent on the magnetic field,<sup>20–26</sup> while the velocity-dependent force assumes a more gen-

<sup>a)</sup>Electronic mail: laurens.peters@kjemi.uio.no



---
> 📄 **Página 2**
---

eral form:<sup>27–29</sup>

## II. THEORY

## A. Equations of motion

$$
m _ { I } \ddot { \mathbf { x } } _ { I } = - \frac { \mathrm { d } E ( \mathbf { x } , \mathbf { B } ) } { \mathrm { d } \mathbf { x } _ { I } } + \sum _ { J = 1 } ^ { N } \mathbf { A } _ { I J } ( \mathbf { x } , \mathbf { B } ) \dot { \mathbf { x } } _ { J } .\tag{3}
$$

Within the Born–Oppenheimer approximation, the equations of motion of a molecule in a magnetic field are given $\mathrm { b y ^ { 2 7 } }$ –29

Here, the last term contains not only the bare Lorentz force acting on the nuclei [see eq. (2)], but also a contribution from the Berry curvature,<sup>30,31</sup> reflecting the shielding of the nuclei by the electrons<sup>32,33</sup> and introducing a coupling between the motion of diferent nuclei.<sup>34,35</sup>

$$
\begin{array} { l } { { \displaystyle M _ { I } { \ddot { \bf R } } _ { I } = - \frac { \partial E ( { \bf R } , { \bf B } ) } { \partial { \bf R } _ { I } } } \ ~ } \\ { { \displaystyle ~ + \sum _ { J = 1 } ^ { N _ { \mathrm { n u c } } } \Big [ \Omega _ { I J } ( { \bf R } , { \bf B } ) - \delta _ { I J } Z _ { I } { \tilde { \bf B } } \Big ] { \dot { \bf R } } _ { J } } . } \end{array}\tag{5}
$$

While the form and the implications of eq. (3) were discussed more than three decades ago ,<sup>27,36,37</sup> there are only a few examples where it has been actually solved for a molecular system in a magnetic field. Ceresoli and coworkers simulated an $\mathrm { H _ { 2 } }$ model system in 2007, integrating the equations of motion with a Runge–Kutta scheme.<sup>28</sup> In 2021, Peters and coworkers were the first to conduct accurate dynamics of $\mathrm { H _ { 2 } }$ using the auxiliarycoordinates-and-momenta (ACM) propagator,<sup>29</sup> which is derived from a general scheme for propagating nonseparable Hamiltonians by Tao.<sup>38</sup> A more extensive study was conducted by Monzel and coworkers<sup>39</sup> in 2022, studying $\mathrm { H _ { 2 } }$ and LiH with the Tajima (TAJ) propagator, originating from particle physics.<sup>40</sup>

Here, we use indices $I , J , \ldots$ for the $N _ { \mathrm { n u c } }$ nuclei and $\mathbf { R } _ { I } .$ $Z _ { I } , ~ { \cal M } _ { I } ,$ and $\dot { \mathbf { R } } _ { I }$ for the position, charge, mass, and velocity of nucleus I. The collective nuclear coordinates are denoted by the \$3 N _ { \mathrm { n u c } }$ -dimensional column vector R,

$$
\mathbf { R } = \left( \begin{array} { c } { \mathbf { R } _ { 1 } } \\ { \vdots } \\ { \mathbf { R } _ { N _ { \mathrm { n u c } } } } \end{array} \right) ,\tag{6}
$$

while we represent the uniform magnetic field B of strength $B$ by the \$3 \times 3$ antisymmetric matrix B<sup>˜</sup> in the manner

In this work, we introduce a new propagator that we refer to as the exponential (EXP) propagator. It is inspired by the fact that equations of type

$$
\tilde { \mathbf { B } } = \left( \begin{array} { c c c } { 0 } & { - B _ { \mathrm { z } } } & { B _ { \mathrm { y } } } \\ { B _ { \mathrm { z } } } & { 0 } & { - B _ { \mathrm { x } } } \\ { - B _ { \mathrm { y } } } & { B _ { \mathrm { x } } } & { 0 } \end{array} \right) , \quad \mathbf { B } = \left( \begin{array} { c } { B _ { \mathrm { x } } } \\ { B _ { \mathrm { y } } } \\ { B _ { \mathrm { z } } } \end{array} \right) , \quad B = | \mathbf { B } |\tag{7}
$$

$$
\begin{array} { r } { m _ { I } \ddot { \mathbf { x } } _ { I } = \mathbf { A } _ { I I } ( \mathbf { x } ) \dot { \mathbf { x } } _ { I } , } \end{array}\tag{4}
$$

so that

$$
\tilde { \bf B } \dot { \bf R } _ { I } = { \bf B } \times \dot { \bf R } _ { I } .\tag{8}
$$

appearing, for example, in time-dependent Kohn–Sham theory<sup>41</sup> and in surface-hopping algorithms <sup>42</sup>, can be solved exactly using the Magnus expansion<sup>43</sup> and approximately using matrix exponential(s) of ${ \bf A } _ { I I } . ^ { 4 4 }$ We compare the EXP propagator to the previously published ACM and TAJ propagators, regarding their theoretical foundation, their time-step requirements, their performance during actual simulations, and properties, such as their behaviour in the zero-field case [see eq. (1)], in the zero-shielding case [see eq. (2)], and in the cyclotron limit [only the Lorentz force in eq. (2)]. We use simulations of a HeH<sup>+</sup> model system to corroborate our theoretical findings and test schemes to further reduce the computational cost.

The first term in eq. (5) is the gradient of the Born– Oppenheimer electronic energy, obtained at some ab initio level of theory,

$$
{ \displaystyle { \cal E } ( { \bf R } , { \bf B } ) = \langle \phi ( { \bf R } , { \bf B } ) | H _ { \mathrm { e l } } ( { \bf R } , { \bf B } ) | \phi ( { \bf R } , { \bf B } ) \rangle } ,\tag{9}
$$

where $H _ { \mathrm { e l } } ( { \bf r } , { \bf R } , { \bf B } )$ and $\phi ( \mathbf { r } ; \mathbf { R } , \mathbf { B } )$ are the electronic Hamiltonian and wave function, respectively, both of which depend on the electronic coordinates r [over which the integration is performed in eq. (9)]. The second term in eq. (5) is the Lorentz force arising from the nuclear charge screened by the surrounding electrons. This shielding arises from the Berry curvature

Having established the equations of motion, their propagation, and the weak-field limit for the step size in Sections II.A-C, respectively, we derive the working equations of propagators in the absence of a field as well as the ACM, TAJ, and EXP propagators in Sections II.D– G and compare them in Section II.H. Computational details for the HeH<sup>+</sup> simulations are given in Section III, while the results of these simulations are presented and discussed in Section IV. Conclusions and an outlook are given in Section V.

$$
\Omega _ { I J } ( { \bf R } , { \bf B } ) = - 2 \hbar \Im  \frac { \partial \phi ( { \bf R } , { \bf B } ) } { \partial { \bf R } _ { I } } | [ \frac { \partial \phi ( { \bf R } , { \bf B } ) } { \partial { \bf R } _ { J } } ] ^ { \mathrm { T } }  ,\tag{10}
$$

calculated from derivatives of the electronic wave function with respect to the nuclear coordinates. For more details on the calculation (at the Hartree–Fock level of theory) and interpretation of the Berry curvature, see refs. 30–33.



---
> 📄 **Página 3**
---

With M being the \$3 N _ { \mathrm { n u c } } \times 3 N _ { \mathrm { n u c } }$ -dimensional matrix with the nuclear masses $M _ { I }$ on the diagonal, we can define the kinetic momenta of the nuclei as

$$
\mathbf { I I } = \mathbf { M } \dot { \mathbf { R } } .\tag{11}
$$

We may now rewrite the nuclear equations of motion in eq. (5) in the more convenient form

$$
\begin{array} { r } { \dot { \mathbf { I I } } = \mathbf { F } ( \mathbf { R } , \mathbf { B } ) + \mathbf { W } ( \mathbf { R } , \mathbf { B } ) \mathbf { I I } , } \end{array}\tag{12}
$$

where F(R, B) is the \$3 N _ { \mathrm { n u c } }$ -dimensional vector of the Born–Oppenheimer gradient forces and W(R, B) is a \$3 N _ { \mathrm { n u c } } { \times 3 N _ { \mathrm { n u c } } }$ matrix, whose $I J$ blocks of dimension \$3 \times 3$ contain the Berry curvature as well as the contribution from the bare (unscreened) Lorentz force:

$$
{ \bf W } _ { I J } ( { \bf R } , { \bf B } ) = M _ { J } ^ { - 1 } \left[ \Omega _ { I J } ( { \bf R , B } ) - \delta _ { I J } Z _ { I } \tilde { \bf B } \right] .\tag{13}
$$

The form of the equations of motion given in eq. (12) highlights that the efect of the magnetic field is twofold: It changes the potential energy surface leading to diferent Born–Oppenheimer gradient forces and it introduces an additional, velocity-dependent term.

## B. Propagators: general considerations

The main objective of this theory section is to discuss how these modified equations of motion can be integrated eficiently using diferent propagators. We denote by

$$
\begin{array} { l } { { { \bf x } _ { a } = { \bf R } ( t + a \Delta t ) , } } \\ { { \pi _ { a } = { \bf M } \dot { \bf R } ( t + a \Delta t ) , } } \end{array}\tag{14}
$$

(15)

the position and momentum, respectively, of the system at time a relative to time t in units of the time step $\Delta t$ Introducing the notation

$$
\begin{array} { r } { \mathbf { f } _ { a } = \mathbf { F } ( \mathbf { x } _ { a } , \mathbf { B } ) , \quad } \\ { \mathbf { w } _ { a } = \mathbf { W } ( \mathbf { x } _ { a } , \mathbf { B } ) , \quad } \end{array}\tag{16}
$$

(17)

we may now express the equations of motion in terms of diferentials with respect to the factor a

$$
\dot { \pmb { \pi } } _ { a } = \Delta t ^ { - 1 } \frac { \partial \pmb { \pi } _ { a } } { \partial a } = \mathbf { f } _ { a } + \mathbf { w } _ { a } \pmb { \pi } _ { a } ,\tag{18}
$$

$$
\dot { \mathbf { x } } _ { a } = \Delta t ^ { - 1 } \frac { \partial \mathbf { x } _ { a } } { \partial a } = \mathbf { M } ^ { - 1 } \boldsymbol { \pi } _ { a } .\tag{19}
$$

The choice of the step length $\Delta t ,$ , here appearing as a prefactor, will be discussed in the next subsection.

In this notation, a propagator is defined as a scheme that updates the coordinates $( \mathbf { x } _ { 0 }  \mathbf { x } _ { 1 } )$ and momenta $( \pi _ { 0 } \ \to \ \pi _ { 1 } )$ for a given $\Delta t$ . Since eqs. (18) and (19) depend on each other, they are usually solved alternately for a series of substeps. To ease their reading, we will only derive working equations for a single set of those substeps,

$$
\begin{array} { r } { \boldsymbol { \pi } _ { 0 } \to \boldsymbol { \pi } _ { a } : \quad \boldsymbol { \pi } _ { a } = \Delta t \displaystyle \int _ { 0 } ^ { a } ( \mathbf { f } _ { \alpha } + \mathbf { w } _ { \alpha } \boldsymbol { \pi } _ { \alpha } ) \mathrm { d } \alpha + \boldsymbol { \pi } _ { 0 } , } \end{array}\tag{20}
$$

$$
\begin{array} { r } { { \bf x } _ { 0 }  { \bf x } _ { b } : \quad { \bf x } _ { b } = \Delta t { \bf M } ^ { - 1 } \displaystyle \int _ { 0 } ^ { b } \pmb { \pi } _ { \beta } \mathrm { d } \beta + { \bf x } _ { 0 } , } \end{array}\tag{21}
$$

where $\mathbf { x } _ { \mathrm { 0 } }$ and $\pi _ { 0 }$ are initial values and a and b are arbitrary step lengths in units of $\Delta t .$ . Equations for all other substeps can then be derived by adjusting the initial values and step lengths accordingly.

To evaluate the integrals in eqs. (20) and (21), we will draw inspiration from the mean-value theorems. They state that, for real-valued functions $\varphi ( \alpha )$ and $\psi ( \alpha )$ that are continuous in [0, a], there exists a point \$0 \leq b \leq a$ such that

$$
\int \displaylimits _ { 0 } ^ { a } \varphi ( \alpha ) \mathrm { d } \alpha = a \varphi ( b ) ,\tag{22}
$$

and

$$
\intop _ { 0 } ^ { a } \varphi ( \alpha ) \psi ( \alpha ) \mathrm { d } t = \psi ( 0 ) \intop _ { 0 } ^ { b } \varphi ( \alpha ) \mathrm { d } \alpha + \psi ( a ) \intop _ { b } ^ { a } \varphi ( \alpha ) \mathrm { d } \alpha .\tag{23}
$$

The corresponding statements are not guaranteed to hold for vector-valued functions; however, we will at one point rely on them as approximations. Specifically, we use the forms

$$
\int \displaylimits _ { 0 } ^ { a } \varphi ( \alpha ) \mathrm { d } \alpha \approx \varphi ( b ) \int \displaylimits _ { 0 } ^ { a } \mathrm { d } \alpha = a \varphi ( b ) ,\tag{24}
$$

and

$$
\int _ { 0 } ^ { a } \psi ( \alpha ) \varphi ( \alpha ) \mathrm { d } \alpha \approx \int _ { 0 } ^ { b } \psi ( \alpha ) \varphi ( 0 ) \mathrm { d } \alpha + \intop _ { b } ^ { a } \psi ( \alpha ) \varphi ( a ) \mathrm { d } \alpha ,\tag{25}
$$

to approximate integrals over two vectors of continuous functions $\varphi ( \alpha )$ and $\psi ( \alpha )$ . Note that both the midpoint rule and the trapezoidal rule can be derived from these mean-value approximations by choosing $b = a / 2$ and, in case of latter, $\pmb { \psi } ( \alpha { } ) = \mathbf { 1 } $ :

$$
\int _ { 0 } ^ { a } \varphi ( \alpha ) \mathrm { d } \alpha \approx \varphi ( a / 2 ) \int _ { 0 } ^ { a } \mathrm { d } \alpha = a \varphi ( a / 2 )\tag{26}
$$

$$
\int _ { 0 } ^ { a } \boldsymbol { \varphi } ( \alpha ) \mathrm { d } \alpha \approx \intop _ { 0 } ^ { a / 2 } \boldsymbol { \varphi } ( 0 ) \mathrm { d } \alpha + \intop _ { a / 2 } ^ { a } \boldsymbol { \varphi } ( 1 ) \mathrm { d } \alpha = \frac { a } { 2 } \left[ \boldsymbol { \varphi } ( 0 ) + \boldsymbol { \varphi } ( 1 ) \right]\tag{27}
$$



---
> 📄 **Página 4**
---

## C. Choice of step size

The error introduced by a given propagator depends on the applied step size $\Delta t$ . Before considering the diferent propagators, we consider briefly in this subsection the restriction on the time step imposed by an external magnetic field. As in field-free simulations, we demand that the time step $\Delta t$ is significantly smaller than the fastest molecular vibration. In addition, we demand that the matrix $\Delta t { } \mathbf { w } _ { a }$ is convergent for all $^ { a , }$ meaning that

$$
\operatorname* { l i m } _ { n  \infty } { [ \Delta t { \bf w } _ { a } ] } ^ { n } = \bf { 0 }\tag{28}
$$

Introducing the spectral radius $\rho$

$$
\sqrt { \rho \left( { \bf w } _ { a } ^ { \mathrm { T } } { \bf w } _ { a } \right) } = \omega _ { a } ,\tag{29}
$$

which we loosely interpret as a cyclotron frequency, we have

$$
\begin{array} { l } { \underset { n  \infty } { \operatorname* { l i m } } \| [ \Delta t \mathbf { w } _ { a } ] ^ { n } \| \propto \underset { n  \infty } { \operatorname* { l i m } } \Delta t ^ { n } \rho ( \mathbf { w } _ { a } ^ { \mathrm { T } } \mathbf { w } _ { a } ) ^ { n / 2 } } \\ { = \underset { n  \infty } { \operatorname* { l i m } } ( \Delta t \omega _ { a } ) ^ { n } } \end{array}\tag{30}
$$

in some matrix norm $\| \cdot \|$ . Consequently, eq. (28) holds when

$$
\begin{array} { r } { \Delta t { } < \omega _ { a } ^ { - 1 } . } \end{array}\tag{31}
$$

This weak-field limit, as defined by Spreiter and Walter,<sup>14</sup> means that the time step is small enough to resolve the cyclotronic motion. For a neutral molecule, the charge– mass ratio is roughly on the order of \$1 0 ^ { - 4 } { \mathrm { a . u . } }$ , so that

$$
\omega _ { a } \sim 1 0 ^ { - 4 } B .\tag{32}
$$

Time steps of up to 100 a.u. (2.4 fs) therefore allow for simulations in field strengths up to about \$1 0 \mathrm { B } _ { 0 }$ , covering the entire range of field strengths from the (particularly interesting) intermediate regime $\left( < 1 \mathrm { B } _ { 0 } \right)$ up to the Landau regime.

## D. Propagators in the absence of a field

For the field-free case, w is zero so that we can directly apply the mean-value approximation [eq. (24)] to eqs. (20) and (21):

$$
\pmb { \pi } _ { a } = \Delta t \int _ { 0 } \sp { a } \mathbf { f } _ { \alpha } \mathrm { d } \alpha + \pmb { \pi } _ { 0 } \approx a \Delta t \mathbf { f } _ { b } + \pmb { \pi } _ { 0 }\tag{33}
$$

$$
\begin{array} { r } { \mathbf { x } _ { b } = \Delta t \mathbf { M } ^ { - 1 } \displaystyle \int _ { 0 } ^ { b } \pmb { \pi } _ { \beta } \mathrm { d } \beta + \mathbf { x } _ { 0 } \approx b \Delta t \mathbf { M } ^ { - 1 } \displaystyle \pi _ { a } + \mathbf { x } _ { 0 } } \end{array}\tag{34}
$$

As shown in Algorithm 1, both equations are solved alternately using the current forces and momenta as mean

Algorithm 1: General algorithm for a propagator of order $K ,$ in the absence of a field. See eqs. (14)-(17) for definitions of the variables. a and b are predefined vectors of length K + 1 and K, respectively. In case of velocity Verlet, $\mathbf { a } = [ 0 . 5 , 0 . 5 ]$ and ${ \bf b } = [ 1 . 0 ]$

k = 0; a<sup>′</sup> = 0; b<sup>′</sup> = 0   
while k ≤ K do   
a = a[k]   
π<sub>a</sub>′<sub>+a</sub> = a∆tf<sub>b</sub>′ + π<sub>a</sub>′   
a<sup>′</sup> = a<sup>′</sup> + a   
if k < K then   
b = b[k]   
<sup>x</sup>b′+b <sup>=</sup> <sup>b∆t</sup> -<sup>M−1π</sup>a′ <sup>+</sup> <sup>x</sup>b′   
b<sup>′</sup> = b<sup>′</sup> + b   
Calculate $\mathbf { f } _ { b ^ { \prime } }$   
end if   
k = k + 1   
end while

values to propagate the momenta and positions, respectively. The remaining task is now to come up with a series of a’s and $b \mathrm { { ^ { * } s } }$ (denoted by the vectors a and b) to approximate the mean values. The lengths of a and b $( \bar { K } + 1$ and K) reflect the order K of the scheme.

In the standard velocity Verlet scheme $( K = 1 )$ ,<sup>10,11</sup> we set a = [0.5, 0.5] and ${ \bf b } = [ 1 . 0 ]$ , so that we obtain:

$$
\pi _ { 0 . 5 } ^ { \mathrm { V V } } = 0 . 5 \Delta t { } \mathbf { f } _ { 0 } + \pi _ { 0 }\tag{35}
$$

$$
\mathbf { x } _ { 1 } ^ { \mathrm { V V } } = \Delta t \left[ \mathbf { M } ^ { - 1 } \pmb { \pi } _ { 0 . 5 } ^ { \mathrm { V V } } \right] + \mathbf { x } _ { 0 }
$$

$$
{ \pi } _ { 1 } ^ { \mathrm { V V } } = 0 . 5 \Delta t { \bf f } _ { 1 } + { \pi } _ { 0 . 5 } ^ { \mathrm { V V } }\tag{36}
$$

(37)

Note that this quadrature corresponds to solving the full integral $( a \ = \ 1 )$ in eq. (33) with the trapezoidal [see eq. (27)] and the full integral in eq. (34) $( b = 1 )$ with the midpoint rule [see eq. (26)]. As a consequence of this the velocity Verlet algorithm is symplectic, timereversible, and of second-order accuracy. However, it has been shown that higher-order schemes,<sup>12,13</sup> can significantly increase the stability of the dynamics.

Unfortunately, there is no straightforward expansion of the upper scheme towards systems with velocitydependent forces since, taking the velocity Verlet algorithm as an example, the step of eq. (37) becomes

$$
\pmb { \pi } _ { 1 } \approx 0 . 5 \Delta t \left( \mathbf { f } _ { 1 } + \mathbf { w } _ { 1 } \pmb { \pi } _ { 1 } \right) + \pmb { \pi } _ { 0 . 5 }\tag{38}
$$

The mismatch between the required $\left( \pi _ { 1 } \right)$ and the available $\left( \pi _ { 0 . 5 } \right)$ momenta for the propagation leads to a systematic error in the integration of the equations of motion.<sup>29</sup> Clearly, there is a need to develop alternative propagators, which will be done in the following subsections.



---
> 📄 **Página 5**
---

## E. Auxiliary-coordinates-and-momenta propagator

The auxiliary-coordinates-and-momenta (ACM) propagator method was proposed by Tao for general nonseparable Hamiltonians<sup>38</sup> and adapted by Peters and coworkers for molecular simulations in a magnetic field.<sup>29</sup> The idea is to circumvent the mismatch in eq. (38), by introducing an additional pair of coordinates and momenta $( \mathbf { x } ^ { \prime } , \pmb { \pi } ^ { \prime } )$ that are kept close to the original pair $( \mathbf { x } , \pi )$ during the dynamics $( \mathbf { x } \approx \mathbf { x } ^ { \prime }$ and $\pi \approx \pi ^ { \prime } )$ . If this coupling is suficiently strong, we can write the propagation of $\pi$ in terms of $\pi ^ { \prime }$ and x

$$
\boldsymbol { \pi } _ { a } \approx a \Delta t { } \left[ \mathbf { f } _ { b } + \mathbf { w } _ { b } \boldsymbol { \pi } _ { b } ^ { \prime } \right] + \boldsymbol { \pi } _ { 0 } ,\tag{39}
$$

$$
\mathbf { x } _ { b } \approx b \Delta t \left[ \mathbf { M } ^ { - 1 } \pmb { \pi } _ { a } \right] + \mathbf { x } _ { 0 } .\tag{40}
$$

and the propagation of $\pi ^ { \prime }$ in terms of $\pi$ and $\mathbf { x } ^ { \prime }$

$$
\boldsymbol { \pi } _ { b } ^ { \prime } \approx b \Delta t \left[ \mathbf { f } _ { a } ^ { \prime } + \mathbf { w } _ { a } ^ { \prime } \boldsymbol { \pi } _ { a } \right] + \boldsymbol { \pi } _ { 0 } ^ { \prime } ,\tag{41}
$$

$$
\mathbf { x } _ { a } ^ { \prime } \approx a \Delta t \left[ \mathbf { M } ^ { - 1 } \pmb { \pi } _ { b } ^ { \prime } \right] + \mathbf { x } _ { 0 } ^ { \prime } ,\tag{42}
$$

The only remaining step is the coupling of coordinates and momenta, which is done when all quantities $\mathbf { x } , \ \pi$ $\mathbf { x } ^ { \prime }$ , and $\pi ^ { \prime }$ are at the same time step by carrying out, for a given coupling constant s, the transformation<sup>29</sup>

$$
( \begin{array} { c } { \mathbf { x } _ { c } } \\ { \mathbf { x } _ { c } ^ { \prime } } \\ { \mathbf { M } ^ { - 1 } \pmb { \pi } _ { c } } \\ { \mathbf { M } ^ { - 1 } \pmb { \pi } _ { c } ^ { \prime } } \end{array} )  \mathbf { s } _ { b } ^ { s } ( \begin{array} { c } { \mathbf { x } _ { c } } \\ { \mathbf { x } _ { c } ^ { \prime } } \\ { \mathbf { M } ^ { - 1 } \pmb { \pi } _ { c } } \\ { \mathbf { M } ^ { - 1 } \pmb { \pi } _ { c } ^ { \prime } } \end{array} )\tag{43}
$$

with the coupling matrix

$$
{ \mathbf { s } } _ { b } ^ { s } = \frac { 1 } { 2 } \left( \begin{array} { c c c c } { 1 + \cos \chi } & { 1 - \cos \chi } & { s ^ { - 1 } \sin \chi } & { - s ^ { - 1 } \sin \chi } \\ { 1 - \cos \chi } & { 1 + \cos \chi } & { - s ^ { - 1 } \sin \chi } & { s ^ { - 1 } \sin \chi } \\ { s \sin \chi } & { - s \sin \chi } & { 1 + \cos \chi } & { 1 - \cos \chi } \\ { - s \sin \chi } & { s \sin \chi } & { 1 - \cos \chi } & { 1 + \cos \chi } \end{array} \right)\tag{44}
$$

where

$$
\chi = s b \Delta t\tag{45}
$$

Setting $s = 0$ reduces the coupling matrix to the unity matrix, while setting it to $s = \pi / ( c \Delta t )$ leads to a complete exchange of x and π with x<sup>′</sup> and $\pi ^ { \prime }$ and vice versa. The pseudo code for a general ACM propagator of order K is given in Algorithm 2.

## F. Tajima propagator

An alternative to the ACM propagator is the Tajima (TAJ) propagator. Initially used in particle physics,<sup>40</sup> it was rewritten for molecular applications by Monzel et $a l . ^ { 3 9 }$ Here, we present a slightly diferent derivation of the working equations that starts with applying the meanvalue approximations [eqs. (24) and (25)] to eq. (20):

$$
\pi _ { a } \approx a \Delta t \mathbf { f } _ { b } + \Delta t \int _ { 0 } ^ { c } \mathbf { w } _ { \alpha } \pi _ { 0 } \mathrm { d } \alpha + \Delta t \int _ { c } ^ { a } \mathbf { w } _ { \alpha } \pi _ { a } \mathrm { d } \alpha + \pi _ { 0 }\tag{46}
$$

Algorithm 2: General algorithm for the auxiliary coordinates and momenta (ACM) method of order $K .$ See eqs. (14)-(17) for definitions of the variables. a and b are predefined vectors of length K + 1 and $K .$ respectively. In the velocity Verlet variant, $\mathbf { a } = [ 0 . 5 , 0 . 5 ]$ and b = [1.0].
```k = 0; a<sup>′</sup> = 0; b<sup>′</sup> = 0
while k ≤ K do
a = a[k]
π<sub>a</sub>′<sub>+a</sub> = a∆t [f<sub>b</sub>′ + w<sub>b</sub>′ π<sup>′</sup><sub>b</sub>′ ] + π<sub>a</sub>′
$\mathbf { x } _ { a ^ { \prime } + a _ { \begin{array} { c } { \prime } \end{array} } } ^ { \prime } = a \Delta t \left[ \mathbf { M } ^ { - 1 } \pi _ { b ^ { \prime } } ^ { \prime } \right] + \mathbf { x } _ { a ^ { \prime } } ^ { \prime }$
a<sup>′</sup> = a<sup>′</sup> + a
if $k < K$ then
b = b[k]
Calculate f<sup>′</sup><sub>′</sub> and $\mathbf { w } _ { a ^ { \prime } } ^ { \prime }$
$\boldsymbol { \pi } _ { a ^ { \prime } } ^ { \prime } = ( a ^ { \prime } - \tilde { b ^ { \prime } } ) \Delta t { } [ \mathbf { f } _ { a ^ { \prime } } ^ { \prime } + \mathbf { w } _ { a _ { \cdot } ^ { \prime } } ^ { \prime } \boldsymbol { \pi } _ { a ^ { \prime } } ] + \boldsymbol { \pi } _ { b ^ { \prime } } ^ { \prime }$
$\mathbf { x } _ { a ^ { \prime } } = ( a ^ { \prime } - b ^ { \prime } ) \Delta t \left[ \mathbf { M } ^ { - 1 } \pmb { \pi } _ { a ^ { \prime } } \right] + \mathbf { x } _ { b ^ { \prime } }$
Apply s<sup>s</sup>
Calculate $\mathbf { f } _ { a ^ { \prime } } ^ { \prime }$ and $\mathbf { w } _ { a ^ { \prime } } ^ { \prime }$
b<sup>′</sup> = b<sup>′</sup> + b
$\boldsymbol { \pi } _ { b ^ { \prime } } ^ { \prime } = ( b ^ { \prime } - a ^ { \prime } ) \Delta t { } [ \mathbf { f } _ { a ^ { \prime } } ^ { \prime } + \mathbf { w } _ { a _ { \varphi } ^ { \prime } } ^ { \prime } \boldsymbol { \pi } _ { a ^ { \prime } } ] + \boldsymbol { \pi } _ { a ^ { \prime } } ^ { \prime }$
$\mathbf { x } _ { b ^ { \prime } } = ( b ^ { \prime } - a ^ { \prime } ) \Delta t \left[ \mathbf { M } ^ { - 1 } \pmb { \pi } _ { a ^ { \prime } } \right] + \mathbf { x } _ { a ^ { \prime } }$
Calculate $\mathbf { f } _ { b ^ { \prime } }$ and ${ \bf w } _ { b ^ { \prime } }$
end if
k = k + 1
end while
```
Assuming that $c = a / 2$ and that both integrals have the same mean value $\mathbf { w } _ { b }$ , we obtain:

$$
\left[ 1 - \frac { a } { 2 } \Delta t { { \bf w } _ { b } } \right] \pmb { \pi } _ { a } \approx a \Delta t { { \bf f } _ { b } } + \left[ 1 + \frac { a } { 2 } \Delta t { { \bf w } _ { b } } \right] \pmb { \pi } _ { 0 }\tag{47}
$$

Introducing the inverted matrix

$$
\mathbf { v } _ { b } ^ { c } = \left[ \mathbf { 1 } - c \Delta t \mathbf { w } _ { b } \right] ^ { - 1 } ,\tag{48}
$$

we arrive at the working equation for the TAJ propagator,

$$
\boldsymbol { \pi } _ { a } \approx \mathbf { v } _ { b } ^ { a / 2 } \left( a \Delta t \mathbf { f } _ { b } + \left[ \mathbf { 1 } + \frac { a } { 2 } \Delta t \mathbf { w } _ { b } \right] \boldsymbol { \pi } _ { 0 } \right) ,\tag{49}
$$

yielding the algorithm in Algorithm 3. In the weak-field limit [see eq. (28)], we can expand the matrix inversion in a Neumann series:

$$
\mathbf { v } _ { b } ^ { c } = \sum _ { n = 0 } ^ { \infty } \left[ c \Delta t \mathbf { w } _ { b } \right] ^ { n } = \sum _ { n = 0 } ^ { N - 1 } \left[ c \Delta t \mathbf { w } _ { b } \right] ^ { n } + { \mathcal O } \left( \left[ \Delta t \omega _ { b } \right] ^ { N } \right)\tag{50}
$$

In standard applications, we expect this series to converge fast. Using the estimate in eq. (32) with $B = 0 . 1$ and $\Delta t = 1 0$ in atomic units, the error is on the order of \$1 0 ^ { - 8 }$ when using $N = 2$ . Consequently, we can avoid the (comparably) high computational cost of matrix inversions during the simulations.

Algorithm 3: General algorithm for the Tajima (TAJ)   
method of order K. See eqs. (14)-(17) for definitions of   
the variables. a and b are predefined vectors of length   
$K + 1$ and K, respectively. In the velocity Verlet   
variant, $\mathbf { a } = [ 0 . 5 , 0 . 5 ]$ and ${ \bf b } = [ 1 . 0 ]$   
k = 0; a<sup>′</sup> = 0; b<sup>′</sup> = 0   
while k ≤ K do   
a = a[k]   
$\boldsymbol { \pi } _ { a ^ { \prime } + a _ { } } = \mathbf { v } _ { b ^ { \prime } } ^ { a _ { } / 2 } \left( a _ { } \Delta t { } \mathbf { f } _ { b ^ { \prime } } + \left[ \mathbf { 1 } { } + \frac { a _ { } } { 2 } \Delta t { } \mathbf { w } _ { b ^ { \prime } } \right] \boldsymbol { \pi } _ { a ^ { \prime } } \right)$   
$a ^ { \prime } = a ^ { \prime } + a$   
if $k < K$ then   
b = b[k]   
$\begin{array} { r } { \mathbf { x } _ { b ^ { \prime } + b } = b \Delta t \left[ \mathbf { M } ^ { - 1 } \pmb { \pi } _ { a ^ { \prime } } \right] + \mathbf { x } _ { b ^ { \prime } } } \\ { \mathbf { \Lambda } _ { \mathbf { \Lambda } ^ { \prime } } } \end{array}$   
$\boldsymbol { b } ^ { \prime } = \boldsymbol { b } ^ { \prime } + \boldsymbol { b }$   
Calculate $\mathbf { f } _ { b ^ { \prime } }$ and ${ \bf w } _ { b ^ { \prime } }$   
end if   
$k = k + 1$   
end while



---
> 📄 **Página 6**
---

## G. Exponential propagator

A general approach to solving first-order linear diferential equations is the Magnus integrator method. Specifically, we may write

$$
\pmb { \pi } _ { a } = \Delta t \intop _ { \gamma } ^ { a } \exp \left( \mathbf { y } _ { \alpha { } , a _ { } } ^ { } \right) \mathbf { f } _ { \alpha { } } \mathrm { d } \alpha + \exp \left( \mathbf { y } _ { \gamma , a _ { } } ^ { } \right) \pmb { \pi } _ { \gamma }\tag{51}
$$

where ${ \bf y } _ { \alpha , a }$ is the Magnus series,<sup>43</sup>

$$
\begin{array} { l } { { \displaystyle { \bf y } _ { \gamma , a } = \Delta t \int _ { \gamma } \mathrm { d } \alpha { \bf w } _ { \alpha } } } \\ { { \displaystyle \qquad + \frac { 1 } { 2 } ( \Delta t ) ^ { 2 } \int _ { \gamma } \mathrm { d } \alpha \int _ { \mathrm { d } \beta } ^ { \alpha } [ { \bf w } _ { \alpha } , { \bf w } _ { \beta } ] + \cdots . } } \end{array}\tag{52}
$$

From $\mathbf { y } _ { a , a } = 0$ and

$$
\frac { \partial \exp \left( \mathbf { y } _ { \gamma { } , a _ { } } \right) } { \partial a } = \Delta t \mathbf { w } _ { a _ { } } \exp \left( \mathbf { y } _ { \gamma { } , a _ { } } ^ { } \right) ,\tag{53}
$$

it is straightforward to verify that eq. (51) solves eq. (18) and is thus an alternative to eq. (20). Since this holds for any γ, we will set it to zero from now on. Truncating the Magnus series after the first term and applying the meanvalue approximation [eq. (24)], the matrix exponential becomes

$$
\exp \left( \mathbf { y } _ { \alpha { } , a _ { } } ^ { } \right) \approx \exp \left( \left[ a _ { } - \alpha { } \right] \Delta t \mathbf { w } _ { b _ { } } \right) = \mathbf { u } _ { b _ { } } ^ { a _ { } - \alpha { } } ,\tag{54}
$$

where we have introduced the matrix exponential

$$
\mathbf { u } _ { b _ { } } ^ { } = \exp ( \Delta t { } \mathbf { w } _ { b _ { } } )\tag{55}
$$

Algorithm 4: General algorithm for the Exponential   
(EXP) method of order K. See eqs. (14)-(17) for   
definitions of the variables. a and b are predefined   
vectors of length K + 1 and K, respectively. In the   
velocity Verlet variant, $\mathbf { a } = [ 0 . 5 , 0 . 5 ]$ and b = [1.0].   
k = 0; a<sup>′</sup> = 0; b<sup>′</sup> = 0   
while k ≤ K do   
a = a[k]   
$\boldsymbol { \pi } _ { a ^ { \prime } + a _ { } } = a _ { } \Delta t { } \mathbf { u } _ { b ^ { \prime } } ^ { a _ { } / 2 } \mathbf { f } _ { b ^ { \prime } } + \mathbf { u } _ { b ^ { \prime } } ^ { a _ { } } \boldsymbol { \pi } _ { a ^ { \prime } }$   
$a ^ { \prime } = a ^ { \prime } + a$   
if $k < K$ then   
b = b[k]   
$\mathbf { x } _ { b ^ { \prime } + b } = b \Delta t \left[ \mathbf { M } ^ { - 1 } \pmb { \pi } _ { a ^ { \prime } } \right] + \mathbf { x } _ { b ^ { \prime } }$   
$\boldsymbol { b } ^ { \prime } = \boldsymbol { b } ^ { \prime } + \boldsymbol { b }$   
Calculate $\mathbf { f } _ { b ^ { \prime } }$ and ${ \bf w } _ { b ^ { \prime } }$   
end if   
$k = k + 1$   
end while

Equation (51) now becomes:

$$
\pmb { \pi } _ { a } \approx \Delta t \int _ { 0 } ^ { a } \mathbf { u } _ { b } ^ { a - \alpha } \mathrm { d } \alpha \mathbf { f } _ { b } + \mathbf { u } _ { b } ^ { a } \pmb { \pi } _ { 0 }\tag{56}
$$

Approximating the remaining integral via the midpoint rule [eq. (26)], we obtain

$$
\begin{array} { r } { \pmb { \pi } _ { a } \approx a \Delta t \mathbf { u } _ { b } ^ { a / 2 } \mathbf { f } _ { b } + \mathbf { u } _ { b } ^ { a } \pmb { \pi } _ { 0 } } \\ { = \mathbf { u } _ { b } ^ { a / 2 } \left[ a \Delta t \mathbf { f } _ { b } + \mathbf { u } _ { b } ^ { a / 2 } \pmb { \pi } _ { 0 } \right] } \end{array}\tag{57}
$$

as the exponential propagator (EXP) for the nuclear momenta in magnetic fields; see Algorithm 4. The matrix exponential can be expanded as

$$
\begin{array} { l } { { \displaystyle { \bf u } _ { b } ^ { c } = \sum _ { n = 0 } ^ { \infty } \frac { 1 } { n ! } \left[ c \Delta t { \bf w } _ { b } \right] ^ { n } } \ ~ } \\ { { \displaystyle ~ = \sum _ { n = 0 } ^ { N - 1 } \frac { 1 } { n ! } \left[ c \Delta t { \bf w } _ { b } \right] ^ { n } + \mathcal { O } \left( \left[ \Delta t \omega \right] ^ { N } / N ! \right) . } \ ~ } \end{array}\tag{58}
$$

In contrast to the Neumann series, this series converges unconditionally, for all step sizes.

## H. Comparison of the propagators

We close this section by discussing a few properties of the introduced propagators. The results are summarized in Table I. From Algorithms 2–4, we see that the ACM propagator is about three times more expensive than the other schemes, requiring 3K instead of K forces and Berry curvature calculations per step. In addition, it depends on the definition of a parameter (s), which has an influence on the stability of the dynamics. Moreover, unlike the ACM propagator, TAJ and EXP propagators converge to the correct zero-field solution when setting B and therefore $\mathbf { w } _ { b }$ to zero.



---
> 📄 **Página 7**
---

As the correct zero-shielding limit, we define the propagators derived by Spreiter and Walter, which were constructed for the special case where the Berry curvature is zero. While their working equations clearly difer from the ACM propagator, we can compare them to the TAJ and EXP propagators by assuming a single particle with charge $Z _ { 1 }$ and mass $M _ { 1 }$ , experiencing a time-dependent external force f and a magnetic field of strength $B _ { \mathrm { z } }$ in the z-direction. In this particular case, w and thus $\mathbf { u } ^ { a }$ and $\mathbf { v } _ { } ^ { a }$ are constants

$$
{ \bf w } = \left( \begin{array} { l l l } { 0 } & { \omega } & { 0 } \\ { - \omega } & { 0 } & { 0 } \\ { 0 } & { 0 } & { 0 } \end{array} \right) \qquad \omega = \frac { B _ { \mathrm { z } } Z _ { 1 } } { M _ { 1 } } ,\tag{59}
$$

and the velocity Verlet variants of the EXP and TAJ propagator reduce to

$$
\pi _ { 1 } ^ { \mathrm { E X P } } = \frac { \Delta t } { 2 } \left( { \bf u } ^ { 0 . 2 5 } { \bf f } _ { 1 } + { \bf u } ^ { 0 . 7 5 } { \bf f } _ { 0 } \right) + { \bf u } ^ { 1 } \pi _ { 0 } ,\tag{60}
$$

$$
\pi _ { 1 } ^ { \mathrm { T A J } } = \frac { \Delta t } { 2 } \left( \mathbf { v } ^ { 0 . 2 5 } \mathbf { f } _ { 1 } + \mathbf { v } ^ { 0 . 2 5 } \left[ \mathbf { 1 } + \frac { \Delta t } { 4 } \mathbf { w } \right] \mathbf { v } ^ { 0 . 2 5 } \mathbf { f } _ { 0 } \right)
$$

$$
+ \mathbf { v } ^ { 0 . 2 5 } \left[ \mathbf { 1 } + \frac { \Delta t } { 4 } \mathbf { w } \right] \mathbf { v } ^ { 0 . 2 5 } \left[ \mathbf { 1 } + \frac { \Delta t } { 4 } \mathbf { w } \right] \pi _ { 0 } ,\tag{61}
$$

respectively. Expanding $\mathbf { u } ^ { a }$ and $\mathbf { v } _ { } ^ { a }$ up to second order

$$
\mathbf { u } ^ { a } = \mathbf { 1 } + a \Delta t \mathbf { w } + \frac { 1 } { 2 } a ^ { 2 } ( \Delta t ) ^ { 2 } \mathbf { w } ^ { 2 } + \mathcal { O } \left( [ \Delta t ] ^ { 3 } \right)\tag{62}
$$

$$
\mathbf { v } ^ { a } = \mathbf { 1 } + a \Delta t \mathbf { w } + a ^ { 2 } ( \Delta t ) ^ { 2 } \mathbf { w } ^ { 2 } + \mathcal { O } \left( [ \Delta t ] ^ { 3 } \right)\tag{63}
$$

and using the Taylor expansion of the forces in $\mathrm { y } -$ direction

$$
\mathrm { f _ { 1 } ^ { y } } = \mathrm { f _ { 0 } ^ { y } } + \Delta t \frac { d \mathrm { f _ { 0 } ^ { y } } } { d t } + \mathcal { O } \left( [ \Delta t ] ^ { 2 } \right) ,\tag{64}
$$

we obtain, for both EXP and TAJ, an expression that is identical to those obtained by Spreiter and Walter via inversion [see eq. (16) in ref. 14] and via Taylor expansion [see eq. (39) in ref. 14]:

$$
\begin{array} { l } { { \displaystyle \pi _ { 1 } ^ { \mathrm { x } } = \pi _ { 0 } ^ { \mathrm { x } } + \frac { \Delta t } { 2 } \left[ \mathrm { f _ { 0 } ^ { x } } + \mathrm { f _ { 1 } ^ { x } } + 2 \omega \pi _ { 0 } ^ { \mathrm { y } } \right] } } \\ { { \displaystyle \qquad + \frac { 1 } { 4 } \left( \Delta t \right) ^ { 2 } \left[ 2 \omega \mathrm { f _ { 0 } ^ { y } } - 2 \omega ^ { 2 } \pi _ { 0 } ^ { \mathrm { x } } \right] + \mathcal { O } \left( [ \Delta t ] ^ { 3 } \right) } } \end{array}\tag{65}
$$

Their diference, however, becomes obvious when additionally setting the forces in eqs. (60) and (61) to zero:

$$
\pi _ { 1 } ^ { \mathrm { E X P } } = \mathbf { u } ^ { 1 } \pi _ { 0 }\tag{66}
$$

$$
\pi _ { 1 } ^ { \mathrm { T A J } } = \mathbf { v } ^ { 0 . 2 5 } \left[ \mathbf { 1 } + \frac { \Delta t } { 4 } \mathbf { w } \right] \mathbf { v } ^ { 0 . 2 5 } \left[ \mathbf { 1 } + \frac { \Delta t } { 4 } \mathbf { w } \right] \pi _ { 0 }\tag{67}
$$

In this cyclotron limit, the EXP propagator collapses to the exact result for the cyclotron motion of a single, charged particle

$$
\pmb { \pi } _ { 1 } ^ { \mathrm { E X P } } = \left( \begin{array} { c c c } { \cos \left( \Delta t \omega \right) } & { \sin \left( \Delta t \omega \right) } & { 0 } \\ { - \sin \left( \Delta t \omega \right) } & { \cos \left( \Delta t \omega \right) } & { 0 } \\ { 0 } & { 0 } & { 0 } \end{array} \right) \pmb { \pi } _ { 0 } ,\tag{68}
$$

TABLE I: Comparison of the auxiliary coordinates and momenta (ACM), Tajima (TAJ), and exponential (EXP) propagator.
<table><tr><td>Criterion</td><td>ACM TAJ EXP</td></tr><tr><td>Forces calculations per step</td><td>3K K K</td></tr><tr><td>Parameter-free? Correct zero-field limit?</td><td>No Yes Yes Yes Yes</td></tr><tr><td>Correct zero-shielding,</td><td>No</td></tr><tr><td>velocity Verlet limit?</td><td>No Yes Yes</td></tr><tr><td>Exact cyclotron limit?</td><td>No No Yes</td></tr></table>

while TAJ introduces an error at the order of $\mathcal { O } ( \left[ \Delta t { } \omega _ { } \right] { } ^ { 3 } )$ . For the previously mentioned estimate [see eq. (32)] with $B = 0 . 1$ and $\Delta t = 1 0$ , this results in an error at the order of \$1 0 ^ { - 1 2 }$ (all given in atomic units). Thus, in practice EXP and TAJ trajectories and their computational cost will be very similar.

## III. COMPUTATIONAL DETAILS

## A. Diatomic model system

To conduct a study of the performance of the previously discussed propagators, we carry out simulations of a diatomic model system perpendicular to the magnetic field. It has been shown that, in this particular case, the Berry curvature depends solely on the Berry charges $Q _ { I J } ( { \bf R } , { \bf B } )$ and Berry charge fluctuations $P _ { I J } ( { \bf R } , { \bf B } )$ as well as the orientation of the molecule relative to the field vector:<sup>30,33</sup>

$$
\begin{array} { r l r } {  { \Omega _ { I J } ( { \bf R } , { \bf B } ) = - Q _ { I J } ( { \bf R } , { \bf B } ) { \tilde { \bf B } } } } \\ & { } & { - P _ { I J } ( { \bf R } , { \bf B } ) [ { \tilde { \bf B } } { \bar { \bf R } } _ { I J } { \bar { \bf R } } _ { I J } ^ { \mathrm { T } } - { \bar { \bf R } } _ { I J } { \bar { \bf R } } _ { I J } ^ { \mathrm { T } } { \tilde { \bf B } } ] , } \end{array}\tag{69}
$$

where $\bar { \mathbf { R } } _ { I J }$ is the normalized interatomic distance vector:

$$
\begin{array} { r } { \bar { \bf R } _ { I J } = d _ { I J } ^ { - 1 } \left[ { \bf R } _ { J } - { \bf R } _ { I } \right] \qquad d _ { I J } = | { \bf R } _ { J } - { \bf R } _ { I } | } \end{array}\tag{70}
$$

Our model system has been designed to reproduce the properties of HeH<sup>+</sup> at field strength 0.1 B<sub>0</sub>, with energies $E ( d _ { \mathrm { H e H } } )$ , Berry charges $Q _ { I J } ( d _ { \mathrm { H e H } } )$ , and Berry charge fluctuations $P _ { I J } ( d _ { \mathrm { H e H } } )$ obtained by spline fitting of Hartree–Fock $( \mathrm { H F ) / l u { \mathrm { - } } a u g { \mathrm { - } } c c { \mathrm { - } } p V T \mathrm { Z } ^ { 4 5 { \mathrm { - } } 4 7 } }$ results for diferent bond lengths $( d _ { \mathrm { H e H } } )$ at this field strength. The prefix $\mathrm { ^ { 6 6 } l u - } ^ { \mathrm { 5 9 } }$ indicates the use of an uncontracted London orbital basis set, as suggested in ref. 48. All calculations were performed with the London<sup>49</sup> program package. The resulting bond-length dependence of the energy and charges is shown in Fig. 1. We note that $\mathrm { H e H ^ { + } }$ dissociates into He with efective charge $Z _ { \mathrm { H e } } + Q _ { \mathrm { H e H e } } = 0$ and a proton $\mathrm { H ^ { + } }$ with efective charge $Z _ { \mathrm { H } } + Q _ { \mathrm { H H } } = 1$ . In the bonding region, both nuclear charges are partially screened by the electrons.

Note that, in our calculations, we neglect the magneticfield dependence of the electronic energy itself $E ( \bar { d } _ { \mathrm { H e H } } )$ , of the Berry charges, $Q _ { I J } ( d _ { \mathrm { H e H } } )$ , and of the Berry fluctuations $P _ { I J } ( d _ { \mathrm { H e H } } )$ . The magnetic field therefore enters the calculations only through the explicit field-dependence of the model Berry curvature—that ${ \mathrm { i s } } ,$ by the dependence on B<sup>˜</sup> in eq. (69). This approach allows for a more systematic study of the propagators, since only the velocity-dependent forces increase linearly with B, while the potential-energy surface and the electronic structure remain unafected. Because of its overall charge, small mass, and significant geometry dependence of the screening [see Fig. 1(b)], the $\mathrm { H e H ^ { + } }$ model system can be regarded as an extreme case, featuring (comparably) large cyclotron frequencies (ω).



---
> 📄 **Página 8**
---

![](IMG/bad91ad5055096fe596939366e22fc665f0bea9b18fdcfa11737ab7fa495afac.jpg)

![](IMG/b36ebf1257a3a2e74c06bc5ab1f9958435f559c95409cae732092263a8cf3425.jpg)  
FIG. 1: Bond-length $\left( d _ { \mathrm { H e H } } \right)$ dependent energies (a) and charges (b) derived from the Berry curvature of $\mathrm { H e H ^ { + } }$ at the HF/lu-aug-cc-pVTZ level of theory perpendicular to a field of $\dot { B } = 0 . 1 \mathrm { B } _ { 0 }$ . We consistently use atomic units.

## B. Molecular simulations

All NVE simulations (constant number of particles, volume, and energy) were conducted in the xy-plane with the magnetic field aligned along the z-axis. Each simulation began at the equilibrium geometry, with random initial momenta. We investigated the ACM propagator (Algorithm 2), the TAJ propagator (Algorithm 3), and the exponential operator (Algorithm 4) at three diferent orders $K \colon$ the velocity-Verlet (VV) scheme<sup>10,11</sup> with $K = 1$ , the OM scheme of Omelyan et $a l . ^ { 1 2 }$ with $K = 4$ and the RK4 scheme $\mathrm { ( S _ { 6 } / O 4 }$ in ref. 13) with $K = 6$ . The corresponding factors a and b are given in Tab. II.

Each trajectory was simulated for 24 ps using an efective time step $( \Delta t / K )$ of 0.1 fs, storing energies, geometries, and momenta every 2.4 fs. For the ACM propagator, we used an optimized coupling constant $s = 0 . 0 1 3$ Where N is not given, we used the standard matrixinversion and exponential algorithms of python3.6 to calculate v and u in the TAJ and $\mathrm { E X P }$ propagators, respectively, and the truncated series of eqs. (50) and (58) otherwise. Estimating that $\Delta t \omega = 4 . 5 \times 1 0 ^ { - 4 } B$ , we apply a magnetic-field range of \$1 0 ^ { - 2 } – 1 0 ^ { 3 }$ in units of $B _ { 0 }$ to ensure that the weak-field condition in eq. (31) holds for all simulations.

We use the standard deviation of the total energy $\left( \varepsilon _ { \mathrm { t o t } } \right)$ as a criterion for the stability of the dynamics. In addition, vibrational spectra<sup>8,29</sup> and the center-of-mass motion are used to compare trajectories of the diferent propagators.

TABLE II: Coeficients a and b for the diferent integrators of order K used in this work.
<table><tr><td colspan="3"> $\overline { { \mathrm { V V } \left( K = 1 \right) } }$   $\begin{array} { r l } { a _ { 0 } = } & { { } \ 0 . 5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 } \end{array}$   $\left| b _ { 0 } = \right.$ </td></tr><tr><td></td><td> $\begin{array} { r l } { a _ { 1 } = } & { { } 0 . 5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 } \end{array}$   $\overline { { \mathrm { O M } \left( K = 4 \right) } }$ </td><td>1.0000000000000000 b0 = 0.7123418310626054</td></tr><tr><td>a0 =</td><td> \$0 . 1 7 8 6 1 7 8 9 5 8 4 4 8 0 9 1$   $a _ { 1 } = - 0 . 0 6 6 2 6 4 5 8 2 6 6 9 8 1 8 5$ </td><td> $b _ { 1 } = - 0 . 2 1 2 3 4 1 8 3 1 0 6 2 6 0 5 4$ </td></tr><tr><td>a2 =</td><td> \$0 . 7 7 5 2 9 3 3 7 3 6 5 0 0 1 8 7$ </td><td> $b _ { 2 } = - 0 . 2 1 2 3 4 1 8 3 1 0 6 2 6 0 5 4$   $\begin{array} { r l } { b _ { 3 } = } & { { } 0 . 7 1 2 3 4 1 8 3 1 0 6 2 6 0 5 4 } \end{array}$ </td></tr><tr><td></td><td> $a _ { 3 } = - 0 . 0 6 6 2 6 4 5 8 2 6 6 9 8 1 8 5$   $\begin{array} { r l } { a _ { 4 } = } & { { } 0 . 1 7 8 6 1 7 8 9 5 8 4 4 8 0 9 1 } \end{array}$ </td><td></td></tr><tr><td></td><td colspan="2">RK4 (K = 6)</td></tr><tr><td>a0 =</td><td>0.0792036964311957|b0= 0.2095151066133620</td><td></td></tr><tr><td></td><td> $\begin{array} { r l } { a _ { 1 } = } & { { } 0 . 3 5 3 1 7 2 9 0 6 0 4 9 7 7 4 0 | } \end{array}$ </td><td> $b _ { 1 } = - 0 . 1 4 3 8 5 1 7 7 3 1 7 9 8 1 8 0$ </td></tr><tr><td></td><td> $a _ { 2 } = - 0 . 0 4 2 0 6 5 0 8 0 3 5 7 7 1 9 5 \mid$ </td><td> $\begin{array} { r l } { b _ { 2 } = } & { { } 0 . 4 3 4 3 3 6 6 6 6 5 6 6 4 5 6 0 } \end{array}$ </td></tr><tr><td></td><td> $\begin{array} { r l } { a _ { 3 } = } & { { } 0 . 2 1 9 3 7 6 9 5 5 7 5 3 4 9 9 6 } \end{array}$ </td><td> $\begin{array} { r l } { b _ { 3 } = } & { { } 0 . 4 3 4 3 3 6 6 6 5 6 6 4 5 6 0 } \end{array}$ </td></tr><tr><td></td><td> $a _ { 4 } = - 0 . 0 4 2 0 6 5 0 8 0 3 5 7 7 1 9 5$ </td><td> $b _ { 4 } = - 0 . 1 4 3 8 5 1 7 7 3 1 7 9 8 1 8 0$ </td></tr><tr><td></td><td> $\begin{array} { r l } { a _ { 5 } = } & { { } 0 . 3 5 3 1 7 2 9 0 6 0 4 9 7 7 4 0 } \end{array}$ </td><td> $\begin{array} { r l } { b _ { 5 } = } & { { } 0 . 2 0 9 5 1 5 1 0 6 6 1 3 3 6 2 0 } \end{array}$ </td></tr><tr><td></td><td> $\begin{array} { r l } { a _ { 6 } = } & { { } 0 . 0 7 9 2 0 3 6 9 6 4 3 1 1 9 5 7 } \end{array}$ </td><td></td></tr></table>



---
> 📄 **Página 9**
---

![](IMG/cf81ea32c75136fc17b9154ded5e5424d4802556a99deb5b4a798db17dbd3420.jpg)  
FIG. 2: Standard deviation of the total energy $\left( \varepsilon _ { \mathrm { t o t } } \right)$ during simulations of the $\mathrm { H e H ^ { + } }$ model system using diferent magnetic field strengths and propagators with $K = 1$ (velocity Verlet): Auxiliary coordinates and momenta (ACM), Tajima (TAJ), and exponential (EXP) propagator.

## IV. RESULTS AND DISCUSSION

In Fig. 2, we have plotted $\varepsilon _ { \mathrm { t o t } }$ for $\mathrm { H e H ^ { + } }$ as a function of field strength B for the ACM, TAJ, and EXP propagators with $K = 1$ . The results for $K = 4$ and $K = 6$ are very similar and therefore not included in the figure.

In general, all three propagators become less stable with increasing field strength—in particular the ACM propagator, for which the simulation at \$1 0 ^ { 3 } \mathrm { B _ { 0 } }$ becomes unstable. At this high field strength (characteristic of neutron stars rather than white dwarfs), a reoptimization of the coupling-strength parameter s may be required. In agreement with a previous comparison of the ACM and TAJ propagators,<sup>39</sup> we note that the ACM propagator performs less well than the TAJ and EXP propagators. Since, in addition, the TAJ and EXP propagators are parameter-free and since they require only one rather than three force and Berry-curvature calculations per step, we conclude that the the TAJ and EXP propagators are to be preferred over the ACM propagator.

While the EXP and TAJ propagators are indistinguishable at low field strengths, the EXP propagator becomes marginally more stable for $\begin{array} { r } { B > 1 0 \mathrm { B _ { 0 } } . } \end{array}$ as the cyclotronic center-of-mass motion of the charged HeH<sup>+</sup> system begins to dominate the trajectories. However, even at \$1 0 \mathrm { B } _ { 0 }$ , the center-of-mass motions and the vibrational spectra of the two propagators are still indistinguishable and in fact identical to those obtained with the ACM propagator; see Fig. 3. In line with previous studies on diatomics,<sup>29,39</sup> the peaks in the vibrational spectrum of HeH<sup>+</sup> (Fig. 3b) correspond to the cyclotronic center-ofmass motion $( \sim 3 0 \mathrm { c m } ^ { - 1 }$ , also visible in Fig. 3a), rotation $( \sim 3 7 0 \mathrm { c m } ^ { - 1 } )$ , and vibration $( \sim 3 3 5 0 \mathrm { c m } ^ { - 1 } )$ , and feature splitting patterns that arise from the couplings between the diferent modes.

Since the EXP propagator is the most stable propagator, we restrict our attention to this propagator when investigating dependence on the propagator order K and on the truncation level N in the exponential series; see $\mathrm { F i g . 4 ( a ) }$ and (b), respectively. We expect the TAJ propagator to show a similar behaviour, while an investigation of the influence of K on the ACM propagator can be found in ref. 29.

At low field strengths, the higher-order schemes $( \mathrm { i . e . } ,$ OM with $K = 4$ and RK4 with $K \ : = \ : 6 )$ improve the stability of the EXP propagator by up to two orders of magnitude; see Fig. 4. These higher-order schemes therefore allow for a significantly larger efective time step $\Delta t / K$ (constant in Fig. 4), reducing the computational cost of the dynamics. Perhaps surprisingly, the OM and RK4 schemes become less stable than the lower-order VV scheme as the velocity-dependent forces become dominant in the Landau regime (beyond \$1 0 \mathrm { B } _ { 0 } )$ . This might be due to the fact that the coeficients a and b (see Algorithm 4) were not optimized for such propagations.

Simulations with a truncated exponential series at $N = 2$ in eq. (58) reproduce the results obtained with the exact matrix exponential for field strengths up 10 B<sub>0</sub>; see Fig. 4. Since calculating a matrix exponential is (comparably) expensive, replacing it with a series will reduce the computation time. For $N = 2$ at higher field strengths, the truncation error exceeds $\mathcal { O } \left( [ \omega \Delta t ] ^ { 2 } \right) = 1 0 ^ { - 5 }$ , giving   unstable dynamics. This indicates that N must be chosen with care.

## V. CONCLUSION AND OUTLOOK

In this work, we have studied three propagators for molecular dynamics in a magnetic field—namely, the auxiliary-coordinates-and-momenta (ACM) propagator, the Tajima (TAJ) propagator, and the new exponential (EXP) propagator, testing their performance using simulations of a HeH<sup>+</sup> model system at diferent field strengths $( 1 0 ^ { - 2 } - 1 0 ^ { 3 } \mathrm { B } _ { 0 } )$ .

The EXP propagator, which was derived from a truncated Magnus expansion, correctly reduces to the standard velocity Verlet propagator in the zero-field limit, the propagators of Spreiter and Walter<sup>14</sup>, neglecting electron shielding, and the cyclotronic motion of a charged particle. Since it also performed best in our model simulations and showed the best stability, especially at higher field strengths, we recommend the EXP propagator for simulations of molecules in a magnetic field. However, the TAJ propagator delivers identical results at field strengths $\leq 1 \mathrm { B } _ { 0 }$ and the more expensive ACM propagator might be useful for cases where the energy and/or the electron shielding depend on the nuclear momenta.

In the study of molecules in strong magnetic fields, we are usually interested in field strengths below 1 B<sub>0</sub> and apply time steps of $\Delta t = 0 . 1$ fs to resolve the molecular vibrations. In practice, these time steps are small enough to resolve the cyclotronic motion (weak field limit), while, additionally, allowing for the use of higher-order schemes and truncation of the exponential series to reduce the computational cost of the EXP propagator.

(a)  


---
> 📄 **Página 10**
---

![](IMG/6c757e0410a8008e871761c232613a0685f423ffce9378785d885b518922d959.jpg)  
(b)

![](IMG/dd6a720cc6fae41981fc45769f50fb0ab255c7ac7ea3571f12075ba5e8f9a20f.jpg)  
FIG. 3: Center-of-mass motion (a) and vibrational spectra of He (b) obtained from the simulations of the HeH<sup>+</sup> model system at $B = 1 0 \mathrm { B _ { 0 } }$ using diferent propagators with $K = 1$ (Velocity Verlet): Auxiliary coordinates and momenta (ACM), Tajima (TAJ), and exponential (EXP) propagator.

(a)  
![](IMG/b53253e7df4c00274aa614466cc7418c2991a786dcf02992c5230fd647ae1064.jpg)

(b)  
![](IMG/2f592e84e748fed52ff31b82d3b1c51d1c74703f6a7cedad0236edf43288a7f0.jpg)  
FIG. 4: Influence of the order of the EXP propagator $( K , \mathrm { a } )$ and the truncation of the exponential series $( N , \mathrm { b } )$ on the standard deviation of the total energy $\left( \varepsilon _ { \mathrm { t o t } } \right)$ during simulations of the HeH<sup>+</sup> model system using diferent magnetic field strengths. The reference (exact exponential with $K = 1 )$ is shown as a dashed black line in both plots.



---
> 📄 **Página 11**
---

## ACKNOWLEDGEMENTS

We thank Tanner Culpitt for helpful discussions.

## DISCLOSURE STATEMENT

No potential conflict of interest was reported by the author(s).

## FUNDING

This work was supported by the Research Council of Norway through “Magnetic Chemistry” Grant No. 287950 and CoE Hylleraas Centre for Quantum Molecular Sciences Grant No. 262695. The work also received support from the UNINETT Sigma2, the National Infrastructure for High Performance Computing and Data Storage, through a grant of computer time (Grant No. NN4654K).

## REFERENCES

<sup>1</sup>J. B. Gibson, A. N. Goland, M. Milgram, and G. H. Vineyard, Phys. Rev. 120, 1229 (1960).

<sup>2</sup>A. Rahman, Phys. Rev. A 136, 405 (1964).

<sup>3</sup>C. Chipot and A. Pohorille, Free Energy Calculations (Springer-Verlag, Berlin, Heidelberg, 2007).

<sup>4</sup>L. P. Wang, A. Titov, R. McGibbon, F. Liu, V. S. Pande, and T. J. Mart´ınez, Nat. Chem. 6, 1044 (2014).

<sup>5</sup>S. Grimme, J. Chem. Theory Comput. 15, 2847 (2019).

<sup>6</sup>R. P. Futrelle and D. J. McGinty, Chem. Phys. Lett. 12, 285 (1971).

<sup>7</sup>M. P. Gaigeot, M. Martinez, and R. Vuilleumier, Mol. Phys. 105, 2857 (2007).

<sup>8</sup>M. Thomas, M. Brehm, R. Fligg, P. V¨ohringer, and B. Kirchner, Phys. Chem. Chem. Phys. 15, 6608 (2013).

<sup>9</sup>M. Thomas and B. Kirchner, J. Phys. Chem. Lett. 7, 509 (2016). <sup>10</sup>L. Verlet, Phys. Rev. 159, 98 (1967).

<sup>11</sup>W. C. Swope, H. C. Andersen, P. H. Berens, and K. R. Wilson, J. Chem. Phys. 76, 637 (1982).

<sup>12</sup>I. P. Omelyan, I. M. Mryglod, and R. Folk, Comput. Phys. Commun. 151, 272 (2003).

<sup>13</sup>S. Blanes and P. C. Moan, J. Comput. Appl. Math. 142, 313 (2002).

<sup>14</sup>Q. Spreiter and M. Walter, J. Comput. Phys. 152, 102 (1999).

<sup>15</sup>E. della Valle, P. Marracino, S. Setti, R. Cadossi, M. Liberti, and F. Apollonio, in XXXIInd Gen. Assem. Sci. Symp. Int. Union Radio Sci. (URSI GASS) (2017) pp. 1–4.

<sup>16</sup>K. Khajeh, H. Aminfar, Y. Masuda, and M. Mohammadpourfard, J. Mol. Model. 26, 106 (2020).

<sup>17</sup>M. S. Al-Haik and M. Y. Hussaini, Mol. Simul. 32, 601 (2006).

<sup>18</sup>K. T. Chang and C. I. Weng, J. Appl. Phys. 100, 043917 (2006).

<sup>19</sup>A. Daneshvar, M. Moosavi, and H. Sabzyan, Phys. Chem. Chem. Phys. 22, 13070 (2020).

<sup>20</sup>T. Detmer, P. Schmelcher, F. K. Diakonos, and L. S. Cederbaum, Phys. Rev. A 56, 1825 (1997).

<sup>21</sup>T. Detmer, P. Schmelcher, and L. S. Cederbaum, Phys. Rev. A 57, 1767 (1998).

<sup>22</sup>E. I. Tellgren, S. S. Reine, and T. Helgaker, Phys. Chem. Chem. Phys. 14, 9492 (2012).

<sup>23</sup>K. K. Lange, E. I. Tellgren, M. R. Hofmann, and T. Helgaker, Science 337, 327 (2012).

<sup>24</sup>E. I. Tellgren, A. M. Teale, J. W. Furness, K. K. Lange, U. Ekstr¨om, and T. Helgaker, J. Chem. Phys. 140, 034101 (2014).

<sup>25</sup>S. Stopkowicz, J. Gauss, K. K. Lange, E. I. Tellgren, and T. Helgaker, J. Chem. Phys. 143, 074110 (2015).

<sup>26</sup>J. Austad, A. Borgoo, E. I. Tellgren, and T. Helgaker, Phys. Chem. Chem. Phys. 22, 23502 (2020).

<sup>27</sup>P. Schmelcher, L. S. Cederbaum, and H. D. Meyer, Phys. Rev. A 38, 6066 (1988).

<sup>28</sup>D. Ceresoli, R. Marchetti, and E. Tosatti, Phys. Rev. B 75, 161101 (2007).

<sup>29</sup>L. D. M. Peters, T. Culpitt, L. Monzel, E. I. Tellgren, and T. Helgaker, J. Chem. Phys. 155, 024105 (2021).

<sup>30</sup>T. Culpitt, L. D. M. Peters, E. I. Tellgren, and T. Helgaker, J. Chem. Phys. 155, 024104 (2021).

<sup>31</sup>T. Culpitt, L. D. M. Peters, E. I. Tellgren, and T. Helgaker, J. Chem. Phys. 156, 044121 (2022).

<sup>32</sup>L. D. M. Peters, T. Culpitt, E. I. Tellgren, and T. Helgaker, J. Chem. Phys 157, 134108 (2022).

<sup>33</sup>L. D. M. Peters, T. Culpitt, E. I. Tellgren, and T. Helgaker, J. Chem. Theory Comput. 19, 1231 (2023).

<sup>34</sup>T. Culpitt, L. D. M. Peters, E. I. Tellgren, and T. Helgaker, J. Chem. Phys. 158, 114115 (2023).

<sup>35</sup>E. I. Tellgren, T. Culpitt, L. D. M. Peters, and T. Helgaker, J. Chem. Phys. 158, 124124 (2023).

<sup>36</sup>P. Schmelcher and L. S. Cederbaum, Phys. Rev. A 40, 3515 (1989).

<sup>37</sup>P. Schmelcher and L. S. Cederbaum, Int. J. Quantum Chem. 64, 501 (1997).

<sup>38</sup>M. Tao, Phys. Rev. E 94, 043303 (2016).

<sup>39</sup>L. Monzel, A. Pausch, L. D. M. Peters, E. I. Tellgren, T. Helgaker, and W. Klopper, J. Chem. Phys. 157, 054106 (2022).

<sup>40</sup>T. Tajima, Computational Plasma Physics: With Applications to Fusion and Astrophysics (CRC Press, 2018).

<sup>41</sup>A. G´omez Pueyo, M. A. Marques, A. Rubio, and A. Castro, J. Chem. Theory Comput. 14, 3040 (2018).

<sup>42</sup>M. Barbatti, G. Granucci, M. Persico, M. Ruckenbauer, M. Vazdar, M. Eckert-Maksi´c, and H. Lischka, J. Photochem. Photobiol. A Chem. 190, 228 (2007).

<sup>43</sup>W. Magnus, Commun. Pure Appl. Math. 7, 649 (1954).

<sup>44</sup>S. Blanes, F. Casas, J. A. Oteo, and J. Ros, Phys. Rep. 470, 151 (2009).

<sup>45</sup>T. H. Dunning, J. Chem. Phys. 90, 1007 (1989).

<sup>46</sup>R. A. Kendall, T. H. Dunning, and R. J. Harrison, J. Chem. Phys 96, 6796 (1992).

<sup>47</sup>D. E. Woon and T. H. Dunning, J. Chem. Phys. 100, 2975 (1994).

<sup>48</sup>E. I. Tellgren, A. Soncini, and T. Helgaker, J. Chem. Phys. 129, 154114 (2008).

<sup>49</sup>“LONDON, a quantum-chemistry program for plane-wave/GTO hybrid basis sets and finite magnetic field calculations. By E. Tellgren (primary author), T. Helgaker, A. Soncini, K. K. Lange, A. M. Teale, U. Ekstr¨om, S. Stopkowicz, J. H. Austad, and S. Sen.”.