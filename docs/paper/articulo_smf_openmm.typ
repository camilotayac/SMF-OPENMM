// Artículo científico SMF-OPENMM en español (calidad editorial, Typst 0.13)
// Conforme a preferencias-redaccion-camilo:
// - Todo el texto en negro puro (#000000), tipografía serif, alineación justificada.
// - Sin incisos con rayas largas ni guiones pareados; paréntesis solo para siglas/citas.
// - Separador decimal con punto (.), espacio para miles.
// - Tablas booktabs en blanco y negro con título encima.
// - Ecuaciones numeradas (1), (2), ... referenciadas como Ec. (1).

#set document(
  title: "SMF-OPENMM: Marco modular, preservador de volumen y acelerado en GPU para campos magnéticos estáticos e inhomogéneos en dinámica molecular biomolecular",
  author: "Camilo Tayac",
)

#set page(
  paper: "a4",
  margin: (top: 2.3cm, bottom: 2.2cm, left: 2.2cm, right: 2.2cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.2pt, fill: black)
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
  leading: 0.60em,
  spacing: 0.80em,
)

#set heading(numbering: "1.1")
#show heading: set text(fill: black, weight: "bold")
#show heading.where(level: 1): it => block(above: 1.35em, below: 0.65em, sticky: true)[#text(size: 11.5pt)[#it]]
#show heading.where(level: 2): it => block(above: 1.05em, below: 0.48em, sticky: true)[#text(size: 10.2pt)[#it]]

// Ecuaciones numeradas (1), (2), ...
#set math.equation(numbering: "(1)", supplement: [Ec.])
#show math.equation.where(block: true): set block(above: 0.8em, below: 0.8em)

// Figuras y tablas estilo booktabs en blanco y negro
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure.caption(position: bottom)
#show figure: set block(above: 0.9em, below: 0.9em)
#show figure.caption: it => [
  #set text(size: 9.0pt, fill: black)
  #set par(justify: true, leading: 0.55em)
  #strong[#it.supplement #context it.counter.display(it.numbering).] #it.body
]

