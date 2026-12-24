#import "../template.typ": *

= Fuerza de Lorentz en solución, propagador Boris-BAOAB y transporte iónico

Ahora conectamos la física básica de los Capítulos 1 y 2 con la dinámica molecular del Capítulo 3 para implementar la fuerza de Lorentz $bold(F)_L = q(bold(v) times bold(B))$ de manera matemáticamente exacta.

== Conversión exacta de unidades CODATA 2018

OpenMM 8 almacena posiciones en nanómetros (`nm`), tiempos en picosegundos (`ps`), masas en daltons (`u`), cargas en cargas elementales (`e`) y energías en kilojoules por mol (`kJ/mol`). En un paso de integración necesitamos calcular la frecuencia angular ciclotrónica $bold(Omega) = (q/m) bold(B)$ en `"ps"^(-1)`.

Partimos de los valores exactos CODATA 2018:
- $e = 1.602176634 times 10^(-19) "C"$.
- $N_A = 6.02214076 times 10^(23) "mol"^(-1)$.
- Constante de Faraday: $F_A = e N_A = 96 485.33212331001 "C/mol"$.
- $1 "u" = 10^(-3) "kg/mol" / N_A$, y $1 "s" = 10^(12) "ps"$.

Sustituyendo estas relaciones:

$ omega_c ["ps"^(-1)] = frac(q [e] dot e dot B ["T"], m ["u"] dot 10^(-3) / N_A) times 10^(-12) = (F_A times 10^(-9)) frac(q B, m) = c_L frac(q B, m), $

donde:

$ c_L = 9.648533212331001 times 10^(-5) "ps"^(-1) dot "u" dot e^(-1) dot "T"^(-1). $

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/lorentz.py",
  linea: "30-31",
  nota: "Definición exacta de LORENTZ_CONV = 9.648533212331001e-5 a partir de F_A * 1e-9."
)

== Por qué falla el integrador truncado de Spreiter y Walter

Cuando la aceleración contiene un término dependiente de la velocidad ($bold(a) = bold(f)/m + bold(v) times bold(Omega)$), el algoritmo de Spreiter y Walter (1999) trunca la solución exponencial en serie de Taylor hasta orden $O(Delta t^2)$. El problema es que esa aproximación *no es ortogonal*: su matriz de transición en el plano perpendicular tiene determinante mayor que $1$, multiplicando la energía cinética por un factor exacto en cada paso:

$ frac(E_k(t + Delta t), E_k(t)) = 1 + frac(1, 4)(Omega Delta t)^4. $

Después de $N$ pasos, el error acumulado es $(1 + frac(1, 4)(Omega Delta t)^4)^N - 1$. Bajo campos intensos o simulaciones largas, el sistema se calienta artificialmente de forma incontrolada.

#fuente(
  "Nieto-Giraldo, Rodas Rodríguez y Torres-Osorio (2025), RSC Adv. 15:7121-7126",
  "Paper/PDF/nieto.pdf",
  pag: 2, parr: 13, linea: 2,
  nota: "Referencia explícita a la metodología propuesta por Spreiter y Walter (1999) implementada dentro del algoritmo de velocidad de Verlet."
)

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/lorentz.py",
  linea: "221-250",
  nota: "Función create_spreiter_walter_integrator utilizada como referencia negativa para demostrar la deriva energética."
)

== Derivación paso a paso de la rotación exacta de Boris

El algoritmo de Boris (1970) trata la rotación magnética usando la regla del punto medio implícito:

$ frac(bold(v)^(+) - bold(v)^(-), delta t) = (frac(bold(v)^(+) + bold(v)^(-), 2)) times bold(Omega). $

Definimos el vector de rotación de medio subpaso $bold(t) = frac(delta t, 2) bold(Omega)$. Para una cadena simétrica donde cada rotación dura $delta t = Delta t / 2$, se obtiene $bold(t) = frac(Delta t, 4) (c_L q / m) bold(B)$. Al resolver algebraicamente esta ecuación implícita mediante el truco geométrico de Boris (que no requiere senos, cosenos ni raíces cuadradas):

$ bold(s) = frac(2 bold(t), 1 + norm(bold(t))^2), wide bold(v)' = bold(v)^(-) + bold(v)^(-) times bold(t), wide bold(v)^(+) = bold(v)^(-) + bold(v)' times bold(s). $

Esta transformación satisface $norm(bold(v)^(+)) = norm(bold(v)^(-))$ de manera *algebraicamente exacta* y preserva el volumen del espacio de fase (determinante del jacobiano igual a $1$).

