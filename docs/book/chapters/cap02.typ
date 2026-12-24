#import "../template.typ": *

= Electricidad, magnetismo y respuesta magnética de la materia

Una vez que comprendemos qué son un vector, una fuerza, un potencial y un torque, podemos entender con total claridad cómo interactúan los campos eléctricos y magnéticos con los átomos, el agua, los iones y las proteínas.

== Carga eléctrica, ley de Coulomb y campo eléctrico

La *carga eléctrica* $q$ es una propiedad intrínseca de la materia que puede ser positiva o negativa y se cuantiza en múltiplos de la carga elemental $e = 1.602176634 times 10^(-19) "C"$. En un sistema biomolecular, los iones llevan cargas enteras (por ejemplo, $"Na"^+$ tiene $+1 e$ y $"Cl"^-$ tiene $-1 e$), mientras que los átomos de una molécula neutra como el agua poseen *cargas parciales* que reflejan la atracción desigual de electrones (en el agua TIP3P, el oxígeno tiene aproximadamente $-0.834 e$ y cada hidrógeno $+0.417 e$).

Dos cargas puntuales $q_1$ y $q_2$ separadas por una distancia $r$ se atraen (signos opuestos) o se repelen (signos iguales) según la ley de Coulomb:

$ bold(F)_E = frac(1, 4 pi epsilon_0) frac(q_1 q_2, r^2) hat(bold(r)). $

Resulta muy útil imaginar que una distribución de cargas genera en todo el espacio un *campo eléctrico* $bold(E)(bold(r))$ (medido en $"V/m"$ o en $"V/nm"$ en OpenMM). Cualquier partícula con carga $q$ colocada en ese punto siente una fuerza paralela al campo:

$ bold(F)_E = q bold(E). $

A diferencia del campo magnético, el campo eléctrico *sí realiza trabajo* sobre una carga en movimiento en dirección de $bold(E)$, acelerándola y entregándole o quitándole energía cinética.

== El campo magnético $bold(B)$ y la fuerza de Lorentz

El campo magnético (formalmente *densidad de flujo magnético*) se denota $bold(B)$ y se mide en *teslas* ($"T"$) en el Sistema Internacional, donde $1 "T" = 1 "N/(A·m)" = 1 "kg/(s"^2 dot "A)"$. En biología y medicina es frecuente encontrar también el *gauss* ($"G"$):

$ 1 "T" = 10 000 "G" = 10^4 "G". $

Para tener intuición de magnitudes reales: el campo magnético terrestre ronda los $50 mu"T"$ ($5 times 10^(-5) "T"$), un imán de refrigerador mide cerca de $5 "mT"$, los imanes permanentes de laboratorio empleados en estudios con células alcanzan entre $0.4$ y $1.0 "T"$, los escáneres clínicos de resonancia magnética operan típicamente entre $1.5$ y $7.0 "T"$, y los imanes superconductores de investigación alcanzan entre $9$ y $45 "T"$.

Cuando una carga $q$ está en presencia simultánea de $bold(E)$ y $bold(B)$, experimenta la *fuerza electromagnética completa de Lorentz*:

$ bold(F) = q (bold(E) + bold(v) times bold(B)). $

Observa la diferencia crucial entre los dos términos:
- $q bold(E)$ actúa incluso si la partícula está quieta ($bold(v) = bold(0)$).
- $q (bold(v) times bold(B))$ desaparece si la partícula está en reposo o si se mueve *exactamente paralela* a $bold(B)$ ($sin 0 degree = 0$).

Como $bold(v) times bold(B)$ es perpendicular a $bold(v)$, la potencia magnética $P_L = q(bold(v) times bold(B)) dot bold(v) = 0$. El campo magnético puro *solo cambia la dirección de la velocidad, nunca su rapidez*. Si $bold(B)$ apunta en $+z$ y un ion positivo se mueve en $+x$, la regla de la mano derecha da $bold(v) times bold(B)$ en $-y$, curvando la trayectoria en un círculo de *radio de Larmor* $r_L$ y *frecuencia ciclotrónica* $omega_c$:

$ omega_c = frac(|q| B, m), wide r_L = frac(m v_perp, |q| B), wide T_c = frac(2 pi, omega_c) = frac(2 pi m, |q| B). $

