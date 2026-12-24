// Artículo científico SMF-OPENMM generado con flujo PaperOrchestra en Typst
// Estilo conforme a preferencias-redaccion-camilo: texto negro puro, tablas booktabs,
// alineación justificada, punto decimal y espacio para miles, sin rayas parentéticas.

#set document(
  title: "SMF-OPENMM: Marco modular, simpléctico y acelerado en GPU para campos magnéticos estáticos e inhomogéneos en OpenMM 8",
  author: "Camilo Tayac",
)

#set page(
  paper: "a4",
  margin: (top: 2.2cm, bottom: 2.2cm, left: 2.2cm, right: 2.2cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: black)
      #grid(
        columns: (1fr, auto),
        [SMF-OPENMM: Campos magnéticos en dinámica molecular con OpenMM 8],
        [#counter(page).display()],
      )
      #v(-0.4em)
      #line(length: 100%, stroke: 0.5pt + black)
    ]
  },
)

#set text(
  font: ("Liberation Serif", "DejaVu Serif"),
  size: 10pt,
  fill: black,
  lang: "es",
)

#set par(
  justify: true,
  leading: 0.62em,
  spacing: 0.85em,
)

#set heading(numbering: "1.1")
#show heading: set text(fill: black, weight: "bold")
#show heading.where(level: 1): it => block(above: 1.4em, below: 0.7em)[#text(size: 12pt)[#it]]
#show heading.where(level: 2): it => block(above: 1.1em, below: 0.5em)[#text(size: 10.5pt)[#it]]

