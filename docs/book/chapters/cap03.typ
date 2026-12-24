#import "../template.typ": *

= Cómo funciona una simulación de dinámica molecular

La *dinámica molecular* (MD) es esencialmente un microscopio computacional: colocamos las coordenadas tridimensionales de miles de átomos (proteína, lípidos, agua e iones) dentro de un computador, definimos las fuerzas entre ellos y resolvemos numéricamente la segunda ley de Newton paso a paso en intervalos diminutos de tiempo ($Delta t approx 1$ a $2 "fs"$, donde $1 "fs" = 10^(-15) "s"$).

== Representación atómica, topología y campo de fuerza clásico

Un archivo de simulación separa dos tipos de información:
- *Coordenadas (`POSICIONES`):* una lista de tríos $(x_i, y_i, z_i)$ en nanómetros (o ångströms en archivos PDB) que indica dónde está cada átomo en un instante dado.
- *Topología:* la tabla de conectividad química que indica qué átomos pertenecen a qué residuo (por ejemplo `TYR 701`), qué átomos están unidos por enlace covalente, sus elementos químicos y masas.

Para calcular las fuerzas sobre cada átomo sin resolver la ecuación de Schrödinger en cada paso, la MD clásica aproxima la energía potencial total mediante un *campo de fuerza* empírico (como AMBER14, usado en este proyecto):

$ U_("total") = underbrace(sum_("enlaces") k_b (r - r_0)^2 + sum_("áng.") k_theta (theta - theta_0)^2 + sum_("died.") V_n [1 + cos(n phi - gamma)], "Términos enlazados (covalentes)") + underbrace(sum_(i < j) 4 epsilon_(i j) [ (frac(sigma_(i j), r_(i j)))^(12) - (frac(sigma_(i j), r_(i j)))^6 ] + sum_(i < j) frac(q_i q_j, 4 pi epsilon_0 r_(i j)), "Términos no enlazados (vdW y electrostática)"). $

Una vez conocida $U_("total")$, las fuerzas en OpenMM se obtienen derivando analíticamente respecto a cada coordenada: $bold(F)_i = -nabla_i U_("total")$. Para tratar de forma exacta la electrostática de largo alcance en una caja periódica se emplea el algoritmo *Particle Mesh Ewald* (PME), que divide la suma de Coulomb en una parte de corto alcance (espacio real) y otra de largo alcance resuelta rápidamente en el espacio de Fourier.

== Agua explícita, iones y condiciones periódicas (PBC)

Una proteína biológica no flota en el vacío: vive rodeada de moléculas de agua e iones fisiológicos (como $0.15 "M"$ de NaCl). Modelos rígidos como *TIP3P* o *SPC/E* representan cada molécula de agua como tres sitios con cargas parciales fijas y longitudes de enlace constantes.

Para evitar que una proteína choque contra paredes artificiales de la caja, se usan *condiciones periódicas de contorno* (PBC, @diag-02, panel *b*): la caja central se rodea imaginariamente de infinitas copias idénticas de sí misma. Si una molécula de agua sale por la cara derecha, simultáneamente entra su copia por la cara izquierda. Para interacciones de corto alcance se aplica la *convención de mínima imagen*, calculando distancias solo con la copia más cercana.

#figure(
  image("../figures_didactic/diag_02_campo_fuerza_md.png", width: 98%),
  caption: [Fundamentos de dinámica molecular clásica: *a*, componentes aditivos del campo de fuerza clásico (términos covalentes y no enlazados); *b*, condiciones periódicas de contorno (PBC) y ciclo cerrado de integración temporal en pasos de $Delta t$.],
) <diag-02>

== Restricciones holonómicas (`SHAKE` y `SETTLE`)

Las vibraciones más rápidas de una molécula ocurren en enlaces con hidrógeno (por ejemplo O–H o C–H, con periodo cercano a $10 "fs"$). Para poder usar un paso de tiempo de $Delta t = 2.0 "fs"$ sin que la simulación explote, fijamos la longitud de estos enlaces mediante *restricciones holonómicas* $g(bold(r)) = norm(bold(r)_a - bold(r)_b)^2 - d_(a b)^2 = 0$.
- *`SETTLE`:* resuelve analíticamente y a velocidad muy alta la geometría triangular rígida de moléculas de agua de tres sitios (TIP3P, SPC/E).
- *`SHAKE` / `CCMA`:* corrigen iterativamente las posiciones y velocidades de los enlaces proteína-hidrógeno (`HBonds`).

