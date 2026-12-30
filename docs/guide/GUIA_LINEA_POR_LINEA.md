# Guía Línea por Línea del Código `smf_openmm`

Esta guía explica **literalmente cada línea de código ejecutable** de los cinco módulos del paquete [`smf_openmm`](../../smf_openmm/), sin omitir líneas ni resumir bloques. Los números de línea y el código coinciden exactamente con los archivos fuente de la versión `0.1.0`.

## Uso rápido en 6 líneas

```python
from smf_openmm import (
    create_boris_baoab_integrator,
    remove_cm_motion_remover,
    map_diamagnetic_subunits,
    add_diamagnetic_forces_from_map,
)

remove_cm_motion_remover(system)
dia_map = map_diamagnetic_subunits(topology)
add_diamagnetic_forces_from_map(system, dia_map, B_tesla=(0.0, 0.0, 10.0))
integrator = create_boris_baoab_integrator(
    system, dt_ps=0.002, temperature_K=310.0, friction_per_ps=1.0,
    B_tesla=(0.0, 0.0, 10.0), constraint_midpoint_iters=2,
)
```

---

## 1. `smf_openmm/__init__.py` — Punto de entrada y API pública

Este archivo define qué funciones y constantes quedan disponibles directamente al hacer `import smf_openmm`.

| Línea | Código | Qué hace esta línea y por qué |
| :---: | :--- | :--- |
| 12 | `from .lorentz import (` | Importa las constantes y funciones públicas de `lorentz.py` para que el usuario pueda hacer `from smf_openmm import ...` directamente. |
| 13 | `LORENTZ_CONV,` | Expone `LORENTZ_CONV`, la constante exacta CODATA 2018 de conversión de fuerza de Lorentz. |
| 14 | `compute_kinetic_temperature,` | Expone `compute_kinetic_temperature`, utilidad para calcular la temperatura cinética instantánea. |
| 15 | `count_effective_dofs,` | Expone `count_effective_dofs`, contador exacto de grados de libertad activos. |
| 16 | `create_boris_baoab_integrator,` | Expone `create_boris_baoab_integrator`, el integrador principal simétrico Boris-BAOAB. |
| 17 | `create_spreiter_walter_integrator,` | Expone `create_spreiter_walter_integrator`, el integrador de referencia para comparar deriva energética. |
| 18 | `extract_charge_to_mass_factors,` | Expone `extract_charge_to_mass_factors`, precomputación segura de `c_L * q_i / m_i`. |
| 19 | `extract_system_charges,` | Expone `extract_system_charges`, lector de cargas parciales desde `NonbondedForce`. |
| 20 | `remove_cm_motion_remover,` | Expone `remove_cm_motion_remover`, función que elimina la remoción del centro de masa. |
| 22 | `from .diamagnetism import (` | Importa constantes y funciones públicas de `diamagnetism.py`. |
| 23 | `AROMATIC_PLANES,` | Expone `AROMATIC_PLANES`, tríos atómicos y parámetros de anillos aromáticos. |
| 24 | `BABAEI_SUBUNITS_UCGS,` | Expone `BABAEI_SUBUNITS_UCGS`, diccionario de subunidades de Babaei et al. (2017). |
| 25 | `DIA_CONV,` | Expone `DIA_CONV`, constante de conversión diamagnética (`5.0e-9`). |
| 26 | `PEPTIDE_DCHI_UCGS,` | Expone `PEPTIDE_DCHI_UCGS`, anisotropía diamagnética del enlace peptídico (`-5.36`). |
| 27 | `add_protein_diamagnetic_force,` | Expone `add_protein_diamagnetic_force`, constructor automático para proteínas. |
| 28 | `compute_babaei_susceptibility_tensor,` | Expone `compute_babaei_susceptibility_tensor`, cálculo del tensor global `3x3` de susceptibilidad. |
| 29 | `create_axial_diamagnetic_force,` | Expone `create_axial_diamagnetic_force`, fuerza diamagnética de 2 átomos (cadenas lipídicas). |
| 30 | `create_cooperative_domain_diamagnetic_force,` | Expone `create_cooperative_domain_diamagnetic_force`, fuerza cooperativa por centroides. |
| 31 | `create_planar_diamagnetic_force,` | Expone `create_planar_diamagnetic_force`, fuerza diamagnética de 3 átomos (enlaces/anillos). |
| 33 | `from .external_fields import (` | Importa constantes y funciones públicas de `external_fields.py`. |
| 34 | `EFIELD_CONV,` | Expone `EFIELD_CONV`, conversión de `e * V/nm` a `kJ/(mol·nm)`. |
| 35 | `KELVIN_CONV_CGS,` | Expone `KELVIN_CONV_CGS`, constante de conversión del potencial de Kelvin. |
| 36 | `create_kelvin_gradient_force,` | Expone `create_kelvin_gradient_force`, fuerza para campos magnéticos inhomogéneos. |
| 37 | `create_uniform_electric_force,` | Expone `create_uniform_electric_force`, fuerza para campos eléctricos uniformes/Faraday. |
| 39 | `from .mapping import (` | Importa constantes y funciones públicas de `mapping.py`. |
| 40 | `DEFAULT_TABLE_PATH,` | Expone `DEFAULT_TABLE_PATH`, ruta al archivo JSON empaquetado `data/babaei_table_s1.json`. |
| 41 | `add_diamagnetic_forces_from_map,` | Expone `add_diamagnetic_forces_from_map`, crea fuerzas OpenMM desde un mapa JSON. |
| 42 | `compute_babaei_susceptibility_tensor_from_map,` | Expone `compute_babaei_susceptibility_tensor_from_map`, calcula el tensor `3x3` desde un mapa JSON. |
| 43 | `load_babaei_table_s1,` | Expone `load_babaei_table_s1`, carga el catálogo de parámetros de Babaei Tabla S1. |
| 44 | `load_diamagnetic_map_json,` | Expone `load_diamagnetic_map_json`, recarga un mapa de subunidades previamente guardado. |
| 45 | `map_diamagnetic_subunits,` | Expone `map_diamagnetic_subunits`, recorre la topología una vez y genera el mapa serializable. |
| 46 | `save_diamagnetic_map_json,` | Expone `save_diamagnetic_map_json`, guarda el mapa a disco en formato JSON legible. |
| 49 | `__all__ = [` | Inicia `__all__`, la lista oficial de símbolos públicos exportados por el paquete. |
| 50 | `"LORENTZ_CONV",` | Exporta `LORENTZ_CONV`. |
| 51 | `"DIA_CONV",` | Exporta `DIA_CONV`. |
| 52 | `"EFIELD_CONV",` | Exporta `EFIELD_CONV`. |
| 53 | `"KELVIN_CONV_CGS",` | Exporta `KELVIN_CONV_CGS`. |
| 54 | `"BABAEI_SUBUNITS_UCGS",` | Exporta `BABAEI_SUBUNITS_UCGS`. |
| 55 | `"AROMATIC_PLANES",` | Exporta `AROMATIC_PLANES`. |
| 56 | `"PEPTIDE_DCHI_UCGS",` | Exporta `PEPTIDE_DCHI_UCGS`. |
| 57 | `"DEFAULT_TABLE_PATH",` | Exporta `DEFAULT_TABLE_PATH`. |
| 58 | `"extract_system_charges",` | Exporta `extract_system_charges`. |
| 59 | `"extract_charge_to_mass_factors",` | Exporta `extract_charge_to_mass_factors`. |
| 60 | `"remove_cm_motion_remover",` | Exporta `remove_cm_motion_remover`. |
| 61 | `"count_effective_dofs",` | Exporta `count_effective_dofs`. |
| 62 | `"compute_kinetic_temperature",` | Exporta `compute_kinetic_temperature`. |
| 63 | `"create_boris_baoab_integrator",` | Exporta `create_boris_baoab_integrator`. |
| 64 | `"create_spreiter_walter_integrator",` | Exporta `create_spreiter_walter_integrator`. |
| 65 | `"create_planar_diamagnetic_force",` | Exporta `create_planar_diamagnetic_force`. |
| 66 | `"create_axial_diamagnetic_force",` | Exporta `create_axial_diamagnetic_force`. |
| 67 | `"create_cooperative_domain_diamagnetic_force",` | Exporta `create_cooperative_domain_diamagnetic_force`. |
| 68 | `"add_protein_diamagnetic_force",` | Exporta `add_protein_diamagnetic_force`. |
| 69 | `"compute_babaei_susceptibility_tensor",` | Exporta `compute_babaei_susceptibility_tensor`. |
| 70 | `"load_babaei_table_s1",` | Exporta `load_babaei_table_s1`. |
| 71 | `"map_diamagnetic_subunits",` | Exporta `map_diamagnetic_subunits`. |
| 72 | `"save_diamagnetic_map_json",` | Exporta `save_diamagnetic_map_json`. |
| 73 | `"load_diamagnetic_map_json",` | Exporta `load_diamagnetic_map_json`. |
| 74 | `"add_diamagnetic_forces_from_map",` | Exporta `add_diamagnetic_forces_from_map`. |
| 75 | `"compute_babaei_susceptibility_tensor_from_map",` | Exporta `compute_babaei_susceptibility_tensor_from_map`. |
| 76 | `"create_uniform_electric_force",` | Exporta `create_uniform_electric_force`. |
| 77 | `"create_kelvin_gradient_force",` | Exporta `create_kelvin_gradient_force`. |
| 78 | `]` | Cierra la lista `__all__`. |

## 2. `smf_openmm/lorentz.py` — Fuerza de Lorentz, integrador Boris-BAOAB y utilidades

