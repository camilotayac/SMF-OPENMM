---
pdf_source: 'boris-integrators-comparison-2014.pdf'
converted_at: '2026-12-24T13:45:35.209300'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 157.37
---



---
> 📄 **Página 1**
---

# Comparison of Integrators for Electromagnetic Particle in Cell Methods: Algorithms and Applications

arXiv:1411.0816v1 [math.NA] 4 Nov 2014

Frederik Riedel<sup>†</sup>

J¨urgen Geiser<sup>∗</sup>

November 27, 2024

## Abstract

In this paper, we present diferent types of integrators for electromagnetic particle-in-cell (PIC) methods. While the integrator is an important tool of the PIC methods, it is necessary to characterize the diferent conservation approaches of the integrators, e.g. symplecticity, energy- or charge-conservation. We discuss the diferent principles, e.g. composition, filtering, explicit and implicit ideas.

While, particle in cell methods are well-studied, the combination between the diferent parts, i.e. pusher, solver and approximations are hardly to analyze. we concentrate on choosing the optimal pusher component, with respect to conservation and convergence behavior.

We discuss oscillations of the pusher component, strong external magnetic fields and optimal conservation of energy and momentum.

The algorithmic ideas are discussed and numerical experiments compare the exactness of the diferent schemes.

An outlook to overcome the diferent error components is discussed in the future works.

Keywords: integrators, explicit and implicit methods, conservation of momentum, conservation of energy, Particle-in-Cell scheme.

AMS subject classifications. 35K25, 35K20, 74S10, 70G65.

## 1 Introduction

We motivate our studies on simulations of an electro-magnetic Particle-in-Cell (EMPIC) method and an optimal combination of the diferent components. PIC methods are an important tool to understand the plasma dynamics through solution of the electrostatic and electro-magnetic equations, see the classical introduction in [1] and [4]. While PIC is extremely application driven, the standard schemes as discussed in [4] has to be adapted for the diferent problem, e.g. strong external magnetic field, see [8] and [9], electro-static or electromagnetic applications, see [6] and [2].

<sup>∗</sup>Ruhr University of Bochum, Department of Electrical Engineering and Information Technology, Universit¨atsstr. 150, D-44801 Bochum, Germany, E-mail: juergen.geiser@ruhr-unibochum.de

<sup>†</sup>Ruhr University of Bochum, Department of Physics, Universit¨atsstr. 150, D-44780 Bochum, Germany, E-mail: frederik.riedel@ruhr-uni-bochum.de



---
> 📄 **Página 2**
---



---
> 📄 **Página 3**
---

2 MATHEMATICAL MODEL

Further the diferent numerical ideas to solve the time-dependencies, e.g. explicit or implicit schemes, has an extremely influence to the numerical stability of the PIC codes. For example, an explicit solver with integration time step ∆t had to satisfy $\omega _ { P e } \Delta t < 2$ , where $\omega _ { P e }$ is the electron plasma frequency, see [4] or the Courant-Friedlich-Levy condition $\begin{array} { r } { c \leq \frac { \Delta x } { \Delta t } } \end{array}$ , where c is the wave phase velocity. Further the grid solver has to satisfy the electron Debye length $\Delta x \le \xi \lambda _ { D e }$ where $\lambda _ { D e }$ is the Debye length and ξ is a constant of order 1.

In the following three parts of the PIC scheme are involved and given as:

• Pusher (scheme to solve the mesh-free equation of motions).

• Solver (scheme to solve the mesh-based potential equations).

• Interpolation (Approximation schemes to couple the mesh-free parameters with the mesh parameters)

All three parts are important and we have to deal with their numerical error to reduce the full error of the PIC approximation. Second, the physical constraints, as conservation of mass, momentum and energy are important to the physical experiments and should be conserved by the underlying schemes.

We concentrate on improving the pusher part (time-integrator) to reduce the errors of the particle tracking and to optimize the computational amount.

The present paper is organized as follows. In Section 2, we discuss the mathematical model. The diferent time-integrator methods are presented in Section 3. In Section 4, we present the numerical approaches of the electrostatic model and in Section 5 we discuss the benefits of improved integrators to the electro-magnetic model. The conclusions are given in Section 6.

## 2 Mathematical Model

In the following, we present the two models, which are numerically analyzed in the experiments with diferent time-integrator methods.

## 2.1 Electro-Static Model

For the electro-static model, we deal with the following equations.

The equations of motions (microscopic scales) are given for the electro-static Model as:

$$
\begin{array} { r c l } { \displaystyle { \boldsymbol { x } } ^ { \prime } } & { \displaystyle = } & { \displaystyle \frac { d { \boldsymbol { x } } } { d t } = \boldsymbol { v } , } \end{array}\tag{1}
$$

$$
\begin{array} { r l r } { v ^ { \prime } } & { { } = } & { \frac { q } { m } E , } \end{array}\tag{2}
$$

2 MATHEMATICAL MODEL

where x, v is the position and velocity of a particle, q is the charge and m is the mass of the particle.

Further we have the additional electro-static equations which are solved on the grid (macroscopic scales)

$$
\nabla \cdot \mathbf { \nabla } E = { \frac { \rho } { \epsilon _ { 0 } } } ,\tag{3}
$$

$$
\begin{array} { r } { { \pmb { E } } = - \nabla \phi , } \end{array}\tag{4}
$$

where $E$ is the electric potential and E is the electric field, which are given self-consistent, see [4].

While the microscopic scales are solved with ODE solvers, and spatial meshfree methods.

The idea of the electrostatic PIC is instead of calculating the equation of motion for each charged particle, one can solve it for so called ”super particles”, representing thousands of real particles.

Further the solvers for the Poisson equations are based on a grid. For such equations we have also very fast grid based solvers, e.g. iterative schemes as ILU or SuperLU.

To connect the particles, which are moving grid-less to a grid and vice versa. We have to define an interpolation, between the particles and the grids.

We have to define a interpolation function $S ( x _ { i } - X _ { j } )$ where $X _ { j }$ is the gridpoint and $x _ { i }$ the position of the super-particle i.

With this interpolation function the weighting of the particle charge $q _ { i }$ of the particle i at the the position $x _ { i }$ to the grid-point $j$ gives the particle charge density at this grid point $\rho _ { j }$

$$
\rho _ { j } \quad = \quad { \mit \Delta } x ^ { - 1 } \sum _ { i = 1 } ^ { N } q _ { i } S ( x _ { i } - X _ { j } ) .\tag{5}
$$

