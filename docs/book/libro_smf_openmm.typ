// Libro pedagógico y manual de implementación SMF-OPENMM en Typst
// Incluye sistema de citas de trazabilidad exacta (#fuente): archivo, página, párrafo y línea.

#set document(
  title: "Campos Magnéticos en Dinámica Molecular con OpenMM 8: Fundamentos, Matemática y Guía de Implementación",
  author: "Camilo Tayac",
)

#set page(
  paper: "a4",
  margin: (top: 2.3cm, bottom: 2.3cm, left: 2.4cm, right: 2.2cm),
  numbering: "1",
  header: context {
    let pg = counter(page).get().first()
    if pg > 2 [
      #set text(size: 8.2pt, fill: luma(60))
      #grid(
        columns: (1fr, auto),
        [Manual SMF-OPENMM: Física, Matemática y Programación en OpenMM 8],
        [Página #counter(page).display()],
      )
      #v(-0.4em)
      #line(length: 100%, stroke: 0.4pt + luma(140))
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
  leading: 0.65em,
  spacing: 0.9em,
)

#set heading(numbering: "1.1")
#show heading: set text(fill: black, weight: "bold")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 0.4em, below: 1.0em)[
    #if it.numbering != none [
      #text(size: 9.5pt, fill: rgb("#0072B2"), weight: "bold")[CAPÍTULO #counter(heading).display()]
      #v(0.2em)
    ]
    #text(size: 17pt, fill: black)[#it.body]
    #v(0.3em)
    #line(length: 100%, stroke: 1.2pt + rgb("#0072B2"))
  ]
}
#show heading.where(level: 2): it => block(above: 1.3em, below: 0.55em)[#text(size: 12pt, fill: black)[#it]]
#show heading.where(level: 3): it => block(above: 1.0em, below: 0.45em)[#text(size: 10.5pt, fill: rgb("#0072B2"))[#it]]

#show raw.where(block: true): it => block(
  width: 100%,
  fill: rgb("#F6F8FA"),
  stroke: (left: 2.5pt + rgb("#0072B2"), rest: 0.4pt + rgb("#D0D7DE")),
  inset: (x: 9pt, y: 7pt),
  radius: 2pt,
  text(font: "DejaVu Sans Mono", size: 7.7pt, fill: black)[#it],
)

// --- COMPONENTES PEDAGÓGICOS Y CITA ESPECIAL DE TRAZABILIDAD ---

#let fuente(autor, archivo, pag: none, parr: none, linea: none, nota: none) = {
  block(
    breakable: false,
    above: 0.55em,
    below: 0.75em,
    width: 100%,
    fill: rgb("#F2F6FA"),
    stroke: (left: 2.5pt + rgb("#0072B2"), rest: 0.35pt + rgb("#C5D4E2")),
    inset: (x: 8pt, y: 5.5pt),
    radius: 2pt,
  )[
    #set text(size: 8.3pt, fill: black)
    #set par(justify: true, leading: 0.5em, spacing: 0.25em)
    *Fuente verificada:* #autor | *Archivo:* #raw(archivo)
    #if pag != none [ | *Pág.* #pag]
    #if parr != none [, *Párr.* #parr]
    #if linea != none [, *Línea* #linea]
    #if nota != none [ \ #text(style: "italic", fill: luma(50))[Detalle: #nota] ]
  ]
}

#let idea_clave(titulo, cuerpo) = block(
  breakable: false,
  above: 0.8em,
  below: 0.8em,
  width: 100%,
  fill: rgb("#EEF7F4"),
  stroke: (left: 2.5pt + rgb("#009E73"), rest: 0.35pt + rgb("#B9DDD2")),
  inset: (x: 9pt, y: 7pt),
  radius: 2pt,
)[
  #text(size: 9pt, weight: "bold", fill: rgb("#006B4E"))[#titulo]
  #v(0.25em)
  #set text(size: 9.2pt)
  #cuerpo
]

#let alerta(titulo, cuerpo) = block(
  breakable: false,
  above: 0.8em,
  below: 0.8em,
  width: 100%,
  fill: rgb("#FDF3EE"),
  stroke: (left: 2.5pt + rgb("#D55E00"), rest: 0.35pt + rgb("#EBC5B2")),
  inset: (x: 9pt, y: 7pt),
  radius: 2pt,
)[
  #text(size: 9pt, weight: "bold", fill: rgb("#9E4400"))[#titulo]
  #v(0.25em)
  #set text(size: 9.2pt)
  #cuerpo
]

