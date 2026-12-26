---
pdf_source: 'meister-2016-physical-limits-magnetogenetics.pdf'
converted_at: '2026-12-24T13:16:30.790125'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 117.91
---



---
> 📄 **Página 1**
---

# Physical limits to magnetogenetics

Markus Meister

Division of Biology and Biological Engineering

California Institute of Technology

Pasadena, CA 91125

meister@caltech.edu

## Abstract

This is an analysis of how magnetic fields affect biological molecules and cells. It was prompted by a series of prominent reports regarding magnetism in biological systems. The first claims to have identified a protein complex that acts like a compass needle to guide magnetic orientation in animals (Qin et al., 2016). Two other articles report magnetic control of membrane conductance by attaching ferritin to an ion channel protein and then tugging the ferritin or heating it with a magnetic field (Stanley et al., 2015; Wheeler et al., 2016). Here I argue that these claims conflict with basic laws of physics. The discrepancies are large: from 5 to 10 log units. If the reported phenomena do in fact occur, they must have causes entirely different from the ones proposed by the authors. The paramagnetic nature of protein complexes is found to seriously limit their utility for engineering magnetically sensitive cells.

## Introduction

There has been renewed interest recently in the effects of magnetic fields on biological cells. On the one hand we have the old puzzle of magnetosensation: How do organisms sense the Earth’s magnetic field for the purpose of navigation? The biophysical basis for this ability is for the most part unresolved. On the other hand lies the promise of “magnetogenetics”: the dream of making neurons and other cells responsive to magnetic fields for the purpose of controlling their activity with ease. The two are closely linked, because uncovering Nature’s method for magnetosensation can point the way to effectively engineering magnetogenetics.

The physical laws by which magnetic fields act on matter are taught to science students in college (Feynman et al., 1963). Obviously those principles impose some constraints on what biological mechanisms are plausible candidates, for both magnetosensation and magnetogenetics. A recent spate of high-profile articles has put forward audacious proposals in this domain without any attempt at such reality checks. My goal here is to offer some calculations as a supplement to those articles, which makes them appear in a rather different light. These arguments should also help in evaluating future hypotheses and in engineering new molecular tools.

## A molecular biocompass?

Generally speaking, magnetic fields interact only weakly with biological matter. The reason magnetic fields are used for whole-body medical imaging, and why they have such appeal for magnetogenetics, is that they penetrate through tissues essentially undisturbed. The other side of this coin is that evolution had to develop rather special mechanisms to sense a magnetic field at all, especially one as weak as the Earth’s field.



---
> 📄 **Página 2**
---

This mechanism is well understood in just one case: that of magnetotactic bacteria (Bazylinski and Frankel, 2004). These organisms are found commonly in ponds, and they prefer to live in the muck at the bottom rather than in open water. When the muck gets stirred up they need to return to the bottom, and they accomplish this by following the magnetic field lines down. For that purpose, the bacterium synthesizes ferrimagnetic crystals of magnetite and arranges them in a chain within the cell. This gives the bacterium a permanent magnetic moment, and allows it to act like a small compass needle. The cell’s long axis aligns with the magnetic field and flagella in the back of the cell propel it along the field lines. It has been suggested that magnetosensation in animals similarly relies on a magnetite mechanism, for example by coupling the movement of a small magnetic crystal to a membrane channel (Kirschvink et al., 2001). A competing proposal for magnetosensation suggests that the magnetic field acts on single molecules in certain biochemical reactions (Ritz et al., 2010). In this so-called “radical pair mechanism” the products of an electron transfer reaction depend on the equilibrium between singlet and triplet states of a reaction intermediate, and this equilibrium can be biased by an applied magnetic field. These two hypotheses and their respective predictions for magnetosensation have been reviewed extensively (Johnsen and Lohmann, 2005; Kirschvink et al., 2010).

On this background, a recent article by Qin et al (2016) introduces a new proposal. As for magnetotactic bacteria, the principle is that of a compass needle that aligns with the magnetic field, but here the needle consists of a single macromolecule. This putative magnetic receptor protein was isolated from the fruit fly and forms a rod-shaped multimeric complex that includes 40 iron atoms. The authors imaged individual complexes by electron microscopy on a sample grid. They claim (1) that each such rod has an intrinsic magnetic moment, and (2) that this moment is large enough to align the rods with the earth’s magnetic field: “about 45% of the isolated rod-like protein particles oriented with their long axis roughly parallel to the geomagnetic field”. We will see that neither claim is plausible based on first principles:

1. The protein complex has a permanent dipole moment. The smallest iron particles known to have a permanent magnetic moment at room temperature are single-domain crystals of magnetite $\mathrm { ( F e _ { 3 } O _ { 4 } ) }$ , about 30 nm in size (Dunlop, 1972). Those contain about 1 million iron atoms, closely packed to produce high exchange interaction, which serves to coordinate their individual magnetic moments (Feynman et al., 1963, Ch 37). The protein complex described by Qin et al (2016) contains only 40 Fe atoms, and those are spread out over a generous 24 nm. There is no known mechanism by which these would form a magnetic domain and thus give the complex a permanent magnetic moment. Despite intense interest in making single-molecule magnets, their blocking temperatures (when the magnetic spins become locked to the molecular axes) are still below 14 degrees Kelvin (Demir et al., 2015). So the amount of iron in this putative molecular compass seems too small by about 5 log units.

2. Individual complexes align with the earth's field. Let us suppose generously that the 40 Fe atoms could in fact conspire – by a magical mechanism unknown to science – to align their individual spins perfectly, and to make a single molecule with a permanent magnetic moment at room temperature. How well would this miniature compass needle align with the earth’s magnetic field? This is a competition between the magnetic force that aligns the particle and thermal forces that randomize its orientation. What is that balance?



---
> 📄 **Página 3**
---

An atom with n unpaired electrons has an effective magnetic moment of

$$
\mu _ { \mathrm { e f f } } = \sqrt { n ( n + 2 ) } \mu _ { \mathrm { B } } \ ,\tag{1}
$$

where <sup>1</sup>

$$
\mu _ { \mathrm { B } } = \mathrm { B o h r ~ m a g n e t o n } = 9 \times 1 0 ^ { - 2 4 } \frac { \mathrm { J } } { \mathrm { T } } \ ,\tag{2}
$$