#fuente(
  "Geiser y Riedel (2014), Comparison of Integrators for Electromagnetic PIC",
  "Paper/PDF/boris-integrators-comparison-2014.pdf",
  pag: 4, parr: 11, linea: 1,
  nota: "Formulación explícita del integrador de Boris; p. 14 párr. 8 analiza la frecuencia de Larmor en el operador de rotación."
)

#fuente(
  "He, Sun, Zhou, Liu y Qin (2015), arXiv:1509.07794",
  "Paper/PDF/he-2015-volume-preserving-charged-particles.pdf",
  pag: 2, parr: 6, linea: 1,
  nota: "Demostración de que los algoritmos preservadores de volumen acotan a largo plazo el error en las leyes de conservación."
)

== Factorización simétrica Boris-BAOAB y restricciones holonómicas

Para combinar fuerzas conservativas, rotación de Boris y termostato de Langevin en un esquema simétrico de segundo orden, `SMF-OPENMM` implementa la secuencia *B-A-R-O-R-A-B* (@diag-03):
+ *B ($Delta t / 2$):* impulso conservativo `v += 0.5 * dt * f / m`.
+ *A ($Delta t / 2$):* deriva de posiciones `x += 0.5 * dt * v`.
+ *R ($Delta t / 2$):* primera rotación exacta de Boris.
+ *O ($Delta t$):* actualización exacta de Ornstein-Uhlenbeck (`v = a_lang*v + b_lang*sqrt(kT/m)*gaussian`).
+ *R ($Delta t / 2$):* segunda rotación exacta de Boris (reutiliza `t_vec` y `s_vec` ya calculados).
+ *A ($Delta t / 2$):* segunda deriva de posiciones.
+ *B ($Delta t / 2$):* segundo impulso conservativo (evalúa fuerzas una sola vez por paso).

#figure(
  image("../figures_didactic/diag_03_boris_baoab.png", width: 98%),
  caption: [Esquema simétrico Boris-BAOAB: *a*, secuencia completa B-A-R-O-R-A-B por paso de tiempo; *b*, geometría de la rotación ortogonal exacta de Boris (izquierda) y corrector de punto medio implícito sobre el espacio tangente para restricciones rígidas SETTLE y SHAKE (derecha).],
) <diag-03>

Cuando existen restricciones rígidas entre átomos con distinta relación $q/m$ (por ejemplo, en agua SPC/E o TIP3P, donde el oxígeno tiene $q/m approx -0.052$ y cada hidrógeno $+0.41$ en unidades relativas), la rotación libre saca las velocidades del plano tangente permitido por el enlace rígido. Una proyección simple $cal(P)_T(bold(v)^(+))$ destruye energía cinética en proporción a $(Omega Delta t)^2$ por paso, enfriando artificialmente el agua. Iterando dos veces la ecuación de punto medio implícito sobre el espacio tangente:

$ bold(v)^((k+1)) = cal(P)_T [ bold(v)^(-) + (bold(v)^(-) + bold(v)^((k))) times bold(t) ], $

se recupera la conservación de energía total NVE incluso a $B = 500 000 "T"$.

== Pseudomomento magnético y seguridad ante sitios virtuales ($m = 0$)

Bajo un campo magnético uniforme $bold(B)$, el momento lineal mecánico $bold(P)_("CM") = sum_i m_i bold(v)_i$ no se conserva porque las cargas opuestas sienten fuerzas en sentidos contrarios. La cantidad conservada es el *pseudomomento magnético*:

$ bold(K) = bold(P)_("CM") - bold(d) times bold(B), $

donde $bold(d) = sum_i q_i bold(r)_i$ es el momento dipolar eléctrico total. Por eso, en OpenMM *siempre debe desactivarse `CMMotionRemover`*. Igualmente, para sitios virtuales o átomos congelados con $m_i = 0$, el factor `qm` se precomputa en CPU asignando exactamente `0.0`, evitando divisiones `0/0` en la GPU.

#fuente(
  "Peters, Tellgren y Helgaker (2023), arXiv:2306.08332",
  "Paper/PDF/peters-2023-propagators-md-magnetic-field.pdf",
  pag: 1, parr: 5, linea: 4,
  nota: "Comparación entre propagadores ACM, Tajima y expansión exponencial de Magnus para dinámica molecular en campo magnético."
)

#figure(
  image("../../figures/fig_nb01_1.png", width: 88%),
  caption: [Resultados reales del Cuaderno 01 en OpenMM 8.6.1: trayectoria ciclotrónica exacta de un ion $"Na"^+$ y conservación de energía cinética de Boris-BAOAB ($6.048 times 10^(-15)$) frente a Spreiter-Walter ($1.552 times 10^(-3)$) a $1 "MT"$.],
)