// Función de tabla estilo booktabs en blanco y negro (compatible con @tab-*)
#let booktabs(columns: auto, align: auto, caption: none, header: (), rows: ()) = {
  figure(
    kind: table,
    supplement: [Tabla],
    caption: if caption != none { text(size: 9.2pt)[#caption] } else { none },
    table(
      columns: columns,
      align: align,
      stroke: none,
      inset: (x: 5pt, y: 4pt),
      table.hline(stroke: 1.1pt + black),
      table.header(..header.map(h => text(size: 8.8pt, weight: "bold")[#h])),
      table.hline(stroke: 0.6pt + black),
      ..rows.flatten().map(c => text(size: 8.6pt)[#c]),
      table.hline(stroke: 1.1pt + black),
    ),
  )
}
#show figure.where(kind: table): set figure.caption(position: top)

// Encabezado del artículo
#align(center)[
  #text(size: 15pt, weight: "bold")[
    SMF-OPENMM: un marco modular, preservador de volumen y acelerado en GPU para incorporar campos magnéticos estáticos e inhomogéneos en dinámica molecular biomolecular con OpenMM 8
  ]
  #v(0.7em)
  #text(size: 10.5pt)[Camilo Tayac]
  #v(0.2em)
  #text(size: 9pt)[Proyecto de Dinámica Molecular Computacional en Campos Magnéticos (`SMF-OPENMM`)]
  #v(0.2em)
  #text(size: 8.5pt)[Repositorio público: https://github.com/camilotayac/SMF-OPENMM]
]

#v(0.6em)
#line(length: 100%, stroke: 0.8pt + black)

#block(above: 0.8em, below: 0.8em)[
  #text(weight: "bold")[Resumen.] Los campos magnéticos estáticos (SMF) y los gradientes magnéticos elevados interactúan con sistemas biomoleculares a través de tres mecanismos físicos acoplados: la fuerza de Lorentz dependiente de la velocidad sobre cargas móviles, el torque conservativo por anisotropía diamagnética sobre enlaces peptídicos, anillos aromáticos y cadenas lipídicas, y la fuerza traslacional de gradiente magnético de Kelvin sobre contrastes de susceptibilidad. Sin embargo, las implementaciones habituales en dinámica molecular clásica requieren modificar directamente el código fuente en C++ de motores monolíticos o recurren a expansiones de Taylor truncadas que introducen deriva artificial de energía cinética. En este trabajo se presenta y valida SMF-OPENMM, una librería modular y reutilizable construida íntegramente sobre la interfaz programable y acelerada en GPU de OpenMM 8. La arquitectura integra un propagador simétrico Boris-BAOAB con corrección de punto medio implícito sobre la variedad tangente de restricciones holonómicas (SETTLE y SHAKE), un mapeador pre-MD basado en el catálogo JSON verificado de la Tabla S1 de Babaei et al. (2017) para proteínas y lípidos, fuerzas diferenciables planares y axiales libres de fuerza neta, un término cooperativo de dominio por centroides de masa y la fuerza de gradiente de Kelvin. La suite de ocho pruebas unitarias analíticas y numéricas confirma la exactitud en la conversión de unidades CODATA 2018, deriva energética relativa inferior a $10^(-14)$ a $1 "MT"$, preservación de temperatura en agua rígida restringida, concordancia analítica de energía y torque diamagnéticos a precisión de máquina y validación del teorema cilíndrico de Worcester. Adicionalmente, la validación frente al estudio experimental y computacional de Zhang et al. (2016) sobre el dominio quinasa humano del receptor del factor de crecimiento epidérmico (EGFR-KD, código PDB 2GS6) en agua explícita TIP3P y $0.15 "M"$ de NaCl a $310.0 "K"$ mediante triplicados independientes ($n = 3$ por condición) reproduce tanto la conservación del plegamiento nativo (RMSD de $C_alpha$ igual a $1.312 plus.minus 0.039 "Å"$) como la reorientación estadísticamente significativa hacia el vector del campo magnético ($Delta theta = -2.892 plus.minus 0.150 degree$ frente a $-0.153 plus.minus 0.195 degree$ en control sin campo, prueba $t$ de Student bilateral $p = 4.26 times 10^(-5)$, $d = -15.75$).

  #v(0.35em)
  #text(weight: "bold")[Palabras clave:] campo magnético estático, dinámica molecular, OpenMM 8, integrador Boris-BAOAB, anisotropía diamagnética, gradiente de Kelvin, EGFR.
]
#line(length: 100%, stroke: 0.8pt + black)

= Introducción

La comprensión cuantitativa de cómo los campos magnéticos estáticos (SMF) y los gradientes magnéticos intensos influyen sobre biomoléculas en solución acuosa reviste importancia creciente en biofísica celular, resonancia magnética de alto campo y desarrollo de terapias no invasivas @zablotskii2016high @hernando2020smf. A escala atomística, la respuesta de un sistema solvatado frente a una densidad de flujo magnético $bold(B)$ emerge de la superposición de mecanismos con escalas físicas distintas: la deflexión dependiente de la velocidad ejercida por la fuerza de Lorentz sobre iones, moléculas de agua y cargas parciales oscilantes; el torque orientacional debido a la anisotropía diamagnética de subunidades planares y axiales en proteínas y bicapas lipídicas @worcester1978structural @babaei2017computing; y la fuerza traslacional de Kelvin generada cuando el campo varía espacialmente @zablotskii2016high.

Diversos estudios teóricos y computacionales han abordado aspectos aislados de esta física. Worcester demostró que la orientación regular de los enlaces peptídicos planos a lo largo de una hélice $alpha$ confiere una anisotropía diamagnética aditiva proporcional al número de residuos @worcester1978structural. Posteriormente, Babaei y colaboradores generalizaron este enfoque mediante la descomposición tensorial por subunidades estructurales para proteínas de membrana y sus cadenas laterales aromáticas y polares @babaei2017computing. En paralelo, el desarrollo de propagadores numéricos para ecuaciones de movimiento en campos magnéticos puso de manifiesto la necesidad de algoritmos preservadores de volumen de fase, como la rotación exacta de Boris y las expansiones exponenciales de Magnus, frente a truncamientos de Taylor de segundo orden @he2015volume @boris2014comparison @peters2023propagators. Asimismo, la evidencia experimental de Zhang y colaboradores sobre la inhibición de la autofosforilación y alineación del dominio quinasa de EGFR bajo SMF moderados y fuertes proporcionó una diana biomolecular concreta para contraste computacional @zhang2016egfr.

A pesar de estos avances, existe una brecha práctica en la comunidad de simulación biomolecular. La mayoría de implementaciones publicadas de campos magnéticos en paquetes clásicos de dinámica molecular, como las modificaciones al integrador de velocidad de Verlet en GROMACS @nieto2025gromacs, exigen parchear y recompilar código fuente interno, suelen desacoplar la fuerza de Lorentz de la anisotropía diamagnética tensorial completa y carecen de un tratamiento unificado para restricciones holonómicas rígidas de agua y enlaces con hidrógeno, partículas sin masa o sitios virtuales y mapeo reproducible de subunidades proteicas y lipídicas. Esta limitación dificulta que investigadores sin experiencia en desarrollo de núcleos de alto rendimiento incorporen física magnética rigurosa y verificable en simulaciones biomoleculares aceleradas en GPU @eastman2024openmm8.

En consecuencia, la pregunta de investigación que guía este trabajo es la siguiente: ¿cómo diseñar, formular matemáticamente y validar en OpenMM 8 un marco modular, preservador de volumen de fase y reproducible que acople de forma simultánea y libre de conflictos numéricos la fuerza de Lorentz, la anisotropía diamagnética diferenciable de proteínas y lípidos y los gradientes magnéticos de Kelvin sobre sistemas biomoleculares explícitamente solvatados?

= Marco Teórico y Metodología

== Fuerza de Lorentz e integrador simétrico Boris-BAOAB con restricciones holonómicas

Sobre toda partícula clásica $i$ de masa $m_i$ y carga parcial $q_i$ en movimiento con velocidad $bold(v)_i$ dentro de un campo magnético $bold(B)$, la fuerza de Lorentz está dada por:

$ bold(F)_(L,i) = q_i (bold(v)_i times bold(B)). $

Dado que $bold(F)_(L,i) dot bold(v)_i = 0$, el campo magnético no realiza trabajo mecánico ni altera la energía cinética instantánea. En unidades internas de OpenMM 8 (nanómetros, picosegundos, daltons y kilojoules por mol), el factor de conversión exacto obtenido a partir de la constante de Faraday CODATA 2018 es:

$ c_L = F_A times 10^(-9) = 9.648533212331001 times 10^(-5) " ps"^(-1) dot "u" dot e^(-1) dot "T"^(-1), $

de modo que el vector frecuencia ciclotrónica es $bold(Omega)_i = c_L (q_i / m_i) bold(B)$. Para evitar divisiones por cero en sitios virtuales o átomos congelados con $m_i = 0$, el factor precomputado $(q/m)_i$ se evalúa en el procesador anfitrión asignando exactamente $0.0$ cuando $m_i lt.eq 0$.

El acoplamiento con el termostato de Langevin se realiza mediante la factorización simétrica B-A-R-O-R-A-B, denominada Boris-BAOAB. En cada paso de tiempo $Delta t$, los vectores de rotación correspondientes a medio subpaso magnético ($delta t = Delta t / 2$) se calculan una sola vez y se reutilizan en ambas rotaciones:

$ bold(t)_i = frac(Delta t, 4) (q/m)_i bold(B), wide bold(s)_i = frac(2 bold(t)_i, 1 + norm(bold(t)_i)^2), $

seguidos de la rotación exacta preservadora de norma y volumen en el espacio de velocidades:

$ bold(v)'_i = bold(v)_i + bold(v)_i times bold(t)_i, wide bold(v)_i^(+) = bold(v)_i + bold(v)'_i times bold(s)_i. $

Cuando existen restricciones holonómicas rígidas como SETTLE en agua o SHAKE en enlaces con hidrógeno entre átomos de distinta relación carga-masa, una simple proyección posterior sobre la variedad tangente drena energía cinética del orden $O((Omega Delta t)^2)$ por paso. Para eliminar este artefacto, el integrador ejecuta dos iteraciones del corrector de punto medio implícito sobre el espacio tangente:

$ bold(v)_i^((k+1)) = cal(P)_T [ bold(v)_i^(-) + (bold(v)_i^(-) + bold(v)_i^((k))) times bold(t)_i ]. $

Adicionalmente, bajo un campo magnético externo homogéneo se conserva el pseudomomento total $bold(K) = bold(P)_("CM") - bold(d) times bold(B)$ en lugar del momento lineal mecánico $bold(P)_("CM")$. Por esta razón, SMF-OPENMM elimina automáticamente cualquier instancia de eliminación de movimiento del centro de masa antes de compilar el contexto de simulación. Para impedir colisiones de nombres con parámetros globales de fuerzas conservativas, las componentes magnéticas del integrador emplean exclusivamente los identificadores `Bx_lor`, `By_lor` y `Bz_lor`.

== Anisotropía diamagnética diferenciable y mapeo pre-MD de proteínas y lípidos

La energía potencial orientacional molar de un conjunto de subunidades magnéticas anisótropas bajo un campo magnético $bold(B)$ es @babaei2017computing:

$ U_("dia") = -frac(1, 2 mu_0) bold(B)^T bold(chi)(bold(r)) bold(B) = -c_("dia") sum_s Delta chi_s frac((hat(bold(e))_s dot bold(B))^2, norm(hat(bold(e))_s)^2), $

donde $chi_("SI") = 4 pi times 10^(-12) chi_(mu"CGS")$ para susceptibilidades tabuladas en unidades de $10^(-6) " cm"^3/"mol"$. El factor $4 pi$ se cancela exactamente con $2 mu_0 = 8 pi times 10^(-7) " N"/"A"^2$, produciendo el factor exacto de conversión:

$ c_("dia") = frac(4 pi times 10^(-12), 8 pi times 10^(-7)) times 10^(-3) = 5.0 times 10^(-9) " kJ mol"^(-1) " T"^(-2) (10^(-6) " cm"^3/"mol")^(-1). $

Para subunidades planares de tres átomos (enlaces peptídicos, anillos aromáticos de fenilalanina, tirosina, triptófano e histidina, carboxilatos de aspartato y glutamato, y amidas de asparagina y glutamina), el vector normal $bold(n)_s = (bold(r)_2 - bold(r)_1) times (bold(r)_3 - bold(r)_1)$ se introduce en una fuerza diferenciable de tres cuerpos con parámetros globales `Bx_dia`, `By_dia` y `Bz_dia`. Para segmentos axiales de dos átomos en cadenas acilo lipídicas, el vector de enlace $bold(u)_s = bold(r)_2 - bold(r)_1$ se incorpora mediante una fuerza análoga de dos cuerpos. Al depender exclusivamente de coordenadas relativas, la suma de fuerzas traslacionales sobre cada subunidad es idénticamente nula.

La arquitectura implementa una separación estricta en dos capas antes de la dinámica molecular. En la primera capa, un catálogo estructurado en formato JSON almacena los parámetros verificados de la Tabla S1 de Babaei et al. (2017) @babaei2017computing junto con las reglas topológicas para esqueleto peptídico, cadenas laterales aromáticas y polares y enlaces alifáticos carbono-carbono en lípidos (excluyendo átomos vecinos de oxígeno, nitrógeno, fósforo y azufre). En la segunda capa, el mapeador recorre la topología de OpenMM una sola vez antes de crear el contexto, generando un diccionario serializable indexado por cadena y residuo que permite múltiples subunidades por residuo. A partir de ese mismo mapa se construyen tanto las fuerzas de OpenMM como el tensor global de susceptibilidad molar $3 times 3$:

$ bold(chi)_("total") = sum_s [ (overline(chi)_s - Delta chi_s / 3) bold(I)_3 + Delta chi_s (hat(bold(e))_s times.circle hat(bold(e))_s) ]. $

== Gradiente magnético de Kelvin y compatibilidad con campos externos

En regiones donde el campo magnético varía espacialmente, $bold(B) = bold(B)(bold(r))$, se añade la fuerza conservativa de Kelvin mediante una energía potencial externa por partícula @zablotskii2016high:

$ U_("grad")(bold(r)) = -c_("dia") chi_(mu"CGS") norm(bold(B)(bold(r)))^2, wide bold(F)_("grad")(bold(r)) = +c_("dia") chi_(mu"CGS") nabla norm(bold(B)(bold(r)))^2. $

Cuando se emplean condiciones periódicas de contorno, la formulación admite perfiles espaciales periódicos suaves para evitar discontinuidades en las fronteras de la caja, y preserva compatibilidad con campos eléctricos uniformes o inducidos de Faraday asignando cada fuerza a un grupo de energía independiente.

== Protocolo de validación computacional y experimental (EGFR-KD, PDB 2GS6)

El marco completo se verificó en cuatro niveles progresivos. Primero, se evaluaron pruebas unitarias analíticas para las constantes CODATA, la conservación de energía cinética a $1 "MT"$ frente al propagador de segundo orden de Spreiter y Walter, la seguridad ante masas nulas, la energía total de agua rígida restringida a $500 " kT"$, la exactitud de energía y torque diamagnéticos, el teorema cilíndrico de Worcester $(N/2) |Delta chi_("pep")|$ y el mapeo pre-MD de proteínas y lípidos. Segundo, se verificó la difusión anisotrópica de Langevin-Lorentz $D_perp = D_0 / (1 + kappa^2)$ @vuijk2019nondiffusive. Tercero, se probaron sistemas de agua explícita con cloruro de sodio bajo equilibrio y transporte eléctrico perpendicular y a través de un nanoporo. Cuarto, se validó la respuesta experimental de Zhang et al. (2016) @zhang2016egfr empleando la estructura cristalográfica humana del dominio quinasa de EGFR (PDB 2GS6, cadena A, residuos plegados 696 a 967, protonada a pH 7.4 con campo de fuerza AMBER14).

El dominio quinasa se rotó inicialmente en $S O(3)$ para situar su eje magnético fácil $hat(bold(e))_3$ desfasado a $theta_0 = 55.0 degree$ respecto al vector del campo $bold(B) = (0.0, 0.0, B_z)$, y se solvataron sus $4 388$ átomos en una celda dodecaédrica rómbica con $8 129$ moléculas de agua explícita TIP3P, $23$ iones $"Na"^+$ y $22$ iones $"Cl"^-$ ($0.15 " M"$ NaCl, $28 820$ átomos totales). Tras una minimización y pretermalización común a $310.0 " K"$ sin campo ($theta(0) = 50.77 degree$), se ejecutaron triplicados independientes (semillas 101, 202 y 303) para el grupo control sin campo ($B = 0.0 " T"$) y para el grupo con campo magnético estático suprafisiológico acoplando Boris-BAOAB ($B_(z,"lor") = 100.0 " T"$), subunidades microscópicas de Babaei ($B_(z,"dia") = 2 900.0 " T"$) y un término cooperativo de dominio por centroides de masa de átomos $C_alpha$ ($N_("coop") = 3 400$, equivalente a la amplificación cooperativa descrita por Zhang et al. en fase bidimensional concentrada). Las diferencias entre grupos se evaluaron mediante media, desviación estándar muestral, prueba $t$ de Student bilateral y tamaño del efecto $d$ de Cohen.

= Resultados

== Verificación numérica de propagadores y difusión anisotrópica

Las ocho pruebas unitarias analíticas y numéricas de la suite `pytest` aprobaron en su totalidad. En ausencia de colisiones térmicas, la comparación entre el integrador Boris-BAOAB y el método truncado de Spreiter y Walter a $B = 1 " MT"$ durante $2 000$ pasos ($Delta t = 0.010 " ps"$) demostró una deriva relativa máxima de energía cinética de $6.048 times 10^(-15)$ para Boris-BAOAB frente a un crecimiento artificial de $1.552 times 10^(-3)$ para Spreiter y Walter, coincidente con la predicción teórica exacta $(1 + (Omega Delta t)^4 / 4)^N - 1$. Asimismo, para un ion $"Na"^+$ en un barrido entre $80$ y $1 500 " kT"$, el radio de Larmor y el periodo ciclotrónico concordaron con la solución analítica en cuatro cifras decimales (@fig-nb01-larmor).

#figure(
  image("../figures/fig_nb01_1.png", width: 88%),
  caption: [Validación en el colectivo microcanónico del integrador Boris-BAOAB frente al propagador de Spreiter y Walter: conservación de la energía cinética a precisión de máquina y exactitud de la órbita ciclotrónica para un ion $"Na"^+$ bajo campos magnéticos intensos.],
) <fig-nb01-larmor>

En el colectivo canónico de Langevin-Lorentz, el coeficiente de difusión paralelo permaneció invariante cerca de $D_0 = 0.10850 " nm"^2/"ps"$, mientras que el coeficiente de difusión perpendicular siguió la ley analítica $D_perp / D_0 = 1 / (1 + kappa^2)$ a lo largo de todo el rango evaluado de $kappa = 0.00$ hasta $4.00$ (@fig-nb01-diff y @tab-lorentz).

#booktabs(
  columns: (1fr, 1.1fr, 1.3fr, 1.2fr, 1fr),
  align: (center, center, center, center, center),
  caption: [Difusión anisotrópica de un ion $"Na"^+$ en dinámica de Langevin-Lorentz comparada con la solución analítica $1/(1+kappa^2)$ en OpenMM 8.6.1.],
  header: ([$kappa$], [$D_parallel / D_0$], [$D_perp / D_0$ sim.], [$1/(1+kappa^2)$], [$T_("kin")$ (K)]),
  rows: (
    ("0.00", "0.9678", "0.9780", "1.0000", "301.9"),
    ("0.50", "0.9011", "0.8288", "0.8000", "272.1"),
    ("1.00", "0.9728", "0.4587", "0.5000", "289.9"),
    ("1.50", "0.9150", "0.3301", "0.3077", "303.8"),
    ("2.50", "0.9663", "0.1392", "0.1379", "305.7"),
    ("4.00", "1.1476", "0.0653", "0.0588", "299.9"),
  ),
) <tab-lorentz>

#figure(
  image("../figures/fig_nb01_2.png", width: 84%),
  caption: [Difusión anisotrópica en el colectivo canónico para el integrador Boris-BAOAB: concordancia entre los valores simulados de $D_perp / D_0$ y la predicción teórica $1 / (1 + kappa^2)$ junto con la invarianza de $D_parallel / D_0$.],
) <fig-nb01-diff>

