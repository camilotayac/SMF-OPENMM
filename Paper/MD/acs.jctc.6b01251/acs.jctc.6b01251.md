---
pdf_source: 'acs.jctc.6b01251.pdf'
converted_at: '2026-12-23T16:50:48.707287'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 199.89
---



---
> 📄 **Página 1**
---

# 

---
> 📄 **Página 2**
---

Computing the Diamagnetic Susceptibility and Diamagnetic Anisotropy of Membrane Proteins from Structural Subunits

Mahnoush Babaei, Isaac C Jones, Kaushik Dayal, and Meagan S Mauter J. Chem. Theory Comput., Just Accepted Manuscript • DOI: 10.1021/acs.jctc.6b01251 $\bullet$ Publication Date (Web): 18 Apr 2017 Downloaded from http://pubs.acs.org on April 23, 2017

# Just Accepted

“Just Accepted” manuscripts have been peer-reviewed and accepted for publication. They are posted online prior to technical editing, formatting for publication and author proofing. The American Chemical Society provides “Just Accepted” as a free service to the research community to expedite the dissemination of scientific material as soon as possible after acceptance. “Just Accepted” manuscripts appear in full in PDF format accompanied by an HTML abstract. “Just Accepted” manuscripts have been fully peer reviewed, but should not be considered the official version of record. They are accessible to all readers and citable by the Digital Object Identifier $( \mathsf { D O } | \mathbb { R } )$ . “Just Accepted” is an optional service offered to authors. Therefore, the “Just Accepted” Web site may not include all articles that will be published in the journal. After a manuscript is technically edited and formatted, it will be removed from the “Just Accepted” Web site and published as an ASAP article. Note that technical editing may introduce minor changes to the manuscript text and/or graphics which could affect content, and all legal disclaimers and ethical guidelines that apply to the journal pertain. ACS cannot be held responsible for errors or consequences arising from the use of information contained in these “Just Accepted” manuscripts.

# Computing the Diamagnetic Susceptibility and Diamagnetic Anisotropy of Membrane Proteins from Structural Subunits

Mahnoush Babaei,1 Isaac C. Jones, 1 Kaushik Dayal, 1 and Meagan S. Mauter,1,2\*

Author Affiliations:

1 Department of Civil and Environmental Engineering, Carnegie Mellon University, 5000 Forbes Ave., Pittsburgh PA 15213.   
2 Department of Engineering and Public Policy, Carnegie Mellon University, 5000 Forbes Ave., Pittsburgh PA 15213.   
\*Author to Whom Correspondence Should Be Addressed   
e-mail: mauter@cmu.edu   
phone: (412) 268-5688   
Keywords: membrane protein, magnetic susceptibility, diamagnetic anisotropy, magnetic energy



---
> 📄 **Página 3**
---

# Abstract

The behavior of large, complex molecules in the presence of magnetic fields is experimentally challenging to measure and computationally intensive to predict. This work proposes a novel, mixed-methods approach for efficiently computing the principal magnetic susceptibility and diamagnetic anisotropy of membrane proteins. The hierarchical primary (amino acid), secondary (alpha helical and beta sheet), and tertiary (alpha helix and beta barrel) structure of transmembrane proteins enables analysis of a complex molecule using discrete subunits of varying size and resolution. The proposed method converts the magnetic susceptibility tensor for all protein subunits to a unit coordinate system and sums them to build the magnetic susceptibility tensor for the membrane protein. Using this approach, we calculate the diamagnetic anisotropy for all transmembrane proteins of known structure and investigate effect of different subunit resolution on the resulting predictions of diamagnetic anisotropy. We demonstrate that amino acid residues with aromatic side groups exhibit higher diamagnetic anisotropies. On average, high percentages of aromatic amino acid subunits, a beta barrel tertiary structure, and a small volume are correlated with high volumetric diamagnetic anisotropy. Finally, we demonstrate that accounting for the spatial position of the residues with respect to one-another is critical to accurately computing the magnetic properties of the complex protein molecule.



---
> 📄 **Página 4**
---

# Introduction

Membrane proteins (MPs) provide highly specialized sensing, transport, and catalytic processes that facilitate cellular communication with the external environment. Recent progress in 2D MP crystallization has facilitated their structural characterization and incorporation into engineered devices.1–4 Expanding the quality, efficiency, and scalability of techniques for 2D MP crystallization will further facilitate their application as responsive elements in functional devices.5–12

A promising route toward manipulating the crystallization process is to apply an external magnetic field during MP self-assembly.13 This technique was used in crystallization of Aquaporin-0 (Aqp0), a water pore expressed in the fiber cells of the mammalian lens, and Outer membrane protein F (OmpF), a porin expressed in *Escherichia coli* that allows for the passive diffusion of hydrophilic small molecules. We observed significant improvements in both short- and long- range order for both proteins, though the effect was stronger for the OmpF than for Aqp0. The difference is attributed to the higher diamagnetic anisotropy (DA) of OmpF protein.

Unfortunately, the absence of a rigorous method for determining the DA of complex molecules has made it difficult to assess the generalizability of this technique. A robust method for rapidly assessing the DA of structurally diverse MPs would provide mechanistic insight into the relationship with protein structure and experimental insight into the magnetic field strength necessary to facilitate crystallization across a diverse set of MPs. It would also aid determination of orientation restraints in protein nuclear magnetic resonance experiments.14



---
> 📄 **Página 5**
---

Existing methods for determining the magnetic properties of complex molecules, like MPs, include both experimental and computational approaches. Force based methods were the first experimental approaches for measuring the magnetic properties of materials. The Gouy method,15 and its correlaries,16,17 estimate the volumetric diamagnetic susceptibility (DS) of materials by relating DS to the change in the mass of the sample upon application of a magnetic field. The Faraday method18 has an arrangement similar to Gouy balance, but allows for smaller samples sizes. Here, the sample is placed in an inhomogeneous magnetic field and the mass susceptibility of the sample is determined by monitoring the change in force exerted on the sample upon application of the magnetic field. Finally, for large isotropic single crystals, the Krishnan’s critical torque method19 relates crystal’s response to torsion in the presence of a magnetic field to the molar anisotropy in the horizontal plane of the suspended crystal. A clear limitation of this method is its application to materials that do not readily form single crystals of considerable size.

Additional experimental approaches for measuring the DS and DA of samples include induction methods using supraconducting quantum interference devices,20–23 SQUID, to measure magnetic flux quanta as the sample passes through the detector coil or nuclear magnetic resonance (NMR)24,25 methods to measure the differences in chemical shift between a sample and a reference in sample tubes of different shape factors. In short, experimental techniques are capable of directly measuring the DA and DS of materials19,26,27, but these methods are labor intensive, can be error prone, and are often experimentally limited by the properties of the sample, the purity of the sample, or the bulk nature of the measurements.28



---
> 📄 **Página 6**
---

