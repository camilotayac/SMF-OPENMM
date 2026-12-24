#import "../template.typ": *

= Programación línea por línea en OpenMM 8 (I): integrador Boris-BAOAB

A partir de este capítulo dejamos la teoría en papel y aprendemos a *programar desde cero* cada pieza en OpenMM 8, sin modificar ni recompilar código C++.

== Cómo funciona OpenMM 8 por dentro

Una simulación en OpenMM 8 separa cuatro objetos limpios:
+ `Topology`: átomos, residuos, cadenas y enlaces químicos (no guarda coordenadas).
+ `System`: la física matemática completa (masas, lista de objetos `Force` y restricciones).
+ `Integrator`: las reglas para avanzar posiciones y velocidades de $t$ a $t + Delta t$.
+ `Context`: une `System` + `Integrator` + plataforma de cómputo (`CUDA`, `OpenCL` o `CPU`), compila los núcleos en GPU y almacena el estado vivo (`x`, `v`, `t`).

#fuente(
  "Eastman et al. (2024), J. Phys. Chem. B 128(1):109-116",
  "Paper/PDF/eastman-2024-openmm8.pdf",
  pag: 3, parr: 1, linea: 37,
  nota: "Arquitectura GPU de OpenMM 8, programación mediante Python y definición de fuerzas e integradores personalizados mediante expresiones simbólicas (ver también p. 6 párr. 4)."
)

#figure(
  image("../figures_didactic/diag_06_arquitectura_smf_openmm.png", width: 98%),
  caption: [Arquitectura modular en dos capas de SMF-OPENMM: asignación única en CPU previa a la dinámica (izquierda) y compilación de fuerzas e integrador personalizado dentro de un único `Context` de OpenMM 8 (derecha).],
) <diag-06>

== Escritura completa de `Boris-BAOAB` desde cero

A continuación mostramos la estructura esencial de `create_boris_baoab_integrator` en `smf_openmm/lorentz.py`, explicando exactamente qué hace cada bloque en la GPU:

```python
import math
import openmm as mm
from openmm import unit

LORENTZ_CONV = 9.648533212331001e-5  # ps^-1 * u / (e * T)

def construir_boris_baoab(system, dt_ps=0.002, temp_K=310.0, gamma=1.0,
                          B_tesla=(0.0, 0.0, 10.0), n_corr=2, seed=2026):
    # Paso 1: eliminar CMMotionRemover para conservar el pseudomomento K
    for idx in range(system.getNumForces() - 1, -1, -1):
        if isinstance(system.getForce(idx), mm.CMMotionRemover):
            system.removeForce(idx)

    integ = mm.CustomIntegrator(float(dt_ps))
    # Nombres globales exclusivos (*_lor) para NO chocar con *_dia de las Forces
    integ.addGlobalVariable("Bx_lor", float(B_tesla[0]))
    integ.addGlobalVariable("By_lor", float(B_tesla[1]))
    integ.addGlobalVariable("Bz_lor", float(B_tesla[2]))

    # Paso 2: constantes exactas del termostato Ornstein-Uhlenbeck (O)
    kB_NA = (unit.BOLTZMANN_CONSTANT_kB * unit.AVOGADRO_CONSTANT_NA)
    kT = (kB_NA * temp_K * unit.kelvin).value_in_unit(unit.kilojoules_per_mole)
    integ.addGlobalVariable("a_lang", math.exp(-gamma * dt_ps))
    integ.addGlobalVariable("b_lang", math.sqrt(1.0 - math.exp(-2.0 * gamma * dt_ps)))
    integ.addGlobalVariable("kT", float(kT))

    # Paso 3: variables vectoriales por partícula (se alojan en registros GPU)
    has_c = system.getNumConstraints() > 0
    integ.addPerDofVariable("qm", 0.0)
    integ.addPerDofVariable("t_vec", 0.0)
    integ.addPerDofVariable("s_vec", 0.0)
    integ.addPerDofVariable("v_p", 0.0)
    if has_c and n_corr > 0:
        integ.addPerDofVariable("v_minus", 0.0)
    if has_c:
        integ.addPerDofVariable("x1", 0.0)

    # Paso 4: precomputar t_vec y s_vec UNA sola vez por paso (ahorra registros GPU)
    integ.addUpdateContextState()
    integ.addComputePerDof("t_vec", "0.25*dt*qm*vector(Bx_lor, By_lor, Bz_lor)")
    integ.addComputePerDof("s_vec", "2.0*t_vec/(1.0 + dot(t_vec, t_vec))")

    # B(dt/2): primer medio impulso conservativo
    integ.addComputePerDof("v", "v + 0.5*dt*f/m")
    if has_c:
        integ.addConstrainVelocities()

    # A(dt/2): primera media deriva de posiciones (RATTLE)
    integ.addComputePerDof("x", "x + 0.5*dt*v")
    if has_c:
        integ.addComputePerDof("x1", "x")
        integ.addConstrainPositions()
        integ.addComputePerDof("v", "v + (x - x1)/(0.5*dt)")
        integ.addConstrainVelocities()

    # Bloque simétrico R(dt/2) -> O(dt) -> R(dt/2)
    for sub in range(2):
        if has_c and n_corr > 0:
            integ.addComputePerDof("v_minus", "v")
            integ.addComputePerDof("v_p", "v_minus + cross(v_minus, t_vec)")
            integ.addComputePerDof("v", "v_minus + cross(v_p, s_vec)")
            integ.addConstrainVelocities()
            for _ in range(n_corr):
                integ.addComputePerDof("v", "v_minus + cross(v_minus + v, t_vec)")
                integ.addConstrainVelocities()
        else:
            integ.addComputePerDof("v_p", "v + cross(v, t_vec)")
            integ.addComputePerDof("v", "v + cross(v_p, s_vec)")

        if sub == 0:
            integ.addComputePerDof("v", "a_lang*v + b_lang*sqrt(kT/m)*gaussian")
            if has_c:
                integ.addConstrainVelocities()

    # A(dt/2) y B(dt/2) finales
    integ.addComputePerDof("x", "x + 0.5*dt*v")
    if has_c:
        integ.addComputePerDof("x1", "x")
        integ.addConstrainPositions()
        integ.addComputePerDof("v", "v + (x - x1)/(0.5*dt)")
        integ.addConstrainVelocities()
    integ.addComputePerDof("v", "v + 0.5*dt*f/m")
    if has_c:
        integ.addConstrainVelocities()
    integ.setRandomNumberSeed(int(seed))
    return integ
```