#let booktabs(columns: auto, align: auto, caption: none, header: (), rows: ()) = {
  figure(
    kind: table,
    supplement: [Tabla],
    caption: if caption != none { text(size: 8.8pt)[#caption] } else { none },
    table(
      columns: columns,
      align: align,
      stroke: none,
      inset: (x: 4.5pt, y: 3.8pt),
      table.hline(stroke: 1.0pt + black),
      table.header(..header.map(h => text(size: 8.4pt, weight: "bold")[#h])),
      table.hline(stroke: 0.55pt + black),
      ..rows.flatten().map(c => text(size: 8.1pt)[#c]),
      table.hline(stroke: 1.0pt + black),
    ),
  )
}
#show figure.where(kind: table): set figure.caption(position: top)

// --- PORTADA ---
#page(margin: (top: 3.0cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm), header: none, numbering: none)[
  #v(1.8cm)
  #text(size: 10pt, weight: "bold", fill: rgb("#0072B2"), tracking: 1.2pt)[
    GUÍA COMPLETA Y MANUAL DE IMPLEMENTACIÓN COMPUTACIONAL
  ]
  #v(0.9cm)
  #line(length: 40%, stroke: 2.5pt + rgb("#0072B2"))
  #v(0.6cm)
  #text(size: 24pt, weight: "bold", fill: black, hyphenate: false)[
    Campos Magnéticos en Dinámica \ Molecular con OpenMM 8
  ]
  #v(0.5cm)
  #text(size: 13pt, fill: luma(55))[
    Desde los primeros principios físicos y matemáticos hasta la programación verificada en GPU para iones, agua, proteínas y bicapas lipídicas
  ]
  #v(1.5cm)
  #block(
    width: 100%,
    fill: rgb("#F2F6FA"),
    stroke: (left: 3pt + rgb("#0072B2")),
    inset: 12pt,
  )[
    #set text(size: 9.5pt)
    *Qué encontrarás en este libro:*
    - Explicación progresiva pensada para lectores que empiezan desde cero en magnetismo computacional.
    - Derivaciones matemáticas completas sin pasos ocultos (unidades CODATA 2018, Boris-BAOAB, tensor de Babaei, teorema de Worcester y gradiente de Kelvin).
    - Código real comentado de `SMF-OPENMM` para que puedas reproducir e implementar cada módulo por ti mismo.
    - *Citas de trazabilidad exacta:* cada concepto, parámetro y ecuación indica el archivo fuente, *página, párrafo y línea* verificados directamente contra los documentos de `Paper/PDF/`, `Paper/MD/` y el código fuente del repositorio.
  ]
  #v(1fr)
  #line(length: 100%, stroke: 0.7pt + black)
  #v(0.3cm)
  #grid(
    columns: (1fr, auto),
    [#text(size: 11pt, weight: "bold")[Camilo Tayac] \ #text(size: 8.8pt, fill: luma(60))[Proyecto SMF-OPENMM (OpenMM 8.6.1)]],
    [#text(size: 9pt, fill: luma(60))[Edición 2026 \ https://github.com/camilotayac/SMF-OPENMM]],
  )
]

// --- ÍNDICE GENERAL ---
#page(header: none)[
  #text(size: 16pt, weight: "bold")[Contenido]
  #v(0.3em)
  #line(length: 100%, stroke: 1.0pt + rgb("#0072B2"))
  #v(0.5em)
  #outline(title: none, indent: 1.4em, depth: 2)
  #v(1.2em)
  #idea_clave("Cómo leer las citas especiales de este libro")[
    A lo largo de todos los capítulos verás recuadros azules etiquetados como *Fuente verificada*. Cada uno señala el documento exacto dentro de `Paper/PDF/`, `Paper/MD/` o `smf_openmm/`, junto con su *página*, *párrafo* (bloque de texto continuo extraído con PyMuPDF) y *línea exacta*, para que puedas abrir el archivo original y comprobar cada afirmación, fórmula o valor numérico por ti mismo.
  ]
]

#counter(page).update(1)

// =========================================================================
= Fundamentos de Electromagnetismo en Materia Biológica
// =========================================================================

Si nunca has programado un campo magnético en dinámica molecular, el primer paso es responder una pregunta sencilla: *¿qué fuerzas siente realmente una célula o una proteína cuando la colocamos dentro de un imán?*

A escala atómica, un sistema biológico en agua contiene tres tipos de actores:
+ *Partículas con carga eléctrica en movimiento*: iones disueltos ($"Na"^+$, $"Cl"^-$, $"K"^+$, $"Ca"^(2+)$), átomos parcialmente cargados del agua (`O`, `H`) y cargas parciales de la proteína que vibran y difunden.
+ *Subunidades moleculares diamagnéticas con forma anisótropa*: enlaces peptídicos planos (`C–O–N`), anillos aromáticos (`PHE`, `TYR`, `TRP`, `HIS`), grupos polares planos (`ASP`, `GLU`, `ASN`, `GLN`) y colas hidrocarbonadas de lípidos (`CH₂–CH₂`).
+ *Contrastes macroscópicos o mesoscópicos de susceptibilidad*: cuando el campo magnético no es igual en todos los puntos del espacio (hay un *gradiente*), aparecen fuerzas de empuje o atracción netas.

== Las tres leyes físicas que actúan en simulación clásica

=== 1. La fuerza de Lorentz (actúa sobre velocidades)
Toda partícula con carga $q_i$ que se mueve con velocidad $bold(v)_i$ dentro de un campo magnético $bold(B)$ siente una fuerza perpendicular a ambos vectores:

$ bold(F)_(L,i) = q_i (bold(v)_i times bold(B)). $

Porque el producto vectorial siempre es perpendicular a $bold(v)_i$, la potencia instantánea entregada por el campo magnético es exactamente cero:

$ P_L = bold(F)_(L,i) dot bold(v)_i = q_i (bold(v)_i times bold(B)) dot bold(v)_i = 0. $

Esto significa que *la fuerza de Lorentz no calienta ni enfría una partícula*, no cambia su rapidez $norm(bold(v)_i)$ y solo curva su trayectoria en un movimiento circular (ciclotrónico) o helicoidal alrededor de las líneas de campo.

#fuente(
  "Nieto et al. (2025), Incorporation of the magnetic field in GROMACS",
  "Paper/PDF/nieto.pdf",
  pag: 1, parr: 11, linea: 1,
  nota: "Integración del término de densidad de flujo magnético homogéneo B en el algoritmo de velocidad de Verlet."
)