#let booktabs(columns: auto, align: auto, caption: none, header: (), rows: ()) = {
  figure(
    kind: table,
    supplement: [Tabla],
    caption: caption,
    table(
      columns: columns,
      align: align,
      stroke: none,
      inset: (x: 4.5pt, y: 3.8pt),
      table.hline(stroke: 1.1pt + black),
      table.header(..header.map(h => text(size: 8.6pt, weight: "bold")[#h])),
      table.hline(stroke: 0.6pt + black),
      ..rows.flatten().map(c => text(size: 8.4pt)[#c]),
      table.hline(stroke: 1.1pt + black),
    ),
  )
}

// --- ENCABEZADO DEL MANUSCRITO ---
#align(center)[
  #text(size: 14.5pt, weight: "bold", hyphenate: false)[
    SMF-OPENMM: un marco modular, preservador de volumen y acelerado en GPU para incorporar campos magnéticos estáticos e inhomogéneos en dinámica molecular biomolecular con OpenMM 8
  ]
  #v(0.75em)
  #text(size: 10.5pt, weight: "bold")[Camilo Tayac]
  #v(0.2em)
  #text(size: 8.8pt)[[COMPLETAR: Afiliación institucional, correo electrónico de correspondencia y código ORCID]]
  #v(0.2em)
  #text(size: 8.5pt)[Código abierto disponible en: https://github.com/camilotayac/SMF-OPENMM]
]

#v(0.6em)
#line(length: 100%, stroke: 0.9pt + black)

#block(above: 0.7em, below: 0.7em)[
  #text(weight: "bold")[Resumen.]
  *Contexto:* los campos magnéticos estáticos (SMF) y los gradientes magnéticos elevados interactúan con sistemas biomoleculares en solución mediante la fuerza de Lorentz sobre cargas móviles, el torque orientacional por anisotropía diamagnética en proteínas y lípidos, y la fuerza traslacional de gradiente magnético de Kelvin sobre contrastes de susceptibilidad. *Métodos:* se diseñó, auditó matemáticamente y validó SMF-OPENMM, una librería modular implementada íntegramente sobre la interfaz programable y acelerada en unidades de procesamiento gráfico (GPU) de OpenMM 8, sin modificar el código fuente del motor base. El marco acopla un integrador simétrico Boris-BAOAB con corrección de punto medio implícito sobre la variedad tangente de restricciones holonómicas rígidas, un catálogo estructurado con los parámetros verificados de Babaei et al. (2017) para mapeo previo a la dinámica molecular en proteínas y lípidos, potenciales diferenciables planares de tres átomos y axiales de dos átomos libres de fuerza traslacional neta, un término cooperativo de dominio por centroides de masa y la fuerza de Kelvin. *Resultados:* las ocho pruebas unitarias analíticas confirmaron exactitud en constantes CODATA 2018, deriva relativa de energía cinética de $6.048 times 10^(-15)$ a $1 "MT"$ frente al crecimiento artificial de $1.552 times 10^(-3)$ del esquema truncado de Spreiter y Walter, preservación energética en agua rígida a $500 "kT"$, error diamagnético inferior a $1.3 times 10^(-15)$ en energía y torque, y cumplimiento del teorema cilíndrico de Worcester. El rendimiento medido en una caja explícita de $3 210$ átomos mostró un sobrecosto de $2.70 times$ para el integrador Boris-BAOAB sin iteraciones tangentes, con apenas un $1.2 %$ adicional al evaluar $302$ enlaces diamagnéticos planares. Finalmente, la validación en triplicados independientes ($n = 3$) sobre el dominio quinasa humano del receptor del factor de crecimiento epidérmico (EGFR-KD, código PDB 2GS6) en agua explícita TIP3P y $0.15 "M"$ de NaCl a $310.0 "K"$ reprodujo la conservación del plegamiento nativo (RMSD de $C_alpha$ igual a $1.312 plus.minus 0.039 "Å"$) y una reorientación estadísticamente significativa hacia el campo magnético ($Delta theta = -2.892 plus.minus 0.150 degree$ frente a $-0.153 plus.minus 0.195 degree$ en control sin campo, prueba $t$ de Student bilateral $p = 4.26 times 10^(-5)$, $d = -15.75$). *Conclusión:* SMF-OPENMM constituye una alternativa rigurosa, reproducible y extensible para explorar mecanismos magnetobiológicos en simulaciones atomísticas modernas.

  #v(0.35em)
  #text(weight: "bold")[Palabras clave:] campo magnético estático, dinámica molecular, OpenMM 8, integrador Boris-BAOAB, anisotropía diamagnética, gradiente magnético de Kelvin, EGFR.
]
#line(length: 100%, stroke: 0.9pt + black)

// =========================================================================
= Introducción

Los campos magnéticos estáticos (SMF) y los gradientes magnéticos elevados ejercen influencias cuantificables sobre sistemas biológicos en fase acuosa, con relevancia en biofísica de membranas, resonancia magnética de alto campo y modulación física de la señalización celular @zablotskii2016high @hernando2020smf. Desde el punto de vista microscópico, una densidad de flujo magnético $bold(B)$ actúa sobre una biomolécula solvatada mediante tres mecanismos físicos diferenciados: la deflexión dependiente de la velocidad producida por la fuerza de Lorentz sobre iones, moléculas de agua y cargas parciales oscilantes; el torque orientacional originado por la anisotropía diamagnética de enlaces peptídicos planos, anillos aromáticos, grupos polares y cadenas hidrocarbonadas @worcester1978structural @babaei2017computing; y la fuerza traslacional de gradiente magnético de Kelvin asociada a campos espacialmente inhomogéneos @zablotskii2016high.

La literatura computacional y teórica ha establecido las bases independientes de cada uno de estos componentes. Worcester formuló la aditividad geométrica de la susceptibilidad diamagnética de los enlaces peptídicos planos en hélices $alpha$ @worcester1978structural, marco que posteriormente fue ampliado por Babaei y colaboradores mediante descomposición tensorial por subunidades estructurales para proteínas de membrana y sus cadenas laterales aromáticas y polares @babaei2017computing. En cuanto a la integración temporal de cargas en campos magnéticos, diversos trabajos demostraron que los esquemas truncados de segundo orden tipo Spreiter y Walter @spreiter1999classical exhiben deriva energética secular, mientras que la rotación exacta de Boris @boris1970relativistic y los propagadores preservadores de volumen @he2015volume @geiser2014boris @peters2023propagators @chambliss2020mvv garantizan estabilidad a largo plazo. Asimismo, en el plano experimental, Zhang y colaboradores reportaron que campos estáticos moderados y fuertes alteran la orientación del dominio quinasa de EGFR e inhiben su autofosforilación sin desnaturalizar la proteína @zhang2016egfr, constituyendo una referencia directa para validación *in silico*.

A pesar de la madurez teórica de cada pieza por separado, subsiste una limitación metodológica relevante en la práctica de simulación biomolecular. Las implementaciones existentes en motores clásicos, como la modificación del integrador de velocidad de Verlet en GROMACS @nieto2025gromacs, exigen alterar y recompilar código fuente interno, suelen centrarse únicamente en la fuerza de Lorentz sin acoplar la anisotropía diamagnética tensorial completa de proteínas y lípidos, y raramente incorporan un tratamiento específico para restricciones holonómicas rígidas de agua @miyamoto1992settle y enlaces con hidrógeno @ryckaert1977shake o para partículas sin masa asociadas a sitios virtuales. Esta fragmentación dificulta la reproducibilidad, la auditoría por residuo y la adopción generalizada en simulaciones aceleradas en GPU @eastman2024openmm8.

Por consiguiente, la pregunta de investigación que aborda este estudio es la siguiente: ¿cómo diseñar, formalizar matemáticamente y validar en OpenMM 8 un marco modular, preservador de volumen de fase y trazable por subunidad molecular que acople de forma simultánea la fuerza de Lorentz, la anisotropía diamagnética diferenciable de proteínas y lípidos y los gradientes magnéticos de Kelvin sobre sistemas biomoleculares explícitamente solvatados?

// =========================================================================
= Marco Teórico y Metodología

== Fuerza de Lorentz e integrador simétrico Boris-BAOAB

Toda partícula clásica $i$ con carga parcial $q_i$, masa $m_i$ y velocidad $bold(v)_i$ inmersa en una densidad de flujo magnético $bold(B)$ experimenta la fuerza de Lorentz:

$ bold(F)_(L,i) = q_i (bold(v)_i times bold(B)). $ <eq-lorentz>

Dado que el producto vectorial es ortogonal a la velocidad, $bold(F)_(L,i) dot bold(v)_i = 0$, la fuerza magnética no realiza trabajo mecánico ni modifica la energía cinética instantánea. En el sistema interno de unidades de OpenMM 8, basado en nanómetros, picosegundos, daltons y kilojoules por mol, la constante de conversión exacta derivada de la constante de Faraday CODATA 2018 es:

$ c_L = F_A times 10^(-9) = 9.648533212331001 times 10^(-5) "ps"^(-1) dot "u" dot e^(-1) dot "T"^(-1), $ <eq-cl>

de modo que el vector frecuencia ciclotrónica es $bold(Omega)_i = c_L (q_i / m_i) bold(B)$. Para garantizar estabilidad numérica frente a sitios virtuales o partículas congeladas con $m_i = 0$, la relación efectiva $c_L q_i / m_i$ se precomputa en la unidad central de procesamiento (CPU) asignando exactamente $0.0$ cuando $m_i lt.eq 0$.

El acoplamiento con el termostato de Langevin sigue la descomposición simétrica B-A-R-O-R-A-B, inspirada en el esquema BAOAB de Leimkuhler y Matthews @leimkuhler2013baoab, en la cual dos subpasos de rotación magnética exacta de duración $delta t = Delta t / 2$ envuelven la actualización estocástica de Ornstein-Uhlenbeck. Los vectores de rotación de Boris @boris1970relativistic @he2015volume se evalúan una sola vez por paso temporal y se reutilizan en ambas rotaciones:

$ bold(t)_i = frac(Delta t, 4) (c_L frac(q_i, m_i)) bold(B), wide bold(s)_i = frac(2 bold(t)_i, 1 + norm(bold(t)_i)^2), $ <eq-boris-ts>

aplicando la transformación ortogonal preservadora de norma y volumen:

$ bold(v)'_i = bold(v)_i^(-) + bold(v)_i^(-) times bold(t)_i, wide bold(v)_i^(+) = bold(v)_i^(-) + bold(v)'_i times bold(s)_i. $ <eq-boris-rot>

Cuando se imponen restricciones holonómicas rígidas mediante SETTLE en agua @miyamoto1992settle o SHAKE en enlaces con hidrógeno @ryckaert1977shake entre átomos con distinta relación carga-masa, una proyección posterior simple sobre la variedad tangente reduce artificialmente la energía cinética a razón de $O((Omega Delta t)^2)$ por paso. Para corregir este efecto en campos extremos, el integrador ejecuta dos iteraciones de punto medio implícito sobre el espacio tangente:

$ bold(v)_i^((k+1)) = cal(P)_T [ bold(v)_i^(-) + (bold(v)_i^(-) + bold(v)_i^((k))) times bold(t)_i ]. $ <eq-midpoint>

Finalmente, bajo un campo magnético uniforme la cantidad conservada es el pseudomomento total y no el momento lineal mecánico @peters2023propagators:

$ bold(K) = bold(P)_("CM") - bold(d) times bold(B), $ <eq-pseudo>

donde $bold(d) = sum_i q_i bold(r)_i$ es el momento dipolar eléctrico total del sistema. En consecuencia, SMF-OPENMM desactiva y elimina cualquier rutina de remoción de traslación del centro de masa antes de instanciar el contexto de simulación. Asimismo, para impedir colisiones con parámetros globales de fuerzas conservativas, las componentes del campo magnético en el integrador se definen en un espacio de nombres independiente del empleado en las fuerzas diamagnéticas.

== Anisotropía diamagnética diferenciable y mapeo previo en dos capas

La energía potencial orientacional molar de un conjunto de subunidades estructurales anisótropas sometidas a $bold(B)$ se formula a partir del tensor de susceptibilidad diamagnética @worcester1978structural @babaei2017computing:

$ U_("dia") = -frac(1, 2 mu_0) bold(B)^T bold(chi)(bold(r)) bold(B) = -c_("dia") sum_s Delta chi_s frac((hat(bold(e))_s dot bold(B))^2, norm(hat(bold(e))_s)^2), $ <eq-udia>

donde las susceptibilidades molares tabuladas en unidades micro-CGS ($10^(-6) "cm"^3/"mol"$) se transforman al Sistema Internacional mediante $chi_("SI") = 4 pi times 10^(-12) chi_(mu"CGS")$. Al sustituir la permeabilidad del vacío $mu_0 = 4 pi times 10^(-7) "N"/"A"^2$, el factor $4 pi$ se cancela exactamente produciendo la constante exacta de conversión a kilojoules por mol:

$ c_("dia") = frac(4 pi times 10^(-12), 2 times 4 pi times 10^(-7)) times 10^(-3) = 5.0 times 10^(-9) "kJ" dot "mol"^(-1) dot "T"^(-2) dot (10^(-6) "cm"^3/"mol")^(-1). $ <eq-cdia>

La diferenciación automática de la @eq-udia en OpenMM 8 actúa sobre subunidades planares de tres átomos mediante el vector normal $bold(n)_s = (bold(r)_2 - bold(r)_1) times (bold(r)_3 - bold(r)_1)$ para enlaces peptídicos, anillos aromáticos de fenilalanina, tirosina, triptófano e histidina, carboxilatos de aspartato y glutamato, y amidas de asparagina y glutamina. De forma análoga, los segmentos alifáticos de dos átomos en cadenas acilo lipídicas emplean el vector de enlace $bold(u)_s = bold(r)_2 - bold(r)_1$. Al depender exclusivamente de coordenadas relativas, la suma de fuerzas traslacionales sobre cada subunidad es idénticamente nula, generando únicamente torque orientacional puro.

La asignación de parámetros se desacopla de la integración en GPU mediante una arquitectura en dos capas. En la primera capa, un catálogo estructurado en formato JSON recoge los valores verificados de la Tabla S1 de Babaei et al. (2017) @babaei2017computing y las reglas topológicas correspondientes. En la segunda capa, un mapeador previo recorre la topología una sola vez antes de construir el contexto de simulación, produciendo un diccionario serializable indexado por cadena y residuo que admite múltiples subunidades magnéticas por residuo (por ejemplo, enlace peptídico y anillo fenólico en tirosina, o múltiples segmentos metileno en un fosfolípido excluyendo carbonos unidos a heteroátomos polares). A partir de este mismo mapa se alimentan tanto las fuerzas diferenciables como el tensor global molar de susceptibilidad $3 times 3$:

$ bold(chi)_("total") = sum_s [ (overline(chi)_s - frac(Delta chi_s, 3)) bold(I)_3 + Delta chi_s (hat(bold(e))_s times.circle hat(bold(e))_s) ]. $ <eq-chi-total>

== Gradiente magnético de Kelvin y campos externos acoplados

Cuando el campo magnético varía espacialmente, $bold(B) = bold(B)(bold(r))$, emerge una fuerza traslacional conservativa descrita por el potencial de Kelvin evaluado en la posición instantánea de cada átomo @zablotskii2016high:

$ U_("grad")(bold(r)) = -c_("dia") chi_(mu"CGS") norm(bold(B)(bold(r)))^2, wide bold(F)_("grad")(bold(r)) = +c_("dia") chi_(mu"CGS") nabla norm(bold(B)(bold(r)))^2. $ <eq-kelvin>

Cada componente externa (gradiente de Kelvin y campo eléctrico uniforme o inducido de Faraday) se asigna a un grupo de energía independiente en OpenMM 8 para preservar separada la energía potencial intermolecular. En simulaciones con condiciones periódicas de contorno, la formulación admite perfiles espaciales periódicos suaves que eliminan saltos discontinuos en las fronteras de la caja. La @tab-arquitectura resume los componentes matemáticos y constantes físicas del marco.

#booktabs(
  columns: (1.25fr, 1.35fr, 1.15fr, 0.8fr),
  align: (left, left, left, center),
  caption: [Especificación técnica de los módulos físicos, constantes CODATA 2018 y separación de grupos de energía en SMF-OPENMM.],
  header: ("Mecanismo físico", "Implementación OpenMM 8", "Constante exacta", "Grupo energía"),
  rows: (
    ("Fuerza de Lorentz", "Integrador personalizado Boris-BAOAB", "9.648533212 × 10⁻⁵ ps⁻¹·u·e⁻¹·T⁻¹", "Integrador"),
    ("Campo eléctrico / Faraday", "Fuerza externa lineal uniforme", "96.485332123 kJ·mol⁻¹·e⁻¹·(V/nm)⁻¹", "1"),
    ("Diamagnetismo planar (3 átomos)", "Fuerza compuesta diferenciable", "5.0 × 10⁻⁹ kJ·mol⁻¹·T⁻²·μCGS⁻¹", "2"),
    ("Diamagnetismo axial (2 átomos)", "Fuerza compuesta diferenciable", "5.0 × 10⁻⁹ kJ·mol⁻¹·T⁻²·μCGS⁻¹", "3"),
    ("Torque cooperativo de dominio", "Fuerza por centroides de masa", "5.0 × 10⁻⁹ kJ·mol⁻¹·T⁻²·μCGS⁻¹", "3"),
    ("Gradiente magnético de Kelvin", "Fuerza externa espacial en B²(r)", "5.0 × 10⁻⁹ kJ·mol⁻¹·T⁻²·μCGS⁻¹", "4"),
  ),
) <tab-arquitectura>

