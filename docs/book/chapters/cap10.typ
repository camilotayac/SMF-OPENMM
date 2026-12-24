#import "../template.typ": *

= Verificación científica, pruebas unitarias y lista de depuración

Un programa de física computacional no es confiable porque "corra sin lanzar errores": es confiable únicamente cuando supera *pruebas automáticas contra soluciones analíticas exactas*.

== Las ocho pruebas unitarias de `tests/test_smf_openmm.py`

El repositorio incluye una suite `pytest` que verifica automáticamente cada ecuación de este libro en menos de quince segundos:

#booktabs(
  columns: (1.55fr, 1.55fr, 0.75fr),
  align: (left, left, center),
  caption: [Suite de verificación matemática y numérica ejecutada con `pytest` en OpenMM 8.6.1.],
  header: ("Prueba unitaria", "Qué propiedad exacta verifica", "Estado"),
  rows: (
    ("test_codata_unit_conversions", "Valores exactos de LORENTZ_CONV, EFIELD_CONV y DIA_CONV", "Aprobada"),
    ("test_free_ion_cyclotron_...", "Signo de deflexión, error < 10⁻¹³ a 1 MT y fórmula Spreiter-Walter", "Aprobada"),
    ("test_massless_particle_...", "Ausencia de NaN cuando m = 0 (sitios virtuales o átomos fijos)", "Aprobada"),
    ("test_constrained_rigid_water_...", "Conservación NVE (< 5 × 10⁻⁶) de agua rígida SETTLE a 500 kT", "Aprobada"),
    ("test_planar_and_axial_...", "Energía, torque, ΣF = 0 y teorema cilíndrico de Worcester", "Aprobada"),
    ("test_coupled_integrator_...", "Coexistencia Lorentz + Dia + Eléctrico + Kelvin sin colisiones", "Aprobada"),
    ("test_cooperative_domain_...", "Energía, torque exacto y ΣF = 0 en centroides de masa", "Aprobada"),
    ("test_pre_md_protein_and_lipid_...", "Carga JSON Tabla S1, mapeo TYR/ASP/GLN/POPC y tensor 3×3", "Aprobada"),
  ),
)

Para ejecutarlas localmente basta correr en la terminal:

```bash
pip install -e .
python3 -m pytest -v tests/test_smf_openmm.py
```

== Errores frecuentes y cómo evitarlos

#booktabs(
  columns: (1.55fr, 2.25fr),
  align: (left, left),
  caption: [Lista rápida de diagnóstico para simulaciones magnéticas en OpenMM 8.],
  header: ("Síntoma o error", "Causa y solución exacta"),
  rows: (
    ("La energía cinética sube sin control", "Usaste un propagador truncado (Spreiter-Walter). Cambia a Boris-BAOAB."),
    ("El agua rígida se enfría a B extremo", "Proyección simple sobre SETTLE. Activa constraint_midpoint_iters=2."),
    ("Aparecen NaN en el primer paso", "Partícula con m = 0 (TIP4P/OPC) o minimización insuficiente previa."),
    ("OpenMMException: variable duplicada", "Mismo nombre global en Integrator y Force. Usa *_lor y *_dia."),
    ("Salto energético brusco al cruzar bordes", "Gradiente lineal con PBC. Usa perfil sinusoidal periódico suave."),
    ("La proteína no gira en simulación", "Ángulo inicial en 90° exactos (torque nulo) o barrera ΔE << k_B T."),
    ("g(r) cambia con solo fuerza de Lorentz", "Violación de Bohr–van Leeuwen: revisa tu integrador o CMMotionRemover."),
  ),
)

== Lista de verificación antes de una corrida larga en GPU

+ Comprobar que `removeCMMotion=False` está fijado y que `CMMotionRemover` no figura en `system.getForces()`.
+ Verificar las unidades de entrada: `B` en teslas, `dchi` en $10^(-6) "cm"^3/"mol"$, `E` en `"V/nm"`.
+ Inspeccionar el resumen del archivo `mapa_diamagnetico.json` (conteo de enlaces peptídicos, aromáticos, polares y segmentos `alkane_CH2`).
+ Equilibrar el sistema en `NVT` y `NPT` a la temperatura objetivo (`310.0 K`) antes de activar la ventana de recolección estadística.
+ Correr al menos *triplicados independientes* ($n >= 3$) con semillas distintas para cualquier conclusión estadística.

#ejercicios[
  + ¿Por qué una prueba unitaria con `m = 0.0` y carga distinta de cero es obligatoria si tu proyecto puede usar modelos de agua de cuatro sitios como OPC o TIP4P?
  + Escriba un bloque breve de prueba `pytest` que verifique que la suma de fuerzas sobre un enlace axial `alkane_CH2` es menor que `1e-12 kJ/(mol·nm)`.
  + Si ejecutas una validación en un clúster GPU y ves una desviación de $4 "K"$ en la temperatura media en solo $1 "ps"$, ¿qué paso del checklist revisas primero?
]
