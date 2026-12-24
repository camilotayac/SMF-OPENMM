#import "../template.typ": *

#set heading(numbering: none)

= Apéndice A: Soluciones breves a los ejercicios propuestos

== Capítulo 1 (Vectores, fuerza, energía potencial y torque)
+ $bold(a) dot bold(b) = 0 + 6 + 0 = 6$. $bold(a) times bold(b) = (8, -4, 3)$. Normas: $norm(bold(a)) = sqrt(5)$, $norm(bold(b)) = 5$, luego $cos theta = 6 / (5 sqrt(5)) approx 0.5367 arrow.r theta approx 57.5 degree$.
+ Por propiedad cíclica del producto mixto, $(bold(v) times bold(B)) dot bold(v) = (bold(v) times bold(v)) dot bold(B) = bold(0) dot bold(B) = 0$. Implica potencia magnética nula y rapidez constante.
+ $F(x) = -frac(dif U, dif x) = -12 x^3 + 12 x = -12 x (x^2 - 1) = 0 arrow.r x in {-1, 0, +1}$. Derivada segunda $U''(x) = 36 x^2 - 12$: $x = plus.minus 1$ son mínimos estables ($U'' = +24 > 0$) y $x = 0$ es un máximo inestable ($U'' = -12 < 0$).
+ $tau(theta) = -frac(dif U, dif theta) = -2 U_0 cos theta sin theta = -U_0 sin(2 theta)$. El torque tiene magnitud máxima cuando $|sin(2 theta)| = 1$, es decir, en $theta = 45 degree$.

== Capítulo 2 (Electricidad, magnetismo y materia)
+ $7.0 "T" = 70 000 "G"$. Respecto a $50 mu"T" = 5 times 10^(-5) "T"$, es $7.0 / (5 times 10^(-5)) = 140 000$ veces mayor.
+ $m = 35.45 times 1.6605 times 10^(-27) = 5.887 times 10^(-26) "kg"$. $omega_c = (1.602 times 10^(-19) times 500) / 5.887 times 10^(-26) = 1.361 times 10^9 "rad/s"$. $r_L = 450 / 1.361 times 10^9 = 3.31 times 10^(-7) "m" = 0.331 mu"m"$.
+ El agua ($chi < 0$, diamagnética) es repelida hacia la zona de menor $|bold(B)|^2$; el oxígeno $"O"_2$ ($chi > 0$, paramagnético) es atraído hacia la zona de mayor $|bold(B)|^2$.
+ Porque en un gradiente espacial $bold(B) = bold(B)(bold(r))$ es función de las coordenadas $(x, y, z)$, de modo que posiciones distintas evalúan intensidades locales distintas.

== Capítulo 3 (Dinámica molecular y mecánica estadística)
+ Euler no es reversible en el tiempo ni simpléctico: acumula errores de energía sistemáticos y hace divergir la trayectoria rápidamente.
+ Las $1 000$ aguas aportan $6 000$ grados de libertad y los $20$ iones libres aportan $3 times 20 = 60$. Total sin `CMMotionRemover`: $N_("dof") = 6 060$.
+ Es un error numérico, porque el teorema de Bohr–van Leeuwen demuestra que $g(r)$ en equilibrio clásico es estrictamente invariante frente a $bold(B)$ bajo solo fuerza de Lorentz.
+ $P_1 / P_2 = exp(-Delta U / (k_B T)) = exp(-5.155 / 2.5775) = e^(-2) approx 0.1353$ (o $7.39$ veces más probable el estado de menor energía).

== Capítulo 4 (Fuerza de Lorentz y Boris-BAOAB)
+ Sea $bold(v)_"avg" = (bold(v)^(+) + bold(v)^(-))/2$. De la ecuación implícita $bold(v)^(+) - bold(v)^(-) = 2 bold(v)_"avg" times bold(t)$, al hacer producto punto con $bold(v)_"avg"$ resulta $frac(1, 2)(norm(bold(v)^(+))^2 - norm(bold(v)^(-))^2) = 2 (bold(v)_"avg" times bold(t)) dot bold(v)_"avg" = 0$, luego $norm(bold(v)^(+)) = norm(bold(v)^(-))$.
+ Porque el operador de rotación se divide en dos subpasos simétricos $R(Delta t / 2)$ alrededor de $O(Delta t)$, y la definición de Boris usa $delta t / 2 = (Delta t / 2) / 2 = Delta t / 4$.
+ $D_perp / D_0 = 1 / (1 + 3^2) = 1 / 10 = 0.10$, es decir, se reduce un *90 %*.
+ La división `q / 0.0` produciría valores `inf` o `NaN` que contaminarían inmediatamente todas las coordenadas y velocidades del sistema.