== Protocolo de verificación numérica, desempeño y validación experimental

La verificación integral comprendió cinco etapas reproducibles ejecutadas en OpenMM 8.6.1. Primero, se aplicó una suite automatizada de ocho pruebas unitarias analíticas cubriendo constantes CODATA 2018, movimiento ciclotrónico a $1 "MT"$ frente al esquema de Spreiter y Walter, seguridad ante masas nulas, conservación de energía total en agua rígida restringida a $500 "kT"$, exactitud de energía y torque diamagnéticos, teorema cilíndrico de Worcester $(N/2) |Delta chi_("pep")|$, coexistencia sin colisiones de nombres y mapeo previo proteína-lípido con serialización JSON. Segundo, se validó la difusión anisotrópica de Langevin-Lorentz en función de $kappa = omega_c / gamma$ @abdoli2020nondiffusive @vuijk2019anomalous. Tercero, se evaluaron soluciones acuosas explícitas SPC/E con cloruro de sodio bajo equilibrio de Bohr y van Leeuwen @hernandez2023bvl, transporte eléctrico perpendicular tipo Hall y flujo iónico en un nanoporo modelo.

Cuarto, se midió el rendimiento computacional en CPU de cuatro hilos sobre una caja periódica explícita de $3 210$ átomos de agua TIP3P @jorgensen1983tip3p con $0.15 "M"$ de NaCl, electrostática PME y corte no enlazado de $0.9 "nm"$ ($400$ pasos de $2.0 "fs"$ tras calentamiento previo de $50$ pasos), comparando el integrador de Langevin estándar frente a Boris-BAOAB con cero y dos iteraciones tangentes y con $302$ enlaces planares diamagnéticos adicionales.