#texto_base(
  "Griffiths (2017)",
  "Introduction to Electrodynamics (4th ed.)",
  "Capítulo 5: Magnetostatics (Sección 5.1: The Lorentz Force Law)",
  nota: "Movimiento ciclotrónico, regla de la mano derecha y demostración rigurosa de que las fuerzas magnéticas no realizan trabajo."
)

#fuente(
  "Nieto-Giraldo, Rodas Rodríguez y Torres-Osorio (2025), RSC Adv. 15:7121-7126",
  "Paper/PDF/nieto.pdf",
  pag: 2, parr: 4, linea: 1,
  nota: "Incorporación del término magnético homogéneo de Lorentz en el algoritmo de velocidad de Verlet."
)

== Ausencia de monopolos magnéticos: $nabla dot bold(B) = 0$

En electricidad existen cargas positivas y negativas aisladas (monopolos), por lo que las líneas de campo eléctrico nacen en cargas positivas y mueren en negativas. En magnetismo *no existen polos norte o sur aislados*: las líneas de campo magnético siempre forman lazos cerrados. Matemáticamente, esto se expresa con la segunda ecuación de Maxwell:

$ nabla dot bold(B) = frac(partial B_x, partial x) + frac(partial B_y, partial y) + frac(partial B_z, partial z) = 0. $

Esta ley tiene una consecuencia práctica directa cuando simulamos gradientes magnéticos: si $B_z$ crece linealmente a lo largo del eje $z$ con pendiente $G_z = partial B_z / partial z$, entonces $partial B_x / partial x + partial B_y / partial y$ debe valer $-G_z$. Para un imán con simetría cilíndrica alrededor de $z$, el campo físico más sencillo cumple:

$ bold(B)(x, y, z) = (-frac(1, 2) G_z x, space -frac(1, 2) G_z y, space B_0 + G_z z). $

== Respuesta magnética de la materia: diamagnetismo, paramagnetismo y ferromagnetismo

Cuando aplicamos un campo magnético externo $bold(B)$ a un material, los electrones responden generando una *magnetización* inducida $bold(M)$. En materiales lineales y débiles, esta respuesta es proporcional al campo auxiliar $bold(H) approx bold(B) / mu_0$ (donde $mu_0 = 4 pi times 10^(-7) "N/A"^2$ es la permeabilidad del vacío):

$ bold(M) = chi bold(H). $

El coeficiente $chi$ se llama *susceptibilidad magnética* y clasifica la materia en tres familias:

#booktabs(
  columns: (1.1fr, 0.9fr, 1.4fr, 1.3fr),
  align: (left, center, left, left),
  caption: [Clasificación magnética de materiales relevantes en biofísica y biología molecular.],
  header: ("Tipo de magnetismo", "Signo de χ", "Origen microscópico", "Ejemplos biológicos"),
  rows: (
    ("Diamagnetismo", "χ < 0 (débil)", "Corrientes electrónicas inducidas (ley de Lenz) en orbitales cerrados", "Agua, proteínas, ADN, lípidos"),
    ("Paramagnetismo", "χ > 0 (moderado)", "Espines electrónicos desapareados que se alinean con B", "O₂, radicales libres, Fe³⁺, Mn²⁺"),
    ("Ferromagnetismo", "χ >> 0 (muy fuerte)", "Alineación cooperativa espontánea de dominios de espín", "Nanopartículas de Fe₃O₄ (magnetita)"),
  ),
)

El agua y casi todas las biomoléculas orgánicas son *diamagnéticas*: sus electrones están apareados, de modo que al entrar en un campo magnético se genera un dipolo inducido débil en dirección *opuesta* a $bold(B)$. Si el entorno es espacialmente no uniforme, la molécula diamagnética es ligeramente repelida hacia zonas de campo más bajo. Si además la molécula tiene forma anisótropa (plana como un anillo de benceno o alargada como una cadena hidrocarbonada), la facilidad con que se induce esa respuesta depende del ángulo respecto a $bold(B)$: esto es la *anisotropía diamagnética*.

#texto_base(
  "Griffiths (2017)",
  "Introduction to Electrodynamics (4th ed.)",
  "Capítulo 6: Magnetic Fields in Matter (Secciones 6.1 y 6.4)",
  nota: "Definición de magnetización M, campo auxiliar H, susceptibilidad magnética χ y contraste entre diamagnetismo, paramagnetismo y ferromagnetismo."
)

== Unidades de susceptibilidad: SI frente a micro-CGS

