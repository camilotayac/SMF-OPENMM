#import "../template.typ": *

= Anisotropía diamagnética en proteínas y bicapas lipídicas

Mientras que la fuerza de Lorentz solo actúa sobre partículas en movimiento y no realiza trabajo ni orienta en equilibrio clásico, la *anisotropía diamagnética* depende exclusivamente de las *posiciones relativas* de los átomos. Por eso sí crea una energía potencial dependiente del ángulo y ejerce un *torque orientacional puro* sobre proteínas, hélices $alpha$, anillos aromáticos y bicapas lipídicas.

== Energía potencial diamagnética y derivación de `DIA_CONV`

Una subunidad molecular con simetría uniaxial caracterizada por un vector unitario $hat(bold(e))$ (la normal $hat(bold(n))$ si es planar, o el eje del enlace $hat(bold(u))$ si es axial) posee dos susceptibilidades principales: $K_parallel$ a lo largo de $hat(bold(e))$ y $K_perp$ perpendicular a $hat(bold(e))$. Al definir la anisotropía como $Delta chi = K_parallel - K_perp$ (para un plano, $Delta chi = K_("normal") - K_("plano") < 0$; para una cadena alcano, $Delta chi = K_("eje") - K_("perp") < 0$), la energía potencial molar en un campo $bold(B)$ es:

$ U_("dia")(theta) = -frac(1, 2 mu_0) Delta chi_("SI") B^2 cos^2 theta + "constante", $

donde $theta$ es el ángulo entre $hat(bold(e))$ y $bold(B)$. Derivando respecto a $theta$ obtenemos el torque restaurador exacto:

$ tau(theta) = -frac(dif U_("dia"), dif theta) = -frac(Delta chi_("SI"), 2 mu_0) B^2 sin(2 theta). $

Observa el signo físico fundamental:
- Cuando $Delta chi < 0$ (un plano peptídico, un anillo aromático o una cadena lipídica `CH₂`), la energía mínima ocurre en $theta = 90 degree$ ($cos^2 90 degree = 0$). Es decir, *la normal al plano peptídico o aromático se pone perpendicular a $bold(B)$, lo cual equivale a que el plano del anillo o enlace quede paralelo a $bold(B)$*. De igual manera, *el eje de la cadena lipídica queda perpendicular a $bold(B)$, por lo que el plano de la bicapa queda paralelo a $bold(B)$*.
- Cuando $Delta chi > 0$ (el eje de una hélice $alpha$ completa), la energía mínima ocurre en $theta = 0 degree$, alineando *la hélice paralela a $bold(B)$*.

Para convertir valores de la Tabla S1 de Babaei et al. (2017) dados en micro-CGS ($10^(-6) "cm"^3/"mol"$) y $B$ en teslas a `"kJ/mol"`:

$ c_("dia") = frac(4 pi times 10^(-12) ["m"^3/"mol"], 2 times 4 pi times 10^(-7) ["N/A"^2]) times 10^(-3) ["kJ/J"] = 5.0 times 10^(-9) "kJ" dot "mol"^(-1) dot "T"^(-2) dot (10^(-6) "cm"^3/"mol")^(-1). $

#fuente(
  "Babaei, Jones, Dayal y Mauter (2017), J. Chem. Theory Comput. 13(6):2945-2953",
  "Paper/PDF/acs.jctc.6b01251.pdf",
  pag: 10, parr: 5, linea: 1,
  nota: "Definición de las componentes paralela y perpendicular y de la anisotropía diamagnética (Ecuaciones 4, 5 y 6)."
)

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/diamagnetism.py",
  linea: "4-21",
  nota: "Derivación exacta con cancelación de 4π y definición de DIA_CONV = 5.0e-9."
)

== Demostración del teorema cilíndrico de Worcester (1978)

Consideremos una hélice $alpha$ ideal alineada a lo largo del eje $z$ con $N$ enlaces peptídicos planos. Cada enlace peptídico es paralelo al eje de la hélice, de modo que su vector normal $hat(bold(n))_k$ yace en el plano $x y$ distribuido uniformemente en ángulos $phi_k = 2 pi k / N$:

$ hat(bold(n))_k = (cos phi_k, sin phi_k, 0). $

El aporte de un enlace al tensor diamagnético es $bold(chi)_k = K_("plano") bold(I)_3 + Delta chi_("pep") (hat(bold(n))_k times.circle hat(bold(n))_k)$. Al promediar sobre la circunferencia:

$ frac(1, N) sum_(k=1)^N cos^2 phi_k = frac(1, 2), wide frac(1, N) sum_(k=1)^N sin^2 phi_k = frac(1, 2), wide frac(1, N) sum_(k=1)^N cos phi_k sin phi_k = 0. $

Por tanto, las componentes globales resultan:

$ chi_(z z) = N K_("plano"), wide chi_(x x) = chi_(y y) = N (K_("plano") + frac(1, 2) Delta chi_("pep")). $

Restando la componente paralela al eje menos la perpendicular obtenemos el famoso *teorema de Worcester*:

$ Delta chi_("hélice") = chi_(z z) - chi_(x x) = -frac(N, 2) Delta chi_("pep") = +frac(N, 2) |Delta chi_("pep")| > 0. $

¡Incluso siendo cada enlace peptídico individual negativo ($Delta chi_("pep") = -5.36$), su arreglo cilíndrico invierte el signo global y hace que la hélice entera sea *positiva* y se alinee paralela al campo magnético! (@diag-04).

#fuente(
  "Worcester (1978), Proc. Natl. Acad. Sci. U.S.A. 75(11):5475-5477",
  "Paper/PDF/worcester-1978-structural-origins-of-diamagnetic-anisotropy-in-proteins.pdf",
  pag: 2, parr: 9, linea: 1,
  nota: "Deducción en notación de Lonsdale para una hélice alfa (χ = 90°) con N enlaces peptídicos; párr. 18 compara el aporte de anillos aromáticos frente a enlaces peptídicos."
)

#figure(
  image("../figures_didactic/diag_04_diamagnetismo_peptido_lipido.png", width: 98%),
  caption: [Geometría de la anisotropía diamagnética biomolecular: *a*, enlace peptídico planar con normal $hat(bold(n))$; *b*, aditividad cilíndrica de Worcester en una hélice $alpha$ (eje paralelo a $bold(B)$); *c*, bicapa lipídica con cadenas acilo $Delta chi < 0$ (cadenas perpendiculares a $bold(B)$ y plano de membrana paralelo a $bold(B)$).],
) <diag-04>

== Catálogo verificado: Tabla S1 de Babaei et al. (2017)

Los electrones $pi$ deslocalizados en anillos aromáticos producen corrientes inducidas mucho mayores que un enlace peptídico simple. Por ejemplo, el anillo indol del triptófano (`TRP`) tiene una anisotropía $16.06$ veces mayor. La @tab-babaei-libro reúne los ocho grupos incorporados en `smf_openmm/data/babaei_table_s1.json`.

#booktabs(
  columns: (1.5fr, 0.9fr, 0.9fr, 0.8fr, 0.95fr),
  align: (left, center, center, center, center),
  caption: [Valores verificados de la Tabla S1 de Babaei et al. (2017) en unidades micro-CGS ($10^(-6) "cm"^3/"mol"$).],
  header: ("Subunidad estructural", [$Delta chi$], [$overline(chi)$], "Geometría", "Factor vs. pept."),
  rows: (
    ("peptide_bond (C-O-N)", "-5.36", "-40.30", "planar", "1.00×"),
    ("indole_TRP", "-86.08", "-85.00", "planar", "16.06×"),
    ("benzene_PHE", "-63.40", "-55.30", "planar", "11.83×"),
    ("phenol_TYR", "-63.40", "-60.90", "planar", "11.83×"),
    ("imidazole_HIS", "-24.41", "-43.05", "planar", "4.55×"),
    ("acid_ASP_GLU", "-9.43", "-19.20", "planar", "1.76×"),
    ("amide_ASN_GLN", "-9.00", "-22.97", "planar", "1.68×"),
    ("alkane_CH2 (lípidos)", "-1.63", "-11.64", "axial", "0.30×"),
  ),
) <tab-babaei-libro>

#fuente(
  "Babaei et al. (2017), Supporting Information (Tabla S1)",
  "Paper/PDF/ct6b01251_si_001.pdf",
  pag: 2, parr: 23, linea: 1,
  nota: "Encabezado de la Tabla S1; valores exactos en p. 3 párr. 2 (-63.406), p. 3 párr. 4 (-86.088), p. 4 párr. 1-3 (-24.41, -9.00, -9.43) y p. 5 párr. 2 (-1.633)."
)

== El tensor $3 times 3$ global, el eje magnético fácil y el orden nemático $P_2$

Para cualquier proteína o membrana completa con subunidades $s = 1, ..., M$, sumamos el tensor $3 times 3$ en el marco global de laboratorio:

$ bold(chi)_("total") = sum_(s=1)^M [ (overline(chi)_s - frac(Delta chi_s, 3)) bold(I)_3 + Delta chi_s (hat(bold(e))_s times.circle hat(bold(e))_s) ]. $

Al diagonalizar esta matriz simétrica obtenemos tres autovalores reales ordenados $chi_1 lt.eq chi_2 lt.eq chi_3$ (todos negativos por diamagnetismo). El autovector $hat(bold(e))_3$ correspondiente a $chi_3$ (el valor *menos negativo*) define el *eje magnético fácil*: la dirección que minimiza la energía magnética al alinearse con $bold(B)$.

#fuente(
  "Babaei et al. (2017), J. Chem. Theory Comput. 13(6):2945-2953",
  "Paper/PDF/acs.jctc.6b01251.pdf",
  pag: 14, parr: 24, linea: 1,
  nota: "Matriz de rotación Q y transformación del tensor local de cada subunidad al marco global (Ecuaciones 7, 8 y 9; ver también p. 15 párr. 14-17)."
)