Computational techniques, on the other hand, are capable of screening the magnetic properties of molecules with well characterized chemical sequences. Most computational techniques use ab initio methods to estimate DS of simple molecules by applying molecular orbital theory29,30 or valence electron wave functions31–34 at the atomic35–37 or bond38,39 levels. Each of these methods estimates the interactions between atoms and their electrons in the magnetic field by adopting different approaches such as HartreeFock approximation method40,41 for solving the Schrodinger equation. The computational intensity of these approaches have primarily limited their application to structural moieties or small compounds.42–44 For larger or more complex molecular structures, these techniques are complimented by a set of semi-empirical methods, such as Kader’s method45, that weight and sum the DS of atoms or structural moieties. These methods do not incorporate information about the relative position of atoms and bonds within the molecule, and are therefore expected to perform poorly for large, highly ordered molecules, including many MPs.

Another approach is to use coupled quantum equations to provide computational estimates of NMR chemical shifts and DS for complex chemical structures.46–48 A range of computational methods are employed, including ab initio approaches such as HartreeFock and density functional theory; gauge-independent atomic orbital $\left( \mathrm { G I A O } \right) ^ { 4 9 - 5 4 }$ and individual gauge for localized orbital (IGLO) approaches48,55, and gradient or analytical derivative methods.51 Initially these computational methods were limited to small molecules, but current approaches have been adapted for biomolecules56–58 and other large molecules.59–63



---
> 📄 **Página 7**
---

A critical shortcoming of computational NMR methods is the challenge of estimating the molecular DA. Though recent work on molecular rings and small linear structures use magnetically induced current density functions to provide insight into electron mobility, chemical shifts, and DA,58,64–66 these functions are currently limited in application to a small set of molecular structures. In short, we lack a robust technique for rapidly estimating the DA of complex molecules with potentially high degrees of internal order, such as protein systems.56,59

Few of these experimental or computational techniques for estimating DS and DA have been applied to MP systems.56,59 Experimental measurements of protein DS and DA have been widely performed on proteins that crystallize in three dimensions, but the difficulty of crystallizing in 2D has stymied similar measurements on MPs.67–70 Ab initio techniques have been applied to estimate the DS and DA of peptide bonds,71,72 but their computational intensity limits their study of entire proteins. Finally, the few papers that empirically estimate the DA of the proteins neglect information about the relative position of protein subunits, instead assuming that all amino acids in the protein sequence are parallel.71

As a result of these gaps in the research, there is little understanding of how primary, secondary, or tertiary structure influences MP DA. Clarifying this relationship in an empirical study would better inform the level of structural resolution necessary when computationally estimating the protein’s DA.

This paper presents a mixed-methods approach for calculating the DS and DA of MPs. Using experimentally and computationally derived estimates of the DS of structural subunits from the published literature, we compute the magnetic properties of MPs at the primary, secondary, and tertiary structure levels. We then apply these estimates to investigate the value of information associated with estimating DA using amino acid subunits, and to calculate the magnetic energy, relative to thermal energy $k T .$ , required to align MPs in a magnetic field. While this paper develops this technique using MPs, it is broadly applicable for other large molecules, including globular, fibrous, and disordered proteins, where the exact positions of atoms and the magnetic properties of their subunits are known.

# Theory



---
> 📄 **Página 8**
---

Magnetization occurs whenever a magnetic field is imposed on a substance other than a vacuum. Depending on the atomic composition, the substance will exhibit either a diamagnetic or a paramagnetic response. In presence of an applied magnetic field of magnitude $H$ , the magnetic induction, $B$ , is given by Equation 1.

$$
B = H { + } 4 { \pi } M
$$

The magnetic induction, also known as the magnetic flux density, is the cumulative effect of both applied magnetic field and the magnetic moment per unit volume, M, due to the induced magnetic field in the substance. For most materials at room temperature, there is an approximately linear relationship between the applied magnetic field intensity and the magnetic moment per unit volume of the substance. This relationship is described by the material’s volumetric magnetic susceptibility, $\chi _ { v }$ , and is defined as the dimensionless proportion of the magnetic moment per unit volume to the applied magnetic field (Equation 2). The molar magnetic susceptibility $( \mathrm { c m } ^ { 3 } / \mathrm { m o l } )$ is then obtained by multiplying the normalized volumetric susceptibility by the molar volume of the substance.

$$
M = \chi _ { v } H
$$


---
> 📄 **Página 9**
---


While the magnitude of magnetic susceptibility indicates the degree of magnetization of a substance, its sign indicates the type of magnetic behavior. A positive susceptibility indicates a paramagnetic response for the material, while a negative sign implies diamagnetic behavior. In other words, diamagnetism describes orbital motion of electrons in the substance that oppose the applied magnetic field. The applied magnetic field causes the free electrons in the bonds to circulate and induce a current. This current will subsequently produce an electromagnetic field, which works in the same direction as the applied magnetic field inside the ring and in the opposite direction outside of it.

While magnetic susceptibility is reported as a scalar value for isotropic materials, asymmetrical structural features often introduce anisotropies in the material’s magnetic susceptibility. The magnetic susceptibility along the principle axes of the material are represented as tensors, and their corresponding principle directions are used to determine the local coordinates of the substance. Diamagnetic anisotropy is then defined as the difference between maximum and minimum principle magnetic susceptibilities of the material. For instance, the diamagnetic anisotropy of an asymmetric structure with $\chi _ { 1 } < \chi _ { 2 } < \chi _ { 3 }$ is calculated using Equation 3.

$$
\Delta \chi = \chi _ { 3 } - \chi _ { 1 }
$$



---
> 📄 **Página 10**
---

In a molecule with axisymmetric structure, and principle magnetic susceptibility of $\chi _ { 1 } \approx \chi _ { 2 } < \chi _ { 3 }$ , the in-plane and normal to the plane susceptibilities, respectively shown by $\chi _ { \parallel }$ and $\chi _ { \perp }$ are determined using Equations 4 and 5.

$$
\begin{array} { l } { { \chi _ { \parallel } = \frac { 1 } { 2 } ( \chi _ { 1 } + \chi _ { 2 } ) } } \\ { { \qquad } } \\ { { \chi _ { \perp } = \chi _ { 3 } } } \end{array}
$$

For this structure the diamagnetic anisotropy (DA) is then defined using Equation 6.

$$
\Delta \chi = \chi _ { \perp } - \chi _ { \parallel }
$$

# Methods

Selection of Membrane Proteins: We calculate the DA for membrane proteins of known structure from the list of resolved 3D structures included in the mpstruc database as of September 1, 2016.73 Structures in this database are classified into three main groups of alpha helices, beta barrel and monotopic, which in this paper are considered as the different types of tertiary structures for the MPs.

To establish local coordinates of a peptide bond, the proposed method requires the coordinates of at least three atoms from that peptide bond. Of the 642 available MP structures, 7 have coordinates only for the alpha-carbons in the structure, which makes them unfit for the proposed method. Another 7 MPs exceed the size limit for the .pdb file format (more than 62 chains and/or 99999 atom lines), and were excluded from the

---
> 📄 **Página 11**
---

present analysis. In total, we calculate the DA of 132 beta-barrel, 451 alpha-helical, and 45 monotopic MPs. The average number of residues for beta-barrel, alpha-helical and monotopic structures is 850, 1096 and 1215, respectively. A complete list of MPs included in the calculations is provided as a .csv file embedded in SI Section 4, as is a list of excluded MPs.

