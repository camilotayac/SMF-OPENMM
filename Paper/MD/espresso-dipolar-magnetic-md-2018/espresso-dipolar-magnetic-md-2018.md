---
pdf_source: 'espresso-dipolar-magnetic-md-2018.pdf'
converted_at: '2026-12-24T12:35:03.791831'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 341.73
---



---
> 📄 **Página 1**
---

# Accelerating the calculation of dipolar interactions in particle based simulations with open boundary conditions by means of the P<sup>2</sup>NFFT method

Rudolf Weeber<sup>1</sup>,<sup>∗</sup> Franziska Nestler<sup>2</sup>, Florian Weik<sup>1</sup>, Michael Pippig<sup>2</sup>, Daniel Potts<sup>2</sup>, and Christian Holm<sup>1</sup>

<sup>1</sup> Institute for Computational Physics, University of Stuttgart, Allmandring 3, Germany and

Chemnitz University of Technology, Faculty of Mathematics, 09107 Chemnitz, Germany (Dated: August 31, 2018)

Magnetic gels are soft elastic materials consisting of magnetic particles embedded in a polymer network. Their shape and elasticity can be controlled by an external magnetic field, which gives rise to both, engineering and biomedical applications. Computer simulations are a commonly used tool to study these materials. A well-known bottleneck of these simulations is the demanding calculation of dipolar interactions. Under periodic boundary conditions established algorithms are available for doing this, however, at the expense of restricting the way in which the gels can deform in an external magnetic field. Moreover, the magnetic properties depend on the sample shape, ruling out periodic boundary conditions entirely for some research questions. In this article we will employ the recently developed dipolar variant of the P<sup>2</sup>NFFT method that is able to calculate dipolar interactions under open boundary conditions with an N log N scaling in the number of particles, rather than the expensive $N ^ { 2 }$ scaling of a direct summation of pair forces. The dipolar P<sup>2</sup>NFFT method has been implemented within the ScaFaCoS library. The molecular dynamics software ESPResSo has been extended to make use of the library.

arXiv:1808.10341v1 [cond-mat.soft] 30 Aug 2018

After a short summary of the method, we will discuss its value for studying magnetic soft matter systems. A particular focus is put on developing a tuning strategy to reach the best performance of the method at a predefined accuracy, and lastly applying the method to a magnetic gel model. Here, adapting to the gel’s change in shape during the course of a simulation is of particular interest.

Keywords: simulations, magnetic gels, dipolar interactions, open boundary conditions, nonequispaced fast Fourier transform, NFFT, P2NFFT

## I. INTRODUCTION

In this article we report on the application of a novel scheme called particle-particle NFFT method (P<sup>2</sup>NFFT) to calculate the dipolar interactions in soft magnetic materials for the case of open boundary conditions. This is a relevant use case, in particular, for magnetic gels. These materials consist of magnetic nanoparticles embedded into a gel matrix [1, 2]. This allows to control their shape and elasticity via external magnetic fields [3– 6] giving rise to applications such as actuation [7–9] or biomedical applications, since the magnetic field controlling their behaviour does not significantly interact with living matter. A review on magnetic gels can be found in Ref. [10], a discussion of their study using particle-based simulations in Ref. [11].

$$
- \frac { \mu _ { 0 } } { 4 \pi } \left[ 3 \frac { \langle \vec { \mu } _ { i } , \vec { r } _ { i j } \rangle \langle \vec { \mu } _ { j } , \vec { r } _ { i j } \rangle } { r _ { i j } ^ { 5 } } - \frac { \langle \vec { \mu } _ { i } , \vec { \mu } _ { j } \rangle } { r _ { i j } ^ { 3 } } \right] ,\tag{1}
$$

where $\mu _ { 0 }$ is the magnetic vacuum permittivity, and $\vec { \mu } _ { i } , \vec { \mu } _ { j } \in \mathbb { R } ^ { 3 }$ denote the particles’ dipole moments. Furthermore, we denote by $\dot { \vec { r _ { i } } } \in \mathbb { R } ^ { 3 }$ and $\bar { \vec { r } _ { j } } \in \mathbb { R } ^ { 3 }$ the positions of the dipoles as well as by

$$
r _ { i j } : = \| \vec { r } _ { i j } \| : = \| \vec { r } _ { i } - \vec { r } _ { j } \|
$$

Simulations of magnetic gels have been performed mostly using molecular dynamics [12–17] as well as finiteelements and finite-volume methods [18–22].

their distance.

Which of the two parts, elasticity or dipolar interactions, is most computing intensive, depends on the modeling approach. In those cases, where the hydrogel or its elasticity is simulated in great detail, either via the inclusion of explicit polymer chains or via a continuum model, these calculations dominate the computing time. The calculation of the dipolar interactions, on the other hand, is most relevant for models which model the hydrogel’s elasticity in a very coarse-grained fashion, e.g., by entropic springs connecting the magnetic particles. These models can then contain a large number of magnetic particles. In case of Ref. [16], e.g., 10 000 dipolar particles are simulated.

Two interesting aspects in the simulation of a magnetic gel are the calculation of the elasticity, – and sometimes the structure – of the hydrogel matrix, and the calculation of the interactions between the embedded magnetic particles. The excluded volume interaction of the magnetic particles is often approximated by hard or soft sphere potentials, while the magnetic interaction is simplified to a point dipole approximation, with the dipoles sitting at the particles center. Hence, the task is to calculate the dipolar interaction energy

∗ weeber@icp.uni-stuttgart.de



---
> 📄 **Página 2**
---

It is important to note that dipolar interactions are long-ranged, as the interaction scales like $r ^ { - 3 }$ , where r denotes the distance between two dipoles. A simple cutof scheme for reducing the number of dipole pairs to be considered results in significant errors. Under periodic boundary conditions the computational complexity can be reduced to $O ( N$ log N), where N denotes the number of dipoles in the system, using particle mesh Ewald methods like the dipolar $\mathrm { P ^ { 3 } M }$ method [23]. However, the behaviour of a magnetic gel is also determined by its shape [16, 24, 25], due to the shape-dependent demagnetization energy. Hence, when this efect is important and needs to be taken into account, open boundary conditions have to be applied.

While it is possible to calculate the dipolar interactions for an open system by considering all pairs of particles, the calculations scale like $O ( N ^ { 2 } )$ , making the simulation for large N computationally expensive. In this contribution, the dipolar P<sup>2</sup>NFFT method [26, 27] is applied to solve this problem. By using a Fourier-space based calculation for the long range part and applying a regularization at the boundaries to obey the open boundaries, the method achieves an O(N log N) scaling with respect to the number of dipoles in the system.

Support for the dipolar P<sup>2</sup>NFFT method with open, periodic, and mixed boundary conditions has been added to the ScaFaCoS library [28, 29]. The implementation is parallelized by means of MPI. Support for using the ScaFaCoS library for long range interactions has been added to the ESPResSo molecular dynamics software [30, 31]. Furthermore, a tuning scheme has been developed that allows to find those method parameters resulting in a given accuracy. The paper is structured as follows. In Sec. II, a brief overview of the method is presented, in Sec. IV the tuning procedure is described. The model system, on which the method and tuning are evaluated, is described in Sec. III, tuning results as well as timings and the method’s scaling behaviour are then presented in Sec. V. Based on this, a heuristic scheme for selecting method parameters is discussed in Sec.VI. Lastly, we apply the method to a magnetic gel simulation (Sec. VII) and conclude with a summary.

## II. DIPOLAR P<sup>2</sup>NFFT FOR OPEN BOUNDARY CONDITIONS

Given a system consisting of N dipoles at positions $\vec { r } _ { j } \in \mathbb { R } ^ { 3 }$ , each possessing a dipole moment $\vec { \mu } _ { j } \in \mathbb { R } ^ { 3 }$ , the

energy of this system is given by

$$
U _ { \mathrm { { d d } } } = - \frac { \mu _ { 0 } } { 4 \pi } \sum _ { j = 1 } ^ { N } \sum _ { \substack { i = 1 , i \neq j } } ^ { N } \frac { \left. \vec { \mu } _ { i } , \nabla _ { i } \right. \left. \vec { \mu } _ { j } , \nabla _ { j } \right. } { r _ { i j } } .\tag{2}
$$

Here, ∇ denotes the gradient operator and $\langle \cdot , \cdot \rangle$ represents the Euclidean inner product in $\mathbb { R } ^ { 3 }$ . Further, the single summands are a short form notation of the expressions

$$
\left. \vec { \mu } _ { i } , \nabla _ { \vec { x } } \left. \vec { \mu } _ { j } , \nabla _ { \vec { y } } \frac { 1 } { \lVert \vec { x } - \vec { y } \rVert } \right. \right.
$$

evaluated at $\vec { x } = \vec { r _ { i } }$ and $\vec { y } = \vec { r _ { j } }$ . Calculating the partial derivatives results in a representation of the single summands as introduced in Eqn. 1.