=== 2. La anisotropía diamagnética (actúa sobre orientaciones)
Las moléculas orgánicas casi no tienen electrones desapareados, por lo que no son imanes permanentes. Sin embargo, cuando entra un campo externo $bold(B)$, las nubes electrónicas (en especial los electrones $pi$ deslocalizados de anillos aromáticos y enlaces peptídicos) inducen un momento magnético opuesto y débil. Si la molécula es asimétrica, la energía de interacción depende de su ángulo $theta$ respecto a $bold(B)$:

$ U_("dia")(bold(r)) = -frac(1, 2 mu_0) bold(B)^T bold(chi)(bold(r)) bold(B). $

Como $U_("dia")$ depende de la posición de los átomos (de la orientación del plano o eje molecular), sí produce un *torque restaurador* $tau = -partial U_("dia") / partial theta$ que tiende a alinear la molécula con el eje de menor energía magnética.

#fuente(
  "Babaei et al. (2017), J. Chem. Theory Comput. 13(6):2945-2953",
  "Paper/PDF/acs.jctc.6b01251.pdf",
  pag: 2, parr: 1, linea: 1,
  nota: "Marco general para calcular susceptibilidad y anisotropía diamagnética de proteínas de membrana a partir de subunidades estructurales."
)

=== 3. La fuerza de gradiente de Kelvin (actúa cuando $B$ cambia en el espacio)
Cuando el campo magnético varía de un lugar a otro, $bold(B) = bold(B)(bold(r))$, aparece una fuerza traslacional neta hacia donde $|bold(B)|^2$ cambia más rápido:

$ bold(F)_("grad")(bold(r)) = -nabla U_("grad")(bold(r)) = +frac(chi_("mol"), 2 mu_0) nabla norm(bold(B)(bold(r)))^2. $

- Si la especie es *paramagnética* ($chi > 0$), es atraída hacia donde $|bold(B)|^2$ es mayor.
- Si es *diamagnética* ($chi < 0$), es repelida hacia donde $|bold(B)|^2$ es menor.

#fuente(
  "Zablotskii et al. (2016), Scientific Reports 6:37407",
  "Paper/PDF/zablotskii-2016-high-gradient-magnetic-field-cell-life.pdf",
  pag: 1, parr: 5, linea: 1,
  nota: "Análisis de efectos biológicos de campos de alto gradiente (HGMF) y fuerzas sobre proteínas receptoras y células."
)

== La condición de Maxwell y el límite térmico $k_B T$

Todo campo magnético físico debe cumplir la ecuación de Maxwell de ausencia de monopolos magnéticos: $nabla dot bold(B) = 0$. Si un campo crece en la dirección $z$ como $B_z(z) = B_0 + G_z z$, entonces para que su divergencia siga siendo cero deben existir componentes radiales:

$ bold(B)(x, y, z) = (-frac(1, 2) G_z x, -frac(1, 2) G_z y, B_0 + G_z z). $

Además, en biología molecular toda energía magnética compite contra la agitación térmica $k_B T approx 2.58 " kJ/mol"$ a $310.0 " K"$. Para una sola molécula pequeña a $1 " T"$, la energía diamagnética es órdenes de magnitud menor que $k_B T$. Sin embargo, cuando miles de subunidades se suman de manera ordenada (en hélices $alpha$, bicapas lipídicas o agregados proteicos bidimensionales en membrana), la energía total escala como $N dot Delta E_("subunidad")$ y logra superar el ruido térmico.

#fuente(
  "Meister (2016), eLife 5:e17210",
  "Paper/PDF/meister-2016-physical-limits-magnetogenetics.pdf",
  pag: 1, parr: 5, linea: 11,
  nota: "Límites físicos impuestos por la energía térmica k_B T en magnetogenética a nivel de molécula individual."
)

#fuente(
  "Hernando y Oliviero (2020), Static Magnetic Fields and Diamagnetic Anisotropy",
  "Paper/PDF/hernando-2020-smf-diamagnetic-anisotropy-membranes.pdf",
  pag: 1, parr: 21, linea: 3,
  nota: "Acoplamiento cooperativo de energía diamagnética en membranas biológicas y canales iónicos."
)

// =========================================================================
= Mecánica Estadística, Bohr–van Leeuwen y Dinámica de Langevin–Lorentz
// =========================================================================

Antes de escribir una sola línea de código, existe una trampa conceptual muy frecuente en la que caen muchos principiantes: *esperar que un campo magnético uniforme cambie la función de distribución radial $g(r)$ o la energía potencial media de un líquido en equilibrio clásico.*

== El teorema de Bohr–van Leeuwen

En mecánica estadística clásica, la función de partición canónica de un sistema en un campo magnético descrito por un potencial vectorial $bold(A)(bold(r))$ se escribe:

$ Z(B) = frac(1, h^(3N) N!) integral dif^(3N) r integral dif^(3N) p exp(-beta [ sum_i frac(norm(bold(p)_i - q_i bold(A)(bold(r)_i))^2, 2 m_i) + U(bold(r)) ]). $

