// Libro universitario modular SMF-OPENMM (Typst 0.13)
// Preliminares en numeración romana (i, ii, iii...) y cuerpo desde página 1.

#import "template.typ": *

#set document(
  title: "Campos Magnéticos en Dinámica Molecular con OpenMM 8: Fundamentos, Matemática y Guía Completa de Implementación",
  author: "Camilo Tayac",
)

#set page(
  paper: "a4",
  margin: (top: 2.2cm, bottom: 2.2cm, left: 2.3cm, right: 2.2cm),
)

#set text(
  font: ("Liberation Serif", "DejaVu Serif"),
  size: 9.8pt,
  fill: black,
  lang: "es",
)

#set par(
  justify: true,
  leading: 0.60em,
  spacing: 0.80em,
)

#set math.equation(numbering: "(1)", supplement: [Ec.])
#show math.equation.where(block: true): set block(above: 0.7em, below: 0.7em)

#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure.caption(position: bottom)
#show figure.caption: it => [
  #set text(size: 8.6pt, fill: black)
  #set par(justify: true, leading: 0.52em)
  #strong[#it.supplement #context it.counter.display(it.numbering).] #it.body
]

#show raw.where(block: true): it => block(
  width: 100%,
  breakable: true,
  fill: rgb("#F6F8FA"),
  stroke: (left: 2.4pt + oi_blue, rest: 0.35pt + rgb("#D0D7DE")),
  inset: (x: 8pt, y: 6pt),
  radius: 2pt,
  text(font: "DejaVu Sans Mono", size: 7.2pt, fill: black)[#it],
)

// --- PORTADA ---
#page(margin: (top: 3.0cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm), header: none, numbering: none)[
  #v(1.4cm)
  #text(size: 9.8pt, weight: "bold", fill: oi_blue, tracking: 1.4pt)[
    TEXTO UNIVERSITARIO Y MANUAL DE IMPLEMENTACIÓN DESDE CERO
  ]
  #v(0.8cm)
  #line(length: 38%, stroke: 2.6pt + oi_blue)
  #v(0.6cm)
  #text(size: 25pt, weight: "bold", fill: black, hyphenate: false)[
    Campos Magnéticos en Dinámica \ Molecular con OpenMM 8
  ]
  #v(0.55cm)
  #text(size: 12.5pt, fill: luma(55))[
    De los vectores y las leyes de Newton hasta la simulación biomolecular verificada en GPU para iones, agua, proteínas y bicapas lipídicas
  ]
  #v(1.4cm)
  #block(
    width: 100%,
    fill: rgb("#F2F6FA"),
    stroke: (left: 3pt + oi_blue),
    inset: 12pt,
  )[
    #set text(size: 9.2pt)
    *Plan formativo de esta obra (4 Partes, 10 Capítulos y 3 Apéndices):*
    - *Parte I:* Vectores, fuerza, leyes de Newton, energía, torque, electricidad y magnetismo desde cero.
    - *Parte II:* Dinámica molecular clásica, campos de fuerza, agua explícita, mecánica estadística y Bohr–van Leeuwen.
    - *Parte III:* Física magnética biomolecular completa: Lorentz (`Boris-BAOAB`), anisotropía diamagnética (Worcester y Babaei) y gradiente magnético de Kelvin.
    - *Parte IV:* Programación línea por línea en OpenMM 8, mapeador pre-MD en JSON, validación experimental en EGFR-KD (`2GS6`), pruebas unitarias y benchmark real.
    - *Apéndices:* Soluciones breves de todos los ejercicios, glosario de símbolos y constantes CODATA 2018, y *matriz de trazabilidad verificada* con archivo, página, párrafo y línea exactos.
  ]
  #v(1fr)
  #line(length: 100%, stroke: 0.7pt + black)
  #v(0.3cm)
  #grid(
    columns: (1fr, auto),
    [#text(size: 11pt, weight: "bold")[Camilo Tayac] \ #text(size: 8.6pt, fill: luma(60))[Proyecto SMF-OPENMM (OpenMM 8.6.1)]],
    [#text(size: 8.8pt, fill: luma(60))[Edición 2026 \ https://github.com/camilotayac/SMF-OPENMM]],
  )
]

// --- PRELIMINARES (NUMERACIÓN ROMANA) ---
#set page(numbering: "i", header: none)
#counter(page).update(1)

#text(size: 15pt, weight: "bold")[Prefacio y cómo usar este libro]
#v(0.25em)
#line(length: 100%, stroke: 1.0pt + oi_blue)
#v(0.5em)

