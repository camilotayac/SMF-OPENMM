---
pdf_source: 'wang-2018-exponential-energy-preserving-magnetic.pdf'
converted_at: '2026-12-24T12:51:14.424333'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 524.74
---



---
> 📄 **Página 1**
---

# Exponential energy-preserving methods for charged-particle dynamics in a strong and constant magnetic field

arXiv:1812.11038v1 [math.NA] 28 Dec 2018

Bin Wang

December 31, 2018

## Abstract

In this paper, exponential energy-preserving methods are formulated and analysed for solving charged-particle dynamics in a strong and constant magnetic field. The resulting method can exactly preserve the energy of the dynamics. Moreover, it is shown that the magnetic moment of the considered system is nearly conserved over a long time along this exponential energy-preserving method, which is proved by using modulated Fourier expansions. Other properties of the method including symmetry and convergence are also studied. An illustrated numerical experiment is carried out to demonstrate the long-time behaviour of the method.

Keywords: charged-particle dynamics, exponential energy-preserving methods, modulated Fourier expansions, long-time conservation, strong and constant magnetic field

MSC: 65L06, 65P10, 78A35, 78M25.

## 1 Introduction

In this paper, we derive and analyse energy-preserving methods for charged-particle dynamics in a strong and constant magnetic field

$$
\begin{array} { r } { \ddot { x } = \dot { x } \times \frac { 1 } { \epsilon } B + F ( x ) , x ( t _ { 0 } ) = x _ { 0 } , \dot { x } ( t _ { 0 } ) = \dot { x } _ { 0 } , t \in [ t _ { 0 } , T ] , } \end{array}\tag{1}
$$

where $\ b { x } ( t ) \in \mathbb { R } ^ { 3 }$ describes the position of a particle, $B = \nabla _ { x } \times A ( x )$ is a constant magnetic field with the vector potential $\begin{array} { r } { A ( x ) = - \frac { 1 } { 2 } x \times B \in \mathbb { R } ^ { 3 } } \end{array}$ and $F ( x ) = - \nabla _ { x } U ( x )$ is an electric field with the scalar potential $U ( x )$ . Following [15], we are devoted to the situation of a small positive acaling parameter \$0 < \epsilon \ll 1$ and assume that $| B | \ge 1$ in the Euclidean norm. The energy of this dynamics is given by

$$
E ( x , v ) = \frac { 1 } { 2 } \left| v \right| ^ { 2 } + U ( x ) ,\tag{2}
$$

where $v = { \dot { x } }$ is the velocity of the particle. Denote the constant vector B by $B = ( B _ { 1 } , B _ { 2 } , B _ { 3 } ) ^ { \intercal }$ with $B _ { i } \in \mathbb { R }$ for $i = { 1 , 2 , 3 }$ . By the definition of the cross product, we obtain ${ \dot { x } } \times B = { \tilde { B } } { \dot { x } }$ , where B<sup>˜</sup> is a skew symmetric matrix

$$
\tilde { B } = \left( \begin{array} { c c c } { { 0 } } & { { B _ { 3 } } } & { { - B _ { 2 } } } \\ { { - B _ { 3 } } } & { { 0 } } & { { B _ { 1 } } } \\ { { B _ { 2 } } } & { { - B _ { 1 } } } & { { 0 } } \end{array} \right) .
$$

<sup>∗</sup>School of Mathematical Sciences, Qufu Normal University, Qufu 273165, P.R.China; Mathematisches Institut, University of T¨ubingen, Auf der Morgenstelle 10, 72076 T¨ubingen, Germany. E-mail: wang@na.uni-tuebingen.de



---
> 📄 **Página 2**
---

The system (1) as well as $v = { \dot { x } }$ can be rewritten as

$$
\begin{array} { r } { \dot { x } = v , \ \dot { v } = \frac { 1 } { \epsilon } \tilde { B } v + F ( x ) . } \end{array}\tag{3}
$$

With the analysis given in [1, 4], it is well known that the magnetic moment

$$
I ( x , v ) = \frac { \left| v _ { \perp } \right| ^ { 2 } } { 2 \left| B \right| } = \frac { 1 } { 2 \left| \tilde { B } \right| ^ { 3 } } \left| \tilde { B } v \right| ^ { 2 }\tag{4}
$$

is an adiabatic invariant, where $\begin{array} { r } { \boldsymbol { v } _ { \perp } = \frac { \boldsymbol { v } \times \boldsymbol { B } } { | \boldsymbol { B } | } } \end{array}$ is orthogonal to B and $| \tilde { B } | = \sqrt { B _ { 1 } ^ { 2 } + B _ { 2 } ^ { 2 } + B _ { 3 } ^ { 2 } }$ . Recently, it has been shown in [15] that this quantity is nearly conserved over long time scales, which is proved by using the technique of modulated Fourier expansion with state-dependent frequencies and eigenvectors.

Charged-particle dynamics have been received much attention for a long time $( \mathrm { s e e } , \mathrm { e . g . } \ [ 1 , 4 ] )$ and many efective methods have been developed for solving this system. The Boris method was presented in [2] and it was researched further in [8, 13, 26]. Various other kinds of methods have also been researched for charged-particle dynamics, such as volume-preserving algorithms in [17], symplectic or K-symplectic algorithms in [18, 29, 33, 35], and symmetric multistep methods in [14]. It is worth mentioning that, more recently, a variational integrator has been studied in [15] for solving charged-particle dynamics in a strong magnetic field. In this paper we are interested in the formulation and analysis of energy-preserving (EP) methods when applied to charged-particle dynamics in a strong and constant magnetic field.

For the energy-preserving methods, there have been a lot of studies on this topic. Many diferent EP methods have been presented and analysed, such as the average vector field (AVF) method (see, e.g. [5, 27]), discrete gradient methods (see, e.g. [23]), Hamiltonian Boundary Value Methods (see, e.g. [3]), EP collocation methods (see, e.g. [10]) and trigonometric/exponential EP methods (see, e.g. [21, 31, 34]). Based on these work, we will derive and analyse novel EP integrators for charged-particle dynamics in a strong and constant magnetic field. The long time magnetic moment conservation of the new integrator will also be researched via its modulated Fourier expansion. The technique of modulated Fourier expansion was firstly given in [11] and then it has been successfully used in the study of long-time behaviour for numerical methods/diferential equations (see, e.g. [6, 7, 9, 12, 16, 28]).

The rest of this paper is organized as follows. In Section 2, we first formulate the scheme of the method and then prove that it is symmetric. In Section 3, two main results concerning energy preservation and magnetic moment preservation are presented and a numerical experiment is reported to support these results. The proofs of the two main results are given in Sections 4-5, respectively. The concluding remarks of this paper are given in the last section.

## 2 Formulation of the method

In order to efectively solve the system (3), we consider the following method.

Definition 2.1 The exponential energy-preserving method for solving (3) is defined by:

$$
\left\{ \begin{array} { l l } { x _ { n + 1 } = x _ { n } + h \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) v _ { n } + h ^ { 2 } \varphi _ { 2 } ( \frac { h } { \epsilon } \tilde { B } ) \int _ { 0 } ^ { 1 } F \big ( x _ { n } + \sigma ( x _ { n + 1 } - x _ { n } ) \big ) d \sigma , } \\ { v _ { n + 1 } = e ^ { \frac { h } { \epsilon } \tilde { B } } v _ { n } + h \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) \int _ { 0 } ^ { 1 } F \big ( x _ { n } + \sigma ( x _ { n + 1 } - x _ { n } ) \big ) d \sigma , } \end{array} \right.\tag{5}
$$



---
> 📄 **Página 3**
---

where h is a stepsize and the ϕ-functions are defined by

$$
\varphi _ { 0 } ( z ) = e ^ { z } , \varphi _ { k } ( z ) = \int _ { 0 } ^ { 1 } e ^ { ( 1 - \sigma ) z } \frac { \sigma ^ { k - 1 } } { ( k - 1 ) ! } d \sigma , k = 1 , 2 .\tag{6}
$$

We denote this method by EEP.

Remark 2.2 It is noted that this kind of method belongs to exponential integrators, which have been widely developed and researched for solving highly oscillatory systems (see, e.g. [19, 20, 21, 24, 30, 32]).

## Proposition 2.3 The EEP integrator (5) is symmetric.

Proof Exchanging $( x _ { n } , v _ { n } )  ( x _ { n + 1 } , v _ { n + 1 } )$ and $h  - h$ in (5) yields

$$
\left\{ \begin{array} { l l } { x _ { n } = x _ { n + 1 } - h \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) v _ { n + 1 } + h ^ { 2 } \varphi _ { 2 } ( - \frac { h } { \epsilon } \tilde { B } ) \int _ { 0 } ^ { 1 } F \bigl ( x _ { n } + \sigma ( x _ { n + 1 } - x _ { n } ) \bigr ) d \sigma , } \\ { v _ { n } = e ^ { - \frac { h } { \epsilon } \tilde { B } } v _ { n + 1 } - h \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) \int _ { 0 } ^ { 1 } F \bigl ( x _ { n } + \sigma ( x _ { n + 1 } - x _ { n } ) \bigr ) d \sigma , } \end{array} \right.\tag{7}
$$

where the following fact has been used

$$
\int _ { 0 } ^ { 1 } F \bigl ( x _ { n + 1 } + \sigma ( x _ { n } - x _ { n + 1 } ) \bigr ) d \sigma = \int _ { 0 } ^ { 1 } F \bigl ( x _ { n } + \sigma ( x _ { n + 1 } - x _ { n } ) \bigr ) d \sigma .
$$

We thus obtain

$$
v _ { n + 1 } = e ^ { { \frac { h } { \epsilon } } { \tilde { B } } } v _ { n } + h e ^ { { \frac { h } { \epsilon } } { \tilde { B } } } \varphi _ { 1 } ( - { \frac { h } { \epsilon } } { \tilde { B } } ) { \mathcal { Z } } = e ^ { { \frac { h } { \epsilon } } { \tilde { B } } } v _ { n } + h \varphi _ { 1 } ( { \frac { h } { \epsilon } } { \tilde { B } } ) { \mathcal { Z } }
$$

by considering the second formula of (7). Inserting this into the first formula of (7), we get