Instead of computing only the overall energy $U _ { \mathrm { d d } }$ , one is often interested in computing the single potentials

$$
\phi _ { j } : = - \frac { \mu _ { 0 } } { 4 \pi } \sum _ { i = 1 , i \neq j } ^ { N } \frac { \langle \vec { \mu } _ { i } , \nabla _ { i } \rangle } { r _ { i j } } ,\tag{3}
$$

the fields

$$
\begin{array} { r } { \vec { E } _ { j } : = - \nabla _ { j } \phi _ { j } , } \end{array}\tag{4}
$$

the torques

$$
\vec { T } _ { j } : = \vec { \mu } _ { j } \times \vec { E } _ { j } ,
$$

as well as the acting forces

$$
\vec { F _ { j } } : = - \left[ \nabla _ { j } \nabla _ { j } ^ { \top } \phi _ { j } \right] \vec { \mu } _ { j } .\tag{5}
$$

A direct evaluation of the underlying sums of length N, cf. Eqn. 2 or 3 for instance, results in an arithmetic complexity of $\mathcal { O } ( N ^ { 2 } )$ , which is impractical for large particle systems. The dipolar P<sup>2</sup>NFFT method, as introduced in the following, enables an eficient approximation of the introduced quantities with only O(N log N) arithmetic operations.

In order to derive fast approximation methods in the field of molecular dynamics simulations, a common approach is to apply the so-called Ewald splitting. This is especially done in the case that periodic boundary conditions are desired. Although we are interested in open boundary conditions, we still apply the Ewald splitting in order to separate the interactions into short range and long range parts, see Sec. II A.

The so-called long range part is approximated by a trigonometric polynomial and evaluated based on the well known fast Fourier transform (FFT). Since the particles have arbitrary positions $\vec { r _ { j } } \in \mathbb { R } ^ { 3 }$ , we make use of the fast Fourier transform for nonequispaced data (NFFT), which is introduced in Sec. II B. Finally, the NFFT based fast summation approach, which combines diferent NFFT modules, is applied in order to approximate the long range potentials and forces. We give a short introduction to the fast summation approach in Sec. II C.



---
> 📄 **Página 3**
---

## A. Ewald splitting

The function $f ( r ) = r ^ { - 1 }$ , where r denotes a distance between two particles, takes a central role in the field of dipolar interactions, see Eqns. 2 and 3. We split the function into two parts via

$$
{ \frac { 1 } { r } } = { \frac { \operatorname { e r f } ( \alpha r ) } { r } } + { \frac { \operatorname { e r f c } ( \alpha r ) } { r } } ,\tag{6}
$$

where $\alpha > 0$ is the Ewald or splitting parameter, erf(·) denotes the error function given by

$$
\mathrm { e r f } ( x ) : = \frac { 2 } { \sqrt { \pi } } \int _ { 0 } ^ { x } \mathrm { e } ^ { - t ^ { 2 } } \mathrm { d } t
$$

and erf $\begin{array} { r } { \dot { \mathbf { \Theta } } ( \cdot ) : = 1 - \operatorname { e r f } ( \cdot ) } \end{array}$ is the complementary error function, see [32]. Note that the second summand in Eqn. 6 is still singular at $r = 0$ , whereas the first part has a finite limit for $r  0$ , which is given by

$$
\operatorname* { l i m } _ { r \to 0 } { \frac { \operatorname { e r f } ( \alpha r ) } { r } } = { \frac { 2 \alpha } { \sqrt { \pi } } } .
$$

Furthermore, the erf-term is approaching the value zero very slowly for $r  \infty .$ , whereas the second summand tends to zero exponentially fast.

The potentials can now be computed based on Eqn. 3 by applying the introduced Ewald splitting $\left( \mathrm { E q n . 6 } \right)$ to the single summands with $r : = r _ { i j }$ . The included partial derivatives are computed later on. In case of the potentials we obtain

$$
\phi _ { j } = \phi _ { j } ^ { \mathrm { s h o r t } } + \phi _ { j } ^ { \mathrm { l o n g } } ,
$$

where we define the short range part

$$
\phi _ { j } ^ { \mathrm { s h o r t } } : = - \frac { \mu _ { 0 } } { 4 \pi } \sum _ { \substack { i = 1 , i \neq j } } ^ { N } \langle \vec { \mu } _ { i } , \nabla _ { i } \rangle \frac { \mathrm { e r f c } ( \alpha r _ { i j } ) } { r _ { i j } }\tag{7}
$$

and the long range part

$$
\begin{array} { r l } & { \phi _ { j } ^ { \mathrm { l o n g } } : = - \displaystyle \frac { \mu _ { 0 } } { 4 \pi } \sum _ { \substack { i = 1 , i \neq j } } ^ { N } \left. \vec { \mu } _ { i } , \nabla _ { i } \right. \displaystyle \frac { \mathrm { e r f } \left( \alpha r _ { i j } \right) } { r _ { i j } } } \\ & { ~ = - \displaystyle \frac { \mu _ { 0 } } { 4 \pi } \sum _ { i = 1 } ^ { N } \left. \vec { \mu } _ { i } , \nabla _ { i } \right. \displaystyle \frac { \mathrm { e r f } \left( \alpha r _ { i j } \right) } { r _ { i j } } . } \end{array}\tag{8}
$$

(9)

Note that the function $r ^ { - 1 } \mathrm { e r f } \left( \alpha r \right)$ is continuous at $r = 0$ and, thus, we allow $r _ { i j } = 0$ . In addition, the gradient of the radial function vanishes at the origin. Consequently, the contribution for $i = j$ is equal to zero, i.e., no selfpotential is computed. In contrast, in order to compute the fields, as defined in $\operatorname { E q n . 4 } ,$ we apply a further diferential operator to the expressions given in Eqns. 7 and 8. Thus, we compute a self-field given by

$$
\vec { E } _ { j } ^ { \mathrm { s e l f } } = \frac { \mu _ { 0 } } { 4 \pi } \cdot \frac { 4 \alpha ^ { 3 } } { 3 \sqrt { \pi } } \vec { \mu } _ { j } .
$$

Analogously to the self-potential, the self-force is equal to zero.

## B. FFT for nonequispaced data

We give a brief introduction to fast Fourier transforms for nonequispaced data (NFFT) in three dimensions, cf. [33–36]. The NFFT is going to be applied in order to approximate the long range interactions in Eqn. 9. Therefor, the interaction kernel $r ^ { - 1 } \mathrm { e r f } \left( \alpha r \right)$ will be approximated by a trigonometric polynomial. Finally, a combination of diferent NFFT modules [37] will be used in order to evaluate the long range interactions, see Secs. II C and II D.

In the following we define for some $\vec { m } = ( m _ { 1 } , m _ { 2 } , m _ { 3 } ) \in$ $ { 2 \mathbb { N } } ^ { 3 }$ the index set

$$
\begin{array} { r } { \mathcal { Z } _ { \vec { m } } : = \left( \left[ - \frac { m _ { 1 } } { 2 } , \frac { m _ { 1 } } { 2 } \right) \times \ldots \times \left[ - \frac { m _ { 3 } } { 2 } , \frac { m _ { 3 } } { 2 } \right) \right) \cap \mathbb { Z } ^ { 3 } . } \end{array}
$$

The NFFT realizes an eficient computation of the sums

$$
f ( \vec { x } _ { j } ) = \sum _ { \vec { k } \in \mathbb { Z } _ { \vec { m } } } \hat { f } _ { \vec { k } } \mathrm { e } ^ { 2 \pi \mathrm { i } \left. \vec { k } , \vec { x } _ { j } \right. } , \ j = 1 , \dots , N ,\tag{10}
$$

i.e., the eficient evaluation of a trigonometric polynomial $f$ at given nonequispaced nodes $\vec { x } _ { j } \in [ - \bar { 1 / 2 } , \bar { 1 / 2 } ) ^ { 3 }$ Note that the components of the vector \~m represent the number of Fourier coeficients present in each single dimension. In the context of the dipolar $\mathrm { P ^ { 2 } N F F T }$ method, $\left| \vec { m } \right| = m _ { 1 } m _ { 2 } m _ { 3 }$ is the total number of Fourier coeficients used for the approximation of the function $r ^ { - 1 } \mathrm { e r f } \left( \alpha r \right)$ Later in this article, see Section V, we will restrict our considerations to meshes of size $\vec { m } = ( m , m , m )$ , i.e., we use the same number of mesh points $m \in 2 \mathbb { N }$ in each single dimension.

The basic idea of the NFFT is explained as follows. We simply apply the ordinary inverse FFT on the given equispaced mesh in Fourier space. Afterward, the values of $f$ in the nonequispaced nodes ${ \vec { x } } _ { j }$ are recovered based on the computed equispaced data via a so called window function.

In other words, the function values $f ( \vec { x } _ { j } )$ are finally approximated via

