// Plantilla editorial universitaria para el libro SMF-OPENMM (Typst 0.13)
// Paleta accesible Okabe-Ito, numeración romana en preliminares y arábiga en capítulos,
// ecuaciones numeradas (1), (2), ... y cajas pedagógicas diferenciadas.

#let oi_blue = rgb("#0072B2")
#let oi_sky = rgb("#56B4E9")
#let oi_green = rgb("#009E73")
#let oi_orange = rgb("#E69F00")
#let oi_vermilion = rgb("#D55E00")
#let oi_purple = rgb("#CC79A7")

#let parte(numero, titulo, subtitulo) = {
  pagebreak(weak: true)
  v(2.6cm)
  block(width: 100%)[
    #text(size: 11pt, weight: "bold", fill: oi_blue, tracking: 1.5pt)[PARTE #numero]
    #v(0.5cm)
    #line(length: 28%, stroke: 2.5pt + oi_blue)
    #v(0.5cm)
    #text(size: 24pt, weight: "bold", fill: black, hyphenate: false)[#titulo]
    #v(0.6cm)
    #text(size: 11.5pt, fill: luma(65), style: "italic")[#subtitulo]
  ]
  v(1fr)
  pagebreak(weak: true)
}

// Cita verificada contra archivo real de Paper/PDF, Paper/MD o código fuente smf_openmm
#let fuente(autor, archivo, pag: none, parr: none, linea: none, nota: none) = {
  block(
    breakable: false,
    above: 0.55em,
    below: 0.7em,
    width: 100%,
    fill: rgb("#F2F6FA"),
    stroke: (left: 2.5pt + oi_blue, rest: 0.35pt + rgb("#C5D4E2")),
    inset: (x: 8pt, y: 5pt),
    radius: 2pt,
  )[
    #set text(size: 8.1pt, fill: black)
    #set par(justify: true, leading: 0.48em, spacing: 0.25em)
    #text(weight: "bold", fill: oi_blue)[Fuente verificada:] #autor | *Archivo:* #raw(archivo)
    #if pag != none [ | *Pág.* #pag]
    #if parr != none [, *Párr.* #parr]
    #if linea != none [, *Línea* #linea]
    #if nota != none [ \ #text(style: "italic", fill: luma(55))[Ubicación exacta: #nota] ]
  ]
}

// Referencia honesta a libro de texto universitario clásico (sin inventar líneas de PDFs externos)
#let texto_base(autor, libro, seccion, nota: none) = {
  block(
    breakable: false,
    above: 0.5em,
    below: 0.65em,
    width: 100%,
    fill: rgb("#F8F6F2"),
    stroke: (left: 2.5pt + oi_orange, rest: 0.35pt + rgb("#E3D6BF")),
    inset: (x: 8pt, y: 5pt),
    radius: 2pt,
  )[
    #set text(size: 8.1pt, fill: black)
    #set par(justify: true, leading: 0.48em, spacing: 0.25em)
    #text(weight: "bold", fill: rgb("#8F6200"))[Libro de referencia:] #autor. #emph[#libro]. *Sección:* #seccion.
    #if nota != none [ \ #text(style: "italic", fill: luma(55))[#nota] ]
  ]
}

#let idea_clave(titulo, cuerpo) = block(
  breakable: false,
  above: 0.7em,
  below: 0.7em,
  width: 100%,
  fill: rgb("#EEF7F4"),
  stroke: (left: 2.5pt + oi_green, rest: 0.35pt + rgb("#B9DDD2")),
  inset: (x: 9pt, y: 6.5pt),
  radius: 2pt,
)[
  #text(size: 9pt, weight: "bold", fill: rgb("#006B4E"))[#titulo]
  #v(0.25em)
  #set text(size: 9.1pt)
  #cuerpo
]

#let alerta(titulo, cuerpo) = block(
  breakable: false,
  above: 0.7em,
  below: 0.7em,
  width: 100%,
  fill: rgb("#FDF3EE"),
  stroke: (left: 2.5pt + oi_vermilion, rest: 0.35pt + rgb("#EBC5B2")),
  inset: (x: 9pt, y: 6.5pt),
  radius: 2pt,
)[
  #text(size: 9pt, weight: "bold", fill: rgb("#9E4400"))[#titulo]
  #v(0.25em)
  #set text(size: 9.1pt)
  #cuerpo
]

#let ejemplo(titulo, cuerpo) = block(
  breakable: false,
  above: 0.75em,
  below: 0.75em,
  width: 100%,
  fill: rgb("#FAFBFD"),
  stroke: (left: 2.5pt + oi_purple, rest: 0.45pt + rgb("#D7C2D1")),
  inset: (x: 9pt, y: 6.5pt),
  radius: 2pt,
)[
  #text(size: 9pt, weight: "bold", fill: rgb("#7E3B63"))[Ejemplo resuelto: #titulo]
  #v(0.25em)
  #set text(size: 9.0pt)
  #set par(leading: 0.56em)
  #cuerpo
]

#let ejercicios(lista) = block(
  breakable: true,
  above: 0.9em,
  below: 0.5em,
  width: 100%,
  fill: rgb("#F7F8FA"),
  stroke: (top: 1.1pt + oi_blue, bottom: 0.8pt + oi_blue),
  inset: (x: 9pt, y: 7pt),
)[
  #text(size: 9.6pt, weight: "bold", fill: oi_blue)[Ejercicios propuestos]
  #v(0.25em)
  #set text(size: 9.0pt)
  #set par(leading: 0.55em)
  #lista
  #v(0.2em)
  #text(size: 7.9pt, style: "italic", fill: luma(70))[Las soluciones breves se encuentran en el Apéndice A.]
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
      inset: (x: 4.5pt, y: 3.6pt),
      table.hline(stroke: 1.0pt + black),
      table.header(..header.map(h => text(size: 8.3pt, weight: "bold")[#h])),
      table.hline(stroke: 0.55pt + black),
      ..rows.flatten().map(c => text(size: 8.0pt)[#c]),
      table.hline(stroke: 1.0pt + black),
    ),
  )
}