Si hacemos el cambio de variable en el momento canónico $bold(p)'_i = bold(p)_i - q_i bold(A)(bold(r)_i)$, cuyo jacobiano es igual a $1$, el potencial vectorial $bold(A)$ desaparece por completo de la integral. Por tanto, *en equilibrio clásico bajo solo fuerza de Lorentz, todas las propiedades configuracionales (como $g(r)$, la energía potencial media y la densidad) son idénticas con $B = 0$ y con $B = 500 000 " T"$.*

#idea_clave("Regla de oro para validar tu código")[
  Si en una simulación de agua con sal en equilibrio (sin campo eléctrico ni anisotropía diamagnética), al encender la fuerza de Lorentz ves que cambia $g_(O O)(r)$ o que la temperatura se desvía de $300.0 " K"$, entonces *tu integrador numérico tiene un error*. La prueba de Bohr–van Leeuwen es el detector de bugs más poderoso que existe.
]

#fuente(
  "Bonitz et al. (2023), 2D Coulomb Systems & Bohr-van Leeuwen Theorem",
  "Paper/PDF/bohr-van-leeuwen-2d-coulomb-magnetic-md-2023.pdf",
  pag: 3, parr: 22, linea: 1,
  nota: "Invarianza de sistemas clásicos en equilibrio bajo la aplicación de un campo magnético externo."
)

== Difusión anisotrópica y flujos impares (efecto Hall)

Aunque la estática de equilibrio no cambia, la *dinámica temporal* sí se transforma bajo la fuerza de Lorentz. Para una partícula browniana con coeficiente de fricción $gamma$ en un campo $bold(B) = B_z hat(bold(e))_z$, definimos el parámetro adimensional de magnetización:

$ kappa = frac(omega_c, gamma) = frac(q B_z, m gamma). $

El tensor de difusión queda dividido en dos regímenes exactos:

$ D_parallel = D_0 = frac(k_B T, m gamma), wide D_perp = frac(D_0, 1 + kappa^2), wide D_("Hall") = frac(kappa D_0, 1 + kappa^2). $

Cuando un ion intenta difundir perpendicularmente al campo, la rotación ciclotrónica curva su camino y reduce su difusión efectiva por un factor $1/(1 + kappa^2)$, mientras que a lo largo del campo la difusión no cambia.

#fuente(
  "Vuijk, Brader y Sharma (2019), Anomalous Fluxes in Brownian Systems with Lorentz Force",
  "Paper/PDF/vuijk-2019-lorentz-anisotropic-diffusion.pdf",
  pag: 1, parr: 4, linea: 2,
  nota: "Aparición de flujos perpendiculares a los gradientes de densidad y modificación del transporte en presencia de fuerza de Lorentz."
)

== El pseudomomento magnético y por qué se elimina `CMMotionRemover`

En OpenMM, por defecto se agrega una fuerza `CMMotionRemover` que resta periódicamente la velocidad del centro de masa. Sin embargo, bajo un campo magnético uniforme $bold(B)$, el momento lineal mecánico $bold(P)_("CM") = sum_i m_i bold(v)_i$ *no se conserva*. La magnitud conservada es el *pseudomomento*:

$ bold(K) = bold(P)_("CM") - bold(d) times bold(B), $

donde $bold(d) = sum_i q_i bold(r)_i$ es el momento dipolar eléctrico total del sistema. Por eso, en `smf_openmm/lorentz.py` se elimina automáticamente cualquier `CMMotionRemover`.

#fuente(
  "Peters et al. (2023), Propagators for Molecular Dynamics in a Magnetic Field",
  "Paper/PDF/peters-2023-propagators-md-magnetic-field.pdf",
  pag: 1, parr: 6, linea: 5,
  nota: "Revisión de propagadores para ecuaciones de movimiento en campos magnéticos (ACM, Tajima y expansión de Magnus)."
)

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/lorentz.py",
  linea: "34-44",
  nota: "Función remove_cm_motion_remover(system) que protege la conservación del pseudomomento K."
)

// =========================================================================
= Propagadores Numéricos: Por qué Falla el Truncamiento y Cómo Funciona Boris-BAOAB
// =========================================================================

¿Por qué no basta con sumar $q(bold(v) times bold(B))$ a la fuerza en un integrador normal de Velocity-Verlet? Porque la aceleración depende de la *velocidad actual*, no solo de la posición.

== El peligro del integrador de Spreiter y Walter

Una primera idea común es expandir la velocidad en serie de Taylor hasta orden $O(Delta t^2)$, como en el algoritmo de Spreiter y Walter. El problema matemático grave es que una matriz de rotación truncada tiene determinante mayor que $1$. En cada paso de tiempo, la energía cinética de un ion aislado se multiplica por:

$ frac(E_k(t + Delta t), E_k(t)) = 1 + frac(1, 4)(Omega Delta t)^4. $

Después de $N$ pasos, el error crece de forma exponencial. En nuestras pruebas a $B = 1 " MT"$ durante $2 000$ pasos, esta fórmula predice una ganancia artificial exacta de $+1.552 times 10^(-3)$, idéntica al error medido en OpenMM.

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/lorentz.py",
  linea: "221-250",
  nota: "Implementación de referencia de create_spreiter_walter_integrator para contrastar su amplificación energética frente a Boris."
)

== La rotación exacta de Boris (preservadora de volumen)

El algoritmo de Boris resuelve el paso magnético como una *rotación pura ortogonal* en el espacio de velocidades. Para un subpaso de duración $delta t = Delta t / 2$, se define:

$ bold(t) = frac(delta t, 2) (q/m) bold(B) = frac(Delta t, 4) (q/m) bold(B), wide bold(s) = frac(2 bold(t), 1 + norm(bold(t))^2). $