$$
f ( \vec { x } _ { j } ) \approx \sum _ { \vec { l } \in \mathcal { T } _ { \vec { m } } } g _ { \vec { l } } \tilde { \varphi } \left( \vec { x } _ { j } - \frac { \vec { l } } { \vec { m } } \right) ,\tag{11}
$$



---
> 📄 **Página 4**
---

where we set $\begin{array} { r } { \frac { \vec { l } } { \vec { m } } : = \left( \frac { l _ { 1 } } { m _ { 1 } } , \frac { l _ { 2 } } { m _ { 2 } } , \frac { l _ { 3 } } { m _ { 3 } } \right) \in \mathbb { R } ^ { 3 } } \end{array}$ . The function $\tilde { \varphi }$ is in general the 1-periodization of a compactly supported window function $\varphi$ with small support, for example a Bspline. Thus, the sums in Eqn. 11 consist only of a small number of nonzero summands.

We remark that the NFFT method allows the application of other window functions, such as Bessel functions or Gaussians, for instance. Furthermore, a so called oversampling factor may be applied in Eqn. 11. For the sake of simplicity we restrict our considerations in the present paper to the above mentioned B-spline window function without oversampling and refer to Ref. [38], for instance, for further discussions. We denote by $a \in 2 \mathbb { N }$ the order of the B-spline and refer to a as the assignment order in the following.

The coeficients $g _ { \vec { l } }$ in Eqn. 11 are obtained by applying a classical inverse FFT on the given regular grid in Fourier space. In order to correct for the convolution with the window function afterward, the given Fourier coeficients $\hat { f } _ { \vec { k } }$ are deconvolved with the Fourier coeficients of the window function before. Finally, the NFFT basically consists of the following three steps:

1. Deconvolution in Fourier space:

$$
\hat { g } _ { \vec { k } } : = \frac { \hat { f } _ { \vec { k } } } { c _ { \vec { k } } ( \tilde { \varphi } ) }\tag{12}
$$

2. Inverse FFT: $\left( \hat { g } _ { \vec { k } } \right) _ { \vec { k } \in \mathcal { T } _ { \vec { m } } } \mapsto \left( g _ { \vec { l } } \right) _ { \vec { l } \in \mathcal { T } _ { \vec { m } } }$

3. Approximate the function values by evaluating the short sums 11.

The eficient computation of the sums

$$
h ( \vec { k } ) = \sum _ { j = 1 } ^ { N } f _ { j } \mathrm { e } ^ { - 2 \pi \mathrm { i } \left. \vec { k } , \vec { x } _ { j } \right. } , \vec { k } \in \mathbb { Z } _ { \vec { m } } ,
$$

is realized similarly based on the FFT. The eficient algorithm is widely known as adjoint NFFT.

In addition, the NFFT has been generalized in order to evaluate the gradients $\nabla f ( \vec { x } _ { j } ) \in \bar { \mathbb { C } } ^ { 3 }$ , see [39], as well as the Hessians $\overline { { \nabla \nabla } } ^ { \top } f ( \vec { x } _ { j } ) \in \overline { { \mathbb { C } } } ^ { 3 \times 3 }$ , as presented in [27]. We refer to these variants as the gradient NFFT and the Hessian NFFT, respectively.

A further variant is called adjoint gradient NFFT enabling the eficient computation of

$$
h ( \vec { k } ) : = \sum _ { j = 1 } ^ { N } \left. \vec { f } _ { j } , \nabla _ { j } \right. \mathrm { e } ^ { 2 \pi \mathrm { i } \left. \vec { k } , \vec { x } _ { j } \right. } \in \mathbb { C } ,\tag{13}
$$

where $\vec { k } \in \mathcal { T } _ { \vec { m } }$ . For more details we refer to [27]. The introduced variants of the NFFT are applied in order to compute the considered dipolar interactions eficiently, see Sec. II D.

## C. Fast summation for radial kernels

We aim to approximate sums of the form

$$
f _ { j } : = \sum _ { i = 1 } ^ { N } \langle \vec { c } _ { i } , \nabla _ { i } \rangle K ( \| \vec { x } _ { i } - \vec { x } _ { j } \| ) , j = 1 , \dots , N ,\tag{14}
$$

where $K : [ 0 , L ] \to \mathbb { R }$ is a continuously diferentiable function, $\vec { c } _ { j } \in \mathbf { \bar { \mathbb { C } } } ^ { 3 }$ are some given vectors and the nodes ${ \vec { x } } _ { j } ,$ $j = 1 , \ldots , N$ , are supposed to be arbitrarily distributed in a ball of radius $L / 2 ,$ i.e., we have $\| \vec { x } _ { i } - \vec { x } _ { j } \| \leq L$ for all $i , j .$

Note that the long range parts of the potentials (Eqn. 9) are exactly of the form given in Eqn. 14, where we have $\vec { c } _ { i } = \vec { \mu } _ { i }$ and $K ( r ) = - \mu _ { 0 } \bar { ( } 4 \pi r ) ^ { - 1 } \mathrm { e r f } \bar { ( } \alpha r )$

In Sec. II B we introduced the NFFT algorithm, enabling an eficient evaluation of trigonometric polynomials (Eqn. 10) at arbitrary nodes $\vec { x _ { j } } \in \mathbb { T } ^ { 3 }$ . Now we consider expressions as given in Eqn. 14, which are in general non-periodic. A second dificulty results from the fact that a separation of the source nodes $\vec { x } _ { i }$ and the target nodes ${ \vec { x } } _ { j }$ is not readily possible, and, hence, a naive evaluation would require $\mathcal { \bar { O } } ( N ^ { 2 } )$ arithmetic operations. To overcome these two problems, we extend the non-periodic kernel function $K$ to a smooth periodic function, which we realize based on the so called regularization technique. Next, we approximate the resulting periodic function by a trigonometric polynomial, which finally enables an eficient evaluation of Eqn. 14 via separating the source and target nodes. This ansatz is closely related to the classical NFFT based fast summation approach [40].

If we are able to calculate the derivatives of the function $K ,$ , we may construct a regularized function $K _ { \mathrm { R } }$ $[ - h / 2 , h / 2 ] ^ { 3 } $ R defined via