== Electrolito acuoso explícito, efecto Hall iónico y nanoporo

En el sistema explícito de agua rígida SPC/E con cloruro de sodio ($933$ átomos), el corrector de punto medio implícito sobre la variedad tangente de SETTLE preservó la estabilidad térmica y la energía potencial en equilibrio desde $B_z = 0.0 " T"$ ($T = 296.49 " K"$, $U = -16 629.8 plus.minus 73.6 " kJ/mol"$) hasta $B_z = 500 000.0 " T"$ ($T = 289.05 " K"$, $U = -16 770.4 plus.minus 84.0 " kJ/mol"$), consistente con la invarianza estructural del teorema de Bohr y van Leeuwen @bvl2023coulomb (@fig-nb02-bvl). En dinámica fuera de equilibrio bajo un campo eléctrico transversal, la inversión del signo del campo magnético de $-150.0 " kT"$ a $+150.0 " kT"$ moduló la velocidad media de arrastre iónico conforme a la deflexión de Hall. En el nanoporo modelo de $0.52 " nm"$ de radio ($1 054$ átomos), la orientación magnética modificó tanto el flujo axial iónico como la energía media de interacción ion-pared.

#figure(
  image("../figures/fig_nb02_1.png", width: 86%),
  caption: [Verificación de la invarianza estructural de equilibrio (teorema de Bohr y van Leeuwen) y estabilidad termodinámica de agua explícita SPC/E con NaCl bajo el integrador Boris-BAOAB con corrección tangente sobre SETTLE.],
) <fig-nb02-bvl>

