#import "../template.typ": *

= Mecánica clásica: vectores, fuerza, energía potencial y torque

Cuando una persona nueva escucha expresiones como "fuerza de Lorentz", "torque diamagnético" o "gradiente de energía potencial", es habitual que todo parezca un muro de ecuaciones desconectadas. Este capítulo construye, desde cero absoluto, el lenguaje físico y matemático necesario para comprender cada línea de código de dinámica molecular en campos magnéticos.

== Cantidades escalares y vectoriales

En física existen dos tipos básicos de magnitudes:

- *Escalar:* queda completamente definido por un solo número y su unidad. Ejemplos cotidianos y moleculares son la masa de un ion sodio ($m = 22.99 "u"$), la temperatura del agua ($T = 310.0 "K"$), la carga eléctrica de un protón ($q = +1.602 times 10^(-19) "C"$) o la energía potencial de una proteína.
- *Vector:* además de magnitud (cuánto mide) y unidad, necesita *dirección y sentido*. Ejemplos son la posición $bold(r) = (x, y, z)$, la velocidad $bold(v) = (v_x, v_y, v_z)$, la aceleración $bold(a)$, la fuerza $bold(F)$ y el campo magnético $bold(B)$.

La magnitud o norma de un vector tridimensional $bold(a) = (a_x, a_y, a_z)$ se obtiene con el teorema de Pitágoras en tres dimensiones:

$ norm(bold(a)) = sqrt(a_x^2 + a_y^2 + a_z^2). $

Si dividimos un vector por su propia norma obtenemos un *vector unitario* $hat(bold(a)) = bold(a) / norm(bold(a))$, cuya longitud es exactamente $1$. Los vectores unitarios de los ejes cartesianos se denotan $hat(bold(e))_x = (1, 0, 0)$, $hat(bold(e))_y = (0, 1, 0)$ y $hat(bold(e))_z = (0, 0, 1)$.

== Producto punto y producto cruz

En magnetismo molecular hay dos operaciones entre vectores que aparecen constantemente: el producto punto y el producto cruz.

=== Producto punto (resultado escalar)
El producto punto mide qué tanto apuntan dos vectores en la misma dirección:

$ bold(a) dot bold(b) = a_x b_x + a_y b_y + a_z b_z = norm(bold(a)) norm(bold(b)) cos theta, $

donde $theta$ es el ángulo entre ambos vectores. Sus tres casos fundamentales son:
+ Si $bold(a)$ y $bold(b)$ son paralelos ($theta = 0 degree$), entonces $cos 0 degree = 1$ y el producto punto es máximo.
+ Si son perpendiculares ($theta = 90 degree$), entonces $cos 90 degree = 0$ y $bold(a) dot bold(b) = 0$. Esta propiedad demostrará que el campo magnético no realiza trabajo sobre una carga.
+ Si son antiparalelos ($theta = 180 degree$), entonces $cos 180 degree = -1$.

=== Producto cruz (resultado vectorial)
El producto cruz genera un *tercer vector* que es simultáneamente perpendicular a $bold(a)$ y a $bold(b)$:

$ bold(a) times bold(b) = (a_y b_z - a_z b_y, space a_z b_x - a_x b_z, space a_x b_y - a_y b_x). $

Su magnitud es $norm(bold(a) times bold(b)) = norm(bold(a)) norm(bold(b)) sin theta$, que equivale al área del paralelogramo formado por ambos vectores. Su sentido sigue la *regla de la mano derecha*: al apuntar los dedos desde $bold(a)$ hacia $bold(b)$ por el ángulo más corto, el pulgar señala $bold(a) times bold(b)$. Una consecuencia vital es la antisimetría: $bold(b) times bold(a) = -(bold(a) times bold(b))$.

#texto_base(
  "Halliday, Resnick y Walker (2014)",
  "Fundamentals of Physics (10th ed.)",
  "Capítulo 3: Vectors (Secciones 3.1 a 3.3)",
  nota: "Definición geométrica y por componentes de vectores, producto escalar y producto vectorial con regla de la mano derecha."
)

== ¿Qué es una fuerza? Leyes de Newton

Una *fuerza* es una interacción física capaz de cambiar el estado de movimiento de un cuerpo (su velocidad, su dirección o ambas) o de deformarlo. En el Sistema Internacional se mide en newtons ($1 "N" = 1 "kg" dot "m/s"^2$). En dinámica molecular se suele emplear $1 "kJ/(mol·nm)"$ por comodidad atómica.

Las tres leyes de Newton gobiernan toda simulación atomística clásica:
+ *Primera ley (inercia):* si la suma neta de fuerzas sobre un átomo es cero ($sum bold(F) = bold(0)$), su velocidad permanece constante.
+ *Segunda ley (ecuación de movimiento):* la fuerza neta produce una aceleración proporcional a la inversa de la masa:
  $ bold(F) = m bold(a) = m frac(dif bold(v), dif t) = m frac(dif^2 bold(r), dif t^2). $
  Esta es la ecuación diferencial que OpenMM resuelve millones de veces para cada átomo en la caja de simulación.
+ *Tercera ley (acción y reacción):* si el átomo $A$ ejerce una fuerza $bold(F)_(A B)$ sobre el átomo $B$, entonces $B$ ejerce sobre $A$ una fuerza de igual magnitud y sentido contrario ($bold(F)_(B A) = -bold(F)_(A B)$). Por ello, toda interacción interna (enlaces, van der Waals, Coulomb o fuerzas diamagnéticas relativas) tiene suma traslacional total igual a cero.

== Trabajo, energía potencial y gradiente ($bold(F) = -nabla U$)

El *trabajo* realizado por una fuerza a lo largo de un pequeño desplazamiento $dif bold(r)$ es el producto punto:

$ dif W = bold(F) dot dif bold(r). $

La *potencia* instantánea (rapidez con que se transfiere energía) se obtiene dividiendo entre $dif t$:

$ P = frac(dif W, dif t) = bold(F) dot bold(v). $

La *energía cinética* de una partícula en movimiento es $E_k = frac(1, 2) m norm(bold(v))^2$. Si el trabajo realizado por una fuerza entre dos puntos depende únicamente del inicio y del final (no del camino), la fuerza es *conservativa* y puede escribirse como el gradiente negativo de una *energía potencial* $U(x, y, z)$:

$ bold(F)(x, y, z) = -nabla U = -(frac(partial U, partial x), space frac(partial U, partial y), space frac(partial U, partial z)). $

El signo menos tiene una intuición física clarísima: *los cuerpos siempre son empujados cuesta abajo en el paisaje de energía potencial*, hacia donde $U$ disminuye más rápido (@diag-01, panel *b*). Cuando un sistema alcanza el fondo de un pozo de energía, la pendiente es cero y por tanto $bold(F) = bold(0)$: ese es un punto de equilibrio.

#figure(
  image("../figures_didactic/diag_01_vectores_fuerza_torque.png", width: 98%),
  caption: [Conceptos geométricos fundamentales de la mecánica clásica: *a*, producto cruz y regla de la mano derecha para $bold(F)_L = q(bold(v) times bold(B))$; *b*, fuerza conservativa como pendiente negativa de la energía potencial $F = -frac(dif U, dif x)$; *c*, par de fuerzas con suma traslacional nula pero torque neto distinto de cero.],
) <diag-01>

== Momento lineal, momento angular y torque

Cuando una fuerza empuja el centro de masa de una molécula, produce traslación. Cuando dos fuerzas iguales y opuestas actúan en puntos distintos de una misma molécula, su suma es cero ($bold(F) + (-bold(F)) = bold(0)$), pero hacen *girar* la molécula (@diag-01, panel *c*). Esa capacidad de producir rotación se llama *torque* o par de fuerzas:

$ bold(tau) = bold(r) times bold(F), $

donde $bold(r)$ es el vector desde el eje de giro (o centro de masa) hasta el punto de aplicación de la fuerza. Si la energía potencial depende de un ángulo de orientación $theta$, el torque escalar en ese plano es simplemente:

$ tau = -frac(dif U, dif theta). $

Además, así como la fuerza es la derivada temporal del momento lineal $bold(p) = m bold(v)$ ($bold(F) = dif bold(p) / dif t$), el torque es la derivada temporal del *momento angular* $bold(L) = bold(r) times bold(p)$ ($bold(tau) = dif bold(L) / dif t$).

#texto_base(
  "Goldstein, Poole y Safko (2002)",
  "Classical Mechanics (3rd ed.)",
  "Capítulo 1: Survey of the Elementary Principles (Secciones 1.1 a 1.3)",
  nota: "Conservación de momento lineal, momento angular, fuerzas conservativas y relación entre energía potencial y torque."
)

#ejemplo("Producto cruz, norma y torque en un plano")[
  Suponga una velocidad $bold(v) = (2, 0, 0) "nm/ps"$ y un campo $bold(B) = (0, 0, 5) "T"$. Calcule $bold(v) times bold(B)$ y verifique que es perpendicular a $bold(v)$ y a $bold(B)$.\
  *Solución:* usando la fórmula por componentes:
  - Componente $x$: $(0)(5) - (0)(0) = 0$.
  - Componente $y$: $(0)(0) - (2)(5) = -10$.
  - Componente $z$: $(2)(0) - (0)(0) = 0$.\
  Así, $bold(v) times bold(B) = (0, -10, 0) "nm·T/ps"$. Comprobación de perpendicularidad: $bold(v) dot (bold(v) times bold(B)) = 2(0) + 0(-10) + 0(0) = 0$ y $bold(B) dot (bold(v) times bold(B)) = 0$. Para una carga positiva ($q > 0$), la fuerza apunta en $-y$.
]

#ejemplo("Fuerza a partir de un enlace químico armónico")[
  Un enlace C–O se modela con $U(r) = frac(1, 2) k (r - r_0)^2$, donde $k = 4000 "kJ/(mol·nm"^2)$ y $r_0 = 0.123 "nm"$. Calcule la fuerza cuando se estira a $r = 0.133 "nm"$.\
  *Solución:* $F(r) = -frac(dif U, dif r) = -k (r - r_0) = -4000 times (0.133 - 0.123) = -40.0 "kJ/(mol·nm)"$. El signo negativo confirma que la fuerza tira del átomo *de regreso* hacia la longitud de equilibrio $r_0$.
]

#ejercicios[
  + Dados $bold(a) = (1, 2, 0)$ y $bold(b) = (0, 3, 4)$, calcule $bold(a) dot bold(b)$, $bold(a) times bold(b)$ y el ángulo entre ambos vectores.
  + Demuestre que para cualquier vector $bold(v)$ y $bold(B)$, se cumple $(bold(v) times bold(B)) dot bold(v) = 0$. ¿Qué implicación física tiene esto para la energía cinética?
  + Un resorte molecular tiene energía potencial $U(x) = 3 x^4 - 6 x^2$ (unidades arbitrarias). Encuentre sus posiciones de equilibrio ($F = 0$) e indique cuáles son mínimas (estables) y cuáles máximas (inestables).
  + Una subunidad diamagnética tiene energía $U(theta) = -U_0 cos^2 theta$. Derive $tau(theta) = -frac(dif U, dif theta)$ y determine para qué ángulo $theta$ entre $0 degree$ y $90 degree$ el torque es máximo.
]
