---
pdf_source: 'he-2015-volume-preserving-charged-particles.pdf'
converted_at: '2026-12-24T05:26:14.001833'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 134.82
---



---
> 📄 **Página 1**
---

# Explicit non-canonical symplectic algorithms for charged particle dynamics

Yang He,<sup>1,</sup> <sup>2</sup> Yajuan Sun,<sup>3</sup> Zhaoqi Zhou,<sup>3</sup> Jian Liu,<sup>1,</sup> <sup>2</sup> and Hong Qin<sup>1,</sup> <sup>4</sup>

arXiv:1509.07794v1 [physics.comp-ph] 25 Sep 2015

<sup>1</sup>School of Nuclear Science and Technology and Department of Modern Physics,

University of Science and Technology of China, Hefei, Anhui 230026, China

<sup>2</sup>Key Laboratory of Geospace Environment, CAS, Hefei, Anhui 230026, China

<sup>3</sup>LSEC, Academy of Mathematics and Systems Science,

Chinese Academy of Sciences, P.O.Box 2719, Beijing 100190, China

<sup>4</sup>Plasma Physics Laboratory, Princeton University, Princeton, NJ 0854

## Abstract

We study the non-canonical symplectic structure, or K-symplectic structure inherited by the charged particle dynamics. Based on the splitting technique, we construct non-canonical symplectic methods which is explicit and stable for the long-term simulation. The key point of splitting is to decompose the Hamiltonian as four parts, so that the resulting four subsystems have the same structure and can be solved exactly. This guarantees the K-symplectic preservation of the numerical methods constructed by composing the exact solutions of the subsystems. The error convergency of numerical solutions is analyzed by means of the Darboux transformation. The numerical experiment display the long-term stability and eficiency for these methods.



---
> 📄 **Página 2**
---

## I. INTRODUCTION

In the application of magnetized plasmas, the motion of charged particles under the influence of electromagnetic fields is the most fundamental process. The long-term simulation of the dynamics with better accuracy is significant for various multi-timescale problems, such as particles in tokamaks. It is a recent successful development to apply the idea of geometric numerical methods [5] in simulating the dynamics of charged particle equations. In [1, 2], according to the volume-preserving nature of the charged particle system the (high-order) numerical methods have been constructed in order to preserve the volume in phase space. Compared with the standard methods such as the fourth order Runge-Kutta method, this kind of volume-preserving numerical methods can bound the errors of conservative laws of the given system, and yield accurate numerical result over long time.

In a given electromagnetic field $\mathbf { E } ( \mathbf { x } )$ and $\mathbf { B } ( \mathbf { x } )$ , the motion of a single particle admits the Lorentz force law with which the dynamical system can be described as

$$
{ \dot { \mathbf { x } } } = \mathbf { v } , \quad m { \dot { \mathbf { v } } } = q \left( \mathbf { E } ( \mathbf { x } ) + \mathbf { v } \times \mathbf { B } ( \mathbf { x } ) \right) .\tag{1}
$$

It is well known that the system has a canonical structure in coordinates $( \mathbf { x } , \mathbf { p } ) [ 2 ]$ . However, generally classical canonical symplectic methods for this system can not be implemented explicitly. Notice that Eqs. (1) itself is separable and equipped with a non-canonical symplectic structure. It motivates us to construct a new kind of explicit numerical methods based on this property.

With this purpose, we rewrite (1) as

$$
\left( \begin{array} { c c } { - q \hat { \mathbf B } ( \mathbf x ) - m I } \\ { m I } & { 0 } \end{array} \right) \left( \begin{array} { c } { \dot { \mathbf x } } \\ { \dot { \mathbf v } } \end{array} \right) = \left( \begin{array} { c } { q \nabla \varphi ( \mathbf x ) } \\ { m \mathbf v } \end{array} \right) ,\tag{2}
$$

where $\begin{array} { r } { \hat { \bf B } ( { \bf x } ) = \left( \begin{array} { c c c } { 0 } & { - B _ { 3 } ( { \bf x } ) } & { B _ { 2 } ( { \bf x } ) } \\ { B _ { 3 } ( { \bf x } ) } & { 0 } & { - B _ { 1 } ( { \bf x } ) } \\ { - B _ { 2 } ( { \bf x } ) } & { B _ { 1 } ( { \bf x } ) } & { 0 } \end{array} \right) } \end{array}$ is defined by the magnetic field B. It is in a more compact form as