Implementa la conversión exacta CODATA 2018, la eliminación de `CMMotionRemover`, el cálculo exacto de grados de libertad y temperatura, el integrador simétrico `Boris-BAOAB` (`B-A-R-O-R-A-B`) con corrección implícita para `SETTLE`/`SHAKE`, y el integrador de referencia de Spreiter y Walter.

| Línea | Código | Qué hace esta línea y por qué |
| :---: | :--- | :--- |
| 23 | `from __future__ import annotations` | Activa anotaciones de tipo diferidas para compatibilidad limpia entre versiones de Python 3.10+. |
| 25 | `from typing import Sequence` | Importa `Sequence` para tipar listas o tuplas de cargas. |
| 26 | `import math` | Importa `math` para funciones escalares (`exp`, `sqrt`) usadas al calcular coeficientes de Langevin. |
| 27 | `import openmm as mm` | Importa el módulo principal de OpenMM 8 con alias `mm`. |
| 28 | `from openmm import unit` | Importa el sistema de unidades físicas de OpenMM (`dalton`, `elementary_charge`, `kelvin`, etc.). |
| 31 | `LORENTZ_CONV: float = 9.648533212331001e-5  # ps^-1 * u / (e * T)` | Constante exacta CODATA 2018: `F_A * 1e-9`. Convierte `(q [e] * B [T]) / m [u]` a frecuencia ciclotrónica en `ps^-1`. |
| 34 | `def remove_cm_motion_remover(system: mm.System) -> int:` | Define la función que elimina cualquier `CMMotionRemover` de un `mm.System` y devuelve cuántos eliminó. |
| 39 | `removed = 0` | Inicializa el contador de fuerzas eliminadas en cero. |
| 40 | `for idx in range(system.getNumForces() - 1, -1, -1):` | Recorre los índices de fuerzas **de atrás hacia adelante** para que borrar una fuerza no desplace los índices pendientes. |
| 41 | `if isinstance(system.getForce(idx), mm.CMMotionRemover):` | Comprueba si la fuerza actual es una instancia de `mm.CMMotionRemover`. |
| 42 | `system.removeForce(idx)` | Elimina esa fuerza del sistema; bajo un campo **B**, se conserva el pseudomomento **K = P_cm - d × B**, no **P_cm**. |
| 43 | `removed += 1` | Incrementa el contador de fuerzas eliminadas. |
| 44 | `return removed` | Devuelve el número total de `CMMotionRemover` eliminados. |
| 47 | `def extract_system_charges(system: mm.System) -> list[float]:` | Define la función para extraer la carga parcial de cada átomo (en unidades de carga elemental `e`). |
| 49 | `charges = [0.0] * system.getNumParticles()` | Crea una lista de ceros con un elemento por cada partícula del sistema. |
| 50 | `for idx in range(system.getNumForces()):` | Recorre todas las fuerzas registradas en el `mm.System`. |
| 51 | `force = system.getForce(idx)` | Obtiene la fuerza en la posición `idx`. |
| 52 | `if isinstance(force, mm.NonbondedForce):` | Filtra solo las fuerzas de tipo `NonbondedForce` (donde OpenMM guarda las cargas parciales). |
| 53 | `for p in range(force.getNumParticles()):` | Recorre cada partícula registrada dentro de esa `NonbondedForce`. |
| 54 | `q_val, _, _ = force.getParticleParameters(p)` | Extrae la tupla `(carga, sigma, epsilon)` y descarta `sigma` y `epsilon` con `_`. |
| 55 | `charges[p] += float(q_val.value_in_unit(unit.elementary_charge))` | Convierte la carga a `float` en unidades de `e` y la **suma** (admite múltiples `NonbondedForce` aditivas). |
| 56 | `return charges` | Devuelve la lista completa de cargas parciales. |
| 59 | `def extract_charge_to_mass_factors(` | Firma de la función que precomputa `qm_i = LORENTZ_CONV * q_i / m_i` para cada átomo. |
| 60 | `system: mm.System,` | Parámetro `system`: objeto `mm.System` con masas y fuerzas. |
| 61 | `charges_override: Sequence[float] \| None = None,` | Parámetro opcional `charges_override`: permite pasar cargas personalizadas en lugar de leerlas de `NonbondedForce`. |
| 62 | `) -> list[float]:` | Tipo de retorno: lista de flotantes en `ps^-1 * T^-1`. |
| 67 | `charges = list(charges_override) if charges_override is not None else extract_system_charges(system)` | Usa las cargas suministradas por el usuario si existen; si no, llama a `extract_system_charges(system)`. |
| 68 | `if len(charges) != system.getNumParticles():` | Valida que el número de cargas coincida exactamente con el número de partículas del sistema. |
| 69 | `raise ValueError(f"Expected {system.getNumParticles()} charges, got {len(charges)}.")` | Lanza un `ValueError` claro si las longitudes no coinciden, evitando fallos silenciosos en GPU. |
| 71 | `qm_factors: list[float] = []` | Inicializa la lista vacía que almacenará `qm_i` por partícula. |
| 72 | `for p in range(system.getNumParticles()):` | Recorre los índices `0` hasta `N-1` de las partículas del sistema. |
| 73 | `m_u = float(system.getParticleMass(p).value_in_unit(unit.dalton))` | Lee la masa de la partícula `p` en daltons (`u`). |
| 74 | `if m_u > 0.0:` | Verifica que la partícula tenga masa estrictamente positiva (no es sitio virtual ni átomo congelado). |
| 75 | `qm_factors.append(LORENTZ_CONV * float(charges[p]) / m_u)` | Si `m_u > 0`, calcula `LORENTZ_CONV * q_p / m_u` una sola vez en CPU (ahorra una división por átomo cada paso en GPU). |
| 76 | `else:` | Rama de seguridad para sitios virtuales (TIP4P/OPC) o átomos fijos con `m_u <= 0`. |
| 77 | `qm_factors.append(0.0)` | Asigna exactamente `0.0` para evitar divisiones por cero (`NaN`) y no mover sitios virtuales. |
| 78 | `return qm_factors` | Devuelve la lista de factores `qm_factors`. |
| 81 | `def count_effective_dofs(system: mm.System) -> int:` | Define el contador exacto de grados de libertad mecánicos activos (`N_dof`). |
| 86 | `moving = [` | Construye la lista de índices de partículas que sí se mueven: |
| 87 | `p for p in range(system.getNumParticles())` | Itera por todas las partículas del sistema. |
| 88 | `if system.getParticleMass(p).value_in_unit(unit.dalton) > 0.0` | Solo incluye partículas con masa mayor que `0.0` daltons. |
| 89 | `]` | Cierra la lista de partículas móviles. |
| 90 | `moving_set = set(moving)` | Convierte la lista a un `set` para búsquedas en tiempo `O(1)`. |
| 91 | `n_dof = 3 * len(moving)` | Cada partícula móvil aporta inicialmente 3 grados de libertad traslacionales (`x, y, z`). |
| 93 | `for c_idx in range(system.getNumConstraints()):` | Recorre todas las restricciones holonómicas de distancia (enlaces rígidos, SETTLE, SHAKE). |
| 94 | `p1, p2, _ = system.getConstraintParameters(c_idx)` | Extrae los dos átomos `(p1, p2)` unidos por la restricción (ignora la distancia objetivo con `_`). |
| 95 | `if p1 in moving_set or p2 in moving_set:` | Si al menos uno de los dos átomos es móvil, la restricción elimina un grado de libertad. |
| 96 | `n_dof -= 1` | Resta `1` a `n_dof`. |
| 98 | `has_cm_remover = any(` | Comprueba si el sistema aún tiene un `CMMotionRemover` activo: |
| 99 | `isinstance(system.getForce(i), mm.CMMotionRemover)` | Evalúa `isinstance(..., CMMotionRemover)` |
| 100 | `for i in range(system.getNumForces())` | sobre todas las fuerzas del sistema. |
| 101 | `)` | Cierra la expresión booleana `any(...)`. |
| 102 | `if has_cm_remover and n_dof > 3:` | Si hay `CMMotionRemover` y quedan más de 3 grados de libertad, |
| 103 | `n_dof -= 3` | resta los 3 grados de libertad de traslación del centro de masa. |
| 105 | `return max(1, n_dof)` | Asegura que nunca se devuelva `0` o un número negativo (mínimo `1`). |
| 108 | `def compute_kinetic_temperature(system: mm.System, kinetic_energy_kj_mol: float) -> float:` | Define el cálculo exacto de temperatura cinética `T_kin` (en kelvin) a partir de la energía cinética en `kJ/mol`. |
| 110 | `kB_NA = (unit.BOLTZMANN_CONSTANT_kB * unit.AVOGADRO_CONSTANT_NA).value_in_unit(` | Obtiene la constante molar de los gases `R = k_B * N_A` usando las constantes de OpenMM: |
| 111 | `unit.kilojoules_per_mole / unit.kelvin` | la convierte explícitamente a `kJ / (mol * K)`. |
| 112 | `)` | Cierra la conversión de unidades. |
| 113 | `n_dof = count_effective_dofs(system)` | Obtiene el número exacto de grados de libertad activos. |
| 114 | `return 2.0 * float(kinetic_energy_kj_mol) / (n_dof * kB_NA)` | Aplica el teorema de equipartición: `T_kin = 2 * E_k / (N_dof * R)`. |
| 117 | `def create_boris_baoab_integrator(` | Firma del constructor del integrador simétrico **Boris-BAOAB** (`B-A-R-O-R-A-B`) sobre `mm.CustomIntegrator`. |
| 118 | `system: mm.System,` | Sistema OpenMM al que se acoplará el integrador. |
| 119 | `dt_ps: float = 0.002,` | Paso de integración temporal `dt` en picosegundos (por defecto `0.002 ps = 2 fs`). |
| 120 | `temperature_K: float = 300.0,` | Temperatura objetivo del termostato de Langevin en kelvin (`300.0 K`). |
| 121 | `friction_per_ps: float = 1.0,` | Coeficiente de fricción `gamma` de Langevin en `ps^-1` (`1.0 ps^-1`). |
| 122 | `B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),` | Vector de campo magnético estático `(Bx, By, Bz)` en teslas. |
| 123 | `charges_override: Sequence[float] \| None = None,` | Cargas personalizadas opcionales si no provienen de `NonbondedForce`. |
| 124 | `nve: bool = False,` | Si `True`, desactiva el termostato para correr en colectivo microcanónico (NVE). |
| 125 | `constraint_midpoint_iters: int = 2,` | Número de iteraciones de punto medio implícito sobre el espacio tangente de restricciones (por defecto `2`). |
| 126 | `strip_cm_remover: bool = True,` | Si `True`, elimina `CMMotionRemover` automáticamente para preservar el pseudomomento. |
| 127 | `seed: int = 2026,` | Semilla fija para el generador aleatorio del termostato (reproducibilidad exacta). |
| 128 | `) -> mm.CustomIntegrator:` | Tipo de retorno: `mm.CustomIntegrator` listo para GPU/CPU. |
| 135 | `if strip_cm_remover:` | Si el usuario no desactivó `strip_cm_remover`, |
| 136 | `remove_cm_motion_remover(system)` | elimina cualquier `CMMotionRemover` presente en `system`. |
| 138 | `integ = mm.CustomIntegrator(float(dt_ps))` | Crea el objeto `CustomIntegrator` de OpenMM con paso temporal `dt_ps`. |
| 139 | `integ.addGlobalVariable("Bx_lor", float(B_tesla[0]))` | Declara variable global `Bx_lor` (sufijo `_lor` para evitar colisión con las fuerzas diamagnéticas). |
| 140 | `integ.addGlobalVariable("By_lor", float(B_tesla[1]))` | Declara variable global `By_lor` en teslas. |
| 141 | `integ.addGlobalVariable("Bz_lor", float(B_tesla[2]))` | Declara variable global `Bz_lor` en teslas. |
| 143 | `use_thermostat = (not nve) and (friction_per_ps > 0.0)` | Activa el termostato solo si no es NVE y la fricción es positiva. |
| 144 | `if use_thermostat:` | Si se usa termostato: |
| 145 | `kB_NA = unit.BOLTZMANN_CONSTANT_kB * unit.AVOGADRO_CONSTANT_NA` | Calcula la constante molar `k_B * N_A`. |
| 146 | `kT = (kB_NA * float(temperature_K) * unit.kelvin).value_in_unit(unit.kilojoules_per_mole)` | Calcula la energía térmica molar `kT = R * T` en `kJ/mol`. |
| 147 | `integ.addGlobalVariable("a_lang", math.exp(-float(friction_per_ps) * float(dt_ps)))` | Declara `a_lang = exp(-gamma * dt)`, factor de amortiguamiento exacto de Ornstein-Uhlenbeck. |
| 148 | `integ.addGlobalVariable("b_lang", math.sqrt(1.0 - math.exp(-2.0 * float(friction_per_ps) * float(dt_ps))))` | Declara `b_lang = sqrt(1 - exp(-2 * gamma * dt))`, amplitud exacta del ruido gaussiano. |
| 149 | `integ.addGlobalVariable("kT", float(kT))` | Declara la variable global `kT` en `kJ/mol`. |
| 151 | `has_constraints = system.getNumConstraints() > 0` | Detecta si el sistema tiene restricciones holonómicas (SETTLE, SHAKE, etc.). |
| 152 | `n_corr = max(0, int(constraint_midpoint_iters)) if has_constraints else 0` | Activa `n_corr` iteraciones tangentes solo si hay restricciones; si no, `0`. |
| 154 | `integ.addPerDofVariable("qm", 0.0)` | Declara variable por grado de libertad `qm` (contendrá `c_L * q_i / m_i`). |
| 155 | `integ.addPerDofVariable("t_vec", 0.0)` | Declara `t_vec` (vector de rotación de Boris de medio subpaso). |
| 156 | `integ.addPerDofVariable("s_vec", 0.0)` | Declara `s_vec` (`2 * t / (1 + |t|^2)`). |
| 157 | `integ.addPerDofVariable("v_p", 0.0)` | Declara vector auxiliar `v_p` (`v' = v + v × t`). |
| 158 | `if n_corr > 0:` | Solo si se usa el corrector tangente implícito: |
| 159 | `integ.addPerDofVariable("v_minus", 0.0)` | declara `v_minus` para guardar la velocidad antes de la rotación en cada iteración. |
| 160 | `if has_constraints:` | Solo si hay restricciones: |
| 161 | `integ.addPerDofVariable("x1", 0.0)` | declara `x1` para guardar la posición antes de `addConstrainPositions()` y hacer corrección RATTLE de velocidad. |
| 163 | `qm_factors = extract_charge_to_mass_factors(system, charges_override=charges_override)` | Calcula en CPU todos los factores seguros `qm_factors` (con `0.0` para `m_i <= 0`). |
| 165 | `integ.addUpdateContextState()` | Permite que OpenMM sincronice cualquier estado pendiente del contexto (como barostato) antes del paso. |
| 168 | `integ.addComputePerDof("t_vec", "0.25*dt*qm*vector(Bx_lor, By_lor, Bz_lor)")` | Calcula `t_vec = (dt/4) * qm * B` **una sola vez por paso** (porque cada subpaso `R` dura `dt/2`). |
| 169 | `integ.addComputePerDof("s_vec", "2.0*t_vec/(1.0 + dot(t_vec, t_vec))")` | Calcula `s_vec = 2 * t_vec / (1 + |t_vec|^2)` una sola vez por paso y lo reutiliza en los dos subpasos `R`. |
| 172 | `integ.addComputePerDof("v", "v + 0.5*dt*f/m")` | **Paso 1 — B(dt/2):** primer medio impulso por fuerzas conservativas `v += 0.5 * dt * f / m`. |
| 173 | `if has_constraints:` | Si hay restricciones, |
| 174 | `integ.addConstrainVelocities()` | proyecta la velocidad al espacio tangente de los enlaces rígidos. |
| 177 | `integ.addComputePerDof("x", "x + 0.5*dt*v")` | **Paso 2 — A(dt/2):** primera media deriva de posiciones `x += 0.5 * dt * v`. |
| 178 | `if has_constraints:` | Si hay restricciones: |
| 179 | `integ.addComputePerDof("x1", "x")` | guarda la posición previa `x1` antes de restringir, |
| 180 | `integ.addConstrainPositions()` | proyecta las posiciones a las longitudes de enlace exactas (SETTLE/SHAKE), |
| 181 | `integ.addComputePerDof("v", "v + (x - x1)/(0.5*dt)")` | reajusta la velocidad con el desplazamiento de restricción (paso RATTLE), |
| 182 | `integ.addConstrainVelocities()` | y reproyecta las velocidades al espacio tangente. |
| 185 | `for sub in range(2):` | Bucle de 2 iteraciones (`sub = 0` y `sub = 1`) para ejecutar la secuencia simétrica `R(dt/2) → O(dt) → R(dt/2)`. |
| 186 | `if n_corr > 0:` | Si hay restricciones y corrector implícito (`n_corr > 0`): |
| 187 | `integ.addComputePerDof("v_minus", "v")` | guarda la velocidad inicial del subpaso en `v_minus`. |
| 188 | `integ.addComputePerDof("v_p", "v_minus + cross(v_minus, t_vec)")` | Calcula el predictor intermedio de Boris `v_p = v_minus + v_minus × t_vec`. |
| 189 | `integ.addComputePerDof("v", "v_minus + cross(v_p, s_vec)")` | Completa el predictor de Boris `v = v_minus + v_p × s_vec`. |
| 190 | `integ.addConstrainVelocities()` | Proyecta el predictor al espacio tangente. |
| 191 | `for _ in range(n_corr):` | Ejecuta `n_corr` refinamientos de punto fijo implícito: |
| 192 | `integ.addComputePerDof("v", "v_minus + cross(v_minus + v, t_vec)")` | evalúa `v = v_minus + (v_minus + v) × t_vec` (ecuación exacta del punto medio implícito), |
| 193 | `integ.addConstrainVelocities()` | y proyecta en cada iteración al espacio tangente para conservar la energía incluso en agua rígida a campos extremos. |
| 194 | `else:` | Si no hay restricciones (`else`): |
| 195 | `integ.addComputePerDof("v_p", "v + cross(v, t_vec)")` | aplica directamente el primer paso de Boris `v_p = v + v × t_vec`, |
| 196 | `integ.addComputePerDof("v", "v + cross(v_p, s_vec)")` | y el segundo paso exacto `v = v + v_p × s_vec` (conserva `|v|` a precisión de máquina). |
| 198 | `if sub == 0 and use_thermostat:` | Justo entre el primer `R(dt/2)` (`sub == 0`) y el segundo `R(dt/2)` (`sub == 1`), si hay termostato: |
| 199 | `integ.addComputePerDof("v", "a_lang*v + b_lang*sqrt(kT/m)*gaussian")` | **Paso 4 — O(dt):** aplica la actualización estocástica exacta de Ornstein-Uhlenbeck. |
| 200 | `if has_constraints:` | Si hay restricciones, |
| 201 | `integ.addConstrainVelocities()` | proyecta las nuevas velocidades estocásticas al espacio tangente. |
| 204 | `integ.addComputePerDof("x", "x + 0.5*dt*v")` | **Paso 6 — A(dt/2):** segunda media deriva de posiciones. |
| 205 | `if has_constraints:` | Si hay restricciones: |
| 206 | `integ.addComputePerDof("x1", "x")` | guarda `x1`, |
| 207 | `integ.addConstrainPositions()` | restringe posiciones, |
| 208 | `integ.addComputePerDof("v", "v + (x - x1)/(0.5*dt)")` | corrige velocidad RATTLE, |
| 209 | `integ.addConstrainVelocities()` | y restringe velocidades. |
| 212 | `integ.addComputePerDof("v", "v + 0.5*dt*f/m")` | **Paso 7 — B(dt/2):** segundo medio impulso conservativo (evalúa las fuerzas `f` en la nueva posición una sola vez por paso). |
| 213 | `if has_constraints:` | Si hay restricciones, |
| 214 | `integ.addConstrainVelocities()` | proyecta la velocidad final al espacio tangente. |
| 216 | `integ.setPerDofVariableByName("qm", [mm.Vec3(val, val, val) for val in qm_factors])` | Carga el vector `qm` en la GPU asignando `(val, val, val)` a cada partícula (OpenMM multiplica componente a componente). |
| 217 | `integ.setRandomNumberSeed(int(seed))` | Fija la semilla del generador aleatorio en el integrador. |
| 218 | `return integ` | Devuelve el integrador listo para construir un `mm.Context` o `mm.app.Simulation`. |
| 221 | `def create_spreiter_walter_integrator(` | Firma del integrador de referencia truncado de **Spreiter y Walter (1999)** (solo para pruebas comparativas). |
| 231 | `remove_cm_motion_remover(system)` | Elimina `CMMotionRemover` del sistema. |
| 232 | `integ = mm.CustomIntegrator(float(dt_ps))` | Crea un `CustomIntegrator` con paso `dt_ps`. |
| 233 | `integ.addGlobalVariable("Bz_lor", float(Bz_tesla))` | Define `Bz_lor` (campo uniforme a lo largo de `z`). |
| 234 | `integ.addPerDofVariable("qm", 0.0)` | Declara variable `qm`. |
| 235 | `integ.addPerDofVariable("omega_vec", 0.0)` | Declara `omega_vec` (`qm * B`). |
| 236 | `integ.addPerDofVariable("a_old", 0.0)` | Declara `a_old` para guardar la aceleración inicial `f/m`. |
| 237 | `integ.addPerDofVariable("v_old", 0.0)` | Declara `v_old` para guardar la velocidad inicial. |
| 239 | `qm_factors = extract_charge_to_mass_factors(system, charges_override=charges_override)` | Precomputa los factores seguros `qm_factors` en CPU. |
| 240 | `integ.addUpdateContextState()` | Sincroniza el estado del contexto antes del paso. |
| 241 | `integ.addComputePerDof("omega_vec", "qm*vector(0.0, 0.0, Bz_lor)")` | Calcula `omega_vec = qm * (0, 0, Bz_lor)`. |
| 242 | `integ.addComputePerDof("a_old", "f/m")` | Guarda la aceleración conservativa inicial `f/m`. |
| 243 | `integ.addComputePerDof("v_old", "v")` | Guarda la velocidad inicial `v`. |
| 244 | `integ.addComputePerDof("x", "x + dt*v_old + 0.5*dt*dt*(a_old + cross(v_old, omega_vec))")` | Avanza la posición con la fórmula truncada de segundo orden de Spreiter y Walter. |
| 245 | `integ.addComputePerDof(` | Avanza la velocidad incluyendo el término de Taylor de segundo orden, |
| 246 | `"v",` | sobre la variable `v`, |
| 247 | `"v_old + 0.5*dt*(a_old + f/m) + dt*cross(v_old, omega_vec) + 0.5*dt*dt*cross(a_old + cross(v_old, omega_vec), omega_vec)",` | con amplificación artificial exacta de energía cinética `1 + (Omega*dt)^4 / 4` por paso, |
| 248 | `)` | cerrando la llamada a `addComputePerDof`. |
| 249 | `integ.setPerDofVariableByName("qm", [mm.Vec3(val, val, val) for val in qm_factors])` | Carga los valores de `qm` en cada partícula. |
| 250 | `return integ` | Devuelve el integrador de referencia. |

