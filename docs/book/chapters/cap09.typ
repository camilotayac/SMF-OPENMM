#import "../template.typ": *

= Caso integral de validación experimental: EGFR-KD (PDB 2GS6)

Este capítulo reúne todos los elementos del libro en una validación real contra el estudio experimental y computacional de Zhang et al. (2016) sobre el dominio quinasa del receptor del factor de crecimiento epidérmico humano (EGFR-KD).

== Contexto experimental y computacional (`PMC5173076`)

La activación de EGFR requiere que dos dominios quinasa formen un *dímero asimétrico* donde el lóbulo C más grande contacta al lóbulo N regulador. Mediante microscopía de efecto túnel en fase líquida (`0.4 T`) y simulaciones de dinámica molecular sobre la estructura cristalográfica *PDB 2GS6*, Zhang et al. (2016) observaron dos hechos clave:
+ *Integridad estructural (su Figura 5A):* la proteína no se despliega ni se desnaturaliza bajo el campo magnético.
+ *Reorientación preferencial (sus Figuras 3D y 5B):* el eje principal de los monómeros se alinea con mayor probabilidad en paralelo al campo magnético, obstaculizando el acoplamiento asimétrico necesario para la autofosforilación.

#fuente(
  "Zhang et al. (2016), Oncotarget 7(27):41527-41539 (PMC5173076)",
  "Paper/MD/pmc5173076_egfr_smf/pmc5173076.md",
  linea: "45-58",
  nota: "Resumen estructurado del protocolo de MD (PDB 2GS6, pH 7.4, agua TIP3P, 310 K, n = 3 réplicas y prueba t de Student bilateral)."
)

== Preparación de la estructura y desfase inicial en $S O(3)$

Aislamos la cadena A del dominio catalítico plegado (`residuos 696 a 967`, `272` residuos), reconstruimos el bucle corto `724` a `726` y los átomos laterales faltantes (`PHE 699`, `ARG 962`) y protonamos a `pH 7.4` bajo el campo de fuerza AMBER14.

Al evaluar el tensor $3 times 3$ de Babaei sobre los `4 388` átomos proteicos:
- Solo los `271` enlaces peptídicos aportan una anisotropía total de $155.15 times 10^(-6) "cm"^3/"mol"$ (componente axial: $104.13$).
- Al sumar los `31` anillos aromáticos (`11 TYR`, `6 PHE`, `6 TRP`, `8 HIS`), la anisotropía total sube a $230.49 times 10^(-6) "cm"^3/"mol"$ y la componente axial *se duplica* a $215.96 times 10^(-6) "cm"^3/"mol"$.
- Los autovalores principales resultaron $[-12 863.92, -12 834.85, -12 633.43] times 10^(-6) "cm"^3/"mol"$.

Para observar torque máximo desde el primer instante evitando el punto silla de torque nulo ($theta = 90 degree$), rotamos la proteína mediante la fórmula de Rodrigues en $S O(3)$ para situar su eje fácil $hat(bold(e))_3$ a $theta_0 = 55.00 degree$ respecto a $bold(B) = (0, 0, B_z)$ (donde $sin(2 theta_0) = sin(110 degree) approx 0.940$). Luego solvatamos en una celda dodecaédrica rómbica con `8 129` aguas TIP3P, `23` $"Na"^+$ y `22` $"Cl"^-$ (`28 820` átomos totales).

== Medición rigurosa de rotación y estabilidad: algoritmo de Kabsch

En una proteína en agua explícita, el eje puede girar y al mismo tiempo la proteína puede deformarse ligeramente. El *algoritmo de Kabsch* separa exactamente ambos efectos encontrando la matriz de rotación rígida óptima $bold(R) in S O(3)$ que superpone los átomos $C_alpha$ de referencia $bold(P)_("ref")$ sobre los actuales $bold(P)_("cur")$ minimizando el error cuadrático medio:

$ bold(H) = bold(X)^T bold(Y) = bold(U) bold(Sigma) bold(V)^T arrow.r.double bold(R) = bold(V) "diag"(1, 1, det(bold(V) bold(U)^T)) bold(U)^T. $