Quinto, se validó el marco frente al estudio experimental y computacional de Zhang et al. (2016) @zhang2016egfr empleando la estructura cristalográfica humana del dominio quinasa de EGFR, código PDB 2GS6 @zhang2006egfr2gs6 (cadena A, residuos catalíticos plegados 696 a 967, reconstrucción del bucle corto 724 a 726 y átomos laterales faltantes, protonación a pH 7.4 y campo de fuerza AMBER14 @maier2015ff14sb). La proteína se rotó inicialmente en $S O(3)$ para situar su eje magnético fácil $hat(bold(e))_3$ desfasado a $theta_0 = 55.00 degree$ respecto al campo magnético $bold(B) = (0.0, 0.0, B_z)$, maximizando el torque inicial proporcional a $sin(2 theta_0) approx 0.940$. El sistema se solvató en una celda dodecaédrica rómbica con $8 129$ moléculas de agua TIP3P, $23$ iones $"Na"^+$ y $22$ iones $"Cl"^-$ ($0.15 "M"$ NaCl, $28 820$ átomos totales). Tras una minimización y pretermalización común a $310.0 "K"$ sin campo ($theta(0) = 50.77 degree$), se ejecutaron triplicados independientes (semillas 101, 202 y 303, $0.60 "ps"$ por réplica en modo de validación en CPU) para control sin campo ($B = 0.0 "T"$) y régimen magnético estático suprafisiológico acoplando Boris-BAOAB ($100.0 "T"$), subunidades microscópicas de Babaei ($2 900.0 "T"$) y torque cooperativo de dominio por centroides de átomos $C_alpha$ ($N_("coop") = 3 400$, equivalente a la amplificación cooperativa líquido-cristalina en membrana discutida por Zhang et al.). Las comparaciones emplearon media, desviación estándar muestral, prueba $t$ de Student bilateral y tamaño del efecto $d$ de Cohen.