With the cell size $\Delta x$ and N the number of particles. Further the time-steps have to resolve the Langmuir wave propagation and the cell size have to resolve the electron Debye-length.

## 2.2 Electro-Magnetic Model

For the electro-magnetic model, we deal with the following equations. The equations of motions (microscopic scale) are given as:

$$
\begin{array} { r c l } { \displaystyle { \boldsymbol { x } } ^ { \prime } } & { \displaystyle = } & { \displaystyle \frac { d { \boldsymbol { x } } } { d t } = \boldsymbol { v } , } \end{array}\tag{6}
$$

$$
\begin{array} { r c l } { { { \pmb v } ^ { \prime } } } & { { = } } & { { \displaystyle \frac { q } { m } ( { \pmb E } + { \pmb v } \times { \pmb B } ) , } } \end{array}\tag{7}
$$

where we have additional the magnetic field B.



---
> 📄 **Página 4**
---



---
> 📄 **Página 5**
---

TIME INTEGRATORS

Further the electro-magnetic equations, which are solved in the PIC scheme on the grid (macroscopic scales) are given as:

$$
\begin{array} { r } { \nabla \cdot \boldsymbol { B } = 0 , } \end{array}\tag{8}
$$

$$
\nabla \cdot E = { \frac { \rho } { \epsilon _ { 0 } } } ,\tag{9}
$$

$$
\frac { \partial \boldsymbol { E } } { \partial t } = \frac { 1 } { \mu _ { 0 } \epsilon _ { 0 } } \nabla \times \boldsymbol { B } - \frac { 1 } { \epsilon _ { 0 } } \boldsymbol { j }\tag{10}
$$

$$
\frac { \partial \boldsymbol { B } } { \partial t } = - \boldsymbol { \nabla } \times \boldsymbol { E } ,\tag{11}
$$

For the electromagnetic PIC (EMPIC), we have to extend the classical electrostatic PIC, with respect to the magnetic fields. The particles in the field have additional influence due to the magnetic fields, means the trajectories are also influences with the magnetic field.

Here, we have to taken into account an extension of the standard integrators, see [8].

## 3 Time Integrators

In the following, we discuss the diferent ideas:

• Explicit schemes,

• Implicit schemes,

• Hamiltonian-based schemes.

## 3.1 Explicit Schemes

Explicit schemes are forward schemes, while need not additional steps, e.g.   
inversion, to obtain the next solution, see [3].

By the way, due to the simple algorithms, the explicit integrators have the drawback of the restrictions to the time-steps. Especially for the PIC method, we have taken into account:

• Debye-length (smallest spatial): $\Delta x \le \lambda _ { D e } , \lambda _ { D e }$ Debye-length.

• Langmuir frequency (smallest time-steps): $\begin{array} { r } { \Delta t { } \le \frac { 1 } { \omega _ { p } } , \omega _ { p } } \end{array}$ plasma frequency.

Such restrictions neglect large time-steps and reduce the efectively in the numerical computations. In the following Example 3.1, we present a simple explicit integrator applied to an electro-magnetic model.

Example 3.1. Explicit Boris integrator, see $[ { \mathcal { Q } } ] .$

$$
\begin{array} { c c c } { { { \bf { x } } _ { p } ^ { n + 1 } } } & { { = } } & { { { \bf { x } } _ { p } ^ { n } + { \bf { v } } _ { p } ^ { n + 1 / 2 } \Delta t , } } \end{array}\tag{12}
$$

$$
\begin{array} { r l r } { \pmb { v } _ { p } ^ { n + 1 } } & { = } & { \pmb { v } _ { p } ^ { n } + \frac { q _ { s } \Delta t } { m _ { s } } \left( \pmb { E } _ { p } ^ { n + \theta } ( \pmb { x } _ { p } ^ { n + 1 / 2 } ) + \pmb { v } _ { p } ^ { n + 1 / 2 } \times \pmb { B } _ { p } ^ { n } ( \pmb { x } _ { p } ^ { n + 1 / 2 } ) \right) , } \end{array}\tag{13}
$$

TIME INTEGRATORS

