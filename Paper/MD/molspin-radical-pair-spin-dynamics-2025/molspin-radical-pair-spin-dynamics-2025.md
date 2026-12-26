---
pdf_source: 'molspin-radical-pair-spin-dynamics-2025.pdf'
converted_at: '2026-12-24T13:26:29.431955'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 448.0
---



---
> 📄 **Página 1**
---

# Introduction to modelling radical pair quantum spin dynamics with tensor networks

Kentaro Hino,<sup>1,</sup> <sup>a)</sup> Damyan S. Frantzov,<sup>2</sup> Yuki Kurashige,<sup>1,</sup> <sup>3</sup> and Lewis M. Antill<sup>4,</sup> <sup>b)</sup>

<sup>1)</sup>Department of Chemistry, Graduate School of Science, Kyoto University, Kitashirakawa Oiwake-cho, Sakyo, Kyoto, 606-8502, Japan

<sup>2)</sup>Department of Chemistry, Chemistry Research Laboratory, University of Oxford, Oxford, OX1 3TA, United Kingdom

<sup>3)</sup>CREST, JST, Honcho 4-1-8, Kawaguchi, Saitama, 332-0012, Japan

<sup>4)</sup>Institute of Quantum Biophysics, Department of Biophysics, Sungkyunkwan University, Suwon, 16419, Republic of Korea

(Dated: 1 December 2025)

Radical pairs are short-lived, spin-correlated intermediates that underpin processes in chemistry, biology, and emerging quantum technologies. Their behaviour is governed by coupled electron-nuclear spin dynamics and is sensitive to weak magnetic fields, but full quantum treatments have been obstructed by the extreme computational cost of modelling many interacting spins. Here, this barrier is removed, demonstrating that open-system radical-pair dynamics can be resolved at nuclear-spin scales previously intractable, explicitly reaching regimes with tens of coupled nuclei and validated up to 60 spins. In biologically relevant flavin tryptophan radical pairs, electron-transfer pathways and magnetic-field anisotropy are found to reshape spin evolution and, in turn, spin-selective reaction yields. The resulting directional responses expose a strong mechanistic link between the nuclear environment, magnetic geometry, and chemical outcome — a relationship central to hypotheses of avian magnetoreception and other magnetic-field efects in biology. This establishes a widely applicable simulation framework that removes a long-standing barrier in spin chemistry, quantum biology, and spin-based device science.

arXiv:2509.22104v2 [quant-ph] 27 Nov 2025

## INTRODUCTION

Schrödinger approaches<sup>11</sup> retain the full quantum structure but still confront the exponential scaling in (ii). Classical-vector approximations alleviate this burden<sup>7,8</sup> and reliably capture magnetic-field efects at high fields or large bath sizes, though a fully quantum treatment becomes essential when non-Markovian hyperfine-mediated relaxation is significant<sup>9</sup>.

Spin relaxation in molecular systems governs key mechanistic pathways across quantum computing archi tectures, spintronic devices, and quantum-biophysical processes. In magnetic-resonance experiments, controlling relaxation pathways provides an additional lever for extracting electronic and nuclear spin information. Radical-pair relaxation dynamics, in particular, underpin excited-state reactivity in organic semiconductors<sup>1,2</sup>, define coherence lifetimes in molecular qubits<sup>3,4</sup>, and are implicated in the magnetic compass sense of migratory birds<sup>5,6</sup>.

With respect to (iii), ultrafast vibrational modes (fsps) are commonly coarse-grained into Markovian decay channels, as in the Haberkorn model<sup>13</sup> and Bloch-Redfield-Wangsness theory<sup>14,15</sup>. Working in Liouville space removes the need for ensemble averaging and enables general relaxation superoperators or Lindblad jumps, whereas Hilbert-space stochastic schemes incorporate similar physics via quantum-jump trajectories<sup>16</sup>.

A radical pair typically comprises two unpaired electrons coupled to tens of surrounding nuclei and subjected to external magnetic fields of arbitrary magnitudes and orientations. Existing theoretical frameworks span classical descriptions of the nuclear bath<sup>7–10</sup> to full quantum models treating both nuclear and electronic spins<sup>11</sup>. Three barriers set the practical limits of simulation: (i) the nuclei occupy a room-temperature mixed state, requiring ensemble averaging over many initial conditions; (ii) the Hilbert and Liouville spaces expand exponentially with increasing nuclei; (iii) spin relaxation unfolds on 1 ns to 1 µs time scales, necessitating numerically stable long-time propagation.

Tensor networks ofer a natural route past exponential complexity in many-body quantum dynamics. In particular, matrix-product-state (MPS) methods based on the density-matrix renormalisation group<sup>17</sup> and timeevolving block decimation (TEBD)<sup>18,19</sup> have become standard and have reached isotropic central-spin systems with up to 999 bath spins<sup>20</sup>.

More recently, projector-splitting integrators have been derived from the time-dependent variational principle (TDVP)<sup>21–23</sup> enable real-time evolution for Hamiltonians with long-range couplings, beyond the nearestneighbour scope of TEBD.

Challenge (i) is often handled via Monte-Carlo sampling over initial nuclear configurations<sup>12</sup>. Stochastic

Exact open-system methods such as the hierarchical equations of motion<sup>24</sup> and tensor-network simulations of the spin-boson model via TDVP<sup>25</sup> further illustrate the reach of these approaches; however, radical-pair applications have remained limited due to the required dual expertise in open-quantum tensor methods and spin chemistry.

<sup>a)</sup>Electronic mail: hino@theoc.kuchem.kyoto-u.ac.jp

<sup>b)</sup>Electronic mail: lewis.antill@g.skku.edu



---
> 📄 **Página 2**
---

![](IMG/p1_b51015492e6466c2b836a301d8425fb607447ccf78244efe99e0dc0a5b8e2be5.jpg)  
FIG. 1. Radical-pair model and workflow. Schematic of a typical radical-pair system. Spin evolution is computed with tensor-network simulators (MPS, vMPDO, LPMPS), and spin-selective reaction yields are obtained from a kinetic scheme driven by cumulative (time-integrated) state populations produced by the spin dynamics.

This work, therefore, pursues three aims: (i) to introduce and benchmark modern tensor-network techniques within spin chemistry and delineate the scale of problems now tractable; (ii) to articulate the radical-pair problem to the broader physics community and clarify its intrinsic challenges; and (iii) to demonstrate a biologically consequential quantum-spin phenomenon — avian magnetoreception — as an application context (see Fig. 1).

## I. THREE TENSOR NETWORK METHODS FOR RADICAL PAIR MIXED STATES

We first recall the structure of the radical-pair Hilbert space before introducing the three tensornetwork representations used in this work. The full Hilbert space is spanned by (i) the electronic spin basis $\begin{array} { r l r } { | \sigma _ { \mathrm { e l } } \rangle } & { { } \in } & { \left\{ \left| T _ { + } \right. , \left| \tilde { T _ { 0 } } \right. , \left| S \right. , \left| T _ { - } \right. \right\} } \end{array}$ ∈ $\left\{ \left| I ^ { ( i , j ) } ; \bar { I ^ { ( i , j ) } } \right. , | I ^ { ( i , j ) } ; I ^ { ( i , j ) } - \bar { 1 } \right\} , \cdots , | I ^ { ( i , j ) } ; \bar { - I ^ { ( i , j ) } } \right. \left\}$ where $I ^ { ( i , j ) }$ is the spin quantum number of the j-th nucleus coupled to electron i. The two-electron basis $\{ \vert \uparrow \uparrow \rangle , \vert \uparrow \downarrow \rangle , \vert \downarrow \uparrow \rangle , \vert \downarrow \downarrow \rangle \}$ is rotated into the singlet-triplet basis by

$$
\begin{array} { l } { \displaystyle | T _ { + } \rangle : = | \uparrow \uparrow \rangle , } \\ { \displaystyle | T _ { 0 } \rangle : = \frac { 1 } { \sqrt { 2 } } \left( | \uparrow \downarrow \rangle + | \downarrow \uparrow \rangle \right) , } \\ { \displaystyle | T _ { - } \rangle : = | \downarrow \downarrow \rangle } \\ { \displaystyle | S \rangle : = \frac { 1 } { \sqrt { 2 } } \left( | \uparrow \downarrow \rangle - | \downarrow \uparrow \rangle \right) . } \end{array}\tag{1}
$$

The total Hamiltonian is written as

$$
\hat { H } _ { \mathrm { t o t a l } } = \hat { H } _ { \mathrm { Z } } + \hat { H } _ { \mathrm { H } } + \hat { H } _ { \mathrm { J } } + \hat { H } _ { \mathrm { D } } + \hat { H } _ { \mathrm { K } }\tag{2}
$$

with the constituent terms

$$
\begin{array} { l } { { \displaystyle \hat { H } _ { \mathrm { Z } } = - { \bf B } ^ { \top } \cdot \sum _ { i = 1 } ^ { 2 } \left( \gamma ^ { ( \mathrm { e } ) } \hat { \bf S } _ { i } + \sum _ { j = 1 } ^ { N _ { i } } \gamma _ { i , j } ^ { ( \mathrm { n } ) } \hat { \bf I } _ { i , j } \right) } } \\ { { \displaystyle \hat { H } _ { \mathrm { H } } = | \gamma ^ { ( \mathrm { e } ) } | \sum _ { i = 1 } ^ { 2 } \sum _ { j = 1 } ^ { N _ { i } } \hat { \bf S } _ { i } ^ { \top } \cdot { \bf A } _ { i , j } \cdot \hat { \bf I } _ { \mathrm { k } , j } } } \\ { { \displaystyle \hat { H } _ { \mathrm { J } } = - J \gamma ^ { ( \mathrm { e } ) } | \gamma ^ { ( \mathrm { e } ) } \left( 2 \hat { \bf S } _ { 1 } ^ { \top } \cdot \hat { \bf S } _ { 2 } - \frac { 1 } { 2 } \hat { \bf l } \right) } } \\ { { \displaystyle \hat { H } _ { \mathrm { D } } = | \gamma ^ { ( \mathrm { e } ) } | \hat { \bf S } _ { 1 } ^ { \top } \cdot { \bf D } \cdot { \bf S } _ { 2 } } } \\ { { \displaystyle \hat { H } _ { \mathrm { K } } = - \frac { i } { 2 } \left( k _ { S } \hat { P } _ { S } + k _ { T } \hat { P } _ { T } \right) } } \end{array}\tag{3}
$$

where $\hat { H } _ { \mathrm { Z } } , \hat { H } _ { \mathrm { H } } , \hat { H } _ { \mathrm { J } } , \hat { H } _ { \mathrm { D } } , \hat { H } _ { \mathrm { K } }$ represent the Zeeman, hyperfine, exchange, dipolar, and Haberkorn terms, respectively. Here $i \in \{ 1 , 2 \}$ indexes electrons and $j \in$ $\{ 1 , 2 , \cdots , N _ { i } \}$ indexes nuclei. The spin operators are $\hat { \bf S } _ { i } ~ = ~ \left\lceil \hat { \bf S } _ { x } ^ { i } , \hat { \bf S } _ { y } ^ { i } , \hat { \bf S } _ { z } ^ { i } \right\rceil ^ { \top }$ and $\begin{array} { r l r } { \hat { \bf I } _ { i , j } } & { = } & { \left\lceil \hat { \bf I } _ { x } ^ { i , j } , \hat { \bf I } _ { y } ^ { i , j } , \hat { \bf I } _ { z } ^ { i , j } \right\rceil ^ { \top } ; \hat { P } _ { S } = } \end{array}$ $\frac { 1 } { 4 } \hat { \mathbb { 1 } } _ { 4 } - \hat { \mathbf { S } } _ { 1 } ^ { \bar { \top } } \cdot \hat { \mathbf { S } } _ { 2 }$ and $\bar { P } _ { T } = \hat { 1 } _ { 4 } - \hat { P } _ { S }$ are the singlet/triplet projection operators. The gyromagnetic ratios are $\gamma ^ { \left( \mathrm { e } \right) }$ (electrons) and $\gamma _ { i , j } ^ { ( \mathrm { n } ) }$ (nuclei). We set $\hbar = 1$ and work in energy units scaled by $| \gamma ^ { ( \mathrm { e } ) } | \hbar$ . The parameters are: magnetic field $\mathbf { B _ { \lambda } } \in \mathbb { R } ^ { 3 }$ , hyperfine tensors $\mathbf { A } _ { i , j } \in \mathbb { R } ^ { 3 \times 3 }$ , exchange coupling constant $J \in \mathbb R$ , dipolar tensor $\mathbf { D } \in \mathbb { R } ^ { 3 \times 3 }$ , and spin-selective reaction rates $k _ { S }$ and $k _ { T }$

Observable radical-pair outputs are typically electronic-state populations, written as

$$
\begin{array} { r l } & { \langle P _ { X } ( t ) \rangle } \\ & { = \displaystyle \frac { 1 } { Z } \mathrm { T r } \left( \hat { P } _ { X } \hat { \rho } ( t ) \right) } \\ & { = \displaystyle \frac { 1 } { Z } \mathrm { T r } \left( \hat { P } _ { X } { U } ( t ) \left| \Psi _ { \mathrm { e l e } } ( 0 ) \right. \left. \Psi _ { \mathrm { e l e } } ( 0 ) \right| { U } ( t ) ^ { \dagger } \right) } \\ & { = \displaystyle \int \mathrm { d } \Omega p ( \Omega ) \left. \Psi _ { \mathrm { e l e } } ( 0 ) \Omega \right| \hat { U } ( t ) ^ { \dagger } \hat { P } _ { X } \hat { U } ( t ) \left| \Psi _ { \mathrm { e l e } } ( 0 ) \Omega \right. , } \end{array}\tag{4}
$$

In stochastic wavefunction or classical-vector approaches, the trace is replaced by Monte-Carlo insertion of the identity into $| \bar { \Psi _ { \mathrm { e l e } } } ( 0 ) \rangle \hat { \mathbb { 1 } } \stackrel { \sim } { \langle \Psi _ { \mathrm { e l e } } ( 0 ) | }$ , sampling initial nuclear configurations Ω.

We now describe the three one-dimensional tensor network ansätze used.

(1) Stochastic MPS (Hilbert-space ensemble):

$$
\sum _ { \sigma _ { 1 } , \sigma _ { 2 } , \cdots , \sigma _ { N } } \sum _ { \alpha _ { 1 } , \cdots , \alpha _ { N - 1 } } A _ { \alpha _ { 1 } } ^ { \sigma _ { 1 } } A _ { \alpha _ { 1 } \alpha _ { 2 } } ^ { \sigma _ { 2 } } \cdot \cdot \cdot A _ { \alpha _ { N - 1 } } ^ { \sigma _ { N } } \left| \sigma _ { 1 } , \sigma _ { 2 } , \cdot \cdot \cdot , \sigma _ { N } \right. ,\tag{5}
$$

where the local basis sites $\left| \sigma _ { k } \right.$ enumerate electronic and nuclear degrees of freedom, and the expectation values are taken over Monte-Carlo trajectories.



---
> 📄 **Página 3**
---

(2) Vectorised MPDO (Liouville-space tensor-train):

$$
\sum _ { \rho _ { 1 } , \rho _ { 2 } , \cdots , \rho _ { N } } \sum _ { \gamma _ { 1 } , \cdots , \gamma _ { N - 1 } } C _ { \gamma _ { 1 } } ^ { \rho _ { 1 } } C _ { \gamma _ { 1 } \gamma _ { 2 } } ^ { \rho _ { 2 } } \cdots C _ { \gamma _ { N - 1 } } ^ { \rho _ { N } } \vert \rho _ { 1 } , \rho _ { 2 } , \cdots , \rho _ { N } \rangle \rangle ,\tag{6}
$$

with the local Liouville basis $| \rho _ { k } \rangle \rangle : = \mathrm { v e c } ( | \sigma _ { k } ^ { \prime } \rangle \langle \sigma _ { k } | ) \ \in$ $\mathbb { C } ^ { d _ { k } ^ { 2 } }$ . This low-rank representation can violate complete positivity or trace preservation if the bond dimension $\chi$ is insuficient.

(3) Locally purified MPS (deterministic MPDO via ancillas):

$$
\hat { \rho } _ { \mathrm { p h y s } } ( t ) = \mathrm { T r } _ { \{ s _ { 1 } , s _ { 2 } , \cdots , s _ { N } \} } \left\{ | \Psi ( t ) \rangle \langle \Psi ( t ) | \right\} ,\tag{7}
$$

where $| \Psi ( t ) \rangle$ is a matrix product state spanned by physical sites $\{ \vert \sigma _ { k } \rangle \}$ and ancilla sites $\left\{ \left. s _ { k } \right. \right\}$ }

$$
\sum _ { \{ \sigma \} , \{ s \} , \{ \alpha \} } A _ { \alpha _ { 1 } \alpha _ { 2 } \alpha _ { 3 } } ^ { \sigma _ { 1 } } A _ { \alpha _ { 2 } \alpha _ { 3 } } ^ { \sigma _ { 2 } } \cdot \cdot \cdot A _ { \alpha _ { 2 N - 1 } } ^ { s _ { N } } \left. \sigma _ { 1 } , s _ { 1 } , \sigma _ { 2 } , \cdot \cdot \cdot , s _ { N } \right. .\tag{8}
$$

This approach enforces positivity by construction through partial tracing over ancilla sites. We denote the bond dimensions of MPS, vMPDO and LPMPS by $m ,$ $\chi ,$ and r, respectively. Diagrammatic representations are shown in Fig. 2, with algorithmic specifics provided in Appendix A.

## II. CONVERGENCE BEHAVIOUR FOR AN 18-NUCLEAR-SPIN SYSTEM

## A. Spin model specification