Después de crear `integ`, se extraen las cargas `q_i` desde `NonbondedForce` y se carga la variable `qm` protegiendo partículas con masa cero:

```python
qm_vals = [LORENTZ_CONV * q / m if m > 0.0 else 0.0 for q, m in zip(charges, masses)]
integ.setPerDofVariableByName("qm", [mm.Vec3(v, v, v) for v in qm_vals])
```

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/lorentz.py",
  linea: "117-218",
  nota: "Implementación completa y auditada de create_boris_baoab_integrator con protección de masas nulas y optimización de registros GPU."
)

== Benchmark real de desempeño en OpenMM 8.6.1

En una simulación computacional es indispensable medir cuánto cuesta cada componente físico. La @tab-bench-libro muestra los tiempos reales medidos en CPU (4 hilos, $400$ pasos de $2.0 "fs"$) sobre una caja periódica explícita de $3 210$ átomos TIP3P con $0.15 "M"$ de NaCl y electrostática PME:

#booktabs(
  columns: (2.2fr, 0.9fr, 0.95fr, 0.9fr),
  align: (left, center, center, center),
  caption: [Desempeño real medido en OpenMM 8.6.1 comparando Langevin estándar frente a Boris-BAOAB y enlaces diamagnéticos.],
  header: ("Configuración", "Pasos/s", "ns/día", "Costo relativo"),
  rows: (
    ("LangevinMiddleIntegrator (estándar)", "93.6", "16.172", "1.00×"),
    ("Boris-BAOAB (n_corr = 0, 10 T)", "34.6", "5.979", "2.70×"),
    ("Boris-BAOAB (n_corr = 0) + 302 enlaces dia.", "34.2", "5.906", "2.74×"),
    ("Boris-BAOAB (n_corr = 2, SETTLE midpoint)", "23.6", "4.075", "3.97×"),
  ),
) <tab-bench-libro>

*Interpretación práctica:* agregar $302$ subunidades diamagnéticas planares añade solo un $1.2 %$ al tiempo total de Boris-BAOAB. El corrector implícito (`n_corr = 2`) conviene activarlo únicamente cuando $B$ es tan extremo que $omega_c Delta t$ deja de ser pequeño frente a $1$ en átomos de hidrógeno del agua.

#ejercicios[
  + ¿Por qué en `CustomIntegrator` se llama a `addComputePerDof("t_vec", ...)` antes del bucle `for sub in range(2)` en lugar de calcularlo dos veces dentro?
  + Escriba en Python cómo actualizaría en caliente (sin recompilar el `Context`) el campo `Bz_lor` de `0.0` a `25.0 T` usando `integ.setGlobalVariableByName(...)`.
  + ¿Por qué se usa `removeCMMotion=False` tanto al crear el `System` como dentro de `construir_boris_baoab`?
  + Analizando la @tab-bench-libro, explique cuándo usaría `n_corr = 0` frente a `n_corr = 2` en una corrida de producción de $100 "ns"$.
]
