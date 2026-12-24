#import "../template.typ": *

= Gradientes magnéticos elevados y fuerza de Kelvin

En un campo magnético perfectamente uniforme ($bold(B) = "constante"$), las moléculas pueden girar (anisotropía diamagnética) o desviar sus velocidades (Lorentz), pero su centro de masa no sufre empuje magnético neto. En cambio, cuando el campo cambia de intensidad de un lugar a otro, nace una fuerza traslacional conocida como *fuerza de gradiente magnético* o *fuerza de Kelvin*.

== Derivación de la fuerza de Kelvin y signo físico

La energía potencial molar de una especie con susceptibilidad molar $chi_("mol")$ en un campo espacialmente variable $bold(B)(bold(r))$ es:

$ U_("grad")(bold(r)) = -frac(chi_("mol,SI"), 2 mu_0) norm(bold(B)(bold(r)))^2 = -c_("dia") chi_(mu"CGS") norm(bold(B)(bold(r)))^2. $

Aplicando la segunda ley de Newton conservativa $bold(F) = -nabla U$:

$ bold(F)_("grad")(bold(r)) = +c_("dia") chi_(mu"CGS") nabla norm(bold(B)(bold(r)))^2 = +frac(chi_("mol,SI"), mu_0) (bold(B) dot nabla) bold(B). $

El signo de $chi$ decide la dirección del movimiento (@diag-05, panel *a*):
- *Especies paramagnéticas ($chi > 0$):* como $"O"_2$, radicales libres o iones $"Fe"^(3+)$, son atraídas hacia donde $norm(bold(B))^2$ es mayor.
- *Especies diamagnéticas ($chi < 0$):* como agua, proteínas y lípidos, son repelidas hacia donde $norm(bold(B))^2$ es menor.

#fuente(
  "Zablotskii, Polyakova, Lunov y Dejneka (2016), Sci. Rep. 6:37407",
  "Paper/PDF/zablotskii-2016-high-gradient-magnetic-field-cell-life.pdf",
  pag: 3, parr: 7, linea: 1,
  nota: "Expresión de la densidad volumétrica de la fuerza de gradiente magnético (Ecuación 2); p. 4 párr. 3 analiza el contraste de susceptibilidad Δχ = χ_m - χ_c."
)

#figure(
  image("../figures_didactic/diag_05_gradiente_kelvin.png", width: 98%),
  caption: [Física e implementación de gradientes magnéticos: *a*, líneas de campo convergentes con $nabla dot bold(B) = 0$ que atraen especies paramagnéticas ($chi > 0$) y repelen diamagnéticas ($chi < 0$); *b*, contraste entre un perfil lineal (discontinuidad en frontera periódica) y un perfil sinusoidal periódico suave compatible con PBC.],
) <diag-05>

== El efecto magneto-Arquímedes en solución acuosa

Cuando una proteína, célula o nanopartícula está sumergida en agua, el agua también siente una fuerza de gradiente. Por el principio de Arquímedes magnético, la fuerza efectiva sobre el soluto depende del *contraste de susceptibilidad* respecto al medio:

$ Delta chi_("contraste") = chi_("soluto") - chi_("agua"). $

- Si el soluto es *menos diamagnético* que el agua (por ejemplo, $-7.5 times 10^(-6)$ frente a $-9.0 times 10^(-6)$), entonces $Delta chi_("contraste") > 0$ y es empujado *hacia* el imán por el desplazamiento del agua circundante.
- Si es *más diamagnético* que el agua ($Delta chi_("contraste") < 0$), es repelido hacia la zona de menor campo.

== Evaluación átomo por átomo de $bold(B)(bold(r)_i)$ en una proteína

En una fuerza externa `CustomExternalForce` de OpenMM, las variables simbólicas `x`, `y` y `z` se sustituyen por las coordenadas instantáneas de *cada átomo $i$*. Así, para un campo lineal $B_z(z) = B_0 + G_z z$:

$ U_i(z_i) = -c_("dia") chi_i (B_0 + G_z z_i)^2 arrow.r.double F_(z,i)(z_i) = +2 c_("dia") chi_i G_z (B_0 + G_z z_i). $