We benchmark both stochastic (full wavefunction and MPS) and deterministic (vMPDO and LPMPS) approaches for a radical pair consisting of 18 nuclear spins in a flavin anion (i = 1) and a tryptophan cation (i = 2), for which the Hilbert space dimension is 5, 308, 416.

Isotropic hyperfine tensors $\mathbf { A } _ { i , j } ~ = ~ a _ { i , j } \hat { \mathbb { 1 } } _ { 3 }$ (listed in Table I) are used. The exchange coupling is set to $J ~ = ~ 0 . 2 2 4$ mT and the dipolar interaction is set to D = −0.38×diag $\left[ - \textstyle { \frac { 2 } { 3 } } , - \textstyle { \frac { 2 } { 3 } } , \frac { 4 } { 3 } \right]$ mT<sup>9,26</sup>. A Zeeman field is - applied along the z-axis at strengths 0.05 mT, 0.50 mT, and 5.00 mT.

The lowest field (0.05 mT) is comparable to the geomagnetic field and slightly splits $| T _ { + } \rangle$ and $| T _ { - } \rangle$ ; the intermediate field (0.50 mT) approaches 2J so that the Zeeman gap compensates for the exchange splitting between |S⟩ and $| T _ { + } \rangle ;$ ; and the high field (5.00 mT) isolates $| T _ { + } \rangle$ and $| T _ { - } \rangle$ from |S⟩ and $\left| { { T _ { 0 } } } \right.$ . Spin-selective decay rates in the Haberkorn model are set to $k _ { S } ~ =$ $k _ { T } ~ = ~ 1 ~ \mu \mathrm { s } ^ { - 1 }$ Initial nuclear configurations for the full-wavefunction approach are generated using SU(Z) sampling<sup>11,27</sup>, whereas for stochastic MPS, we employ spin-coherent-state $\mathrm { s a m p l i n g ^ { 2 8 } }$ . For all stochastic simulations, we find $K \ : = \ : 4 0 9 6$ trajectories to be suficient for convergence; the dependence on K is analysed in $\mathrm { A p \mathrm { - } }$ pendix D.

![](IMG/p1_046ae4403cfb74cf7743551e4785c315a43ded5ca8631da099336bea09030030.jpg)  
FIG. 2. Tensor-network representations and time evolution. (a) Schematic tensor-network layout for a radical-pair system with five nuclear spins. Purple nodes denote nuclear spins on molecule i = 1, light-blue nodes denote the two electronic-spin sites, and orange nodes denote nuclear spins on molecule i = 2. (b) Illustration of time evolution on the MPS/MPDO manifold via tangent-space projection under the time-dependent variational principle.

## B. Importance of a fully quantum-mechanical treatment

To assess the intrinsic dificulty of this system, Fig. 3a compares classical-vector approaches — Schulten-Wolynes (SW) theory<sup>7</sup> and semiclassical (SC) theory<sup>8,9</sup> — against fully quantum simulations (stochastic MPS with bond dimension $m = 1 6$ and the full wavefunction reference). SC equations of motion and observables are given in Appendix E. For the classical methods, we averaged over $\mathrm { \bar { 1 0 ^ { 7 } } }$ trajectories to ensure convergence. At low field $( | B _ { z } | = 0 . 0 5 \mathrm { \ m T } )$ ), SW performs poorly, whereas SC reproduces the qualitative trend but misses short-time oscillations. By contrast, MPS with $m = 1 6$ accurately captures the fluctuations and exhibits smaller deviations than SC even at long times. Thus, for this regime, MPS at modest m outperforms SC in both accuracy and computational eficiency.



---
> 📄 **Página 4**
---

## C. Dependence on tensor-network bond dimensions

We next examine the convergence with respect to the bond dimensions of MPS (m), vMPDO (χ), and LPMPS (r). Fig. 3b shows the bond-dimension dependence at $| B _ { z } | = 0 . 0 5 \ : \mathrm { m T }$ . Achieving 0.5% absolute accuracy in the singlet population at $t = 2 0 0$ ns requires $m = 1 2 8$ with $K = 4 0 9 6$ samples for MPS and $\chi = 1 0 2 4$ for vMPDO. For all tensor network methods, small bond dimensions induce non-physical oscillations, which are particularly pronounced in vMPDO. Deterministic approaches (vM-PDO and LPMPS) demand larger bond dimensions than stochastic MPS at comparable accuracy.

All methods agree well at short times $( t \lesssim 1 0 0$ ns), as the wavefunction and density matrix initially possess an efectively rank-1 structure $( { \mathrm { i . e . , ~ } } m = \chi = 1$ for MPS/vMPDO and $r = \operatorname* { m a x } { ( 2 I _ { i , j } + 1 ) } = 3$ for LPMPS). $\mathrm { A s }$ evolution proceeds, entanglement grows, and the quantum state spreads over larger Hilbert/Liouvillespace manifolds, eventually exceeding the representational capacity of low-rank tensor networks. For reference, the full-wavefunction corresponds to the limiting bond dimension $m = 1 5 3 6$ for this problem, enabling a direct quantification of the accuracy trade-of.

## D. Magnetic field dependence of convergence

Fig 3c shows the convergence behaviour at fixed bond dimension across diferent field strengths. Higher magnetic fields yield faster and more reliable convergence. This is consistent with the known result that classical treatments of the nuclear bath better reproduce magnetic-field responses in the high-field limit<sup>8</sup>.

Physically, increasing the external field suppresses nuclear-electron entanglement because hyperfine, exchange, and dipolar couplings become small relative to the dominant single-body Zeeman term. In the limiting case where exchange and dipolar interactions vanish, the two-electron problem factorises into two independent central-spin problems, and $\left| { { T _ { + } } } \right.$ and $\left| T _ { - } \right.$ states become negligible in the dynamics.

Since conventional EPR experiments operate at fields above 10 mT and over 1000 mT, the efective tensornetwork bond-dimension requirements in such regimes are substantially reduced. Scalability with respect to nuclear count is further discussed in Appendix F.

## III. ANISOTROPIC MAGNETOSENSITIVITY OF “TWO” RADICAL PAIRS

## A. Background and physical setting

The MPDO framework enables the study of electron hopping between radical pairs in cryptochrome, a candidate magnetosensor in the avian retina. In cryptochrome, cascaded chains of tryptophan (Trp) residues relay photogenerated ${ \mathrm { c h a r g e s } } ^ { 2 9 - 3 4 }$

Upon photoexcitation of flavin adenine dinucleotide (FAD), an electron hole is transferred to $\mathrm { T r p _ { A } }$ to form the initial radical pair $\mathrm { R P _ { A } }$ and is then relayed to $\mathrm { { T r p } _ { B } }$ $\mathrm { T r p } _ { \mathrm { C } } ,$ , and $\mathrm { T r p } _ { \mathrm { D } }$ on an ultrafast timescale. Fig. 4a schematically illustrates this process. Experiments indicate that $\mathrm { R P _ { C } }$ and $\mathrm { R P _ { D } }$ may coexist in equilibrium, while interconversion between $\mathrm { R P _ { A } } \to \mathrm { R P _ { B } }$ and $\mathrm { R P _ { B } } $ $\mathrm { R P _ { C } }$ occurs ultrafast<sup>34</sup>.

We simulate the simultaneous dynamics of the two rad ical pairs $\mathrm { R P _ { C } }$ and ${ \mathrm { R P } } _ { \mathrm { D } } .$ , consisting of one flavin anion and two tryptophan cations. Migratory birds are hypothesised to detect direction using anisotropic magnetic modulation of spin-selective product yields in such tran sient radical pairs<sup>5,6</sup>. Since the geomagnetic field is extremely weak $( \sim 0 . 0 5 ~ \mathrm { m T } )$ , subtle anisotropic responses are dificult to detect experimentally. An exact quantummechanical simulation of such spin dynamics can, therefore, provide mechanistic insight into avian magnetoreception.

## B. Electron-hopping model and tensor-network construction

We consider a system comprising two electronic spins and the nuclear spins from FAD, $\mathrm { T r p _ { C } }$ and ${ \mathrm { T r p } } _ { \mathrm { D } } ,$ , which we shall denote by $i = { 1 , 2 , 3 } ,$ respectively. Nuclear spins of the flavin anion are shared between the two radical pairs. The electronic sector spans eight states |↑↑ 0⟩, |↑↓ 0⟩, |↓↑ 0⟩, |↓↓ 0⟩, |↑ 0 ↑⟩, |↑ 0 ↓⟩, |↓ 0 ↑⟩, and $\left| \downarrow 0 \downarrow \right.$ which are rotated into the radical-pair basis $| T _ { + } ^ { \mathrm { C } } \rangle , | T _ { 0 } ^ { \mathrm { C } } \rangle$ $| S ^ { \mathrm { C } } \rangle , ~ | T _ { - } ^ { \mathrm { C } } \rangle , ~ | T _ { + } ^ { \mathrm { D } } \rangle , ~ | T _ { 0 } ^ { \mathrm { D } } \rangle , ~ | S ^ { \mathrm { D } } \rangle$ ⟩, and $| T _ { - } ^ { \mathrm { D } } \rangle$ in the usual manner. In the vMPDO representation, physical sites are ordered as $\mathrm { T r p _ { C } }$ nuclei → first half of FAD nuclei electronic spins → the second half of FAD nuclei → $\mathrm { T r p } _ { \mathrm { D } }$ nuclei. Within each molecule, nuclear sites are arranged such that strongly hyperfine-coupled spins are positioned closest to their electronic site in the tensor train. Hopping kinetic constants are taken from $\mathrm { R e f . ^ { 3 4 } }$ $( k _ { \mathrm { C  D } } = \bar { 1 5 } \mathrm { n s } ^ { - 1 }$ and $k _ { \mathrm { D \to C } } = 1 3 \ \mathrm { n s } ^ { - 1 } )$ , which are three orders of magnitude faster than Haberkorn recombination rates $k _ { S } ^ { W } = k _ { f } ^ { W } + k _ { r } ^ { W } , k _ { T } ^ { W } = k _ { f } ^ { W }$ for $W \in \{ \mathrm { C } , \mathrm { D } \}$ where the singlet recombination rate $k _ { r } ^ { \mathrm { C } } ~ = ~ 1 7 ~ ~ \mu \mathrm { s } ^ { - 1 }$ $k _ { r } ^ { \mathrm { D } } = 0 . 0 ~ \mu \mathrm { s } ^ { - 1 }$ and proton transfer rate to a stabilised product $k _ { f } ^ { \dot { \mathrm { C } } } = 5 . 7 ~ { \mu \mathrm { s } } ^ { - 1 } , ~ k _ { f } ^ { \mathrm { D } } = 1 0 ~ { \mu \mathrm { s } } ^ { - 1 }$ . Assuming the electron spin does not flip during hopping, we describe hopping using Lindblad operators,

$$
\mathcal { D } [ \hat { \rho } ] = \sum _ { \substack { j \in \{ \mathrm { C }  \mathrm { D } , \mathrm { D }  \mathrm { C } \} } } \hat { L } _ { j } \hat { \rho } \hat { L } _ { j } ^ { \dagger } - \frac { 1 } { 2 } \hat { L } _ { j } ^ { \dagger } \hat { L } _ { j } \hat { \rho } - \frac { 1 } { 2 } \hat { \rho } \hat { L } _ { j } ^ { \dagger } \hat { L } _ { j }\tag{9}
$$

where $\vert \mathrm { C } \rangle \langle \mathrm { D } \vert : = \vert S ^ { \mathrm { C } } \rangle \langle S ^ { \mathrm { D } } \vert + \vert T _ { + } ^ { \mathrm { C } } \rangle \langle T _ { + } ^ { \mathrm { D } } \vert + \vert T _ { - } ^ { \mathrm { C } } \rangle \langle T _ { - } ^ { \mathrm { D } } \vert +$ $\left| T _ { 0 } ^ { \mathrm { C } } \right. \left. T _ { 0 } ^ { \mathrm { D } } \right|$ , and $\left| \mathrm { D } \right. \left. \mathrm { C } \right|$ is the transpose of |C⟩ ⟨D|. Alternative frameworks model hopping as (i) a reset of nuclear environments<sup>7,35</sup>, or (ii) two density operators that exchange population<sup>36</sup>. In contrast, our approach retains nuclear memory and treats the coupled system within a single density operator with shared FAD nuclear sites.



---
> 📄 **Página 5**
---

![](IMG/p1_e95b7c60f90141f1818f7b9bb85def98f71bfc25316abfe15c81b35f79b136f5.jpg)

![](IMG/p1_f689d0fe550b550949202fda70c18dcf685646dd2e3ee9f3a60a2336588252a3.jpg)

![](IMG/p1_9a577d282e742477c90aaabbaf23054916a628bc5810cf498a6d7e84bbbdca89.jpg)  
FIG. 3. Convergence and classical-quantum comparison for an 18-nuclear-spin radical pair. (a) Population dynamics from classical-vector approaches (Schulten-Wolynes, SW; semiclassical, SC) compared against tensor-network MPS and the full wave function reference. (b) Convergence with bond dimension for $m \in \{ 1 6 , 6 4 , 1 2 8 \}$ (stochastic MPS with $K = 4 0 9 6$ trajectories) and $\chi , r \in$ {256, 1024, 1536} (vMPDO/LPMPS). Each trace shows the trajectory-averaged diagonal of the reduced density matrix. (c) Dependence of convergence on magnetic-field strength.



---
> 📄 **Página 6**
---

In vMPDO form, the nominal electron-site dimension is $\left( d _ { \mathrm { C } } + d _ { \mathrm { D } } \right) ^ { 2 } \ = \ 6 4$ where $d _ { \mathrm { C } } = d _ { \mathrm { D } } = 4$ . Since $\mathrm { T r p _ { C } }$ and $\mathrm { T r p } _ { \mathrm { D } }$ share FAD nuclei and there is no diabatic coupling between electronic sectors in the Liouvillian, all of-diagonal blocks $| X ^ { \mathrm { C } } \rangle \langle Y ^ { \mathrm { D } } |$ and $| X ^ { \mathrm { D } } \rangle \langle Y ^ { \mathrm { C } } |$ for $X , Y ~ \in ~ \{ T _ { + } , \bar { T _ { 0 } } , S , T _ { - } \}$ may be projected out. Consequently, the relevant electronic Liouville dimension reduces to $d _ { C } ^ { 2 } + d _ { D } ^ { 2 } = 3 2$

A further reduction applies to the three equivalent methyl protons in FAD. The tensor product $\Bigl ( \frac { 1 } { 2 } \Bigr ) ^ { \otimes 3 }$ decomposes into $\begin{array} { r } { \left( I _ { \mathrm { t o t } } = \frac { 3 } { 2 } \right) \oplus 2 \times \left( I _ { \mathrm { t o t } } = \frac { 1 } { 2 } \right) } \end{array}$ with sector      dimensions 4 and 2 (twice), respectively. The details of the symmetry reduction technique are described in $\mathrm { A p - }$ pendix G. Of-diagonal blocks between diferent nuclearmultiplicity sectors may be projected out, reducing the physical dimension of methyl-hydrogen sites from $( 2 ^ { 3 } ) ^ { 2 } =$ 64 to \$4 ^ { 2 } + 2 ^ { 2 } = 2 0$ . Equivalent reductions can also be implemented via explicit quantum-number conservation in tensor networks.

Exchange couplings J are taken from out-of-phase ES-EEM measurements<sup>37</sup>; dipolar couplings D are computed from PDB $\mathrm { 6 P U 0 ^ { 3 3 } }$ using a point-dipole model; hyperfine tensors A are obtained from density functional $\mathrm { { t h e o r y } ^ { 3 8 } }$ The resulting anisotropic coeficients $\mathbf { D } _ { 1 i } - 2 J _ { 1 i } \mathbb { 1 } _ { 3 } ~ ( i \in$ 2, 3) and $\bar { \mathbf { A } _ { i j } } \left( i \in \{ 1 , 2 , 3 \} \right)$ are listed in Appendix H.

## C. Anisotropic spin dynamics

To quantify the dependence of spin dynamics on magnetic-field orientation, we compute the relative singlet-yield ratio

$$
\begin{array} { c } { { { \displaystyle M ^ { W } ( t , \theta _ { k } ) = \frac { \Phi ^ { W } ( t , \theta _ { k } ) - \Phi _ { \mathrm { r e f } } ^ { W } ( t ) } { \Phi _ { \mathrm { r e f } } ^ { W } ( t ) } } , } } \\ { { \displaystyle } } \\ { { \Phi ^ { W } ( t , \theta ) = \int _ { 0 } ^ { t } \mathrm { d } \tau ~ k _ { f } ^ { W } \mathrm { T r } \left[ \hat { P } _ { S } ^ { W } \hat { \rho } ( \tau , \theta ) \right] , } } \\ { { \displaystyle \theta _ { k } \in \left\{ \frac { \pi k } { 8 } \bigg | k = 0 , 1 , 2 , \ldots , 7 \right\} , } } \\ { { { \displaystyle W \in \{ \mathrm { C } , \mathrm { D } \} } , } } \end{array}\tag{10}
$$

where the density operator $\hat { \rho } ( t , \theta )$ is propagated under a magnetic field $\textbf { B } = \left[ B _ { 0 } \sin \theta , 0 , B _ { 0 } \cos \theta \right] ^ { \top }$ with $B _ { 0 } = 0 . 0 5$ mT (Fig. 4c, d) and $B _ { 0 } = 5 . 0$ mT (Fig. 4e). The reference yield is the azimuthal average $\dot { \Phi } _ { \mathrm { r e f } } ^ { W } ( t ) ~ \stackrel { . } { = }$ $\textstyle { \frac { 1 } { 8 } } \sum _ { k = 0 } ^ { 7 } \Phi ^ { W } ( t , \theta _ { k } )$ with the polar angle fixed at $\phi = 0$ PThe initial state is the singlet of $\mathrm { R P _ { C } }$ and $\hat { \rho } = \hat { P } _ { S } ^ { \mathrm { C } } ;$ ; due to hopping, equilibrium with $\mathrm { R P _ { D } }$ is reached at a population ratio of $k _ { \mathrm { D \to C } } : k _ { \mathrm { C \to D } } = 1 . 3 : 1 . 5$ . All simulations use bond dimensions $\chi = r = 1 0 2 4$ and an Arnoldi integrator.