== Capítulo 5 (Anisotropía diamagnética)
+ Porque para un plano $Delta chi = K_("normal") - K_("plano") < 0$: la energía mínima ocurre cuando la *normal* es perpendicular a $bold(B)$ ($theta = 90 degree$), lo cual coloca al *plano* del anillo paralelo a $bold(B)$.
+ $Delta chi_("hélice") = (20 / 2) times 5.36 = 53.60 times 10^(-6) "cm"^3/"mol"$.
+ $Delta E = 10^6 times (5.0 times 10^(-9)) times 50 times 1.0^2 = 0.25 "kJ/mol" < 2.58 "kJ/mol"$ (aún inferior a $k_B T$; se necesitarían aproximadamente $1.03 times 10^7$ lípidos cooperativos para igualar $k_B T$ a $1.0 "T"$).
+ Indica una alineación casi perfectamente *perpendicular* de las cadenas acilo respecto a $bold(B)$ (cerca del límite teórico $P_2 = -0.5$), es decir, con el plano de la bicapa paralelo al campo.

== Capítulo 6 (Gradiente magnético de Kelvin)
+ $F_z(z) = +2 c_("dia") chi [B_0 + Delta B sin(2 pi z / L_z)] (2 pi Delta B / L_z) cos(2 pi z / L_z)$.
+ Cuando $cos(2 pi z / L_z) = 0$ (es decir, $z = L_z / 4$ y $z = 3 L_z / 4$), o si $B_0 + Delta B sin(2 pi z / L_z) = 0$.
+ Al cruzar $z = L_z$, la energía potencial sufre un salto instantáneo creando un impulso espurio no físico que altera la conservación energética y el muestreo estadístico.
+ Debe satisfacer la ecuación de Maxwell de divergencia nula $nabla dot bold(B) = 0$.

== Capítulos 7 y 8 (Programación en OpenMM 8)
+ *Cap. 7.1:* Para ahorrar registros y cálculos redundantes en la GPU, ya que $bold(B)$ no cambia entre la primera y segunda rotación dentro del mismo paso.
+ *Cap. 7.2:* `integ.setGlobalVariableByName("Bz_lor", 25.0)` (y para las fuerzas diamagnéticas, `ctx.setParameter("Bz_dia", 25.0)`).
+ *Cap. 7.3:* Porque `createSystem` añade `CMMotionRemover` por defecto; quitarlo en ambos sitios garantiza que el pseudomomento $bold(K)$ se preserve siempre.
+ *Cap. 7.4:* Para campos clínicos o moderados ($1$ a $10 "T"$), $omega_c Delta t$ es diminuto y `n_corr = 0` ahorra ~32 % de tiempo; para campos extremos ($gt.tilde 10^4 "T"$) con agua rígida, usar `n_corr = 2` para evitar enfriamiento rotacional.
+ *Cap. 8.1:* Porque los enlaces unidos a heteroátomos polares (éster, glicerol, fosfato) pertenecen a la cabeza polar y no siguen la susceptibilidad alifática de las cadenas `alkane_CH2`.
+ *Cap. 8.2:* `B_squared_expr="(B0_grad + dB_grad*sin(2*pi*z/Lz))^2"` con `global_params={"B0_grad": ..., "dB_grad": ..., "Lz": ...}`.
+ *Cap. 8.3:* Una configuración colineal de tres átomos produciría $n^2 = 0$ y una división `0/0` (`NaN`) en la GPU.
+ *Cap. 8.4:* Añadiendo una entrada nueva en `subunits` (con `dchi`, `chi_mean`, `geometry`, `category`) y su mapeo de átomos en `protein_sidechains` dentro de `babaei_table_s1.json`.