Como veremos en el Capítulo 4, estas restricciones tienen un papel matemático fundamental cuando se combina un campo magnético intenso con agua rígida.

== Integradores paso a paso: de Euler a Velocity-Verlet

Resolver $m bold(a) = bold(F)$ en un computador consiste en avanzar de $t$ a $t + Delta t$:
+ *Método de Euler (no usar en MD):* $bold(r)(t + Delta t) = bold(r)(t) + bold(v)(t) Delta t$, $bold(v)(t + Delta t) = bold(v)(t) + bold(a)(t) Delta t$. Este método no conserva la energía ni es reversible en el tiempo; la simulación diverge rápidamente.
+ *Velocity-Verlet (estándar en MD conservativa):*
  $ bold(v)(t + frac(Delta t, 2)) = bold(v)(t) + frac(Delta t, 2 m) bold(F)(t), $
  $ bold(r)(t + Delta t) = bold(r)(t) + bold(v)(t + frac(Delta t, 2)) Delta t, $
  $ bold(v)(t + Delta t) = bold(v)(t + frac(Delta t, 2)) + frac(Delta t, 2 m) bold(F)(t + Delta t). $
  Es reversible en el tiempo, simpléctico (preserva el volumen del espacio de fase) y acota el error de la energía total a lo largo de millones de pasos.

#texto_base(
  "Frenkel y Smit (2002)",
  "Understanding Molecular Simulation (2nd ed.)",
  "Capítulo 4: Molecular Dynamics Simulations (Secciones 4.1 a 4.3)",
  nota: "Integradores de Verlet y Velocity-Verlet, reversibilidad temporal, conservación de área en espacio de fase y algoritmos de restricción."
)

== Temperatura cinética, termostato de Langevin y distribución de Boltzmann

En mecánica estadística, la *temperatura cinética instantánea* $T_("kin")$ mide el promedio de energía cinética por grado de libertad mecánico activo ($N_("dof")$):

$ E_k = frac(1, 2) N_("dof") k_B T_("kin") arrow.r.double T_("kin") = frac(2 E_k, N_("dof") k_B N_A) quad ("con " E_k " en kJ/mol"). $

Aquí $k_B N_A = R = 8.314462618 times 10^(-3) "kJ/(mol·K)"$. Si el sistema tiene $N_("mov")$ átomos móviles ($m > 0$) y $N_("constr")$ restricciones activas, entonces:

$ N_("dof") = 3 N_("mov") - N_("constr") - delta_("CM"), $

donde $delta_("CM") = 3$ únicamente si el eliminador de movimiento del centro de masa (`CMMotionRemover`) está activo, y $0$ cuando lo desactivamos para respetar un campo magnético.

Para mantener la simulación a temperatura constante (colectivo *NVT*, por ejemplo $310.0 "K"$), se añade un *termostato de Langevin*, que simula los choques microscópicos con un baño térmico añadiendo fricción ($-gamma bold(v)$) y ruido aleatorio gaussiano balanceados por el teorema de fluctuación-disipación:

$ m frac(dif bold(v), dif t) = bold(F) - m gamma bold(v) + sqrt(2 m gamma k_B T) space bold(eta)(t). $

En equilibrio térmico a temperatura $T$, la probabilidad de observar una configuración con energía $U(bold(r))$ obedece la *distribución de Boltzmann*:

$ P(bold(r)) prop exp(-frac(U(bold(r)), k_B T)). $

Esta fórmula define la regla de oro de toda la biofísica molecular: *un efecto físico solo domina sobre el caos térmico cuando su cambio de energía $|Delta U|$ es comparable o mayor que $k_B T$* (aproximadamente $2.49 "kJ/mol"$ a $300.0 "K"$ y $2.58 "kJ/mol"$ a $310.0 "K"$).

== El teorema de Bohr–van Leeuwen