Dos átomos de la misma proteína situados a diferente altura $z$ reciben automáticamente un valor local $B(z_i)$ distinto. Sin embargo, recuerda el orden de magnitud: una proteína típica mide ~$5 "nm"$. Con un gradiente de microimanes de $10^6 "T/m" = 10^(-3) "T/nm"$, la diferencia $Delta B$ entre ambos extremos es apenas $5 times 10^(-3) "T"$, aunque la fuerza integrada sobre toda una célula o vesícula de micrómetros sí es significativa.

Para extender este concepto al *torque diamagnético local*, basta evaluar $B(z_c)$ en el centroide $(x_1+x_2+x_3)/3$, $(y_1+y_2+y_3)/3$, $(z_1+z_2+z_3)/3$ de cada subunidad planar. Y para respetar la ley de Maxwell ($nabla dot bold(B) = 0$) en 3D alrededor de un eje simétrico $z$, se sustituye:

$ norm(bold(B)(x, y, z))^2 = (frac(1, 2) G_z x)^2 + (frac(1, 2) G_z y)^2 + (B_0 + G_z z)^2. $

== Perfiles compatibles con condiciones periódicas (PBC)

Si colocas $B(z) = B_0 + G_z z$ dentro de una caja periódica de longitud $L_z$, en el borde $z = L_z$ el campo salta bruscamente de $B_0 + G_z L_z$ a $B_0$ (@diag-05, panel *b*). Ese salto crea una fuerza infinita artificial. En `SMF-OPENMM` se resuelve usando un perfil sinusoidal suave:

$ B_z(z) = B_0 + Delta B sin(frac(2 pi z, L_z)), $

que es perfectamente continuo y diferenciable al cruzar la frontera periódica.

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/external_fields.py",
  linea: "41-60",
  nota: "Implementación de create_kelvin_gradient_force con parámetro per-particle chi_ucgs y constante KELVIN_CONV_CGS = 5.0e-9."
)

#ejemplo("Fuerza de gradiente de Kelvin sobre oxígeno disuelto O₂")[
  Calcule la fuerza molar en `"kJ/(mol·nm)"` sobre $"O"_2$ paramagnético ($chi_(mu"CGS") = +3 449$) en un campo $B_0 = 10.0 "T"$ con gradiente $G_z = 10^(-3) "T/nm"$ ($10^6 "T/m"$) en $z = 0$.\
  *Solución:*
  $ F_z(0) = +2 (5.0 times 10^(-9)) (3 449) (10^(-3)) (10.0) = +3.45 times 10^(-7) "kJ/(mol·nm)". $
  Con un gradiente extremo de nanopartícula o suprafisiológico ($G_z = 10 "T/nm"$), la fuerza crece $10^4$ veces hasta $+3.45 times 10^(-3) "kJ/(mol·nm)"$.
]

#ejemplo("Por qué una proteína en agua no siempre se aleja del imán")[
  Un dominio proteico tiene susceptibilidad volumétrica en SI $chi_p = -7.6 times 10^(-6)$ y el agua tiene $chi_w = -9.0 times 10^(-6)$. Calcule el contraste $Delta chi = chi_p - chi_w$.\
  *Solución:* $Delta chi = (-7.6) - (-9.0) = +1.4 times 10^(-6) > 0$. Al ser *menos* diamagnética que el agua desplazada, la proteína experimenta un empuje magneto-Arquímedes neto hacia la zona de *mayor* campo magnético.
]

#ejercicios[
  + Derive $F_z(z) = -partial U / partial z$ para el potencial periódico $U(z) = -c_("dia") chi [B_0 + Delta B sin(2 pi z / L_z)]^2$.
  + ¿En qué posiciones $z$ dentro de $[0, L_z]$ es cero la fuerza de gradiente del ejercicio anterior?
  + Explique qué sucede con la energía total si se aplica un perfil lineal $(B_0 + G_z z)^2$ a un ion que difunde libremente cruzando los bordes periódicos en $z$.
  + ¿Qué condición debe cumplir $bold(B)(x, y, z)$ para ser físicamente realizable según las ecuaciones de Maxwell?
]