$$
\dot { \mathbf { z } } = K ^ { - 1 } ( { \mathbf { z } } ) \nabla H ( \mathbf { z } ) ,\tag{3}
$$

with $\mathbf z ~ = ~ [ \mathbf x ^ { \top } , \mathbf v ^ { \top } ] ^ { \top } , ~ K ( \mathbf z )$ the skew-symmetric matrix on the left side of Eq. (1), and $H ( \mathbf { x } , \mathbf { v } ) = m \mathbf { v } \cdot \mathbf { v } / 2 + q \varphi ( \mathbf { x } )$ the energy. Denote a two-form in phase space $\displaystyle ( \mathbf { x } , \mathbf { v } )$ with the entries of $K ( \mathbf { z } )$ as

$$
\Omega = q / 2 \mathrm { d } \mathbf { x } \wedge \hat { \mathbf { B } } ( \mathbf { x } ) \mathrm { d } \mathbf { x } + m \mathrm { d } \mathbf { x } \wedge \mathrm { d } \mathbf { v } .\tag{4}
$$



---
> 📄 **Página 3**
---

It is clear from (4) that $\mathrm { d } \Omega = 0$ for $\nabla \cdot \mathbf { B } ( \mathbf { x } ) = 0$ . Thus, the skew-symmetric matrix $K ( \mathbf { z } )$ defines a non-canonical symplectic structure in $\displaystyle ( \mathbf { x } , \mathbf { v } )$ . This implies that the phase flow $\varphi _ { t } : \mathbf { z } \mapsto \varphi _ { t } ( \mathbf { z } )$ of system (3) preserves the K-symplectic structure, which is

$$
\frac { d } { d t } \mathrm { d } \varphi _ { t } ( \mathbf { z } ) \wedge K ( \varphi _ { t } ( \mathbf { z } ) ) \mathrm { d } \varphi _ { t } ( \mathbf { z } ) = 0 .\tag{5}
$$

The purpose of the current work is to present a class of explicit K-symplectic structurepreserving methods. They are constructed using the Hamiltonian splitting which decomposes the given system as several solvable subsystems. We organize the paper as follows. In section 2, we present the construction of K-symplectic numerical methods based on splitting technique. We also provide the theoretical results on error of numerical solutions by Darboux transformation. Experiments are shown in section 3. Section 4 concludes this paper. For simplicity, in the following discussions the equations are all normalized.

## II. K-SYMPLECTIC STRUCTURE-PRESERVING METHODS

We start this section by introducing a definition of K-symplectic structure-preserving methods.

Definition II.1. A numerical method ${ \bf z } _ { n + 1 } = \varphi _ { h } ( { \bf z } _ { n } )$ applied to system (3) is called $K \cdot$ symplectic structure-preserving if it satisifes

$$
\mathrm { d } \varphi _ { h } ( \mathbf { z } _ { n } ) \wedge K ( \varphi _ { h } ( \mathbf { z } _ { n } ) ) \mathrm { d } \varphi _ { h } ( \mathbf { z } _ { n } ) = \mathrm { d } \mathbf { z } _ { n } \wedge K ( \mathbf { z } _ { n } ) \mathrm { d } \mathbf { z } _ { n } ,\tag{6}
$$

or, alternatively

$$
\left( \frac { \partial \varphi _ { h } } { \partial \mathbf { z } _ { n } } \right) ^ { \top } K ( \varphi _ { h } ( \mathbf { z } _ { n } ) ) \frac { \partial \varphi _ { h } } { \partial \mathbf { z } _ { n } } = K ( \mathbf { z } _ { n } ) .\tag{7}
$$

It is clear that (6) is a discretization of (5). The questions arises as to how the $K \mathfrak { - }$ symplectic-preserving numerical methods can be constructed. Already it is known that the traditional numerical methods can not, in general, preserve the K-symplectic structure. Nevertheless, possible construction can be accomplished if the concerned system can be split as several solvable subsystems which share the same structure as the original system. Due to this, we rewrite the Hamiltonian as