For iron atoms, n is at most 5, and a complex of 40 aligned Fe atoms would therefore have a magnetic moment of at best

$$
m = 4 0 \times { \sqrt { 5 { \left( 5 + 2 \right) } } } \mu _ { \mathrm { B } } = 2 \times 1 0 ^ { - 2 1 } { \frac { \mathrm { J } } { \mathrm { T } } } .\tag{3}
$$

The interaction energy of that moment with the earth's field (about \$5 0 \mu \mathrm { T } )$ is at most

$$
m B _ { \mathrm { E a r t h } } = 1 \times 1 0 ^ { - 2 5 } { \mathrm { J } } .\tag{4}
$$

Meanwhile the thermal energy per degree of freedom is

$$
k T = 4 \times 1 0 ^ { - 2 1 } \mathrm { J } \ .\tag{5}
$$

The ratio between those is

$$
\frac { m B _ { \mathrm { E a r t h } } } { k T } = 2 \times 1 0 ^ { - 5 } .\tag{6}
$$

That is the degree of alignment one would expect for the protein complex. Instead, the authors claim an alignment of 0.45. Again, this claim exceeds by about 5 log units the prediction from basic physics, even allowing for a magical alignment of the 40 Fe spins. Clearly the reported observations must arise from some entirely different cause, probably unrelated to magnetic fields.

## An ion channel gated by magnetic force?

With the goal of controlling the activity of neurons, Wheeler et al (2016) reported the design of a molecular system intended to couple magnetic fields to ionic current across the cell membrane. Their single-component protein consists of a putative mechano-sensitive cation channel (TRPV4) fused on the intracellular face to two subunits of ferritin. The hope was that “the paramagnetic protein would enable magnetic torque to tug open the channel to depolarize cells”. Indeed, the report includes experimental results from several preparations suggesting that neural activity can be modulated by static magnetic fields.<sup>2</sup> What could be the underlying biophysical mechanism?

Ferritin is a large protein complex with 24 subunits that forms a spherical shell about 12 nm in diameter. Wheeler et al (2016) suppose optimistically that the two subunits of ferritin attached to the channel protein are able to nucleate an entire 24-subunit ferritin complex. The hollow core of this particle can be filled with iron in the form of a ferric hydroxide (Arosio et al., 2009). At room temperature ferritin has no permanent magnetization: it is strictly paramagnetic or superparamagnetic (Papaefthymiou, 2010). Unlike the magnetite particles in magnetotactic bacteria, the iron core of ferritin is too small (\~5 nm) to sustain a permanent dipole moment (blocking temperature \~40 K). Instead the direction of the Fe spins in the core fluctuates thermally. An external magnetic field biases these fluctuations, producing a magnetic moment m proportional to the field B of

<sup>1</sup> In the spirit of order-of-magnitude calculations, I will use single-digit precision for all quantities.

<sup>2</sup> There is a similar claim in Stanley et al (2015), but the evidence is scant and hard to interpret: only 18 of \~2000 cells “responded” (their Supplementary Figure 10).

$$
m = \xi B ,\tag{7}
$$


---
> 📄 **Página 4**
---


where $\xi$ is the magnetizability of a ferritin particle. This quantity can be derived from bulk measurements of ferritin magnetic susceptibility (see Methods) at

$$
\xi = 2 . 4 \times 1 0 ^ { - 2 2 } \frac { \mathrm { ~ J ~ } } { \mathrm { T } ^ { 2 } } .\tag{8}
$$

I will consider four scenarios by which such a ferritin particle might be manipulated with an external magnetic field. In the first, the magnetic field has a gradient, and the particle is pulled in the direction of higher field strength. In the second, the force arises from interactions among neighboring ferritins through their induced magnetic moments. In the third, the magnetic field exerts a torque assuming that the ferritin core is anisotropic, with a preferred axis of magnetization. Finally, the collective pull of many ferritins on the cell membrane may induce a stress that opens stretch-activated channels.

![](IMG/p1_701cfbdb54e0242855f15684a6cbccb350d6c0d42b0b8d1aca23c4561debab7f.jpg)  
Fig. 1: A TRPV4 channel (pink) inserted in the membrane with a ferritin complex (green) attached on the cytoplasmic side, approximately to scale. The magnetic field B induces a moment m in the ferritin core, leading to a force F or a torque N on the ferritin particle, and resulting forces tugging on the channel. See text for details.

1. A magnetic field gradient pulls on ferritin (Fig 1a). Paramagnetic particles experience a force that is proportional to the magnetic field gradient and the induced magnetic moment (Feynman et al., 1963, Ch 35). In the experiments of Wheeler et al (2016) the field strength was \~0.05 T and the field gradient \~6.6 T/m (their Supplementary Figure 2). What is the resulting force on a ferritin particle?

The interaction energy between the moment and the magnetic field is

$$
{ \cal U } = - \frac { 1 } { 2 } m { \cal B } ,\tag{9}
$$


---
> 📄 **Página 5**
---


where the factor of \$1 / 2$ arises because the moment m is in turn induced by the field (Jackson, 1998, Ch 5.16). The force produced by the field gradient is the spatial derivative of that energy, namely

$$
F _ { 1 } = - \frac { d } { d x } U = \xi B \frac { d B } { d x } = 2 \times 1 0 ^ { - 2 2 } \times 0 . 0 5 \times 7 ~ \mathrm { N } = 7 \times 1 0 ^ { - 2 3 } \mathrm { N } .\tag{10}
$$

This would be the force exerted by one ferritin complex on its linkage under the reported experimental conditions.

How does this compare to the force needed to open an ion channel? That has been measured directly for the force-sensitive channels in auditory hair cells (Howard and Hudspeth, 1988), and amounts to about \$2 \times 1 0 ^ { - 1 3 } \mathrm { N }$ . So this mechanism for pulling on ferritin seems at least 9 log units too weak to provide an explanation.

2. Two ferritins pull on each other (Fig 1b). As proposed by Davila et al (Davila et al., 2003), neighboring paramagnetic particles linked to the cell membrane could tug on each other by the interaction between their magnetic moments, rather than by each being drawn into a magnetic field gradient. If the field is oriented parallel to the cell membrane, then nearby ferritins will have induced magnetic moments that are collinear and thus attract each other. If the field is perpendicular to the membrane their magnetic moments will repel (Fig 1b). These dipole-dipole interactions decline very rapidly with distance. For example, in the attractive configuration the force between two dipoles of equal magnetic moment m at distance d is given by