$$
\begin{array} { r l } { x _ { n + 1 } } & { = x _ { n } + h \varphi _ { 1 } \bigl ( - \frac { h } { \epsilon } \tilde { B } \bigr ) v _ { n + 1 } - h ^ { 2 } \varphi _ { 2 } \bigl ( - \frac { h } { \epsilon } \tilde { B } \bigr ) \mathscr { Z } } \\ & { = x _ { n } + h \varphi _ { 1 } \bigl ( - \frac { h } { \epsilon } \tilde { B } \bigr ) e ^ { \frac { h } { \epsilon } \tilde { B } } v _ { n } + h ^ { 2 } \bigl ( \varphi _ { 1 } \bigl ( - \frac { h } { \epsilon } \tilde { B } \bigr ) \varphi _ { 1 } \bigl ( \frac { h } { \epsilon } \tilde { B } \bigr ) - \varphi _ { 2 } \bigl ( - \frac { h } { \epsilon } \tilde { B } \bigr ) \bigr ) \mathscr { Z } } \\ & { = x _ { n } + h \varphi _ { 1 } \bigl ( \frac { h } { \epsilon } \tilde { B } \bigr ) v _ { n } + h ^ { 2 } \varphi _ { 2 } \bigl ( \frac { h } { \epsilon } \tilde { B } \bigr ) \mathscr { Z } . } \end{array}
$$

Therefore, the energy-preserving integrator (5) is symmetric.

## 3 Main results and numerical experiment

## 3.1 Main results

Before presenting the main results of this paper, we need the following assumptions, which have been considered in [11, 16].

Assumption 3.1  We consider the initial values

$$
x _ { 0 } = \mathcal { O } ( 1 ) , \quad v _ { 0 } = \mathcal { O } ( 1 )
$$

such that the energy E is bounded independently of ǫ along the solution.

It is assumed that the numerical solution stays in a compact set.



---
> 📄 **Página 4**
---

![](IMG/3bb818ff8400331c39bc4ace55c699c0c8fcbf10ab09b595074762003d076474.jpg)

![](IMG/40e5377897eaf31a1be6969ba93ff48cfebcbea2800c549b0d2a2589545bb2d1.jpg)  
Figure 1: the logarithm of the energy relative errors against t.

We require a lower bound on the stepsize $h \tilde { \omega } \geq c _ { 0 } > 0$ with $\begin{array} { r } { \tilde { \omega } = \frac { | \tilde { B } | } { \epsilon } } \end{array}$

The following numerical non-resonance condition is assumed to be true

$$
| \sin ( \frac { 1 } { 2 } k h \tilde { \omega } ) | \geq c \sqrt { h } \mathrm { f o r } k = 1 , 2 , \ldots , N \mathrm { w i t h } N \geq 2 ,\tag{8}
$$

which imposes a restriction on N for a given h and ω˜.

We first give the result about the energy preservation of the EEP method.

Theorem 3.2 (Energy preservation.) The EEP integrator (5) preserves the energy E in (2) exactly, i.e.,

$$
E ( x _ { n + 1 } , v _ { n + 1 } ) = E ( x _ { n } , v _ { n } ) \qquad f o r \qquad n = 0 , 1 , \ldots .
$$

Now, we present the result about the long time magnetic moment conservation of the EEP method.

Theorem 3.3 (Magnetic moment conservation.) Under the conditions of Assumption 3.1, the long time magnetic moment is nearly conserved over long times by the EEP method

$$
I ( x _ { n } , v _ { n } ) = I ( x _ { 0 } , v _ { 0 } ) + \mathcal { O } \Big ( \frac { 1 } { \big | \cos ( \frac { 1 } { 2 } h \tilde { \omega } ) \big | } h \Big ) + \mathcal { O } ( h ) ,
$$

where \$0 \leq n h \leq h ^ { - N + 1 }$ . The constants symbolized by  depend on N, the final time T and the constants in the assumptions, but are independent of n, h, ǫ.

Remark 3.4 We note that it is easy to make a choice of the stepsize h such that $\left| \cos ( { \textstyle { \frac { 1 } { 2 } } } h \tilde { \omega } ) \right|$ is not small. In this case, an improved result concerning the long time magnetic moment conservation is obtained

$$
I ( x _ { n } , v _ { n } ) = I ( x _ { 0 } , v _ { 0 } ) + \mathcal { O } ( h )
$$

$$
f o r \ 0 \leq n h \leq h ^ { - N + 1 } .
$$

## 3.2 Numerical experiment

As an illustrative numerical experiment, we consider the charged particle system of [14] with a constant magnetic field and an additional factor \$1 / \epsilon$ . The system can be given by (1) with the potential $\begin{array} { r } { U ( x ) = \frac { 1 } { 1 0 0 \sqrt { x _ { 1 } ^ { 2 } + x _ { 2 } ^ { 2 } } } } \end{array}$ and the constant magnetic field $B = ( 0 , 0 , 1 ) ^ { \intercal }$ . The initial values are chosen as $x ( 0 ) = ( 0 . 7 , 1 , 0 . 1 ) ^ { \intercal }$ and $v ( 0 ) = ( 0 . 9 , 0 . 5 , 0 . 4 ) ^ { \intercal }$



---
> 📄 **Página 5**
---

![](IMG/44e22986ef560a906352f7361f0a69a98b8674ec34ef9faf32aefcc1041af4ae.jpg)

![](IMG/c6613502c63886e9ab970d9526c75a9685a34a2835281bf2fc2575d3898132b8.jpg)

Figure 2: the logarithm of the magnetic moment relative errors against t.  
![](IMG/913061ce7e04eff148d5b4e8d444ddbda27affe90b570ffbad4c7fdc48dc0569.jpg)

![](IMG/ec3501e2462541bf1ec52f9249aa6aa77c02ed9f0dad59c935c3d9c9d87b6361.jpg)  
Figure 3: the logarithm of the relative errors for Boris method against t.

We consider applying four-point Gauss-Legendre’s rule to the integral of the EEP integrator (5). The fixed-point iteration is chosen here and we set \$1 0 ^ { - 1 6 }$ as the error tolerance and 50 as the maximum number of each iteration. We choose $\epsilon = 0 . 0 1 , 0 . 0 0 0 1$ . This problem is integrated on [0, 10000] with $h = 0 . 0 1$ and see Figures 1-2 for the relative errors $( H ( x _ { n } , v _ { n } ) - H ( x ^ { 0 } , v ^ { 0 } ) ) / \bar { H } ( x ^ { 0 } , v ^ { 0 } )$ of the energy and $( I ( x _ { n } , v _ { n } ) - I ( \bar { x ^ { 0 } } , v ^ { 0 } ) ) / I ( x ^ { 0 } , v ^ { 0 } )$ of the magnetic moment, respectively. In order to show the performance of our EEP method, we choose Boris method for comparison. We consider $\epsilon = 0 . 0 0 0 1$ and solve this system on [0, 10000] with $h = 0 . 0 1$ . The results of Boris method are shown in Figure 3. Finally, the problem is solved with $\epsilon = 0 . 0 5$ , T = 10, 100, 1000 and $h = 1 / ( 5 0 \times 2 ^ { i } )$ for $i = 0 , \ldots , 3$ . The global errors are shown in Figure 4.

From the results, it can be observed that our EEP method shows an excellent energy-preserving property, a prominent long-term behavior in the numerical magnetic moment conservation and a good accuracy. All these observations support the theoretical results given in Theorems 3.2- 3.3.

## 4 Proof of energy preservation

In this section, we give the proof of Theorem 3.2. Proof In this paper, we let $\begin{array} { r } { \textstyle { \mathcal { T } } : = \int _ { 0 } ^ { 1 } F \big ( \boldsymbol { x } _ { n } + \sigma ( \boldsymbol { x } _ { n + 1 } - \boldsymbol { x } _ { n } ) \big ) } \end{array}$ dσ for brevity. We firstly compute

$$
E ( x _ { n + 1 } , v _ { n + 1 } ) = { \frac { 1 } { 2 } } v _ { n + 1 } ^ { \mathsf { T } } v _ { n + 1 } + U ( x _ { n + 1 } ) .\tag{9}
$$

Keeping the fact in mind that $\tilde { B }$ is skew-symmetric, one obtains that

$$
( e ^ { \frac { h } { \epsilon } \tilde { B } } ) ^ { \intercal } = e ^ { - \frac { h } { \epsilon } \tilde { B } } , ( \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) ) ^ { \intercal } = \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) , ( \varphi _ { 2 } ( \frac { h } { \epsilon } \tilde { B } ) ) ^ { \intercal } = \varphi _ { 2 } ( - \frac { h } { \epsilon } \tilde { B } ) .
$$



---
> 📄 **Página 6**
---

![](IMG/8a57b0790e22e768cb6f9a8da3d9a20c45fbf6dbeeceb87be059bdf5dff7eb8d.jpg)  
Figure 4: the global errors.

Inserting the second formula of (5) into (9) with some manipulation yields

$$
\begin{array} { l } { { \displaystyle E ( x _ { n + 1 } , v _ { n + 1 } ) = \frac { 1 } { 2 } \big ( e ^ { \frac { h } { \epsilon } \tilde { B } } v _ { n } + h \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) { \mathbb 2 } \big ) ^ { \top } \big ( e ^ { \frac { h } { \epsilon } \tilde { B } } v _ { n } + h \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) { \mathbb 2 } \big ) + U ( x _ { n + 1 } ) } } \\ { \displaystyle = \frac { 1 } { 2 } v _ { n } ^ { \top } e ^ { - \frac { h } { \epsilon } \tilde { B } } e ^ { \frac { h } { \epsilon } \tilde { B } } v _ { n } + h { \mathbb 2 } ^ { \top } \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) e ^ { \frac { h } { \epsilon } \tilde { B } } v _ { n } + \frac { 1 } { 2 } h ^ { 2 } { \mathbb 2 } ^ { \top } \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) { \mathbb 2 } + U ( x _ { n + 1 } ) . }  \end{array}
$$

It follows from (6) that $\begin{array} { r } { \varphi _ { 1 } \bigl ( - \frac { h } { \epsilon } \tilde { B } \bigr ) e ^ { \frac { h } { \epsilon } \tilde { B } } = \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) } \end{array}$ . Therefore, we obtain