$$
H ( \mathbf { x } , \mathbf { v } ) = \frac { 1 } { 2 } \sum _ { i = 1 } ^ { 3 } v _ { i } ^ { 2 } + \varphi ( \mathbf { x } ) : = \sum _ { i = 1 } ^ { 3 } H _ { v _ { i } } + H _ { \varphi } .
$$



---
> 📄 **Página 4**
---

The Lorenz force system is, therefore, equivalent to

$$
\dot { \mathbf { z } } = \sum _ { i = 1 } ^ { 3 } K ^ { - 1 } ( \mathbf { z } ) \nabla H _ { v _ { i } } + K ^ { - 1 } ( \mathbf { z } ) \nabla H _ { \varphi } .\tag{8}
$$

This leads to four subsystems possessing the same structure (5). It is observed that all the subsystems can be solved explicitly. The solutions are displayed as below.

Firstly we consider the dynamics generated by $H _ { \varphi }$ , it is

$$
\begin{array} { r l } & { \dot { \mathbf { x } } = \mathbf { 0 } , } \\ & { } \\ & { \dot { \mathbf { v } } = \mathbf { E } ( \mathbf { x } ) . } \end{array}\tag{9}
$$

It is obviously an integrable system. From the point $\mathbf { z } ( t ) = ( \mathbf { x } ( t ) , \mathbf { v } ( t ) )$ , the exact solution flow of this subsystem denoted by $\mathbf { z } ( t + h ) = \phi _ { h } ^ { H _ { \varphi } } ( \mathbf { z } ( t ) )$ is