$$
F = \frac { 3 \mu _ { 0 } } { 2 \pi } \frac { m ^ { 2 } } { d ^ { 4 } } ,\tag{11}
$$

where

$$
\mu _ { 0 } = 4 \pi \times 1 0 ^ { - 7 } \frac { \mathrm { ~ N ~ } } { \mathrm { ~ A } ^ { 2 } }\tag{12}
$$

is the vacuum permeability. The strongest interaction will be between two ferritins that are nearly touching, so that $d = 2 R = 1 2$ nm . In that situation one estimates that

$$
F _ { 2 } = \frac { 3 \mu _ { 0 } } { 2 \pi } \frac { \left( \xi B \right) ^ { 2 } } { \left( 2 R \right) ^ { 4 } } = 3 \times 1 0 ^ { - 2 1 } \textrm { N } .\tag{13}
$$

Unfortunately we are again left with an exceedingly tiny force, about 8 log units weaker than the gating force of the hair cell channel.

What if the mechano-sensitive channel used in this study is simply much more sensitive to tiny forces than the channel in auditory hair cells? An absolute limit to sensitivity is given by thermal fluctuations. Whatever molecular linkage the ferritin is pulling on, it needs to provide at least kT of energy to that degree of freedom to make any difference over thermal motions. Because of the steep distance dependence, the force between ferritins drops dramatically if they move just one radius apart. The free energy gained by that motion compared to the thermal energy is approximately

$$
\frac { F _ { 2 } R } { k T } { = } \frac { 3 { \times } 1 0 ^ { - 2 1 } \times 6 { \times } 1 0 ^ { - 9 } } { 4 { \times } 1 0 ^ { - 2 1 } } { = } 4 { \times } 1 0 ^ { - 9 } ,\tag{14}
$$


---
> 📄 **Página 6**
---


again 8 log units too small to have any noticeable effect.

3. The magnetic field exerts a torque on the ferritin (Fig 1c). Although at room temperature ferritin has no permanent magnetic moment, its induced moment may exhibit some anisotropy. In general this means that the iron core is more easily magnetized in the “easy” direction than orthogonal to it. For example, this may result from an asymmetric shape of the core. While the exact value of that anisotropy is unknown, we can generously suppose it to be infinite, so the ferritin particle has magnetizability $\xi$ in one direction and zero in the orthogonal directions. Thus the induced magnetic moment may point at an angle relative to the field (Fig 1c), resulting in a torque on the ferritin particle that could tug on the linkage with the channel protein.

However, the magnitude of such effects is again dwarfed by thermal fluctuations: The interaction energy between the moment and a magnetic field pointing along the easy axis is

$$
U _ { | | } = - \frac { 1 } { 2 } m B = - \frac { 1 } { 2 } \xi B ^ { 2 } = - 3 \times 1 0 ^ { - 2 5 } \mathrm { J }\tag{15}
$$

and zero with the field orthogonal. This free energy difference is about 4 log units smaller than the thermal energy. Following the same logic as for Qin et al’s compass needle, the magnetic field can bias the alignment of the ferritins by only an amount of \$1 0 ^ { - \bar { 4 } }$ . Another way to express this is that any torque exerted by the ferritin on its ion channel linkage will be 10,000 times smaller than the thermal fluctuations in that same degree of freedom.

4. Many ferritins exert a stress that gates mechanoreceptors in the membrane (Fig 1d). Perhaps the magnetic responses are unrelated to the specific linkage between ferritin and a channel protein. Instead one could imagine that a large number of ferritins exert a collective tug on the cell membrane, deforming it and opening some stress-activated channels in the process. The membrane stress required to gate mechanoreceptors has been measured directly by producing a laminar water flow over the surface of a cell: For TRPV4 channels it amounts to \~20 dyne/cm<sup>2</sup> (Soffe et al., 2015); for Piezo1 channels \~50 dyne/cm (Ranade et al., 2014). Suppose now that the membrane is decorated with ferritins attached by some linkage, and instead of viscous flow tugging on the surface one applies a magnetic field gradient to pull on those ferritins with force $F _ { 1 }$ (Eqn 10). The density of ferritins one would need to generate the required membrane stress is

$$
{ \frac { 2 0 ~ { \mathrm { d y n / c m } } ^ { 2 } } { 7 \times 1 0 ^ { - 2 3 } ~ { \mathrm { N } } } } { \mathrm { = } } 3 { \times } 1 0 ^ { 1 0 } { \frac { { \mathrm { f e r r i t i n s } } } { \mu { \mathrm { m } } ^ { 2 } } }\tag{16}
$$

Unfortunately, even if the membrane is close-packed with ferritin spheres, one could fit at most \$1 0 ^ { 4 }$ on a square micron. So this hypothetical mechanism produces membrane stress at least 6 log units too weak to open any channels.



---
> 📄 **Página 7**
---

## An ion channel gated by magnetic heating?

For a different mode of activating membrane channels, Stanley et al (2015) combined the expression of ferritin protein with that of the temperature-sensitive membrane channel TRPV1. The hope was that a high-frequency magnetic field could be used to heat the iron core of ferritin, leading to a local temperature increase sufficient to open the TRPV1 channels, allowing cations to flow into the cell. Stanley et al (2015) compared three different options for interaction between the ion channels in the plasma membrane and the ferritin protein: In one case the ferritin was expressed in the cytoplasm, in another it was targeted to the membrane by a myristoyl tail, and in the third it was tethered directly to the channel protein by a camelid antibody linkage. The direct one-to-one linkage between ferritin and ion channel worked best for generating Ca influx via high-frequency magnetic fields, leading the authors to concluded that “Because temperature decays as the inverse distance from the particle surface, heat transfer is likely to be most efficient for this construct, suggesting that heat transfer from the particle could be limiting the efficiency of the other constructs.” Here I consider whether heat transfer from the ferritin particle is a likely source of thermal activation for the TRPV1 channel at all.

Magnetic heating of nanoparticles is indeed a very active area of research. A sample biomedical application would be to steer the nanoparticles within the body to certain cells, and then kill those selectively by magnetic heating (Babincova et al., 2000). Typical nanoparticles of interest are made of magnetite or maghemite, sometimes doped with other metals, and measure some tens of nanometers in size (Hergt et al., 2006). A typical heating apparatus for small preparations – like in the experiments of Stanley et al (2015) – consists of an electric coil with a few windings, several centimeters in diameter, that carries a large oscillating current. The magnetic fields generated inside the coil are on the order of tens of kA/m at frequencies of several 100 kHz <sup>3</sup>.