## 3. `smf_openmm/diamagnetism.py` — Anisotropía diamagnética diferenciable y tensor `3×3`

Contiene los parámetros verificados de la Tabla S1 de Babaei et al. (2017), las fuerzas diferenciables planares (3 átomos), axiales (2 átomos) y cooperativas por centroides, y el cálculo del tensor global `3×3` de susceptibilidad magnética.

| Línea | Código | Qué hace esta línea y por qué |
| :---: | :--- | :--- |
| 14 | `from __future__ import annotations` | Activa anotaciones de tipo diferidas (`from __future__ import annotations`). |
| 16 | `from typing import Any` | Importa `Any` para tipar diccionarios de retorno. |
| 17 | `import numpy as np` | Importa NumPy para operaciones matriciales del tensor `3x3` y autovalores. |
| 18 | `import openmm as mm` | Importa OpenMM 8. |
| 21 | `DIA_CONV: float = 5.0e-9` | Constante exacta `DIA_CONV = 5.0e-9 kJ / (mol * T^2 * uCGS)` tras cancelarse `4*pi`. |
| 25 | `BABAEI_SUBUNITS_UCGS: dict[str, dict[str, Any]] = {` | Diccionario verificado de susceptibilidades molares de la Tabla S1 de Babaei et al. (2017) en unidades micro-CGS: |
| 26 | `"peptide_bond":  {"dchi": -5.36,  "chi_mean": -40.30, "geometry": "planar"},` | Enlace peptídico plano (`dchi = -5.36`, `chi_mean = -40.30`). |
| 27 | `"indole_TRP":    {"dchi": -86.08, "chi_mean": -85.00, "geometry": "planar"},` | Anillo indol de triptófano TRP (`dchi = -86.08`, el más anisótropo de los aminoácidos). |
| 28 | `"benzene_PHE":   {"dchi": -63.40, "chi_mean": -55.30, "geometry": "planar"},` | Anillo benceno de fenilalanina PHE (`dchi = -63.40`). |
| 29 | `"phenol_TYR":    {"dchi": -63.40, "chi_mean": -60.90, "geometry": "planar"},` | Anillo fenol de tirosina TYR (`dchi = -63.40`). |
| 30 | `"imidazole_HIS": {"dchi": -24.41, "chi_mean": -43.05, "geometry": "planar"},` | Anillo imidazol de histidina HIS (`dchi = -24.41`). |
| 31 | `"acid_ASP_GLU":  {"dchi": -9.43,  "chi_mean": -19.20, "geometry": "planar"},` | Grupo carboxilato plano de ASP y GLU (`dchi = -9.43`). |
| 32 | `"amide_ASN_GLN": {"dchi": -9.00,  "chi_mean": -22.97, "geometry": "planar"},` | Grupo amida plano de ASN y GLN (`dchi = -9.00`). |
| 33 | `"alkane_CH2":    {"dchi": -1.63,  "chi_mean": -11.64, "geometry": "axial"},` | Segmento axial alifático `CH2-CH2` de cadenas lipídicas (`dchi = -1.63`). |
| 34 | `}` | Cierra el diccionario `BABAEI_SUBUNITS_UCGS`. |
| 36 | `PEPTIDE_DCHI_UCGS: float = -5.36` | Atajo de constante para `dchi` del enlace peptídico. |
| 37 | `PEPTIDE_CHI_MEAN_UCGS: float = -40.30` | Atajo de constante para `chi_mean` del enlace peptídico. |
| 39 | `AROMATIC_PLANES: dict[str, tuple[tuple[str, str, str], float, float]] = {` | Mapa rápido de anillos aromáticos: nombre de residuo → `(3 átomos, dchi, chi_mean)`: |
| 40 | `"PHE": (("CG", "CE1", "CE2"), -63.40, -55.30),` | Fenilalanina PHE definida por `CG`, `CE1`, `CE2`. |
| 41 | `"TYR": (("CG", "CE1", "CE2"), -63.40, -60.90),` | Tirosina TYR definida por `CG`, `CE1`, `CE2`. |
| 42 | `"TRP": (("CD2", "CZ2", "CH2"), -86.08, -85.00),` | Triptófano TRP definido por `CD2`, `CZ2`, `CH2`. |
| 43 | `"HIS": (("CG", "ND1", "CE1"), -24.41, -43.05),` | Histidina neutra genérica HIS definida por `CG`, `ND1`, `CE1`. |
| 44 | `"HID": (("CG", "ND1", "CE1"), -24.41, -43.05),` | Histidina protonada en ND1 (HID, convención AMBER). |
| 45 | `"HIE": (("CG", "ND1", "CE1"), -24.41, -43.05),` | Histidina protonada en NE2 (HIE, convención AMBER). |
| 46 | `"HIP": (("CG", "ND1", "CE1"), -24.41, -43.05),` | Histidina doblemente protonada (HIP, convención AMBER). |
| 47 | `}` | Cierra el diccionario `AROMATIC_PLANES`. |
| 50 | `def create_planar_diamagnetic_force(` | Constructor de la fuerza diamagnética **planar de 3 átomos** (`CustomCompoundBondForce`). |
| 51 | `B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),` | Campo magnético `(Bx, By, Bz)` en teslas. |
| 52 | `force_group: int = 2,` | Grupo de energía en OpenMM (por defecto `2`, separado de la energía intermolecular `0`). |
| 58 | `expr = (` | Inicio de la expresión simbólica que OpenMM diferencia automáticamente en GPU: |
| 59 | `"-dia_conv * dchi * ((nx*Bx_dia + ny*By_dia + nz*Bz_dia)^2) / n2;"` | Energía `U = -c_dia * dchi * (n · B)^2 / |n|^2` (torque puro, suma de fuerzas traslacionales = 0). |
| 60 | `"n2 = nx^2 + ny^2 + nz^2 + 1.0e-18;"` | Norma cuadrada de `n` con suavizado `1.0e-18` para evitar división por cero si 3 átomos son colineales. |
| 61 | `"nx = uy*wz - uz*wy;"` | Componente `x` del producto vectorial `n = u × w`. |
| 62 | `"ny = uz*wx - ux*wz;"` | Componente `y` del producto vectorial `n = u × w`. |
| 63 | `"nz = ux*wy - uy*wx;"` | Componente `z` del producto vectorial `n = u × w`. |
| 64 | `"ux = x2 - x1; uy = y2 - y1; uz = z2 - z1;"` | Vector relativo `u = r2 - r1`. |
| 65 | `"wx = x3 - x1; wy = y3 - y1; wz = z3 - z1"` | Vector relativo `w = r3 - r1`. |
| 66 | `)` | Cierra la expresión simbólica. |
| 67 | `force = mm.CustomCompoundBondForce(3, expr)` | Instancia `CustomCompoundBondForce(3, expr)` para tríos de átomos. |
| 68 | `force.addGlobalParameter("dia_conv", DIA_CONV)` | Registra el parámetro global `dia_conv` (`5.0e-9`). |
| 69 | `force.addGlobalParameter("Bx_dia", float(B_tesla[0]))` | Registra `Bx_dia` (espacio de nombres `_dia`, independiente de `_lor`). |
| 70 | `force.addGlobalParameter("By_dia", float(B_tesla[1]))` | Registra `By_dia`. |
| 71 | `force.addGlobalParameter("Bz_dia", float(B_tesla[2]))` | Registra `Bz_dia`. |
| 72 | `force.addPerBondParameter("dchi")` | Registra el parámetro por enlace `dchi` (permite distintos valores en peptídico, TRP, PHE, etc.). |
| 73 | `force.setForceGroup(int(force_group))` | Asigna el grupo de energía `force_group`. |
| 74 | `return force` | Devuelve la fuerza planar lista para añadir tríos con `addBond`. |
| 77 | `def create_axial_diamagnetic_force(` | Constructor de la fuerza diamagnética **axial de 2 átomos** (segmentos lipídicos o hélices simplificadas). |
| 85 | `expr = (` | Inicio de la expresión simbólica axial: |
| 86 | `"-dia_conv * dchi * ((ux*Bx_dia + uy*By_dia + uz*Bz_dia)^2) / u2;"` | Energía `U = -c_dia * dchi * (u · B)^2 / |u|^2`. |
| 87 | `"u2 = ux^2 + uy^2 + uz^2 + 1.0e-18;"` | Norma cuadrada con suavizado `1.0e-18`. |
| 88 | `"ux = x2 - x1; uy = y2 - y1; uz = z2 - z1"` | Vector de enlace relativo `u = r2 - r1`. |
| 89 | `)` | Cierra la expresión simbólica. |
| 90 | `force = mm.CustomCompoundBondForce(2, expr)` | Instancia `CustomCompoundBondForce(2, expr)` para pares de átomos. |
| 91 | `force.addGlobalParameter("dia_conv", DIA_CONV)` | Registra `dia_conv`. |
| 92 | `force.addGlobalParameter("Bx_dia", float(B_tesla[0]))` | Registra `Bx_dia`. |
| 93 | `force.addGlobalParameter("By_dia", float(B_tesla[1]))` | Registra `By_dia`. |
| 94 | `force.addGlobalParameter("Bz_dia", float(B_tesla[2]))` | Registra `Bz_dia`. |
| 95 | `force.addPerBondParameter("dchi")` | Registra el parámetro por enlace `dchi`. |
| 96 | `force.setForceGroup(int(force_group))` | Asigna el grupo de energía (por defecto `3`). |
| 97 | `return force` | Devuelve la fuerza axial. |
| 100 | `def add_protein_diamagnetic_force(` | Atajo de alto nivel para detectar enlaces peptídicos y anillos aromáticos directamente de un `Topology`. |
| 113 | `force = create_planar_diamagnetic_force(B_tesla=B_tesla, force_group=force_group)` | Crea la fuerza planar vacía. |
| 114 | `subunits: list[tuple[str, list[int], float, float]] = []` | Lista para registrar cada subunidad detectada `(etiqueta, [i1, i2, i3], dchi, chi_mean)`. |
| 116 | `neighbors: dict[int, set[int]] = {}` | Diccionario de vecinos enlazados para detectar rupturas de cadena cristalográficas. |
| 117 | `for a1, a2 in topology.bonds():` | Recorre todos los enlaces químicos declarados en la topología: |
| 118 | `neighbors.setdefault(a1.index, set()).add(a2.index)` | agrega `a2` como vecino de `a1`, |
| 119 | `neighbors.setdefault(a2.index, set()).add(a1.index)` | y `a1` como vecino de `a2`. |
| 121 | `for chain in topology.chains():` | Recorre cada cadena de la topología. |
| 122 | `residues = list(chain.residues())` | Convierte los residuos de la cadena a una lista indexable. |
| 123 | `atom_maps = [{a.name: a.index for a in res.atoms()} for res in residues]` | Para cada residuo construye un diccionario `{nombre_átomo: índice_global}`. |
| 125 | `for i in range(len(residues) - 1):` | Recorre pares consecutivos de residuos `(i, i+1)` buscando enlaces peptídicos: |
| 126 | `am_cur, am_nxt = atom_maps[i], atom_maps[i + 1]` | obtiene los mapas de átomos del residuo actual y del siguiente. |
| 127 | `if "C" in am_cur and "O" in am_cur and "N" in am_nxt:` | Verifica que existan `C`, `O` en `i` y `N` en `i+1`. |
| 128 | `c_idx, n_idx = am_cur["C"], am_nxt["N"]` | Extrae los índices globales de `C_i` y `N_{i+1}`. |
| 129 | `if neighbors.get(c_idx) and neighbors.get(n_idx) and (n_idx not in neighbors[c_idx]):` | Si ambos tienen vecinos registrados pero **no** están enlazados entre sí (ruptura de cadena PDB), |
| 130 | `continue` | salta el par para no inventar un enlace peptídico inexistente. |
| 131 | `tri = [c_idx, am_cur["O"], n_idx]` | Forma el trío `[C_i, O_i, N_{i+1}]` que define el plano peptídico. |
| 132 | `force.addBond(tri, [PEPTIDE_DCHI_UCGS * float(scale_factor)])` | Agrega el enlace a la fuerza OpenMM multiplicando por `scale_factor`. |
| 133 | `subunits.append(("peptide", tri, PEPTIDE_DCHI_UCGS, PEPTIDE_CHI_MEAN_UCGS))` | Guarda los metadatos de la subunidad en `subunits`. |
| 135 | `if include_aromatics:` | Si se pidió incluir anillos aromáticos: |
| 136 | `for res, am in zip(residues, atom_maps):` | recorre cada residuo y su diccionario de átomos. |
| 137 | `if res.name in AROMATIC_PLANES:` | Comprueba si el residuo es aromático (`PHE`, `TYR`, `TRP`, `HIS/HID/HIE/HIP`). |
| 138 | `names, dchi, chi_m = AROMATIC_PLANES[res.name]` | Obtiene los 3 nombres de átomo, `dchi` y `chi_mean`. |
| 139 | `if all(n in am for n in names):` | Verifica que los 3 átomos existan en el residuo. |
| 140 | `tri = [am[n] for n in names]` | Convierte los nombres a índices globales. |
| 141 | `force.addBond(tri, [dchi * float(scale_factor)])` | Agrega el anillo a la fuerza OpenMM. |
| 142 | `subunits.append((res.name, tri, dchi, chi_m))` | Registra el anillo en `subunits`. |
| 144 | `system.addForce(force)` | Adjunta la fuerza completa al `mm.System`. |
| 145 | `return force, subunits` | Devuelve `(force, subunits)`. |
| 148 | `def compute_babaei_susceptibility_tensor(` | Función para calcular el tensor global `3x3` molar de susceptibilidad magnética según Babaei et al. (2017). |
| 163 | `chi_total = np.zeros((3, 3), dtype=np.float64)` | Inicializa la matriz `3x3` en ceros (`float64`). |
| 164 | `eye3 = np.eye(3, dtype=np.float64)` | Prepara la matriz identidad `3x3`. |
| 166 | `for _, (i1, i2, i3), dchi, chi_mean in subunits:` | Recorre cada subunidad `(etiqueta, (i1, i2, i3), dchi, chi_mean)`. |
| 167 | `u = positions_nm[i2] - positions_nm[i1]` | Calcula vector `u = r2 - r1`. |
| 168 | `w = positions_nm[i3] - positions_nm[i1]` | Calcula vector `w = r3 - r1`. |
| 169 | `n = np.cross(u, w)` | Calcula la normal `n = u × w`. |
| 170 | `n_norm = float(np.linalg.norm(n))` | Calcula la longitud de la normal. |
| 171 | `if n_norm < 1e-12:` | Ignora tríos colineales o degenerados (`|n| < 1e-12`). |
| 172 | `continue` | Salta al siguiente elemento. |
| 173 | `n /= n_norm` | Normaliza `n` a vector unitario. |
| 174 | `k_inplane = chi_mean - (dchi / 3.0)` | Calcula la componente en el plano `K_inplane = chi_mean - dchi / 3`. |
| 175 | `chi_total += k_inplane * eye3 + dchi * np.outer(n, n)` | Suma la contribución tensorial `(K_inplane * I_3) + dchi * (n ⊗ n)`. |
| 177 | `eigvals, eigvecs = np.linalg.eigh(chi_total)` | Diagonaliza la matriz simétrica `chi_total` con `np.linalg.eigh` (autovalores ordenados `chi_1 <= chi_2 <= chi_3`). |
| 178 | `return {` | Devuelve el diccionario con todos los diagnósticos magnéticos: |
| 179 | `"tensor": chi_total,` | matriz `3x3` completa, |
| 180 | `"eigenvalues": eigvals,` | autovalores principales, |
| 181 | `"eigenvectors": eigvecs,` | autovectores principales (el último, `eigvecs[:, -1]`, es el eje magnético fácil `e_3`), |
| 182 | `"mean_susceptibility": float(np.trace(chi_total) / 3.0),` | susceptibilidad isotrópica media (`traza / 3`), |
| 183 | `"anisotropy": float(eigvals[-1] - eigvals[0]),` | anisotropía total `chi_3 - chi_1`, |
| 184 | `"axial_anisotropy": float(eigvals[-1] - 0.5 * (eigvals[0] + eigvals[1])),` | anisotropía axial `chi_3 - 0.5*(chi_1 + chi_2)`. |
| 185 | `}` | Cierra el diccionario de retorno. |
| 188 | `def create_cooperative_domain_diamagnetic_force(` | Constructor de la fuerza **cooperativa de dominio** usando centroides de masa (`CustomCentroidBondForce`). |
| 201 | `expr = (` | Inicio de la expresión simbólica axial entre 2 centroides: |
| 202 | `"-dia_conv * dchi_coop * ((ux*Bx_dia + uy*By_dia + uz*Bz_dia)^2) / u2;"` | energía `U = -c_dia * dchi_coop * (u · B)^2 / |u|^2`. |
| 203 | `"u2 = ux^2 + uy^2 + uz^2 + 1.0e-18;"` | Norma cuadrada suavizada. |
| 204 | `"ux = x2 - x1; uy = y2 - y1; uz = z2 - z1"` | Vector eje del dominio `u = centroid_2 - centroid_1`. |
| 205 | `)` | Cierra la expresión. |
| 206 | `force = mm.CustomCentroidBondForce(2, expr)` | Crea `CustomCentroidBondForce(2, expr)` (2 grupos ponderados por masa). |
| 207 | `force.addGlobalParameter("dia_conv", DIA_CONV)` | Registra `dia_conv`. |
| 208 | `force.addGlobalParameter("Bx_dia", float(B_tesla[0]))` | Registra `Bx_dia`. |
| 209 | `force.addGlobalParameter("By_dia", float(B_tesla[1]))` | Registra `By_dia`. |
| 210 | `force.addGlobalParameter("Bz_dia", float(B_tesla[2]))` | Registra `Bz_dia`. |
| 211 | `force.addPerBondParameter("dchi_coop")` | Registra el parámetro por enlace `dchi_coop`. |
| 212 | `g1 = force.addGroup([int(i) for i in group_neg_indices])` | Crea el grupo 1 (polo negativo del eje del dominio, p. ej., mitad N-terminal de `C_alpha`). |
| 213 | `g2 = force.addGroup([int(i) for i in group_pos_indices])` | Crea el grupo 2 (polo positivo del eje del dominio). |
| 214 | `force.addBond([g1, g2], [float(dchi_eff_ucgs)])` | Conecta ambos centroides con la anisotropía efectiva `dchi_eff_ucgs`. |
| 215 | `force.setForceGroup(int(force_group))` | Asigna el grupo de energía (por defecto `3`). |
| 216 | `return force` | Devuelve la fuerza cooperativa (fuerza traslacional neta = 0 y sin distorsionar enlaces internos). |