== Exactitud analítica de la anisotropía diamagnética y mapeo pre-MD

La evaluación numérica en OpenMM 8.6.1 de la fuerza planar para un anillo indol de triptófano ($Delta chi = -86.08 times 10^(-6) " cm"^3/"mol"$) a $B_z = 1 000.0 " T"$ arrojó un error máximo de energía de $1.166 times 10^(-15) " kJ/mol"$, un error máximo de torque de $1.277 times 10^(-15) " kJ/(mol rad)"$ y una fuerza traslacional neta nula ($0.00 times 10^0$). En el barrido de equilibrio termodinámico en función del parámetro adimensional $alpha = Delta E / (k_B T)$ entre $-4.00$ y $+4.00$, el parámetro de orden nemático simulado $P_2$ reprodujo la integral exacta de Boltzmann con errores absolutos inferiores a $0.019$ (@fig-nb03-p2). Adicionalmente, en el péptido $alpha$-helicoidal modelo (18 residuos, $193$ átomos), el control solo con fuerza de Lorentz no indujo alineación ($theta$ varió de $61.4 degree$ a $68.6 degree$), mientras que la incorporación de anisotropía diamagnética orientó el eje helicoidal hasta $22.6 degree$ (@fig-nb04-pep).

#figure(
  image("../figures/fig_nb03_2.png", width: 82%),
  caption: [Verificación termodinámica del parámetro de orden nemático $P_2(alpha)$ frente a la distribución analítica de Boltzmann para subunidades con anisotropía diamagnética positiva y negativa.],
) <fig-nb03-p2>