Owing to the small size of the nanoparticles, the physics of heating are quite different from the processes in our kitchen. A microwave oven heats water primarily by flipping molecular dipoles in an oscillating electric field. And an induction stove works by inducing electric eddy currents in the pot’s bottom with an oscillating magnetic field. Neither of these electric effects plays any role for nanoparticles. Instead the heat is generated purely by magnetic forces (Hergt et al., 2006). Part of this comes from reorienting the magnetization of the material at high frequency, which is opposed by internal relaxation processes, causing dissipation and heat. For larger nanoparticles, the oscillating magnetic field may also make the particle move, with resulting dissipation from external friction in the surrounding medium. These physical processes have been modeled in great detail, and there is a large experimental literature to determine the heating rates that can be accomplished with different kinds of nanoparticles. A figure of merit is the “specific loss power (SLP)”, namely the heating power that can be generated per unit mass of the magnetic material (see Methods). What sort of heating rate would we expect for the ferritin particles used by Stanley et al (2015)?

<sup>3</sup> The literature sometimes refers misleadingly to heating by “radio waves” or “electromagnetic radiation”. At these frequencies the wavelength of a radio wave is about a kilometer, so of no practical relevance to the experiments. There is no radiation involved in the interaction between the solenoid coil and the nanoparticle.



---
> 📄 **Página 8**
---

Given the ease with which magnetic heating can be measured, the long-standing interest in ferritin for medical engineering (Babincova et al., 2000), and the extensive research on its magnetic properties (Papaefthymiou, 2010), it is surprisingly difficult to find any published evidence for magnetic heating in ferritin. One report on the subject concludes simply that there is none: ferritin shells reconstituted with a magnetite core produced no measurable magnetic heating $( \mathrm { S L P } < 0 . 1 ~ \mathrm { W / g } )$ , whereas doping the iron with varying amounts of cobalt did produce some modest heating rates (Fantechi et al., 2014). Why is native ferritin such a poor heater? Both theory and experiment show that the efficiency of heating magnetic nanoparticles depends strongly on the particle size, and plummets steeply below 10 nm (Fortin et al., 2007; Purushotham and Ramanujan, 2010). Magnetite particles smaller than 8 nm are not considered useful for magnetic hyperthermia (Fantechi et al., 2015). The iron core of ferritin measures only 5-6 nm in diameter. Furthermore, the ferric hydroxide material in native ferritin has much lower magnetic susceptibility than magnetite (\~8-fold, Zborowski et al., 1996). Finally, the large organic shell around the magnetic core may inhibit the motions that would allow for frictional heating.

So, based on the literature, the most likely heating rate for ferritin is zero. Obviously that casts doubt on the claims of Stanley et al (2015) that they activated ion channels through heating ferritin. For the sake of keeping the argument alive, and to evaluate potential future developments, let us instead suppose that ferritin could be engineered to produce a specific heating rate of

$$
P = 3 0 \frac { \mathrm { W } } { \mathrm { g } \mathrm { o f } \mathrm { m e t a l } }\tag{17}
$$

This is the highest value obtained by filling the ferrite shell with cobalt-doped magnetite (Fantechi et al., 2014) and thus a generous estimate of what might be accomplished by future engineering of ferritin complexes inside cells. Assuming this specific heating rate, a single ferritin particle with 2400 iron atoms generates heat at a rate of

$$
Q = 7 \times 1 0 ^ { - 1 8 } \mathrm { W }\tag{18}
$$

This heat flux will produce a temperature gradient in the surrounding medium (Fig 2). As Stanley et al (2015) state, the temperature indeed decays as the inverse distance r from the particle (Feynman et al., 1963, Ch 12), namely

$$
T ( r ) = { \frac { Q } { 4 \pi C } } { \frac { 1 } { r } }\tag{19}
$$

where

$$
C = 0 . 6 1 ~ \frac { \mathrm { ~ W ~ } } { \operatorname* { m } \cdot \mathrm { K } }\tag{20}
$$

is the thermal conductivity of water. Right at the surface of the ferritin sphere the temperature increase is highest, namely

$$
T _ { \mathrm { f e r r i t i n } } = T \left( 6 ~ \mathrm { n m } \right) = 1 . 5 \times 1 0 ^ { - 1 0 } ~ \mathrm { K }\tag{21}
$$


---
> 📄 **Página 9**
---


This is a very tiny increase. Activation of a TRPV1 channel requires about 5 K of increase relative to body temperature (Cao et al., 2013). So the temperature increase expected, even from a futuristic optimized ferritin, is more than 10 orders of magnitude too small. The contention by Stanley et al (2015) – that the proximity of ferritin to the channel allows for effective heating – seems to lack a scientific basis.

![](IMG/p1_cdb148a2cc373baca09d6665411953050a2db42e6f6f8fc416be5904a33b4e35.jpg)  
Fig. 2: The steady-state temperature profile around a heated sphere in an infinite bath varies inversely with the distance from the center of the sphere. The same argument applies to a ferritin sphere heated from its magnetic core (top) and a spherical cell with a large number of heated ferritins on its surface (bottom).

Perhaps the many other ferritins expressed on the same cell, though they are at greater distance, might contribute to heating the local environment. Suppose one can express $N _ { \mathrm { f e r r i t i n s } } = 1 0 { , } 0 0 0$ TRPV1-ferritin complexes on the surface of a spherical cell with $r _ { \mathrm { c e l l } } = 5$ µm radius. That is about 10-fold the natural expression level in sensory neurons. One can treat the heat production of those 10,000 ferritins as distributed evenly over the surface of the cell. Then the temperature gradient outside the cell again follows a 1/r profile (Fig 2). At the surface of the cell the resulting temperature increase will be

$$
T _ { \mathrm { c e l l } } = \frac { Q N _ { \mathrm { f e r r i t i n s } } } { 4 \pi C r _ { \mathrm { c e l l } } } { = } 1 . 7 { \times } 1 0 ^ { - 9 } \ \mathrm { K }\tag{22}
$$

Unfortunately this is still too low by 9 orders of magnitude. So one cannot achieve activation of single neurons this way, which is of course a central goal of genetically expressed activators.