== Difusión anisotrópica de Langevin-Lorentz y efecto Hall

En presencia de fricción viscosa $gamma$ y un campo $bold(B) = B_z hat(bold(e))_z$, definimos el parámetro adimensional de magnetización $kappa = omega_c / gamma$. La difusión a lo largo del campo no cambia, mientras que la difusión perpendicular se reduce y aparece un flujo transversal impar (efecto Hall):

$ D_parallel = D_0 = frac(k_B T, m gamma), wide D_perp = frac(D_0, 1 + kappa^2), wide D_("Hall") = frac(kappa D_0, 1 + kappa^2). $

#fuente(
  "Abdoli, Vuijk, Sommer, Brader y Sharma (2020), Phys. Rev. E 101:012120",
  "Paper/PDF/vuijk-2019-lorentz-anisotropic-diffusion.pdf",
  pag: 1, parr: 8, linea: 7,
  nota: "Matriz de fricción modificada por la fuerza de Lorentz que origina flujos perpendiculares no difusivos y reducción perpendicular 1/(1+κ²)."
)

#figure(
  image("../../figures/fig_nb01_2.png", width: 84%),
  caption: [Validación en el Cuaderno 01 de la ley exacta $D_perp / D_0 = 1 / (1 + kappa^2)$ e invarianza de $D_parallel / D_0$ usando el integrador Boris-BAOAB en OpenMM 8.6.1.],
)

#figure(
  image("../../figures/fig_nb02_1.png", width: 85%),
  caption: [Validación en el Cuaderno 02 del teorema de Bohr–van Leeuwen en agua explícita SPC/E con NaCl ($933$ átomos) desde $0 "T"$ hasta $500 "kT"$ usando el corrector tangente sobre SETTLE.],
)

#ejemplo("Cálculo numérico de un paso de rotación de Boris")[
  Para un ion $"Na"^+$ ($q = +1 e$, $m = 22.99 "u"$) con $Delta t = 0.010 "ps"$, $B_z = 1 000 000 "T"$ ($1 "MT"$) y $bold(v)^(-) = (0.50, 0.00, 0.20) "nm/ps"$:\
  + $c_L q / m = (9.648533 times 10^(-5))(1) / 22.99 = 4.1968 times 10^(-6) "ps"^(-1) "T"^(-1)$.
  + $t_z = frac(0.010, 4)(4.1968 times 10^(-6))(10^6) = 0.010492$.
  + $s_z = frac(2 t_z, 1 + t_z^2) = frac(0.020984, 1 + 0.000110) = 0.020982$.
  + $bold(v)' = (0.50, 0, 0.20) + (0, -0.50 t_z, 0) = (0.50, -0.005246, 0.20)$.
  + $bold(v)^(+) = (0.50, 0, 0.20) + (-0.005246 s_z, -0.50 s_z, 0) = (0.499890, -0.010491, 0.20)$.\
  *Verificación de norma:* $norm(bold(v)^(-))^2 = 0.25 + 0.04 = 0.290000$; $norm(bold(v)^(+))^2 = 0.249890 + 0.000110 + 0.04 = 0.290000$. ¡Conservación exacta!
]

#ejemplo("Amplificación energética teórica de Spreiter y Walter a 1 MT")[
  Con los mismos datos ($Omega Delta t = 4 t_z = 0.041968$) y $N = 2 000$ pasos:\
  $ frac(Delta E_k, E_(k,0)) = (1 + frac(1, 4)(0.041968)^4)^(2 000) - 1 = (1 + 7.756 times 10^(-7))^(2 000) - 1 approx 1.552 times 10^(-3). $
  Este valor coincide en cuatro cifras con la deriva medida en el Cuaderno 01 (`1.552e-03`), frente a `6.048e-15` en Boris-BAOAB.
]

#ejercicios[
  + Demuestre algebraicamente que la rotación de Boris $bold(v)^(+) = bold(v)^(-) + bold(v)' times bold(s)$ con $bold(s) = 2 bold(t)/(1 + norm(bold(t))^2)$ satisface exactamente $norm(bold(v)^(+))^2 = norm(bold(v)^(-))^2$.
  + ¿Por qué el vector `t_vec` usa el factor `0.25 * dt` y no `0.5 * dt` dentro de la factorización B-A-R-O-R-A-B?
  + Para un ion con $kappa = 3.0$, ¿en qué porcentaje se reduce su coeficiente de difusión perpendicular $D_perp$ respecto a $D_0$?
  + ¿Qué ocurre numéricamente en OpenMM si no se asigna `qm = 0.0` al sitio virtual M de una molécula de agua TIP4P?
]