$$
E ( x _ { n + 1 } , v _ { n + 1 } ) = \frac { 1 } { 2 } v _ { n } ^ { \mathsf { T } } v _ { n } + h \mathcal { T } ^ { \mathsf { T } } \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) v _ { n } + \frac { 1 } { 2 } h ^ { 2 } \mathcal { T } ^ { \mathsf { T } } \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) \mathcal { T } + U ( x _ { n + 1 } ) .\tag{10}
$$

On the other hand, it can be checked that

$$
\begin{array} { r l } & { U ( x _ { n } ) - U ( x _ { n + 1 } ) = - \displaystyle \int _ { 0 } ^ { 1 } d U \big ( ( 1 - \tau ) x _ { n } + \tau x _ { n + 1 } \big ) } \\ & { = - \displaystyle \int _ { 0 } ^ { 1 } ( x _ { n + 1 } - x _ { n } ) ^ { \top } \nabla _ { x } U \big ( ( 1 - \tau ) x _ { n } + \tau x _ { n + 1 } \big ) d \tau = \mathcal { T } ^ { \top } ( x _ { n + 1 } - x _ { n } ) } \\ & { = h \mathcal { T } ^ { \top } \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) v _ { n } + h ^ { 2 } \mathcal { T } ^ { \top } \varphi _ { 2 } ( \frac { h } { \epsilon } \tilde { B } ) \mathcal { T } , } \end{array}
$$

where the first equation of (5) has been used. Inserting this result into (10) implies

$$
\begin{array} { l } { { E ( x _ { n + 1 } , v _ { n + 1 } ) = \displaystyle \frac 1 2 v _ { n } ^ { \top } v _ { n } + h \mathcal { L } ^ { \top } \varphi _ { 1 } ( { \frac { h } { \epsilon } } \tilde { B } ) v _ { n } + \displaystyle \frac 1 2 h ^ { 2 } \mathcal { L } ^ { \top } \varphi _ { 1 } ( - { \frac { h } { \epsilon } } \tilde { B } ) \varphi _ { 1 } ( { \frac { h } { \epsilon } } \tilde { B } ) \mathcal { Z } + U ( x _ { n } ) } } \\ { { \displaystyle \qquad - h \mathcal { L } ^ { \top } \varphi _ { 1 } ( { \frac { h } { \epsilon } } \tilde { B } ) v _ { n } - h ^ { 2 } \mathcal { L } ^ { \top } \varphi _ { 2 } ( { \frac { h } { \epsilon } } \tilde { B } ) \mathcal { Z } } } \\ { { \displaystyle \qquad = \frac 1 2 v _ { n } ^ { \top } v _ { n } + U ( x _ { n } ) + \displaystyle \frac 1 2 h ^ { 2 } \mathcal { L } ^ { \top } \Big ( \varphi _ { 1 } ( - { \frac { h } { \epsilon } } \tilde { B } ) \varphi _ { 1 } ( { \frac { h } { \epsilon } } \tilde { B } ) - 2 \varphi _ { 2 } ( { \frac { h } { \epsilon } } \tilde { B } ) \Big ) \mathcal { Z } . } } \end{array}\tag{11}
$$

It follows from the definition (6) that $\varphi _ { 1 } ( - { \textstyle \frac { h } { \epsilon } } \tilde { B } ) \varphi _ { 1 } ( { \textstyle \frac { h } { \epsilon } } \tilde { B } ) - 2 \varphi _ { 2 } ( { \textstyle \frac { h } { \epsilon } } \tilde { B } ) = \sum _ { k = 1 } ^ { \infty } c _ { k } \big ( { \textstyle \frac { h } { \epsilon } } \tilde { B } \big ) ^ { 2 k + 1 }$ with the



---
> 📄 **Página 7**
---

coeficients $c _ { k }$ for $k = 1 , 2 , . . . ,$ which gives that

$$
\begin{array} { l } { \displaystyle \left( \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) - 2 \varphi _ { 2 } ( \frac { h } { \epsilon } \tilde { B } ) \right) ^ { \top } = \sum _ { k = 1 } ^ { \infty } c _ { k } \big ( - \frac { h } { \epsilon } \tilde { B } \big ) ^ { 2 k + 1 } } \\ { = - \sum _ { k = 1 } ^ { \infty } c _ { k } \big ( \frac { h } { \epsilon } \tilde { B } \big ) ^ { 2 k + 1 } = - \Big ( \varphi _ { 1 } ( - \frac { h } { \epsilon } \tilde { B } ) \varphi _ { 1 } ( \frac { h } { \epsilon } \tilde { B } ) - 2 \varphi _ { 2 } ( \frac { h } { \epsilon } \tilde { B } ) \Big ) . } \end{array}
$$

Based on this result, one arrives at

$$
\begin{array} { r } { \mathbb { Z } ^ { \mathbb { T } } \Big ( \varphi _ { 1 } \big ( - \frac { h } { \epsilon } \tilde { B } \big ) \varphi _ { 1 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) - 2 \varphi _ { 2 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) \Big ) \mathbb { Z } = \Big [ \mathbb { Z } ^ { \mathbb { T } } \Big ( \varphi _ { 1 } \big ( - \frac { h } { \epsilon } \tilde { B } \big ) \varphi _ { 1 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) - 2 \varphi _ { 2 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) \Big ) \mathbb { Z } \Big ] ^ { \mathbb { T } } } \\ { = - \mathbb { Z } ^ { \mathbb { T } } \Big ( \varphi _ { 1 } \big ( - \frac { h } { \epsilon } \tilde { B } \big ) \varphi _ { 1 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) - 2 \varphi _ { 2 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) \Big ) \mathbb { Z } , } \end{array}
$$

which shows that $\begin{array} { r } { \mathcal { T } ^ { \intercal } \Big ( \varphi _ { 1 } \big ( - \frac { h } { \epsilon } \tilde { B } \big ) \varphi _ { 1 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) - 2 \varphi _ { 2 } \big ( \frac { h } { \epsilon } \tilde { B } \big ) \Big ) \mathcal { T } = 0 } \end{array}$ . Therefore, (11) becomes

$$
E ( x _ { n + 1 } , v _ { n + 1 } ) = { \frac { 1 } { 2 } } v _ { n } ^ { \mathsf { T } } v _ { n } + U ( x _ { n } ) = E ( x _ { n } , v _ { n } ) .
$$

## 5 Proof of the magnetic moment conservation

This section is devoted to the proof of Theorem 3.3. Modulated Fourier expansion will be used here. We will first derive the modulated Fourier expansion for the EEP method in Subsection 5.1 and then show an almost-invariant of the expansion in Subsection 5.2. Based on these analysis, Theorem 3.3 will be proved immediately.

Since the matrix B<sup>˜</sup> is skew-symmetric, there exists a unitary matrix $P$ and a diagonal matrix Λ such that $\tilde { B } = P \Lambda P ^ { \mathrm { H } }$ with $\Lambda = \mathrm { d i a g } ( - | \tilde { B } | \mathrm { i } , 0 , | \tilde { B } | \mathrm { i } )$ . By the linear change of variable

$$
\boldsymbol { \tilde { x } } ( t ) = \boldsymbol { P ^ { \mathrm { H } } } \boldsymbol { x } ( t ) , \quad \boldsymbol { \tilde { v } } ( t ) = \boldsymbol { P ^ { \mathrm { H } } } \boldsymbol { v } ( t ) ,\tag{12}
$$

we rewrite the system (3) as

$$
\begin{array} { r l r } & { \dot { \tilde { x } } = \tilde { v } , } & { \tilde { x } _ { 0 } = P ^ { \mathrm { H } } x _ { 0 } , } \\ & { \dot { \tilde { v } } = \mathrm { i } \tilde { \Omega } \tilde { v } + \tilde { F } ( \tilde { x } ) , } & { \tilde { v } _ { 0 } = P ^ { \mathrm { H } } v _ { 0 } , } \end{array}\tag{13}
$$

where $\tilde { \Omega } = \mathrm { d i a g } ( - \tilde { \omega } , 0 , \tilde { \omega } )$ with $\begin{array} { r } { \tilde { \omega } = \frac { | \tilde { B } | } { \epsilon } } \end{array}$ and $\tilde { F } ( \tilde { x } ) = P ^ { \mathrm { H } } F ( P \tilde { x } ) = - \nabla _ { \tilde { x } } U ( P \tilde { x } )$ . In this paper, a vector x in $\mathbb { R } ^ { 3 }$ or $\mathbb { C } ^ { 3 }$ is denoted by $\boldsymbol { x } = ( \breve { \boldsymbol { x } } _ { - 1 } , x _ { 0 } , x _ { 1 } ) ^ { \intercal }$ . For the transformed system (13), its magnetic moment has the following form

$$
\begin{array} { r l } { I ( x , v ) } & { = \frac { 1 } { 2 \left. \tilde { B } \right. ^ { 3 } } \left. \tilde { B } v \right. ^ { 2 } = \frac { 1 } { 2 \left. \tilde { B } \right. ^ { 3 } } \left. P \Lambda \tilde { v } \right. ^ { 2 } = \frac { 1 } { 2 \left. \tilde { B } \right. ^ { 3 } } \left. \Lambda \tilde { v } \right. ^ { 2 } } \\ & { = \frac { 1 } { 2 \left. \tilde { B } \right. ^ { 3 } } \left. \tilde { B } \right. ^ { 2 } ( \left. \tilde { v } _ { - 1 } \right. ^ { 2 } + \left. \tilde { v } _ { 1 } \right. ^ { 2 } ) = \frac { 1 } { 2 \left. \tilde { B } \right. } ( \left. \tilde { v } _ { - 1 } \right. ^ { 2 } + \left. \tilde { v } _ { 1 } \right. ^ { 2 } ) : = \tilde { I } ( \tilde { x } , \tilde { v } ) . } \end{array}\tag{14}
$$

The EEP integrator (5) for solving this transformed system is defined as