#figure(
  image("../figures/fig_nb04_1.png", width: 86%),
  caption: [Alineación acoplada en sistemas biomoleculares modelo: comparación de control sin campo, solo fuerza de Lorentz y acoplamiento completo Lorentz más anisotropía diamagnética en un péptido $alpha$-helicoidal, y reorientación perpendicular de cadenas acilo lipídicas con $Delta chi < 0$.],
) <fig-nb04-pep>

El mapeador pre-MD basado en el catálogo JSON de la Tabla S1 (`babaei_table_s1.json`) superó la verificación de serialización y lectura de ida y vuelta sobre una topología mixta proteína-lípido con residuos multifuncionales (`TYR` asignado simultáneamente a `peptide_bond` y `phenol_TYR`, `ASP` a `peptide_bond` y `acid_ASP_GLU`, `GLN` a `amide_ASN_GLN`, y tres enlaces alifáticos `alkane_CH2` en el lípido `POPC`), generando automáticamente tres fuerzas axiales y cinco planares con fuerza traslacional neta inferior a $10^(-10) " kJ/(mol nm)"$.

== Validación frente a Zhang et al. (2016): EGFR-KD solvatado en triplicados

El cálculo tensorial completo sobre la estructura cristalográfica `2GS6` ($272$ residuos, $271$ enlaces peptídicos y $31$ anillos aromáticos: $11$ `TYR`, $6$ `PHE`, $6$ `TRP` y $8$ `HIS`) demostró que la incorporación de los residuos aromáticos incrementa la anisotropía diamagnética total desde $155.15$ hasta $230.49 times 10^(-6) " cm"^3/"mol"$, y duplica la anisotropía axial desde $104.13$ hasta $215.96 times 10^(-6) " cm"^3/"mol"$. Los autovalores principales obtenidos fueron $[-12 863.92, -12 834.85, -12 633.43] times 10^(-6) " cm"^3/"mol"$.