== Capítulos 9 y 10 (EGFR-KD y verificación)
+ *Cap. 9.1:* En $theta = 90 degree$ el torque diamagnético es proporcional a $sin(180 degree) = 0$ (punto silla de torque nulo); $55.0 degree$ maximiza el torque inicial ($sin 110 degree approx 0.940$).
+ *Cap. 9.2:* $(215.96 - 104.13) / 215.96 = 111.83 / 215.96 approx 51.8 %$.
+ *Cap. 9.3:* Sin superposición rígida de Kabsch, la rotación global entera de la proteína se confundiría con un falso desenrollamiento interno y elevaría artificialmente el `RMSD`.
+ *Cap. 10.1:* Porque en agua de 4 sitios (OPC, TIP4P) el sitio virtual M tiene carga negativa y masa exactamente nula (`0.0`).
+ *Cap. 10.2:* Crear un `System` de 2 átomos, añadir `create_axial_diamagnetic_force`, evaluar `f = ctx.getState(getForces=True).getForces(asNumpy=True)` y verificar `assert np.linalg.norm(f.sum(axis=0)) < 1e-12`.
+ *Cap. 10.3:* Revisar el punto 4: completar equilibración `NVT`/`NPT` a la temperatura objetivo antes de iniciar la ventana estadística.

// =========================================================================
= Apéndice B: Glosario de símbolos, constantes CODATA 2018 y conversiones

#booktabs(
  columns: (0.9fr, 1.8fr, 1.3fr),
  align: (left, left, left),
  caption: [Constantes físicas exactas y factores de conversión empleados en SMF-OPENMM.],
  header: ("Símbolo", "Significado", "Valor / unidad"),
  rows: (
    ([$e$], "Carga elemental", "1.602176634 × 10⁻¹⁹ C"),
    ([$N_A$], "Constante de Avogadro", "6.02214076 × 10²³ mol⁻¹"),
    ([$F_A$], "Constante de Faraday (e·N_A)", "96 485.33212331 C/mol"),
    ([$R = k_B N_A$], "Constante molar de los gases", "8.314462618 × 10⁻³ kJ/(mol·K)"),
    ([$mu_0$], "Permeabilidad magnética del vacío", "4π × 10⁻⁷ N/A²"),
    ([$c_L$], "Factor Lorentz (LORENTZ_CONV)", "9.648533212 × 10⁻⁵ ps⁻¹·u·e⁻¹·T⁻¹"),
    ([$c_("dia")$], "Factor diamagnético (DIA_CONV)", "5.0 × 10⁻⁹ kJ·mol⁻¹·T⁻²·μCGS⁻¹"),
    ([$c_E$], "Factor campo eléctrico (EFIELD_CONV)", "96.485332123 kJ·mol⁻¹·e⁻¹·(V/nm)⁻¹"),
    ([$bold(B)$], "Densidad de flujo magnético", "T (1 T = 10 000 G)"),
    ([$bold(chi)$], "Tensor de susceptibilidad molar", "10⁻⁶ cm³/mol (μCGS)"),
    ([$Delta chi$], "Anisotropía diamagnética (K∥ - K⊥)", "10⁻⁶ cm³/mol (μCGS)"),
    ([$P_2$], "Parámetro de orden nemático", "[-0.5, +1.0] (adimensional)"),
    ([$kappa$], "Parámetro de magnetización (ω_c / γ)", "adimensional"),
    ([$bold(K)$], "Pseudomomento magnético total", "P_CM - d × B"),
  ),
)

// =========================================================================
= Apéndice C: Matriz maestra de trazabilidad bibliográfica

Todas las ubicaciones de `Paper/PDF/` fueron extraídas y verificadas directamente sobre los archivos PDF originales del repositorio usando `PyMuPDF` (número de página, bloque de párrafo y línea exacta).