$$
\left\{ \begin{array} { r l } & { \tilde { x } _ { n + 1 } = \tilde { x } _ { n } + h \varphi _ { 1 } ( \mathrm { i } h \tilde { \Omega } ) \tilde { v } _ { n } + h ^ { 2 } \varphi _ { 2 } ( \mathrm { i } h \tilde { \Omega } ) \int _ { 0 } ^ { 1 } \tilde { F } \big ( \tilde { x } _ { n } + \sigma ( \tilde { x } _ { n + 1 } - \tilde { x } _ { n } ) \big ) d \sigma , } \\ & { \tilde { v } _ { n + 1 } = e ^ { \mathrm { i } h \tilde { \Omega } } \tilde { v } _ { n } + h \varphi _ { 1 } ( \mathrm { i } h \tilde { \Omega } ) \int _ { 0 } ^ { 1 } \tilde { F } \big ( \tilde { x } _ { n } + \sigma ( \tilde { x } _ { n + 1 } - \tilde { x } _ { n } ) \big ) d \sigma . } \end{array} \right.\tag{15}
$$



---
> 📄 **Página 8**
---

In this section, the following five operators will be used:

$$
\begin{array} { r l } & { L _ { 1 } ( h D ) : = \mathrm { e } ^ { h D } - \mathrm { e } ^ { \mathrm { i } h \tilde { \Omega } } , } \\ & { L _ { 2 } ( h D ) : = \varphi _ { 1 } ( \mathrm { i } h \tilde { \Omega } ) \mathrm { e } ^ { \frac { 1 } { 2 } h D } , } \\ & { L _ { 3 } ( h D ) : = \varphi _ { 1 } ( \mathrm { i } h \tilde { \Omega } ) ( \mathrm { e } ^ { h D } - 1 ) , } \\ & { L _ { 4 } ( h D ) : = h \varphi _ { 2 } ( \mathrm { i } h \tilde { \Omega } ) \mathrm { e } ^ { h D } + h \varphi _ { 1 } ^ { 2 } ( \mathrm { i } h \tilde { \Omega } ) - h \mathrm { e } ^ { \mathrm { i } h \tilde { \Omega } } \varphi _ { 2 } ( \mathrm { i } h \tilde { \Omega } ) , } \\ & { L _ { 5 } ( h D , \tau , k ) : = ( 1 - \tau ) \mathrm { e } ^ { - \mathrm { i } \frac { h } { 2 } k \tilde { \omega } } \mathrm { e } ^ { - \frac { h } { 2 } D } + \tau \mathrm { e } ^ { \mathrm { i } \frac { h } { 2 } k \tilde { \omega } } \mathrm { e } ^ { \frac { h } { 2 } D } , } \\ & { \qquad L ( h D ) : = ( L _ { 1 } L _ { 2 } ^ { - 1 } L _ { 3 } L _ { 4 } ^ { - 1 } ) ( h D ) , } \end{array}\tag{16}
$$

where D is the diferential operator (see [16]). We have the following properties of these operators.

Proposition 5.1 The Taylor expansions of the operator $L ( h D )$ are expressed by

$$
\begin{array} { r l } & { L ( h D ) = - \mathrm { i } \tilde { \Omega } h D + h D ^ { 2 } + \cdots , } \\ & { L ( h D + \mathrm { i } k \tilde { \omega } ) = d \omega \boldsymbol { \mathcal { f } } \bigg ( - \frac { h \tilde { \omega } ^ { 2 } \sin ( h \tilde { \omega } ) } { h \tilde { \omega } \cos ( h \tilde { \omega } ) } , - \frac { 8 \cos ( h \tilde { \omega } ) \sin ^ { 3 } ( h \tilde { \omega } ) } { h } , 0 \bigg ) + d i a g } \\ & { \bigg ( \frac { h ^ { 2 } \tilde { \omega } ^ { 2 } \big ( 4 h \tilde { \omega } \cos ^ { 3 } \left( \frac { h \tilde { \omega } } { 2 } \right) + 8 \sin ( \frac { h \tilde { \omega } } { 2 } ) - \sin ( \frac { h \tilde { \omega } } { 2 } ) \big ) } { 4 \big ( \sin ( \frac { h \tilde { \omega } } { 2 } ) - h \tilde { \omega } \cos ( \frac { h \tilde { \omega } } { 2 } ) \big ) ^ { 2 } } , ( 3 + \cos ( h \tilde { \omega } ) ) \cos ( \frac { 3 h \tilde { \omega } } { 2 } ) , \mathrm { i } \mathrm { m } ( 3 \tilde { \omega } ) } \\ & { L ( h D - \mathrm { i } h \tilde { \omega } ) = d \omega \boldsymbol { g } \bigg ( 0 , - \frac { 8 \cos ( h \tilde { \omega } ) \sin ^ { 3 } ( h \tilde { \omega } ) } { h } , - \frac { h \tilde { \omega } ^ { 2 } \sin ( h \tilde { \omega } ) } { h \tilde { \omega } \cos ( h \tilde { \omega } ) - h \sin ( \frac { h \tilde { \omega } } { 2 } ) } \bigg ) + d i a g } \\ &  \bigg ( - \frac { 1 } { 2 } h ^ { 2 } \tilde { \omega } ^ { 2 } \cos ( \frac { h \tilde { \omega } } { 2 } ) , - ( 3 + \cos ( h \tilde { \omega } ) ) \sec ^ { 3 } \frac { 3 h \tilde { \omega } } { 2 } \bigg ) \tan ( \frac { 3 h \tilde { \omega } } { 2 } ) , \frac  h \tilde { \omega } ^ { 2 } \big ( 4 h \tilde { \omega } \cos ^ { 3 } \end{array}
$$

where

$$
\begin{array} { r l } & { \Gamma _ { 1 } = \cos ( \frac { h \tilde { \Omega } - h k \omega I } { 2 } ) - \cos ( \frac { h \tilde { \Omega } + h k \omega I } { 2 } ) + h \tilde { \Omega } \sin ( \frac { h \tilde { \Omega } - h k \omega I } { 2 } ) , } \\ & { \Gamma _ { 2 } = \big ( - I + \cos ( h \tilde { \Omega } ) + \cos ( h k \tilde { \omega } ) I - \cos ( h \tilde { \Omega } + h k \tilde { \omega } I ) + h \tilde { \Omega } \sin ( h \tilde { \Omega } ) - h \tilde { \Omega } \sin ( h k \tilde { \omega } ) I \big ) ^ { 2 } } \\ & { \qquad + \big ( - h \tilde { \Omega } \cos ( h \tilde { \Omega } ) + h \tilde { \Omega } \cos ( h k \tilde { \omega } ) I + \sin ( h \tilde { \Omega } ) + \sin ( h k \tilde { \omega } ) I - \sin ( h \tilde { \Omega } + h k \tilde { \omega } I ) \big ) ^ { 2 } . } \end{array}
$$

The operator $( L _ { 3 } L _ { 4 } ^ { - 1 } ) ( h D )$ has the following Taylor expansions

$$
\begin{array} { l } { { ( L _ { 3 } L _ { 4 } ^ { - 1 } ) ( h D ) = D - \displaystyle \frac { - 2 + h \tilde { \Omega } \cot ( \frac { h \tilde { \Omega } } { 2 } ) } { 2 h \tilde { \Omega } } ( \mathrm { i } h D ^ { 2 } ) + \cdots \ : , } } \\ { { ( L _ { 3 } L _ { 4 } ^ { - 1 } ) ( h D - \mathrm { i } h \tilde { \omega } ) = \mathrm { i } d i a g \displaystyle \Big ( - \tilde { \omega } , - \frac { 2 \tan ( \frac { h \tilde { a } } { 2 } ) } { h } , \frac { \tilde { \omega } } { - 1 + h \tilde { \omega } \cot ( \frac { h \tilde { \omega } } { 2 } ) } \Big ) + \cdots \ : , } } \\ { { ( L _ { 3 } L _ { 4 } ^ { - 1 } ) ( h D + \mathrm { i } h \tilde { \omega } ) = \mathrm { i } d i a g \displaystyle \Big ( \frac { \tilde { \omega } } { - 1 + h \tilde { \omega } \cot ( \frac { h \tilde { \omega } } { 2 } ) } , \frac { 2 \tan ( \frac { h \tilde { \omega } } { 2 } ) } { h } , \tilde { \omega } \Big ) + \cdots \ : , } } \\ { { ( L _ { 3 } L _ { 4 } ^ { - 1 } ) ( h D + \mathrm { i } h k \tilde { \omega } ) = - 8 \tilde { \Omega } \sin ( \frac { h \Omega } { 2 } ) \sin ( \frac { h k \tilde { \omega } I } { 2 } ) \Gamma _ { 1 } / \Gamma _ { 2 } \mathrm { i } + ( \cdot ) ( D ) + \cdots \ : , \ : f o r \ : \ : | k | > 1 . } } \end{array}
$$



---
> 📄 **Página 9**
---

Moreover, for the operator $L _ { 5 } ( h D , \tau , k )$ and $| k | > 0$ , it is true that

$$
L _ { 5 } ( h D , \frac { 1 } { 2 } , k ) = \cos ( \frac { k h \tilde { \omega } } { 2 } ) + \frac { 1 } { 2 } \sin ( \frac { k h \tilde { \omega } } { 2 } ) ( i h D ) + \cdots .
$$

## 5.1 Modulated Fourier expansion

A modulated Fourier expansion of the EEP method (15) for solving the transformed system (13) is given as follows.

Theorem 5.2 Assume that all the conditions of Assumption 3.1 hold. The numerical solution given by the EEP integrator (15) admits a modulated Fourier expansion

$$
\tilde { x } _ { n } = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \tilde { \zeta } ^ { k } ( t ) + \tilde { R } _ { h , N } ( t ) , ~ \tilde { v } _ { n } = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \tilde { \eta } ^ { k } ( t ) + \tilde { S } _ { h , N } ( t ) ,\tag{17}
$$

where \$0 \leq t = n h \leq T$ , N is a fixed integer such that (8) holds and the remainder terms are bounded by

$$
\tilde { R } _ { h , N } ( t ) = \mathcal { O } ( t ^ { 2 } h ^ { N } ) , ~ \tilde { S } _ { h , N } ( t ) = \mathcal { O } ( t ^ { 2 } h ^ { N - 1 } ) .\tag{18}
$$

The bounds of the coeficient functions of $\tilde { \zeta } ^ { k }$ as well as all their derivatives are given $b y$

$$
\dot { \tilde { \zeta } } _ { \pm 1 } ^ { 0 } = \mathcal { O } ( \epsilon ) , \qquad \quad \ddot { \tilde { \zeta } } _ { 0 } ^ { 0 } = \mathcal { O } ( 1 ) , \qquad \quad \dot { \tilde { \zeta } } _ { 1 } ^ { 1 } = \mathcal { O } ( \epsilon ) , \qquad \quad \dot { \tilde { \zeta } } _ { - 1 } ^ { - 1 } = \mathcal { O } ( \epsilon ) ,
$$

$$
\tilde { \zeta } _ { - 1 } ^ { 1 } = { \mathcal O } ( \frac { \epsilon ^ { 3 } } { \sqrt { h } } ) \qquad \tilde { \zeta } _ { 0 } ^ { 1 } = { \mathcal O } ( \epsilon ^ { 2 } ) , \qquad \tilde { \zeta } _ { 1 } ^ { - 1 } = { \mathcal O } ( \frac { \epsilon ^ { 3 } } { \sqrt { h } } ) , \qquad \tilde { \zeta } _ { 0 } ^ { - 1 } = { \mathcal O } ( \epsilon ^ { 2 } ) ,\tag{19}
$$

$$
\tilde { \zeta } ^ { k } = \mathcal { O } ( \epsilon ^ { | k | + 1 } ) \qquad \mathit { f o r } \ | k | > 1 ,
$$

and further by

$$
\tilde { \zeta } _ { \pm 1 } ^ { 0 } = \mathcal { O } ( 1 ) , \qquad \tilde { \zeta } _ { 0 } ^ { 0 } = \mathcal { O } ( 1 ) , \qquad \tilde { \zeta } _ { 1 } ^ { 1 } = \mathcal { O } ( \epsilon ) , \qquad \tilde { \zeta } _ { - 1 } ^ { - 1 } = \mathcal { O } ( \epsilon ) .\tag{20}
$$

The bounds of the coeficient functions of $\tilde { \eta } ^ { k }$ as well as all their derivatives are

$$
\begin{array} { l l l l } { \displaystyle \bar { \eta } _ { \pm 1 } ^ { 0 } = \mathcal { O } ( \epsilon ) , } & { \displaystyle \bar { \eta } _ { 0 } ^ { 0 } = \mathcal { O } ( 1 ) , } & { \displaystyle \bar { \eta } _ { 1 } ^ { 1 } = \mathrm { i } \tilde { w } \tilde { \zeta } _ { 1 } ^ { 1 } ( t ) + \mathcal { O } ( \epsilon ) , } & { \displaystyle \tilde { \eta } _ { - 1 } ^ { - 1 } = \mathrm { i } \tilde { w } \tilde { \zeta } _ { - 1 } ^ { - 1 } ( t ) + \mathcal { O } ( \epsilon ) , } \\ { \displaystyle \bar { \eta } _ { - 1 } ^ { 1 } = \mathcal { O } \big ( \frac { \epsilon ^ { 3 } } { \sqrt { h } \big | \cos \big ( \frac { h \tilde { \omega } } { 2 } \big ) \big | } \big ) , } & { \displaystyle \bar { \eta } _ { 0 } ^ { 1 } = \mathcal { O } \big ( \frac { \epsilon ^ { 2 } } { \big | \cos \big ( \frac { h \tilde { \omega } } { 2 } \big ) \big | } \big ) , } & { \displaystyle \tilde { \eta } _ { 1 } ^ { - 1 } = \mathcal { O } \big ( \frac { \epsilon ^ { 3 } } { \sqrt { h } \big | \cos \big ( \frac { h \tilde { \omega } } { 2 } \big ) \big | } \big ) , } & { \displaystyle \tilde { \eta } _ { 0 } ^ { - 1 } = \mathcal { O } \big ( \frac { \epsilon ^ { 2 } } { \big | \cos \big ( \frac { h \tilde { \omega } } { 2 } \big ) \big | } \big ) , } \\ { \displaystyle \tilde { \eta } ^ { k } = \mathcal { O } ( \epsilon ^ { | k | } ) } & { \displaystyle f o r ~ | k | > 1 , } & \end{array}\tag{21}
$$

By noticing $\begin{array} { r } { P \tilde { \zeta } ^ { - k } = \bar { P } \overline { { \tilde { \zeta } ^ { k } } } , P \tilde { \eta } ^ { - k } = \bar { P } \overline { { \tilde { \eta } ^ { k } } } } \end{array}$ and $P ^ { \mathrm { H } } { \bar { P } } = { \left( \begin{array} { l l l } { 0 } & { 0 } & { 1 } \\ { 0 } & { 1 } & { 0 } \\ { 1 } & { 0 } & { 0 } \end{array} \right) }$ , one obtains that $\tilde { \zeta } _ { - l } ^ { - k } = \overline { { \tilde { \zeta } _ { l } ^ { k } } }$ and $\widetilde { \eta } _ { - l } ^ { - k } = \overline { { \widetilde { \eta } _ { l } ^ { k } } }$ . The constants symbolized by the notation depend on the constants from Assumption 3.1 and the final time T, but are independent of h and ω˜.

Proof We will construct the functions

$$
\tilde { x } _ { h } ( t ) = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \tilde { \zeta } ^ { k } ( t ) , \tilde { v } _ { h } ( t ) = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \tilde { \eta } ^ { k } ( t )\tag{22}
$$



---
> 📄 **Página 10**
---

with smooth coeficient functions and prove that there is only a small defect when $\tilde { x } _ { h }$ and $\tilde { v } _ { h }$ are inserted into the numerical scheme (15).

Construction of the coeficients functions. For the term $( 1 - \tau ) \tilde { x } _ { n } + \tau \tilde { x } _ { n + 1 }$ , we consider the function

$$
\tilde { q } _ { h } ( t + \frac { h } { 2 } , \tau ) = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } ( t + \frac { h } { 2 } ) } \tilde { \xi } ^ { k } ( t + \frac { h } { 2 } , \tau )
$$

as its modulated Fourier expansion. Then in the light of (22), we get

$$
\begin{array} { l } { \displaystyle \tilde { q } _ { h } ( t + \frac { h } { 2 } , \tau ) = ( 1 - \tau ) \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \tilde { \zeta } ^ { k } ( t ) + \tau \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } ( t + h ) } \tilde { \zeta } ^ { k } ( t + h ) } \\ { \displaystyle = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } ( t + \frac { h } { 2 } ) } \Big ( ( 1 - \tau ) \mathrm { e } ^ { - \mathrm { i } k \tilde { \omega } \frac { h } { 2 } } \mathrm { e } ^ { - \frac { h } { 2 } D } + \tau \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } \frac { h } { 2 } } \mathrm { e } ^ { \frac { h } { 2 } D } \Big ) \tilde { \zeta } ^ { k } ( t + \frac { h } { 2 } ) , } \end{array}
$$