La rotación se ejecuta en dos pasos sin funciones trigonométricas ni raíces cuadradas:

$ bold(v)' = bold(v)^(-) + bold(v)^(-) times bold(t), wide bold(v)^(+) = bold(v)^(-) + bold(v)' times bold(s). $

Esta transformación satisface $norm(bold(v)^(+)) = norm(bold(v)^(-))$ hasta precisión de máquina de punto flotante (`~1e-15`), independientemente de cuán grande sea $B$.

#fuente(
  "He et al. (2015), J. Comput. Phys. 281:135-147",
  "Paper/PDF/he-2015-volume-preserving-charged-particles.pdf",
  pag: 2, parr: 6, linea: 1,
  nota: "Propiedad de preservación de volumen en el espacio de fase que acota a largo plazo los errores en las leyes de conservación."
)

#figure(
  image("../figures/fig_nb01_1.png", width: 88%),
  caption: [Comparación directa en OpenMM 8.6.1 entre la conservación de energía cinética del propagador Boris-BAOAB (error $6.048 times 10^(-15)$) y el crecimiento artificial de Spreiter y Walter a $B = 1 " MT"$.],
)

== Conversión exacta de unidades CODATA 2018

OpenMM trabaja internamente en `nm`, `ps`, `u` (daltons) y `kJ/mol`. La constante de Faraday es $F_A = e N_A = 96 485.33212331001 " C/mol"$. Al convertir $q B / m$ a frecuencia angular en `ps⁻¹` con $q$ en cargas elementales, $B$ en teslas y $m$ en daltons:

$ c_L = F_A times 10^(-9) = 9.648533212331001 times 10^(-5) " ps"^(-1) dot "u" dot e^(-1) dot "T"^(-1). $

#alerta("Cuidado con partículas sin masa (m = 0)")[
  Los modelos de agua de cuatro sitios (como TIP4P u OPC) y los átomos congelados tienen masa `m = 0.0`. Si divides `q / m` dentro de la GPU, obtendrás `NaN` inmediato. En `smf_openmm`, el factor `qm = c_L * q / m` se precomputa en CPU asignando exactamente `0.0` cuando `m <= 0`.
]

== La factorización Boris-BAOAB y el agua rígida (`SETTLE` / `SHAKE`)

Para acoplar el termostato de Langevin con la rotación de Boris y las fuerzas conservativas, `SMF-OPENMM` usa la secuencia simétrica *B-A-R-O-R-A-B*:
+ *B* ($Delta t/2$): medio impulso por fuerzas conservativas `v += 0.5 * dt * f / m`.
+ *A* ($Delta t/2$): medio desplazamiento de posiciones `x += 0.5 * dt * v`.
+ *R* ($Delta t/2$): primera mitad de la rotación de Boris.
+ *O* ($Delta t$): actualización estocástica exacta de Ornstein-Uhlenbeck (termostato a temperatura $T$).
+ *R* ($Delta t/2$): segunda mitad de la rotación de Boris.
+ *A* ($Delta t/2$): segundo medio desplazamiento de posiciones.
+ *B* ($Delta t/2$): segundo medio impulso por fuerzas conservativas (una sola evaluación de fuerzas por paso).

Cuando las moléculas de agua son rígidas (`SETTLE`), los hidrógenos tienen una relación $q/m$ muy distinta del oxígeno. Si solo aplicamos `addConstrainVelocities()` después de rotar, el ángulo de rotación proyectado pierde energía cinética proporcional a $(Omega Delta t)^2$. La solución exacta es iterar dos veces la ecuación de punto medio implícito sobre el espacio tangente:

$ bold(v)^((k+1)) = cal(P)_T [ bold(v)^(-) + (bold(v)^(-) + bold(v)^((k))) times bold(t) ]. $

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/lorentz.py",
  linea: "185-202",
  nota: "Bucle simétrico R(dt/2) -> O(dt) -> R(dt/2) con corrector de punto medio implícito sobre restricciones holonómicas."
)

// =========================================================================
= Anisotropía Diamagnética Molecular: Worcester y Babaei
// =========================================================================

Ahora pasamos a lo que *sí* orienta a las proteínas y a las membranas lipídicas: la anisotropía diamagnética.

== Derivación exacta del factor `DIA_CONV = 5.0e-9`

En la literatura química (como la Tabla S1 de Babaei et al., 2017), las susceptibilidades molares $chi_(mu"CGS")$ suelen tabularse en unidades de $10^(-6) " cm"^3/"mol"$. Para pasar al Sistema Internacional (`m³/mol`) multiplicamos por $4 pi times 10^(-12)$:

$ chi_("SI") = 4 pi times 10^(-12) chi_(mu"CGS"). $

Al sustituir en la energía magnética molar $U = -frac(1, 2 mu_0) chi_("SI") B^2$ con $mu_0 = 4 pi times 10^(-7) " N/A"^2$, los factores $4 pi$ se cancelan de forma exacta:

$ c_("dia") = frac(4 pi times 10^(-12), 2 times 4 pi times 10^(-7)) times 10^(-3) = frac(10^(-5), 2) times 10^(-3) = 5.0 times 10^(-9) " kJ mol"^(-1) " T"^(-2) (10^(-6) " cm"^3/"mol")^(-1). $

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/diamagnetism.py",
  linea: "4-21",
  nota: "Derivación exacta y constante DIA_CONV = 5.0e-9."
)