$$
K _ { \mathrm { R } } ( \vec { x } ) : = \left\{ \begin{array} { l l } { K ( \| \vec { x } \| ) } & { : \| \vec { x } \| \le L , } \\ { K _ { \mathrm { B } } ( \| \vec { x } \| ) } & { : L < \| \vec { x } \| \le h / 2 , } \\ { K _ { \mathrm { B } } ( h / 2 ) } & { : \mathrm { e l s e } , } \end{array} \right.\tag{15}
$$

with some $h \geq 2 L$ . The function $K _ { \mathrm { B } } : [ L , h / 2 ]  \mathbb { R }$ is constructed such that the values of the first $p - 1$ derivatives coincide with those of the kernel function K at $x = L$ and that the first $p { - } 1$ derivatives vanish at $x = h / 2$ . The constant continuation with value $K _ { \mathrm { B } } ( h / 2 )$ makes the function $K _ { \mathrm { R } }$ smooth on the cube $[ - h / 2 , h / 2 ] ^ { 3 }$ . The polynomial $K _ { \mathrm { B } } .$ which fulfills the given interpolation conditions, is computed via the so called two point Taylor interpolation, see [41, 42].

Note that there are no further restrictions to the period $h > 0$ , except for $h \geq 2 L$ . In order to describe the size of the regularization domain relative to the size of the whole interval, we introduce the variable $\epsilon \in [ 0 , { 1 / 2 } )$ and write

$$
L = h ( 1 / 2 - \epsilon ) \longleftrightarrow \epsilon = \frac { h - 2 L } { 2 h } .
$$



---
> 📄 **Página 5**
---

By construction, the h-periodic continuation (regard ing all three dimensions) of the regularization $K _ { \mathrm { R } }$ is smooth. Thus, it is well approximated by a threedimensional trigonometric polynomial

$$
K _ { \mathrm { R } } ( \vec { x } ) \approx \sum _ { \vec { k } \in \mathcal { T } _ { \vec { m } } } \hat { b } _ { \vec { k } } \mathrm e ^ { 2 \pi \mathrm i \left. \vec { k } , h ^ { - 1 } \vec { x } \right. } ,\tag{16}
$$

where $h ^ { - 1 } \vec { x } \in [ - 1 / 2 , 1 / 2 ) ^ { 3 }$ . The Fourier coeficients $\hat { b } _ { \vec { k } }$ can be computed via sampling the regularized function $K _ { \mathrm { R } }$ at equispaced nodes and applying the FFT.

Since $\| \vec { x } _ { i } - \vec { x } _ { j } \| \leq L$ we obtain

$$
f _ { j } \approx \sum _ { \vec { k } \in \mathcal { T } _ { \vec { m } } } \hat { b } _ { \vec { k } } S _ { \vec { k } } \mathrm e ^ { - 2 \pi \mathrm i \left. \vec { k } , h ^ { - 1 } \vec { x } _ { j } \right. } ,\tag{17}
$$

where we define

$$
S _ { \vec { k } } : = \sum _ { i = 1 } ^ { N } \langle \vec { c } _ { i } , \nabla _ { i } \rangle \mathrm { ~ e } ^ { 2 \pi \mathrm { i } \left. \vec { k } , h ^ { - 1 } \vec { x } _ { i } \right. } .\tag{18}
$$

An eficient approximation of the values $f _ { j }$ , as defined in Eqn. 14, is now possible as follows. The sums $S _ { \vec { k } } , \vec { k } \in \mathcal { T } _ { \vec { m } } .$ are evaluated via the adjoint gradient NFFT, cf. Eqn. 13, followed by a simple multiplication with the coeficients $\hat { b } _ { \vec { k } } ;$ , and, finally, the sums in Eqn. 17 are computed via the NFFT, cf. Eqn. 10.

## D. The P<sup>2</sup>NFFT method

In the following we assume that the particles are located in a ball of radius $L / 2$ with $L > 0 ,$ . Since the complementary error function tends to zero exponentially fast, we may reduce the computational efort needed in order to compute the short range potentials (Eqn. 7) by only considering distances $r _ { i j } \leq r _ { \mathrm { c } }$ with some appropriate near field cutof radius $r _ { \mathrm { c } } < L$ . Of course, such a near field radius only exists in the case that the splitting parameter α is also reasonably chosen. The same applies to the short range parts of the fields and the forces, which are defined analogously containing further partial derivatives.

Provided that $\| { \vec { r } } _ { j } \| ~ \le ~ L / 2$ for all $j = 1 , \dots , N .$ , we can simply apply the presented NFFT based fast summation approach in order to compute the long range parts of the potentials (Eqn. 9), i.e., we set $\vec { c } _ { i } = \vec { \mu } _ { i }$ and $K ( r ) = - \mu _ { 0 } ( 4 \pi r ) ^ { - 1 } \mathrm { e r f } ( \alpha r )$ in Eqn. 14. We start with approximating the sums in Eqn. 18 based on the adjoint gradient NFFT, cf. Eqn. 13. Afterward, the sums in Eqn. 17 are approximated via the NFFT, cf. Eqn. 10.

In an analog manner, the long range parts of the fields and the forces may be approximated. Whereas the long range potentials are obtained by applying the NFFT to sums in Eqn. 17, the long range parts of the fields and the forces are obtained via

$$
\vec { E } _ { j } ^ { \mathrm { l o n g } } = - \nabla _ { j } f _ { j } \quad \mathrm { ~ a n d ~ } \quad \vec { F } _ { j } ^ { \mathrm { l o n g } } = - \left[ \nabla _ { j } \nabla _ { j } ^ { \top } f _ { j } \right] \vec { \mu } _ { j } ,
$$

respectively. Here, $f _ { j }$ are approximately given via Eqn. 17, with $\vec { c } _ { i } = \vec { \mu } _ { i }$ and $K ( r ) = - \mu _ { 0 } ( 4 \pi r ) ^ { - 1 } \mathrm { e r f } ( \alpha r )$ Instead of the NFFT we hereby apply the gradient NFFT and the Hessian NFFT, respectively.

## Error control

The error behaviour of dipolar particle mesh methods is already well studied regarding fully periodic boundary conditions, cf. [23, 43, 44]. This allows for a fast tuning of the method parameters such that a given accuracy can be reached. In contrast, there are no error estimation formulae for the presented method under mixed periodic and open boundary conditions. For open boundary conditions, however, the exact results are easily calculable by means of direct summation. The method parameters of P<sup>2</sup>NFFT can then be tuned by numercially minimizing the error of the P<sup>2</sup>NFFT calculations, depending on the method parameters. This is explained in Sec. IV.

Recent results indicate that for charge-charge systems, the parameters can be tuned heuristically based on the error estimates known for 3d-periodic constraints [42]. This aproach may be transferrable to the dipole-dipole case in the future, particularly for 1d and 2d periodic geometries, where the exact result cannot be easily calculated.

## III. MODEL SYSTEM

As this paper is focussed on the calculation of dipolar interactions, we use a dipolar hard sphere system for illustrating the tuning procedure and timing of the method. $\operatorname { I . e . }$ , soft repulsion between the coatings of magnetic particles as well as the elasticity of the hydrogel matrix in a magnetic gel is not included, see Sec. VII for the simulation of an actual magnetic gel system.

A fluid of dipolar hard spheres is characterized by two dimensionless quantities. First, the volume fraction

$$
\phi = \frac { 1 } { 6 } \frac { N \pi \sigma ^ { 3 } } { V } ,\tag{19}
$$

measuring the ratio of the volume covered by the hard spheres of diameter $\sigma ,$ and the total simulation volume $V .$ Second,

$$
\lambda = { \frac { \mu _ { 0 } \mu ^ { 2 } } { 4 \pi \sigma ^ { 3 } k T } }\tag{20}
$$



---
> 📄 **Página 6**
---

is the ratio of the maximum dipolar energy per particle of two touching particles (Eqn. 1), divided by the thermal energy $k T .$ . The number of particles N and their diameter σ can be chosen arbitrarily in a system with periodic boundaries. In the non-periodic case discussed here, however, the number of particles N is an additional parameter, since it controls the relative influence of bulk and surface properties. We use reduced units and set the particle diameter σ and the thermal energy $k T$ equal to 1. For the magnetic fluid, experimentally achievable parameters of $\phi = 0 . 0 5$ and $\lambda = 4$ are assumed. Furthermore, model systems with $\lambda \in \{ 2 , 4 , 6 , 8 \}$ at $\phi = 0 . 0 5$ and for $\phi \in \{ 0 . 0 1 , 0 . 0 5 , 0 . 0 9 , 0 . 1 3 , 0 . 1 7 \}$ at $\lambda = 4$ are considered for some system sizes.

The test system is generated by randomly placing N particles into the simulation box. Then, overlap between the particles is removed as follows. A purely repulsive Lennard-Jones potential

$$
U ( r ) = { \left\{ \begin{array} { l l } { 4 \left[ \left( { \frac { \sigma } { r } } \right) ^ { 1 2 } - \left( { \frac { \sigma } { r } } \right) ^ { 6 } \right] } & { { \mathrm { f o r } } r < \sigma , } \\ { 0 } & { { \mathrm { o t h e r w i s e } } , } \end{array} \right. }\tag{21}
$$

is applied to the particles. Then, the interaction energy is minimized by the steepest descent method. At the end of this procedure, the minimum distance between any two particles in the system is larger or equal to σ. Note that this is diferent from the Weeks-Chandler-Andersen potential, which is cut at \$2 ^ { \frac { 1 } { 6 } } \sigma .$ . During the tuning and timing of the $\mathrm { P ^ { 2 } N F F T }$ method, the particles do not move, so the Lennard-Jones interaction is not necessary here. We consider system sizes of 5 000, 10 000, 20 000, 40 000 80 000, 160 000, and 320 000 particles. The orientations of all magnetic dipole moments are chosen randomly. By selecting a suitable unit for the electric current, the vacuum permittivity in Eqn. 1 can be set to $\textstyle { \frac { \mu _ { 0 } } { 4 \pi } } = 1$ . Inserting the definition of λ from Eqn.20 into the dipole-dipole interaction (Eqn. 1), setting the thermal energy $k T = 1$ and the particle distance to σ yields a value of

$$
\mu = \sqrt { \lambda \sigma ^ { 3 } }\tag{22}
$$

for the magnetic moment.

## IV. TUNING PROCEDURE

At this point, there are no error estimation formulae for the method. However, in contrast to periodic ones, for open boundary conditions the exact result can be obtained from direct summation. The error for a given set of parameters is then obtained by comparing the P<sup>2</sup>NFFT result to the exact one. As error measure we use the average between the root mean square force error and root

mean square torque error

$$
\Delta = \frac { 1 } { 2 } \left( \sqrt { \sum _ { i = 1 } ^ { N } | \vec { F } _ { i } - \vec { F } _ { i } ^ { \mathrm { e x a c t } } | ^ { 2 } } + \sqrt { \sum _ { i = 1 } ^ { N } | \vec { T } _ { i } - \vec { T } _ { i } ^ { \mathrm { e x a c t } } | ^ { 2 } } \right) ,\tag{23}
$$

where N denotes the number of particles, and $\vec { F } _ { i }$ and $\vec { T _ { i } }$ denote the force and torque on particle i. Exact results are obtained from direct summation.

When applying the method in simulations, the set of parameters has to be found which gives the fastest computation time at the desired level of accuracy. The parameter space is high-dimensional, as it consists of number the of mesh points $m ,$ the Ewald splitting parameter $\alpha ,$ the real-space cutof for calculating short range interactions $r _ { \mathrm { c } } ,$ the assignment order a and the parameter  controlling the regularization at the boundaries. Therefore not all possible combinations of parameters can be tested. We developed a tuning procedure, which consists of two phases. First, the set of parameters giving the fastest calculation which still fulfill the accuracy requirement are generated for all combinations of mesh sizes m and assignment orders a to be considered. In the second phase, the calculations for these parameter sets are timed on the desired number of processor cores, and the parameter set providing the fastest calculation is selected.

Let us now examine the first phase in more detail. It is important to note that while all parameters can afect the accuracy of the result, the Ewald splitting parameter α and the parameter  controlling the regularization do not influence the run-time of the algorithm. Hence in the first step, for a given number of mesh points, assignment order, and real space cutof, we select the Ewald splitting parameter α and the regularization parameter  which minimize the error (Eqn. 23) by means of a numerical minimization using the L BFGS B method from the SciPy package (www.scipy.org). The optimization is constrained: for the Ewald splitting parameter α, values between \$0 . 4 / r _ { \mathrm { c } }$ and \$5 / r _ { \mathrm { c } }$ are considered, where $r _ { \mathrm { c } }$ is the real space cutof. The regularization parameter  can adopt values between 0.001 and 0.15. The optimization is then repeated for diferent real space cutofs. For a fixed number of mesh points and assignment order, the smallest real space cutof which allows the accuracy target to be met results in the fastest simulations. It is determined by bisecting the interval between the minimum and maximum real space cutof considered (five and 20 particle diameters (σ), respectively). Finally, this procedure is performed for all combinations of the number of mesh points and assignment order, which are to be considered. As the results do not depend on each other, they can be executed in parallel.

Once viable parameter sets are collected, the calculation is timed on the target architecture with the desired number of processor cores using these parameter sets ob tained in the previous step, and the fastest one is selected for production simulations. In practice, both, the rootmean-square force and torque error, and the timing results slightly depend on the configuration of particles in the system. When tuning for an accuracy of \$1 0 ^ { - 4 }$ , we therefore averaged over four configurations. Timing is conducted for eight configurations.



---
> 📄 **Página 7**
---

## V. SCALING BEHAVIOUR AND METHOD PARAMETERS

For the purpose of obtaining the scaling behaviour of the method and studying the optimal values of its parameters, tuning was carried out on systems of 5 000 to 320 000 particles. Assignment orders a of two to five were considered. For the number of mesh points, candidates were evaluated which are multiples of small prime factors, as this results in faster Fourier transforms. The full list is

$$
\begin{array} { r l } { m = } & { \{ 6 4 , 8 0 , 9 6 , 1 0 4 , 1 1 2 , 1 2 0 , 1 2 8 , } \\ & { 1 3 6 , 1 4 4 , 1 5 2 , 1 6 0 , 1 7 6 , 1 9 2 , } \\ & { 2 2 4 , 2 5 6 , 2 8 8 , 3 2 0 , 3 5 2 , 3 8 4 , } \\ & { 4 1 6 , 4 4 8 , 4 8 0 , 5 1 2 \} . } \end{array}\tag{24}
$$

Mesh sizes below \$6 0 ( N / 1 0 0 0 0 ) ^ { \frac { 1 } { 3 } }$ were not considered. Furthermore, a time limit of 16 hours on four processor cores was applied to the tuning of any individual combination of number of mesh points and assignment order. Parameter sets which could not be tuned in that time will not provide good simulation performance, in the first place. Applying this limitation, even for the largest system containing 320 000 particles, 39 viable parameter sets were obtained, with the number of mesh points ranging from 192 to 512. As mentioned in Sec. IV, the sets of parameters that satisfy the accuracy requirements have to be timed to pick the fastest one on a given architecture. Timings were run on 1, 2, 4, 8, and 16 cores on a node containing two Intel Xenon E2630 processors with 8 cores, each. In Fig. 1, results for the strong scaling are shown. I.e., we plot the time for a calculation versus the number of particles N. Data is shown for diferent numbers of processor cores. It can be seen that the computing time scales almost linearly in the number of particles. The logarithmic component is not significant when increasing the number of particles by a factor of 64 (5 000 to 320 000 particles).

Results for weak scaling are shown in Fig. 2. Here, the computing time for a fixed number of particles per processor core is shown versus the number of processor cores. It can be seen that up to four cores, the loss in eficiency is small. For eight and 16 cores, however, the calculations take significantly more time. This might be related to the rather high communication volume caused by a large real space cutof and a large FFT grid.

![](IMG/86f86d9ef36f0c31e33c9457ab670aa0aaf6f51e4dec08ac98a32ffa8539aba1.jpg)  
FIG. 1. Strong scaling for calculations on 5 000 to 320 000 particles performed on one to 16 cores. It can be seen that the scaling is close to linear over the complete range of system sizes

![](IMG/0dd1b268eabaa7c04898693c4696973f9559cc1617f0398a502df3439762f163.jpg)  
FIG. 2. Weak scaling for calculations on 5 000, 10 000 and 20 000 particles per core for one to 16 cores. The computation time increases with the number of cores, in particular, for 8 and 16 cores. This might be caused by the large amount of data being communicated between the cores.

Let us now turn to the parameter sets obtained by the tuning procedure. The timings and associated method parameters for one and 16 cores and the full range of system sizes can be found in Tbl. I. It is worth mentioning that in many cases, several sets of method parameters lead to very similar computation times. Often, the five most favorable sets of parameters result in computation time diferences of only a few percent. This is due to trade-ofs, e.g. between a higher assignment order or number of mesh points on the one hand and a lower realspace cutof on the other hand. In Fig. 3, the number of mesh sites per direction m is plotted against the number of particles N. Results are shown for calculations on one and 16 cores, respectively. They can be fitted with $m \sim N ^ { \frac { 1 } { 3 } }$ . This implies that the ratio of mesh sites per particle $m ^ { 3 } / N$ stays roughly constant for all system sizes. Because for some cases an assignment order of 10 rather than 8 yielded the fastest calculations, resulting in a slightly smaller real space cutof, we observe some fluctuations of the timing data around the fit in Fig. 3. For the dipolar interaction parameter $\lambda = 4$ and volume fraction $\phi = 0 . 0 5$ , we also find that the real space cutof has to be tuned to ≈ \$1 0 \sigma \pm 1 . 5 \sigma$ for all system sizes and number of processor cores. Furthermore, the Ewald splitting parameter scales roughly as $\alpha \sim 1 / r _ { \mathrm { c } } .$ , as long as only the system size and the number of processor cores is changed.

<table><tr><td></td><td colspan="6">1 core</td><td colspan="6">16 cores</td></tr><tr><td>N</td><td>t [s]</td><td>m</td><td>a</td><td> $r _ { c }$ </td><td>α</td><td>€</td><td>t [s]</td><td>m</td><td>a</td><td> $r _ { c }$ </td><td>α</td><td>€</td></tr><tr><td>5000</td><td>0.453</td><td>80</td><td></td><td></td><td>811.445 0.262 0.060</td><td></td><td>0.070</td><td>96</td><td>8</td><td></td><td>9.922 0.308 0.051</td><td></td></tr><tr><td>10000</td><td></td><td>0.920112</td><td></td><td></td><td>810.391 0.293 0.041</td><td></td><td></td><td>0.141 112</td><td></td><td>810.391 0.293 0.041</td><td></td><td></td></tr><tr><td>20000</td><td></td><td>1.897144</td><td></td><td></td><td>810.0390.304 0.030</td><td></td><td>0.291 144 10</td><td></td><td></td><td>9.5700.322 0.029</td><td></td><td></td></tr><tr><td>40000</td><td></td><td>3.860176</td><td></td><td></td><td>810.1560.302 0.021</td><td></td><td>0.579192</td><td></td><td>8</td><td>9.453 0.3300.018</td><td></td><td></td></tr><tr><td>80000</td><td></td><td>7.805 224</td><td>8</td><td></td><td>9.922 0.310 0.012</td><td></td><td></td><td>1.191 224</td><td>8</td><td>9.922 0.310 0.012</td><td></td><td></td></tr><tr><td>160000</td><td>15.674 288</td><td></td><td>8</td><td></td><td>9.6880.320 0.001</td><td></td><td>2.402 256</td><td></td><td></td><td>810.6250.287 0.006</td><td></td><td></td></tr><tr><td>320000</td><td></td><td>31.726 352 10</td><td></td><td></td><td>9.336 0.331 0.001</td><td></td><td>4.741 352 10</td><td></td><td></td><td>9.336 0.331 0.001</td><td></td><td></td></tr></table>

TABLE I. Timings and method parameters for the fastest calculations meeting the accuracy target of \$1 0 ^ { - 4 }$ on one and 16 cores.



---
> 📄 **Página 8**
---

![](IMG/99362b3c57d81e7973b018f5ef3c28412c4cd8134e6903b1096d830ba505ebae.jpg)  
FIG. 3. Number of mesh sites m in each Cartesian direction versus the number of particles N. Results are shown for calculations on one and 16 cores, respectively. It can be seen that m scales like $N ^ { \frac { 1 } { 3 } }$ , resulting in an approximately constant ratio of mesh sites per particle $m ^ { 3 } / N$ in the simulation box. The fluctuations are, in part, caused because for some parameters, an assignment order of 10 rather than 8 yielded the fastest calculations.

![](IMG/613f86d289a775921487de552295d6a422e5e9f59806e3e91d448818730a1848.jpg)  
FIG. 4. Real space cutof, $r _ { \mathrm { c } } ,$ versus the mesh size per Cartesian direction, $m ,$ for the parameter sets resulting in the fastest calculation while meeting the accuracy requirement for 10 000 and 320 000 particles. The results can be fitted via $r _ { \mathrm { c } } \sim m ^ { - 0 . 7 5 }$

When choosing the method parameters, a trade-of is made between reducing the efort of the real and Fourier space parts, respectively. The computation time of the real space part scales like $O ( r _ { \mathrm { c } } ^ { 3 } )$ , where $r _ { \mathrm { c } }$ is the realspace cutof, whereas the Fourier space part scales like $O ( m ^ { 3 } \log m )$ In Fig. 4, we show the cutof versus the number of mesh points per Cartesian direction, for the fastest calculations meeting the accuracy target. It can be seen that the cutof scales approximately as $\bar { r } _ { \mathrm { c } } \sim m ^ { - 0 . 7 5 }$

Let us finally examine the influence of the strength of the dipolar interactions λ (Eqn. 20) and the volume fraction φ $\left( \mathrm { E q n . 1 9 } \right)$ on the optimal calculation time and corresponding method parameters. Results for a system containing 10 000 particles with a dipolar interaction parameter of $\lambda = 4$ and for diferent densities can be found in Tbl. II. It can be seen that the calculation time increases with increasing density. While the calculations for low densities are carried out largely in real space, the efort is shifted to the long range calculations in Fourier space for higher densities. It is worth mentioning that the efort for the short range calculations also increases with density. This efort is proportional to the number of particles $n _ { \mathrm { c } }$ in a sphere of radius $r _ { \mathrm { c } } ,$ , where $r _ { \mathrm { c } }$ is the short range cutof, we therefore have

<table><tr><td rowspan=1 colspan=1>ρ</td><td rowspan=1 colspan=1>t[s]</td><td rowspan=1 colspan=1>m a      $r _ { c }$     α    €</td></tr><tr><td rowspan=1 colspan=1>0.01</td><td rowspan=1 colspan=2>0.649 96815.430 0.175 0.041</td></tr><tr><td rowspan=1 colspan=1>0.05</td><td rowspan=1 colspan=2>0.920112810.391 0.293 0.041</td></tr><tr><td rowspan=1 colspan=1>0.09</td><td rowspan=1 colspan=2>1.045 112 108.867 0.356 0.048</td></tr><tr><td rowspan=1 colspan=1>0.13</td><td rowspan=1 colspan=2>1.104 112 108.164 0.394 0.049</td></tr><tr><td rowspan=1 colspan=1>0.17</td><td rowspan=1 colspan=2>1.171 120 10 7.3440.4460.049</td></tr></table>

TABLE II. Optimal calculation times and associated method parameters for various volume fractions φ (Eqn. 19) for a system of 10 000 particles with a dipolar interaction parameter $\lambda = 4$ simulated on a single cpu core.

<table><tr><td>λ</td><td>t [s]</td><td>m</td><td>a</td><td> $r _ { c }$ </td><td>α €</td></tr><tr><td>2.0</td><td>0.813</td><td>112</td><td>8</td><td>9.453</td><td>0.312 0.036</td></tr><tr><td>4.0</td><td>0.920</td><td>112</td><td></td><td>810.391 0.293 0.041</td><td></td></tr><tr><td>6.0</td><td>1.002</td><td>112</td><td></td><td>8 10.977 0.283 0.043</td><td></td></tr><tr><td>8.0</td><td></td><td></td><td></td><td>1.042 112 10 10.742 0.296 0.048</td><td></td></tr></table>

TABLE III. Optimal calculation times and associated method parameters for various dipolar interaction strengths λ (Eqn. 20) for a system of 10 000 particles with a volume fraction $\phi = 0 . 0 5$ simulated on a single cpu core.

$$
n _ { \mathrm { c } } \sim \phi r _ { \mathrm { c } } ^ { 3 } .\tag{25}
$$


---
> 📄 **Página 9**
---


The ratio between $n _ { \mathrm { c } }$ at $\phi = 0 . 1 7$ and $\phi = 0 . 0 1$ is approximately 1.83.

Results for varying dipolar interaction parameters λ are presented in Tbl. III. The volume fraction is kept constant at $\phi = 0 . 0 5$ . While varying λ changes the strength of the dipolar interaction, we keep the target accuracy constant at \$1 0 ^ { - 4 }$ . This is justified, because the relative importance of interactions in a soft matter system is measured by their relative strength compared to the thermal energy kT. Hence, the required accuracy is determined by this energy scale rather than by the strength of a particular interaction. From the table, it can be seen that the computation time increases with increasing interaction strength, both, due to an increase of the short range cutof and the number of mesh points. So, in contrast to the case of a varying volume fraction, the relative importance of short and long range calculations does not change strongly. The increase in computation time is likely mostly due to the error being proportional to λ.

## VI. TUNING HEURISTICS

The full tuning procedure described in Sec. IV requires a very high computational efort. To make the use of the $\mathrm { \check { P } ^ { 2 } N F F T }$ method practical in simulations, a faster approach is needed. If tabulated tuning results are available for a similar system, this can be done by extrapolating. This is possible based on the $m \sim N ^ { \frac { 1 } { 3 } }$ scaling of the number of mesh points m with the number of particles N (Fig. 3). Moreover, while in some cases an assignment order of $a = 1 0$ produced slightly faster calculations, the diference to $a = 8$ is not large. Based on these observations, an extensive tuning only has to be carried out for a single number of particles. From those tuning results, the number of mesh points for other system sizes can be extrapolated. We tested this scheme as follows. The number of mesh points $( m _ { 0 } = 1 1 2 )$ for $N _ { 0 } = 1 0 0 0 0$ particles, a dipolar interaction parameter of $\lambda = 4$ , and a volume fraction of $\phi = 0 . 0 5$ was taken as basis. For all system sizes $N .$ , considered (5 000 to 320 000 particles), the number of mesh points was obtained as

$$
m _ { N } = m _ { 0 } \left( \frac { N } { N _ { 0 } } \right) ^ { \frac { 1 } { 3 } } .\tag{26}
$$

Based on this estimate, the closest m was chosen from the list of mesh sizes considered (Eqn. 24). The timing for this m and an assignment order of $a = 8$ was then compared against the fastest one obtained for the same system size in the full tuning. For $\lambda = 4$ and $\phi = 0 . 0 5$ and for all system sizes above 10 000 particles, the computation time using the estimated m was found to be within five percent of the optimal one obtained in the full tuning for the respective system size. The scheme can even be used for varying volume fractions φ and dipolar interaction parameters λ. Then, however, not only the mesh constant from Eqn. 24 closest to the extrapolated one, but the three closest ones should be considered. In that case, the calculation time was within 15 percent of the optimal one even for the systems with diferent volume fractions and interaction parameters (Tbl. II and Tbl. III) and for the systems with less than 10 000 particles discussed in the previous section.

In practice, after the number of mesh points has been estimated, only a tuning of the Ewald splitting parameter α and the regularization parameter  has to be run, which typically takes less than an hour. This is a low efort compared to a typical soft matter simulation, which runs for millions of time steps.

If no tabulated tuning results are available for extrapolation, it is also possible to employ a simplified version of the full tuning which is based on the assumption that the real space cutof decreases monotoneously with increasing mesh size. This is applied in the next section.



---
> 📄 **Página 10**
---

![](IMG/9eec63ed7a933200b6a6c6c6616f32cca9af181dd316e4644ae74ad7338ab3ed.jpg)  
FIG. 5. Initial configuration of a simple model ferrogel. It consists of a number of flexible chains of magnetic particles. In each node of the network, the ends of six chains are attached.

## VII. APPLICATION TO MAGNETIC GELS

Let us now consider the simulation of a magnetic gel. Since these materials can deform quite strongly in an external magnetic field, and since the simulation is run under open boundary conditions, special care has to be taken. Since the P<sup>2</sup>NFFT method uses a mesh covering the simulation box, the box geometry has to be adapted, when the gel changes its shape. A too large simulation box, where a lot of the mesh does not contain particles, slows down the calculation. On the other hand, the sample should also not leave the simulation box. Moreover, the P<sup>2</sup>NFFT method parameters need to be adapted, when the simulation box is changed. Lastly, the local structure of the material changes considerably in an external magnetic field. This can result in the need for a complete re-tuning of the method after an initial reshaping of the gel.

To illustrate how to cope with these requirements, in this section, we describe a sample simulation protocol. The scripts to run this protocol are provided with this article and at http://github.com/ RudolfWeeber/scafacos\_espressomd\_dipoles. They can be used as a starting point for new projects. The ‘dipoles‘ branch of ScaFaCoS [28] with the commit hash ‘066f753f0572c7397508231cb4fc9432d5aeaf04 is used. The commit hash for ESPResSo is ‘7a0ec981f24de839689f61781581ce6194ecf51d‘.

The three-dimensional gel model used is loosely based on “Model I“ in Refs. [13, 14]. Please note that the model used here is intended as an example application for P<sup>2</sup>NFFT, not as a model suitable for study of ferrogels.

The model gel consists of a network of flexible chains of 14 particles, each. Additional particles are placed in the nodes of the network, so that the ends of six chains are connected to each node. As depicted in Fig. 5, the initial arrangement is part of a simple cubic lattice. The gel is cut in a spherical shape and any dangling chains at the surface are removed. In total, there are 17957 particles in the system. Both, node particles and the particles making up the chains, carry a magnetic moment giving a dipolar interaction parameter of $\lambda = 2$ (Eqn. 20). The particles also interact via a purely repulsive Lennard-Jones potential (WCA-potential [45])

$$
U ( r ) = \left\{ \begin{array} { l r } { { 4 \epsilon \left[ \left( \frac { \sigma } { r } \right) ^ { 1 2 } - \left( \frac { \sigma } { r } \right) ^ { 6 } \right] + \frac { 1 } { 4 } r < 2 ^ { \frac { 1 } { 6 } } \sigma } } \\ { { 0 } } & { { \mathrm { o t h e r w i s e , } } } \end{array} \right\} ,\tag{27}
$$

with $\epsilon = \sigma = 1$ . Neighboring particles in the chains are connected by a harmonic bond

$$
U ( r ) = { \frac { 1 } { 2 } } k r ^ { 2 } ,\tag{28}
$$

with $k ~ = ~ 2 0 0$ The particles are thermalized by a Langevin thermostat, which applies random forces and a velocity dependent friction to the particles [46]. Thermal energy and friction are set to $k T = \gamma = 1$ During the simulation, both, the particles forming the chains and the particles in the network’s nodes can move. The bonds are maintained throughout the simulation.

a. Setup of the simulation model The initial state shown in Fig. 5 is easily constructed but is not yet a realistic representation of a gel in thermal equilibrium. Due to the entropy introduced at thermal energies $k T > 0$ , the polymer chains coil and the network as a whole shrinks. This initial relaxation $( 1 . 5 \cdot 1 0 ^ { 6 }$ time steps of $d t = 0 . 0 1 5 )$ is done without considering the dipolar interactions between the particles, to save computation time.

b. Obtaining suitable $P ^ { 2 } N F F T$ parameters First it is necessary to calculate the exact dipolar forces and torques for the thermalized system via direct summation. This is then used as reference to calculate the error of the $\mathrm { P ^ { 2 } N F F T }$ calculation for a given set of method parameters. Then the tuning is run. For the model gel, we use a simplified version of the tuning procedure described in Sec. IV, which avoids the complex workflow and makes use of a single script. Rather than tuning for diferent mesh sizes in parallel, this is done serially. Assuming a monotone relationship between mesh size and real space cutof (Fig. 4), the highest and lowest candidate mesh sizes m are tuned first to determine the highest and lowest relevant real space cutofs $r _ { \mathrm { c } } .$ . Further mesh sizes are attempted in ascending order, such that the maximum real space cutof to consider can be decreased further. Thus, tuning runs for later in the process will take less time.



---
> 📄 **Página 11**
---

![](IMG/a5da9c227956d156302c402f6e571972c9c37e8fa201020532f9be8e7c2306ed.jpg)  
FIG. 6. Snapshot of the model ferrogel at the end of the simulation. Left: no external field is applied, the gel has a roughly spherical shape. Right: A field of H = 10 is applied along the x-axis. The gel elongates parallel to the field direction and shrinks in the perpendicular one.

c. Running and re-tuning the model Based on the P<sup>2</sup>NFFT parameters obtained by the tuning, the actual simulation – including dipolar interactions –, is run. This is done once for the case without an external magnetic field applied, and once for a field of H = 10. Every ten time steps $( d t \ : = \ : 0 . 0 1 5 )$ is is checked whether the gel is too close to the boundary of the simulation box. If there is a layer of less than two ore more than six particle diameters (σ in Eqn. 27) around the gel, the box is reshaped to a boundary of four diameters. To maintain a good accuracy of the P<sup>2</sup>NFFT calculation, the mesh size m in each Cartesian coordinate is adjusted to recover the mesh density obtained in the tuning process. Without this adjustment, the accuracy of the P<sup>2</sup>NFFT calculations deteriorate significantly.

Due to the presence of the external field and the dipoledipole interactions, the gel changes its shape and inner structure. So, even with the adjustment of the mesh size as the box is re-shaped, there is no guarantee that the initial choice of P<sup>2</sup>NFFT parameters are still a good choice. Hence, the forces and torques obtained by P<sup>2</sup>NFFT have to be compared to an exact calculation using direct summation during a long simulation run.

When no external magnetic field is applied, and the gel stays roughly spherical (left part of Fig. 6), we found that the accuracy after 100 000 time steps is still comparable to the accuracy target of the P<sup>2</sup>NFFT tuning. When, on the other hand, the gel is deformed by an external field, the deviations turn out to be significant, making a retuning of the method after 50 0000 time steps and a simulation of the remaining 50 000 time steps with the new parameters necessary. Images of the model gel both, with and without an external field applied, are shown in Fig. 6.

d. Scripts provided with this article The following scripts are provided with this article and can serve as a starting point for new models

## • run-test.sh

Run a short test version of the simulation protocol described above

## • run-full.sh

Run the full simulation protocol described above.   
This is used to obtain the samples shown in Fig. 6.

• model.py Model class

• gen-system.py Sets up a model gel and thermalizes it

## • add-reference-forces-torques.py

Adds reference forces and torques to a stored particle configuration by means of direct summation of the dipolar interactions

## • tune.py

Tunes the P<sup>2</sup>NFFT method for a given particle configuration including reference forces and torques

## • run.py

Runs the model, calculating dipolar interactions by means of P<sup>2</sup>NFFT



---
> 📄 **Página 12**
---



---
> 📄 **Página 13** *(aprox)*
---

## • get-accuracy.py

Compares the P<sup>2</sup>NFFT results for dipolar interaction to an exact calculation by means of direct summation

## • p2nft common.py

Support methods for P<sup>2</sup>NFFT, e.g., for the retuning and mesh size adapting

## VIII. CONCLUSION AND OUTLOOK

In this article, we provided a brief overview of the P<sup>2</sup>NFFT method for the calculation of dipolar interactions under open boundary conditions. The method is based on the fast Fourier transform for nonequispaced data (NFFT), and yields a scaling of N log N in the number of particles, as compared to the $N ^ { 2 }$ scaling of summing up the dipolar interactions directly. In order to make the NFFT algorithms applicable, the involved long ranged non-periodic functions are periodized based on a polynomial interpolation and finally approximated by trigonometric polynomials.

Furthermore, we have demonstrated the usefulness of the algorithm to magnetic soft matter by showing a sample case, namely the application to a ferrogel simulation. We have developed a tuning procedure based on a comparison to exact results obtained by direct summation, provide a simulation protocol for a magnetic gel model, and explain how to cope with a strong change of sample shape and structure during the simulation.

[1] L. Barsi, A. B¨uki, D. Szabo, and M. Zrinyi. Gels with magnetic properties. Progress in Colloid and Polymer Science, 102:57, 1996.

[2] Z. Varga, J. Feher, G. Filipcsei, and M. Zrinyi. Smart nanocomposite polymer gels. Macromolecular Symposia, 200:93, 2003.

[3] D. Szab´o, G. Szeghy, and M. Zr´ınyi. Shape transition of magnetic field sensitive polymer gels. Macromolecules, 31:6541–6548, September 1998.

[4] C. Gollwitzer, A. Turanov, M. Krekhova, G. Lattermann, I. Rehberg, and R. Richter. Measuring the deformation of a ferrogel in a homogeneous magnetic field. Journal of Chemical Physics, 128:164709, 2008.

[5] T. Mitsumata and S. Ohori. Magnetic polyurethane elastomers with wide range modulation of elasticity. Polymer Chemistry, 2(5):1063–1067, 2011.

[6] S. Odenbach. Microstructure and rheology of magnetic hybrid materials. Archive of Applied Mechanics, 86:1–11, 2016.

[7] R. Ramanujan and L. Lao. The mechanical behavior of smart magnet–hydrogel composites. Smart materials and structures, 15(4):952, 2006.

In summary, we have demonstrated that the $\mathrm { P ^ { 2 } }$ NFFT method is well suited for the simulation of large magnetic soft matter systems with open boundaries. However, due to the efort needed for interpolating onto a regular grid, the method will outperform direct summation for system sizes on the order of 10 000 particles and above. For the application to magnetic gels, large simulations are important, because the material properties in the bulk and surface regions may be diferent. Hence, the surface to bulk ratio of simulations should be comparable to that in experiments. In the future, it may be of interest to of-load part of the calculations, such as the Fourier transforms, onto an accelerator such as a graphics card. Since Fourier transforms perform very well on graphics cards, a considerable speed-up can be expected. Lastly, the P<sup>2</sup>NFFT method is also applicable to systems with mixed periodicity. Then, a diferent tuning scheme is required, as the exact result can no longer be calculated directly.

## ACKNOWLEDGEMENTS

RW, FW, and CH are grateful for financial support from the DFG through the SPP 1681, SFB 716 and cluster of excellence Simtech EXC 310, and to the BW-Unicluster for computing resources. FN, DP and CH gratefully acknowledge support by the German Research Foundation (DFG), project PO 711/12-1 and HO 1108/25-1.

[8] S. Monz, A. Tsch¨ope, and R. Birringer. Magnetic properties of isotropic and anisotropic ${ \mathrm { C o F e _ { 2 } O _ { 4 } } }$ -based ferrogels and their application as torsional and rotational actuators. Physical Review E, 78(2):021404, 2008.

[9] K. Zimmermann, V. Bohm, and I. Zeidis. Vibrationdriven mobile robots based on magneto-sensitive elastomers. In Advanced Intelligent Mechatronics (AIM), 2011 IEEE/ASME International Conference on, pages 730–735. IEEE, 2011.

[10] R. Weeber, M. Hermes, A. M. Schmidt, and C. Holm. Polymer architecture of magnetic gels: a review. Journal of Physics: Condensed Matter, 30(6):063002, 2018.

[11] R. Weeber, P. Kreissl, and C. Holm. Studying the fieldcontrolled change of shape and elasticity of magnetic gels using particle-based simulations. Archive of Applied Mechanics, pages 1–14, 2018.

[12] M. Dudek, B. Grabiec, and K. Wojciechowski. Molecular dynamics sumulations of auxetic ferrogel. Reviews on Advanced Materials Science, 14:167–173, 2007.

[13] R. Weeber, S. Kantorovich, and C. Holm. Deformation mechanisms in 2d magnetic gels studied by computer simulations. Soft Matter, 8:9923–9932, 2012.

[14] R. Weeber, S. Kantorovich, and C. Holm. Ferrogels crosslinked by magnetic nanoparticles – deformation mechanisms in two and three dimensions studied by means of computer simulations. Journal of Magnetism and Magnetic Materials, 383:262–266, 2015.

[15] R. Weeber, S. Kantorovich, and C. Holm. Ferrogels crosslinked by magnetic particles: Field-driven deformation and elasticity studied using computer simulations. Journal of Chemical Physics, 143, 2015.

[16] R. Weeber and C. Holm. Interplay between particle microstructure, network topology and sample shape in magnetic gels – a molecular dynamics simulation study. Arxiv preprint 1704.06578, 2017.

[17] E. Minina, P. S´anchez, C. Likos, and S. Kantorovich. The influence of the magnetic filler concentration on the properties of a microgel particle: zero-field case. Journal of Magnetism and Magnetic Materials, 2017.

[18] O. V. Stolbov, Y. L. Raikher, and M. Balasoiu. Modelling of magnetodipolar striction in soft magnetic elastomers. Soft Matter, 7:8484–8487, 2011.

[19] P. Cremer, H. L¨owen, and A. M. Menzel. Tailoring superelasticity of soft magnetic materials. Applied Physics Letters, 107(17):171903, 2015.

[20] A. Attaran, J. Brummund, and T. Wallmersperger. Development of a continuum model for ferrogels. Journal of Intelligent Material Systems and Structures, page 1045389X16672564, 2016.

[21] P. Metsch, K. A. Kalina, C. Spieler, and M. K¨astner. A numerical study on magnetostrictive phenomena in magnetorheological elastomers. Computational Materials Science, 124:364–374, 2016.

[22] K. A. Kalina, P. Metsch, and M. K¨astner. Microscale modeling and simulation of magnetorheological elastomers at finite strains: A study on the influence of mechanical preloads. International Journal of Solids and Structures, 102:286–296, 2016.

[23] J. J. Cerd\`a, V. Ballenegger, and C. Holm. Particleparticle particle-mesh method for dipolar interactions: On error estimates and eficiency of schemes with analytical diferentiation and mesh interlacing. J. Chem. Phys., 135:184110, 2011.

[24] Y. L. Raikher and O. V. Stolbov. Magnetodeformational efect in ferrogel samples. JMMM, 258/259:477, 2003.

[25] A. Y. Zubarev. On the theory of the magnetic deformation of ferrogels. Soft Matter, 8(11):3174–3179, 2012.

[26] F. Nestler. An NFFT based approach to the eficient computation of dipole-dipole interactions under various periodic boundary conditions. Appl. Numer. Math., 105:25 – 46, 2016.

[27] M. Hofmann, F. Nestler, and M. Pippig. NFFT based Ewald summation for electrostatic systems with charges and dipoles. Appl. Numer. Math., 122:39–65, 2017.

[28] M. Bolten, F. Fahrenberger, R. Halver, F. Heber, M. Hofmann, I. Kabadshow, O. Lenz, M. Pippig, and G. Sutmann. ScaFaCoS, C subroutine library. http://scafacos.github.com/.

[29] A. Arnold, F. Fahrenberger, C. Holm, O. Lenz, M. Bolten, H. Dachsel, R. Halver, I. Kabadshow, F. G¨ahler, F. Heber, J. Iseringhausen, M. Hofmann,

M. Pippig, D. Potts, and G. Sutmann. Comparison of scalable fast methods for long-range interactions. Physical Review E, 88:063308, December 2013.

[30] H. J. Limbach, A. Arnold, B. A. Mann, and C. Holm. ESPResSo – an extensible simulation package for research on soft matter systems. Computer Physics Communications, 174(9):704–727, May 2006.

[31] A. Arnold, O. Lenz, S. Kesselheim, R. Weeber, F. Fahrenberger, D. R¨ohm, P. Koˇsovan, and C. Holm. ESPResSo 3.1 — molecular dynamics software for coarsegrained models. In M. Griebel and M. A. Schweitzer, editors, Meshfree Methods for Partial Diferential Equations VI, volume 89 of Lecture Notes in Computational Science and Engineering, pages 1–23. Springer Berlin Heidelberg, 2013.

[32] P. P. Ewald. Die Berechnung optischer und elektrostatischer Gitterpotentiale. Ann. Phys., 369:253–287, 1921.

[33] A. Dutt and V. Rokhlin. Fast Fourier transforms for nonequispaced data. SIAM J. Sci. Stat. Comput., 14:1368–1393, 1993.

[34] G. Beylkin. On the fast Fourier transform of functions with singularities. Appl. Comput. Harmon. Anal., 2:363– 381, 1995.

[35] G. Steidl. A note on fast Fourier transforms for nonequispaced grids. Adv. Comput. Math., 9:337–353, 1998.

[36] A. J. W. Duijndam and M. A. Schonewille. Nonuniform fast Fourier transform. Geophysics, 64:539–551, 1999.

[37] M. Pippig. PNFFT - Parallel Nonequispaced FFT software library. https://github.com/mpip/pnfft.

[38] F. Nestler. Automated parameter tuning based on RMS errors for nonequispaced FFTs. Adv. Comput. Math., 42(4):889–919, 2016.

[39] M. Pippig. Massively Parallel, Fast Fourier Transforms and Particle-Mesh Methods. Dissertation. Universit¨atsverlag Chemnitz, 2015.

[40] D. Potts and G. Steidl. Fast summation at nonequispaced knots by NFFTs. SIAM J. Sci. Comput., 24:2013–2037, 2003.

[41] M. Fenn and G. Steidl. Fast NFFT based summation of radial functions. Sampl. Theory Signal Image Process., 3:1–28, 2004.

[42] F. Nestler, M. Pippig, and D. Potts. Fast Ewald summation based on NFFT with mixed periodicity. J. Comput. Phys., 285:280–315, 2015.

[43] Z. W. Wang and C. Holm. Estimate of the cutof errors in the Ewald summation for dipolar systems. J. Chem. Phys., 115:6277–6798, 2001.

[44] J. J. Cerd\`a, V. Ballenegger, O. Lenz, and C. Holm. P3M algorithm for dipolar interactions. J. Chem. Phys., 129:234104, 2008.

[45] J. D. Weeks, D. Chandler, and H. C. Andersen. Role of repulsive forces in determining the equilibrium structure of simple liquids. The Journal of Chemical Physics, 54:5237, 1971.

[46] R. Kubo. The fluctuation-dissipation theorem. Reports on Progress in Physics, 29(1):255–284, 1966.