which yields

$$
\tilde { \xi } ^ { k } ( t + \frac { h } { 2 } , \tau ) = \Big ( ( 1 - \tau ) \mathrm { e } ^ { - \mathrm { i } k \tilde { \omega } _ { \perp } ^ { \ h } } \mathrm { e } ^ { - \frac { h } { 2 } D } + \tau \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } _ { \perp } ^ { \ h } } \mathrm { e } ^ { \frac { h } { 2 } D } \Big ) \tilde { \zeta } ^ { k } ( t + \frac { h } { 2 } ) = L _ { 5 } ( h D , \tau , k ) \tilde { \zeta } ^ { k } ( t + \frac { h } { 2 } ) .\tag{23}
$$

By eliminating  in (15), one gets

$$
\varphi _ { 1 } ( \mathrm { i } h \tilde { \Omega } ) ( \tilde { x } _ { n + 1 } - \tilde { x } _ { n } ) = h \varphi _ { 2 } ( \mathrm { i } h \tilde { \Omega } ) \tilde { v } _ { n + 1 } + h \big ( \varphi _ { 1 } ^ { 2 } ( \mathrm { i } h \tilde { \Omega } ) - e ^ { \mathrm { i } h \tilde { \Omega } } \varphi _ { 2 } ( \mathrm { i } h \tilde { \Omega } ) \big ) \tilde { v } _ { n } .\tag{24}
$$

Inserting (22) into (24) and comparing the coeficients of $\mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t }$ yields

$$
\tilde { \eta } ^ { k } ( t ) = ( L _ { 3 } L _ { 4 } ^ { - 1 } ) ( h D + \mathrm { i } k h \tilde { \omega } ) \tilde { \zeta } ^ { k } ( t ) .\tag{25}
$$

On the basis of this formula, we can obtain

$$
\begin{array} { r l } & { \tilde { \eta } ^ { 0 } ( t ) = \dot { \tilde { \zeta } } ^ { 0 } ( t ) + \mathcal { O } ( h ) , } \\ & { \tilde { \eta } _ { 1 } ^ { 1 } ( t ) = \mathrm { i } \tilde { w } \tilde { \zeta } _ { 1 } ^ { 1 } ( t ) + \mathcal { O } ( h ) , \ \tilde { \eta } _ { - 1 } ^ { - 1 } ( t ) = \mathrm { i } \tilde { w } \tilde { \zeta } _ { - 1 } ^ { - 1 } ( t ) + \mathcal { O } ( h ) , } \end{array}\tag{26}
$$

which will be used in the analysis of the next subsection.

Based on the second formula of (15) and (25), one has