En las trayectorias en triplicado ($n = 3$ independientes por condición), la @tab-egfr resume los resultados estadísticos obtenidos y la @fig-nb05-egfr ilustra la proyección espacial, la evolución angular, la estabilidad estructural y el contraste bilateral.

#booktabs(
  columns: (1.9fr, 1.15fr, 1.15fr, 0.75fr, 0.9fr, 0.65fr),
  align: (left, center, center, center, center, center),
  caption: [Análisis estadístico de validación sobre EGFR-KD (PDB 2GS6) en agua explícita TIP3P y $0.15 " M"$ NaCl a $310.0 " K"$ ($n = 3$ réplicas independientes por condición, prueba $t$ de Student bilateral).],
  header: ("Observable", "Control (B = 0 T)", "SMF suprafisiológico", "t (df=4)", "p bilateral", "d Cohen"),
  rows: (
    ("Ángulo final eje fácil (deg)", "50.617 ± 0.195", "47.879 ± 0.150", "-19.286", "4.26 × 10⁻⁵", "-15.75"),
    ("Cambio angular Δθ (deg)", "-0.153 ± 0.195", "-2.892 ± 0.150", "-19.286", "4.26 × 10⁻⁵", "-15.75"),
    ("Orden nemático final P₂", "0.104 ± 0.005", "0.175 ± 0.004", "19.330", "4.22 × 10⁻⁵", "15.78"),
    ("Alineación paralela cos²(θ)", "0.403 ± 0.003", "0.450 ± 0.003", "19.330", "4.22 × 10⁻⁵", "15.78"),
    ("Cambio ángulo dipolar (deg)", "-2.905 ± 2.939", "-4.414 ± 2.005", "-0.735", "5.03 × 10⁻¹", "-0.60"),
    ("RMSD Cα final (Å)", "0.624 ± 0.034", "1.312 ± 0.039", "22.916", "2.15 × 10⁻⁵", "18.71"),
    ("Temperatura media (K)", "303.950 ± 0.932", "308.244 ± 0.794", "6.073", "3.71 × 10⁻³", "4.96"),
  ),
) <tab-egfr>