where the intermediate solutions $\pmb { x } _ { p } ^ { n + 1 / 2 }$ and $\boldsymbol { v } _ { p } ^ { n + 1 / 2 }$ are computed a separated third step (see Strang-splitting in Equation $( 4 7 ) \ - ( 5 2 )$

## 3.2 Implicit Time integrators

The idea of the implicit integrators, are to remove the need to resolve such small scales (Debye length and Langmuir frequency).

The unsolved scales are kept in an approximate way allowing the coupling and energy transfer with larger and slower scales that are instead fully resolved.

• Direct implicit methods, see [10].

• Implicit moment methods, see [7].

The implicit schemes have the advantage of larger time-steps. They are important in the electro-magnetic models, while the light-wave propagation is important. For the explicit schemes we have the restriction $c \Delta t \leq \Delta x$ of the stability, while for the implicit schemes it is not necessary, see [10].

Example 3.2. We deal with the following Boris-integrator, which is done implicit, see $\it { 1 3 7 . }$

$$
\begin{array} { r l r } { { \pmb x } _ { p } ^ { n + 1 } } & { { } = } & { { \pmb x } _ { p } ^ { n } + \frac { { \pmb v } _ { p } ^ { n + 1 } + { \pmb v } _ { p } ^ { n } } { 2 } \Delta t , } \end{array}\tag{14}
$$

$$
\begin{array} { r l r } { \pmb { v } _ { p } ^ { n + 1 } } & { = } & { \pmb { v } _ { p } ^ { n } + \frac { q _ { s } ~ \Delta t } { m _ { s } } \left( \pmb { E } _ { p } ^ { n + \theta } ( \pmb { x } _ { p } ^ { n + 1 / 2 } ) + \frac { \pmb { v } _ { p } ^ { n + 1 } + \pmb { v } _ { p } ^ { n } } { 2 } \times \pmb { B } _ { p } ^ { n } ( \pmb { x } _ { p } ^ { n + 1 / 2 } ) \right) } \end{array}\tag{15}
$$

$$
\begin{array} { r } { - \mu \Delta t \nabla | | B _ { p } ^ { n } ( { \pmb x } _ { p } ^ { n + 1 / 2 } ) | | , } \end{array}
$$

$$
\mu = \frac { ( \pmb { v } _ { p } ^ { n + 1 } - \pmb { v } _ { p } ^ { n } ) - ( \pmb { v } _ { p } ^ { n + 1 } - \pmb { v } _ { p } ^ { n } ) \pmb { B } _ { p } ^ { n } ( \pmb { x } _ { p } ^ { n + 1 / 2 } ) \pmb { B } _ { p } ^ { n } ( \pmb { x } _ { p } ^ { n + 1 / 2 } ) } { 8 | | \pmb { B } _ { p } ^ { n } ( \pmb { x } _ { p } ^ { n + 1 / 2 } ) | | } .\tag{16}
$$

Remark 3.1. To conserve the physical behavior also with implicit methods, we have to be taken into account, that in the larger time-step, the underlying fluctuations are frozen or at least static. For example, we neglect the small scales, example quantum mechanical efects, e.g. de Haas-van Alphen efect. de Haasvan Alphen efect, which is a quantum mechanical efect in which the magnetic moment of a pure metal crystal oscillates as the intensity of an applied magnetic field B is increased. The period, when plotted against \$1 / B ,$ is inversely proportional to the area $S$ of the extremal orbit of the Fermi surface, in the direction of the applied field.

$$
\Delta \left( \frac { 1 } { B } \right) = \frac { 2 \pi e } { \hbar c S }\tag{17}
$$

where $S$ is the area of the Fermi surface normal to the direction of $B$



---
> 📄 **Página 6**
---



---
> 📄 **Página 7**
---

4 

---
> 📄 **Página 8**
---

NUMERICAL EXPERIMENTS FOR THE ELECTRO-STATIC MODELS6

## 3.3 Hamiltonian-based Methods

The Hamiltonian-based methods are taken into account the conservation of the symplecticity with respect to the Hamiltonian-form. Such orbit integrator methods are based on the ideas to reformulate the equation of motion in electric and magnetic fields, see [?]. Based on the reformulation of the equation of motions (6)-(7) to a Hamiltonian form:

$$
{ \frac { \partial \pmb q } { \partial t } } = { \frac { \partial H } { \partial \pmb p } }\tag{18}
$$

$$
{ \frac { \partial { \pmb p } } { \partial t } } = - { \frac { \partial H } { \partial { \pmb q } } }\tag{19}
$$

(20)

where $\mathbf { \psi } _ { q } ~ = ~ { \boldsymbol { x } }$ and $\mathbf { \mu } _ { p } = \mathbf { \mu } _ { v }$ . Further in the case of a charged particle in an electromagnetic field, we have also to derive the Hamiltonian.

## 4 Numerical Experiments for the Electro-Static Models

In the following, we apply the diferent time-integrator methods with respect to their eficiency and their accuracy of the numerical results. We test:

• Euler-Forward Integrators (A-B Splitting),

• Boris Integrator (Strang-Splitting),

• Boris Integrator with Space Filters (Energy conserved method).

We apply an electrostatic PIC-code, which is programmed in OCTAVE. We apply the following particle model:

1.) The trajectories of the particles are given as (microscopic scale):

$$
\begin{array} { r c l } { \displaystyle { \boldsymbol { x } } ^ { \prime } } & { \displaystyle = } & { \displaystyle \frac { d { \boldsymbol { x } } } { d t } = \boldsymbol { v } , } \end{array}\tag{21}
$$

$$
\begin{array} { r l r } { v ^ { \prime } } & { { } = } & { \frac { q } { m } E . } \end{array}\tag{22}
$$

2.) The electrostatic field (macroscopic scale) is given as

$$
\nabla \cdot \nabla \phi = \frac { \rho } { \epsilon _ { 0 } } ,\tag{23}
$$

$$
\begin{array} { r } { \mathbfcal { E } = \nabla \phi , } \end{array}\tag{24}
$$

$$
\nabla \cdot \boldsymbol { E } = \frac { \rho } { \epsilon _ { 0 } } .\tag{25}
$$

The micro- and macroscopic equations are coupled via the approximation functions of higher order e.g., cloud-in-cell (CIC), see [4].

We apply following integrators:

4 NUMERICAL EXPERIMENTS FOR THE ELECTRO-STATIC MODELS7

• Euler-forward integrator (A-B splitting):

$$
\begin{array} { r l r } { { \bf { \Delta } } { \bf { \Delta } } { \bf { \Delta } } } & { { } = } & { { \bf { \Delta } } { \bf { x } } _ { p } ^ { n + 1 } \mathrm { ~  ~ \cdot ~ } { \bf { \Delta } } } \end{array}\tag{26}
$$

$$
\begin{array} { r c l } { \pmb { v } _ { p } ^ { n + 1 } } & { = } & { \pmb { v } _ { p } ^ { n } + \frac { q _ { s } \Delta t } { m _ { s } } \pmb { E } _ { p } ( \pmb { x } _ { p } ^ { n + 1 } ) } \end{array}\tag{27}
$$

• Boris integrator (Strang-splitting):

$$
\begin{array} { r l r } { { \pmb x } _ { p } ^ { n + 1 } } & { { } = } & { { \pmb x } _ { p } ^ { n } + \frac { { \pmb v } _ { p } ^ { n + 1 } + { \pmb v } _ { p } ^ { n } } { 2 } \Delta t , } \end{array}\tag{28}
$$

$$
\begin{array} { r c l } { { \pmb v _ { p } ^ { n + 1 } } } & { { = } } & { { { \pmb v } _ { p } ^ { n } + \frac { q _ { s } \Delta t } { m _ { s } } \pmb { E } _ { p } ( { \pmb x } _ { p } ^ { n + 1 / 2 } ) } } \end{array}\tag{29}
$$

or $\mathrm { g i }$ ven as:

$$
\begin{array} { c c l } { \pmb { x } _ { p } ^ { n + 1 / 2 } } & { = } & { \pmb { x } _ { p } ^ { n } + \frac { \pmb { v } _ { p } ^ { n } } { 2 } \Delta t , } \end{array}\tag{30}
$$

$$
\begin{array} { r c l } { { \pmb v _ { p } ^ { n + 1 } } } & { { = } } & { { { \pmb v } _ { p } ^ { n } + \frac { q _ { s } \Delta t } { m _ { s } } \pmb { E } _ { p } ( { \pmb x } _ { p } ^ { n + 1 / 2 } ) } } \end{array}\tag{31}
$$