## 4. `smf_openmm/external_fields.py` — Campos eléctricos uniformes y gradiente de Kelvin

Implementa fuerzas externas en grupos de energía separados para campos eléctricos/Faraday y para campos magnéticos espacialmente inhomogéneos.

| Línea | Código | Qué hace esta línea y por qué |
| :---: | :--- | :--- |
| 5 | `from __future__ import annotations` | Activa anotaciones de tipo diferidas. |
| 7 | `from typing import Sequence` | Importa `Sequence` para tipar listas de cargas. |
| 8 | `import openmm as mm` | Importa OpenMM 8. |
| 9 | `from .lorentz import extract_system_charges` | Reutiliza `extract_system_charges` de `lorentz.py`. |
| 12 | `EFIELD_CONV: float = 96.48533212331002` | Conversión exacta: `1 e * 1 V/nm = F_A * 1e-3 = 96.48533212331002 kJ/(mol·nm)`. |
| 15 | `KELVIN_CONV_CGS: float = 5.0e-9` | Conversión exacta del potencial de Kelvin en unidades micro-CGS (`5.0e-9`). |
| 18 | `def create_uniform_electric_force(` | Define la fuerza para un campo eléctrico uniforme `E = (Ex, Ey, Ez)` en `V/nm` (o campo inducido de Faraday). |
| 29 | `charges = list(charges_override) if charges_override is not None else extract_system_charges(system)` | Usa `charges_override` si se proporciona; si no, extrae las cargas de `NonbondedForce`. |
| 30 | `force = mm.CustomExternalForce("-q_ef * (Ex_kj*x + Ey_kj*y + Ez_kj*z)")` | Crea `CustomExternalForce` con `U = -q * (E · r)`, cuya derivada negativa es `F = q * E`. |
| 31 | `force.addGlobalParameter("Ex_kj", float(E_v_per_nm[0]) * EFIELD_CONV)` | Registra `Ex_kj` convertido a `kJ/(mol·nm·e)`. |
| 32 | `force.addGlobalParameter("Ey_kj", float(E_v_per_nm[1]) * EFIELD_CONV)` | Registra `Ey_kj`. |
| 33 | `force.addGlobalParameter("Ez_kj", float(E_v_per_nm[2]) * EFIELD_CONV)` | Registra `Ez_kj`. |
| 34 | `force.addPerParticleParameter("q_ef")` | Registra el parámetro por partícula `q_ef` (carga en `e`). |
| 35 | `force.setForceGroup(int(force_group))` | Asigna el grupo de energía `1` para no contaminar la energía intermolecular del grupo `0`. |
| 36 | `for p_idx, q_e in enumerate(charges):` | Recorre todas las partículas y sus cargas: |
| 37 | `force.addParticle(p_idx, [float(q_e)])` | añade cada partícula con su carga `q_e`. |
| 38 | `return force` | Devuelve la fuerza eléctrica externa. |
| 41 | `def create_kelvin_gradient_force(` | Define la fuerza de **gradiente magnético de Kelvin** para campos espacialmente inhomogéneos `B(r)`. |
| 52 | `expr = f"-kelvin_conv * chi_ucgs * ({B_squared_expr})"` | Construye la expresión simbólica `U(r) = -kelvin_conv * chi_ucgs * |B(r)|^2`. |
| 53 | `force = mm.CustomExternalForce(expr)` | Crea el `CustomExternalForce` que OpenMM deriva automáticamente para obtener `F = +c_dia * chi * grad(B^2)`. |
| 54 | `force.addGlobalParameter("kelvin_conv", KELVIN_CONV_CGS)` | Registra `kelvin_conv = 5.0e-9`. |
| 55 | `if global_params:` | Si el usuario pasó parámetros globales del perfil de campo (p. ej., `B0_grad`, `Gz_grad`): |
| 56 | `for k, v in global_params.items():` | recorre cada par clave/valor, |
| 57 | `force.addGlobalParameter(k, float(v))` | y lo registra como parámetro global en OpenMM. |
| 58 | `force.addPerParticleParameter("chi_ucgs")` | Registra `chi_ucgs` por partícula (contraste de susceptibilidad molar en `10^-6 cm^3/mol`). |
| 59 | `force.setForceGroup(int(force_group))` | Asigna el grupo de energía `4`. |
| 60 | `return force` | Devuelve la fuerza de gradiente de Kelvin (luego el usuario añade partículas con `force.addParticle(idx, [chi])`). |