Suppose now that one expresses this number of ferritin-TRPV1 complexes on every neuron in the brain. Would that perhaps be sufficient to heat the entire organ? At that density, the heating rate per unit mass of brain will be

$$
P _ { \mathrm { b r a i n } } = \frac { Q N _ { \mathrm { f e r r i t i n s } } } { \frac { 4 } { 3 } \pi r _ { \mathrm { c e l l } } ^ { 3 } } \frac { 1 } { \rho _ { \mathrm { b r a i n } } } = 1 . 2 \times 1 0 ^ { - 4 } \frac { \mathbf { W } } { \mathbf { g } } \ ,\tag{23}
$$

where $\rho _ { \mathrm { b r a i n } } = 1 . 0 3 ~ \mathrm { g } / \mathrm { c m } ^ { 3 }$ is the specific density. For comparison, the resting metabolic rate of brain tissue is ${ \sim } 1 . 2 { \times } 1 0 ^ { - 2 } \ \mathrm { W } / \mathrm { g }$ , and the resulting heat is carried away and regulated by the processes that keep the organ’s temperature stable. Heating of ferritin throughout the entire brain would therefore contribute only a 1% increase to the heat already being generated from basal



---
> 📄 **Página 10**
---

activity: this will not overwhelm the homothermic regulation mechanisms sufficiently to open TRPV1 channels.

In summary, it seems very unlikely that the effects reported in Stanley et al (2015) have anything to do with heating ferritin. The available evidence says that native ferritin produces no measurable magnetic heating at all. Even if we ignore that and assume a generous heating rate, namely the largest reported using a custom metal alloy for the ferritin core, the resulting effects are too small to matter by astronomical factors of \$1 0 ^ { \overline { { 1 0 } } }$ (single-channel activation) and $\overline { { 1 0 ^ { 9 } } }$ (for single-neuron activation).

## Discussion

The calculations presented here evaluate the mechanisms that might underlie recent observations on a molecular compass (Qin et al., 2016) and neural activation with static magnetic fields (Wheeler et al., 2016) or high-frequency magnetic fields (Stanley et al., 2015). By all accounts, none of the biophysical schemes proposed in these articles is even remotely plausible, and a few additional proposals were eliminated along the way. The forces or torques or temperatures they produce are too small by many orders of magnitude for the desired effects on molecular orientation or on membrane channels. If the phenomena occurred as described, they must rely on some entirely different mechanism. Barring dramatic new discoveries about the structure of biological matter, the proposed routes to magnetogenetics, based on either pulling or heating a ferritin/channel complex with magnetic fields, have no chance of success.

One does have to ask why none of these reports attempted a back-of-the-envelope estimate to bolster their scientific claims. Neither, it seems, did the reviewers perform such a calculation, nor the authors of three pieces that heralded the new achievements (Leibiger and Berggren, 2015; Lewis, 2016; Lohmann, 2016). Why is it important to do so? First of all, claims that violate the known laws of physics often turn out to be wrong (Maddox et al., 1988). There is, of course, always a small chance of discovering new physics, but only if one understands what the old physics predicts and recognizes the discrepancy. For example, if Qin and colleagues really discovered a room-temperature molecular magnet – with a permanent magnetic moment 100,000-fold larger than the sum of all its iron spins – they will undoubtedly earn a Nobel Prize, followed by financial bliss from the application of those molecular magnets to data storage technology.

More importantly though, calculations are most useful when done ahead of time, to guide the design of experiments. For example, Stanley et al (2015) and Wheeler et al (2016) evoke an image in which the magnetic field pulls on the ferritin particles. This is possible only if the magnetic field has a strong gradient (Fig 1a, Eqn 10). None of their experiments on animals were designed to produce a strong gradient, nor do the articles report what it was. It is in fact possible to pull on cells that express lots of ferritin, and this has been exploited for magnetic separation (Owen and Lindsay, 1983). It requires very high magnetic fields, and separation columns with a meshwork of fine steel fibers that produce strong gradients on a microscopic scale. Inserting such a wire mesh into the brain would of course negate the goal of non-invasive control.

Two other hypothetical mechanisms for the ferritin effects require a strong field but no gradient. This would be of great experimental value, because a homogeneous magnetic field could then deliver the same control signal throughout an extended volume, like the brain of a mouse. Among these, the dipole interaction between ferritins (Fig 1b, Eqn 14) offers little hope. Even with a 100-fold larger field (5 T), these forces are still 4 log units too small to open a channel. That field strength represents a practical limit: Small movements of the animal, or switching of the field, will cause inductive eddy currents that activate the brain non-specifically, a phenomenon experienced also by MRI subjects (Schenck et al., 1992).



---
> 📄 **Página 11**
---

On the other hand, exploiting anisotropy of the ferritin particle (Fig 1c, Eqn 15) may be within range of utility. A 100-fold larger field could produce torque comparable with the thermal energy, which when applied to thousands of channels might have a noticeable effect on membrane currents. To enhance the shape anisotropy of the magnetic particles, perhaps one could engineer the ferritin shell into an elongated shape. More fundamentally, it is clear that the weak effects computed here are a consequence of ferritin’s paramagnetism. A particle with a permanent magnetic moment, such as the magnetosomes made by bacteria (Bazylinski and Frankel, 2004), could exert much larger forces, torques, and temperatures (Hergt et al., 2006), and may offer a physically realistic route to magnetogenetics.

With an eye towards such future developments, it is unfortunate that these three pseudoinventions were published, especially in high-glamour journals, because that discourages further innovation. Now that the prize for magnetogenetics has seemingly been claimed, what motivates a young scientist to focus on solving the problem for real? There is an important function here for post-publication peer review, to make up for pre-publication failures and to reopen the claimed intellectual space for future pioneers.

## Methods



---
> 📄 **Página 12**
---

## Magnetizability of native ferritin

Central to the arguments about magnetogenetics is the proportionality factor $\xi$ between the magnetic moment m of a single ferritin molecule and the magnetic field B ,

$$
m = \xi B .\tag{24}
$$

Experimental measurements are usually performed on bulk samples of ferritin and report the magnetic susceptibility $\chi$ , defined by

$$
M = \chi H = \chi B / \mu _ { 0 } ,\tag{25}
$$

where M is the magnetization of the material, namely the magnetic moment per unit volume, and