$$
\begin{array} { r c l } { { \pmb x } _ { p } ^ { n + 1 } } & { = } & { { \pmb x } _ { p } ^ { n + 1 / 2 } + \displaystyle \frac { { \pmb v } _ { p } ^ { n + 1 } } { 2 } \Delta t , } \end{array}\tag{32}
$$

$$
\begin{array} { c c l } { E _ { p } ( { \bf x } _ { p } ^ { n + 1 / 2 } ) } & { = } & { \displaystyle \sum _ { i } \frac { E _ { i } ^ { n } + E _ { i } ^ { n + 1 } } { 2 } S ( { \bf x } _ { i } - { \bf x } _ { p } ^ { n + 1 / 2 } ) , } \end{array}\tag{33}
$$

where S is a spline function, e.g. first order.

The PIC problem is given as: $q _ { s } = - 1 , m _ { s } = 1 . 0$ with periodic boundary conditions. We apply the first order approximation to the two stream instability , see [?].

To see the development of the integrators it is suficient to use the max-norm with a reference result of very fine Euler-integrator result:

$$
e r r _ { m e t h o d } = \operatorname* { m a x } _ { p = 1 , \ldots , P } \| x _ { p , m e t h o d } - x _ { p , r e f e r e n c e } \| ,\tag{34}
$$

where method $= \{ \mathrm { E u l e r } , \mathrm { S t r a n g } \}$ and reference is the Euler-method with very fine resolutions.

We start with a converged Euler solution which is given with $x _ { p , r e f e r e n c e ( \Delta t _ { f i n e } ) } .$ while the diference of ma $\mathrm { x } _ { p = 1 , \dots , P } \parallel x _ { p , r e f e r e n c e ( \Delta t _ { f i n e } ) } - x _ { p , r e f e r e n c e ( \Delta t _ { f i n e } / 2 ) } \parallel \leq$ $\begin{array} { r } { \operatorname* { m a x } _ { p = 1 , \ldots , P } \| x _ { p , m e t h o d ( \Delta t ) } - x _ { l } } \end{array}$ ,reference $\left( \Delta t _ { f i n e } / 2 \right) \big |$ , means the reference solution is numerically converged.

This means: we set the Euler solution as benchmark solution and compare the other integrators with it.

At first we need the benchmark result of the very fine Euler-integrator. The result is given in the Figure 1:

NUMERICAL EXPERIMENTS FOR THE ELECTRO-STATIC MODELS8

![](IMG/p1_b54be2c1ade8fd03e6be5b5476b8823dcef20cfb516ac777199b7f8afec143a8.jpg)  
Figure 1: Reference solution based on the Euler integrator with suficient small time-steps, $\mathrm { e r r } _ { e u l e r }$ for various $\Delta { } t { } ^ { \prime } \mathrm { s }$

Now we compare the convergence behavior of the diferent improved integrators and underlie the Euler integrator benchmark solution with related integrator.

The improved integrators are given in the following Figure 2, with the max-Norm and a fine resolved reference solution done with Euler method.

As you can see the Boris-integrator converges faster than the Euler-integrator. The question is if we can improve the convergence further due to filtering of the electric field.

In the next figure 3, we present an improvement to the Boris-integrator based on the filter-technique. Based on the filtering, we could improve the convergence results of the integrators and obtain fast convergent results with time-steps about $\Delta t / 8$ . Due to improvement of the approximation error, we have a shift to our standard reference solution done by Euler-integrators. If we shift our results we obtain the improved convergence rates of such novel methods.



---
> 📄 **Página 9**
---



---
> 📄 **Página 10**
---

5 

---
> 📄 **Página 11**
---

NUMERICAL EXPERIMENTS FOR THE ELECTRO-MAGNETIC MODELS9

![](IMG/p2_1c8dab53edac9ec4f945df0ffc1cfe19fa1a70f62397d1cadba8bc3321cd3d9c.jpg)  
Figure 2: Boris Integrator solutions for various $\Delta { \sf t } ;$ the reference solution is done Euler Integrator and $\Delta \mathrm { t } / 5 1 2$

## 5 Numerical Experiments for the Electro-Magnetic Models

In the following, we apply the diferent time-integrator methods with respect to their eficiency and their accuracy of the numerical results. We test:

• Euler-Forward Integrators (A-B Splitting),

• Boris Integrator (Strang-Splitting),

• Cyclotronic Integrator (Symplectic method).

We apply an electrostatic PIC-code, which is programmed in OCTAVE. We apply the following particle model:

1.) The trajectories of the particles are given as (microscopic scale):

$$
\begin{array} { r c l } { \displaystyle { \boldsymbol { x } } ^ { \prime } } & { \displaystyle = } & { \displaystyle \frac { d { \boldsymbol { x } } } { d t } = \boldsymbol { v } , } \end{array}\tag{35}
$$

$$
\begin{array} { r c l } { { { \pmb v } ^ { \prime } } } & { { = } } & { { \displaystyle \frac { q } { m } ( { \pmb E } + { \boldsymbol v } \times { \pmb B } ) , } } \end{array}\tag{36}
$$



---
> 📄 **Página 12**
---

5 NUMERICAL EXPERIMENTS FOR THE ELECTRO-MAGNETIC MODELS10

![](IMG/p2_45aedd04fdeb2adc8523889fc697642d2a36a315fc73da90acbe930a2bc36515.jpg)  
Figure 3: The improvement based on the filter techniques for the Boris integrator, we see an ofset, based on the reference solution of the Euler integrator.

where B is an external constant magnetic field, given as:

$$
\begin{array} { r c l } { \omega _ { B } } & { = } & { \frac { q | B | } { m } , } \end{array}\tag{37}
$$

and we have two equations:

$$
\begin{array} { r l r } { x _ { x } ^ { \prime } } & { { } = } & { v _ { x } , } \end{array}\tag{38}
$$

$$
\begin{array} { r l r } { x _ { y } ^ { \prime } } & { { } = } & { v _ { y } , } \end{array}\tag{39}
$$

$$
\begin{array} { r c l } { v _ { x } ^ { \prime } } & { = } & { \frac { q } { m } E _ { x } + \omega _ { B } v _ { y } , } \end{array}\tag{40}
$$

$$
\begin{array} { r l r } { v _ { y } ^ { \prime } } & { { } = } & { \frac { q } { m } E _ { y } - \omega _ { B } v _ { x } . } \end{array}\tag{41}
$$