== El teorema de Worcester para la hélice $alpha$

Worcester (1978) demostró que cada enlace peptídico plano (`C–O–N`) tiene su susceptibilidad más negativa perpendicular al plano. En una hélice $alpha$ ideal, los $N$ enlaces peptídicos son prácticamente paralelos al eje helicoidal, pero sus normales apuntan radialmente distribuidas en $360 degree$. Al promediar sobre un cilindro, la anisotropía neta de toda la hélice es exactamente:

$ Delta chi_("hélice") = frac(N, 2) |Delta chi_("pep")|. $

Como resultado, *una hélice $alpha$ siempre tiende a alinearse paralela al campo magnético $bold(B)$*.

#fuente(
  "Worcester (1978), PNAS 75(11):5475-5477",
  "Paper/PDF/worcester-1978-structural-origins-of-diamagnetic-anisotropy-in-proteins.pdf",
  pag: 1, parr: 6, linea: 2,
  nota: "Origen estructural de la anisotropía magnética en proteínas a partir de los enlaces peptídicos planos y la hélice alfa."
)

== Tabla S1 verificada de Babaei et al. (2017)

Los anillos aromáticos tienen electrones $pi$ deslocalizados que generan anisotropías hasta *16 veces mayores* que un enlace peptídico. La @tab-babaei recoge los parámetros exactos incorporados en `smf_openmm/data/babaei_table_s1.json`.

#booktabs(
  columns: (1.5fr, 1.0fr, 1.0fr, 0.8fr, 0.9fr),
  align: (left, center, center, center, center),
  caption: [Parámetros verificados de la Tabla S1 de Babaei et al. (2017) en unidades de $10^(-6) " cm"^3/"mol"$.],
  header: ("Subunidad", [$Delta chi$], [$overline(chi)$], "Geometría", "Factor vs. pept."),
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
) <tab-babaei>

#fuente(
  "Babaei et al. (2017), Supporting Information",
  "Paper/PDF/ct6b01251_si_001.pdf",
  pag: 2, parr: 23, linea: 1,
  nota: "Tabla S1 que resume las subunidades moleculares utilizadas para aproximar el tensor diamagnético de proteínas y lípidos."
)

#figure(
  image("../figures/fig_nb03_2.png", width: 82%),
  caption: [Validación termodinámica en OpenMM 8.6.1 del parámetro de orden nemático $P_2(alpha)$ frente a la solución analítica de Boltzmann.],
)

== Construcción del tensor global $3 times 3$

Para cualquier estructura molecular (proteína o bicapa lipídica), cada subunidad $s$ con vector unitario característico $hat(bold(e))_s$ (la normal $hat(bold(n))_s$ si es planar, o el vector de enlace $hat(bold(u))_s$ si es axial) aporta al tensor global:

$ bold(chi)_("total") = sum_s [ (overline(chi)_s - frac(Delta chi_s, 3)) bold(I)_3 + Delta chi_s (hat(bold(e))_s times.circle hat(bold(e))_s) ]. $

Al diagonalizar $bold(chi)_("total")$ obtenemos tres autovalores $chi_1 lt.eq chi_2 lt.eq chi_3$ (todos negativos por ser diamagnéticos). El autovector asociado a $chi_3$ (el menos negativo) es el *eje magnético fácil*: la dirección que la proteína prefiere alinear paralela a $bold(B)$.

// =========================================================================
= Gradiente Magnético de Kelvin y Campos Dependientes de la Posición
// =========================================================================

Cuando el campo magnético varía espacialmente, dos átomos de la misma proteína situados en posiciones distintas sienten un campo local $bold(B)(bold(r)_i)$ diferente. En `SMF-OPENMM`, esto se implementa en `CustomExternalForce`:

```python
expr = f"-kelvin_conv * chi_ucgs * ({B_squared_expr})"
```

Con la expresión lineal $B(z) = B_0 + G_z z$, OpenMM deriva simbólicamente en GPU la fuerza exacta:

$ F_z(z) = +2 c_("dia") chi_(mu"CGS") G_z (B_0 + G_z z). $

#alerta("Condiciones periódicas de contorno (PBC)")[
  Un gradiente lineal $(B_0 + G_z z)^2$ salta bruscamente cuando una molécula cruza el borde periódico en $z$. Para simulaciones con PBC, usa siempre una expresión periódica suave como `(B0_grad + dB_grad * sin(2*pi*z/Lz))^2` o confina las moléculas de interés entre dos barreras.
]

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/external_fields.py",
  linea: "41-60",
  nota: "Implementación de create_kelvin_gradient_force con factor exacto KELVIN_CONV_CGS = 5.0e-9."
)

// =========================================================================
= Arquitectura y Programación Paso a Paso en OpenMM 8
// =========================================================================

Esta es la guía práctica para que puedas implementar todo el sistema por ti mismo desde cero sobre la interfaz de OpenMM 8, sin recompilar C++.

#fuente(
  "Eastman et al. (2024), J. Phys. Chem. B 128(1):109-116",
  "Paper/PDF/eastman-2024-openmm8.pdf",
  pag: 3, parr: 1, linea: 37,
  nota: "Rendimiento en GPU de OpenMM 8 y capacidad de definir fuerzas e integradores personalizados mediante expresiones simbólicas."
)

== Regla crítica de diseño: evitar colisiones de nombres globales