To examine the role of anisotropic hyperfine couplings, we vary a threshold $\left( { } ^ { 6 6 } \mathrm { c u t o f f ^ { \prime \prime } } \right)$ defined as the mean absolute eigenvalue of the hyperfine tensor. Reference singlet yields are shown in Fig 4b. A 0.3 mT cutof (16 nuclei) sufices for approximate convergence. At geomagnetic field strength, Fig. 4c, d shows that a z-aligned field enhances the singlet-yield ratio by 0.10%.

We further compare simulations of (i) independent $\mathrm { R P _ { C } }$ and $\mathrm { R P _ { D } }$ , and (ii) the coupled two-pair system. The anisotropic response of $\mathrm { R P _ { D } }$ sharpens over time, whereas $\mathrm { R P _ { C } }$ does not; the two-pair model reproduces the $\mathrm { R P _ { D } } \cdot$ like behaviour. When too few hyperfine nuclei are included, $\mathrm { R P _ { D } }$ exhibits a distinct time-dependence in its anisotropy, indicating that nuclei excluded at the 0.3 mT threshold (e.g., aromatic nitrogens in $\mathrm { T r p } _ { \mathrm { D } } )$ materially influence the anisotropic response. Inclusion of the composite radical-pair model changes the time-dependence slightly, but not the gross orientation behaviour.

At 5.0 mT, Fig. 4e shows that the anisotropic amplitude increases by about two orders of magnitude; however, both the angular dependence and time-dependence difer qualitatively from the geomagnetic regime. This follows from the distinct mechanisms governing spin sensitivity: hyperfine/low-field efects at geomagnetic scales versus Zeeman-dominated responses at high fields.

## PRACTICAL CONSIDERATIONS AND FUTURE IMPROVEMENTS

Stochastic MPS, while trajectory-intensive, is most economical in bond dimension and is well-suited for simulations with stochastic time-dependent Hamiltonians (e.g., coupled to molecular dynamics<sup>39,40</sup>). When GPU acceleration is available, deterministic LPMPS and vM-PDO are advantageous for parameter scans over magnetic fields, providing short wall-clock times. For incorporating additional relaxation channels $- \ \mathrm { e . g . }$ , Bloch-Redfield relaxation or Lindblad jumps — vMPDO provides the most practical framework.

Although tensor networks enable eficient submicrosecond simulations, extending beyond the Larmor period in geomagnetic fields (∼700 ns) remains challenging because bond dimensions grow rapidly. Future progress may come from Cliford disentanglers<sup>41,42</sup>, which suppress entanglement growth and thereby enable long-time propagation at modest bond dimensions. Incorporating more accurate ab initio evaluations of exchange and dipolar couplings, dynamic structural input from molecular-dynamics trajectories, and additional relaxation channels $( \mathrm { e . g . } ,$ , singlet-triplet dephasing<sup>43,44</sup> and random field relaxation<sup>36</sup>) will further enhance predictive capability.



---
> 📄 **Página 7**
---

![](IMG/p1_6f50cad125de69d3ee23c2eaa22fed4fbfed8be8fc83455c775143ed4b2ca4a4.jpg)

![](IMG/p1_cbdc53fa70442ad9e38881bae29d1839fe8bb6e8bdf17d04cd053cbc493e1dd5.jpg)

Reference singlet yield of C ⇄ D model by vMPDO (χ = 1024)b  
![](IMG/p1_f8385c3424c69f3128d86e3a7d64dd47d42fea6c3d437692af3f798126456d61.jpg)

![](IMG/p1_ce7e9a74d6c674894ccbb6be9712be04a1f4740f7c4a641ba68687d541278cb9.jpg)

![](IMG/p1_865b8922517ae80ed55e2e41ee7955075cd4bc5e5d34183a04f2cf1055446525.jpg)  
FIG. 4. Electron hopping geometry and anisotropic singlet yields. (a) Sequential electron transfer from $\mathrm { T r p _ { A } }$ to $\mathrm { T r p } _ { \mathrm { D } }$ and relative orientations of aromatic backbones in the crystal. Spin bases are defined in the FAD frame, with the z-axis normal to the isoalloxazine plane and right-handed hyperfine tensors. (b) Cumulative singlet yield $\Phi _ { \mathrm { r e f } } ^ { W } ( t )$ for diferent hyperfinecutof thresholds. Included nuclear counts are $( N _ { \mathrm { F A D } } , N _ { \mathrm { C } } , N _ { \mathrm { D } } ) = \backslash { \mathrm { ( i , 3 , 3 ) } }$ for cutof > 0.5 mT, $( \tilde { N } _ { \mathrm { F A D } } , N _ { \mathrm { C } } , N _ { \mathrm { D } } ) = ( 5 , 6 , 5 )$ for cutof $> 0 . 3$ mT, and $( N _ { \mathrm { F A D } } , N _ { \mathrm { C } } , N _ { \mathrm { D } } ) = ( 1 2 , 9 , 9 )$ for cutof $> 0 . 1$ 1 mT. (c-e) Transient singlet-yield ratios vs. magnetic-field azimuth $\theta ,$ referenced to the azimuthal average. Panel (c) uses cutof $> 0 . 3$ mT. Panel (d) uses cutof $> 0 . 1$ mT. Panel (e) uses cutof > 0.1 mT and strong field $| B | = 5 . 0 \mathrm { m T }$



---
> 📄 **Página 8**
---

## CONFLICT OF INTEREST STATEMENT

ACKNOWLEDGMENTS

The authors have no conflicts to disclose.

## DATA AVAILABILITY STATEMENT

The stochastic MPS, vMPDO, LPMPS, MPO construction, and symmetry reduction are implemented in Python; SW and SC are implemented in Julia, and the stochastic full wavefunction is implemented in Fortran. The guide and scripts are all available at https://github.com/KenHino/ radicalpair-tensornetwork. Tensor network methods are also available in the RadicalPy library<sup>10</sup>.

We thank Peter J. Hore (University of Oxford), Christiane R. Timmel (University of Oxford) and Claudia E. Tait (University of Oxford) for valuable discussions. KH was supported by JSPS KAKENHI (Grant No. JP23KJ1334). YK was supported by JSPS KAK-ENHI (Grant No. JP23H01921), JST FOREST Program (Grant No. JPMJFR221R), JST CREST Program (Grant No. JPMJCR23I6), JST MEXT Q-LEAP Program (Grant No. JPMXS0120319794) and JST ASPIRE Program (Grant No. JPMJAP2423). LMA was supported by the JST ASPIRE Program (Grant No. JPM-JAP2423). DF was supported by a Clarendon Scholarship from the University of Oxford. Part of computation was performed using the Research Center for Computational Science, Okazaki, Japan (Project: 25-IMS-C029).

## Appendix A: Tensor network methods

## Stochastic matrix product states

We represent the radical-pair wavefunction in a matrix-product-state (MPS) form and site basis ordering

$$
| \Psi \rangle = \sum _ { \sigma _ { 1 } , \sigma _ { 2 } , \cdots , \sigma _ { N } } \sum _ { \alpha _ { 1 } , \cdots , \alpha _ { N - 1 } } A _ { \alpha _ { 1 } } ^ { \sigma _ { 1 } } A _ { \alpha _ { 1 } \alpha _ { 2 } } ^ { \sigma _ { 2 } } \cdot \cdot \cdot A _ { \alpha _ { N - 1 } } ^ { \sigma _ { N } } | \sigma _ { 1 } , \sigma _ { 2 } , \cdots , \sigma _ { N } \rangle
$$