Antes de programar el campo magnético, existe un teorema clásico sorprendente que todo simulador debe conocer. Si escribimos la función de partición canónica de un sistema clásico de cargas en un campo magnético descrito por un potencial vectorial $bold(A)(bold(r))$:

$ Z(B) = frac(1, h^(3N) N!) integral dif^(3N) r integral dif^(3N) p exp(-frac(1, k_B T) [ sum_i frac(norm(bold(p)_i - q_i bold(A)(bold(r)_i))^2, 2 m_i) + U(bold(r)) ]). $

Haciendo el cambio de variable $bold(p)'_i = bold(p)_i - q_i bold(A)(bold(r)_i)$ en las integrales de momento (cuyo jacobiano vale exactamente $1$), el campo magnético desaparece por completo de la integral. La conclusión es contundente: *en equilibrio clásico bajo solo fuerza de Lorentz, todas las propiedades estáticas configuracionales como la función de distribución radial $g(r)$, la energía potencial media y la densidad son idénticas con $B = 0$ y con $B > 0$*.

#fuente(
  "Hernández Velázquez, Nussinov y Gama Goicochea (2023)",
  "Paper/PDF/bohr-van-leeuwen-2d-coulomb-magnetic-md-2023.pdf",
  pag: 3, parr: 22, linea: 1,
  nota: "Invarianza de sistemas clásicos en equilibrio frente al campo magnético externo según el teorema de Bohr–van Leeuwen; p. 5 párr. 6 verifica la invarianza de g(r)."
)

#idea_clave("Por qué este teorema es el mejor detector de errores")[
  En una simulación de agua con NaCl en equilibrio térmico con solo fuerza de Lorentz (sin campo eléctrico ni anisotropía diamagnética), si al encender $B$ notas que cambia $g_(O O)(r)$ o la energía potencial media, tu integrador tiene un error numérico. La fuerza de Lorentz sí altera la *dinámica* (cómo se mueven y difunden las partículas en el tiempo), pero nunca la *estática* en equilibrio.
]

#ejemplo("Cálculo exacto de N_dof en agua rígida TIP3P")[
  Calcule $N_("dof")$ para una caja periódica de $1 000$ moléculas de agua rígida TIP3P ($3 000$ átomos) con `removeCMMotion=False`.\
  *Solución:* cada molécula de agua tiene $3$ átomos ($3 times 3 = 9$ coordenadas cartesianas) y $3$ restricciones rígidas (`O-H1`, `O-H2` y `H1-H2`, equivalentes a $3$ grados de libertad fijados). Por tanto, cada agua aporta $9 - 3 = 6$ grados de libertad efectivos (3 traslacionales + 3 rotacionales). Para $1 000$ moléculas sin `CMMotionRemover`, $N_("dof") = 3(3 000) - 3(1 000) = 6 000$.
]

#ejemplo("Energía térmica molar k_B T a temperatura fisiológica")[
  Calcule $k_B T$ en `"kJ/mol"` a $T = 310.0 "K"$ ($37 degree"C"$).\
  *Solución:* $k_B N_A T = (8.314462618 times 10^(-3) "kJ/(mol·K)") times 310.0 "K" = 2.5775 "kJ/mol"$. Toda barrera orientacional magnética que pretenda alinear una proteína sin ayuda térmica debe superar este valor.
]

#ejercicios[
  + ¿Por qué el método de Euler no sirve para simular una molécula durante un nanosegundo?
  + En el ejemplo anterior, si el sistema tiene $1 000$ aguas rígidas TIP3P y además $10$ iones $"Na"^+$ y $10$ iones $"Cl"^-$ libres, ¿cuánto vale $N_("dof")$ con `removeCMMotion=False`?
  + Si en equilibrio clásico bajo fuerza de Lorentz de $100 "T"$ se observa un desplazamiento en el primer pico de $g_(O O)(r)$ del agua, ¿es un descubrimiento físico o un error numérico? Justifique.
  + Calcule la relación de probabilidades de Boltzmann $P_1 / P_2$ entre dos orientaciones cuya energía difiere en $Delta U = 5.155 "kJ/mol"$ a $310.0 "K"$.
]