$$
\mu _ { 0 } = 4 \pi \times 1 0 ^ { - 7 } \frac { \mathrm { \Delta N } } { \mathrm { \Delta A } ^ { 2 } }\tag{26}
$$

is the vacuum permeability. Therefore

$$
\xi = \frac { \chi } { \rho \mu _ { 0 } } ,\tag{27}
$$

where $\rho$ is the number of ferritin particles per unit volume. In practice, we will see that the reported measurements of magnetization are more often normalized by the iron content of the sample or by the mass, rather than by volume. Then the choice of $\rho$ must be adjusted accordingly.

• Michaelis et al (1943) report the susceptibility $\chi _ { \mathrm { F e } }$ of ferritin at \$5 . 9 \times 1 0 ^ { - 3 }$ CGS units per mole of iron in the preparation. Therefore we must divide by the number of ferritins per mole of iron, $\rho _ { \mathrm { F e } }$ . The authors report iron loading of maximally 23% w/w, which amounts to 2400 Fe atoms per ferritin, and so

$$
\rho _ { \mathrm { F e } } = { \frac { N _ { \mathrm { A } } } { 2 4 0 0 } } ,\tag{28}
$$

where $N _ { \mathrm { A } }$ is Avogadro’s number. Furthermore, note that one CGS unit of molar susceptibility is equivalent to \$4 \pi \times 1 0 ^ { - 6 }$ SI units. Therefore the magnetizability of one ferritin is

$$
\xi _ { \mathrm { M i c } } = { \frac { \chi _ { \mathrm { F e } } } { \rho _ { \mathrm { F e } } \mu _ { 0 } } } = { \frac { 2 4 0 0 \times 5 . 9 \times 1 0 ^ { - 3 } \times 4 \pi \times 1 0 ^ { - 6 } } { 6 . 0 2 \times 1 0 ^ { 2 3 } \times 4 \pi \times 1 0 ^ { - 7 } } } { \frac { \mathrm { J } } { \mathrm { T } ^ { 2 } } } = 2 . 3 5 \times 1 0 ^ { - 2 2 } { \frac { \mathrm { J } } { \mathrm { T } ^ { 2 } } } .\tag{29}
$$

As a sanity check for all the conversions, we can use the authors’ statement that the susceptibility followed the Curie Law with an equivalent moment per iron atom of

$$
\mu _ { \mathrm { e f f } } = 3 . 7 8 ~ \mu _ { \mathrm { B } } .\tag{30}
$$



---
> 📄 **Página 13**
---



---
> 📄 **Página 14** *(aprox)*
---

From this one derives

$$
\xi _ { \mathrm { M i c } } = { \frac { N \mu _ { \mathrm { e f f } } ^ { 2 } } { 3 k T } } = { \frac { 2 4 0 0 \times \left( 3 . 7 8 \times 9 . 2 7 \times 1 0 ^ { - 2 4 } \right) ^ { 2 } } { 3 \times 4 . 1 1 \times 1 0 ^ { - 2 1 } } } { \frac { \mathrm { J } } { \mathrm { T ^ { 2 } } } } = 2 . 3 7 \times 1 0 ^ { - 2 2 } { \frac { \mathrm { J } } { \mathrm { T ^ { 2 } } } }\tag{31}
$$

in close agreement with Eqn 23.

• Schoffa et al (1965) again report the susceptibility $\chi _ { \mathrm { F e } }$ referred to the iron content with a value of \$6 . 0 5 \times 1 0 ^ { - 3 }$ CGS units per mole of iron. Assuming again an iron loading of 2400 Fe per ferritin, this results in

$$
\xi _ { \mathrm { S c h } } = 2 . 4 1 \times 1 0 ^ { - 2 2 } \frac { \mathrm { ~ J ~ } } { \mathrm { T } ^ { 2 } } .\tag{32}
$$

• Jandacka et al (2015) report a susceptibility per unit mass $\chi _ { \mathrm { m a s s } }$ in SI units of \$2 . 5 \times 1 0 ^ { - 4 } \mathrm { A m } ^ { 2 } / \mathrm { g T }$ . Therefore we must divide by the number of ferritins per unit mass, $\rho _ { \mathrm { m a s s } }$ At 2400 Fe per particle, one ferritin weighs \~580 kD, so that

$$
\rho _ { \mathrm { m a s s } } = \frac { N _ { \mathrm { A } } } { 5 . 8 \times 1 0 ^ { 5 } \ \mathrm { g } } ,\tag{33}
$$

and

$$
\xi _ { \mathrm { J a n } } = { \frac { \chi _ { \mathrm { m a s s } } } { \rho _ { \mathrm { m a s s } } \mu _ { 0 } } } = { \frac { 2 . 5 \times 1 0 ^ { - 4 } \times 5 . 8 \times 1 0 ^ { 5 } } { 6 . 0 2 \times 1 0 ^ { 2 3 } } } { \frac { \mathrm { J } } { \mathrm { T ^ { 2 } } } } = 2 . 4 1 \times 1 0 ^ { - 2 2 } { \frac { \mathrm { J } } { \mathrm { T ^ { 2 } } } } .\tag{34}
$$

Given that these three measurements span the better part of a century using three different instruments, the agreement is remarkable. I will use the value

$$
\xi = 2 . 4 \times 1 0 ^ { - 2 2 } \frac { \mathrm { ~ J ~ } } { \mathrm { T } ^ { 2 } } .\tag{35}
$$

## Magnetic heating of nanoparticles

Table 1 summarizes some published measurements on magnetic heating of small nanoparticles with diameter below 10 nm. The loss power per unit mass (SLP) depends on the apparatus used for heating, in particular the SLP varies proportionally to the frequency of the alternating magnetic field, and to the square of the field strength (Hergt et al., 2004). The table therefore corrects all the SLP numbers to the conditions used by Stanley et al (2015): field strength $H = B / \mu _ { 0 } = 2 5 . 5 \mathrm { k A / m }$ and frequency $f = 4 6 5 ~ \mathrm { { k H z } }$