Specification of Protein Subunits: The DA of the MP is calculated by determining the principle DS of protein subunits, transforming the principle axes of each subunit from local to global coordinates (Figure 1A), and summing over all subunits. We calculate the DA of MPs using molecular moiety subunits of either peptides or peptides plus moieties with aromatic rings. We compare these results to the DA of each MP using the DA of amino acid subunits that we estimate as described below.

Each subunit includes data on the spatial relationship between atoms, the principle DS of the subunit, and the principle direction of the magnetic susceptibility tensors, or the eigenvectors. The spatial relationship between subunits within the macromolecule was obtained from the protein data bank (PDB) file for each MP. The principle magnetic susceptibilities, or a combination of mean magnetic susceptibility and diamagnetic anisotropy, for each subunit were obtained from previously published literature.19,71,74–81

The primary factors in selecting between estimates of subunit DS are the structure of the macromolecule and the desired accuracy. While bond-level subunits would appear to be the minimum logical unit, selecting bonds omits the effect of electron resonance within the molecule.82 Instead, we select molecular moieties as the minimum subunit such that the effect of resonance electrons is already included in their magnetic properties. Although this approach will not give us the same accurate results as the first principal methods, it closely matches the available experimental values with much lower computational costs, which meets the purpose of this paper. For the “peptide bond” case, we approximate the MP as a series of peptide bonds and omit all other moieties. We perform these calculations with and without accounting for the position of the peptide bond in the MP. This latter case reflects the state-of-art in current computational approaches for estimating the DA of MPs, and the present approach represents an improvement on that state-of-art.



---
> 📄 **Página 12**
---

For the “peptide bond plus aromatic ring” case, we also incorporate the DS and position of molecular moieties into the calculation of DS tensors. Because the DS of moieties spans several orders of magnitude, we consider only those moieties with DS values on or above the order of the peptide bond. For the MPs investigated in this study, all of the moieties considered are peptide bonds or molecular moieties containing aromatic ring structures.

Amino acids, or the MP primary structure, was also evaluated as a minimum subunit. Here, data availability was limited to experimentally measured values for the mean molar magnetic susceptibility of a subset of 14 amino acids. The mean molar magnetic susceptibility for the remaining 6 amino acids was estimated using the RealTime Predictor™program.83 Like the experimentally reported values, this program does not report the tensor values for DS. Thus, we calculate the magnetic susceptibility tensors for the 20 major amino acids using their full molecular structure.

Specification of Amino-Acid Subunits: To establish the magnetic susceptibility tensor for amino acid subunits, we divided the amino acid into smaller molecular subunits with available magnetic properties. We then apply a similar approach to that of calculating



---
> 📄 **Página 13**
---

MP DA by determining the principle DS of the molecular subunits, transforming the principle axes of each subunit from local to global coordinates (Figure 1A), and summing over all subunits. In order to preserve the accuracy of magnetic properties stemming from electron resonance, amino acids were sub-divided into molecular groups that maximized the number of atoms per group. Further information on the selection of molecular groups is available in the SI Section 1. Whenever available, data from previous literature was used for molecular groups such as alkane bonds or peptide bonds. However, many side groups could not be accurately represented as a series of single molecular bonds due to electron resonance or to unique atoms such as nitrogen, oxygen, or sulfur for which data was unavailable. Instead, we approximate the principle magnetic susceptibility of these side groups by resolving each side chain into smaller groups of bonds, as previously described.

After collecting all the required data for each molecule, the calculations were repeated 10 times for each type of amino acid. The average values for principle magnetic susceptibilities are then reported and used in the further calculations. To calculate the magnetic properties of the larger protein structures, using amino acid subunits, we determine the local coordinates and magnetic susceptibility tensor for each subunit within the structure. We define the local coordinates of each amino acid as the local coordinates for the peptide bond of that amino acid. The magnetic susceptibility tensor in local coordinates is equal to the magnetic susceptibility tensor for the subunit from the subunit calculation step.

The ability to use secondary (alpha helix and beta strand) and tertiary (alpha helix and beta barrel in this paper) structures as subunits for the diamagnetic anisotropy calculations was then investigated using the calculated DA from the primary subunits. 229 beta strands and 215 alpha helices with different lengths and sequence of amino acids were used for investigating the secondary structure. We calculate the DA of MPs using different molecular moiety subunits and compare the results of calculating the DA using primary (amino acid) subunits, secondary (alpha helix, beta strand) subunits, and tertiary (alpha helix, beta barrel) structure.



---
> 📄 **Página 14**
---

Calculation of Diamagnetic Anisotropy: Using the spatial coordination of atoms, a set of local axes for each subunit was established. As shown in Figure 1B, for an example of benzene ring, the local axes were defined to be the same as the principle magnetic susceptibility direction for each subunit. Complete information on the principle magnetic susceptibilities and their corresponding direction for all subunits is provided in SI Section 1. The data for principle magnetic susceptibility of each subunit, named as $K _ { I } , K _ { 2 }$ and $K _ { 3 }$ , was then used to establish the principle magnetic susceptibility tensor (Equation 7).

$$
\pmb { K } = \left[ \begin{array} { c c c } { K _ { 1 } } & { 0 } & { 0 } \\ { 0 } & { K _ { 2 } } & { 0 } \\ { 0 } & { 0 } & { K _ { 3 } } \end{array} \right]
$$

In the next step, the magnetic susceptibility tensor for each subunit, which was defined in the system of its local coordinates, was transformed to a single global coordinate. Considering $x _ { i }$ and $\boldsymbol { x ^ { \prime } } _ { j }$ to be the global and local axes as shown in Figure 1a, the rotation matrix was defined as in Equation 8 and applied on the susceptibility tensor as Equation 9,



---
> 📄 **Página 15**
---

![](IMG/8deadb9d14496dba683cb0ed8647ac6dcd6696b6b5d262af7ce446179af49dd5.jpg)

Figure 1. (a) Transformation between the local and global coordinate system and the physical interpretation of elements of the rotation matrix. (b) Local coordinates system defined for a benzene ring subunit based on the principle magnetic susceptibility directions. (c) Visualization of an applied magnetic field and the induced magnetization for a single benzene ring.

$$
Q _ { i j } = \cos ( x _ { i } , x ^ { \prime } { } _ { j } )
$$

$$
[ \chi ] = [ Q ] [ K ] [ Q ^ { T } ]
$$

Here, $Q$ is the rotation matrix used for transforming the magnetic susceptibility tensor from local to global coordinate system (Figure 1A). Throughout this paper, $K$ is defined as the magnetic susceptibility tensor in local coordinates while $\chi$ is the magnetic susceptibility tensor in the global coordinate, for the same subunit. Although the choice of global coordinate was arbitrary, it remained consistent for all the subunits during the calculation. Here, the global Cartesian coordinate system was chosen as the global coordinate system for the membrane protein. As shown in Figure 1C, the applied magnetic field on the membrane protein is considered along the axes $x _ { 3 }$ . The transformed magnetic susceptibility tensors for all the subunits were then summed to compute the net magnetic susceptibility tensor for the entire membrane protein structure. The DA was then determined by finding the eigenvectors and eigenvalues of the total magnetic susceptibility tensor for the protein structure. The eigenvalues for this tensor are invariants values of a tensor and represent characteristic properties of the material, which in here are the magnetic susceptibilities. DA is thus defined as the difference between the lowest and highest magnetic susceptibility value.