2.) The electro field (macroscopic scale) is given as:

$$
\nabla \cdot \nabla \phi = { \frac { \rho } { \epsilon _ { 0 } } } ,\tag{42}
$$

$$
\begin{array} { r } { \mathbfcal { E } = \nabla \phi , } \end{array}\tag{43}
$$

$$
\nabla \cdot \boldsymbol { E } = \frac { \rho } { \epsilon _ { 0 } } ,\tag{44}
$$

NUMERICAL EXPERIMENTS FOR THE ELECTRO-MAGNETIC MODELS11

while here we deal with two dimensional spatial operators, e.g. $\Delta x$ and $\Delta y$ are the spatial steps and we have two-dimensional diferential operators, see the dicretization scheme for the Maxwell equation in Appendix 7.

The PIC-problem is given

The micro- and macroscopic equations are coupled via the approximation functions.

The integrators are given as:

• Euler-forward integrator (A-B splitting):

$$
\begin{array} { r l r } { { \bf { \Delta } } { \bf { \Delta } } { \bf { \Delta } } } & { { } = } & { { \bf { \Delta } } { \bf { x } } _ { p } ^ { n + 1 } \mathrm { ~  ~ \cdot ~ } { \bf { \Delta } } } \end{array}\tag{45}
$$

$$
\begin{array} { r l r } { \pmb { v } _ { p } ^ { n + 1 } } & { = } & { \pmb { v } _ { p } ^ { n } + \frac { q _ { s } \Delta t } { m _ { s } } ( \pmb { E } _ { p } ( \pmb { x } _ { p } ^ { n + 1 } ) + \pmb { v } _ { p } ^ { n } \times \pmb { B } ) } \end{array}\tag{46}
$$

where $\pmb { v } _ { p } ^ { n } \times \pmb { B } = \left( \begin{array} { c } { \omega _ { b } v _ { y } ^ { n } } \\ { - \omega _ { b } v _ { x } ^ { n } } \end{array} \right)$

• Boris integrator (Strang-splitting):

$$
\begin{array} { c c l } { \pmb { x } _ { p } ^ { n + 1 / 2 } } & { = } & { \pmb { x } _ { p } ^ { n } + \frac { \pmb { v } _ { p } ^ { n } } { 2 } \Delta t , } \end{array}\tag{47}
$$

$$
\begin{array} { r c l } { { \pmb v _ { p } ^ { n + 1 / 2 } } } & { { = } } & { { \pmb v _ { p } ^ { n } + \frac { q _ { s } \Delta t } { 2 m _ { s } } \pmb { E } _ { p } ( \pmb x _ { p } ^ { n + 1 / 2 } ) } } \end{array}\tag{48}
$$

$$
\begin{array} { r l r } { \pmb { v } _ { p } ^ { n * } } & { = } & { \pmb { v } _ { p } ^ { n + 1 / 2 } + \frac { q _ { s } \Delta t } { m _ { s } } ( \pmb { v } _ { p } ^ { n + 1 / 2 } \times \pmb { B } ) } \end{array}\tag{49}
$$

$$
\begin{array} { c c l } { \pmb { x } _ { p } ^ { n * + 1 / 2 } } & { = } & { \pmb { x } _ { p } ^ { n } + \frac { \pmb { v } _ { p } ^ { n * } } { 2 } \Delta t , } \end{array}\tag{50}
$$

$$
\begin{array} { r c l } { { \pmb v _ { p } ^ { n + 1 } } } & { { = } } & { { \pmb v _ { p } ^ { n * } + \frac { q _ { s } \Delta t } { 2 m _ { s } } \pmb { E } _ { p } ( { \pmb x } _ { p } ^ { n * + 1 / 2 } ) } } \end{array}\tag{51}
$$

$$
\begin{array} { r c l } { { \pmb x } _ { p } ^ { n + 1 } } & { = } & { { \pmb x } _ { p } ^ { n + 1 / 2 } + \displaystyle \frac { { \pmb v } _ { p } ^ { n + 1 } } { 2 } \Delta t , } \end{array}\tag{52}
$$

$$
\begin{array} { c c l } { E _ { p } ( { \bf x } _ { p } ^ { n + 1 / 2 } ) } & { = } & { \displaystyle \sum _ { i } \frac { E _ { i } ^ { n } + E _ { i } ^ { n + 1 } } { 2 } S ( { \bf x } _ { i } - { \bf x } _ { p } ^ { n + 1 / 2 } ) , } \end{array}\tag{53}
$$

$$
\begin{array} { c c l } { E _ { p } ( \mathbf { { x } } _ { p } ^ { n * + 1 / 2 } ) } & { = } & { \displaystyle \sum _ { i } \frac { E _ { i } ^ { n } + E _ { i } ^ { n + 1 } } { 2 } S ( \mathbf { { x } } _ { i } - \mathbf { { x } } _ { p } ^ { n * + 1 / 2 } ) , } \end{array}\tag{54}
$$

where $S$ is a spline function, $\mathrm { e . g . }$ . first order.

• Cyclotronic Integrator (cyclic Splitting): We deal with a $\boldsymbol { B } = B \boldsymbol { e } _ { z }$ and Larmor angular frequency $\Omega = q | B | / m$

5 NUMERICAL EXPERIMENTS FOR THE ELECTRO-MAGNETIC MODELS12

Step 1:

$$
z ^ { n + 1 / 2 } = z ^ { n } + v _ { z } ^ { n } \frac { \Delta t } { 2 } ,\tag{55}
$$

$$
x ^ { n + 1 / 2 } = x ^ { n } + \frac { v _ { y } ^ { n } - v _ { y } ^ { n } \cos ( \Omega \frac { \Delta t } { 2 } ) + v _ { x } ^ { n } \sin ( \Omega \frac { \Delta t } { 2 } ) } { \Omega } ,\tag{56}
$$

$$
y ^ { n + 1 / 2 } = y ^ { n } + \frac { - v _ { x } ^ { n } + v _ { x } ^ { n } \cos ( \Omega \frac { \Delta t } { 2 } ) + v _ { y } ^ { n } \sin ( \Omega \frac { \Delta t } { 2 } ) } { \Omega } ,\tag{57}
$$

$$
\begin{array} { c c l } { v _ { x } ^ { n + 1 / 2 } } & { = } & { v _ { x } ^ { n } \cos ( \Omega \frac { \Delta t } { 2 } ) + v _ { y } ^ { n } \sin ( \Omega \frac { \Delta t } { 2 } ) , } \end{array}\tag{58}
$$