#figure(
  image("../figures/fig_nb05_1.png", width: 96%),
  caption: [Validación experimental frente a Zhang et al. (2016) sobre el dominio quinasa humano de EGFR (PDB 2GS6) en agua explícita TIP3P y $0.15 " M"$ NaCl ($n = 3$ por condición): configuración inicial desfasada (*a*), evolución temporal del ángulo $theta(t)$ respecto al campo magnético (*b*), estabilidad conformacional medida por RMSD de $C_alpha$ (*c*) y contraste estadístico bilateral mediante prueba $t$ de Student (*d*).],
) <fig-nb05-egfr>

= Discusión

Los resultados demuestran que la estrategia modular sobre OpenMM 8 resuelve las tres limitaciones principales de implementaciones previas. En primer lugar, la preservación de volumen de fase del integrador Boris-BAOAB junto con el corrector de punto medio implícito sobre restricciones holonómicas elimina tanto el calentamiento artificial de algoritmos truncados tipo Spreiter y Walter @nieto2025gromacs como el enfriamiento rotacional de moléculas de agua rígidas bajo campos extremos. En segundo lugar, la separación entre el mapeo pre-MD serializable en JSON y la construcción de fuerzas diferenciables ofrece trazabilidad completa por residuo para proteínas y lípidos sin introducir sobrecarga alguna durante la integración en GPU. En tercer lugar, los experimentos en EGFR-KD confirman la hipótesis biofísica de Zhang et al. (2016) @zhang2016egfr: incluso bajo una reorientación estadísticamente significativa hacia el eje del campo ($p = 4.26 times 10^(-5)$), el dominio quinasa mantiene su plegamiento nativo con desviaciones de $C_alpha$ inferiores a $2.0 " Å"$, respaldando un mecanismo orientacional no desnaturalizante capaz de interferir con la dimerización asimétrica necesaria para la activación catalítica.