En artículos de química y biofísica (incluyendo Worcester, 1978 y Babaei et al., 2017) es habitual encontrar la susceptibilidad molar expresada en unidades CGS ($"cm"^3/"mol"$) o micro-CGS ($10^(-6) "cm"^3/"mol"$). La conversión exacta al Sistema Internacional es:

$ chi_("mol,SI") ["m"^3/"mol"] = 4 pi times 10^(-6) space chi_("mol,CGS") ["cm"^3/"mol"] = 4 pi times 10^(-12) space chi_(mu"CGS") [10^(-6) "cm"^3/"mol"]. $

Aprender a vigilar este factor $4 pi$ evita errores de un orden de magnitud entero al programar simulaciones biomoleculares. En el Capítulo 5 veremos cómo este $4 pi$ se cancela de forma exacta con el $4 pi$ de $mu_0 = 4 pi times 10^(-7) "N/A"^2$.

#fuente(
  "Babaei, Jones, Dayal y Mauter (2017), J. Chem. Theory Comput. 13(6):2945-2953",
  "Paper/PDF/acs.jctc.6b01251.pdf",
  pag: 8, parr: 24, linea: 1,
  nota: "Definición de la susceptibilidad magnética molar en unidades cm³/mol a partir de la relación entre magnetización y campo (Ecuaciones 1 y 2)."
)

#ejemplo("Radio de Larmor y periodo ciclotrónico de un ion Na⁺")[
  Un ion $"Na"^+$ ($q = +1 e = 1.602 times 10^(-19) "C"$, $m = 22.99 "u" = 3.818 times 10^(-26) "kg"$) se mueve perpendicularmente a un campo clínico de $B = 10.0 "T"$ con rapidez térmica típica $v_perp = 570 "m/s"$ (equivalente a $0.57 "nm/ps"$). Calcule $omega_c$, $r_L$ y $T_c$.\
  *Solución:*
  - $omega_c = frac(q B, m) = frac(1.602 times 10^(-19) times 10.0, 3.818 times 10^(-26)) = 4.20 times 10^7 "rad/s"$.
  - $r_L = frac(v_perp, omega_c) = frac(570, 4.20 times 10^7) = 1.36 times 10^(-5) "m" = 13.6 mu"m"$.
  - $T_c = frac(2 pi, omega_c) = 1.50 times 10^(-7) "s" = 150 "ns"$.\
  *Interpretación biofísica:* en agua a $310 "K"$, un ion choca con moléculas vecinas cada ~$0.1 "ps"$ ($1.5 times 10^6$ veces más rápido que un giro completo a $10 "T"$). Por eso los efectos directos de Lorentz sobre un ion libre requieren campos muy intensos o confinamientos especiales para curvar notablemente la trayectoria entre colisiones.
]

#ejemplo("Verificación de divergencia nula en un gradiente magnético")[
  Compruebe que $bold(B)(x, y, z) = (-frac(1, 2) G_z x, -frac(1, 2) G_z y, B_0 + G_z z)$ cumple la ley de Maxwell $nabla dot bold(B) = 0$.\
  *Solución:* calculamos cada derivada parcial:
  $ frac(partial B_x, partial x) = -frac(1, 2) G_z, wide frac(partial B_y, partial y) = -frac(1, 2) G_z, wide frac(partial B_z, partial z) = +G_z. $
  Sumando las tres: $-frac(1, 2) G_z - frac(1, 2) G_z + G_z = 0$ idénticamente para todo $(x, y, z)$.
]

#ejercicios[
  + Convierta un campo de resonancia magnética de $7.0 "T"$ a gauss. ¿Cuántas veces es mayor que el campo geomagnético ($50 mu"T"$)?
  + Un ion $"Cl"^-$ ($q = -1 e$, $m = 35.45 "u"$) viaja a $v_perp = 450 "m/s"$ en un campo de $B = 500 "T"$. Calcule su frecuencia ciclotrónica $omega_c$ y su radio de Larmor $r_L$.
  + Una molécula de agua tiene susceptibilidad volumétrica en SI $chi_v = -9.05 times 10^(-6)$ (adimensional) y el oxígeno disuelto $"O"_2$ es paramagnético ($chi_("mol,CGS") approx +3 449 times 10^(-6) "cm"^3/"mol"$). Si ambos entran en un gradiente magnético, ¿hacia qué región tiende a desplazarse cada uno?
  + Explique con sus palabras por qué dos átomos vecinos en la misma proteína pueden sentir valores distintos de $bold(B)$ cuando existe un gradiente espacial.
]