#booktabs(
  columns: (1.35fr, 1.6fr, 0.95fr, 1.35fr),
  align: (left, left, center, left),
  caption: [Matriz de trazabilidad verificada hacia los archivos de `Paper/PDF/`, `Paper/MD/` y `smf_openmm/`.],
  header: ("Tema / Ecuación", "Archivo fuente verificado", "Ubicación", "Referencia"),
  rows: (
    ("Lorentz en Verlet", "Paper/PDF/nieto.pdf", "p. 2, párr. 4, l. 1", "Nieto et al. (2025)"),
    ("Spreiter-Walter en GROMACS", "Paper/PDF/nieto.pdf", "p. 2, párr. 13, l. 2", "Nieto et al. (2025)"),
    ("Susceptibilidad molar", "Paper/PDF/acs.jctc.6b01251.pdf", "p. 8, párr. 24, l. 1", "Babaei et al. (2017)"),
    ("Ecuaciones DA (4-6)", "Paper/PDF/acs.jctc.6b01251.pdf", "p. 10, párr. 5, l. 1", "Babaei et al. (2017)"),
    ("Rotación tensorial Q (7-9)", "Paper/PDF/acs.jctc.6b01251.pdf", "p. 14, párr. 24, l. 1", "Babaei et al. (2017)"),
    ("Tabla S1 de subunidades", "Paper/PDF/ct6b01251_si_001.pdf", "p. 2, párr. 23, l. 1", "Babaei SI (2017)"),
    ("Valores PHE/TYR/TRP/HIS/CH₂", "Paper/PDF/ct6b01251_si_001.pdf", "p. 3-5, Tabla S1", "Babaei SI (2017)"),
    ("Teorema de Worcester (hélice α)", "Paper/PDF/worcester-1978-...pdf", "p. 2, párr. 9, l. 1", "Worcester (1978)"),
    ("Propagadores ACM/TAJ/Magnus", "Paper/PDF/peters-2023-...pdf", "p. 1, párr. 5, l. 4", "Peters et al. (2023)"),
    ("Preservación de volumen", "Paper/PDF/he-2015-...pdf", "p. 2, párr. 6, l. 1", "He et al. (2015)"),
    ("Esquema explícito de Boris", "Paper/PDF/boris-integrators-...pdf", "p. 4, párr. 11, l. 1", "Geiser y Riedel (2014)"),
    ("OpenMM 8 GPU / Custom*", "Paper/PDF/eastman-2024-openmm8.pdf", "p. 3, párr. 1, l. 37", "Eastman et al. (2024)"),
    ("Invarianza Bohr-van Leeuwen", "Paper/PDF/bohr-van-leeuwen-...pdf", "p. 3, párr. 22, l. 1", "Hernández et al. (2023)"),
    ("Difusión anisotrópica / Hall", "Paper/PDF/vuijk-2019-lorentz-...pdf", "p. 1, párr. 8, l. 7", "Abdoli et al. (2020)"),
    ("Fuerza de gradiente HGMF", "Paper/PDF/zablotskii-2016-...pdf", "p. 3, párr. 7, l. 1", "Zablotskii et al. (2016)"),
    ("Cooperatividad en membranas", "Paper/PDF/hernando-2020-...pdf", "p. 2, párr. 4, l. 6", "Hernando y Oliviero (2020)"),
    ("Límite térmico k_B T", "Paper/PDF/meister-2016-...pdf", "p. 2, párr. 4, l. 6", "Meister (2016)"),
    ("Validación EGFR-KD (2GS6)", "Paper/MD/pmc5173076_egfr_smf/pmc5173076.md", "l. 45-58", "Zhang et al. (2016)"),
    ("Implementación Boris-BAOAB", "smf_openmm/lorentz.py", "l. 117-218", "SMF-OPENMM"),
    ("Fuerzas diamagnéticas", "smf_openmm/diamagnetism.py", "l. 50-208", "SMF-OPENMM"),
    ("Mapeador pre-MD JSON", "smf_openmm/mapping.py", "l. 45-294", "SMF-OPENMM"),
    ("Gradiente de Kelvin", "smf_openmm/external_fields.py", "l. 41-60", "SMF-OPENMM"),
  ),
)

#{
  set text(size: 8.6pt)
  set par(leading: 0.48em, spacing: 0.45em)
  bibliography("../../paper/refs.bib", full: true, style: "american-chemical-society", title: "Bibliografía general")
}