$$
\begin{array} { c c l } { v _ { y } ^ { n + 1 / 2 } } & { = } & { v _ { y } ^ { n } \cos ( \Omega \displaystyle \frac { \Delta t } { 2 } ) - v _ { x } ^ { n } \sin ( \Omega \displaystyle \frac { \Delta t } { 2 } ) , } \end{array}\tag{59}
$$

Step 2:

$$
\begin{array} { r c l } { \pmb { v } ^ { n * } } & { = } & { \pmb { v } ^ { n + 1 / 2 } + \frac { q _ { s } \Delta t } { 2 m _ { s } } \pmb { E } _ { p } ( \pmb { x } ^ { n + 1 / 2 } ) , } \end{array}\tag{60}
$$

$$
\begin{array} { r l r } { { \bf { \cal E } } } & { { } = } & { - \nabla \phi , } \end{array}\tag{61}
$$

Step 3:

$$
z ^ { n + 1 } = z ^ { n * } + v _ { z } ^ { n * } \frac { \Delta t } { 2 } ,\tag{62}
$$

$$
\begin{array} { r l r } { x ^ { n + 1 } } & { = } & { x ^ { n * } + \frac { v _ { y } ^ { n * } - v _ { y } ^ { n * } \cos ( \Omega \frac { \Delta t } { 2 } ) + v _ { x } ^ { n * } \sin ( \Omega \frac { \Delta t } { 2 } ) } { \Omega } , } \end{array}\tag{63}
$$

$$
y ^ { n + 1 } = y ^ { n * } + \frac { - v _ { x } ^ { n * } + v _ { x } ^ { n * } \cos ( \Omega \frac { \Delta t } { 2 } ) + v _ { y } ^ { n * } \sin ( \Omega \frac { \Delta t } { 2 } ) } { \Omega } ,\tag{64}
$$

$$
\begin{array} { r c l } { v _ { x } ^ { n + 1 } } & { = } & { v _ { x } ^ { n * } \cos ( \Omega \frac { \Delta t } { 2 } ) + v _ { y } ^ { n * } \sin ( \Omega \frac { \Delta t } { 2 } ) , } \end{array}\tag{65}
$$

$$
\begin{array} { r c l } { v _ { y } ^ { n + 1 } } & { = } & { v _ { y } ^ { n * } \cos ( \Omega \frac { \Delta t } { 2 } ) - v _ { x } ^ { n * } \sin ( \Omega \frac { \Delta t } { 2 } ) , } \end{array}\tag{66}
$$

The particle in cell problem is given with the following parameters: $q _ { s } = - 1$ $m _ { s } ~ = ~ 1 . 0$ and $B = 1$ which gives a Larmor-frequency of 1. The boundary conditions are periodic.

The initial conditions are equal for all x and y. The particles are uniformly distributed in the space and the initial velocities of the particles are given as in the 1D case for x and $y .$ The initial conditions are generated via rand() and are stored, such that we have in each experiment the same initial conditions.

The errors of the pusher is given as:

$$
e r r _ { L _ { 2 } , m e t h o d } = ( \sum _ { p = 1 } ^ { p } \Delta x ~ ( x _ { p , m e t h o d } - x _ { p , r e f e r e n c e } ) ^ { 2 } ) ^ { 1 / 2 } ,\tag{67}
$$

where method = {Euler, Strang} and reference is the Euler-method with very fine resolutions, the spatial step of the grid is given as $\Delta x$



---
> 📄 **Página 13**
---

NUMERICAL EXPERIMENTSFOR THE ELECTRO-MAGNETICMODELS13

As in the 1D case start with a converged Euler solution which is given with $\mathscr { x } _ { p , r e f e r e n c e ( \Delta t _ { f i n e } ) } .$ , while the diference of ma $\mathrm { x } _ { p = 1 , \dots , P } \left\| \boldsymbol { x } _ { p , r e f e r e n c e ( \Delta t _ { f i n e } ) } \right. -$ $\begin{array} { r } { x _ { p , r e f e r e n c e } ( \Delta t _ { f i n e } / 2 ) \left| \right| \leq \operatorname* { m a x } _ { p = 1 , \ldots , P } \left\| x _ { p , m e t h o d ( \Delta t ) } - x _ { p , r e f e r e n c e } ( \Delta t _ { f i n e } / 2 ) \right\| } \end{array}$ , means the reference solution is numerically converged.

The numerical convergence is given as:

$$
e r r _ { m e t h o d , \Delta _ { m e t h o d } t } = \operatorname* { m a x } _ { p = 1 , \dots , P } { \| x _ { p , m e t h o d , \Delta _ { m e t h o d } t } - x _ { p , r e f e r e n c e } ( \Delta t _ { f i n e } ) \| } ,\tag{68}
$$

where $\Delta t _ { f i n e } = \Delta t / 2 0 4 8$ and $\Delta t _ { m e t h o d } = \{ \Delta t , \Delta t / 2 , . . . , \Delta t / 2 0 4 8 \}$

The errors of the pusher is given as:

$$
e r r _ { m e t h o d , \Delta x , \Delta t } = \operatorname* { m a x } _ { p = 1 , \dots , P } { \left| { \left| x _ { p , \Delta x , \Delta t , m e t h o d } - x _ { p , \Delta x _ { f i n e } , \Delta t _ { f i n e } , r e f e r e n c e } \right| } \right| } ,\tag{69}
$$

where we assume $\Delta x = \Delta y$ and the convergence tableau is given with the spatial scales $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 = \Delta x _ { f i n e } , \Delta y , \Delta y / 2 , \ldots , \Delta y / 1 6 = \Delta y _ { f i n e }$ and the time scales $\Delta t , \Delta t / 2 , \ldots , \Delta t / 2 0 4 8 = \Delta t _ { f i n e } .$

The numerical convergence rate is given as:

$$
\rho _ { e r r _ { m e t h o d , \Delta _ { m e t h o d } } t } = \frac { \log ( \frac { e r r _ { m e t h o d , \Delta _ { m e t h o d } } t / 2 } { e r r _ { m e t h o d , \Delta _ { m e t h o d } } t } ) } { \log ( 0 . 5 ) } ,\tag{70}
$$