En OpenMM 8, si un `CustomIntegrator` declara una variable global con el mismo nombre que un parámetro global de una `Force`, el programa lanza un error `OpenMMException`. Por eso `SMF-OPENMM` separa estrictamente los nombres:
- Integrador de Lorentz (`CustomIntegrator`): `Bx_lor`, `By_lor`, `Bz_lor`.
- Fuerzas diamagnéticas (`CustomCompoundBondForce` y `CustomCentroidBondForce`): `Bx_dia`, `By_dia`, `Bz_dia`.

== Arquitectura en dos capas: mapeo pre-MD con JSON

En lugar de mezclar la detección de residuos con la creación de fuerzas, `SMF-OPENMM` separa el proceso en dos fases limpias:
+ *Fase 1 (antes de la dinámica):* leer la topología de OpenMM una sola vez usando el catálogo `babaei_table_s1.json` para producir un diccionario serializable indexado por cadena y residuo. Un residuo como `TYR` recibe *dos* entradas (`peptide_bond` y `phenol_TYR`), y un lípido como `POPC` recibe todos sus enlaces alifáticos `alkane_CH2` libres de oxígeno, nitrógeno, fósforo o azufre.
+ *Fase 2 (construcción de fuerzas y análisis):* leer ese mismo mapa para añadir las fuerzas planares de 3 átomos y axiales de 2 átomos, y para calcular el tensor $3 times 3$ global.

```python
from smf_openmm import (
    map_diamagnetic_subunits,
    save_diamagnetic_map_json,
    add_diamagnetic_forces_from_map,
    compute_babaei_susceptibility_tensor_from_map,
    create_boris_baoab_integrator,
)

# 1. Mapear proteína y lípidos una sola vez antes de crear el Context
smap = map_diamagnetic_subunits(
    modeller.topology,
    include_aromatics=True,
    include_sidechain_polar=True,
    include_lipids=True,
)
save_diamagnetic_map_json(smap, "mapa_diamagnetico.json")

# 2. Construir fuerzas diamagnéticas desde el mapa (sin sobrecarga en GPU)
add_diamagnetic_forces_from_map(system, smap, B_tesla=(0.0, 0.0, 10.0))

# 3. Integrador simétrico Boris-BAOAB (elimina CMMotionRemover automáticamente)
integrator = create_boris_baoab_integrator(
    system, dt_ps=0.002, temperature_K=310.0,
    friction_per_ps=1.0, B_tesla=(0.0, 0.0, 10.0),
)

# 4. Calcular el tensor 3x3 global en cualquier cuadro de la trayectoria
tensor_info = compute_babaei_susceptibility_tensor_from_map(pos_nm, smap)
```

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/mapping.py",
  linea: "45-294",
  nota: "Implementación completa del mapeador pre-MD, serialización JSON, constructor de fuerzas y tensor 3x3 unificado."
)

// =========================================================================
= Validación Computacional y Experimental (EGFR-KD, `PMC5173076`)
// =========================================================================

El marco completo fue validado en cinco cuadernos reproducibles de Google Colab:
+ `01_Lorentz_Fundamentos_y_Validacion_OpenMM.ipynb`: conservación energética a $1 " MT"$ y difusión $D_perp = D_0/(1+kappa^2)$.
+ `02_Lorentz_Aplicado_Agua_Electrolito_y_Nanoporo_OpenMM.ipynb`: agua explícita SPC/E con NaCl, efecto Hall y nanoporo.
+ `03_Diamagnetismo_Fundamentos_y_Validacion_OpenMM.ipynb`: energía, torque, fuerza neta nula y distribución $P_2(alpha)$.
+ `04_Diamagnetismo_Aplicado_Proteina_y_Bicapa_OpenMM.ipynb`: péptido $alpha$-helicoidal (alineación paralela) y bicapa lipídica (alineación perpendicular).
+ `05_Validacion_Experimental_EGFR_PMC5173076_OpenMM.ipynb`: validación experimental frente a Zhang et al. (2016).

#fuente(
  "Zhang et al. (2016), Oncotarget 7(27):41527-41539 (PMC5173076)",
  "Paper/MD/pmc5173076_egfr_smf/pmc5173076.md",
  linea: "45-58",
  nota: "Protocolo de MD con estructura PDB 2GS6, pH 7.4, agua explícita TIP3P, 310 K, triplicados n = 3 y prueba t de Student bilateral."
)

== Resultados principales sobre el dominio quinasa de EGFR (`2GS6`)

Al mapear los $272$ residuos catalíticos plegados (`696` a `967`) de EGFR-KD en agua explícita TIP3P y $0.15 " M"$ NaCl ($28 820$ átomos totales), los $31$ anillos aromáticos (`11 TYR`, `6 PHE`, `6 TRP` y `8 HIS`) elevaron la anisotropía axial desde $104.13$ hasta $215.96 times 10^(-6) " cm"^3/"mol"$ (más del doble respecto a los $271$ enlaces peptídicos solos).