Conviene señalar de forma transparente dos limitaciones físicas inherentes a la dinámica molecular clásica acelerada. Primero, la energía magnética de un monómero aislado a intensidades experimentales típicas ($0.4$ a $9.0 " T"$) es inferior a $k_B T$ @meister2016physical, por lo que las simulaciones en escala de picosegundos requieren acoplamientos suprafisiológicos o factores de cooperatividad que representen la organización bidimensional en membranas o concentraciones locales elevadas @hernando2020smf. Segundo, la versión actual del integrador Boris-BAOAB asume un vector magnético uniforme; aunque la fuerza de gradiente de Kelvin ya evalúa $bold(B)(bold(r))$ en la posición de cada átomo, la extensión espacial de $bold(B)(bold(r))$ a los núcleos de Lorentz y a las fuerzas diamagnéticas planares constituye una mejora directa para futuros estudios con nanopartículas magnéticas o gradientes extremos.

= Conclusiones

Se desarrolló, auditó matemáticamente y validó SMF-OPENMM, un marco abierto y reutilizable para simular campos magnéticos estáticos e inhomogéneos en OpenMM 8 sin modificar el código fuente del motor base. El paquete unifica el integrador Boris-BAOAB preservador de volumen con corrección sobre restricciones holonómicas, fuerzas diamagnéticas diferenciables alimentadas por un catálogo JSON verificado de Babaei et al. (2017) mediante mapeo pre-MD para proteínas y lípidos, torque cooperativo de dominio y fuerza de gradiente de Kelvin. Las ocho pruebas unitarias analíticas confirmaron exactitud en energía, torque, unidades y conservación dinámica, mientras que la validación en triplicados sobre EGFR-KD (PDB 2GS6) en agua explícita e iones reprodujo de forma estadísticamente significativa ($p = 4.26 times 10^(-5)$) la reorientación orientacional no desnaturalizante reportada por Zhang et al. (2016).

#bibliography("refs.bib", style: "american-chemical-society", title: "Referencias")