Remark 5.1. The convergence-rates are optimal for suficient small time and spatial steps, where we obtain optimal results for ∆x/512 and $\Delta t / 1 2 8$

Here, we applied a spatial-temporal convergence with the diferent refined time and spatial steps, e.g. $\Delta x , \Delta x / 2 , \ldots , \Delta x / 2 0 4 8 , \ \Delta y , \Delta y / 2 , \ldots , \Delta y / 2 0 4 8$ and $\Delta t , \Delta t / 2 , . . . , \Delta t / 5 1 2$

The results are given in the Figure 4.

The errors of the pusher is given as:

$$
e r r _ { m e t h o d , \Delta x , \Delta t } = \operatorname* { m a x } _ { p = 1 , \dots , P } { \left| { \left| x _ { p , \Delta x , \Delta t , m e t h o d } - x _ { p , \Delta x _ { f i n e } , \Delta t _ { f i n e } , r e f e r e n c e } \right| } \right| } ,\tag{71}
$$

$$
e r r _ { L _ { 2 } , m e t h o d , \Delta x , \Delta t } = ( \sum _ { p = 1 } ^ { p } \Delta x ~ ( x _ { p , \Delta x , \Delta t , m e t h o d } - x _ { p , \Delta x _ { f i n e } , \Delta t _ { f i n e } , r e f e r e n c e } ) ^ { 2 } ) ^ { 1 / 2 } ,\tag{72}
$$

where we assume $\Delta x = \Delta y$ and the convergence tableau is given with the spatial scales $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 = \Delta x _ { f i n e } , \Delta y , \Delta y / 2 , \ldots , \Delta y / 1 6 = \Delta y _ { f i n e }$ and the time scales $\Delta t , \Delta t / 2 , . . . , \Delta t / 1 0 2 4 = \Delta t _ { f i n e }$

Remark 5.2. The convergence-rates are optimal for suficient small time and spatial steps, where we obtain optimal results for ∆x/512 and $\Delta t / 1 2 8$

A next improvement of the integrators is given with the Boris-integrator, which is a second order scheme. The results of the Boris-integrator is given in the Figure 5.

The results of the Boris-integrator minus the reference is given in the Figure 6. As a reference the result of the Euler integrator with $N G = 2 0 4 8 { \mathrm { ~ a n d ~ } } D T =$ dt/1024 is used. Because the improvement over DT is very small compared to the improvement over NG the averages over DT results were taken and plotted against NG.



---
> 📄 **Página 14**
---



---
> 📄 **Página 15**
---

NUMERICAL EXPERIMENTS FOR THE ELECTRO-MAGNETIC MODELS14

![](IMG/p2_ae814b56e80fe6366da1bcf9614ba222c68359ea12a110734a8e7046607d50a2.jpg)  
Figure 4: Euler-Scheme: 3d space-time-convergence diagram with x-axis: $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 , \Delta y , \Delta y / 2 , \ldots , \Delta y / 1 6$ and y-axis: $\Delta t , \Delta t / 2 , \ldots , \Delta t / 1 6$ and z-axis is the error.

As shown in the 1D electrostatic case the Boris-Filter-integrator should give further improvement. The results of the Boris-Filter-integrator is given in the Figure 7.

The results of the Boris-Filter-integrator minus the reference (same as for Boris-Integrator) is given in the Figure 8.

This time the improvement of the Boris-filter-integrator is much smaller than in 1D case. This could be because both Boris-integrators were tested against time and not against $\Delta x .$ As a result the Boris-filter-integrator only gives improvement in terms of time-steps. The next integrator is not hardly used in plasma simulation but should give much more improvements than the Boris-filter-integrator.

The cyclotronic-integrator handles the magnetic-field diferent because it is Hamilton based. The Larmor-frequency goes into the rotation-operator and should be much more precise in terms of handling the magnetic-field. The results of the Cyclotronic integrator is given in the Figure 10.

NUMERICAL EXPERIMENTS FOR THE ELECTRO-MAGNETIC MODELS15

![](IMG/p2_2606594c21c9ac32c0e5419a1ecbaf4d8865db63d08550fa673b5ebdeaebf89e.jpg)  
Figure 5: Boris-Integrator: 3d space-time-convergence diagram with x-axis: $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 , \Delta y , \Delta y / 2 , \ldots , \Delta y / 1 6$ and y-axis: $\Delta t , \Delta t / 2 , \ldots , \Delta t / 1 6 .$ and z-axis is the error.

It can be seen that the error is much lower from the coarsest time- and grid-resolutions. This is a further improvement.

Figure 10 shows the results of the Cyclotronic integrator minus the reference (same as for Boris-Integrator). It can be seen that the diference between the cyclic-integrator and the converged Euler-solution is greatly improved.

Remark 5.3. In the convergence rates, we see the benefits of the orbit integrator methods, they decrease the error optimal, while they conserve the symplecticity of the method. Based on the application of the filters, the conservation of the energy is obtained but the numerical error is not decreased as in the cyclotronic integrator. Here the symplecticity is suficient for the momentum conservation and the long time energy conservation.

Remark 5.4. The run-time analysis is performed on an Intel Core2Quad CPU Q9400 @ 2.66GHz 1 with 4GB of RAM. The operating system was Ubuntu 12.04LTS (64bit, Kernel:3.8.0-38-generic) and octave 3.8.1 was used to run the pic-codes. The time-step used was $D T = d t / 1$ . As a result you can see that the Euler and cyclic run-times develop similar. The same for Boris and Borisfilter. The Boris and Euler run-times do not develop parallel. The slopes for the Boris-integrators are slightly higher than for Euler and cyclic-integrators.



---
> 📄 **Página 16**
---

CONCLUSION

![](IMG/p2_09f0a00282a524f6ed160b999f2a2b031b164b3ee3de6111472bb88892a87f9c.jpg)  
Figure 6: Boris-Integrator: convergence diagram with a finer resolution of the errors: x-axis: $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 , \Delta y , \Delta y / 2 , \ldots , \Delta y / 1 6$ and y-axis s the error.

As a result it is recommended to use the Cyclotronic Integrator in case of electromagnetic problems because it improves the run-times of electromagnetic pic-code and converges faster.

## 6 Conclusion