Al comparar tres réplicas independientes sin campo ($B = 0.0 " T"$) frente a tres réplicas con campo magnético estático suprafisiológico (ambas partiendo de la misma configuración minimizada y desfasada a $theta(0) = 50.77 degree$):
- *Estabilidad estructural (como Figura 5A de Zhang et al., 2016):* tanto el control (`RMSD = 0.624 ± 0.034 Å`) como el grupo SMF (`RMSD = 1.312 ± 0.039 Å`) mantuvieron el plegamiento nativo por debajo de $2.0 " Å"$.
- *Alineación angular (como Figuras 3D y 5B de Zhang et al., 2016):* el ángulo respecto a $bold(B)$ pasó de $50.77 degree$ a $47.879 plus.minus 0.150 degree$ bajo SMF frente a $50.617 plus.minus 0.195 degree$ en el control ($t = -19.286$, $p = 4.26 times 10^(-5)$, $d = -15.75$).
- *Orden nemático:* $P_2$ aumentó de $0.104 plus.minus 0.005$ a $0.175 plus.minus 0.004$ ($p = 4.22 times 10^(-5)$).

#figure(
  image("../figures/fig_nb05_1.png", width: 95%),
  caption: [Validación experimental completa en triplicados ($n = 3$) sobre EGFR-KD (`2GS6`) solvatado en agua explícita TIP3P y $0.15 " M"$ NaCl a $310.0 " K"$.],
)

// =========================================================================
= Guía Práctica, Errores Comunes y Lista de Verificación
// =========================================================================

Antes de ejecutar tu propia simulación magnética en OpenMM 8, revisa esta lista de control:

#booktabs(
  columns: (1.5fr, 2.2fr),
  align: (left, left),
  caption: [Errores más frecuentes al implementar campos magnéticos en OpenMM y cómo evitarlos.],
  header: ("Error común", "Solución aplicada en SMF-OPENMM"),
  rows: (
    ("Usar Verlet/Spreiter-Walter para Lorentz", "Usar siempre la rotación ortogonal exacta Boris-BAOAB."),
    ("Dejar CMMotionRemover activo", "Llamar siempre createSystem(..., removeCMMotion=False) y remove_cm_motion_remover()."),
    ("Dividir q/m en partículas con m = 0", "Precomputar qm = 0.0 en CPU para sitios virtuales y átomos congelados."),
    ("Ignorar restricciones SETTLE/SHAKE", "Usar constraint_midpoint_iters=2 a campos extremos."),
    ("Mismo nombre global Bx en Integrator y Force", "Usar Bx_lor/By_lor/Bz_lor en Lorentz y Bx_dia/By_dia/Bz_dia en diamagnetismo."),
    ("Gradiente lineal con bordes periódicos", "Usar perfil periódico suave o confinar las partículas en z."),
    ("Iniciar proteína en θ = 90° exactos", "Desfasar a θ₀ ≈ 55° para maximizar el torque inicial sin(2θ₀)."),
  ),
)

// =========================================================================
#heading(numbering: none)[Apéndice A: Matriz Completa de Trazabilidad Bibliográfica]
// =========================================================================

La siguiente tabla reúne las ubicaciones exactas verificadas mediante extracción automática con `PyMuPDF` sobre los archivos originales de `Paper/PDF/` y `Paper/MD/`.

#booktabs(
  columns: (1.35fr, 1.55fr, 0.85fr, 1.6fr),
  align: (left, left, center, left),
  caption: [Índice maestro de fuentes con archivo, página, párrafo y línea exactos.],
  header: ("Concepto", "Archivo fuente", "Ubicación", "Referencia principal"),
  rows: (
    ("Fuerza de Lorentz en MD", "Paper/PDF/nieto.pdf", "p. 1, párr. 11, l. 1", "Nieto et al. (2025)"),
    ("Descomposición por subunidades", "Paper/PDF/acs.jctc.6b01251.pdf", "p. 2, párr. 1, l. 1", "Babaei et al. (2017)"),
    ("Tabla S1 de valores Δχ", "Paper/PDF/ct6b01251_si_001.pdf", "p. 2, párr. 23, l. 1", "Babaei et al. (2017 SI)"),
    ("Enlace peptídico y hélice α", "Paper/PDF/worcester-1978-...pdf", "p. 1, párr. 6, l. 2", "Worcester (1978)"),
    ("Propagadores (ACM/Magnus)", "Paper/PDF/peters-2023-...pdf", "p. 1, párr. 6, l. 5", "Peters et al. (2023)"),
    ("Preservación de volumen", "Paper/PDF/he-2015-...pdf", "p. 2, párr. 6, l. 1", "He et al. (2015)"),
    ("OpenMM 8 y GPU/CUDA", "Paper/PDF/eastman-2024-openmm8.pdf", "p. 3, párr. 1, l. 37", "Eastman et al. (2024)"),
    ("Teorema Bohr-van Leeuwen", "Paper/PDF/bohr-van-leeuwen-...pdf", "p. 3, párr. 22, l. 1", "Bonitz et al. (2023)"),
    ("Difusión anisotrópica / Hall", "Paper/PDF/vuijk-2019-...pdf", "p. 1, párr. 4, l. 2", "Vuijk et al. (2019)"),
    ("Gradiente de Kelvin (HGMF)", "Paper/PDF/zablotskii-2016-...pdf", "p. 1, párr. 5, l. 1", "Zablotskii et al. (2016)"),
    ("Cooperatividad en membranas", "Paper/PDF/hernando-2020-...pdf", "p. 1, párr. 21, l. 3", "Hernando & Oliviero (2020)"),
    ("Límite térmico k_B T", "Paper/PDF/meister-2016-...pdf", "p. 1, párr. 5, l. 11", "Meister (2016)"),
    ("Validación EGFR-KD (2GS6)", "Paper/MD/pmc5173076_egfr_smf/pmc5173076.md", "l. 45-58", "Zhang et al. (2016)"),
  ),
)