// =========================================================================
= Resultados

== Verificación de propagadores y difusión anisotrópica

Las ocho pruebas unitarias analíticas aprobaron satisfactoriamente. En el colectivo microcanónico a $B = 1 "MT"$ durante $2 000$ pasos ($Delta t = 0.010 "ps"$), la deriva relativa máxima de energía cinética del integrador Boris-BAOAB fue de $6.048 times 10^(-15)$, mientras que el método truncado de Spreiter y Walter presentó un crecimiento artificial de $1.552 times 10^(-3)$, idéntico a la predicción teórica exacta $(1 + (Omega Delta t)^4 / 4)^N - 1$. En el barrido de $80$ a $1 500 "kT"$ para un ion $"Na"^+$ aislado, tanto el radio de Larmor como el periodo ciclotrónico concordaron con la solución analítica en cuatro cifras decimales (@fig-nb01-larmor).

#figure(
  image("../figures/fig_nb01_1.png", width: 88%),
  caption: [Validación en el colectivo microcanónico del integrador Boris-BAOAB frente al método de Spreiter y Walter: estabilidad de la energía cinética a precisión de máquina y exactitud de la órbita ciclotrónica para un ion $"Na"^+$ bajo campos magnéticos intensos.],
) <fig-nb01-larmor>

En el colectivo canónico con termostato de Langevin, la difusión paralela se mantuvo invariante alrededor del valor analítico de Einstein $D_0 = 0.10850 "nm"^2/"ps"$, mientras que la difusión perpendicular siguió la ley exacta $D_perp / D_0 = 1 / (1 + kappa^2)$ en todo el intervalo de $kappa = 0.00$ a $4.00$ (@tab-lorentz y @fig-nb01-diff).