---
> 📄 **Página 16**
---

Membrane Protein Volume Calculation: The volume for a single MP is calculated using a rolling probe method84 and the spatial coordinates available in PDB file. In this method, a virtual probe or ball of a given radius is rolled around the van der Waals surface of the molecule. The probe size can be set manually and by decreasing the probe radius, we can get a more detailed volume of the molecule. The radius we use in our calculations is set to 5 Angstroms.

The values for susceptibility and anisotropy of all molecular moieties from previous literature are reported in molar basis with the units $[ c m ^ { 3 } / m o l ]$ . However, to compare the magnetic energy of MP structures, we need to use their volumetric diamagnetic anisotropy. For converting the molar diamagnetic anisotropy to volumetric diamagnetic anisotropy, we use the following approach.

$$
m o l a r \Delta \chi i n c g s \left[ \frac { c m ^ { 3 } } { m o l } \right] \xrightarrow { \times 4 \pi \times 1 0 ^ { - 6 } } m o l a r \Delta \chi i n S I \left[ \frac { m ^ { 3 } } { m o l } \right]
$$



---
> 📄 **Página 17**
---

%'()\*	∆	+,	:; [cdcd:) /	<=>?		@A	× B C D'(E%F	∆	+,	:; 	 !G+%F,.+',(F.." % '(

# Results and Discussion

Existing computational methods for estimating the DS and DA of MPs fail either because MP size exceeds limits for ab initio calculations or because empirical formulations have not incorporated the spatial relationship between atoms. The method evaluated in this work leverages previously reported values for the principle magnetic susceptibility tensors of bonds and select molecules determined through ab initio calculations, and sums them in manner spatially consistent with their orientation in a large, complex molecule. We compare the effect of subunit choice on the calculated values for the DS and DA of 583 MPs. The results for 45 monotopic MPs are not presented here but are available in SI Table S3.

To validate the proposed computational method for calculating the DA of different molecular structures, this computational method is first applied to estimate the DA of amino acids using molecular moiety subunits. Experimental data for the mean magnetic susceptibility of 14 of the 20 major amino acids was available in the literature, providing a valid point of comparison for our method. For the other six, we compare the computed mean magnetic susceptibility to that estimated by the RealTime Predictor™ software package. The average absolute deviation between the experimental and RealTime Predictor™ values for mean magnetic susceptibility were \$5 . 4 \%$ , though these deviations range from \$2 . 6 \%$ to \$24 \%$ (SI Section 2).



---
> 📄 **Página 18**
---

In contrast, the mean magnetic susceptibility of amino acids calculated using the proposed method slightly overestimate experimental values (average absolute deviation is \$5 . 0 \%$ ; deviations ranging between \$0 . 7 4 \%$ to \$12 \%$ ) (Figure 2A; SI Section 2). Calculated and experimentally measured values diverge most significantly for amino acids with aromatic components (i.e. HIS, TYR, PHE, TRP), with the average absolute deviation \$10 \%$ . When experimental values were unavailable, we compared calculated mean magnetic susceptibilities to those estimated by the RealTime Predictor™. In all cases, the calculated mean molar magnetic susceptibility is within \$16 \%$ of both the experimentally measured and RealTime Predictor™ values for the 20 major amino acids.

![](IMG/e4206320522f51674acc6e0c02a4bc52c89d4556dcdc0c756db95c7bb98409ce.jpg)

Figure 2. Magnetic properties of amino acids. (A) Comparison between experimental, RealTime Predictor™, and calculated values of mean molar magnetic susceptibility for the 20 major amino acids. Additional detail on the comparison between experimental and RealTime Predictor™ values is reported in SI Section 2 (B) Comparison of the calculated molar diamagnetic anisotropy of amino acids using different structural subunits. Amino acid subunits are calculated using the values for experimental mean magnetic susceptibility whenever available, but in the absence of that data use the values estimated from RealTime Predictor™. Numerical comparison of the values for mean magnetic susceptibility is presented in SI Table S2.



---
> 📄 **Página 19**
---

We also compare the choice of subunit size and complexity when calculating the DA of the 20 major amino acids (Figure 2B). The first approach follows Worcester71 by assuming a constant value for the peptide bond and ignoring the contributions of the side groups in the calculation of DA (Figure 2B, Peptide Subunit). This is an adequate approximation for amino acids where the DS of the side group is small compared to that of the peptide bond. This approximation fails, however, for side groups containing aromatic, amide, or acidic moieties with significant electron resonance. For instance, this baseline calculation underestimates the DA of amino acids with aromatic moieties a factor of 6 to 17.

The second approach expands on the first by including the contributions to DS from both the peptide bond and any aromatic moieties, while also accounting for the bond angles of these aromatic groups relative to the peptide bond (Peptide $^ +$ Aromatic Ring Subunits, Figure 2B). However, for non-aromatic VAL, ASN, ASP, GLU, and GLN amino acids, the electron resonance and the position of the moiety with respect to the peptide bond was significant enough to cause moderate deviation from calculations only considering the peptide bond. Finally, the third approach accounts for all side group contributions and their relative positions in the calculations (Amino Acid Subunits, Figure 2B). While this third approach is more computationally intensive, it is necessary to fully describe the magnetic properties of amino acids.



---
> 📄 **Página 20**
---



---
> 📄 **Página 21** *(aprox)*
---

![](IMG/b65de919646c5ba14763d9a89abcb7dfaef58f926ef9f962b6b7f41864ca042e.jpg)  
Figure 3. Effect of subunit selection on calculated diamagnetic properties of membrane proteins. (A) Calculated molar diamagnetic anisotropy of alpha helical and beta barrel membrane proteins using different amino acid subunit approximations. (B) Total volumetric diamagnetic anisotropy of alpha helical and beta barrel membrane proteins using different amino acid subunit approximations. (C) Total molar diamagnetic anisotropy of individual alpha helices and beta strands using amino acid subunits.

Using the amino acid subunit approximations reported in Figure 2B, we then calculate the molar DAs of all MPs of known structure73 (132 beta barrel and 451 alpha helical membrane proteins) (Figure 3A). Using the previously described method for calculating volume, we also obtain the molar volume of each MP. We observe that molar volume scales linearly with the number of amino acid residues in the MP over the wide range of membrane protein sizes and structures (SI Figure 1). Thus, we do not normalize the molar diamagnetic anisotropy by number of residues, since it would be equivalent to the volumetric diamagnetic anisotropy.

In each case, we differentiate results for alpha helix and beta barrel tertiary structures. For the amino acid subunit case, we also display results that omit the position-based calculation method developed in this work, which we title “sequence-based” since it only incorporates the amino acid sequence, not the relative position of those amino acids with respect to one another. For each case we highlight the calculated value for a single beta barrel protein, OmpF, and a single alpha helical protein, Aqp0, to draw parallels with our previous experimental work.13 The calculated DA values of the 628 MPs (including the monotopic structures) investigated in this study are individually reported in SI Table S3. As expected, calculations of position-based molar and volumetric DA using peptide subunit inputs are significantly lower than those using the peptide plus aromatic subunit approximation or using the full amino acid subunit (Figures 3A and 3B). While the mean values for the peptide plus aromatic subunits approximate those of the full aromatic subunits, the difference for individual proteins can be significant if those proteins contain significant quantities of ASP, GLU, or GLN amino acids. In both cases, the change in diamagnetic anisotropy is evident in both alpha helical and beta-barrel structures.

---
> 📄 **Página 22**
---

![](IMG/033e7764095a648d1018362c4e3dddd5abac48294d624c4c690acf55a71c695a.jpg)

Figure 4. Effect of primary and secondary structure on the calculated diamagnetic properties of membrane proteins and the distribution of different groups of primary structures in the membrane proteins. (A) Distribution of aromatic, amide and acidic, and other residues in membrane proteins with different tertiary structures. (B) Effect of aromatic residues on calculated volumetric diamagnetic anisotropy of membrane proteins with different tertiary structures. (C) Effect of amide and acidic residues on calculated volumetric diamagnetic anisotropy of membrane proteins with different tertiary structures. (D) Effect of secondary structures of a beta strand and alpha helix on the diamagnetic properties of membrane proteins. Comparison of the position-based and sequence-based methods indicates a critical need for the proposed approach to calculate the magnetic properties of complex molecules. The DA values that rely only on the amino acid sequence and omit the spatial relationship between amino acids significantly overestimate both the molar and volumetric DA (Figures 3A and 3B). Thus, while the sequence-based methods significantly simplify the calculation of DA, they are grossly inaccurate and cannot be used in subsequent calculations.



---
> 📄 **Página 23**
---

Finally, these results provide insight into the molecular composition and structure of MPs that enhance MP DA. Understanding the effect and relative importance of MP primary, secondary, and tertiary structure of MPs may be useful in estimating the magnetic properties of proteins with unresolved secondary and tertiary structures.

At the primary structure level, we hypothesized that MPs with higher percentages of aromatic, amide, and acidic amino acid residues would correlate with higher DA of the membrane protein. Our calculations suggest that this hypothesis is only clearly supported for aromatic residues. There is little variation in the percentage of aromatic residues across MPs with different tertiary structures, and aromatic residues account for less than a third of all amino acid residues in MPs of known structure (Figure 4A). MPs with a large percentage of aromatic amino acids have a significantly higher volumetric DA than those MPs with a low number (Figure 4B). This effect is observed separately for both beta barrel and alpha helical MPs, and is also consistent across the entire population of transmembrane and monotopic MPs of known structure. Thus, the significantly higher anisotropic response of the aromatic ring moieties (Figure 2B) influences the magnetic properties of the entire membrane protein structure (Figure 4B).

Contrary to our hypotheses, however, we observed no meaningful relationship between the percentage of amide and acidic amino acid residues and the volumetric DA (Figure 4C). Amide and acidic amino acids residues also account for less than a third of all amino acid residues in MPs of known structure (Figure 4A), though they are moderately overrepresented in beta barrel proteins compared to alpha helical tertiary structures. This observation explains the greater increase in calculated DA of beta barrel MPs when using the DA values for the full amino acid subunits in the calculations (Figures 3A and 3B). These results suggest that the primary structure may be useful for qualitative comparison of the magnetic properties of MPs with only partially resolved structures, but that the comparisons are likely to have greater validity if the tertiary structure of the proteins is known.



---
> 📄 **Página 24**
---

To determine the influence of secondary structure on MP DA, we isolate each of the alpha helices and beta strands from the 18 of MPs, which were chosen randomly from the list of our 628 structures (Figure 3C). At the secondary structure level, the difference in the molar DA of beta strands and alpha helices is very small. Thus, the secondary structure of the protein appears to have little effect on the overall molar DA.

At the tertiary level, we observe significant differences in the molar and volumetric DA of alpha helical and beta barrel MPs. The median molar DA of MPs with beta barrel tertiary structures is significantly higher than alpha helical tertiary structures, and this trend is preserved when normalized to the number of residues in the MP, as well as to the volume of the MP. The difference in diamagnetic anisotropy of beta barrel and alpha helical MPs is a direct result of tertiary structure, as evidenced by the statistically equivalent median values of molar and volumetric DA for the sequence-based (primary structure only) calculations (Figure 3A and 3B). In short, large proteins with a high density of aromatic amino acid subunits and beta barrel tertiary structure are likely to exhibit the highest DA.

Proteins with high DA also exhibit higher magnetic energy, $\Delta \mathrm { E }$ , for a protein crystal of N protein or oligomer units (Equation 10).

$$
\begin{array} { r } { \Delta \mathrm { E } = \frac { \mathrm { N V } \Delta \chi \mathrm { B } ^ { 2 } } { 2 \mu _ { 0 } } } \end{array}
$$


---
> 📄 **Página 25**
---


Here, $\mathrm { v }$ is the unit molecular volume, $\Delta \chi$ is the volumetric diamagnetic anisotropy, B is the magnetic field strength, and $\mu _ { 0 }$ is the permeability of vacuum. At field strengths or volumes sufficient to satisfy the condition $\Delta \mathrm { E } > > \mathrm { k _ { B } T }$ , the magnetic field energy exceeds the thermal energy of the system and the protein or protein crystal is magnetically stabilized.

# Conclusions

We propose a novel mixed-method technique for facile prediction of MP DA where the spatial coordinates of the atoms are well known. This technique demonstrates that accounting for the spatial coordinates and orientation of moieties is critical to accurately predicting the magnetic properties of proteins and other complex molecules. Although this technique will not give results with the same level of accuracy as the first principal methods, it closely matches the available experimental values with much lower computational costs. As such, we believe that this method augments existing computational methods as a screening tool for diamagnetic properties of membrane proteins.

In addition, this paper develops generalized relationships between MP structure and DA. High percentages of aromatic amino acid subunits, a tertiary beta barrel structure, and a small volume are predictors of high volumetric DA. Indeed, these relationships may enable qualitative predictions of the DA of barrel shaped MPs in the absence of precise information about all aspects of the protein’s structure. However, as the tertiary structure becomes more complex, the ability to predict the DA using the information about primary and tertiary structure weakens.



---
> 📄 **Página 26**
---

This work can be used to assess the feasibility of magnetically directed MP crystallization, provide design guidance in the fabrication of artificial macromolecules with high diamagnetic anisotropy, and inform the selection of supporting lipid or blockcopolymer bilayers. In this final case, it may be possible to increase the magnetic energy of crystals formed of proteins with low DA by selecting supporting block copolymers with high DA. Finally, this work may also be extended to soluble membrane proteins, where the computational approach remains valid.

# Associated Content

# Supporting Information

SI Section 1: Calculating the Magnetic Properties of Amino Acid Subunits; SI Section 2: Comparison Between RealTime Predictor™ and Experimental Values for Diamagnetic Anisotropy of Amino Acids; SI Section 3: Determining the Molar Volume of Membrane Proteins; SI Section 4: Magnetic Properties of Membrane Proteins; SI Section 5: Membrane Proteins Used for Extracting the Spatial Coordinates of the Secondary Structures.

# Author Information

# Corresponding Author

Tel: 412-480-9960 E-mail: mauter@cmu.edu

# Notes



---
> 📄 **Página 27**
---

The authors declare no competing financial interest.

# Acknowledgments

We thank Manish Kumar for his helpful insights.

# References

1. Cowan SW, Schirmer T, Rummel G, et al. Crystal structures explain functional properties of two E. coli porins. Nature. 1992;358(6389):727-733. doi:10.1038/358727a0.

2. Verdiá-Báguena C, Queralt-Martín M, Aguilella VM, Alcaraz A. Protein Ion Channels as Molecular Ratchets. Switchable Current Modulation in Outer Membrane Protein F Porin Induced by Millimolar La $^ { 3 + }$ Ions. J Phys Chem C. 2012;116(11):6537-6542. doi:10.1021/jp210790r.

3. Oda I, Hirata K, Watanabe S, et al. Function of membrane protein in silica nanopores: incorporation of photosynthetic light-harvesting protein LH2 into FSM. J Phys Chem B. 2006;110(3):1114-1120. doi:10.1021/jp0540860.

4. Pongprayoon P, Beckstein O, Sansom MSP. Biomimetic design of a brush-like nanopore: simulation studies. J Phys Chem B. 2012;116(1):462-468. doi:10.1021/jp206754w.



---
> 📄 **Página 28**
---

5. Carlson JCT, Jena SS, Flenniken M, Chou T, Siegel RA, Wagner CR. Chemically controlled self-assembly of protein nanorings. J Am Chem Soc. 2006;128(23):7630-7638. doi:10.1021/ja060631e.

6. Rad B, Haxton TK, Shon A, Shin S-H, Whitelam S, Ajo-Franklin CM. Ion-specific control of the self-assembly dynamics of a nanostructured protein lattice. ACS Nano. 2015;9(1):180-190. doi:10.1021/nn502992x.

7. Peng T, Lee H, Lim S. Isolating a trimer intermediate in the self-assembly of E2 protein cage. Biomacromolecules. 2012;13(3):699-705. doi:10.1021/bm201587q.

8. Forstater JH, Kleinhammes A, Wu Y. Self-assembly of protein-based biomaterials initiated by titania nanotubes. Langmuir. 2013;29(48):15013-15021. doi:10.1021/la403414t.

9. Carpenter EP, Beis K, Cameron AD, Iwata S. Overcoming the challenges of membrane protein crystallography. Curr Opin Struct Biol. 2008;18(5):581-586. doi:10.1016/j.sbi.2008.07.001.

10. Newby ZER, O’Connell JD, Gruswitz F, et al. A general protocol for the crystallization of membrane proteins for X-ray structural investigation. Nat Protoc. 2009;4(5):619-637. http://dx.doi.org/10.1038/nprot.2009.27.

11. Caffrey M. Membrane protein crystallization. J Struct Biol. 2003;142(1):108-132. doi:10.1016/S1047-8477(03)00043-1.

12. O’Mara ML, Mark AE. The Effect of Environment on the Structure of a Membrane Protein: P-Glycoprotein under Physiological Conditions. J Chem Theory Comput. 2012;8(10):3964-3976. doi:10.1021/ct300254y.



---
> 📄 **Página 29**
---

13. Klara SS, Saboe PO, Sines IT, et al. Magnetically Directed Two-Dimensional Crystallization of OmpF Membrane Proteins in Block Copolymers. J Am Chem Soc. 2016;138(1):28-31. doi:10.1021/jacs.5b03320.

14. Koehler J, Meiler J. Expanding the utility of NMR restraints with paramagnetic compounds: Background and practical aspects. Prog Nucl Magn Reson Spectrosc. 2011;59(4):360-389. doi:10.1016/j.pnmrs.2011.05.001.

15. M G. Sur l’inergie potentielle magnétique et la mesure des coefficients d’aimantation. C R Hebd Seances Acad Sci. 1889;109:935. http://gallica.bnf.fr/ark:/12148/bpt6k3065s/f1037.item. $\mathbf { r } { = }$ .zoom. Accessed February 14, 2016.

16. Quincke G. Electrische Untersuchungen. Ann Phys. 1885;260(3):347-416. doi:10.1002/andp.18852600303.

17. DiSalvo F, Waszczak J. Magnetic studies of VSe_{2}. Phys Rev B. 1981;23(2):457-461. doi:10.1103/PhysRevB.23.457.

18. Foex G, Forrer R. Sur un appareil sensible pour la mesure précise des coefficients d’aimantation à diverses températures. J Phys Radium. 1926;7(6):180-187. http://dx.doi.org/10.1051/jphysrad:0192600706018000.

19. Krishnan KS, Guha BC, Banerjee S. Investigations on Magne-Crystallic Action. Part I: Diamagnetics. Philos Trans R Soc A Math Phys Eng Sci. 1933;231(694- 706):235-262. doi:10.1098/rsta.1933.0007.

20. Jaklevic RC, Lambe J, Silver AH, Mercereau JE. Quantum Interference Effects in Josephson Tunneling. Phys Rev Lett. 1964;12(7):159-160.



---
> 📄 **Página 30**
---

https://link.aps.org/doi/10.1103/PhysRevLett.12.159.

21. Awschalom DD, Rozen JR, Ketchen MB, et al. Low‐noise modular microsusceptometer using nearly quantum limited dc SQUIDs. Appl Phys Lett. 1988;53(21):2108-2110.

22. Jamet M, Wernsdorfer W, Thirion C, et al. Magnetic Anisotropy of a Single Cobalt Nanocluster. Phys Rev Lett. 2001;86(20):4676-4679. https://link.aps.org/doi/10.1103/PhysRevLett.86.4676.

23. Yamato M, Aoki H, Kimura T, et al. Determination of Anisotropic Diamagnetic Susceptibility of Polymeric Fibers Suspended in Liquid \*. Jpn J Appl Phys. 2001;40(Part 1, No. 4A):2237-2240. doi:10.1143/JJAP.40.2237.

24. Zimmerman JR, Foster MR. Standardization of N.M.R. High Resolution Spectra. J Phys Chem. 1957;61(3):282-289. doi:10.1021/j150549a006.

25. Bernheim RA, Krugh TR. Chemical shift anisotropies from nuclear magnetic resonance studies in liquid crystals. J Am Chem Soc. 1967;89(25):6784-6785. doi:10.1021/ja01001a083.

26. Lonsdale K. 73. Diamagnetic anisotropy of conjugated compounds. J Chem Soc. January 1938:364. doi:10.1039/jr9380000364.

27. Mizuno K, Ochi T, Shimada S, Nishimura Y, Maeda S, Koga Y. Magnetic susceptibility of aqueous tert-butanol. Phys Chem Chem Phys. 1999;1:133-135.

28. Peprah MK, Astary GW, Mareci TH, Meisel MW. Absolute magnetic susceptibility of rat brain tissue. Magn Reson Med. 2014;72(3):876-879. doi:10.1002/mrm.24965.



---
> 📄 **Página 31**
---

29. Mayot M, Berthier G, Pullman B, Méthode ILA. Calcul quantique de l’anisotropie diamagn_etique des mol_ecules organiques - I. La m_ethode. Le J Phys le radium. 1951;12(6):652-658.

30. Pople JA. Molecular-orbital theory of diamagnetism. I. An approximate LCAO scheme. J Chem Phys. 1962;37(1):53-59. doi:doi:10.1063/1.1732974.

31. Maurice R, Bastardis R, Graaf C de, Suaud N, Mallah T, Guihéry N. Universal Theoretical Approach to Extract Anisotropic Spin Hamiltonians. J Chem Theory Comput. 2009;5(11):2977-2984. doi:10.1021/ct900326e.

32. Topiol S, Frost AA, Moskowitz JW, Ratner MA. A new, simple ab initio pseudopotential for use in floating spherical Gaussian orbital calculations. 2. Some results for hydrocarbons. J Am Chem Soc. 1977;99(13):4276-4278. doi:10.1021/ja00455a011.

33. Amos AT, Yoffe JA. The frost model and perturbation theory. Chem Phys Lett. 1975;31(1):57-60. doi:10.1016/0009-2614(75)80057-1.

34. Maurice R, Guihéry N, Bastardis R, Graaf C de. Rigorous Extraction of the Anisotropic Multispin Hamiltonian in Bimetallic Complexes from the Exact Electronic Hamiltonian. J Chem Theory Comput. 2010;6(1):55-65. doi:10.1021/ct900473u.

35. Pascal P. Mesure des susceptibilites magnetiques des corps solides. C R Hebd Seances Acad Sci. 1910;150:1054-1056.

36. Pacault A. Le diamgneetisme des ions. Rev Sci. 1946;84:169-191.

37. Pascal P, Pacault A, Haorau J. Contribution a l’étude d’une systématique magnétochimique. C R Hebd Seances Acad Sci. 1951;233:1078. http://gallica.bnf.fr/ark:/12148/bpt6k3185k/f1078.item.r=comptes+rendus+de+l.la ngFR.zoom. Accessed February 14, 2016.



---
> 📄 **Página 32**
---

38. Pascal P, Gallais F, Labarbe JF. Sur une systématique de susceptibilités diamagnétiques de liaisons en série aliphatique. C R Hebd Seances Acad Sci. 1963;256:335. http://gallica.bnf.fr/ark:/12148/bpt6k3208j/f339.item. $\mathrm { r } =$ .zoom. Accessed February 14, 2016.

39. Mandado M. Determination of London Susceptibilities and Ring Current Intensities using Conjugated Circuits. J Chem Theory Comput. 2009;5(10):2694- 2701. doi:10.1021/ct9002866.

40. Carion R, Champagne B, Monaco G, Zanasi R, Pelloni S, Lazzeretti P. Ring Current Model and Anisotropic Magnetic Response of Cyclopropane. J Chem Theory Comput. 2010;6(7):2002-2018. doi:10.1021/ct100175j.

41. Peralta JE, Melo JI. Magnetic Exchange Couplings with Range-Separated Hybrid Density Functionals. J Chem Theory Comput. 2010;6(6):1894-1899. doi:10.1021/ct100104v.

42. Hameka HF. Theory of the Diamagnetic Susceptibilities of the Alkanes. J Chem Phys. 1961;34(6):1996. doi:10.1063/1.1731808.

43. Gupta RR. Semiempirical calculation of diamagnetic susceptibilities of organomercury compounds. J Chem Phys. 1983;78(2):992. doi:10.1063/1.444769.

44. Abdel-Kader MM, Salem SM. On the physicomagnetic properties of some nitro compounds. Bull Chem Soc Jpn. 1984;57(1):254-257. doi:10.1246/bcsj.57.254.

---
> 📄 **Página 33**
---

45. Abdel-Kader MM. Semiexperimental Magnetic Study of Some Methyl Derivatives of Benzoic Acid. Bull Chem Soc Jpn. 1983;56(10):3134-3137. doi:10.1246/bcsj.56.3134.

46. Flaig D, Maurer M, Hanni M, et al. Benchmarking hydrogen and carbon NMR chemical shifts at HF, DFT, and MP2 levels. J Chem Theory Comput. 2014;10(2):572-578.

47. Bühl M, Kaupp M, Malkina OL, Malkin VG. The DFT route to NMR chemical shifts. J Comput Chem. 1999;20(1):91-105. doi:10.1002/(SICI)1096- 987X(19990115)20:1<91::AID-JCC10>3.0.CO;2-C.

48. Kutzelnigg W. Theory of Magnetic Susceptibilities and NMR Chemical Shifts in Terms of Localized Quantities. Isr J Chem. 1980;19(1-4):193-200. doi:10.1002/ijch.198000020.

49. London F. Théorie quantique des courants interatomiques dans les combinaisons aromatiques. J Phys Radium. 1937;8(10):397-409. https://doi.org/10.1051/jphysrad:01937008010039700.

50. Ditchfield R. Self-consistent perturbation theory of diamagnetism. Mol Phys. 1974;27(4):789-807. doi:10.1080/00268977400100711.

51. Wolinski K, Hinton JF, Pulay P. Efficient implementation of the gaugeindependent atomic orbital method for NMR chemical shift calculations. J Am Chem Soc. 1990;112(23):8251-8260. doi:10.1021/ja00179a005.

52. Gauss J, Stanton JF. Coupled‐cluster calculations of nuclear magnetic resonance chemical shifts. J Chem Phys. 1995;103(9):3561-3577. doi:10.1063/1.470240.



---
> 📄 **Página 34**
---

53. de Dios AC. Ab initio calculations of the NMR chemical shift. Prog Nucl Magn Reson Spectrosc. 1996;29(3–4):229-278. doi:http://dx.doi.org/10.1016/S0079- 6565(96)01029-1.

54. Helgaker T, Jaszuński M, Ruud K. Ab Initio Methods for the Calculation of NMR Shielding and Indirect Spin−Spin Coupling Constants. Chem Rev. 1999;99(1):293- 352. doi:10.1021/cr960017t.

55. Schindler M, Kutzelnigg W. Theory of magnetic susceptibilities and NMR chemical shifts in terms of localized quantities. 3. Application to hydrocarbons and other organic molecules. J Am Chem Soc. 1983;105(5):1360-1370. doi:10.1021/ja00343a049.

56. Oldfield E. Chemical shifts in amino acids, peptides, and proteins: from quantum chemistry to drug design. Annu Rev Phys Chem. 2002;53(1):349-378.

57. Swails J, Zhu T, He X, Case DA. AFNMR: automated fragmentation quantum mechanical calculation of NMR chemical shifts for biomolecules. J Biomol NMR. 2015;63(2):125-139. doi:10.1007/s10858-015-9970-3.

58. Fliegl H, Jusélius J, Sundholm D. Gauge-Origin Independent Calculations of the Anisotropy of the Magnetically Induced Current Densities. J Phys Chem A. 2016;120(28):5658-5664. doi:10.1021/acs.jpca.6b03950.

59. de Dios AC, Pearson JG, Oldfield E. Secondary and tertiary structural effects on protein NMR chemical shifts: an ab initio approach. Sci YORK THEN WASHINGTON-. 1993;260:1491-1491.

60. Oldfield E. Chemical shifts and three-dimensional protein structures. J Biomol



---
> 📄 **Página 35**
---

NMR. 1995;5(3):217-225. doi:10.1007/BF00211749.

61. Ochsenfeld C, Kussmann J, Koziol F. Ab Initio NMR Spectra for Molecular Systems with a Thousand and More Atoms: A Linear-Scaling Method. Angew Chemie Int Ed. 2004;43(34):4485-4489. doi:10.1002/anie.200460336.

62. Wang B, Merz KM. A Fast QM/MM (Quantum Mechanical/Molecular Mechanical) Approach to Calculate Nuclear Magnetic Resonance Chemical Shifts for Macromolecules. J Chem Theory Comput. 2006;2(1):209-215. doi:10.1021/ct050212s.

63. Gao Q, Yokojima S, Fedorov DG, Kitaura K, Sakurai M, Nakamura S. FragmentMolecular-Orbital-Method-Based ab Initio NMR Chemical-Shift Calculations for Large Molecular Systems. J Chem Theory Comput. 2010;6(4):1428-1444. doi:10.1021/ct100006n.

64. Ligabue A, Pincelli U, Lazzeretti P, Zanasi R. Current Density Maps, Magnetizability, and Nuclear Magnetic Shielding Tensors for Anthracene, Phenanthrene, and Triphenylene. J Am Chem Soc. 1999;121(23):5513-5518. doi:10.1021/ja9900656.

65. Geuenich D, Hess K, Köhler F, Herges R. Anisotropy of the Induced Current Density (ACID), a General Method To Quantify and Visualize Electronic Delocalization. Chem Rev. 2005;105(10):3758-3772. doi:10.1021/cr0300901.

66. Fowler PW, Steiner E, Havenith RWA, Jenneskens LW. Current density, chemical shifts and aromaticity. Magn Reson Chem. 2004;42(S1):S68-S78. doi:10.1002/mrc.1445.



---
> 📄 **Página 36**
---

67. Chabre M. Diamagnetic anisotropy and orientation of alpha helix in frog rhodopsin and meta II intermediate. Proc Natl Acad Sci U S A. 1978;75(11):5471-5474. http://www.ncbi.nlm.nih.gov/pmc/articles/PMC392986/.

68. Yamagashi A, Takeuchi T, Hagashi T, Date M. Diamagnetic orientation of blood cells in high magnetic field. Phys B Condens Matter. 1992;177(1):523-526. doi:http://dx.doi.org/10.1016/0921-4526(92)90162-L.

69. Higashi T, Ashida N, Takeuchi T. Orientation of blood cells in static magnetic field. Phys B Condens Matter. 1997;237:616-620. doi:http://dx.doi.org/10.1016/S0921-4526(97)00276-7.

70. Dibb R, Qi Y, Liu C. Magnetic susceptibility anisotropy of myocardium imaged by cardiovascular magnetic resonance reflects the anisotropy of myocardial filament $\mathfrak { a }$ -helix polypeptide bonds. J Cardiovasc Magn Reson. 2015;17(1):1-14. doi:10.1186/s12968-015-0159-4.

71. Worcester DL. Structural origins of diamagnetic anisotropy in proteins. Proc Natl Acad Sci U S A. 1978;75(11):5475-5477. doi:10.1073/pnas.75.11.5475.

72. Pauling L. Diamagnetic anisotropy of the peptide group. Proc Natl Acad Sci U S A. 1979;76(5):2293-2294. doi:10.1073/pnas.76.5.2293.

73. White S. Membrane Proteins of Known 3D Structure. http://blanco.biomol.uci.edu/mpstruc/.

74. Kumar M, Gupta R. Diamagnetic Susceptibility and Anisotropy of Organic Compounds. Springer Berlin Heidelberg; 2008. https://books.google.com/books?id $\ c =$ N8K74ziRtZYC.



---
> 📄 **Página 37**
---

75. Lonsdale K. Diamagnetic Anisotropy of Organic Molecules. Proc R Soc Lond A Math Phys Sci. 1939;171(947):541-568. http://www.jstor.org/stable/97299.

76. Lonsdale K. Magnetic Anisotropy and Electronic Structure of Aromatic Molecules. Proc R Soc Lond A Math Phys Sci. 1937;159(896):149-161. http://www.jstor.org/stable/96929.

77. Shao HH, Gang H, Sirota EB. Magnetic-field induced orientation and anisotropic susceptibility of normal alkanes. Phys Rev E. 1998;57(6):R6265-R6268. http://link.aps.org/doi/10.1103/PhysRevE.57.R6265.

78. Farquharson J, Sastri MVC. The magnetic susceptibility of the -CH2- group in combination. Trans Faraday Soc. 1937;33(0):1472-1474. doi:10.1039/TF9373301472.

79. Veillard A, Pullman B, Berthier G. [Theoretical research on the diamagnetic anisotropy of conjugated molecules of biological interest]. Comptes rendus Hebd des séances l’Académie des Sci. 1961;252:2321-2322. http://www.ncbi.nlm.nih.gov/pubmed/13780596.

80. Flygare WH, Shoemaker RL. Measurement of molecular magnetic susceptibility anisotropies. Symp Faraday Soc. 1969;3(0):119-130. doi:10.1039/SF9690300119.

81. Maret G, Dransfeld K. Biomolecules and Polymers in High Steady Magnetic Fields BT - Strong and Ultrastrong Magnetic Fields and Their Applications. In: Herlach F, ed. Berlin, Heidelberg: Springer Berlin Heidelberg; 1985:143-204. doi:10.1007/3-540-13504-9_10.

82. Heine T, Corminboeuf C, Grossmann G, Haeberlen U. Proton Magnetic Shielding



---
> 📄 **Página 38**
---

Tensors in Benzene—From the Individual Molecule to the Crystal. Angew Chemie Int Ed. 2006;45(43):7292-7295. doi:10.1002/anie.200601557.

83. MOL-Instincts. http://www.molinstincts.com.

84. Voss NR, Gerstein M. 3V: cavity, channel and cleft volume calculator and extractor. Nucleic Acids Res. 2010;38(Web Server issue):W555-W562. doi:10.1093/nar/gkq395.

#



---
> 📄 **Página 39**
---

![](IMG/272a761eb3b9de3ad7408c940dbc716e03970b73b246f2102b816f1c699ad879.jpg)



---
> 📄 **Página 40**
---

# × 10−5BJournal of Chemical Theory and Computation

![](IMG/9ec92cdd757ef08b8811d1f4d326b06d3e24d9f12f2a57cd728562f100ac83da.jpg)

![](IMG/56d1be2dffacf29d19a903934bb9efe5e73ff3306301b91ae0aceee771baf046.jpg)



---
> 📄 **Página 41**
---

![](IMG/e45686fb354001b9395abe1389b6e122343b52961ed011eba832640901a0cc88.jpg)



---
> 📄 **Página 42**
---

![](IMG/0351e77bdcd5c93880de3694dd0e73803578f793cfc871f685dffabde425c248.jpg)  
Percent of Amide and Acidic Residues in the Protein $[ \% ]$



---
> 📄 **Página 43**
---

# Jo of 42utation

![](IMG/610b59236466912cf776ed4f2d5bff415484d0d1baa8a82000e68499e36858d8.jpg)