In this paper, we discussed the benefits of the diferent time-integrators for the diferent PIC schemes. General integrators are at least Boris-integrator (explicit) or direct implicit methods (implicit). While the Boris-integrator leaks to very small time-steps, the implicit methods have their drawback in implicit handling of the equations (inverse problems). The best results are obtained by orbit integrators, while preserving the constraints and we could apply larger time-steps. In case of 2D electromagnetic problems the Cyclotronic Integrator has improved convergence and run-times similar to Euler. Therefor it is superior to the Boris integrator with filtering. The electron self-force was not investigated in this paper. In future, we discuss the numerical analysis of the improved orbit integrators with respect to the PIC schemes.



---
> 📄 **Página 17**
---

7 APPENDIX

![](IMG/p3_4ee2f63090edec12fd2df2f8d7ee34d050cb5a004f0ebcd929a88d8a239fe7b2.jpg)  
Figure 7: Boris-Filter-Integrator: 3d space-time-convergence diagram with x-axis: $\Delta x , \Delta x / 2 , . . . , \Delta x / 1 6$ $\Delta y , \Delta y / 2 , . . . , \Delta y / 1 6$ and y-axis: $\Delta t , \Delta t / 2 , \dots , \Delta t / 1 6$ , and z-axis is the error.

## 7 Appendix

For the time-discretization of Maxwell-equation (8)-(11), we apply a fractional stepping scheme, see $[ 5 ]$ , which is given as:

$$
\nabla \times E ^ { n + \theta } + \frac { B ^ { n + 1 } - B ^ { n } } { \Delta t } = 0 ,\tag{73}
$$

$$
\nabla \times B ^ { n + \theta } - \frac { 1 } { c ^ { 2 } } \frac { E ^ { n + 1 } - E ^ { n } } { \Delta t } = \mu _ { 0 } J ^ { n + 1 / 2 } ,\tag{74}
$$

$$
\nabla \cdot E ^ { n + \theta } = \frac { \rho ^ { n + \theta } } { \epsilon _ { 0 } } ,\tag{75}
$$

$$
\nabla \cdot E ^ { n + \theta } = \nabla \cdot E ^ { n + \theta } ,\tag{76}
$$

and the generic quantity $\phi$ at time $n + \theta$ is given as $\phi ^ { n + \theta } = \theta \phi ^ { n + 1 } + ( 1 - \theta ) \phi ^ { n }$ For $\theta = 0 . 5$ , we obtain a second order scheme (Crank-Nicolson scheme), see [4].



---
> 📄 **Página 18**
---



---
> 📄 **Página 19**
---



---
> 📄 **Página 20**
---



---
> 📄 **Página 21**
---

REFERENCES

![](IMG/p3_21100a2f391ffc8f7618615215390a56c91cd04312ba00c94f35af2e2d1fab20.jpg)  
Figure 8: Boris-Filter-Integrator: convergence diagram with a finer resolution of the errors: x-axis: $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 , \Delta y , \Delta y / 2 , \ldots , \Delta y / 1 6$ and y-axis is the error.

## References

[1] C.K. Birdsall and A.B. Langdon. Plasma physics via computer simulation. Series in Plasma Physics, Taylor & Francis, 1985.

[2] G. Chen, L. Chacon, and D.C. Barnes. An energy-and charge-conserving, implicit, electrostatic particle-in-cell algorithm. Journal of Computational Physics, 230(18):7018-7036, 2011.

[3] J. Geiser. Multiscale Methods for Levitron Problems: Theory and Applications. Computers and Structures, Elsevier, North Holland, available online, November 2012.

[4] R. Hockney and J. Eastwood. Computer simulation using particles. CRC-Press, 1985.

[5] M.E. Innocenti, G. Lapenta, S. Markidis, A. Beck, A. Vapirev. A Multi Level Multi Domain Method for Particle In Cell Plasma Simulations. Journal of Computational Physics, 238:115-140, 2013.

REFERENCES

![](IMG/p3_336c3dd29d8d2486aaac91b330f903371da6ea66de089e94f850a7b219c499a0.jpg)  
Figure 9: Cyclotronic-Integrator: 3d space-time-convergence diagram with a finer resolution of the errors: x-axis: $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 .$ $\Delta y , \Delta y / 2 , . . . , \Delta y / 1 6$ and y-axis: $\Delta t , \Delta t / 2 , \ldots , \Delta t / 1 6 .$ , and z-axis is the error.

[6] S. Markidis, G. Lapenta and Rizwan-Uddin. Multi-scale simulations of plasma with iPIC3D. Mathematics and Computers in Simulation, 80(7):1509-1519, 2010).

[7] K. Noguchi, C. Tronci, G. Zuccaro and G. Lapenta Formulation of the relativistic moment implicit particle-in-cell method. PHYSICS OF PLASMAS 14, 042308, 2007.

[8] L. Patacchini and I.H. Hutchinson Explicit time-reversible orbit integration in Particle In Cell codes with static homogeneous magnetic field. Journal of Computational Physics, 228(7):2604-2615, 2009.

[9] Q. Spreiter and M. Walter. Classical Molecular Dynamics Simulation with the Velocity Verlet Algorithm at Strong External Magnetic Fields. Journal of Computational Physics, 152:102-119, 1999.

[10] D.R. Welch, D.V. Rose, R.E. Clark, T.C. Genoi, and T.P. Hughes. Implementation of an non-iterative implicit electromagnetic field solver for dense plasma simulation. Computer Physics Communications, 164, 183188, 2004.

REFERENCES

![](IMG/p3_9c9192aa17395764b46d64824e50bdb0df38cafdad987e6cddf6436418f135ba.jpg)  
Figure 10: Cyclotronic-Integrator: convergence diagram with a finer resolution of the errors: x-axis: $\Delta x , \Delta x / 2 , \ldots , \Delta x / 1 6 , \Delta y , \Delta y / 2 , \ldots , \Delta y / 1 6$ and y-axis is the error.

REFERENCES

![](IMG/p3_7e905aad5bd4d170349c991d1141a17533d29683bb70e73a06a910e84e4430e0.jpg)  
Figure 11: Run-time analysis of the four integrators: Euler, Boris, Boris-filter, cyclic. Time-step used: $d t / 1 ;$ Ngrid from 32 to 1024.



---
> 📄 **Página 22**
---

![](IMG/p3_cea4ab0a37c34a4eec62729224be62a53cfdeb37e5d06c063c4c3c021c6cc2b3.jpg)



---
> 📄 **Página 23**
---

![](IMG/p3_42f75adebe32db0f5aee992a30768c1e60ecebef2f634d01f76915eb012af185.jpg)