Una vez conocida $bold(R)$:
- El residuo mínimo define el `RMSD` de $C_alpha$ (mide si la proteína sigue plegada).
- El eje fácil actual es $hat(bold(e))_3(t) = bold(R)(t) hat(bold(e))_3(0)$, y su ángulo con $bold(B)$ es $theta(t) = arccos(|hat(bold(e))_3(t) dot hat(bold(b))|)$.

== Resultados en triplicados ($n = 3$) y discusión crítica

Tras minimizar y pretermalizar un estado común a $310.0 "K"$ sin campo ($theta(0) = 50.77 degree$), se corrieron tres réplicas independientes (semillas `101`, `202`, `303`) para control sin campo y tres para campo estático suprafisiológico ($0.60 "ps"$ por réplica en CPU).

#booktabs(
  columns: (1.9fr, 1.15fr, 1.15fr, 0.72fr, 0.92fr, 0.65fr),
  align: (left, center, center, center, center, center),
  caption: [Resultados estadísticos del Cuaderno 05 sobre EGFR-KD (PDB 2GS6) en agua TIP3P y $0.15 "M"$ NaCl ($n = 3$, prueba $t$ bilateral).],
  header: ("Observable", "Control (B = 0 T)", "SMF suprafisiológico", "t (df=4)", "p bilateral", "d Cohen"),
  rows: (
    ("Ángulo final eje fácil (deg)", "50.617 ± 0.195", "47.879 ± 0.150", "-19.286", "4.26 × 10⁻⁵", "-15.75"),
    ("Cambio angular Δθ (deg)", "-0.153 ± 0.195", "-2.892 ± 0.150", "-19.286", "4.26 × 10⁻⁵", "-15.75"),
    ("Orden nemático final P₂", "0.104 ± 0.005", "0.175 ± 0.004", "19.330", "4.22 × 10⁻⁵", "15.78"),
    ("Alineación paralela cos²(θ)", "0.403 ± 0.003", "0.450 ± 0.003", "19.330", "4.22 × 10⁻⁵", "15.78"),
    ("RMSD Cα final (Å)", "0.624 ± 0.034", "1.312 ± 0.039", "22.916", "2.15 × 10⁻⁵", "18.71"),
    ("Temperatura media (K)", "303.950 ± 0.932", "308.244 ± 0.794", "6.073", "3.71 × 10⁻³", "4.96"),
  ),
)

#figure(
  image("../../figures/fig_nb05_1.png", width: 95%),
  caption: [Validación experimental del Cuaderno 05 en EGFR-KD (`2GS6`): *a*, proyección 2D del sistema solvatado con orientación inicial y final; *b*, trayectoria de $theta(t)$; *c*, estabilidad del plegamiento (`RMSD` $< 2.0 "Å"$); *d*, contraste estadístico bilateral ($n = 3$).],
)

#idea_clave("Cómo interpretar con honestidad científica estos resultados")[
  En esta ejecución rápida de `0.60 ps` en CPU, la diferencia de temperatura media (`303.95 K` frente a `308.24 K`) refleja que la relajación térmica desde `285.1 K` aún no había concluido por completo antes de iniciar el muestreo. Al pasar a `SIM_MODE = "production"` en Google Colab con GPU (`CUDA`), se recomienda ejecutar primero una equilibración NVT/NPT suficiente para que ambos grupos partan de `310.0 ± 1.0 K` exactos.
]

#ejercicios[
  + ¿Por qué el ángulo inicial se eligió en $theta_0 = 55.0 degree$ en lugar de $theta_0 = 90.0 degree$?
  + En EGFR-KD (`2GS6`), ¿qué porcentaje aproximado de la anisotropía axial total aportan los `31` anillos aromáticos?
  + ¿Por qué es necesario usar el algoritmo de Kabsch antes de calcular el `RMSD` de $C_alpha$ de una proteína que gira bajo un campo magnético?
]