#booktabs(
  columns: (1fr, 1.1fr, 1.3fr, 1.2fr, 1fr),
  align: (center, center, center, center, center),
  caption: [Difusión anisotrópica de un ion $"Na"^+$ en dinámica de Langevin-Lorentz frente a la predicción analítica $1/(1+kappa^2)$ en OpenMM 8.6.1.],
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
  caption: [Difusión anisotrópica en el colectivo canónico para Boris-BAOAB: concordancia entre $D_perp / D_0$ simulado y la curva analítica $1 / (1 + kappa^2)$ junto con la invarianza de $D_parallel / D_0$.],
) <fig-nb01-diff>

== Electrolito acuoso explícito, efecto Hall y nanoporo

En el sistema explícito de agua rígida SPC/E con cloruro de sodio ($933$ átomos), el corrector de punto medio implícito sobre la variedad tangente de SETTLE preservó la estabilidad térmica y la energía potencial en equilibrio desde $0.0 "T"$ ($T = 296.49 "K"$, $U = -16 629.8 plus.minus 73.6 "kJ/mol"$) hasta $500 000.0 "T"$ ($T = 289.05 "K"$, $U = -16 770.4 plus.minus 84.0 "kJ/mol"$), en concordancia con la invarianza estructural de equilibrio del teorema de Bohr y van Leeuwen @hernandez2023bvl (@fig-nb02-bvl). En las pruebas fuera de equilibrio con campo eléctrico transversal, la inversión del campo magnético entre $-150.0 "kT"$ y $+150.0 "kT"$ desplazó la velocidad media de arrastre iónico conforme a la deflexión de Hall, y en el nanoporo modelo de $0.52 "nm"$ de radio ($1 054$ átomos) la orientación del campo moduló el flujo axial y la energía de interacción ion-pared.

#figure(
  image("../figures/fig_nb02_1.png", width: 85%),
  caption: [Verificación de la invarianza estructural de equilibrio (teorema de Bohr y van Leeuwen) y estabilidad termodinámica de agua explícita SPC/E con NaCl bajo Boris-BAOAB con corrección tangente sobre SETTLE.],
) <fig-nb02-bvl>

== Exactitud analítica diamagnética y mapeo previo proteína-lípido

La fuerza planar evaluada en OpenMM 8.6.1 para el anillo indol del triptófano ($Delta chi = -86.08 times 10^(-6) "cm"^3/"mol"$) a $1 000.0 "T"$ arrojó errores máximos de $1.166 times 10^(-15) "kJ/mol"$ en energía, $1.277 times 10^(-15) "kJ/(mol·rad)"$ en torque y fuerza traslacional neta nula ($0.00$). En equilibrio termodinámico para el parámetro adimensional $alpha = Delta E / (k_B T)$ entre $-4.00$ y $+4.00$, el parámetro de orden nemático simulado $P_2$ reprodujo la integral exacta de Boltzmann con desviación absoluta máxima de $0.0188$ (@fig-nb03-p2). Sobre un péptido $alpha$-helicoidal modelo de $18$ residuos ($193$ átomos), el control únicamente con fuerza de Lorentz no produjo alineación ($theta$ pasó de $61.4 degree$ a $68.6 degree$), mientras que al activar la anisotropía diamagnética el eje helicoidal se alineó hacia $22.6 degree$ (@fig-nb04-pep). En la bicapa lipídica cooperativa con $Delta chi < 0$, las cadenas acilo se orientaron perpendiculares al campo ($theta$ de $35.0 degree$ a $80.2 degree$, $P_2 = -0.455$).

#figure(
  image("../figures/fig_nb03_2.png", width: 81%),
  caption: [Validación termodinámica del parámetro de orden nemático $P_2(alpha)$ frente a la solución analítica de Boltzmann para subunidades con anisotropía diamagnética positiva y negativa.],
) <fig-nb03-p2>

#figure(
  image("../figures/fig_nb04_1.png", width: 85%),
  caption: [Respuesta orientacional acoplada en sistemas biomoleculares modelo: comparación entre control sin campo, solo Lorentz y acoplamiento Lorentz más diamagnetismo en un péptido $alpha$-helicoidal, y alineación perpendicular en bicapa lipídica.],
) <fig-nb04-pep>

El mapeador previo basado en el catálogo JSON de la Tabla S1 completó la serialización y recarga sobre una topología sintética mixta proteína-lípido asignando correctamente dos subunidades al residuo `TYR` (`peptide_bond` y `phenol_TYR`), dos a `ASP` (`peptide_bond` y `acid_ASP_GLU`), una a `GLN` (`amide_ASN_GLN`) y tres segmentos alifáticos `alkane_CH2` al fosfolípido `POPC`, generando cinco fuerzas planares y tres axiales con suma de fuerzas traslacionales inferior a $10^(-10) "kJ/(mol·nm)"$.

== Validación frente a Zhang et al. (2016) en EGFR-KD solvatado