<table><tr><td rowspan=1 colspan=1>Reference</td><td rowspan=1 colspan=1>Material</td><td rowspan=1 colspan=1>d[nm]</td><td rowspan=1 colspan=1>H[kA/m]</td><td rowspan=1 colspan=1>f[kHz]</td><td rowspan=1 colspan=1>SLP[W/g]</td><td rowspan=1 colspan=1>SLP corr[W/g]</td><td rowspan=1 colspan=1>Notes</td></tr><tr><td rowspan=1 colspan=1>Fortin et al(2006)</td><td rowspan=1 colspan=1> $\underline { { \mathsf { F e } _ { 2 } \mathsf { O } _ { 3 } } }$ </td><td rowspan=1 colspan=1>5.3</td><td rowspan=1 colspan=1>24.8</td><td rowspan=1 colspan=1>700</td><td rowspan=1 colspan=1>4</td><td rowspan=1 colspan=1>2.8</td><td rowspan=1 colspan=1></td></tr><tr><td rowspan=1 colspan=1>Fortin et al(2006)</td><td rowspan=1 colspan=1> $\underline { { \mathsf { F e } _ { 2 } \mathsf { O } _ { 3 } } }$ </td><td rowspan=1 colspan=1>6.7</td><td rowspan=1 colspan=1>24.8</td><td rowspan=1 colspan=1>700</td><td rowspan=1 colspan=1>14</td><td rowspan=1 colspan=1>10</td><td rowspan=1 colspan=1></td></tr><tr><td rowspan=1 colspan=1>Fortin et al(2006)</td><td rowspan=1 colspan=1> $\underline { { \mathsf { F e } _ { 2 } \mathsf { O } _ { 3 } } }$ </td><td rowspan=1 colspan=1>8</td><td rowspan=1 colspan=1>24.8</td><td rowspan=1 colspan=1>700</td><td rowspan=1 colspan=1>37</td><td rowspan=1 colspan=1>26</td><td rowspan=1 colspan=1></td></tr><tr><td rowspan=1 colspan=1>Fantechi etal (2015)</td><td rowspan=1 colspan=1> $\underline { { \mathsf { F e } _ { 3 } \mathsf { O } _ { 4 } } }$ </td><td rowspan=1 colspan=1>8</td><td rowspan=1 colspan=1>12</td><td rowspan=1 colspan=1>183</td><td rowspan=1 colspan=1>6.5</td><td rowspan=1 colspan=1>75</td><td rowspan=1 colspan=1></td></tr><tr><td rowspan=1 colspan=1>Hergt et al(2004)</td><td rowspan=1 colspan=1> $\underline { { \mathsf { F e } _ { 2 } \mathsf { O } _ { 3 } } }$ </td><td rowspan=1 colspan=1>7</td><td rowspan=1 colspan=1>15</td><td rowspan=1 colspan=1>410</td><td rowspan=1 colspan=1>15</td><td rowspan=1 colspan=1>49</td><td rowspan=1 colspan=1></td></tr><tr><td rowspan=1 colspan=1>Fantechi etal (2014)</td><td rowspan=1 colspan=1> $\mathsf { f e r r i t i n \mathsf { w i t h } F e _ { 3 } O _ { 4 } }$ </td><td rowspan=1 colspan=1>6</td><td rowspan=1 colspan=1>12.4</td><td rowspan=1 colspan=1>183</td><td rowspan=1 colspan=1>&lt;0.01</td><td rowspan=1 colspan=1>&lt;0.1</td><td rowspan=1 colspan=1>per mass of only the metal ions</td></tr><tr><td rowspan=1 colspan=1>Fantechi etal (2014)</td><td rowspan=1 colspan=1>ferritin with $\mathsf { C o } _ { 0 . 1 5 } \mathsf { F e } _ { 2 . 8 5 } \mathsf { O } _ { 4 }$ </td><td rowspan=1 colspan=1>6.8</td><td rowspan=1 colspan=1>12.4</td><td rowspan=1 colspan=1>183</td><td rowspan=1 colspan=1>2.81</td><td rowspan=1 colspan=1>30</td><td rowspan=1 colspan=1>per mass of only the metal ions</td></tr></table>

Table 1: Published measurements of specific loss power (SLP) for various magnetic particles of diameter $d ,$ taken at a magnetic field strength H and frequency f. The values in the column “SLP corr” are corrected for the field and frequency used by Stanley et al (2015).



---
> 📄 **Página 15**
---



---
> 📄 **Página 16** *(aprox)*
---

## References

Arosio, P., Ingrassia, R., and Cavadini, P. (2009). Ferritins: a family of molecules for iron storage, antioxidation and more. Biochim Biophys Acta 1790, 589-599.

Babincova, M., Leszczynska, D., Sourivong, P., and Babinec, P. (2000). Selective treatment of neoplastic cells using ferritin-mediated electromagnetic hyperthermia. Medical Hypotheses 54, 177-179.

Bazylinski, D. A., and Frankel, R. B. (2004). Magnetosome formation in prokaryotes. Nat Rev Microbiol 2, 217-230.

Cao, E., Cordero-Morales, J. F., Liu, B., Qin, F., and Julius, D. (2013). TRPV1 channels are intrinsically heat sensitive and negatively regulated by phosphoinositide lipids. Neuron 77, 667-679.

Davila, A. F., Fleissner, G., Winklhofer, M., and Petersen, N. (2003). A new model for a magnetoreceptor in homing pigeons based on interacting clusters of superparamagnetic magnetite. Physics and Chemistry of the Earth 28, 647-652.

Demir, S., Jeon, I.-R., Long, J., R., and Harris, T. D. (2015). Radical ligand-containing singlemolecule magnets. Coordination Chemistry Reviews 289, 149-176.

Dunlop, D. J. (1972). Magnetite: Behavior near the Single-Domain Threshold. Science 176, 41- 43.

Fantechi, E., Innocenti, C., Zanardelli, M., Fittipaldi, M., Falvo, E., Carbo, M., Shullani, V., Di Cesare Mannelli, L., Ghelardini, C., Ferretti, A. M., Ponti, A., Sangregorio, C., and Ceci, P. (2014). A smart platform for hyperthermia application in cancer treatment: cobalt-doped ferrite nanoparticles mineralized in human ferritin cages. ACS Nano 8, 4705-4719.

Fantechi, E., Innocenti, C., Albino, M., Lottini, E., and Sangregorio, C. (2015). Influence of cobalt doping on the hyperthermic efficiency of magnetite nanoparticles. Journal of Magnetism and Magnetic Materials 380, 365-371.