$$
| \sigma _ { k } \rangle = \left\{ \begin{array} { l l } { | \sigma _ { \mathrm { n u c } } ^ { ( 1 , k ) } \rangle } & { \mathrm { f o r ~ } k = 1 , 2 , \cdots , N _ { 1 } } \\ { | \sigma _ { \mathrm { e l } } \rangle } & { \mathrm { f o r ~ } k = N _ { 1 } + 1 } \\ { | \sigma _ { \mathrm { n u c } } ^ { ( 2 , k - N _ { 1 } - 1 ) } \rangle } & { \mathrm { f o r ~ } k = N _ { 1 } + 2 , N _ { 1 } + 3 , \cdots , N _ { 1 } + N _ { 2 } + 1 , } \end{array} \right.\tag{A1}
$$

and each core tensor $A _ { \alpha _ { k - 1 } \alpha _ { k } } \ \in \ \mathbb { C } ^ { m _ { k - 1 } \times d _ { k } \times m _ { k } }$ carries a bond dimension $m _ { k }$ that controls accuracy via the virtual indices $\alpha _ { k } ~ = ~ 1 , 2 , \cdots , m _ { k }$ Physical dimensions are $d _ { k } \ = \ 4$ for the two-electron site and $d _ { k } \ =$ \$2 I ^ { ( i , j ) } + 1$ for a nuclear site. This reduces storage from $\mathcal { O } ( d ^ { N } )$ to $\mathcal { O } ( N d m ^ { 2 } )$ . A schematic diagram of the MPS approach is depicted in Fig. 2a. For the Monte-Carlo evaluation of Eq. (4), we employ spin-coherent state sampling<sup>11</sup>(explicit formula in Appendix D). To evolve with an MPS-compatible operator, we construct a matrix-product operator (MPO) automatically using a symbolic scheme based on bipartite-graph matching<sup>45</sup>; the MPO diagram is in Fig. 2a, and the explicit radicalpair MPO form is given in the MPO subsection below.

## Vectorised matrix product density operator

To deterministically evaluate Eq. (4), we use the matrix-product density-operator (MPDO) formalism in two flavours: (i) direct vectorisation (vMPDO) and (ii) a locally purified representation (LPMPS)<sup>46–48</sup>. Because Liouville space scales as the square of the Hilbert dimension, MPDOs are more demanding and require superoperator propagation techniques. An MPDO with an MPO-like structure is

$$
\hat { \rho } = \sum _ { \sigma _ { 1 } , \sigma _ { 2 } , \cdots , \sigma _ { N } } \sum _ { \gamma _ { 1 } , \cdots , \gamma _ { N - 1 } } C _ { \gamma _ { 1 } } ^ { \sigma _ { 1 } ^ { \prime } } C _ { \gamma _ { 1 } \gamma _ { 2 } } ^ { \sigma _ { 2 } ^ { \prime } } \cdots C _ { \gamma _ { N - 1 } } ^ { \sigma _ { N } ^ { \prime } } \left| \sigma _ { 1 } ^ { \prime } , \sigma _ { 2 } ^ { \prime } , \cdots , \sigma _ { N } ^ { \prime } \right. \left. \sigma _ { 1 } , \sigma _ { 2 } , \cdots , \sigma _ { N } \right| ,\tag{A2}
$$

Vectorising via $\mathbb { C } ^ { 4 Z \times 4 Z }$ to $\mathbb { C } ^ { ( 4 Z ) ^ { 2 } }$ yields $\sec ( { \hat { \rho } } ) = : | \rho \rangle \rangle$

where $\gamma _ { k } = 1 , 2 , \cdots , \chi _ { k }$ and $\chi _ { k }$ are the MPDO bond dimensions. Storage reduces from $\mathcal { O } ( d ^ { 2 N } )$ to $\mathcal { O } ( N d ^ { 2 } \chi ^ { 2 } )$



---
> 📄 **Página 9**
---

the “twin-space”<sup>49</sup>.

$$
\begin{array}{c} \operatorname * { } | \rho   =  \\ { \sum _ { \rho _ { 1 } , \rho _ { 2 } , \cdots , \rho _ { N } } \sum _ { \gamma _ { 1 } , \cdots , \gamma _ { N - 1 } } C _ { \gamma _ { 1 } } ^ { \rho _ { 1 } } C _ { \gamma _ { 1 } \gamma _ { 2 } } ^ { \rho _ { 2 } } \cdots C _ { \gamma _ { N - 1 } } ^ { \rho _ { N } } | \rho _ { 1 } , \rho _ { 2 } , \cdots , \rho _ { N }   , } \end{array}\tag{A3}
$$

where $| \rho _ { k } \rangle \rangle : = \mathrm { v e c } ( | \sigma _ { k } ^ { \prime } \rangle \langle \sigma _ { k } | ) \in \mathbb { C } ^ { d _ { k } ^ { 2 } }$ is the vectorised single-body physical site. We shall call this formulation vectorised MPDO (vMPDO). Since the superoperators in the Liouville-von Neumann equation are encoded as linear operators using the identity, vec $( A \rho B ) =$ $\left( B ^ { \top } \otimes A \right) \operatorname { v e c } ( \rho )$ The Liouvillian inherits a sum-of-  products structure, enabling the symbolic MPO construction of the superoperator. The vMPDO diagram is shown in Fig 2a. Physical consistency requires Hermiticity, positivity, and trace preservation of ${ \hat { \rho } } .$ However, a finite-χ vMPDO approximates $\hat { \rho }$ within a tensor-train manifold that does not enforce these constraints and retains redundant components (e.g., imaginary parts of diagonals and lower-triangular entries). Insuficient χ can therefore violate complete positivity or trace conservation.

## Locally purified matrix product states

To enforce physicality, we employ locally purified MPS (LPMPS), where the physical density operator is the partial trace over ancilla sites interleaved with each physical site:

$$
| \Psi \rangle = \sum _ { \sigma _ { 1 } , \sigma _ { 2 } , \cdots , \sigma _ { N } \atop s _ { 1 } , s _ { 2 } , \cdots , s _ { N } } \sum _ { \alpha _ { 1 } , \alpha _ { 2 } , \cdots , \alpha _ { 2 N - 1 } } ^ { \hat { \rho } _ { \mathrm { p h y s } } ( t ) = \operatorname { T r } _ { \{ s _ { 1 } , s _ { 2 } , \cdots , s _ { N } \} } \{ | \Psi ( t ) \rangle \langle \Psi ( t ) | \} }\tag{A4}
$$

We denote the LPMPS bond dimension by $r ~ \left( \alpha _ { k } ~ \right. =$ \$1 , 2 , \cdots , r _ { k } )$ . The unitary part evolves under $\hat { H } \otimes \mathbb { 1 } _ { \mathrm { a n c } } .$ For the standard mixed initial state

$$
\left| S \right. \left. S \right| \otimes \bigotimes _ { i = 1 } ^ { 2 } \bigotimes _ { j = 1 } ^ { N _ { i } } \left\{ \frac { 1 } { 2 I _ { i , j } + 1 } \sum _ { m = - I _ { i , j } } ^ { I _ { i , j } } \left| I _ { i , j } , m \right. \left. I _ { i , j } , m \right| \right\} ,\tag{(A5}
$$

the purified initial state can be taken as

$$
\left| S \right. _ { \mathrm { p h y s } } \otimes \bigotimes _ { i = 1 } ^ { 2 } \bigotimes _ { j = 1 } ^ { N _ { i } } \left\{ \frac { \sum _ { m = - I _ { i , j } } ^ { I _ { i , j } } \left| I _ { i , j } , m \right. _ { \mathrm { p h y s } } \left| I _ { i , j } , m \right. _ { \mathrm { a n c } } } { \sqrt { 2 I _ { i , j } + 1 } } \right\} .\tag{A6}
$$

Thus, the initial physical-ancilla bond on a nuclear site is \$2 I _ { i , j } + 1$ , while bonds between diferent physicalancilla sites start at 1. Since the electronic state is pure (singlet), we omit electronic ancillas; the total site count is 1 + \$2 N _ { 1 } + 2 N _ { 2 }$ . A diagram is given in Fig 2a.

The time evolution of MPS, vMPDO, and LPMPS is performed using the time-dependent variational principle (TDVP). Fig. 2b illustrates propagation on the low-rank manifold via tangent-space projection.

## Time-dependent variational principle (TDVP) for tensor-network states

With vectorised MPDOs and an MPO Liouvillian, propagation follows the same TDVP machinery as for MPS/LPMPS. The detailed routine of the time evolution of the tensor train is described in references<sup>22,50</sup>. Here we briefly explain the idea. Let

$$
{ \frac { \mathrm { d } } { \mathrm { d } t } } \left| X \right. = { \hat { O } } \left| X \right.\tag{A7}
$$

where $\hat { O }$ is the MPO of $- i \hat { H }$ or the Liouvillian $\hat { \hat { \mathcal { L } } } ,$ and |X⟩ (MPS or MPDO) lies on a low-rank manifold M. The Dirac-Frenkel principle gives

$$
\delta \boldsymbol { X } | \ \frac { \mathrm { d } } { \mathrm { d } t } - \hat { \boldsymbol { O } } | \boldsymbol { X }  = 0 .\tag{A8}
$$

Using the projection operator $\hat { \mathcal { P } } _ { T _ { X ( t ) } , M }$ onto the tangent space at $X ( t )$ , we can rewrite the time-dependent equation as

$$
\left| X ( t + \Delta t ) \right. = \exp \left( \hat { \mathcal { P } } _ { T _ { X ( t ) } \mathcal { M } } \hat { O } \Delta t \right) \left| X ( t ) \right. .\tag{A9}
$$

Assuming the tensor train |X⟩ is written as

$$
\sum _ { \sigma _ { 1 } , \cdots , \sigma _ { N } } U _ { 1 } ^ { \sigma _ { 1 } } \cdots U _ { j - 1 } ^ { \sigma _ { j - 1 } } \Psi _ { j } ^ { \sigma _ { j } } V _ { j + 1 } ^ { \sigma _ { j } } \cdots V _ { N } ^ { \sigma _ { N } } \ : \big | \sigma _ { 1 } , \cdots , \sigma _ { N } \big \rangle
$$

where the orthogonality conditions $\begin{array} { r } { \sum _ { \sigma _ { j } } ( U _ { j } ^ { \sigma _ { j } } ) ^ { \dagger } U _ { j } ^ { \sigma _ { j } } = \mathbb { 1 } } \end{array}$ and $\begin{array} { r } { \sum _ { \sigma _ { j } } V _ { j } ^ { \sigma _ { j } } \left( V _ { j } ^ { \sigma _ { j } } \right) ^ { \dagger } = \mathbb { 1 } } \end{array}$ hold, the projection operator $\hat { \mathcal { P } } _ { T _ { X ( t ) } , M }$ is given by

$$
\hat { \mathcal { P } } _ { T _ { X ( t ) } , M } = \sum _ { j = 1 } ^ { N } \hat { \mathcal { P } } _ { L } ^ { [ 1 : j - 1 ] } \otimes \hat { \mathbb { 1 } } _ { j } \otimes \hat { \mathcal { P } } _ { R } ^ { [ j + 1 : N ] } - \sum _ { j = 1 } ^ { N - 1 } \hat { \mathcal { P } } _ { L } ^ { [ 1 : j ] } \otimes \hat { \mathcal { P } } _ { R } ^ { [ j + 1 : N ] }
$$

where

(A11)

$$
\begin{array} { r l } & { \hat { \mathcal { P } } _ { L } ^ { [ 1 : j ] } = \displaystyle \sum _ { \sigma _ { 1 } ^ { \prime } , \cdots , \sigma _ { j } ^ { \prime } } U _ { 1 } ^ { \sigma _ { 1 } ^ { \prime } } \cdots U _ { j } ^ { \sigma _ { j } ^ { \prime } } \left| \sigma _ { 1 } ^ { \prime } , \cdots , \sigma _ { j } ^ { \prime } \right. \left. \sigma _ { 1 } , \cdots , \sigma _ { j } \right| \left( U _ { 1 } ^ { \sigma _ { 1 } } \cdots U _ { j } ^ { \sigma _ { j } } \right) ^ { * } , } \\ & { \hat { \mathcal { P } } _ { R } ^ { [ j : N ] } = \displaystyle \sum _ { \sigma _ { j } ^ { \prime } , \cdots , \sigma _ { N } ^ { \prime } } V _ { j } ^ { \sigma _ { j } ^ { \prime } } \cdots V _ { N } ^ { \sigma _ { N } ^ { \prime } } \left| \sigma _ { j } ^ { \prime } , \cdots , \sigma _ { N } ^ { \prime } \right. \left. \sigma _ { j } , \cdots , \sigma _ { N } \right| \left( V _ { j } ^ { \sigma _ { j } } \cdots V _ { N } ^ { \sigma _ { N } } \right) ^ { * } , } \\ & { \qquad \quad \overset { \mathrm { ~ } } { \underset { \sigma _ { j } ^ { \prime } , \cdots , \sigma _ { N } } { \longrightarrow } } } \\ & { \qquad \quad \overset { \mathrm { ~ } } { \underset { \sigma _ { j } ^ { \prime } = \sigma _ { j } } { \longrightarrow } } \left| \sigma _ { j } ^ { \mathrm { ~ } } \right. \left. \sigma _ { j } \right. \left. \sigma _ { j } \right| . } \end{array}\tag{A12}
$$


---
> 📄 **Página 10**
---


![](IMG/p1_5c185edf4a57595c25fab71ea653e22530e50941199fc5ec1658fff3a30ce8bc.jpg)  
FIG. 5. Tensor network diagram of the operation $\hat { \mathcal { P } } _ { L } ^ { [ 1 : 2 ] } \otimes \hat { \mathbb { 1 } } _ { 3 } \otimes$ $\hat { \mathcal { P } } _ { R } ^ { [ 4 : 6 ] } \hat { O }$ and $\hat { \mathcal { P } } _ { L } ^ { [ 1 : 3 ] } \otimes \hat { \mathcal { P } } _ { R } ^ { [ 4 : 6 ] } \hat { O }$ on MPS |X⟩ to obtain $| X ^ { \prime } \rangle$

The time evolution of the tensor train |X⟩ is achieved through the Trotter decomposition of the propagator

$$
\begin{array} { r l } & { \exp \left( \hat { \mathcal { P } } _ { T _ { X ( t ) } , M } \hat { O } \Delta t \right) } \\ & { \simeq e ^ { \hat { \mathcal { P } } _ { R } ^ { [ 2 : N ] } \hat { O } \frac { \Delta t } { 2 } } e ^ { - \hat { \mathcal { P } } _ { L } ^ { [ 1 : 1 ] } \hat { \mathcal { P } } _ { R } ^ { [ 2 : N ] } \hat { O } \frac { \Delta t } { 2 } } \cdot \cdot \cdot e ^ { \hat { \mathcal { P } } _ { L } ^ { [ 1 : N - 1 ] } \hat { O } \frac { \Delta t } { 2 } } } \\ & { \qquad e ^ { \hat { \mathcal { P } } _ { L } ^ { [ 1 : N - 1 ] } \hat { O } \frac { \Delta t } { 2 } } e ^ { - \hat { \mathcal { P } } _ { L } ^ { [ 1 : N - 1 ] } \hat { \mathcal { P } } _ { R } ^ { [ N : N ] } \hat { O } \frac { \Delta t } { 2 } } \cdot \cdot \cdot e ^ { \hat { \mathcal { P } } _ { R } ^ { [ 2 : N ] } \hat { O } \frac { \Delta t } { 2 } } + \mathcal { O } ( \Delta t ^ { 3 } ) . } \end{array}
$$

The core tensor of the tensor train is updated through a sweeping routine that proceeds from left to right and then from right to left. As illustrated in Fig. 5, the projection operator enables the time evolution of orthogonal centre tensors $\Psi _ { \alpha _ { j - 1 } , \alpha _ { j } } ^ { \sigma _ { j } } \ \in \ \mathbb { C } ^ { m _ { j - 1 } \times d _ { j } \times m _ { j } }$ and $X _ { j } \in \bar { \mathbb { C } } ^ { m _ { j - 1 } \times m _ { j } }$ . The iterative Krylov subspace method can be employed<sup>51</sup>, which is the most computationally expensive part of the algorithm and requires $\mathcal { O } ( m ^ { 3 } d ^ { 2 } )$ operations for each efective matrix-vector multiplication in the Krylov iteration. Once the orthogonal centre tensors are updated, the tensor is decomposed using QR (LQ) decomposition to obtain the next orthogonal centre tensors

$$
\Psi _ { j } ^ { \sigma _ { j } } = U _ { j } ^ { \sigma _ { j } } X _ { j } = X _ { j - 1 } V _ { j } ^ { \sigma _ { j } } .\tag{A14}
$$

GPU acceleration substantially speeds both Krylov matrix-vector multiplication and local factorizations. For non-Hermitian evolution, we use an Arnoldi integrator.

While the method conserves $\langle X \vert X \rangle$ and the expectation value $\langle X | \hat { O } | X \rangle$ for Hermitian ${ \hat { O } } ,$ the vMPDO trace $\operatorname { T r } ( \rho ) = \langle \langle 1 | \rho \rangle \rangle$ is not guaranteed to be preserved.

## MPO representation for radical pair Hamiltonian

An MPO enables polynomial-time application of $\hat { H }$ to an MPS:

$$
\hat { H } = \sum _ { \beta _ { 1 } , \cdots , \beta _ { N - 1 } } \hat { W } _ { \beta _ { 1 } } ^ { \sigma _ { 1 } ^ { \prime } } \hat { W } _ { \beta _ { 2 } } ^ { \sigma _ { 2 } ^ { \prime } } \cdot \cdot \cdot \hat { W } _ { \beta _ { N - 1 } } ^ { \sigma _ { N } ^ { \prime } }\tag{A15}
$$

with core operators $\hat { W } _ { \beta _ { i - 1 } \beta _ { i } } \in \mathbb { C } ^ { M _ { i - 1 } \times d _ { i } \times d _ { i } \times M _ { i } }$ and

MPO bond $M _ { i } .$ We construct $\hat { H }$ using a symbolic bipartite-graph-matching method<sup>45</sup>, which avoids numerical SVD errors and is convenient for time-dependent Hamiltonians (pulsed EPR fields; MD-driven dipolar/exchange/hyperfine variations). Time-dependent MPOs are updated by modifying the relevant entries, whereas SVD-based constructions<sup>52</sup> would require recomputing the SVD at each step. For our Hamiltonian, an analytical MPO with a maximum bond dimension $M = 5$ is obtained. For illustration (electrons i = 1, 2; nuclei $j = 1 , 2 , 3 )$ , omitting $\gamma ^ { \left( \mathrm { e } \right) }$ and operator subscripts, the first three nuclear cores are

$$
\hat { W } _ { 1 } = \left[ \hat { I } _ { x } \hat { I } _ { y } \hat { I } _ { z } 1 \right] .\tag{A16}
$$

The second core tensor, corresponding to the $( i , j ) \ =$ (1, 2) nucleus, is given by

$$
{ \hat { W } } _ { 2 } = { \left[ \begin{array} { l l l l l } { A _ { x x } ^ { ( 1 , 1 ) } } & { A _ { y x } ^ { ( 1 , 1 ) } } & { A _ { z x } ^ { ( 1 , 1 ) } } & { - B _ { x } \gamma _ { 1 , 1 } ^ { ( \mathrm { n } ) } } & { 0 } \\ { A _ { x y } ^ { ( 1 , 1 ) } } & { A _ { y y } ^ { ( 1 , 1 ) } } & { A _ { z y } ^ { ( 1 , 1 ) } } & { - B _ { y } \gamma _ { 1 , 1 } ^ { ( \mathrm { n } ) } } & { 0 } \\ { A _ { x z } ^ { ( 1 , 1 ) } } & { A _ { y z } ^ { ( 1 , 1 ) } } & { A _ { z z } ^ { ( 1 , 1 ) } } & { - B _ { z } \gamma _ { 1 , 1 } ^ { ( \mathrm { n } ) } } & { 0 } \\ { { \hat { F } } _ { x } ^ { ( 1 , 2 ) } } & { { \hat { F } } _ { y } ^ { ( 1 , 2 ) } } & { { \hat { F } } _ { z } ^ { ( 1 , 2 ) } } & { { \hat { B } } ^ { ( 1 , 2 ) } } & { 1 } \end{array} \right] }\tag{A17}
$$

where

$$
\hat { F } _ { r } ^ { ( i , j ) } = A _ { r x } ^ { ( i , j ) } \hat { I } _ { x } + A _ { r y } ^ { ( i , j ) } \hat { I } _ { y } + A _ { r z } ^ { ( i , j ) } \hat { I } _ { z } \left( r = x , y , z \right)\tag{A18}
$$

and

$$
\hat { B } ^ { ( i , j ) } = - B _ { x } \gamma _ { i , j } ^ { ( \mathrm { n } ) } \hat { I } _ { x } - B _ { y } \gamma _ { i , j } ^ { ( \mathrm { n } ) } \hat { I } _ { y } - B _ { z } \gamma _ { i , j } ^ { ( \mathrm { n } ) } \hat { I } _ { z } .\tag{A19}
$$

For example, $\hat { W } _ { 2 } = \hat { W } _ { \beta _ { 1 } \beta _ { 2 } } ^ { \sigma _ { 2 } ^ { \prime } }$ is a tensor with 4 diferent indices, and its element with index $( \beta _ { 1 } , \beta _ { 2 } , \sigma _ { 2 } ^ { \prime } , \sigma _ { 2 } ) = ( 2 , 3 , :$



---
> 📄 **Página 11**
---

, :) is $A _ { z y } ^ { ( 1 , 1 ) } \delta _ { \sigma _ { 2 } ^ { \prime } , \sigma _ { 2 } }$ and $( \beta _ { 1 } , \beta _ { 2 } , \sigma _ { 2 } ^ { \prime } , \sigma _ { 2 } ) = ( 4 , 2 , : , : )$ is $\hat { F } _ { y } ^ { ( 1 , 2 ) }$ The third core tensor, corresponding to the $( i , j ) = \bar { ( } 1 , 3 )$ nucleus, is given by

$$
\hat { W } _ { 3 } = \left[ \begin{array} { l l l l l } { 1 } & { 0 } & { 0 } & { 0 } & { 0 } \\ { 0 } & { 1 } & { 0 } & { 0 } & { 0 } \\ { 0 } & { 0 } & { 1 } & { 0 } & { 0 } \\ { 0 } & { 0 } & { 0 } & { 1 } & { 0 } \\ { \hat { F } _ { x } ^ { ( 1 , 3 ) } } & { \hat { F } _ { y } ^ { ( 1 , 3 ) } } & { \hat { F } _ { z } ^ { ( 1 , 3 ) } } & { \hat { B } ^ { ( 1 , 3 ) } } & { 1 } \end{array} \right]\tag{A20}
$$

The fourth core tensor, corresponding to the electronic spins, is given by

$$
\begin{array} { r } { \hat { W } _ { 4 } = \left[ \begin{array} { l l l l l } { 0 } & { 0 } & { 0 } & { 0 } & { \hat { S } _ { x } ^ { ( 1 ) } } \\ { 0 } & { 0 } & { 0 } & { 0 } & { \hat { S } _ { y } ^ { ( 1 ) } } \\ { 0 } & { 0 } & { 0 } & { 0 } & { \hat { S } _ { z } ^ { ( 1 ) } } \\ { 0 } & { 0 } & { 0 } & { 0 } & { 1 } \\ { \hat { S } _ { x } ^ { ( 2 ) } } & { \hat { S } _ { y } ^ { ( 2 ) } } & { \hat { S } _ { z } ^ { ( 2 ) } } & { 1 } & { \hat { H } _ { \mathrm { e l e } } } \end{array} \right] } \end{array}\tag{A21}
$$

where $\hat { H } _ { \mathrm { e l e } }$ is the \$4 \times 4$ Hamiltonian of the electronic spins, including the Zeeman term, exchange term, dipolar term, and Haberkorn relaxation term. The fifth core tensor, corresponding to the $( i , j ) = ( 2 , 1 )$ nucleus, is given by

$$
\begin{array} { r } { \hat { W } _ { 5 } = \left[ \begin{array} { l l l l l } { 1 } & { 0 } & { 0 } & { 0 } & { \hat { F } _ { x } ^ { ( 2 , 1 ) } } \\ { 0 } & { 1 } & { 0 } & { 0 } & { \hat { F } _ { y } ^ { ( 2 , 1 ) } } \\ { 0 } & { 0 } & { 1 } & { 0 } & { \hat { F } _ { z } ^ { ( 2 , 1 ) } } \\ { 0 } & { 0 } & { 0 } & { 1 } & { \hat { B } ^ { ( 2 , 1 ) } } \\ { 0 } & { 0 } & { 0 } & { 0 } & { 1 } \end{array} \right] } \end{array}\tag{A22}
$$

The sixth core tensor, corresponding to the $( i , j ) = ( 2 , 2 )$ nucleus, is given by

$$
\hat { W } _ { 6 } = \left[ \begin{array} { c c c c } { A _ { x x } ^ { ( 2 , 3 ) } } & { A _ { y x } ^ { ( 2 , 3 ) } } & { A _ { z x } ^ { ( 2 , 3 ) } } & { \hat { F } _ { x } ^ { ( 2 , 2 ) } } \\ { A _ { x y } ^ { ( 2 , 3 ) } } & { A _ { y y } ^ { ( 2 , 3 ) } } & { A _ { z y } ^ { ( 2 , 3 ) } } & { \hat { F } _ { y } ^ { ( 2 , 3 ) } } \\ { A _ { x z } ^ { ( 2 , 3 ) } } & { A _ { y z } ^ { ( 2 , 3 ) } } & { A _ { z z } ^ { ( 2 , 3 ) } } & { \hat { F } _ { z } ^ { ( 2 , 2 ) } } \\ { - B _ { x } \gamma _ { 2 , 3 } ^ { ( n ) } } & { - B _ { y } \gamma _ { 2 , 3 } ^ { ( n ) } } & { - B _ { z } \gamma _ { 2 , 3 } ^ { ( n ) } } & { \hat { B } ^ { ( 2 , 2 ) } } \\ { 0 } & { 0 } & { 0 } & { 1 } \end{array} \right]\tag{A23}
$$

and finally, the seventh core tensor, corresponding to the $( i , j ) = ( 2 , 3 )$ nucleus, is given by

$$
\hat { W } _ { 7 } = \left[ \begin{array} { l } { \hat { I } _ { x } } \\ { \hat { I } _ { y } } \\ { \hat { I } _ { z } } \\ { 1 } \end{array} \right] .\tag{A24}
$$

Extension to arbitrary nuclear counts follows by repeating the patterns of $\tilde { W } _ { 3 }$ and ${ \hat { W } } _ { 5 }$ . Expanding $W _ { 1 }$ to $W _ { 7 }$ recovers the total Hamiltonian. For vMPDO/LPMPS, Hˆ $\otimes { \hat { \mathbb { 1 } } }$ is encoded analogously. We note that inappropriate energy units can cause numerical instability because MPOs mix identity blocks with physical coeficients $( \mathrm { e . g . }$ , hyperfine tensors). For more general models $( \mathrm { e . g . }$ ., nucleus-nucleus couplings), the same graphmatching scheme applies<sup>45</sup>. We provide an implementation at https://github.com/KenHino/PyMPO.

## Lindblad master equation with tensor networks

When Lindblad jumps are present in Section III, we propagate using an Arnoldi integrator for the non-Hermitian Liouvillian. We also examined a split-operator variant

$$
\begin{array} { r } { \exp \left( \mathcal { P } _ { T _ { \rho ( t ) } \mathcal { M } } \left( \hat { \hat { \mathcal { L } } } - \hat { \hat { L } } \right) \frac { \Delta t } { 2 } \right) \exp \left( \hat { \hat { L } } \Delta t \right) } \\ { \times \exp \left( \mathcal { P } _ { T _ { \rho ( t ) } \mathcal { M } } \left( \hat { \hat { \mathcal { L } } } - \hat { \hat { L } } \right) \frac { \Delta t } { 2 } \right) + \mathcal { O } ( \Delta t ^ { 3 } ) } \end{array}\tag{A25}
$$

where $\hat { \hat { L } }$ is the jump superoperator, and $\hat { \hat { \mathcal { L } } }$ is the full Liouvillian. This can be advantageous when

1. the residual part $\hat { \hat { \mathcal { L } } } - \hat { \hat { L } }$ is Hermitian, which keeps the Hessenberg matrix in the Krylov subspace tridiagonal and thus accelerates the computation

2. the norm of the Lindblad jump superoperator $\hat { \hat { L } }$ is significantly larger than that of the residual $\hat { \hat { \mathcal { L } } } - \hat { \hat { L } }$ which would otherwise impede the convergence of the Krylov method; and

3. $\hat { \hat { L } }$ acts only on a single site, in which case an exact expression for the propagator $\exp \Big ( \hat { \hat { L } } \Delta t \Big )$ is available and involves applying a one-site gate to the MPDO.

We have tried this approach and found that the additional Trotter error in Eq (A25) is not negligible because of the large magnitude of $\hat { \underline { { \hat { L } } } }$ . Another approach to treat the Lindblad master equation with locally purified tensor network introduces a renormalisation of the ancilla dimension, called Kraus dimension $K _ { \mathrm { K r a u s } } { } ^ { 4 8 }$ This approach decomposes the dissipator into a sum of products of Kraus operators $\{ \hat { B } _ { q } \}$ , exp $\begin{array} { r } { \left( \hat { \hat { L } } \Delta t \right) = \sum _ { q = 1 } ^ { k } \hat { B } _ { q } \otimes \hat { B } _ { q } ^ { * } } \end{array}$ At each time step, dissipation is applied via the operators $\hat { B } _ { q } .$ , followed by renormalisation of the Kraus dimension from $K _ { \mathrm { K r a u s } } \times k$ back to $K _ { \mathrm { K r a u s } }$

From our benchmark calculations, we found that the bond dimension must be taken as large as possible; introducing additional renormalisation indices was therefore prohibitive, and it has the same additional Trotter error in Eq. (A25). With a time step of $\Delta t = 0 . 2 5$ ns, the Krylov subspace propagation converged reliably. We therefore employed the straightforward vectorisation approach with an Arnoldi integrator.

## Appendix B: Energy diagram of radical pair system without nuclei

To familiarise the reader with the background of spin chemistry, we shall introduce the typical energy diagram of a radical pair system without nuclei. Let |Θ⟩ be



---
> 📄 **Página 12**
---

the two electronic spin states in the singlet-triplet basis. Since they are eigenstates of $\hat { \mathbf { S } } _ { i } ^ { 2 }$ and ${ \hat { \mathbf { S } } } ^ { 2 }$ , we have

$$
\hat { \mathbf { S } } _ { i } ^ { 2 } \left| \Theta \right. = \frac { 1 } { 2 } \left( \frac { 1 } { 2 } + 1 \right) \left| \Theta \right. = \frac { 3 } { 4 } \left| \Theta \right.\tag{B1}
$$

and

$$
\begin{array}{c} \hat { \mathbf { S } } ^ { 2 } \left| \Theta \right. = \left\{ 0 ( 0 + 1 ) \left| \Theta \right. = 0 \left| \Theta \right. \quad \mathrm { i f } \ \Theta = S \qquad \\ { 1 ( 1 + 1 ) \left| \Theta \right. = 2 \left| \Theta \right. \quad \mathrm { i f } \ \Theta \in \{ T _ { + } , T _ { 0 } , T _ { - } \} } \end{array} \right.\tag{B2}
$$

Therefore, $\begin{array} { r } { \hat { \bf S } _ { 1 } ^ { \top } \cdot \hat { \bf S } _ { 2 } = \frac { 1 } { 2 } \left( \hat { \bf S } ^ { 2 } - \hat { \bf S } _ { 1 } ^ { 2 } - \hat { \bf S } _ { 2 } ^ { 2 } \right) } \end{array}$ satisfies

$$
\hat { \mathbf { S } } _ { 1 } ^ { \top } \cdot \hat { \mathbf { S } } _ { 2 } \left. \Theta \right. = \left\{ \begin{array} { l l } { - \frac { 3 } { 4 } \left. \Theta \right. } & { \mathrm { i f } \ \Theta = S } \\ { \frac { 1 } { 4 } \left. \Theta \right. } & { \mathrm { i f } \ \Theta \in \left\{ T _ { + } , T _ { 0 } , T _ { - } \right\} } \end{array} \right. .\tag{B3}
$$

Since the exchange term is defined as $\begin{array} { r l } { \hat { H } _ { \mathrm { J } } } & { { } = } \end{array}$ $- J | \gamma ^ { \left( \mathrm { e } \right) } | \left( 2 \hat { \mathbf { S } } _ { 1 } ^ { \top } \cdot \hat { \mathbf { S } } _ { 2 } - \textstyle \frac { 1 } { 2 } \hat { \mathbb { 1 } } \right)$ , we have

$$
\frac { \langle \Theta ^ { \prime } | \hat { H } _ { J } | \Theta \rangle } { | \gamma ^ { ( \mathrm { e } ) } | } = \left\{ \begin{array} { l l } { 2 J } & { \mathrm { i f ~ } \Theta ^ { \prime } = \Theta = S } \\ { 0 } & { \mathrm { o t h e r w i s e } } \end{array} \right. .\tag{B4}
$$

Under the point-dipole approximation, the relative vector between two radicals is given by $\mathbf { r } = r \left( \hat { r } _ { x } , \hat { r } _ { y } , \hat { r } _ { z } \right) ^ { \top }$ , where $r = | \mathbf { r } |$ , the dipolar term, is given by

$$
\begin{array} { c } { { \displaystyle \hat { H } _ { \mathrm { D } } = \frac { \mu _ { 0 } ( \gamma ^ { ( \mathrm { e } ) } ) ^ { 2 } } { 4 \pi } [ \frac { \hat { \mathbf { S } } _ { 1 } ^ { \top } \cdot \hat { \mathbf { S } } _ { 2 } } { | \mathbf { r } | ^ { 3 } } - 3 \frac { ( \hat { \mathbf { S } } _ { 1 } ^ { \top } \cdot \mathbf { r } ) ( \hat { \mathbf { S } } _ { 2 } ^ { \top } \cdot \mathbf { r } ) } { | \mathbf { r } | ^ { 5 } } ] } } \\ { { \displaystyle } } \\ { { = \frac { \mu _ { 0 } ( \gamma ^ { ( \mathrm { e } ) } ) ^ { 2 } } { 4 \pi r ^ { 3 } } \hat { \mathbf { S } } _ { 1 } ^ { \top } \cdot ( - 3 \hat { r } _ { x } ^ { 2 } - 3 \hat { r } _ { x } \hat { r } _ { y } - 3 \hat { r } _ { x } \hat { r } _ { z } ) } } \\ { { \displaystyle - 3 \hat { r } _ { z } \hat { r } _ { x } - 3 \hat { r } _ { z } \hat { r } _ { y } } 1 - 3 \hat { r } _ { y } ^ { 2 } \hat { r } _ { z } ) \cdot \hat { \mathbf { S } } _ { 2 } }  \\ { { \displaystyle } } \\ { { \displaystyle = | \gamma ^ { ( \mathrm { e } ) } | \hat { \mathbf { S } } _ { 1 } ^ { \top } \cdot \mathbf { D } \cdot \hat { \mathbf { S } } _ { 2 } } } \end{array}\tag{B5}
$$

where $\mathbf { D } \in \mathbb { R } ^ { 3 \times 3 }$ denotes the dipolar coupling tensor between two electronic spins. Particularly, by diagonalising D, it can be characterised by a single scalar $D ( r )$ and written as

$$
\mathbf { D } = { \frac { 2 } { 3 } } D ( r ) \operatorname { d i a g } ( - 1 , - 1 , 2 )\tag{B6}
$$

where

$$
D ( r ) = - \frac { 3 \vert \gamma ^ { ( \mathrm { e } ) } \vert \mu _ { 0 } } { 8 \pi r ^ { 3 } } \simeq - \frac { 2 7 8 6 } { r ^ { 3 } } \mathrm { m T } \mathring { \mathrm { A } } ^ { - 3 }\tag{B7}
$$

and $\mu _ { 0 }$ is the magnetic permeability of vacuum<sup>53</sup>. As shown in Fig. 6, the energy gap between singlet and triplet states is given by 2J. If the dipolar term under the point-dipole approximation is considered, the $T _ { + }$ and $T _ { - }$ states are lifted by ${ \scriptstyle { \frac { 2 } { 3 } } } \left| D \right|$ , and the $T _ { 0 }$ state is lowered by ${ \scriptstyle { \frac { 4 } { 3 } } } | D |$ . When a magnetic field is applied along the z-axis, the energy of $T _ { + }$ is increased by $| \gamma ^ { ( \mathrm { e } ) } | B _ { z } .$ , and that of $T _ { - }$ is decreased by $| \gamma ^ { ( \mathrm { e } ) } | B _ { z }$ . Since the projection operators $\begin{array} { r } { \hat { P } _ { S } = \frac { 1 } { 4 } \hat { \mathbb { 1 } } _ { 4 } - \hat { \mathbf { S } } _ { 1 } \hat { \mathbf { S } } _ { 2 } } \end{array}$ and $\hat { P } _ { T } = \hat { \mathbb { 1 } } _ { 4 } - \hat { P } _ { S }$ satisfy

![](IMG/p2_d44ef567e3a334789c5f426ba2be84e50b591ad0e9af529e005202d9ea32bb44.jpg)  
FIG. 6. Typical energy diagram of radical pair system

$$
\begin{array} { r l } & { \hat { P } _ { S } \left| \Theta \right. = \left\{ \left| \Theta \right. \right. \hat { \mathrm { i f } } \ \Theta = S } \\ & { \hat { \mathrm { i f } } \ \Theta \in \left\{ T _ { + } , T _ { 0 } , T _ { - } \right\} } \\ & { \hat { P } _ { T } \left| \Theta \right. = \left\{ \begin{array} { l l } { 0 } & { \mathrm { i f } \ \Theta = S } \\ { \left| \Theta \right. } & { \mathrm { i f } \ \Theta \in \left\{ T _ { + } , T _ { 0 } , T _ { - } \right\} } \end{array} \right. , } \end{array}\tag{B8}
$$

Haberkorn kinetics represent the kinetic pathways from singlet and triplet states with kinetic constants $k _ { S }$ and $k _ { T }$ . In particular, when $k _ { S } = k _ { T } = k _ {  }$

$$
\frac { k _ { S } } { 2 } \hat { P } _ { S } + \frac { k _ { T } } { 2 } \hat { P } _ { T } = \frac { k } { 2 } \hat { \mathbb { 1 } } _ { 4 }\tag{B9}
$$

commutes with all other operators, which justifies the multiplication of an exponential decay factor exp (−kt) with the diagonal elements of the density matrix after propagation.

## Appendix C: Isotropic parameters for 18 nuclear spins

In the benchmark simulation of the flavin anion and tryptophan cation radical pair system with isotropic hyperfine coupling presented in Section $\operatorname { I I } ,$ we employed the isotropic hyperfine coupling constants listed in Table I. These values are available in the RadicalPy library<sup>10</sup>.

## Appendix D: Size dependence of Monte Carlo ensembles

For the stochastic full wavefunction method, we employed $\mathrm { S U } ( \mathrm { Z } )$ sampling $^ { 1 1 , 2 7 }$ to generate the initial nuclear spin state, while for the stochastic MPS method, we employed spin coherent state sampling<sup>28</sup>. The spin-coherent state sampling approach employs

$$
\hat { \mathbb { 1 } } = \bigotimes _ { j } \frac { 2 I _ { j } + 1 } { 4 \pi } \int _ { 0 } ^ { 2 \pi } \mathrm { d } \phi _ { j } \int _ { 0 } ^ { \pi } \mathrm { d } \theta _ { j } \sin \theta _ { j } \left| \Omega _ { j } \right. \left. \Omega _ { j } \right|\tag{D1}
$$

where the initial j-th nuclear spin state is taken to be

$$
| \Omega _ { j } \rangle = ( 1 + | \zeta | ^ { 2 } ) ^ { - I _ { j } } e ^ { \zeta \hat { I } _ { - } } | I _ { j } , M _ { I } = + I _ { j } \rangle\tag{D2}
$$

TABLE I. Isotropic hyperfine coupling constants $a _ { i , j }$ for the 18 nuclear spin system of flavin anion and tryptophan cation radical pair system. The value of tryptophan cation $i = 2$ is identical to $\mathrm { R e f } ^ { 5 4 , 5 5 }$
<table><tr><td>i</td><td>j</td><td>atom</td><td> \$2 I _ { i , j } + 1$ </td><td> $a _ { i , j } / \mathrm { m T }$ </td></tr><tr><td>1</td><td>1</td><td> $^ \mathrm { T } \mathrm { H }$ </td><td>2</td><td>-0.1371</td></tr><tr><td>1</td><td>2</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>-0.1371</td></tr><tr><td>1</td><td>3</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>-0.1371</td></tr><tr><td>1</td><td>4</td><td> $\mathrm { ^ { 1 4 } N }$ </td><td>3</td><td>0.1784</td></tr><tr><td>1</td><td>5</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>0.4233</td></tr><tr><td>1</td><td>6</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>0.4263</td></tr><tr><td>1</td><td>7</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>-0.4403</td></tr><tr><td>1</td><td>8</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>0.4546</td></tr><tr><td>1</td><td>9</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>0.4546</td></tr><tr><td>1</td><td>10</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>0.4546</td></tr><tr><td>1</td><td>11</td><td> $\mathrm { ^ { 1 4 } N }$ </td><td>3</td><td>0.5141</td></tr><tr><td>2</td><td>1</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>1.605</td></tr><tr><td>2</td><td>2</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>-0.5983</td></tr><tr><td>2</td><td>3</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>-0.4879</td></tr><tr><td>2</td><td>4</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>-0.3634</td></tr><tr><td>2</td><td>5</td><td> $\mathrm { ^ { 1 4 } N }$ </td><td>3</td><td>0.3216</td></tr><tr><td>2</td><td>6</td><td> $^ 1 \mathrm { H }$ </td><td>2</td><td>-0.278</td></tr><tr><td>2</td><td>7</td><td> $\mathrm { ^ { 1 4 } N }$ </td><td>3</td><td>0.1465</td></tr></table>



---
> 📄 **Página 13**
---

where $\begin{array} { r } { \zeta = e ^ { i \phi _ { j } } \tan \left( \frac { \theta _ { j } } { 2 } \right) } \end{array}$ . In general, $\mathrm { S U } ( \mathrm { Z } )$ sampling is more eficient than spin coherent state sampling; however, SU(Z) sampling assumes that one can access all configurations of the wavefunction, which is not feasible in tensor network methods. On the other hand, spin coherent state sampling requires only one-body spin sampling, which can be encoded into a rank-1 state of MPS. We examined the number of initial samples K needed to achieve suficient convergence for the stochastic methods. Fig. 7 shows the convergence behaviour with respect to the number of samples K for $m = 1$ and $m = 6 4$ . We observed that $K = 4 0 9 6$ samples are suficient to achieve convergence for $m = 6 4$ . Interestingly, the computationally inexpensive mean-field treatment $( m = 1 )$ is more sensitive to the initial nuclear spin configuration and thus requires more samples to achieve convergence.

## Appendix E: Equation of motion for the semiclassical approach

The SC method demonstrated in Section II is based on the second improved semiclassical theory by Fay et al.<sup>9</sup>. The number of classical variables is \$1 5 + 3 N _ { 1 } + 3 N _ { 2 }$ where $N _ { 1 }$ and $N _ { 2 }$ are the numbers of nuclear spins coupled to the first and second electron spins, respectively. First, we introduce two operators. For any vector $\vec { v } = \bar { ( } v _ { x } , v _ { y } , v _ { z } ) ^ { \top }$ , the operator $\wedge$ is defined by

$$
\Vec { v } ^ { \wedge } = \left( \begin{array} { c c c } { 0 } & { - v _ { z } } & { v _ { y } } \\ { v _ { z } } & { 0 } & { - v _ { x } } \\ { - v _ { y } } & { v _ { x } } & { 0 } \end{array} \right)\tag{E1}
$$

![](IMG/p2_aa163c331574d6d2e8be461cde488df67fd6b7070ce339eb770f032d9662be55.jpg)

![](IMG/p2_421c6db27bcba325a93ccbaa3a0e4a74d55388ac2deb233631bb66f95f0cb6c6.jpg)

![](IMG/p2_db57455860f030d46a506bbc2af2dc8647ccbc757cca091f287221c7911995cf.jpg)

![](IMG/p2_ab0ef22dc2f2452e8cdcd4f5f00d2882fd22dae100311b940723a6e61da5fe16.jpg)

![](IMG/p2_5424203e52bee7d6163d59ca35c95be3e8135004e86005a0d3bea7aa87eb50ff.jpg)  
FIG. 7. Convergence behaviour against the number of initial nuclear spin samples $K \in \{ 1 0 2 4 , 2 0 4 8 , 4 0 9 6 \}$ for $m = 6 4$ (top 4 panels) and $m = 1$ (bottom panel).



---
> 📄 **Página 14**
---

and for any \$3 \times 3$ matrix M, the operator ∨ is defined by

$$
\mathbf { M } ^ { \vee } = \left( \begin{array} { l } { M _ { y z } - M _ { z y } } \\ { M _ { z x } - M _ { x z } } \\ { M _ { x y } - M _ { y x } } \end{array} \right) .\tag{E2}
$$

We denote the interaction between two electrons by

$$
{ \bf C } = \left| \gamma ^ { ( \mathrm { e } ) } \right| \left( { \bf D } - 2 J \hat { \mathbb { 1 } } _ { 3 } \right) .\tag{E3}
$$

From the Heisenberg equation of motion (EOM), $\begin{array} { r } { \frac { \mathrm { d } } { \mathrm { d } t } \hat { O } ( t ) = i \left. \hat { H } _ { \mathrm { t o t a l } } , \hat { O } ( t ) \right. } \end{array}$ , we can derive the following EOM for the classical variables:

$$
\begin{array} { r l } & { \frac { \mathrm { d } } { \mathrm { d } t } \tilde { S } _ { 1 } = \overleftrightarrow { \omega } _ { 1 } ^ { \mathrm { e f f } } \times \overleftrightarrow { S } _ { 1 } + \left( \mathbf { C T } ^ { \top } \right) ^ { \vee } , } \\ & { \frac { \mathrm { d } } { \mathrm { d } t } \overleftrightarrow { \omega } _ { 2 } ^ { \mathrm { e f f } } \times \overleftrightarrow { S } _ { 2 } + \left( \mathbf { C } ^ { \top } \mathbf { T } \right) ^ { \vee } , } \\ & { \frac { \mathrm { d } } { \mathrm { d } t } \mathbf { T } = \left( \overleftrightarrow { \omega } _ { 1 } ^ { \mathrm { e f f } } \right) ^ { \wedge } \mathbf { T } + \mathbf { T } \left\{ \left( \overleftrightarrow { \omega } _ { 2 } ^ { \mathrm { e f f } } \right) ^ { \wedge } \right\} ^ { \top } } \\ & { \qquad - \frac { 1 } { 4 } \left[ \left( \overleftrightarrow { S } _ { 1 } \right) ^ { \wedge } \mathbf { C } + \mathbf { C } \left\{ \left( \overleftrightarrow { S } _ { 2 } \right) ^ { \wedge } \right\} ^ { \top } \right] } \\ & { \frac { \mathrm { d } } { \mathrm { d } t } \overleftrightarrow { I } _ { i , j } = \left( - \gamma _ { i , j } ^ { ( 1 ) } \overleftrightarrow { B } + \vert \gamma ^ { ( \mathrm { e } ) } \vert \mathbf { A } _ { i , j } \overleftrightarrow { S } _ { i } \right) \times \overbrace { I _ { i , j } } ^ { \dag } } \end{array}\tag{E4}
$$

where

$$
\vec { \omega } _ { i } ^ { \mathrm { e f f } } = - \gamma ^ { ( \mathrm { e } ) } \vec { B } + \sum _ { j = 1 } ^ { N _ { i } } | \gamma ^ { ( \mathrm { e } ) } | \mathbf { A } _ { i , j } \vec { I } _ { i , j }\tag{E5}
$$

is the efective angular velocity for the i-th electron spin. It is easier to interpret and implement in the following form:

$$
\begin{array} { r l } { \dot { S } _ { 1 z } = \omega _ { 1 2 } S _ { 1 \nu } \{ S _ { 1 z } = \omega _ { 1 3 } , S _ { 1 y } + ( C _ { 3 y } \{ S _ { 2 x } = + C _ { 3 y } T _ { 2 x } \} , } \\ & { \quad - ( C _ { 3 x } \{ S _ { 2 y } = + C _ { 3 y } T _ { 3 y } + C _ { 3 x } \{ T _ { 2 y } \} , } \\ { \dot { S } _ { 1 y } = \omega _ { 1 2 } S _ { 1 z } - \omega _ { 1 3 } S _ { 1 z } + ( C _ { 3 x } \{ T _ { 2 x } \} + C _ { 3 y } T _ { 3 x } + C _ { 3 y } T _ { 2 z } ) } \\ & { \quad - ( C _ { 2 x } \{ T _ { 2 x } + C _ { 3 y } T _ { 3 y } + C _ { 3 x } \{ T _ { 2 y } \} , } \\ { \dot { S } _ { 1 z } = \omega _ { 1 3 } S _ { 1 y } \{ S _ { 1 x } = \omega _ { 1 3 } S _ { 1 x } + ( C _ { 3 x } \{ T _ { 2 y } \} + C _ { 3 y } T _ { 3 y } + C _ { 5 y } T _ { 3 y } ) } \\ & { \quad - ( C _ { 3 y } \{ T _ { 3 x } + C _ { 5 y } \{ T _ { 2 y } \} , } \\ { \dot { S } _ { 2 z } = \omega _ { 2 3 } S _ { 2 z } \{ S _ { 2 y } = + ( C _ { 5 y } \{ T _ { 2 x } \} + C _ { 5 y } T _ { 3 z } ) , } \\ { \dot { S } _ { 2 z } = \omega _ { 3 2 } S _ { 2 z } \{ S _ { 2 y } = + ( C _ { 3 y } \{ T _ { 2 x } \} + C _ { 3 y } T _ { 3 y } + C _ { 3 y } T _ { 3 z } ) } \\ & { \quad - ( C _ { 2 x } \{ T _ { 3 y } + C _ { 5 y } \{ T _ { 3 y } + C _ { 3 z } T _ { 3 y } \} , } \\  \dot { S } _ { 2 y } = \omega _ { 2 3 } S _ { 2 z } - \omega _ { 2 3 } S _ { 2 z } + ( C _   \end{array}\tag{E6}
$$

$$
\begin{array} { r l } { \tau _ { \perp } } & { = \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ { \tau _ { \perp } } & { = \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ & { \quad - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } - \tau _ { \perp } } \\ &  \quad - \tau _ { \perp } - \tau _  \perp \end{array}
$$

The quantum projection operators onto $T _ { + } , T _ { 0 } , S , T _ { - }$ are given by

(E7)

$$
\begin{array} { r l r } & { } & { \hat { P } _ { T + } = \cfrac { 1 } { 4 } + \cfrac { 1 } { 2 } \left( \hat { S } _ { z } ^ { 1 } + \hat { S } _ { z } ^ { 2 } \right) + \hat { S } _ { z } ^ { 1 } \hat { S } _ { z } ^ { 2 } , } \\ & { } & { \hat { P } _ { T _ { 0 } } = \cfrac { 1 } { 4 } - \hat { S } _ { x } ^ { 1 } \hat { S } _ { x } ^ { 2 } - \hat { S } _ { y } ^ { 1 } \hat { S } _ { y } ^ { 2 } + \hat { S } _ { z } ^ { 1 } \hat { S } _ { z } ^ { 2 } , } \\ & { } & { \hat { P } _ { S } = \cfrac { 1 } { 4 } - \hat { S } _ { x } ^ { 1 } \hat { S } _ { x } ^ { 2 } - \hat { S } _ { y } ^ { 1 } \hat { S } _ { y } ^ { 2 } - \hat { S } _ { z } ^ { 1 } \hat { S } _ { z } ^ { 2 } , } \\ & { } & { \hat { P } _ { T _ { - } } = \cfrac { 1 } { 4 } - \cfrac { 1 } { 2 } \left( \hat { S } _ { z } ^ { 1 } + \hat { S } _ { z } ^ { 2 } \right) + \hat { S } _ { z } ^ { 1 } \hat { S } _ { z } ^ { 2 } . } \end{array}\tag{E8}
$$

By analogy with the above equations, the corresponding classical observables are evaluated by

$$
\begin{array} { r l r } {  { P _ { T _ { + } } = \frac { 1 } { 4 } + \frac { 1 } { 2 } ( S _ { 1 z } + S _ { 2 z } ) + \mathbf { T } _ { z z } , } } \\ & { } & \\ & { P _ { T _ { 0 } } = \frac { 1 } { 4 } + \mathbf { T } _ { x x } + \mathbf { T } _ { y y } - \mathbf { T } _ { z z } , } \\ & { } & \\ & { P _ { S } = \frac { 1 } { 4 } - \mathbf { T } _ { x x } - \mathbf { T } _ { y y } - \mathbf { T } _ { z z } , } \\ & { } & \\ & { P _ { T _ { - } } = \frac { 1 } { 4 } - \frac { 1 } { 2 } ( S _ { 1 z } + S _ { 2 z } ) + \mathbf { T } _ { z z } . } \end{array}\tag{E9}
$$



---
> 📄 **Página 15**
---

The time evolution of the population of state X from the singlet state is given by

$$
\begin{array} { l } { { \displaystyle \langle P _ { X } ( t ) \rangle } } \\ { { \displaystyle = 4 \left( \frac { 1 } { 4 \pi } \right) ^ { N _ { 1 } + N _ { 2 } + 2 } \int \mathrm { d } \Omega \exp \left( - k t \right) P _ { X } ( t ; \Omega ) P _ { S } ( 0 ; \Omega ) } } \end{array}\tag{E10}
$$

The integral over the initial angular momentum Ω is evaluated using Monte Carlo integration from the threedimensional sphere with a radius $\sqrt { S ( S + 1 ) }$ for the electronic spins and $\sqrt { I _ { i , j } ( I _ { i , j } + 1 ) }$ for the nuclear spins. pThe initial correlation tensor is prepared as ${ \bf T } ( 0 ) _ { \alpha \beta } =$ $S _ { 1 } ^ { \alpha } ( 0 ) S _ { 2 } ^ { \beta } ( 0 )$ . This approach provides an exact solution when $k _ { S } = k _ { T } = k$ and hyperfine-coupled nuclei are absent. References<sup>7–9,56</sup> provide further details about SC theory. A Julia implementation is available at https: //github.com/KenHino/ElectronSpinDynamics.jl.

## Appendix F: Scalability for number of nuclei

As noted above, the actual wall-clock time is critical for practical simulations.

In this section, we demonstrate scalability concerning the number of nuclear spins. We consider a toy radical pair comprising $N _ { 1 }$ identical hydrogens in molecule $i = 1$ and $N _ { 2 }$ identical hydrogens in molecule $i = 2 .$ , for which the total Liouville-space dimension is \$2 ^ { 2 ( N _ { 1 } + N _ { 2 } + 2 ) }$ . To enable comparison with the exact solution, we set the isotropic hyperfine couplings to $\begin{array} { r } { a _ { 1 j } = \frac { 3 . 0 } { N _ { 1 } } } \end{array}$ mT and $a _ { 2 j } =$ $\frac { 9 . 0 } { N _ { 2 } }$ mT. We scale the hyperfine tensors by the number of nuclei because, as the system size grows, the electron density is distributed over more sites, and the contribution of each nucleus decreases. The exchange coupling is set to $J = 2 . 5 \ : \mathrm { m T }$ , the dipolar coupling is set to zero, and the magnetic-field strength is set to $| B | = 5 . 0$ mT. The LPMPS simulation uses $r = 2 5 6$ , a time step of 1 ns, and a total propagation time of 200 ns. Exact simulations use symmetry-reduction techniques<sup>57</sup>, which decompose the problem into $( \left\lfloor { \frac { N _ { 1 } } { 2 } } \right\rfloor + 1 ) \times \mathbf { \dot { \tau } } ( \left\lfloor { \frac { N _ { 2 } } { 2 } } \right\rfloor + 1 )$ independent        sectors with a maximum Liouville-space dimension of $[ 4 ( N _ { 1 } + 1 ) ( N _ { 2 } + 1 ) ] ^ { 2 }$ . The details are shown in Appendix G. Fig. 8a shows the exact singlet population dynamics in this toy model. Clear oscillations are visible for small numbers of hyperfine-coupled nuclei, whereas an increasing number of nuclei yields a smoother signal. Fig. 8b shows the deviation of the singlet population by LPMPS with $r = 2 5 6$ relative to the exact solution. For $N = 1 2$ which exhibits non-trivial population oscillations and, without low-rank approximation, would require a bond dimension of \$4 ^ { 6 } = 4 0 9 6$ We could reproduce the dynamics accurately using only a bond dimension $r = 2 5 6$ Furthermore, the absolute accuracy remains a 1% deviation even as the system size increases. The slight deviation in the beginning, around 10 ns, is due to the Trotter decomposition error, which a shorter time step size has mitigated. Fig. 8c shows the measured wall-clock time, which scales linearly with $N = N _ { 1 } + N _ { 2 }$ and cubically with r. Our implementation uses the JAX library<sup>58</sup>, enabling GPU acceleration. Computations were performed on an NVIDIA A100 GPU (VRAM 80 GB). We note that to isolate scalability, just-in-time compilation time is excluded from the measurements by executing the initial time step in advance.

![](IMG/p2_068be304d027339764111221892136bac1fb7a4307af74b50f15bbd76e44f2a2.jpg)

![](IMG/p2_fb8603d0c157e272b524affcf9009844b6c755587408fb93f922b986b4b1a2c4.jpg)

200 steps with<sup>c</sup> $\Delta t = 1 . 0$ ns by NVIDIA A100 (VRAM 80GB)  
![](IMG/p2_8f552c824bedda6df71ab14c936f39005b6e42dd73fb4f3ad5e1863e61aa08a7.jpg)  
FIG. 8. (a): Singlet probability of numerically exact solution. (b): Error between exact solution and LPMPS with $r ~ = ~ 2 5 6$ . (c): Elapsed time for 200 ns propagation by LPMPS.

## Appendix G: Symmetry reduction for exact simulation

We employed the symmetry reduction technique<sup>57</sup> when computing exact solutions in Appendix F and when efectively handling equivalent protons in methyl groups in Section III. When the system consists of N identical nuclear spins ${ { I } _ { k } } \left( { k = 1 , 2 , \cdots , N } \right)$ , which have the same gyromagnetic ratio $\gamma _ { k } ^ { ( \mathrm { n } ) }$ and hyperfine coupling tensor $\mathbf { A } _ { k } .$ , the Zeeman term of the nuclear spins can be rewrit-



---
> 📄 **Página 16**
---

![](IMG/p2_1bf0c49ddda76aa9acfce43d6138008bd124d858c461d0273e9b64b439b71552.jpg)  
FIG. 9. Bratteli diagram for the addition of half spin. The values in circles represent degree of degeneracy $D ( N , I _ { \mathrm { t o t } } )$

ten as

$$
\sum _ { k = 1 } ^ { N } \gamma _ { k } ^ { \mathrm { ( n ) } } \mathbf { B } \cdot \hat { \mathbf { I } } _ { k } = \gamma ^ { \mathrm { ( n ) } } \mathbf { B } \cdot \hat { \mathbf { I } } _ { \mathrm { t o t } }\tag{G1}
$$

where $\begin{array} { r } { \hat { \mathbf { I } } _ { \mathrm { t o t } } : = \sum _ { k = 1 } ^ { N } \hat { \mathbf { I } } _ { k } } \end{array}$ is the total nuclear spin operator. PThe hyperfine term of nuclear spins can be rewritten as

$$
\sum _ { k = 1 } ^ { N } \hat { \mathbf { S } } ^ { \top } \cdot \mathbf { A } _ { k } \cdot \hat { \mathbf { I } } _ { k } = \hat { \mathbf { S } } ^ { \top } \cdot \mathbf { A } \cdot \hat { \mathbf { I } } _ { \mathrm { t o t } }\tag{G2}
$$

where $\hat { \bf S }$ is the electron spin operator coupled to the k-th nuclear spin with the hyperfine coupling tensor $\mathbf { A } _ { k }$

Since $\hat { \bf I } _ { \mathrm { t o t } }$ commutes with the total Hamiltonian and observables, the total nuclear spin $I _ { \mathrm { t o t } }$ is a “good” quantum number, with diferent values of $I _ { \mathrm { t o t } }$ being independent, and degenerate $I _ { \mathrm { t o t } }$ states being equivalent. Fig. 9 shows the Bratteli diagram for the addition of half spin, which describes the degeneracy of the total nuclear spin $I _ { \mathrm { t o t } }$ . The accumulated weight of each sector is given by $\begin{array} { r } { D ( N , I _ { \mathrm { t o t } } ) \frac { ( 2 I _ { \mathrm { t o t } } + 1 ) } { 2 ^ { N } } } \end{array}$ , where $D ( N , I _ { \mathrm { t o t } } )$ is the degeneracy of the total nuclear spin $I _ { \mathrm { t o t } }$ for N identical nuclear spins, which can be calculated using a recursion relation in a Bratteli graph or, when $\begin{array} { r } { I = \frac { 1 } { 2 } } \end{array}$ , simply by

$$
D ( N , I _ { \mathrm { t o t } } ) = \binom { N } { \frac { N } { 2 } - I _ { \mathrm { t o t } } } - \binom { N } { \frac { N } { 2 } - I _ { \mathrm { t o t } } - 1 } .\tag{G3}
$$

For example, when the system includes one methyl group, there are three equivalent $I \ = \ { \textstyle \frac { 1 } { 2 } }$ proton spins. The naive treatment requires a nuclear spin Hilbert space dimension of \$2 ^ { 3 } = 8$ , and its Liouville space dimension is \$8 ^ { 2 } ~ = ~ 6 4$ . By using symmetry reduction, the problem is decomposed into three independent sectors with $\begin{array} { r } { ( I _ { \mathrm { t o t } } = \frac { 3 } { 2 } ) \oplus ( I _ { \mathrm { t o t } } = \frac { 1 } { 2 } ) \oplus ( I _ { \mathrm { t o t } } = \frac { 1 } { 2 } ) } \end{array}$ , in which degenerate $\begin{array} { r } { I _ { \mathrm { t o t } } = \frac { 1 } { 2 } } \end{array}$ states are equivalent. Therefore, one can evaluate the exact solution by solving 2 independent sectors with nuclear spin Hilbert space dimensions of 4 and 2. By accumulating the results,

$$
\begin{array} { c l l } { \langle P _ { X } ( t ) \rangle = \displaystyle \frac { 2 \times \frac { 3 } { 2 } + 1 } { 2 ^ { 3 } } \left. P _ { X } \left( t ; I _ { \mathrm { { t o t } } } = \frac { 3 } { 2 } \right) \right. } \\ { \displaystyle + 2 \times \frac { 2 \times \frac { 1 } { 2 } + 1 } { 2 ^ { 3 } } \left. P _ { X } \left( t ; I _ { \mathrm { t o t } } = \frac { 1 } { 2 } \right) \right. , } \end{array}\tag{G4}
$$

one can recover the exact solution. As another example, $N _ { 1 } = N _ { 2 } = 6$ in Appendix F, the naive treatment requires a Hilbert space dimension of \$4 \times 2 ^ { 1 2 } = 1 6 , 3 8 4$ , and its Liouville space dimension is $( 1 6 , 3 8 4 ) ^ { 2 } = 2 6 8 , 4 3 5$ , 456.

Whilst the tensor network method intentionally employs this naive treatment to demonstrate its eficiency, the exact solution is evaluated by accumulating the results of \$4 \times 4 = 1 6$ independent sectors with a Liouville space dimension of at most $[ 4 \times ( 2 \times 3 + 1 ) \times ( 2 \times 3 + 1 ) ] ^ { 2 } = 1 9 6 ^ { 2 } = 3 8 , 4 1 6$

## Appendix H: Anisotropic parameters for cryptochrome

Exchange couplings are employed from the out-ofphase electron spin echo envelope modulation (ESEEM) measurement<sup>37</sup>,

$$
J _ { 1 2 } = 0 . 0 1 1 ~ \mathrm { m T } , J _ { 1 3 } = 0 . 0 0 1 ~ \mathrm { m T } .\tag{H1}
$$

To evaluate dipolar couplings by Eq (B5), we employed the relative position vector from the centre of mass (COM) of the aromatic ring of flavin to that of Trp<sub>C</sub> and $\mathrm { T r p } _ { \mathrm { D } }$ . From the crystal structure (PDB: \$6 \mathrm { P U 0 } \bar { } ^ { 3 3 }$ we employed

$$
\begin{array} { r } { { \bf r } _ { 1 2 } = [ 9 . 4 8 0 , - 1 3 . 6 7 5 , ~ 5 . 3 8 8 ] ^ { \top } , } \\ { { \bf r } _ { 1 3 } = [ 8 . 9 8 0 , - 1 8 . 6 8 4 , ~ 4 . 1 5 9 ] ^ { \top } . } \end{array}\tag{H2}
$$

Resulting electronic spin couplings are

$$
\begin{array} { r l } & { \mathbf { D } _ { 1 2 } - 2 J _ { 1 2 } \mathbb { 1 } = \left( \begin{array} { r r r } { - 0 . 0 1 9 } & { - 0 . 4 4 1 } & { - 0 . 1 7 4 } \\ { - 0 . 4 4 1 } & { - 0 . 3 1 1 } & { 0 . 2 5 1 } \\ { - 0 . 1 7 4 } & { 0 . 2 5 1 } & { - 0 . 2 2 6 } \end{array} \right) \mathrm { m T } , } \\ & { \mathbf { D } _ { 1 3 } - 2 J _ { 1 3 } \mathbb { 1 } = \left( \begin{array} { r r r } { 0 . 0 6 8 } & { 0 . 2 2 1 } & { - 0 . 0 4 9 } \\ { 0 . 2 2 1 } & { - 0 . 2 8 6 } & { 0 . 1 0 2 } \\ { - 0 . 0 4 9 } & { 0 . 1 0 2 } & { 0 . 1 5 2 } \end{array} \right) \mathrm { m T } , } \end{array}\tag{H3}
$$

which are of the same order of magnitude as the coupling with the nuclear spin bath. We note that the masses of carbon and nitrogen were assumed to be equal when calculating the centres of mass (COMs). These coordinates are given in the laboratory frame, which coincides with both the spin dynamics frame and the FAD frame shown in Fig. 4a.

To obtain the hyperfine couplings between electrons and nuclei, we performed electronic structure calculations using ORCA \$6 . 0 ^ { 3 8 }$ . First, we extracted the coordinates of FAD, the W318 residue, and the W369 residue from the crystal structure of cryptochrome. Then, we optimised the geometries of the flavin anion and tryptophan cation at the UKS ωB97X-D4 / def2-TZVPD level, with constraints applied to the side-chain dihedral angles to match those of the crystal structure. The optimised geometries were subsequently translated and rotated to minimise the root-mean-square deviation of the aromatic ring positions relative to the crystal structure.



---
> 📄 **Página 17**
---



---
> 📄 **Página 18** *(aprox)*
---



---
> 📄 **Página 19** *(aprox)*
---



---
> 📄 **Página 20** *(aprox)*
---

Finally, we computed the hyperfine couplings at the UKS ωB97X-D4 / EPR-III level. The resulting hyperfine tensors include the Fermi contact term, dipolar coupling, and orbital contributions. The calculated hyperfine tensors are listed in tables Tab. II and Tab. III. The ORCA input files used for computing the anisotropic hyperfine coupling tensors for the flavin anion and tryptophan cations are shown below. The resulting anisotropic hyperfine coupling tensors are shown in Table II and III.

![](IMG/p2_3ae2785ee0bce881e119e5330226e729869a10e775236dd60f3456fbb8089632.jpg)  
FIG. 10. The label of hyperfine coupled nuclei corresponding to Tab. II and III. The hydrogens that supposed to be side chains are omitted.

TABLE II. Anisotropic hyperfine coupling tensor of flavin anion. Hydrogens in the same methyl group are averaged over and regarded as isotropic, which are decomposed into the direct sum of $J = 4$ and $J = 2$ spins. See also Fig 10 for label definition.
<table><tr><td>label</td><td>flavin anion</td><td> $A _ { 1 , j } / \mathrm { m T }$ </td></tr><tr><td>N1</td><td>-0.022 -0.002 -0.002 -0.019 -0.003 -0.005</td><td>-0.003 -0.005 0.043</td></tr><tr><td>N2</td><td>-0.041 0.000 0.000 -0.030 -0.002 -0.000</td><td>-0.002 -0.000 -0.066</td></tr><tr><td>N3</td><td>-0.153 0.005 0.005 -0.143 0.005 0.033</td><td>0.005 0.034 1.927</td></tr><tr><td>N4</td><td>-0.002 0.002 0.002 -0.021 0.079 -0.006</td><td>0.079 -0.006</td></tr><tr><td>H1</td><td>-0.012 -0.005 -0.005 0.044</td><td>0.627 -0.001 0.000</td></tr><tr><td>H2</td><td>-0.001 0.000 -0.199 -0.046 -0.046 -0.547</td><td>-0.052 0.003 -0.003</td></tr><tr><td>H3,H4,H5</td><td>0.003 -0.003</td><td>3-0.448</td></tr><tr><td>H6,H7,H8</td><td>-0.197 ×13 0.441 ×13</td><td></td></tr><tr><td>H9</td><td>0.0970.033-0.004 0.033 30.227 -0.004 0.002</td><td>0.002</td></tr><tr><td></td><td>0.238 0.027 0.027 0.133</td><td>0.052 -0.045</td></tr><tr><td>H10 H11 -0.040</td><td>-0.045 -0.010 0.195 -0.033 -0.033 0.101</td><td>-0.010 0.131 -0.040</td></tr></table>

TABLE III. Anisotropic hyperfine coupling tensor of tryptophan cation. Hydrogens in the same methyl group are averaged over and regarded as isotropic. Protein ribbon bonded hydrogens are omitted. See also Fig 10 for label definition.
<table><tr><td>label</td><td>Trpc A2,j/mT</td><td></td><td>TrpD A3,j/</td><td>/mT</td><td></td></tr><tr><td rowspan="3">N1</td><td>0.237</td><td>-0.045 -0.019</td><td>0.011</td><td>-0.006</td><td>0.004</td></tr><tr><td>-0.045</td><td>0.228 0.015</td><td>-0.006</td><td>0.014</td><td>-0.006</td></tr><tr><td>-0.019</td><td>0.015 0.199</td><td>0.004</td><td>-0.006</td><td>0.009</td></tr><tr><td rowspan="3">N2</td><td>-0.127</td><td>-0.090 0.046</td><td>-0.151</td><td>0.001</td><td>0.005</td></tr><tr><td>-0.090</td><td>0.274 -0.262</td><td>0.001</td><td>0.467</td><td>0.038</td></tr><tr><td>0.046</td><td>-0.262 0.027</td><td>0.005</td><td>0.038</td><td>-0.131</td></tr><tr><td rowspan="3">H1</td><td>-0.096</td><td>-0.020 0.016</td><td>-0.095</td><td>-0.080</td><td>0.001</td></tr><tr><td>-0.020</td><td>0.004 0.047</td><td>-0.080</td><td>-0.062</td><td>-0.059</td></tr><tr><td>0.016</td><td>0.048 -0.160</td><td>0.001</td><td>-0.059</td><td>-0.107</td></tr><tr><td rowspan="3">H2</td><td>0.606</td><td>-0.021 -0.084</td><td>0.062</td><td>0.015</td><td>-0.082</td></tr><tr><td>-0.021</td><td>0.562 0.078</td><td>0.015</td><td>0.016</td><td>-0.014</td></tr><tr><td>-0.084</td><td>0.078 0.714</td><td>-0.082</td><td>-0.014</td><td>0.267</td></tr><tr><td rowspan="3">H3</td><td>0.476</td><td>-0.007 -0.102</td><td>1.386</td><td>0.029</td><td>0.086</td></tr><tr><td>-0.007</td><td>0.218 0.007</td><td>0.029</td><td>1.298</td><td>0.038</td></tr><tr><td>-0.102</td><td>0.007 0.279</td><td>0.086</td><td>0.038</td><td>1.522</td></tr><tr><td rowspan="3">H4</td><td>-0.531</td><td>0.263 0.347</td><td>-0.074</td><td>-0.008</td><td>-0.100</td></tr><tr><td>0.263</td><td>-0.546 0.107</td><td>-0.008</td><td>-0.664</td><td>0.025</td></tr><tr><td>0.347</td><td>0.108 -0.622</td><td>-0.100</td><td>0.025</td><td>-0.919</td></tr><tr><td rowspan="3">H5</td><td>-0.594</td><td>-0.104 -0.114</td><td>-0.369</td><td>-0.022</td><td>0.343</td></tr><tr><td>-0.104</td><td>-0.338 0.203</td><td>-0.022</td><td>-0.452</td><td>-0.018</td></tr><tr><td>-0.114</td><td>0.203 -0.091</td><td>0.343</td><td>-0.018</td><td>-0.224</td></tr><tr><td rowspan="3">H6</td><td>-0.676</td><td>-0.138 -0.187</td><td>-0.662</td><td>-0.019</td><td>0.230</td></tr><tr><td>-0.138</td><td>-0.525 0.098</td><td>-0.019</td><td>-0.550</td><td>-0.014</td></tr><tr><td>-0.187</td><td>0.098 -0.348</td><td>0.230</td><td>-0.014</td><td>-0.310</td></tr><tr><td rowspan="3">H7</td><td>0.084</td><td>0.029 0.018</td><td>0.153</td><td>0.000</td><td>0.008</td></tr><tr><td>0.029</td><td>0.040 0.062</td><td>0.000</td><td>0.002</td><td>-0.005</td></tr><tr><td>0.018</td><td>0.062 0.089</td><td>0.008</td><td>-0.005</td><td>0.077</td></tr><tr><td rowspan="3">H8</td><td>0.306</td><td>-0.008 -0.064</td><td>0.170</td><td>0.003</td><td>-0.048</td></tr><tr><td>-0.008</td><td>0.144 0.015</td><td>0.003</td><td>0.137</td><td>-0.015</td></tr><tr><td>-0.064</td><td>0.015 0.177</td><td>-0.048</td><td>-0.015</td><td>0.316</td></tr><tr><td rowspan="3">H9</td><td>-0.166</td><td>0.082 0.028</td><td>-0.486</td><td>0.028</td><td>-0.321</td></tr><tr><td>0.082</td><td>-0.580 -0.133</td><td>0.028</td><td>-0.499</td><td>-0.003</td></tr><tr><td>0.028</td><td>-0.133 -0.716</td><td>-0.321</td><td>-0.003</td><td>-0.456</td></tr></table>

<table><tr><td colspan="3">!UKS wB97X-D4 EPR-III TightSCF</td></tr><tr><td colspan="3"># Flavin anion in optimised geometry</td></tr><tr><td>*xyz -1 2</td><td></td><td></td></tr><tr><td>N -1.44910929</td><td>2.45682696</td><td>0.04714441</td></tr><tr><td>C -0.79939824</td><td>3.65018192</td><td>0.02793392</td></tr><tr><td>0 -1.36283143</td><td>4.74306657</td><td>0.04244211</td></tr><tr><td>N 0.59503862</td><td>3.62101175</td><td>-0.01096827</td></tr><tr><td>C 1.41615850</td><td>2.50143785</td><td>-0.03227457</td></tr><tr><td>0 2.63399094</td><td>2.63776196</td><td>-0.06591721</td></tr><tr><td>C 0.68052887</td><td>1.24629698</td><td>-0.01139431</td></tr><tr><td>N 1.37266579</td><td>0.08286413</td><td>-0.03005704</td></tr><tr><td>C 0.64491416</td><td>-1.05672066</td><td>-0.01002260</td></tr><tr><td>C 1.30451618</td><td>-2.30134507</td><td>-0.02874900</td></tr><tr><td>C 0.62954209</td><td>-3.50936860</td><td>-0.01103714</td></tr><tr><td>C 1.39476090</td><td>-4.80903163</td><td>-0.03217088</td></tr><tr><td>C -0.77161632</td><td>-3.50680028</td><td>0.02702427</td></tr><tr><td>C -1.54829900</td><td>-4.79823278</td><td>0.04681639</td></tr><tr><td>C -1.44926042</td><td>-2.28630996</td><td>0.04635646</td></tr><tr><td>C -0.77284280</td><td>-1.07119517</td><td>0.02916144</td></tr><tr><td>N -1.44302631</td><td>0.15103230</td><td>0.04958281</td></tr><tr><td>C -0.73132358</td><td>1.34293713</td><td>0.02812803</td></tr><tr><td>C -2.88989218</td><td>0.16594701</td><td>0.08764209</td></tr></table>

<table><tr><td>H</td><td>1.05861141</td><td>4.51578033</td><td>-0.02412850</td></tr><tr><td>H 2.38926924</td><td></td><td>-2.27264303</td><td>-0.05839870</td></tr><tr><td>H</td><td>2.47014003</td><td>-4.62265048</td><td>-0.05893608</td></tr><tr><td>H</td><td>1.13610042</td><td>-5.41586440</td><td>-0.90687141</td></tr><tr><td>H</td><td>1.18017944</td><td>-5.41793913</td><td>0.85289207</td></tr><tr><td>H</td><td>-1.34251114</td><td>-5.40962859</td><td>-0.83917460</td></tr><tr><td>H</td><td>-2.62311197</td><td>-4.60511089</td><td>0.07539243</td></tr><tr><td>H</td><td>-1.29603905</td><td>-5.41123278</td><td>0.91960783</td></tr><tr><td>H</td><td>-2.53205444</td><td>-2.30103704</td><td>0.07570838</td></tr><tr><td>H</td><td>-3.25407385</td><td>-0.34627691</td><td>0.98501152</td></tr><tr><td>H</td><td>-3.21170452</td><td>1.20301368</td><td>0.09995985</td></tr><tr><td>H *</td><td>-3.30053392</td><td>-0.34044177</td><td>-0.79306288</td></tr><tr><td colspan="4">%EPRNMR</td></tr><tr><td colspan="4">NUCLEI = ALL H {AISO, ADIP, AORB} = ALL N {AISO, ADIP, AORB}</td></tr><tr><td colspan="4">NUCLEI</td></tr><tr><td colspan="4">END</td></tr></table>

<table><tr><td colspan="4">!UKS wB97X-D4 EPR-III TightSCF</td></tr><tr><td colspan="4"># Tryptophan C cation in optimised geometry</td></tr><tr><td>*xyz 1 2</td><td></td><td></td><td></td></tr><tr><td>N</td><td>13.18525047</td><td>-15.30694139</td><td>6.34165182</td></tr><tr><td>C</td><td>13.05015155</td><td>-15.38285425</td><td>4.89670705</td></tr><tr><td>C</td><td>14.33076846</td><td>-15.83599790</td><td>4.20048996</td></tr><tr><td>0</td><td>15.40768514</td><td>-15.84907470</td><td>4.72786330</td></tr><tr><td>C</td><td>12.66027700</td><td>-13.98828379</td><td>4.34283110</td></tr><tr><td>C</td><td>11.46691846</td><td>-13.51393894</td><td>5.08586110</td></tr><tr><td>C</td><td>11.50899930</td><td>-12.73528182</td><td>6.28558176</td></tr><tr><td>C</td><td>10.11722092</td><td>-13.88701382</td><td>4.91607705</td></tr><tr><td>N</td><td>10.29376083</td><td>-12.62248730</td><td>6.79151036</td></tr><tr><td>C</td><td>9.37648692</td><td>-13.32631672</td><td>5.98102013</td></tr><tr><td>C</td><td>9.45255764</td><td>-14.65565904</td><td>3.94382434</td></tr><tr><td>C</td><td>8.02610342</td><td>-13.49550656</td><td>6.12369248</td></tr><tr><td>C</td><td>8.08613410</td><td>-14.83788090</td><td>4.07307342</td></tr><tr><td>C</td><td>7.38720965</td><td>-14.26874487</td><td>5.14053330</td></tr><tr><td>0</td><td>14.10502622</td><td>-16.17639423</td><td>2.92264021</td></tr><tr><td>H</td><td>14.95052504</td><td>-16.43071765</td><td>2.52069039</td></tr><tr><td>H</td><td>14.14514555</td><td>-15.06596884</td><td>6.57491517</td></tr><tr><td>H</td><td>13.01269935</td><td>-16.21005098</td><td>6.76598401</td></tr><tr><td>H</td><td>12.25433855</td><td>-16.08681777</td><td>4.64135266</td></tr><tr><td>H</td><td>12.45666524</td><td>-14.05340577</td><td>3.27227777</td></tr><tr><td>H</td><td>13.49537730</td><td>-13.29760838</td><td>4.48871478</td></tr><tr><td>H</td><td>12.37227680</td><td>-12.28683465</td><td>6.75652387</td></tr><tr><td>H</td><td>10.06116479</td><td>-12.12195716</td><td>7.63680029</td></tr><tr><td>H</td><td>9.99572077</td><td>-15.08845606</td><td>3.11127714</td></tr><tr><td>H</td><td>7.46655361</td><td>-13.06444100</td><td>6.94549207</td></tr><tr><td>H</td><td>7.54722632</td><td>-15.42436502</td><td>3.33919178</td></tr><tr><td>H *</td><td>6.31728120</td><td>-14.42600282</td><td>5.21558992</td></tr><tr><td>%EPRNMR</td><td></td><td></td><td></td></tr></table>

<table><tr><td>!UKS wB97X-D4 EPR-III TightSCF</td></tr><tr><td># Tryptophan D cation in optimised geometry</td></tr><tr><td>*xyz 1 2</td></tr><tr><td>N 9.13550788 -16.82025191 -0.68031967</td></tr><tr><td>C 9.67414938 -16.85833920 0.66044269</td></tr><tr><td>C 10.85174920 -15.92279520 0.88042528</td></tr><tr><td>0 11.70122216 -16.13247980 1.71226721</td></tr><tr><td>C 10.12738538 -18.29565365 1.02460621</td></tr><tr><td>C 10.08815075 -18.53783527 2.48684086</td></tr><tr><td>C 11.24418843 -18.60383532 3.32991432</td></tr><tr><td>C 8.97480162 -18.60015251 3.35485720</td></tr></table>

<table><tr><td>N 10.87417430</td><td></td><td>-18.71606473</td><td>4.59240272</td></tr><tr><td>C</td><td>9.46416254</td><td>-18.71728005</td><td>4.67522790</td></tr><tr><td>C</td><td>7.58604442</td><td>-18.58191279</td><td>3.13724799</td></tr><tr><td>C</td><td>8.64978419</td><td>-18.80755802</td><td>5.77171386</td></tr><tr><td>C</td><td>6.74668054</td><td>-18.67030421</td><td>4.23480183</td></tr><tr><td>C</td><td>7.26799740</td><td>-18.78041569</td><td>5.52626417</td></tr><tr><td>0</td><td>10.81722745</td><td>-14.83722943</td><td>0.10940490</td></tr><tr><td>H</td><td>11.57943551</td><td>-14.27774580</td><td>0.32614492</td></tr><tr><td>H</td><td>9.16465622</td><td>-15.89002451</td><td>-1.07641092</td></tr><tr><td>H</td><td>8.18241083</td><td>-17.15577166</td><td>-0.71296050</td></tr><tr><td>H</td><td>8.94410562</td><td>-16.53138797</td><td>1.42046663</td></tr><tr><td>H</td><td>11.11852314</td><td>-18.49004317</td><td>0.61626997</td></tr><tr><td>H</td><td>9.42898326</td><td>-18.97951435</td><td>0.53283155</td></tr><tr><td>H</td><td>12.28183192</td><td>-18.55287721</td><td>3.03186281</td></tr><tr><td>H</td><td>11.50505459</td><td>-18.77472963</td><td>5.37853898</td></tr><tr><td>H</td><td>7.18136970</td><td>-18.50876390</td><td>2.13431505</td></tr><tr><td>H</td><td>9.03621818</td><td>-18.89579942</td><td>6.78024765</td></tr><tr><td>H</td><td>5.67260902</td><td>-18.65884410</td><td>4.09606946</td></tr><tr><td>H *</td><td>6.58749924</td><td>-18.84996534</td><td>6.36716644</td></tr><tr><td colspan="2">%EPRNMR</td><td></td><td></td></tr></table>

<sup>1</sup>V. A. Dediu, L. E. Hueso, I. Bergenti, and C. Taliani, “Spin routes in organic semiconductors,” 8, 707–716 (2009).

<sup>2</sup>L. R. Weiss, S. L. Bayliss, F. Krafert, K. J. Thorley, J. E. Anthony, R. Bittl, R. H. Friend, A. Rao, N. C. Greenham, and J. Behrends, “Strongly exchange-coupled triplet pairs in an organic semiconductor,” 13, 176–181 (2017).

<sup>3</sup>D. P. DiVincenzo, “The Physical Implementation of Quantum Computation,” 48, 771–783 (2000).

<sup>4</sup>A. Chatterjee, P. Stevenson, S. De Franceschi, A. Morello, d. Leon, Nathalie P., and F. Kuemmeth, “Semiconductor qubits in practice,” 3, 157–177 (2021).

<sup>5</sup>T. Ritz, R. Wiltschko, P. J. Hore, C. T. Rodgers, K. Stapput, P. Thalau, C. R. Timmel, and W. Wiltschko, “Magnetic Compass of Birds Is Based on a Molecule with Optimal Directional Sensitivity,” 96, 3451–3457 (2009), 19383488.

<sup>6</sup>P. J. Hore and H. Mouritsen, “The Radical-Pair Mechanism of Magnetoreception,” 45, 299–344 (2016).

<sup>7</sup>K. Schulten and P. G. Wolynes, “Semiclassical description of electron spin motion in radicals including the efect of electron hopping,” 68, 3292–3297 (1978).

<sup>8</sup>D. E. Manolopoulos and P. J. Hore, “An improved semiclassical theory of radical pair recombination reactions,” 139, 124106 (2013).

<sup>9</sup>T. P. Fay, L. P. Lindoy, D. E. Manolopoulos, and P. J. Hore, “How quantum is radical pair magnetoreception?” 221, 77–91 (2020).

<sup>10</sup>L. M. Antill and E. Vatai, “RadicalPy: A Tool for Spin Dynamics Simulations,” 20, 9488–9499 (2024).

<sup>11</sup>T. P. Fay, L. P. Lindoy, and D. E. Manolopoulos, “Spin relaxation in radical pairs from the stochastic SchrÃűdinger equation,” 154, 084121 (2021).

<sup>12</sup>A. M. Lewis, T. P. Fay, and D. E. Manolopoulos, “An eficient quantum mechanical method for radical pair recombination reactions,” 145, 244101 (2016).

<sup>13</sup>R. Haberkorn, “Density matrix description of spin-selective radical pair reactions,” 32, 1491–1493 (1976).

<sup>14</sup>A. G. Redfield, “The Theory of Relaxation Processes\*,” in Advances in Magnetic and Optical Resonance, Advances in Magnetic Resonance, Vol. 1, edited by J. S. Waugh (1965) pp. 1–32.

<sup>15</sup>R. K. Wangsness, “The Dynamical Theory of Nuclear Induction,” 89, 728–739 (1953).

<sup>16</sup>R. H. Keens and D. R. Kattnig, “Monte-Carlo wavefunction approach for the spin dynamics of recombining radicals,” 22, 083064 (2020).

<sup>17</sup>S. R. White, “Density matrix formulation for quantum renormalization groups,” 69, 2863–2866 (1992).

<sup>18</sup>G. Vidal, “Eficient Classical Simulation of Slightly Entangled Quantum Computations,” 91, 147902 (2003).

<sup>19</sup>S. R. White and A. E. Feiguin, “Real-Time Evolution Using the Density Matrix Renormalization Group,” 93, 076401 (2004).

<sup>20</sup>D. Stanek, C. Raas, and G. S. Uhrig, “Dynamics and decoherence in the central spin model in the low-field limit,” 88, 155305 (2013).

<sup>21</sup>J. Haegeman, J. I. Cirac, T. J. Osborne, I. PiÅ¿orn, H. Verschelde, and F. Verstraete, “Time-Dependent Variational Principle for Quantum Lattices,” 107, 070601 (2011).

<sup>22</sup>J. Haegeman, C. Lubich, I. Oseledets, B. Vandereycken, and F. Verstraete, “Unifying time evolution and optimization with matrix product states,” 94, 165116 (2016).

<sup>23</sup>C. Lubich, T. Rohwedder, R. Schneider, and B. Vandereycken, “Dynamical Approximation by Hierarchical Tucker and Tensor-Train Tensors,” 34, 470–494 (2013).

<sup>24</sup>Y. Tanimura, “Numerically exact approach to open quantum dynamics: The hierarchical equations of motion (HEOM),” 153, 020901 (2020).

<sup>25</sup>F. A. Y. N. SchrÃűder and A. W. Chin, “Simulating open quantum dynamics with time-dependent variational matrix product states: Towards microscopic correlation of environment dynamics and reduced system evolution,” 93 (2016), 10.1103/Phys-RevB.93.075105.

<sup>26</sup>A. Schweiger and G. Jeschke, Principles of pulse electron paramagnetic resonance (Oxford university press, 2001).

<sup>27</sup>K. Nemoto, “Generalized coherent states for SU(n) systems,” 33, 3493 (2000).

<sup>28</sup>J. M. Radclife, “Some properties of coherent spin states,” 4, 313 (1971).

<sup>29</sup>B. Giovani, M. Byrdin, M. Ahmad, and K. Brettel, “Lightinduced electron transfer in a cryptochrome blue-light photoreceptor,” 10, 489–490 (2003).

<sup>30</sup>P. MÃĳller, J. Yamamoto, R. Martin, S. Iwai, and K. Brettel, “Discovery and functional analysis of a 4th electron-transferring tryptophan conserved exclusively in animal cryptochromes and (6-4) photolyases,” 51, 15502–15505 (2015).

<sup>31</sup>D. Nohr, B. Paulus, R. Rodriguez, A. Okafuji, R. Bittl, E. Schleicher, and S. Weber, “Determination of RadicalâĂŞRadical Distances in Light-Active Proteins and Their Implication for Biological Magnetoreception,” 56, 8550–8554 (2017).

<sup>32</sup>D. Nohr, S. Franz, R. Rodriguez, B. Paulus, L.-O. Essen, S. Weber, and E. Schleicher, “Extended Electron-Transfer in Animal Cryptochromes Mediated by a Tetrad of Aromatic Amino Acids,” 111, 301–311 (2016), 27463133.

<sup>33</sup>B. D. Zoltowski, Y. Chelliah, A. Wickramaratne, L. Jarocha, N. Karki, W. Xu, H. Mouritsen, P. J. Hore, R. E. Hibbs, C. B. Green, and J. S. Takahashi, “Chemical and structural analysis of a photoactive vertebrate cryptochrome from pigeon,” 116, 19449–19457 (2019).

<sup>34</sup>J. Xu, L. E. Jarocha, T. Zollitsch, M. Konowalczyk, K. B. Henbest, S. Richert, M. J. Golesworthy, J. Schmidt, V. DÃľjean, D. J. C. Sowood, M. Bassetto, J. Luo, J. R. Walton, J. Fleming, Y. Wei, T. L. Pitcher, G. Moise, M. Herrmann, H. Yin, H. Wu, R. BartÃűlke, S. J. KÃďsehagen, S. Horst, G. Dautaj, P. D. F. Murton, A. S. Gehrckens, Y. Chelliah, J. S. Takahashi, K.-W. Koch, S. Weber, I. A. Solovyov, C. Xie, S. R. Mackenzie, C. R. Timmel, H. Mouritsen, and P. J. Hore, “Magnetic sensitivity of cryptochrome 4 from a migratory songbird,” 594, 535–540 (2021).

<sup>35</sup>R. G. Gordon, “On the Rotational Difusion of Molecules,” 44, 1830–1836 (1966).

<sup>36</sup>D. R. Kattnig, J. K. Sowa, I. A. Solov’yov, and P. J. Hore, “Electron spin relaxation can enhance the performance of a cryptochrome-based magnetic compass sensor,” 18, 063007 (2016).

<sup>37</sup>J. Gravell, P. D. F. Murton, T. L. Pitcher, K. B. Henbest, J. Schmidt, M. M. Bufett, G. Moise, A. S. Gehrckens, D. R. Cubbin, A. Åătuhec, L. M. Antill, O. ParÃľ-Labrosse, M. Bassetto, G. Saberamoli, J. Xu, C. Langebrake, M. Liedvogel, E. Schleicher, S. Weber, R. BartÃűlke, H. Mouritsen, P. J. Hore, S. R. Mackenzie, and C. R. Timmel, “Spectroscopic Characterization of Radical Pair Photochemistry in Nonmigratory Avian Cryptochromes: Magnetic Field Efects in GgCry4a,” 147, 24286– 24298 (2025).

<sup>38</sup>F. Neese, “The ORCA program system,” 2, 73–78 (2012).

<sup>39</sup>G. J. PaÅ¿ÄŮra, T. P. Fay, I. A. Solovyov, P. J. Hore, and L. Gerhards, “Spin Dynamics of Radical Pairs Using the Stochastic SchrÃűdinger Equation in MolSpin,” 20, 8412–8421 (2024).

<sup>40</sup>P. L. Benjamin, L. Gerhards, I. A. Solovyov, and P. J. Hore, “Magnetosensitivity of Model FlavinâĂŞTryptophan Radical Pairs in a Dynamic Protein Environment,” 129, 5937–5947 (2025).

<sup>41</sup>A. F. Mello, A. Santini, G. Lami, J. De Nardis, and M. Collura, “Cliford Dressed Time-Dependent Variational Principle,” 134, 150403 (2025).

<sup>42</sup>X. Qian, J. Huang, and M. Qin, “Cliford Circuits Augmented Time-Dependent Variational Principle,” 134, 150404 (2025).

<sup>43</sup>A. I. Shushin, “The efect of the spin exchange interaction on SNP and RYDMR spectra of geminate radical pairs,” 181, 274– 278 (1991).

<sup>44</sup>M. J. Golesworthy, T. Zollitsch, J. Luo, D. Selby, L. E. Jarocha, K. B. Henbest, O. ParÃľ-Labrosse, R. BartÃűlke, J. Schmidt, J. Xu, H. Mouritsen, P. J. Hore, C. R. Timmel, and S. R. Mackenzie, “SingletâĂŞtriplet dephasing in radical pairs in avian cryptochromes leads to time-dependent magnetic field efects,” 159, 105102 (2023).

<sup>45</sup>J. Ren, W. Li, T. Jiang, and Z. Shuai, “A general automatic method for optimal construction of matrix product operators using bipartite graph theory,” 153, 084118 (2020).

<sup>46</sup>F. Verstraete, J. J. GarcÃa-Ripoll, and J. I. Cirac, “Matrix Product Density Operators: Simulation of Finite-Temperature and Dissipative Systems,” 93, 207204 (2004).

<sup>47</sup>G. D. L. Cuevas, N. Schuch, D. PÃľrez-GarcÃa, and J. Ignacio Cirac, “Purifications of multipartite states: Limitations and

constructive methods,” 15, 123021 (2013).

<sup>48</sup>A. H. Werner, D. Jaschke, P. Silvi, M. Kliesch, T. Calarco, J. Eisert, and S. Montangero, “Positive Tensor Network Approach for Simulating Open Quantum Many-Body Systems,” 116, 237201 (2016).

<sup>49</sup>R. Borrelli, “Density matrix dynamics in twin-formulation: An eficient methodology based on tensor-train representation of reduced equations of motion,” 150, 234102 (2019).

<sup>50</sup>C. Lubich, I. V. Oseledets, and B. Vandereycken, “Time Integration of Tensor Trains,” 53, 917–941 (2015).

<sup>51</sup>T. J. Park and J. C. Light, “Unitary quantum time evolution by iterative Lanczos reduction,” 85, 5870–5876 (1986).

<sup>52</sup>C. Hubig, I. P. McCulloch, and U. SchollwÃűck, “Generic construction of eficient matrix product operators,” 95, 035129 (2017).

<sup>53</sup>S. Santabarbara, I. Kuprov, W. V. Fairclough, S. Purton, P. J. Hore, P. Heathcote, and M. C. W. Evans, “Bidirectional Electron Transfer in Photosystem I: Determination of Two Distances between P700+ and A1- in Spin-Correlated Radical Pairs,” 44, 2119–2128 (2005).

<sup>54</sup>K. Maeda, A. J. Robinson, K. B. Henbest, H. J. Hogben, T. Biskup, M. Ahmad, E. Schleicher, S. Weber, C. R. Timmel, and P. J. Hore, “Magnetically sensitive light-induced reactions in cryptochrome are consistent with its proposed role as a magnetoreceptor,” 109, 4774–4779 (2012).

<sup>55</sup>H. G. Hiscock, S. Worster, D. R. Kattnig, C. Steers, Y. Jin, D. E. Manolopoulos, H. Mouritsen, and P. J. Hore, “The quantum needle of the avian magnetic compass,” 113, 4634–4639 (2016).

<sup>56</sup>A. M. Lewis, D. E. Manolopoulos, and P. J. Hore, “Asymmetric recombination and electron spin relaxation in the semiclassical theory of radical pair reactions,” 141, 044111 (2014).

<sup>57</sup>L. P. Lindoy and D. E. Manolopoulos, “Simple and Accurate Method for Central Spin Problems,” 120, 220604 (2018).

<sup>58</sup>J. Bradbury, R. Frostig, P. Hawkins, M. J. Johnson, C. Leary, D. Maclaurin, G. Necula, A. Paszke, J. VanderPlas, S. Wanderman-Milne, and Q. Zhang, “JAX: composable transformations of Python+NumPy programs,” (2018).