Para cuantificar estadísticamente si un conjunto de moléculas está alineado con $bold(B)$ se usa el *parámetro de orden nemático* $P_2$:

$ P_2 = frac(1, 2) (3 angle.l cos^2 theta angle.r - 1). $

Sus tres valores característicos son:
- $P_2 = +1$: alineación *paralela* perfecta ($theta = 0 degree$).
- $P_2 = 0$: orientación *totalmente aleatoria* en tres dimensiones ($angle.l cos^2 theta angle.r = 1/3$).
- $P_2 = -0.5$: alineación *perpendicular* perfecta ($theta = 90 degree$, típica de bicapas lipídicas).

#figure(
  image("../../figures/fig_nb03_2.png", width: 82%),
  caption: [Validación en el Cuaderno 03 del parámetro de orden nemático $P_2(alpha)$ frente a la solución exacta de Boltzmann para $alpha = Delta E / (k_B T)$ entre $-4.00$ y $+4.00$.],
)

#figure(
  image("../../figures/fig_nb04_1.png", width: 86%),
  caption: [Resultados reales del Cuaderno 04: alineación paralela de un péptido $alpha$-helicoidal (control negativo con solo Lorentz frente a acoplamiento completo) y orientación perpendicular de cadenas acilo lipídicas ($Delta chi < 0$).],
)

== Cooperatividad en membranas y límite térmico $k_B T$

Una pregunta esencial es: *si un solo enlace peptídico tiene una energía diminuta a $1 "T"$, ¿cómo pueden los campos estáticos afectar células reales?* La clave es la *cooperatividad*. Si $N$ fosfolípidos o $N$ proteínas restringidas en una membrana bidimensional se orientan juntas en fase líquido-cristalina, la energía total crece linealmente con $N$:

$ frac(Delta E_("cooperativa"), k_B T) = frac(N dot c_("dia") |Delta chi_("unidad")| B^2, k_B N_A T). $

#fuente(
  "Hernando y Oliviero (2020), Front. Neurosci. 14:419",
  "Paper/PDF/hernando-2020-smf-diamagnetic-anisotropy-membranes.pdf",
  pag: 2, parr: 4, linea: 6,
  nota: "Acción de SMF sobre macromoléculas diamagnéticas anisótropas alineadas en bicapas lipídicas y proteínas transmembrana."
)

#fuente(
  "Meister (2016), eLife 5:e17210",
  "Paper/PDF/meister-2016-physical-limits-magnetogenetics.pdf",
  pag: 2, parr: 4, linea: 6,
  nota: "Balance energético entre el torque magnético y las fuerzas térmicas aleatorias que desorientan una proteína aislada."
)

#ejemplo("Energía diamagnética y torque sobre un anillo de triptófano a 1 000 T")[
  Para `indole_TRP` ($Delta chi = -86.08$) a $B_z = 1 000.0 "T"$ y $theta = 45 degree$:\
  - $Delta E = c_("dia") |Delta chi| B^2 = (5.0 times 10^(-9))(86.08)(10^6) = 0.4304 "kJ/mol"$.
  - $U(45 degree) = -c_("dia") Delta chi B^2 cos^2 45 degree = +(0.4304)(0.5) = +0.2152 "kJ/mol"$.
  - $tau(45 degree) = -c_("dia") Delta chi B^2 sin(90 degree) = +0.4304 "kJ/(mol·rad)"$ (empuja $theta$ hacia $90 degree$, poniendo el anillo *paralelo* a $bold(B)$).
]

#ejemplo("Teorema de Worcester para una hélice α de 36 enlaces peptídicos")[
  Con $N = 36$ y $Delta chi_("pep") = -5.36$:\
  $ Delta chi_("hélice") = frac(36, 2) times 5.36 = 96.48 times 10^(-6) "cm"^3/"mol". $
  Observa que un *solo* anillo `TRP` ($86.08$) aporta casi la misma anisotropía diamagnética que toda una hélice $alpha$ de $32$ enlaces peptídicos ($85.76$). Por eso los residuos aromáticos dominan la susceptibilidad magnética de muchas proteínas globulares.
]

#ejercicios[
  + ¿Por qué el plano de un anillo aromático `PHE` se orienta paralelo a $bold(B)$ aunque su valor de $Delta chi = -63.40$ sea negativo?
  + Calcule $Delta chi_("hélice")$ según el teorema de Worcester para una hélice transmembrana de $20$ enlaces peptídicos sin residuos aromáticos.
  + Si $10^6$ lípidos se comportan cooperativamente en un dominio de membrana con $|Delta chi| = 50 times 10^(-6) "cm"^3/"mol"$ a $B = 1.0 "T"$ y $T = 310.0 "K"$, ¿la energía diamagnética supera $k_B T = 2.58 "kJ/mol"$?
  + ¿Qué significa un parámetro de orden nemático medido de $P_2 = -0.45$ en una simulación de bicapa lipídica?
]