Este libro nace con un objetivo concreto: que cualquier estudiante o investigador nuevo, incluso sin experiencia previa en electromagnetismo computacional ni en dinámica molecular, pueda comprender *desde los primeros principios* qué ocurre cuando un sistema biológico entra en un campo magnético y sea capaz de programar, validar y depurar su propia implementación en OpenMM 8.

Para evitar los saltos bruscos habituales en artículos científicos especializados, la obra avanza en cuatro capas progresivas. Quienes ya dominan física general pueden pasar rápidamente por los Capítulos 1 y 2; quienes ya manejan dinámica molecular estándar pueden enfocarse desde el Capítulo 4. Al final de cada capítulo encontrarás ejemplos numéricos resueltos paso a paso y ejercicios propuestos cuyas soluciones breves figuran en el Apéndice A.

#idea_clave("Sistema doble de trazabilidad bibliográfica")[
  En esta edición distinguimos con absoluta honestidad dos tipos de citas:
  + *Recuadros azules (`Fuente verificada`):* señalan el archivo real presente en el repositorio (`Paper/PDF/`, `Paper/MD/` o `smf_openmm/`), indicando *página, párrafo y línea exactos* extraídos y verificados con `PyMuPDF`.
  + *Recuadros ocres (`Libro de referencia`):* remiten a libros de texto universitarios clásicos (Halliday & Resnick, Griffiths, Goldstein, Frenkel & Smit) indicando capítulo y sección exacta para ampliar demostraciones.
]

#pagebreak()

#text(size: 15pt, weight: "bold")[Contenido general]
#v(0.2em)
#line(length: 100%, stroke: 1.0pt + oi_blue)
#v(0.3em)
#{
  set text(size: 8.1pt)
  set par(leading: 0.36em, spacing: 0.42em)
  outline(title: none, indent: 1.2em, depth: 2)
}

// --- CUERPO PRINCIPAL (NUMERACIÓN ARÁBIGA DESDE 1) ---
#set page(
  numbering: "1",
  header: context [
    #set text(size: 8.0pt, fill: luma(60))
    #grid(
      columns: (1fr, auto),
      [Campos Magnéticos en Dinámica Molecular con OpenMM 8],
      [#counter(page).display()],
    )
    #v(-0.4em)
    #line(length: 100%, stroke: 0.4pt + luma(150))
  ],
)
#counter(page).update(1)

#set heading(numbering: "1.1")
#show heading: set text(fill: black, weight: "bold")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 0.2em, below: 0.85em, sticky: true)[
    #if it.numbering != none [
      #text(size: 9.0pt, fill: oi_blue, weight: "bold")[CAPÍTULO #counter(heading).display()]
      #v(0.15em)
    ]
    #text(size: 16pt, fill: black, hyphenate: false)[#it.body]
    #v(0.25em)
    #line(length: 100%, stroke: 1.1pt + oi_blue)
  ]
}
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.45em, sticky: true)[#text(size: 11.4pt, fill: black)[#it]]
#show heading.where(level: 3): it => block(above: 0.9em, below: 0.35em, sticky: true)[#text(size: 10.1pt, fill: oi_blue)[#it]]

#parte("I", "Fundamentos Físicos y Matemáticos desde Cero", "Vectores, leyes de Newton, energía potencial, torque, electricidad, magnetismo y respuesta de la materia.")
#include "chapters/cap01.typ"
#include "chapters/cap02.typ"

#parte("II", "Dinámica Molecular y Mecánica Estadística", "Campos de fuerza, agua explícita, restricciones holonómicas, integradores, temperatura y teorema de Bohr–van Leeuwen.")
#include "chapters/cap03.typ"

#parte("III", "Física Magnética Biomolecular", "Propagador Boris-BAOAB, anisotropía diamagnética de Worcester y Babaei, y gradiente magnético de Kelvin.")
#include "chapters/cap04.typ"
#include "chapters/cap05.typ"
#include "chapters/cap06.typ"

#parte("IV", "Programación en OpenMM 8 y Validación Experimental", "Implementación línea por línea, mapeador pre-MD en JSON, EGFR-KD (2GS6) y verificación científica.")
#include "chapters/cap07.typ"
#include "chapters/cap08.typ"
#include "chapters/cap09.typ"
#include "chapters/cap10.typ"

#parte("V", "Apéndices, Soluciones y Trazabilidad Bibliográfica", "Soluciones breves de los ejercicios, glosario de constantes CODATA 2018 y matriz maestra de fuentes verificadas.")
#include "chapters/apendices.typ"