## 5. `smf_openmm/mapping.py` — Mapeador previo proteína-lípido y serialización JSON

Recorre la topología una sola vez antes de construir el `Context` de OpenMM, detecta enlaces peptídicos (respetando rupturas de cadena), cadenas laterales aromáticas/polares y segmentos alifáticos `CH2-CH2` en lípidos, y construye tanto fuerzas OpenMM como el tensor `3×3`.

| Línea | Código | Qué hace esta línea y por qué |
| :---: | :--- | :--- |
| 12 | `from __future__ import annotations` | Activa anotaciones de tipo diferidas. |
| 14 | `import json` | Importa `json` para leer el catálogo Tabla S1 y serializar mapas. |
| 15 | `from collections import defaultdict` | Importa `defaultdict` para construir el grafo de vecinos sin comprobaciones repetitivas. |
| 16 | `from pathlib import Path` | Importa `Path` para rutas portables entre Linux, macOS y Windows. |
| 17 | `from typing import Any, Sequence` | Importa `Any` y `Sequence` para tipado estático. |
| 19 | `import numpy as np` | Importa NumPy para diagonalizar el tensor `3x3`. |
| 20 | `import openmm as mm` | Importa OpenMM 8. |
| 22 | `from .diamagnetism import create_axial_diamagnetic_force, create_planar_diamagnetic_force` | Reutiliza los constructores de fuerzas axial y planar de `diamagnetism.py`. |
| 24 | `DEFAULT_TABLE_PATH: Path = Path(__file__).resolve().parent / "data" / "babaei_table_s1.json"` | Ruta absoluta al archivo JSON `smf_openmm/data/babaei_table_s1.json` empaquetado con el módulo. |
| 27 | `def load_babaei_table_s1(path: str \| Path \| None = None) -> dict[str, Any]:` | Función para cargar el catálogo de parámetros de Babaei et al. (2017) Tabla S1. |
| 29 | `target = Path(path) if path is not None else DEFAULT_TABLE_PATH` | Usa la ruta personalizada si el usuario pasa una; si no, usa `DEFAULT_TABLE_PATH`. |
| 30 | `with target.open("r", encoding="utf-8") as fh:` | Abre el archivo JSON en modo lectura UTF-8. |
| 31 | `return json.load(fh)` | Parsea y devuelve el diccionario del catálogo. |
| 34 | `def _is_carbon(atom: mm.app.Atom) -> bool:` | Función auxiliar interna que detecta si un átomo es carbono. |
| 35 | `if atom.element is not None:` | Si la topología tiene información de elemento químico, |
| 36 | `return atom.element.symbol == "C"` | compara `atom.element.symbol == 'C'`. |
| 37 | `return atom.name.startswith("C") and not atom.name.startswith("CL")` | Respaldo por nombre si falta el elemento: empieza por `'C'` y no es cloro (`'CL'`). |
| 40 | `def _is_hetero_polar(atom: mm.app.Atom) -> bool:` | Función auxiliar interna que detecta heteroátomos polares (`O`, `N`, `P`, `S`). |
| 41 | `if atom.element is not None:` | Si hay elemento químico asignado, |
| 42 | `return atom.element.symbol in ("O", "N", "P", "S")` | verifica si pertenece a `('O', 'N', 'P', 'S')`. |
| 43 | `return atom.name[0] in ("O", "N", "P", "S")` | Respaldo por la primera letra del nombre del átomo. |
| 46 | `def map_diamagnetic_subunits(` | Función principal de mapeo previo a la dinámica molecular: recorre la topología **una sola vez**. |
| 61 | `catalog = table if table is not None else load_babaei_table_s1()` | Carga el catálogo proporcionado o el de Babaei Tabla S1 por defecto. |
| 62 | `subunits_db = catalog["subunits"]` | Extrae la sección `subunits` con los valores de `dchi` y `chi_mean`. |
| 63 | `bb_rule = catalog["protein_backbone"]` | Extrae la regla de columna vertebral (`peptide_bond`). |
| 64 | `sc_rules = catalog["protein_sidechains"]` | Extrae las reglas de cadenas laterales aromáticas y polares. |
| 65 | `solvent_set = set(catalog.get("solvent_ignore", []))` | Conjunto de nombres de solvente/iones a ignorar (`HOH`, `TIP3`, `NA`, `CL`, etc.). |
| 66 | `lipid_set = set(lipid_resnames) if lipid_resnames is not None else set(catalog.get("lipid_resnames", []))` | Conjunto de nombres de lípidos (personalizables o los del catálogo). |
| 69 | `neighbors: dict[int, set[int]] = defaultdict(set)` | Inicializa el grafo de vecinos químicos `{atom_idx: set(neighbor_idx)}`. |
| 70 | `atom_by_index: dict[int, mm.app.Atom] = {}` | Inicializa el diccionario de acceso rápido `{atom_idx: Atom}`. |
| 71 | `for atom in topology.atoms():` | Recorre todos los átomos de la topología: |
| 72 | `atom_by_index[atom.index] = atom` | indexa cada átomo por `atom.index`. |
| 73 | `for a1, a2 in topology.bonds():` | Recorre todos los enlaces químicos de la topología: |
| 74 | `neighbors[a1.index].add(a2.index)` | registra `a2` como vecino de `a1`, |
| 75 | `neighbors[a2.index].add(a1.index)` | y `a1` como vecino de `a2`. |
| 77 | `residues_map: dict[str, list[dict[str, Any]]] = {}` | Mapa agrupado por residuo (`residue_key -> [lista de subunidades]`). |
| 78 | `flat_subunits: list[dict[str, Any]] = []` | Lista plana de todas las subunidades detectadas. |
| 79 | `counts_by_subunit: dict[str, int] = {}` | Contador de cuántas subunidades hay de cada tipo. |
| 81 | `def _register(entry: dict[str, Any]) -> None:` | Función interna auxiliar para registrar una subunidad en las tres estructuras a la vez: |
| 82 | `rkey = entry["residue_key"]` | lee la clave única del residuo (`chain_X:RES:id`). |
| 83 | `residues_map.setdefault(rkey, []).append(entry)` | Añade la subunidad a la lista de ese residuo (permite varias subunidades por residuo). |
| 84 | `flat_subunits.append(entry)` | Añade la subunidad a la lista plana. |
| 85 | `sname = entry["subunit"]` | Lee el nombre de la subunidad (`peptide_bond`, `phenol_TYR`, `alkane_CH2`, etc.). |
| 86 | `counts_by_subunit[sname] = counts_by_subunit.get(sname, 0) + 1` | Incrementa su contador. |
| 88 | `for chain in topology.chains():` | Recorre cada cadena de la topología. |
| 89 | `chain_id = str(chain.id) if chain.id else f"idx{chain.index}"` | Usa el `chain.id` real o un respaldo `idx{chain.index}` si viene vacío. |
| 90 | `all_res = list(chain.residues())` | Lista todos los residuos de esta cadena. |
| 93 | `prot_res = [r for r in all_res if r.name not in solvent_set and r.name not in lipid_set]` | Filtra solo residuos proteicos (excluye solvente, iones y lípidos). |
| 94 | `prot_maps = [{a.name: a.index for a in res.atoms()} for res in prot_res]` | Crea diccionarios `{nombre_átomo: índice}` para cada residuo proteico. |
| 97 | `bb_sub = bb_rule["subunit"]` | Nombre de la subunidad del enlace peptídico. |
| 98 | `bb_params = subunits_db[bb_sub]` | Sus parámetros `dchi`, `chi_mean` y `geometry`. |
| 99 | `cur_names = bb_rule["current_atoms"]` | Átomos tomados del residuo actual `i` (`C`, `O`). |
| 100 | `nxt_names = bb_rule["next_atoms"]` | Átomos tomados del residuo siguiente `i+1` (`N`). |
| 101 | `for i in range(len(prot_res) - 1):` | Itera por cada par consecutivo de residuos proteicos: |
| 102 | `r_cur, r_nxt = prot_res[i], prot_res[i + 1]` | obtiene residuo actual y siguiente, |
| 103 | `am_cur, am_nxt = prot_maps[i], prot_maps[i + 1]` | y sus mapas de átomos. |
| 104 | `if all(n in am_cur for n in cur_names) and all(n in am_nxt for n in nxt_names):` | Verifica que estén presentes los átomos requeridos. |
| 105 | `c_idx = am_cur.get("C")` | Índice global de `C_i`. |
| 106 | `n_idx = am_nxt.get("N")` | Índice global de `N_{i+1}`. |
| 107 | `if (` | Inicio de verificación contra rupturas de cadena cristalográficas: |
| 108 | `c_idx is not None` | si `C_i` existe, |
| 109 | `and n_idx is not None` | `N_{i+1}` existe, |
| 110 | `and neighbors.get(c_idx)` | `C_i` tiene enlaces registrados, |
| 111 | `and neighbors.get(n_idx)` | `N_{i+1}` tiene enlaces registrados, |
| 112 | `and (n_idx not in neighbors[c_idx])` | y **no** están enlazados directamente, |
| 113 | `):` | cierra la condición |
| 114 | `continue` | y salta este par (no cruza una brecha PDB). |
| 115 | `atom_ids = [am_cur[n] for n in cur_names] + [am_nxt[n] for n in nxt_names]` | Construye la lista ordenada de índices atómicos del plano peptídico. |
| 116 | `atom_names = [f"{n}_i" for n in cur_names] + [f"{n}_i+1" for n in nxt_names]` | Construye nombres legibles `C_i`, `O_i`, `N_i+1`. |
| 117 | `_register({` | Registra la subunidad peptídica con todos sus metadatos auditables. |
| 132 | `for res, am in zip(prot_res, prot_maps):` | Itera por los residuos proteicos buscando subunidades en cadenas laterales. |
| 133 | `rule = sc_rules.get(res.name)` | Busca si existe una regla en el catálogo para ese residuo. |
| 134 | `if rule is None:` | Si no hay regla (p. ej., `ALA`, `GLY`, `LEU`), |
| 135 | `continue` | continúa al siguiente residuo. |
| 136 | `sub_key = rule["subunit"]` | Nombre de la subunidad lateral. |
| 137 | `params = subunits_db[sub_key]` | Parámetros de esa subunidad. |
| 138 | `category = params.get("category", "")` | Categoría (`protein_aromatic` o `protein_polar`). |
| 139 | `if category == "protein_aromatic" and not include_aromatics:` | Si es aromática y el usuario desactivó `include_aromatics`, |
| 140 | `continue` | la omite. |
| 141 | `if category == "protein_polar" and not include_sidechain_polar:` | Si es polar y el usuario desactivó `include_sidechain_polar`, |
| 142 | `continue` | la omite. |
| 143 | `req_atoms = rule["atoms"]` | Lista de átomos requeridos para esa cadena lateral. |
| 144 | `if all(n in am for n in req_atoms):` | Si todos existen en el residuo, |
| 145 | `_register({` | registra la subunidad lateral (puede coexistir con `peptide_bond` en el mismo residuo). |
| 160 | `if include_lipids and lipid_set:` | Si se pidió mapear lípidos y hay nombres lipídicos definidos: |
| 161 | `alk_params = subunits_db["alkane_CH2"]` | extrae los parámetros del segmento alifático `alkane_CH2`. |
| 162 | `for res in all_res:` | Recorre todos los residuos de la cadena: |
| 163 | `if res.name not in lipid_set:` | si el residuo no es un lípido conocido, |
| 164 | `continue` | continúa. |
| 165 | `res_atom_ids = {a.index for a in res.atoms()}` | Conjunto de índices atómicos que pertenecen a ese lípido. |
| 166 | `seen_bonds: set[tuple[int, int]] = set()` | Conjunto `seen_bonds` para no duplicar el enlace `(A, B)` y `(B, A)`. |
| 167 | `for atom in res.atoms():` | Recorre cada átomo del lípido: |
| 168 | `if not _is_carbon(atom):` | si no es carbono, |
| 169 | `continue` | continúa. |
| 170 | `nbrs_i = neighbors.get(atom.index, set())` | Obtiene todos los átomos enlazados a este carbono. |
| 171 | `if any(_is_hetero_polar(atom_by_index[n]) for n in nbrs_i):` | Si el carbono está unido a cualquier heteroátomo polar (`O`, `N`, `P`, `S`), |
| 172 | `continue` | lo descarta (solo toma la cola hidrocarbonada alifática pura). |
| 173 | `for nb_idx in nbrs_i:` | Recorre cada vecino del carbono: |
| 174 | `if nb_idx not in res_atom_ids:` | verifica que el vecino pertenezca al mismo residuo lipídico, |
| 176 | `nb_atom = atom_by_index[nb_idx]` | obtiene el objeto átomo del vecino, |
| 177 | `if not _is_carbon(nb_atom):` | verifica que también sea carbono, |
| 179 | `if any(_is_hetero_polar(atom_by_index[n2]) for n2 in neighbors.get(nb_idx, set())):` | y verifica que el vecino tampoco esté unido a heteroátomos polares. |
| 181 | `pair = (min(atom.index, nb_idx), max(atom.index, nb_idx))` | Normaliza el par como `(menor, mayor)` para evitar duplicados. |
| 182 | `if pair in seen_bonds:` | Si ese enlace `C-C` ya fue registrado, |
| 183 | `continue` | lo salta. |
| 184 | `seen_bonds.add(pair)` | Marca el par como visto. |
| 185 | `a_lo, a_hi = atom_by_index[pair[0]], atom_by_index[pair[1]]` | Obtiene ambos átomos para guardar sus nombres reales. |
| 186 | `_register({` | Registra el segmento axial `alkane_CH2` en el mapa. |
| 200 | `n_planar = sum(1 for e in flat_subunits if e["geometry"] == "planar")` | Cuenta cuántas subunidades planares se mapearon. |
| 201 | `n_axial = sum(1 for e in flat_subunits if e["geometry"] == "axial")` | Cuenta cuántas subunidades axiales se mapearon. |
| 202 | `return {` | Devuelve el diccionario completo listo para serializar a JSON: |
| 203 | `"metadata": {` | bloque `metadata` (fuente, unidades y flags usados), |
| 210 | `"residues": residues_map,` | bloque `residues` (consulta rápida por residuo), |
| 211 | `"subunits": flat_subunits,` | bloque `subunits` (lista plana usada al crear las fuerzas), |
| 212 | `"summary": {` | y bloque `summary` (conteos totales y por tipo). |
| 222 | `def save_diamagnetic_map_json(subunit_map: dict[str, Any], filepath: str \| Path) -> Path:` | Guarda un mapa diamagnético en un archivo JSON legible. |
| 224 | `out = Path(filepath)` | Convierte la ruta a `Path`. |
| 225 | `out.parent.mkdir(parents=True, exist_ok=True)` | Crea los directorios padres si aún no existen. |
| 226 | `with out.open("w", encoding="utf-8") as fh:` | Abre el archivo en escritura UTF-8. |
| 227 | `json.dump(subunit_map, fh, indent=2, ensure_ascii=False)` | Escribe el JSON indentado con `ensure_ascii=False`. |
| 228 | `return out` | Devuelve la ruta escrita. |
| 231 | `def load_diamagnetic_map_json(filepath: str \| Path) -> dict[str, Any]:` | Recarga un mapa diamagnético desde disco. |
| 233 | `with Path(filepath).open("r", encoding="utf-8") as fh:` | Abre el archivo JSON en lectura UTF-8. |
| 234 | `return json.load(fh)` | Devuelve el diccionario reconstruido. |
| 237 | `def add_diamagnetic_forces_from_map(` | Construye y adjunta fuerzas OpenMM directamente desde un mapa previo. |
| 249 | `planar_entries = [e for e in subunit_map["subunits"] if e["geometry"] == "planar"]` | Separa las subunidades de geometría planar (3 átomos). |
| 250 | `axial_entries = [e for e in subunit_map["subunits"] if e["geometry"] == "axial"]` | Separa las subunidades de geometría axial (2 átomos). |
| 252 | `planar_force = None` | Inicializa `planar_force` en `None`. |
| 253 | `if planar_entries:` | Si existen subunidades planares: |
| 254 | `planar_force = create_planar_diamagnetic_force(B_tesla=B_tesla, force_group=planar_force_group)` | crea el `CustomCompoundBondForce(3, ...)` en el grupo `planar_force_group`. |
| 255 | `for e in planar_entries:` | Recorre cada entrada planar: |
| 256 | `planar_force.addBond([int(i) for i in e["atoms"]], [float(e["dchi"]) * float(scale_factor)])` | añade el trío atómico con `dchi * scale_factor`. |
| 257 | `system.addForce(planar_force)` | Adjunta la fuerza planar al sistema. |
| 259 | `axial_force = None` | Inicializa `axial_force` en `None`. |
| 260 | `if axial_entries:` | Si existen subunidades axiales: |
| 261 | `axial_force = create_axial_diamagnetic_force(B_tesla=B_tesla, force_group=axial_force_group)` | crea el `CustomCompoundBondForce(2, ...)` en el grupo `axial_force_group`. |
| 262 | `for e in axial_entries:` | Recorre cada entrada axial: |
| 263 | `axial_force.addBond([int(i) for i in e["atoms"]], [float(e["dchi"]) * float(scale_factor)])` | añade el par atómico con `dchi * scale_factor`. |
| 264 | `system.addForce(axial_force)` | Adjunta la fuerza axial al sistema. |
| 266 | `return {` | Devuelve un diccionario con las fuerzas creadas y el conteo exacto. |
| 274 | `def compute_babaei_susceptibility_tensor_from_map(` | Calcula el tensor global `3x3` molar de susceptibilidad magnética directamente desde un mapa JSON (tanto planar como axial). |
| 282 | `chi_total = np.zeros((3, 3), dtype=np.float64)` | Inicializa la matriz `3x3` en ceros (`float64`). |
| 283 | `eye3 = np.eye(3, dtype=np.float64)` | Prepara la matriz identidad `3x3`. |
| 285 | `for e in subunit_map["subunits"]:` | Recorre todas las subunidades del mapa. |
| 286 | `dchi = float(e["dchi"])` | Lee `dchi` como flotante. |
| 287 | `chi_mean = float(e["chi_mean"])` | Lee `chi_mean` como flotante. |
| 288 | `atoms = e["atoms"]` | Lee la lista de índices atómicos. |
| 290 | `if e["geometry"] == "planar" and len(atoms) == 3:` | Si es una subunidad planar de 3 átomos: |
| 291 | `u = positions_nm[atoms[1]] - positions_nm[atoms[0]]` | calcula `u = r2 - r1`, |
| 292 | `w = positions_nm[atoms[2]] - positions_nm[atoms[0]]` | `w = r3 - r1`, |
| 293 | `axis = np.cross(u, w)` | y el eje es la normal `u × w`. |
| 294 | `elif e["geometry"] == "axial" and len(atoms) == 2:` | Si es una subunidad axial de 2 átomos: |
| 295 | `axis = positions_nm[atoms[1]] - positions_nm[atoms[0]]` | el eje es el vector de enlace `r2 - r1`. |
| 296 | `else:` | Cualquier otro caso |
| 297 | `continue` | se omite. |
| 299 | `norm = float(np.linalg.norm(axis))` | Calcula la norma euclidiana del eje. |
| 300 | `if norm < 1e-12:` | Descarta vectores degenerados (`norm < 1e-12`). |
| 301 | `continue` | Salta al siguiente. |
| 302 | `axis = axis / norm` | Normaliza el eje a vector unitario. |
| 303 | `k_perp = chi_mean - (dchi / 3.0)` | Calcula `k_perp = chi_mean - dchi / 3`. |
| 304 | `chi_total += k_perp * eye3 + dchi * np.outer(axis, axis)` | Suma `k_perp * I_3 + dchi * (axis ⊗ axis)` al tensor global. |
| 306 | `eigvals, eigvecs = np.linalg.eigh(chi_total)` | Diagonaliza el tensor simétrico para obtener autovalores ordenados y autovectores. |
| 307 | `return {` | Devuelve el diccionario con matriz `3x3`, autovalores, autovectores, susceptibilidad media y anisotropías. |