$$
\left\{ \begin{array} { l l } { \mathbf { x } ( t + h ) = \mathbf { x } ( t ) , } \\ { \mathbf { v } ( t + h ) = \mathbf { v } ( t ) + h \mathbf { E } ( \mathbf { x } ( t ) ) . } \end{array} \right.\tag{10}
$$

For a given $i \ ( i = 1 , 2 , 3 )$ , the subsystem associated with $H _ { v _ { i } }$ is

$$
\begin{array} { l } { { \displaystyle { \dot { \bf x } } = v _ { i } { \bf e } _ { i } } , } \\ { ~ } \\ { { \displaystyle { \dot { \bf v } } = v _ { i } \sum _ { j = 1 } ^ { 3 } { \hat { B } _ { i j } ( { \bf x } ) } { \bf e } _ { j } } , } \end{array}\tag{11}
$$

where $\mathbf { e } _ { i }$ is the three-dimensional vector with the i-th element being 1, and $\hat { B } _ { i j }$ is the entry in the ith row and jth column of $\hat { \bf B }$ . As $v _ { i }$ is constant along time, the subsystem is also exactly solvable. From the given point $( { \bf x } ( t ) , { \bf v } ( t ) )$ , the solution of the subsystem (11) denoted by $\mathbf { z } ( t + h ) = \phi _ { h } ^ { H _ { v _ { i } } } ( \mathbf { z } ( t ) )$ is

$$
\left\{ \begin{array} { l l } { \displaystyle \mathbf { x } ( t + h ) = \mathbf { x } ( t ) + h v _ { i } ( t ) \mathbf { e } _ { i } , } \\ { \displaystyle \mathbf { v } ( t + h ) = \mathbf { v } ( t ) + \sum _ { l = 1 } ^ { 3 } \mathbf { e } _ { l } \int _ { x _ { i } ( t ) } ^ { x _ { i } ( t ) + h v _ { i } ( t ) } \hat { B } _ { i l } ( \mathbf { x } ( t ) ) d x _ { i } , } \end{array} \right.\tag{12}
$$

More specifically, when i = 1 the solution is

$$
\begin{array} { r l } & { \mathbf { x } ( t + h ) = \mathbf { x } ( t ) + h v _ { 1 } ( t ) \mathbf { e } _ { 1 } , } \\ & { } \\ & { \mathbf { v } ( t + h ) = \mathbf { v } ( t ) + F _ { 2 } ^ { ( 1 ) } ( \mathbf { x } ( t ) , \mathbf { v } ( t ) , h ) \mathbf { e } _ { 2 } + F _ { 3 } ^ { ( 1 ) } ( \mathbf { x } ( t ) , \mathbf { v } ( t ) , h ) \mathbf { e } _ { 3 } , } \end{array}
$$

where $\begin{array} { r } { F _ { 2 } ^ { ( 1 ) } ( \mathbf { x } , \mathbf { v } , h ) = - \int _ { x _ { 1 } } ^ { x _ { 1 } + h v _ { 1 } } B _ { 3 } ( \xi , x _ { 2 } , x _ { 3 } ) d \xi } \end{array}$ and $\begin{array} { r } { F _ { 3 } ^ { ( 1 ) } ( \mathbf { x } , \mathbf { v } , h ) = \int _ { x _ { 1 } } ^ { x _ { 1 } + h v _ { 1 } } B _ { 2 } ( \xi , x _ { 2 } , x _ { 3 } ) d \xi . } \end{array}$ We note that the integrals in Eq. (12) should be evaluated exactly, which is feasible when the magnetic field is given in terms of familiar functions. When the integrals cannot be evaluated exactly, we can chose a discretization of the magnetic field such that the integrals can be exactly evaluated under this discretization. For example, we can discretize the magnetic field on a Cartesian grid using piece-wise polynomials. Then the non-canonical symplectic structure associated with a given discretized magnetic field is preserved exactly by $\boldsymbol { \phi } _ { h } ^ { H _ { v _ { i } } }$ . In practice, the magnetic field is often specified discretely.



---
> 📄 **Página 5**
---

By composing the solutions in Eqs. (10) and (12) of the four subsystems, we obtain a K-symplectic method for the Lorenz force system (3) with the accuracy of order 1 as

$$
\Phi _ { h } ^ { 1 } = \phi _ { h } ^ { H _ { v _ { 1 } } } \circ \phi _ { h } ^ { H _ { v _ { 2 } } } \circ \phi _ { h } ^ { H _ { v _ { 3 } } } \circ \phi _ { h } ^ { H _ { \varphi } } .\tag{13}
$$

The K-symplectic method up to second order accuracy can be gained by a symmetric composition, which is

$$
\Phi _ { h } ^ { 2 } = \phi _ { h / 2 } ^ { H _ { v _ { 1 } } } \circ \phi _ { h / 2 } ^ { H _ { v _ { 2 } } } \circ \phi _ { h / 2 } ^ { H _ { v _ { 3 } } } \circ \phi _ { h } ^ { H _ { \varphi } } \circ \phi _ { h / 2 } ^ { H _ { v _ { 3 } } } \circ \phi _ { h / 2 } ^ { H _ { v _ { 2 } } } \circ \phi _ { h / 2 } ^ { H _ { v _ { 1 } } } .\tag{14}
$$

By definition II.1, it is clear that the methods (13) and (14) are K-symplectic because of the group property. Furthermore, it is possible to increase the accuracy of the numerical methods by various compositions [3, 5]. It is obvious that the numerical methods (13) and (14) presented here are all explicit and easy to compute.

Taking the determinate of (7) on both sides, we get

$$
\operatorname* { d e t } \left( \frac { \partial \varphi _ { h } } { \partial \mathbf { z } _ { n } } \right) ^ { 2 } \operatorname* { d e t } ( K ( \varphi _ { h } ( \mathbf { z } _ { n } ) ) ) = \operatorname* { d e t } ( K ( \mathbf { z } _ { n } ) ) .
$$

The above equality provides det $\begin{array} { r } { \left( \frac { \partial \varphi _ { h } } { \partial \mathbf { z } _ { n } } \right) = 1 } \end{array}$ via using the definition of $K ( z )$ . This implies that for the Lorentz force system the K-symplectic method is also volume-preserving.

By Darboux’s theorem, there exists a coordinate transformation ${ \bf z } = T ( { \bf y } )$ such that a non-canonical system (3) can be turned into a canonical system

$$
\dot { \mathbf { y } } = J ^ { - 1 } \nabla \bar { H } ( \mathbf { y } ) ,\tag{15}
$$

where ${ \bar { \cal H } } ( \mathbf { y } ) = { \cal H } ( T ( \mathbf { y } ) )$ . Under the coordinate transformation, a K-symplectic numerical method (7) is also transformed to a symplectic method. As $\bar { H } ( \mathbf { y } ) = H ( T ( \mathbf { y } ) ) = H ( \mathbf { z } )$ , under the conditions of Theorem IV.8.1 in [5] we have the numerical energy error estimate for the K-symplectic methods of order p

$$
H ( \mathbf { z } _ { n } ) = H ( \mathbf { z } _ { 0 } ) + \mathcal { O } ( h ^ { p } ) , \quad n h \leq e ^ { h _ { 0 } / 2 h } .\tag{16}
$$



---
> 📄 **Página 6**
---

Assume that the transformation function $T$ is bounded, under the condition of Theorem X.3.1 we have the following error estimate for the numerical solution

$$
| | \mathbf { z } _ { n } - \mathbf { z } ( t ) | | \leq C t h ^ { p } , \quad { \mathrm { f o r ~ } } t = n h \leq h ^ { - p } .\tag{17}
$$

These results guarantee that the K-symplectic methods can bound the energy error over exponentially long time. Moreover, the global solution error is restricted to linear growth, which is much smaller than the quadratic or exponential error growth of standard methods.

## III. NUMERICAL EXPERIMENTS

In this section, we test the non-canonical symplectic methods presented in the above section by simulating the charged particle dynamics in a given electromagnetic field. We consider the two dimensional dynamics of a charged particle under the symmetric static electromagnetic field,

$$
\mathbf { B } = R \mathbf { e } _ { 3 } , \quad \mathbf { E } = \frac { 1 0 ^ { - 2 } } { R ^ { 3 } } ( x _ { 1 } \mathbf { e } _ { 1 } + x _ { 2 } \mathbf { e } _ { 2 } )\tag{18}
$$

where $R = \sqrt { x _ { 1 } ^ { 2 } + x _ { 2 } ^ { 2 } }$ . In the implementation of the numerical method (13) or (14), it is noticed from (12) that we need to calculate an integral of the magnetic field B. It usually can be computed explicitly. In this example, integrating B with respect to $x _ { 1 }$ gives

$$
\int _ { x _ { 1 } - t v _ { 1 } } ^ { x _ { 1 } } B _ { 3 } ( \xi , x _ { 2 } , x _ { 3 } ) d \xi = f ( x _ { 1 } , x _ { 2 } ) - f ( x _ { 1 } - t v _ { 1 } , x _ { 2 } )
$$

$$
\mathrm { w i t h ~ } f ( x _ { 1 } , x _ { 2 } ) = x _ { 1 } \sqrt { { x _ { 1 } } ^ { 2 } + { x _ { 2 } } ^ { 2 } } / 2 + { x _ { 2 } } ^ { 2 } \ln \left( x _ { 1 } + \sqrt { { x _ { 1 } } ^ { 2 } + { x _ { 2 } } ^ { 2 } } \right) / 2 .
$$

Firstly, we illustrate the long-term behavior of a second order non-canonical symplectic method, compared with the traditional 4-th order Runge-Kutta method. The initial position and velocity are taken as $\mathbf { x } _ { 0 } = - \mathbf { e } _ { 2 }$ and $\mathbf { v } _ { 0 } = 0 . 2 \mathbf { e } _ { 1 } + 0 . 1 \mathbf { e } _ { 2 }$ . With the step size $h = \pi / 1 0$ 2 we perform the two methods over the time $[ 0 , 2 \times 1 0 ^ { 4 } h ]$

In Fig. 1(a) and (b), numerical orbits of the two methods from the 190000-th step are plotted. Theoretical analysis shows that the particle’s orbit is a spiraling circle with constant radius, where the large circle corresponds to the drift of the guiding center, and the small circle is the fast-scale gyromotion. From Fig. 1(a) it is observed that after long computation time the 2nd order K-symplectic method still gives a correct orbit, while in Fig. 1(b) the 4-th order RK method fails because of the dissipated numerical gyromotion. This can be explained partly by their performances at the energy. The obvious energy damping by the 4nd order Runge-Kutta method is demonstrated in Fig. 1(c). On the contrary, the second order K symplectic numerical method can bound the energy up to error $h ^ { 2 }$ (see Figs.1(c), 2(b)) which agrees with the theoretical error analysis. In Fig.1(d), we show the error growth of the numerical solution along with the simulation time. The step size is chosen to be $h = 0 . 2 3 \pi$ . It can be seen that the error caused by the Runge-kutta method is smaller at the first few steps, but grows larger than that of the K-symplectic method rapidly.



---
> 📄 **Página 7**
---

![](IMG/3ab04ba8d2d5f377cfa6fdc1baeda24b7e6c96c5875be0bec5da71cdf098b4ed.jpg)  
(a)

![](IMG/20238f87199272979e42abf85b3c338ad15893b6089f0f7eeb7e2058e9ccc72d.jpg)  
(b)

![](IMG/008a3b763d7319e6c19ff8f417fb356ae8bef032c3030dfd163a045d8afb36c3.jpg)  
(c)

![](IMG/f268d4773316a06f2add678f4ede1ae4495991297c9d51556bef45bae621c9fe.jpg)  
(d)  
Figure 1. (a) Numerical orbits of the 2nd order K-symplectic method from the 190000-th step. (b) Numerical orbits of the 4th order RK method from the 190000-th step. (c) Energy error of the two methods as a function of the computing steps till the 20000-th step. (d) Solution error as a function of the computing steps, the step size in this sub-figure is $h = 0 . 2 3 \pi$

Next, we study the accuracy and computing amount of the K-symplectic methods. Fig.2(a) displays the solution error as a function of the computing cost. When the requirement on solution error is smaller than 1%, the second order method needs less computing time and is more eficient than the first order method.



---
> 📄 **Página 8**
---

![](IMG/78d5b626bebbeb5e917d71643b50b433ec509a750f5f119b816e12d37b3ff962.jpg)  
(a)

![](IMG/520cf6e87434cbb0d70f1e0caaed90d3f2842bd745f023f8b5930a5391f399b0.jpg)  
(b)  
Figure 2. (a) Solution error as a function of the computing time. (b) Error of the numericl energy as a function of the step size h.

## IV. CONCLUSION

In this paper, we have constructed numerical methods for the Lorentz force system focusing on its K-symplectic structure. As there exists a Darboux transformation such that the K-symplectic structure can be turned into the standard symplectic structure, the error analysis for the canonical numerical methods can be generalized to the K-symplectic numerical methods. However, the Darboux transformation usually is not able to be expressed explicitly. Thus, it is generally not easy to design the K-symplectic numerical methods. For our study, we decompose successfully the Lorentz force system as four subsystems which can be solved explicitly. The resulting numerical methods by composing the exact solutions of the four subsystems naturally preserve the K-symplectic structure. The numerical experiment shows the superior long-term performances of the new derived numerical methods. More theoretical and numerical analysis of the K-symplectic methods will be reported in future publications. The splitting idea has been generalized to construct the numerical methods for the Vlasov-Maxwell equations in [6].

## ACKNOWLEDGMENTS.

This research was supported by the Fundamental Research Funds for the Central Universities (WK2030040057), the National Natural Science Foundation of China (11271357, 11261140328, 11305171, 11321061), by the CAS Program for Interdisciplinary Collabora-



---
> 📄 **Página 9**
---

tion Team, and the ITER-China Program (2013GB111000, 2014GB124005, 2015GB111003), JSPS-NRF-NSFC A3 Foresight Program in the field of Plasma Physics (NSFC-11261140328).

[1] Y. He, Y. Sun, J. Liu, H. Qin, Volume-preserving algorithms for charged particle dynamics, J. Comput. Phys. 281 (2015) 135–147.

[2] Y. He, Y. Sun, J. Liu, H. Qin, Higher order volume-preserving schemes for charged particle dynamics, submitted.

[3] R. I. McLachlan, G. R. W. Quispel, Splitting methods, Acta Numer. 11 (2002) 341–434.

[4] S. A. Chin, Symplectic and energy-preserving algorithms for solving magnetic field trajectories, Phy. Rev. E 77 (2008) 066401.

[5] E. Hairer, C. Lubich, and G. Wanner, Geometric Numerical Integration: Structure-preserving algorithms for ordinary diferential equations, 2nd Edition, Springer-Verlag, Berlin, 2006.

[6] Y. He, H. Qin, Y. Sun, J. Xiao, R. Zhang, J. Liu, Hamiltonian time integrators for Vlasov-Maxwell equations, submitted.