$$
\left\{ \begin{array} { l l } & { L ( h D ) \tilde { \zeta } ^ { 0 } ( t ) = h \int _ { 0 } ^ { 1 } \Big ( F ( \tilde { \xi } ^ { 0 } ( t , \tau ) ) + \sum _ { s ( \alpha ) = 0 } \frac { 1 } { m ! } F ^ { ( m ) } ( \tilde { \xi } ^ { 0 } ( t , \tau ) ) ( \tilde { \xi } ( t , \tau ) ) ^ { \alpha } \Big ) d \tau , } \\ & { L ( h D + \mathrm { i } k h \omega ) \tilde { \zeta } ^ { k } ( t ) = h \int _ { 0 } ^ { 1 } \sum _ { s ( \alpha ) = k } \frac { 1 } { m ! } F ^ { ( m ) } ( \tilde { \xi } ^ { 0 } ( t , \tau ) ) ( \tilde { \xi } ( t , \tau ) ) ^ { \alpha } d \tau , \qquad k \neq 0 , } \end{array} \right.
$$

where the sum ranges over m $\geq 0 , \alpha = ( \alpha _ { 1 } , \ldots , \alpha _ { m } )$ with integer $\alpha _ { i }$ satisfying \$0 < | { \alpha } _ { i } | < N _ { : }$ $s ( \alpha ) = \sum _ { j = 1 } ^ { m } \alpha _ { j }$ , and $( \tilde { \xi } ( t , \tau ) ) ^ { \alpha }$ is an abbreviation for $( \tilde { \xi } ^ { \alpha _ { 1 } } ( t , \tau ) , \ldots , \tilde { \xi } ^ { \alpha _ { m } } ( t , \tau ) )$ . This formula as well as (23) presents the modulation system for the coeficients $\tilde { \zeta } ^ { k } ( t )$ of the modulated Fourier expansion $q _ { n }$ . By using the results given in Proposition 5.1 and choosing the dominate terms in the relations



---
> 📄 **Página 11**
---

yields the ansatz of $\tilde { \zeta } ^ { k } ( t )$

$$
\begin{array} { r l r l } & { \dot { \bar { \zeta } } _ { \mathrm { 2 1 } } ^ { 0 } ( t ) = \frac { h } { \mp \mathrm { i } \hbar \tilde { \omega } } \big ( G _ { \pm 1 0 } ( \cdot ) + \cdot \cdot \cdot \big ) , } & & { \ddot { \bar { \zeta } } _ { 0 } ^ { 0 } ( t ) = G _ { 0 0 } ( \cdot ) + \cdots , } \\ & { \dot { \bar { \zeta } } _ { 1 } ^ { 1 } ( t ) = \frac { \hbar \omega \omega \omega ( \frac { h \tilde { \omega } } { 2 } ) - \sin ( \frac { h \tilde { \omega } } { 2 } ) } { - \omega ^ { 2 } \sin ( h \tilde { \omega } ) } \big ( F _ { - 1 0 } ^ { 1 } ( \cdot ) + \cdot \cdot \cdot \big ) , } & & { \ddot { \bar { \zeta } } _ { 0 } ^ { 1 } ( t ) = \frac { \sin ( \frac { h \tilde { \omega } } { 2 } ) } { \tilde { \omega } } \big ( F _ { 0 0 } ^ { 1 } ( \cdot ) + \cdots \big ) , } \\ & { \dot { \bar { \zeta } } _ { 1 } ^ { 1 } ( t ) = \frac { \frac { 1 } { \mathrm { i } } t \mathrm { a n } ( \frac { 1 } { 2 } \hbar \tilde { \omega } ) } { \mathrm { i } \mathrm { t a n } ( \frac { 1 } { 2 } \hbar \tilde { \omega } ) } \big ( F _ { 1 0 } ^ { 1 } ( \cdot ) + \cdots \big ) , } & & { \dot { \bar { \zeta } } _ { - 1 } ^ { - 1 } ( t ) = \frac { \frac { 1 } { \mathrm { i } } h } { \mathrm { i } \mathrm { t a n } ( \frac { 1 } { 2 } \hbar \tilde { \omega } ) } \big ( F _ { - 1 0 } ^ { - 1 } ( \cdot ) + \cdots \big ) , } \\ &  \dot { \bar { \zeta } } _ { 0 } ^ { - 1 } ( t ) = \frac { \sin ( \frac { h \tilde { \omega } } { 2 } ) } { - \omega ^ { 2 } \sin ( \frac { h \tilde { \omega } } { 2 } ) } \big ( F _ { 0 0 } ^ { - 1 } ( \cdot ) + \cdots \big  \end{array}\tag{27}
$$

Similarly, the ansatz of the modulated Fourier functions $\tilde { \eta } ^ { k } ( t )$ can be obtained by considering the dominating terms of (25) and (27).

Initial values.

According to the conditions $x _ { h } ( 0 ) = \tilde { x } _ { 0 }$ and $v _ { h } ( 0 ) = \tilde { v } _ { 0 }$ , we obtain

$$
\begin{array} { r l } & { \tilde { x } _ { 0 } ^ { 0 } = \tilde { \zeta } _ { 0 } ^ { 0 } ( 0 ) + \mathcal { O } ( \epsilon ) , } \\ & { \tilde { x } _ { \pm 1 } ^ { 0 } = \tilde { \zeta } _ { \pm 1 } ^ { 0 } ( 0 ) + \tilde { \zeta } _ { \pm 1 } ^ { 1 } ( 0 ) + \mathcal { O } ( \epsilon ^ { 2 } ) , } \\ & { \tilde { v } _ { 0 } ^ { 0 } = \tilde { \eta } _ { 0 } ^ { 0 } ( 0 ) + \mathcal { O } ( h ) = \dot { \tilde { \zeta } } _ { 0 } ^ { 0 } ( 0 ) + \mathcal { O } ( \epsilon ) , } \\ & { \tilde { v } _ { 1 } ^ { 0 } = \tilde { \eta } _ { 1 } ^ { 0 } ( 0 ) + \tilde { \eta } _ { 1 } ^ { 1 } ( 0 ) + \mathcal { O } ( \frac { \epsilon ^ { 2 } } { \sqrt { h } } ) = \dot { \tilde { \zeta } } _ { 1 } ^ { 0 } ( 0 ) + \mathrm { i } \tilde { w } \tilde { \zeta } _ { 1 } ^ { 1 } ( 0 ) + \mathcal { O } ( \epsilon ) , } \\ & { \tilde { v } _ { - 1 } ^ { 0 } = \tilde { \eta } _ { - 1 } ^ { 0 } ( 0 ) + \tilde { \eta } _ { - 1 } ^ { - 1 } ( 0 ) + \mathcal { O } ( \frac { \epsilon ^ { 2 } } { \sqrt { h } } ) = \dot { \tilde { \zeta } } _ { - 1 } ^ { 0 } ( 0 ) + \mathrm { i } \tilde { w } \tilde { \zeta } _ { - 1 } ^ { - 1 } ( 0 ) + \mathcal { O } ( \epsilon ) . } \end{array}\tag{28}
$$

Thus the initial values $\tilde { \zeta } _ { 0 } ^ { 0 } ( 0 ) = \mathcal { O } ( 1 )$ and $\dot { \tilde { \zeta } } _ { 0 } ^ { 0 } ( 0 ) = \mathcal { O } ( 1 )$ can be arrived by considering the first and third formulae. It follows from the fourth formula that $\begin{array} { r } { \tilde { \zeta } _ { 1 } ^ { 1 } ( 0 ) = \frac { 1 } { \mathrm { i } \tilde { \omega } } \big ( \tilde { v } _ { 1 } ^ { 0 } - \dot { \tilde { \zeta } } _ { 1 } ^ { 0 } ( 0 ) + \mathcal { O } ( \epsilon ) \big ) = \mathcal { O } ( \epsilon ) } \end{array}$ and similarly one has $\tilde { \zeta } _ { - 1 } ^ { - 1 } ( 0 ) = \mathcal { O } ( \epsilon )$ . Then one gets the initial value $\tilde { \zeta } _ { \pm 1 } ^ { 0 } ( 0 ) = \mathcal { O } ( 1 )$ in the light of (28). Bounds of the coeficients functions.

The bounds (19) can be obtained by considering the initial values obtained above, the ansatz and Assumption 3.1. On the basis of the initial values obtained above, we get the bounds (20). The bounds given in (21) are true in the light of (26).

Defect.

The defect (18) can be obtained by using the Lipschitz continuous of the nonlinearity and the standard convergence estimates.

Theorem 5.3 The numerical solution given by the EEP integrator (5) for solving (3) admits the following modulated Fourier expansion

$$
x _ { n } = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \zeta ^ { k } ( t ) + R _ { h , N } ( t ) , v _ { n } = \sum _ { | k | < N } \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \eta ^ { k } ( t ) + S _ { h , N } ( t ) ,\tag{29}
$$

where $\zeta ^ { k } ( t ) = P \tilde { \zeta } ^ { k } ( t )$ and $\eta ^ { k } ( t ) = P \tilde { \eta } ^ { k } ( t )$ . This relation yields $\zeta ^ { - k } = { \overline { { \zeta ^ { k } } } }$ and $\eta ^ { - k } = \overline { { \eta ^ { k } } }$ . The bounds of the remainders $R _ { h , N }$ and $S _ { h , N }$ are the same as those given in Theorem ${ 5 . 2 } .$



---
> 📄 **Página 12**
---

## 5.2 An almost-invariant

With the coeficient functions constructed in last subsection, we let

$$
\vec { \tilde { \zeta } } = \left( \tilde { \zeta } ^ { - N + 1 } ( t ) , \cdots , \tilde { \zeta } ^ { - 1 } ( t ) , \tilde { \zeta } ^ { 0 } ( t ) , \tilde { \zeta } ^ { 1 } ( t ) , \cdots , \tilde { \zeta } ^ { N - 1 } ( t ) \right)
$$

and

$$
\vec { \tilde { \eta } } = \left( \tilde { \eta } ^ { - N + 1 } ( t ) , \cdots , \tilde { \eta } ^ { - 1 } ( t ) , \tilde { \eta } ^ { 0 } ( t ) , \tilde { \eta } ^ { 1 } ( t ) , \cdots , \tilde { \eta } ^ { N - 1 } ( t ) \right) .
$$

An almost-invariant of the modulated Fourier expansion (29) is given as follows.

Theorem 5.4 Under the conditions of Theorem 5.2, there exists a function $\widehat { \mathcal { M } } [ \vec { \tilde { \zeta } } , \vec { \tilde { \eta } } ]$ such that

$$
\widehat { \mathcal { M } } [ \vec { \zeta } , \vec { \eta } ] ( t ) = \widehat { \mathcal { M } } [ \vec { \tilde { \zeta } } , \vec { \tilde { \eta } } ] ( 0 ) + \mathcal { O } ( t h ^ { N } )
$$

for \$0 \leq t \leq T$ , where

$$
\begin{array} { r l r } & { } & { \widehat { \mathcal { M } } [ \vec { \zeta } , \vec { \tilde { \eta } } ] = \frac { 1 } { 2 } \frac { \frac { 1 } { 2 } h \tilde { \omega } ^ { 3 } \cos ( \frac { 1 } { 2 } h \tilde { \omega } ) } { \sin ( \frac { 1 } { 2 } h \tilde { \omega } ) } ( \left| \tilde { \zeta } _ { 1 } ^ { 1 } \right| ^ { 2 } + \left| \tilde { \zeta } _ { - 1 } ^ { - 1 } \right| ^ { 2 } ) + \mathcal { O } ( h ) } \\ & { } & { = \frac { 1 } { 2 } \frac { \frac { 1 } { 2 } h \tilde { \omega } \cos ( \frac { 1 } { 2 } h \tilde { \omega } ) } { \sin ( \frac { 1 } { 2 } h \tilde { \omega } ) } ( \left| \tilde { \eta } _ { 1 } ^ { 1 } \right| ^ { 2 } + \left| \tilde { \eta } _ { - 1 } ^ { - 1 } \right| ^ { 2 } ) + \mathcal { O } ( h ) . } \end{array}\tag{30}
$$

Proof With Theorem 5.2, we obtain that

$$
L ( h D ) \tilde { x } _ { h } ( t ) = h \int _ { 0 } ^ { 1 } \tilde { F } ( \tilde { q } _ { h } ( t , \tau ) ) d \tau + \mathcal { O } ( h ^ { N + 2 } ) ,
$$

where we have used the denotations $\tilde { x } _ { h } ( t ) = \sum _ { | k | < N } \tilde { x } _ { h } ^ { k } ( t ) , \ \tilde { q } _ { h } ( t , \tau ) = \ \sum _ { | k | < N } \tilde { q } _ { h } ^ { k } ( t , \tau )$ with $\tilde { x } _ { h } ^ { k } ( t ) =$ $\mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \tilde { \zeta } ^ { k } ( t )$ and $\tilde { q } _ { h } ^ { k } ( t , \tau ) = \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \tilde { \xi } ^ { k } ( t , \tau )$ . Multiplication of this result with $P$ yields

$$
\begin{array} { l } { { \displaystyle P L ( h D ) P ^ { \mathrm { H } } P \tilde { x } _ { h } ( t ) = P L ( h D ) P ^ { \mathrm { H } } x _ { h } ( t ) } } \\ { { \displaystyle = h \int _ { 0 } ^ { 1 } P \tilde { F } ( \tilde { q } _ { h } ( t , \tau ) ) d \tau + \mathcal { O } ( h ^ { N + 2 } ) = h \int _ { 0 } ^ { 1 } F ( q _ { h } ( t , \tau ) ) d \tau + \mathcal { O } ( h ^ { N + 2 } ) , } } \end{array}
$$

where $x _ { h } ( t ) \ = \ \sum _ { | k | < N } x _ { h } ^ { k } ( t )$ with $x _ { h } ^ { k } ( t ) = \mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \zeta ^ { k } ( t )$ and $q _ { h } ( t , \tau ) = \sum _ { | k | < N } q _ { h } ^ { k } ( t , \tau )$ with $q _ { h } ^ { k } ( t , \tau ) =$ $\mathrm { e } ^ { \mathrm { i } k \tilde { \omega } t } \xi ^ { k } ( t , \tau )$ . Rewrite the equation in terms of $x _ { h } ^ { k }$ and then we get

$$
\begin{array} { r } { P L ( h D ) P ^ { \mathrm { H } } x _ { h } ^ { k } ( t ) = - h \nabla _ { x ^ { - k } } \mathcal { U } ( \vec { q } ( t , \tau ) ) + \mathcal { O } ( h ^ { N + 2 } ) , } \end{array}
$$

where $\mathcal { U } \big ( \vec { q } ( t , \tau ) \big )$ is defined as

$$
\mathcal { U } ( \vec { q } ( t , \tau ) ) = \int _ { 0 } ^ { 1 } U ( q _ { h } ^ { 0 } ( t , \tau ) ) d \tau + \sum _ { s ( \alpha ) = 0 } \int _ { 0 } ^ { 1 } \frac { 1 } { m ! } U ^ { ( m ) } ( q _ { h } ^ { 0 } ( t , \tau ) ) ( q _ { h } ( t , \tau ) ) ^ { \alpha } d \tau\tag{31}
$$

with

$$
\vec { q } ( t , \tau ) = \bigl ( q _ { h } ^ { - N + 1 } ( t , \tau ) , \cdot \cdot \cdot , q _ { h } ^ { - 1 } ( t , \tau ) , q _ { h } ^ { 0 } ( t , \tau ) , q _ { h } ^ { 1 } ( t , \tau ) , \cdot \cdot \cdot , q _ { h } ^ { N - 1 } ( t , \tau ) \bigr ) .
$$



---
> 📄 **Página 13**
---

Define the vector function

$$
\vec { q } ( \lambda , t , \tau ) = \bigl ( \mathrm { e } ^ { \mathrm { i } ( - N + 1 ) \lambda \tilde { \omega } } q _ { h } ^ { - N + 1 } ( t , \tau ) , \cdot \cdot \cdot , q _ { h } ^ { 0 } ( t , \tau ) , \cdot \cdot \cdot , \mathrm { e } ^ { \mathrm { i } ( N - 1 ) \lambda \tilde { \omega } } q _ { h } ^ { N - 1 } ( t , \tau ) \bigr ) .
$$

We have the invariance property that $\mathcal { U } ( \vec { q } ( \lambda , t , \tau ) )$ is independent of λ and $\tau .$ . Thus, diferentiation with respect λ implies

$$
\begin{array} { l } { \displaystyle 0 = \frac { \partial } { \partial \lambda } \mathcal { U } ( \vec { q } ( \lambda , t , \tau ) ) = \left( \frac { \partial } { \partial q } \mathcal { U } ( \vec { q } ( \lambda , t , \tau ) ) \right) ^ { \top } \frac { \partial } { \partial \lambda } \vec { q } ( \lambda , t , \tau ) } \\ { \displaystyle = \sum _ { | k | < N } \mathrm { i } k \tilde { \omega } \mathrm { e } ^ { \mathrm { i } k \lambda \tilde { \omega } } ( q _ { h } ^ { k } ( \lambda , t , \tau ) ) ^ { \top } \nabla _ { k } \mathcal { U } ( \vec { q } ( \lambda , t , \tau ) ) . } \end{array}
$$

By letting $\lambda = 0$ and $\begin{array} { r } { \tau = \frac { 1 } { 2 } } \end{array}$ , we obtain $\sum _ { | k | < N } \mathrm { i } k \tilde { \omega } ( q _ { h } ^ { k } ( t , { \frac { 1 } { 2 } } ) ) ^ { \top } \nabla _ { k } \mathcal { U } ( \vec { q } ( t , { \frac { 1 } { 2 } } ) ) = 0$ . Consequently, we have

$$
\begin{array} { r l } & { 0 = \displaystyle \sum _ { | k | < N } \mathrm { i } k \widetilde { \omega } ( q _ { h } ^ { - k } ( t , \frac { 1 } { 2 } ) ) ^ { \top } \nabla _ { - k } \mathcal { U } ( \widetilde { q } ( t , \frac { 1 } { 2 } ) ) } \\ & { \ = \displaystyle \sum _ { | k | < N } \mathrm { i } k \widetilde { \omega } ( q _ { h } ^ { - k } ( t , \frac { 1 } { 2 } ) ) ^ { \top } \frac { 1 } { - h } P L ( h D ) P ^ { \mathrm { H } } x _ { h } ^ { k } ( t ) + \mathcal { O } ( h ^ { N } ) } \\ & { \ = \displaystyle \sum _ { | k | < N } \mathrm { i } k \widetilde { \omega } ( q _ { h } ^ { k } ( t , \frac { 1 } { 2 } ) ) ^ { \top } \frac { 1 } { - h } P L ( h D ) P ^ { \mathrm { H } } x _ { h } ^ { k } ( t ) + \mathcal { O } ( h ^ { N } ) } \\ & { \ = \displaystyle \sum _ { | k | < N } \frac { \mathrm { i } k \widetilde { \omega } } { - h } ( \widetilde { \xi } ^ { k } ( t , \frac { 1 } { 2 } ) ) ^ { \top } P L ( h D + \mathrm { i } h k \widetilde { \omega } ) P ^ { \mathrm { H } } \zeta ^ { k } ( t ) + \mathcal { O } ( h ^ { N } ) . } \end{array}\tag{32}
$$

According to the relation of the coeficient functions given in Theorem 5.3, we obtain

$$
\begin{array} { l } { \displaystyle \mathcal { O } ( h ^ { N } ) = \sum _ { | k | < N } \frac { \mathrm { i } k \tilde { \omega } } { - h } ( \tilde { \xi } ^ { k } ( t , \frac 1 2 ) ) ^ { \top } P ^ { \mathrm { H } } P L ( h D + \mathrm { i } h k \tilde { \omega } ) P ^ { \mathrm { H } } P \tilde { \zeta } ^ { k } ( t ) } \\ { = \displaystyle \sum _ { | k | < N } \frac { \mathrm { i } k \tilde { \omega } } { - h } ( \tilde { \xi } ^ { k } ( t , \frac 1 2 ) ) ^ { \top } L ( h D + \mathrm { i } h k \tilde { \omega } ) \tilde { \zeta } ^ { k } ( t ) } \\ { = \displaystyle \sum _ { | k | < N } \frac { \mathrm { i } k \tilde { \omega } } { - h } \big ( L _ { 5 } ( h D , \frac 1 2 , - k ) \overline { { \tilde { \zeta } ^ { k } } } ( t , \frac 1 2 ) \big ) ^ { \top } L ( h D + \mathrm { i } h k \tilde { \omega } ) \tilde { \zeta } ^ { k } ( t ) . } \end{array}\tag{33}
$$

By Proposition 5.1 and the following the “magic formulas” on p. 508 of [16], it can be verified that the right-hand side of (33) is a total derivative. This proves that there exists a function $\widehat { \mathcal { M } }$ such that $\begin{array} { r } { \frac { d } { d t } \widehat { \mathcal { M } } [ \vec { \tilde { \zeta } } , \vec { \tilde { \eta } } ] = \mathcal { O } ( h ^ { N } ) } \end{array}$ . The first statement follows by integration this result.

cBased on the bounds of the coeficients functions given in Theorem 5.2, the $\widehat { \mathcal { H } }$ can be expressed as

$$
\begin{array} { r l r } & { } & { \widehat { \mathcal { M } } [ \vec { \zeta } , \vec { \tilde { \eta } } ] = \displaystyle \frac { 1 } { 2 } \frac { \frac { 1 } { 2 } h \tilde { \omega } ^ { 3 } \cos \left( \frac { 1 } { 2 } h \tilde { \omega } \right) } { \sin \left( \frac { 1 } { 2 } h \tilde { \omega } \right) } \big ( \left| \tilde { \zeta } _ { 1 } ^ { 1 } \right| ^ { 2 } + \left| \tilde { \zeta } _ { - 1 } ^ { - 1 } \right| ^ { 2 } \big ) + \mathcal { O } ( h ^ { 2 } ) } \\ & { } & { \mathrm { ~ } = \displaystyle \frac { 1 } { 2 } \frac { \frac { 1 } { 2 } h \tilde { \omega } \cos \left( \frac { 1 } { 2 } h \tilde { \omega } \right) } { \sin \left( \frac { 1 } { 2 } h \tilde { \omega } \right) } \big ( \left| \tilde { \eta } _ { 1 } ^ { 1 } \right| ^ { 2 } + \left| \tilde { \eta } _ { - 1 } ^ { - 1 } \right| ^ { 2 } \big ) + \mathcal { O } ( h ) , } \end{array}
$$

where the second formula of (26) was used. This implies the second statement of the theorem.



---
> 📄 **Página 14**
---



---
> 📄 **Página 15** *(aprox)*
---



---
> 📄 **Página 16** *(aprox)*
---

## 5.3 Long time magnetic moment conservation

From the bounds presented in Theorem 5.2 and from the expression (14) it follows that

$$
I ( x ^ { n } , v ^ { n } ) = \tilde { I } ( \tilde { x } ^ { n } , \tilde { v } ^ { n } ) = \frac { 1 } { 2 \left| \tilde { B } \right| } \big ( \left| \tilde { \eta } _ { 1 } ^ { 1 } \right| ^ { 2 } + \left| \tilde { \eta } _ { - 1 } ^ { - 1 } \right| ^ { 2 } \big ) + \mathcal { O } ( h ) .
$$

Looking closing at this formula and (30), we get the following relationship between the magnetic moment and the almost-invariant ${ \widehat { \mathcal { M } } } :$

$$
\widetilde { I } ( \tilde { x } ^ { n } , \tilde { v } ^ { n } ) = \frac { 1 } { \left| \tilde { B } \right| } \frac { \tan ( \frac { 1 } { 2 } h \tilde { \omega } ) } { \frac { 1 } { 2 } h \tilde { \omega } } \widehat { M } [ \vec { \zeta } , \vec { \tilde { \eta } } ] + \mathcal { O } \Big ( \frac { 1 } { \left| \cos ( \frac { 1 } { 2 } h \tilde { \omega } ) \right| } h \Big ) + \mathcal { O } ( h ) .
$$

Based on the above analysis and following the way used in Chapter XIII of [16], Theorem 3.3 is easily proved by patching together the local near-conservation result.

## 6 Conclusions

In this paper, we have studied exponential energy-preserving methods for charged-particle dynamics in a strong and constant magnetic field. It was shown that this method can exactly preserve the energy of the charged-particle dynamics. It is worth mentioning that the long-time magnetic moment conservation was also been researched by deriving a modulated Fourier expansion of the method and showing an almost-invariant of the modulation system. In this paper, we have also studied other properties of the method. The efectiveness of the method is emphasized by carrying out a numerical experiment.

## Acknowledgements

The author is grateful to Professor Christian Lubich for drawing my attention to the charged-particle dynamics and the long-term analysis of energy-preserving methods.

## References

[1] V. I. Arnold, V. V. Kozlov, A. I. Neishtadt, Mathematical Aspects of Classical and Celestial Mechanics, Springer, Berlin, 1997

[2] J. P. Boris, Relativistic plasma simulation-optimization of a hybrid code, Proceeding of Fourth Conference on Numerical Simulations of Plasmas, pages 3-67, November 1970

[3] L. Brugnano, F. Iavernaro, D. Trigiante, Hamiltonan Boundary Value Methods (Energy Preserving Discrete Line Integral Methods), J. Numer. Anal. Ind. Appl. Math. 5 (2010) 13-17.

[4] J. R. Cary, A. J. Brizard, Hamiltonian theory of guiding-center motion, Rev. Modern Phys. 81 (2009) 693-738

[5] E. Celledoni, R. I. Mclachlan, B. Owren, and G. R. W. Quispel, Energy-preserving integrators and the structure of B-series, Found. Comput. Math. 10 (2010) 673-693.

[6] D. Cohen, L. Gauckler, E. Hairer, C. Lubich, Long-term analysis of numerical integrators for oscillatory Hamiltonian systems under minimal non-resonance conditions, BIT 55 (2015) 705-732

[7] D. Cohen, E. Hairer, C. Lubich, Conservation of energy, momentum and actions in numerical discretizations of nonlinear wave equations, Numer. Math. 110 (2008) 113-143

[8] C. L. Ellison, J. W. Burby, and H. Qin, Comment on “Symplectic integration of mag- netic systems”: A proof that the Boris algorithm is not variational. J. Comput. Phys., 301:489C493, 2015.

[9] L. Gauckler, E. Hairer, C. Lubich, Energy separation in oscillatory Hamiltonian systems without any non-resonance condition, Comm. Math. Phys. 321 (2013) 803-815

[10] E. Hairer, Energy-preserving variant of collocation methods, J. Numer. Anal. Ind. Appl. Math. 5 (2010) 73-84.

[11] E. Hairer, C. Lubich, Long-time energy conservation of numerical methods for oscillatory diferential equations, SIAM J. Numer. Anal. 38 (2000) 414-441

[12] E. Hairer, C. Lubich, Long-term analysis of the St¨ormer-Verlet method for Hamiltonian systems with a solution-dependent high frequency, Numer. Math. 134 (2016) 119-138

[13] E. Hairer, C. Lubich, Energy behaviour of the Boris method for charged-particle dynamics, BIT 58 (2018) 969-979

[14] E. Hairer, C. Lubich, Symmetric multistep methods for charged-particle dynamics, SMAI J. Comput. Math. 3 (2017) 205-218

[15] E. Hairer, C. Lubich, Long-term analysis of a variational integrator for charged-particle dynamics in a strong magnetic field. Preprint, 2018

[16] E. Hairer, C. Lubich, G. Wanner, Geometric Numerical Integration: Structure-Preserving Algorithms for Ordinary Diferential Equations, 2nd edn. Springer-Verlag, Berlin, Heidelberg, 2006

[17] Y. He, Y. Sun, J. Liu, H. Qin, Volume-preserving algorithms for charged particle dynamics, J. Comput. Phys. 281 (2015) 135-147

[18] Y. He, Z. Zhou, Y. Sun, J. Liu, H. Qin, Explicit K-symplectic algorithms for charged particle dynamics, Phys. Lett. A 381 (2017) 568-573

[19] M. Hochbruck, A. Ostermann, Exponential integrators, Acta Numer. 19 (2010) 209–286

[20] M. Hochbruck, A. Ostermann, J. Schweitzer, Exponential rosenbrock-type methods, SIAM J. Numer. Anal. 47 (2009) 786-803

[21] Y.W. Li, X. Wu, Exponential integrators preserving first integrals or Lyapunov functions for conservative or dissipative systems, SIAM J. Sci. Comput. 38 (2016) 1876-1895.

[22] C. Lubich, B. Wang, Explicit symmetric exponential integrators for charged-particle dynamics in a strong and constant magnetic field, Preprint, 2018.

[23] R. I. McLachlan, G. R. W. Quispel, Discrete gradient methods have an energy conservation law, Discrete Contin. Dyn. Syst. 34 (2014) 1099-1104.

[24] L. Mei, X. Wu, Symplectic exponential Runge–Kutta methods for solving nonlinear Hamiltonian systems, J. Comput. Phys. 338 (2017) 567-584

[25] T. G. Northrop, The adiabatic motion of charged particles. Interscience Tracts on Physics and Astronomy, Vol. 21. Interscience Publishers John Wiley and Sons New York- London-Sydney, 1963

[26] H. Qin, S. Zhang, J. Xiao, J. Liu, Y. Sun, W. M. Tang, Why is Boris algorithm so good? Physics of Plasmas, 20 (2013) 084503

[27] G. R. W. Quispel, D. I. McLaren, A new class of energy-preserving numerical integration methods, J. Phys. A 41 (045206) (2008) 7pp.

[28] J.M. Sanz-Serna, Modulated Fourier expansions and heterogeneous multiscale methods, IMA J. Numer. Anal. 29 (2009) 595-605

[29] M. Tao, Explicit high-order symplectic integrators for charged particles in general electromagnetic fields, J. Comput. Phys. 327 (2016) 245-251

[30] B. Wang, A. Iserles, X. Wu, Arbitrary-order trigonometric Fourier collocation methods for multi-frequency oscillatory systems, Found. Comput. Math. 16 (2016) 151-181

[31] B. Wang, X. Wu, A new high precision energy-preserving integrator for system of oscillatory second-order diferential equations, Phys. Lett. A 376 (2012) 1185-1190.

[32] B. Wang, X. Wu, F. Meng, Trigonometric collocation methods based on Lagrange basis polynomials for multi-frequency oscillatory second-order diferential equations, J. Comput. Appl. Math. 313 (2017) 185-201

[33] S. D. Webb, Symplectic integration of magnetic systems, J. Comput. Phys. 270 (2014) 570-576

[34] X. Wu, B. Wang, Recent Developments in Structure-Preserving Algorithms for Oscillatory Diferential Equations, Springer Nature Singapore Pte Ltd, 2018.

[35] R. Zhang, H. Qin, Y. Tang, J. Liu, Y. He, J. Xiao, Explicit symplectic algorithms based on generating functions for charged particle dynamics, Phys. Revi. E 94 (2016) 013205