Feynman, R. P., Leighton, R. B., and Sands, M. L. (1963). The Feynman Lectures on Physics, Vol. 2 (Addison-Wesley). http://www.feynmanlectures.info/.

Fortin, J.-P., Wilhelm, C., Servais, J., Menager, C., Bacri, J.-C., and Gazeau, F. (2007). Sizesorted anionic iron oxide nanomagnets as colloidal mediators for magnetic hyperthermia. J Am Chem Soc 129, 2628-2635.

Hergt, R., Hiergeist, R., Zeisberger, M., Glockl, G., Weitschies, W., Ramirez, P., Hilger, I., and Kaiser, W. A. (2004). Enhancement of AC-losses of magnetic nanoparticles for heating applications. Journal of Magnetism and Magnetic Materials 280, 358-368.

Hergt, R., Dutz, S., Mueller, R., and Zeisberger, M. (2006). Magnetic particle hyperthermia: nanoparticle magnetism and materials development for cancer therapy. Journal of Physics-Condensed Matter 18, S2919-S2934.

Howard, J., and Hudspeth, A. J. (1988). Compliance of the hair bundle associated with gating of mechanoelectrical transduction channels in the bullfrog's saccular hair cell. Neuron 1, 189- 199.

Jackson, J. D. (1998). Classical Electrodynamics, Chapter 5.16 (Hoboken, NJ: Wiley).

Jandacka, P., Burda, H., and Pistora, J. (2015). Magnetically induced behaviour of ferritin corpuscles in avian ears: can cuticulosomes function as magnetosomes? J R Soc Interface 12, 20141087.

Johnsen, S., and Lohmann, K. J. (2005). The physics and neurobiology of magnetoreception. Nat Rev Neurosci 6, 703-712.

Kirschvink, J. L., Walker, M. M., and Diebel, C. E. (2001). Magnetite-based magnetoreception. Curr Opin Neurobiol 11, 462-467.

Kirschvink, J. L., Winklhofer, M., and Walker, M. M. (2010). Biophysics of magnetic orientation: strengthening the interface between theory and experimental design. J R Soc Interface 7 Suppl 2, S179-91.

Leibiger, I. B., and Berggren, P. O. (2015). Regulation of glucose homeostasis using radiogenetics and magnetogenetics in mice. Nat Med 21, 14-16.

Lewis, S. (2016). Techniques: Magnetic manipulation. Nat Rev Neurosci 17, 262-263.

Lohmann, K. J. (2016). Protein complexes: A candidate magnetoreceptor. Nat Mater 15, 136- 138.

Maddox, J., Randi, J., and Stewart, W. W. (1988). "High-dilution" experiments a delusion. Nature 334, 287-291.

Michaelis, L., Coryell, C. D., and Granick, S. (1943). Ferritin III. The magnetic properties of ferritin and some other colloidal ferric compounds. J Biol Chem 148, 463-480.

Owen, C. S., and Lindsay, J. G. (1983). Ferritin as a label for high-gradient magnetic separation. Biophys J 42, 145-150.

Papaefthymiou, G., C. (2010). The Mössbauer and magnetic properties of ferritin cores. Biochim Biophys Acta 1800, 886-897.

Purushotham, S., and Ramanujan, R. V. (2010). Modeling the performance of magnetic nanoparticles in multimodal cancer therapy. Journal of Applied Physics 107, 114701.

Qin, S., Yin, H., Yang, C., Dou, Y., Liu, Z., Zhang, P., Yu, H., Huang, Y., Feng, J., Hao, J., Hao, J., Deng, L., Yan, X., Dong, X., Zhao, Z., Jiang, T., Wang, H. W., Luo, S. J., and Xie, C. (2016). A magnetic protein biocompass. Nat Mater 15, 217-226.

Ranade, S. S., Qiu, Z., Woo, S. H., Hur, S. S., Murthy, S. E., Cahalan, S. M., Xu, J., Mathur, J., Bandell, M., Coste, B., Li, Y. S., Chien, S., and Patapoutian, A. (2014). Piezo1, a mechanically activated ion channel, is required for vascular development in mice. Proc Natl Acad Sci U S A 111, 10347-10352.

Ritz, T., Ahmad, M., Mouritsen, H., Wiltschko, R., and Wiltschko, W. (2010). Photoreceptorbased magnetoreception: optimal design of receptor molecules, cells, and neuronal processing. J R Soc Interface 7 Suppl 2, S135-46.

Schenck, J. F., Dumoulin, C. L., Redington, R. W., Kressel, H. Y., Elliott, R. T., and McDougall, I. L. (1992). Human exposure to 4.0-Tesla magnetic fields in a whole-body scanner. Med Phys 19, 1089-1098.

Schoffa, G. (1965). Der Antiferromagnetismus des Ferritins bei Messungen der magnetischen Suszeptibilitat im Temperaturbereich von 4,2 bis 300 degrees K. Zeitschrift für Naturforschung B 20, 167-172.

Soffe, R., Baratchi, S., Tang, S. Y., Nasabi, M., McIntyre, P., Mitchell, A., and Khoshmanesh, K. (2015). Analysing calcium signalling of cells under high shear flows using discontinuous dielectrophoresis. Sci Rep 5, 11973.

Stanley, S. A., Sauer, J., Kane, R. S., Dordick, J. S., and Friedman, J. M. (2015). Remote regulation of glucose homeostasis in mice using genetically encoded nanoparticles. Nat Med 21, 92-98.

Wheeler, M. A., Smith, C. J., Ottolini, M., Barker, B. S., Purohit, A. M., Grippo, R. M., Gaykema, R. P., Spano, A. J., Beenhakker, M. P., Kucenas, S., Patel, M. K., Deppmann, C. D., and Guler, A. D. (2016). Genetically targeted magnetic control of the nervous system. Nat Neurosci 19, 756-761.

Zborowski, M., Fuh, C. B., Green, R., Baldwin, N. J., Reddy, S., Douglas, T., Mann, S., and Chalmers, J. J. (1996). Immunomagnetic isolation of magnetoferritin-labeled cells in a modified ferrograph. Cytometry 24, 251-259.



---
> 📄 **Página 17**
---

Acknowledgements: The author thanks Bill Bialek, Justin Bois, Stephen J. Royle, and an anonymous contributor on PubPeer for helpful comments on an earlier version.

Competing interests: No competing interests were disclosed.

Grant information: The author declared that no grants were involved in supporting this work.