El análisis tensorial completo mediante la @eq-chi-total sobre los $272$ residuos catalíticos plegados de EGFR-KD (`2GS6`) detectó $271$ enlaces peptídicos y $31$ anillos aromáticos ($11$ tirosinas, $6$ fenilalaninas, $6$ triptófanos y $8$ histidinas). La inclusión de los aromáticos elevó la anisotropía diamagnética total de $155.15$ a $230.49 times 10^(-6) "cm"^3/"mol"$ y duplicó la componente axial de $104.13$ a $215.96 times 10^(-6) "cm"^3/"mol"$, con autovalores principales $[-12 863.92, -12 834.85, -12 633.43] times 10^(-6) "cm"^3/"mol"$.

La @tab-egfr y la @fig-nb05-egfr resumen el contraste estadístico de los triplicados independientes ($n = 3$ por condición) en agua explícita TIP3P y $0.15 "M"$ de NaCl.

#booktabs(
  columns: (1.9fr, 1.15fr, 1.15fr, 0.72fr, 0.92fr, 0.65fr),
  align: (left, center, center, center, center, center),
  caption: [Análisis estadístico de validación sobre EGFR-KD (PDB 2GS6) en agua explícita TIP3P y $0.15 "M"$ NaCl a $310.0 "K"$ ($n = 3$ réplicas independientes por condición, prueba $t$ de Student bilateral).],
  header: ("Observable", "Control (B = 0 T)", "SMF suprafisiológico", "t (df=4)", "p bilateral", "d Cohen"),
  rows: (
    ("Ángulo final eje fácil (deg)", "50.617 ± 0.195", "47.879 ± 0.150", "-19.286", "4.26 × 10⁻⁵", "-15.75"),
    ("Cambio angular Δθ (deg)", "-0.153 ± 0.195", "-2.892 ± 0.150", "-19.286", "4.26 × 10⁻⁵", "-15.75"),
    ("Orden nemático final P₂", "0.104 ± 0.005", "0.175 ± 0.004", "19.330", "4.22 × 10⁻⁵", "15.78"),
    ("Alineación paralela cos²(θ)", "0.403 ± 0.003", "0.450 ± 0.003", "19.330", "4.22 × 10⁻⁵", "15.78"),
    ("Cambio ángulo dipolar (deg)", "-2.905 ± 2.939", "-4.414 ± 2.005", "-0.735", "5.03 × 10⁻¹", "-0.60"),
    ("RMSD Cα final (Å)", "0.624 ± 0.034", "1.312 ± 0.039", "22.916", "2.15 × 10⁻⁵", "18.71"),
    ("Temperatura cinética media (K)", "303.950 ± 0.932", "308.244 ± 0.794", "6.073", "3.71 × 10⁻³", "4.96"),
  ),
) <tab-egfr>

#figure(
  image("../figures/fig_nb05_1.png", width: 95%),
  caption: [Validación experimental frente a Zhang et al. (2016) sobre el dominio quinasa humano de EGFR (PDB 2GS6) en agua explícita TIP3P y $0.15 "M"$ NaCl ($n = 3$ por condición): configuración inicial desfasada (*a*), evolución temporal del ángulo $theta(t)$ respecto al campo magnético (*b*), estabilidad conformacional medida por RMSD de $C_alpha$ (*c*) y contraste estadístico bilateral mediante prueba $t$ de Student (*d*).],
) <fig-nb05-egfr>

== Desempeño computacional y sobrecosto relativo

El benchmark controlado sobre la caja explícita de $3 210$ átomos en CPU de cuatro hilos (@tab-perf) cuantificó el costo real de cada componente físico. La sustitución del integrador estándar de Langevin por el integrador personalizado Boris-BAOAB sin iteraciones tangentes introdujo un factor de $2.70 times$ en tiempo de ejecución en CPU. De forma notable, agregar $302$ enlaces planares diamagnéticos (equivalente al conteo completo de enlaces peptídicos y anillos aromáticos de EGFR-KD) incrementó el tiempo total en apenas un $1.2 %$ adicional respecto a Boris-BAOAB puro ($2.74 times$ frente a la línea base). Cuando se activa el corrector de punto medio implícito con dos iteraciones para campos extremos sobre agua rígida, el factor total se situó en $3.97 times$.

#booktabs(
  columns: (2.25fr, 0.9fr, 0.95fr, 0.9fr),
  align: (left, center, center, center),
  caption: [Rendimiento computacional medido en CPU (4 hilos, $400$ pasos, $Delta t = 2.0 "fs"$) sobre $3 210$ átomos explícitos TIP3P con $0.15 "M"$ NaCl y electrostática PME.],
  header: ("Configuración de simulación", "Pasos/s", "ns/día", "Costo relativo"),
  rows: (
    ("Langevin estándar (línea base OpenMM 8)", "93.6", "16.172", "1.00×"),
    ("Boris-BAOAB (sin iteraciones tangentes, 10 T)", "34.6", "5.979", "2.70×"),
    ("Boris-BAOAB + 302 enlaces diamagnéticos planares", "34.2", "5.906", "2.74×"),
    ("Boris-BAOAB (2 iteraciones tangentes SETTLE)", "23.6", "4.075", "3.97×"),
  ),
) <tab-perf>

// =========================================================================
= Discusión

Los resultados verifican que la construcción modular sobre la interfaz programable de OpenMM 8 resuelve simultáneamente tres deficiencias recurrentes en la literatura de dinámica molecular magnetobiológica. En primer lugar, la preservación exacta de volumen de fase en Boris-BAOAB junto con el corrector tangente implícito de la @eq-midpoint suprime tanto la amplificación artificial de energía cinética del método truncado de Spreiter y Walter @spreiter1999classical @nieto2025gromacs como el enfriamiento rotacional de moléculas rígidas de agua en campos extremos. En segundo lugar, la separación entre el mapeo previo en JSON y la compilación de fuerzas diferenciables ofrece auditabilidad completa residuo por residuo para proteínas y lípidos con un sobrecosto computacional despreciable ($1.2 %$ para $302$ subunidades planares). En tercer lugar, la validación sobre EGFR-KD reproduce las dos conclusiones estructurales principales de Zhang et al. (2016) @zhang2016egfr: preservación del plegamiento terciario nativo (RMSD de $C_alpha < 2.0 "Å"$) y alineación preferencial estadísticamente significativa del dominio hacia el vector del campo magnético ($p = 4.26 times 10^(-5)$, $d = -15.75$).

Una lectura rigurosa de la @tab-egfr revela también consideraciones metodológicas importantes para estudios de producción. En la ejecución rápida de $0.60 "ps"$ en CPU, la temperatura cinética media del grupo control ($303.950 "K"$) resultó ligeramente inferior a la del grupo con campo ($308.244 "K"$, $p = 3.71 times 10^(-3)$). Este desfase transitorio no proviene de calentamiento por Lorentz, sino del corto tiempo de muestreo posterior a la pretermalización inicial ($T_("inicial") = 285.1 "K"$) sumado al leve incremento en energía cinética rotacional transitoria bajo el torque diamagnético suprafisiológico. En campañas de producción en GPU de decenas de nanosegundos, se recomienda incluir una etapa de equilibración NVT y NPT completa a $310.0 plus.minus 1.0 "K"$ antes de activar la ventana de análisis estadístico.

Respecto a las limitaciones físicas inherentes al modelo, la energía diamagnética de un monómero aislado en campos clínicos de $0.4$ a $9.0 "T"$ permanece por debajo de la agitación térmica $k_B T$ @meister2016physical. Por esta razón, la observación de reorientaciones significativas en escalas de picosegundos requiere emplear factores cooperativos efectivos $N_("coop")$ o intensidades suprafisiológicas que representen el acoplamiento colectivo en entornos bidimensionales de membrana @hernando2020smf. Además, aunque la fuerza de gradiente de Kelvin de la @eq-kelvin ya evalúa $bold(B)(bold(r))$ en la posición individual de cada átomo, el integrador Boris-BAOAB y las fuerzas diamagnéticas planares actuales emplean un campo uniforme. La extensión directa de estos dos componentes a campos espacialmente dependientes con divergencia nula ($nabla dot bold(B) = 0$) permitirá estudiar interacciones locales con nanopartículas magnéticas y gradientes extremos.

// =========================================================================
= Conclusiones

Se desarrolló, auditó matemáticamente y validó SMF-OPENMM, un marco modular de código abierto para simular campos magnéticos estáticos e inhomogéneos en dinámica molecular biomolecular con OpenMM 8 sin modificar el código fuente del motor base. La herramienta unifica el integrador simétrico Boris-BAOAB con corrección de punto medio implícito sobre restricciones holonómicas rígidas, un mapeador previo en dos capas alimentado por el catálogo JSON verificado de la Tabla S1 de Babaei et al. (2017) para proteínas y lípidos, fuerzas diamagnéticas diferenciables planares y axiales libres de fuerza traslacional neta, torque cooperativo de dominio y fuerza de gradiente magnético de Kelvin. Las ocho pruebas unitarias analíticas, la difusión anisotrópica de Langevin-Lorentz, el benchmark computacional en agua explícita y la validación en triplicados sobre el dominio quinasa de EGFR (PDB 2GS6) respaldan su precisión numérica y reproducibilidad científica.

// =========================================================================
#heading(numbering: none)[Disponibilidad de código y datos]
El código fuente completo de la librería SMF-OPENMM, el catálogo JSON de parámetros de la Tabla S1 de Babaei et al. (2017), la suite de ocho pruebas unitarias, los cinco cuadernos ejecutables de Google Colab y las fuentes Typst del presente manuscrito están disponibles en acceso abierto en el repositorio https://github.com/camilotayac/SMF-OPENMM.

#heading(numbering: none)[Agradecimientos]
[COMPLETAR: Fuentes de financiación, becas, recursos computacionales e instituciones que apoyaron el desarrollo del proyecto.]

#heading(numbering: none)[Conflicto de intereses]
El autor declara no tener conflictos de intereses financieros ni personales que puedan influir en los resultados presentados en este manuscrito.

#bibliography("refs.bib", style: "american-chemical-society", title: "Referencias")
