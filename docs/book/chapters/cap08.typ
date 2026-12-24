#import "../template.typ": *

= Programación línea por línea en OpenMM 8 (II): fuerzas diamagnéticas, Kelvin y mapeo pre-MD en JSON

En este capítulo construimos el lado conservativo de `SMF-OPENMM`: las fuerzas diamagnéticas planares (3 átomos) y axiales (2 átomos), el torque cooperativo por centroides de masa, la fuerza de gradiente de Kelvin y el mapeador en dos capas basado en JSON.

== Fuerza planar de 3 átomos (`CustomCompoundBondForce`)

Dado un grupo de 3 átomos $(bold(r)_1, bold(r)_2, bold(r)_3)$ que definen un enlace peptídico (`C_i, O_i, N_{i+1}`) o un anillo aromático (`PHE`, `TYR`, `TRP`, `HIS`), su vector normal sin normalizar es $bold(n) = (bold(r)_2 - bold(r)_1) times (bold(r)_3 - bold(r)_1)$. Al escribir la energía en OpenMM 8, el motor deriva simbólicamente las 9 componentes exactas de fuerza ($F_(1 x), ..., F_(3 z)$) y las compila en GPU:

```python
DIA_CONV = 5.0e-9  # kJ/mol por (10^-6 cm^3/mol * T^2)

def create_planar_diamagnetic_force(B_tesla=(0.0, 0.0, 0.0), force_group=2):
    expr = (
        "-dia_conv * dchi * ((nx*Bx_dia + ny*By_dia + nz*Bz_dia)^2) / n2;"
        "n2 = nx^2 + ny^2 + nz^2 + 1.0e-18;"
        "nx = uy*wz - uz*wy;"
        "ny = uz*wx - ux*wz;"
        "nz = ux*wy - uy*wx;"
        "ux = x2 - x1; uy = y2 - y1; uz = z2 - z1;"
        "wx = x3 - x1; wy = y3 - y1; wz = z3 - z1"
    )
    force = mm.CustomCompoundBondForce(3, expr)
    force.addGlobalParameter("dia_conv", DIA_CONV)
    force.addGlobalParameter("Bx_dia", float(B_tesla[0]))
    force.addGlobalParameter("By_dia", float(B_tesla[1]))
    force.addGlobalParameter("Bz_dia", float(B_tesla[2]))
    force.addPerBondParameter("dchi")
    force.setForceGroup(int(force_group))
    return force
```

*Detalle numérico clave:* el término `+ 1.0e-18` en el denominador `n2` impide una división por cero si en algún cuadro tres átomos se volvieran colineales. La fuerza axial de 2 átomos para cadenas lipídicas (`alkane_CH2`) es idéntica pero reemplazando el vector normal `n` por el vector de enlace `u = r2 - r1`.

#alerta("Regla anti-colisión de nombres en OpenMM 8")[
  Nunca llames `Bx, By, Bz` a los parámetros de una fuerza si el integrador también tiene `Bx, By, Bz`. OpenMM lanzará `OpenMMException`. Por eso `SMF-OPENMM` usa `Bx_lor, By_lor, Bz_lor` en el integrador y `Bx_dia, By_dia, Bz_dia` en las fuerzas diamagnéticas.
]

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/diamagnetism.py",
  linea: "50-97",
  nota: "Constructores create_planar_diamagnetic_force y create_axial_diamagnetic_force."
)

== Torque cooperativo por centroides de masa (`CustomCentroidBondForce`)

Para acelerar la reorientación global de un dominio proteico plegado en simulaciones cortas sin distorsionar las torsiones internas $chi_1$ y $chi_2$ de las cadenas laterales aromáticas, `SMF-OPENMM` agrupa los átomos $C_alpha$ de dos polos opuestos a lo largo del eje fácil $hat(bold(e))_3$ en una `CustomCentroidBondForce`:

```python
expr = (
    "-dia_conv * dchi_coop * ((ux*Bx_dia + uy*By_dia + uz*Bz_dia)^2) / u2;"
    "u2 = ux^2 + uy^2 + uz^2 + 1.0e-18;"
    "ux = x2 - x1; uy = y2 - y1; uz = z2 - z1"
)
```

Como `x1, y1, z1` y `x2, y2, z2` son las coordenadas de los centroides de masa de ambos grupos, OpenMM distribuye las fuerzas proporcionalmente a la masa de cada átomo $C_alpha$, garantizando suma traslacional nula ($sum bold(F)_i = bold(0)$).

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/diamagnetism.py",
  linea: "180-208",
  nota: "Implementación de create_cooperative_domain_diamagnetic_force."
)

== La arquitectura en dos capas: catálogo JSON y mapeador pre-MD

Antes de diseñar el mapeador, un error habitual es guardar *un solo valor de $K$ por residuo*. Eso es incorrecto porque:
- Un residuo como `TYR` posee *dos* subunidades magnéticas: su enlace peptídico (`C-O-N`, $Delta chi = -5.36$) *y* su anillo fenólico (`CG-CE1-CE2`, $Delta chi = -63.40$).
- Un fosfolípido como `POPC` contiene decenas de segmentos `alkane_CH2` alifáticos en sus dos colas acilo.

Por ello `smf_openmm` usa un archivo maestro `data/babaei_table_s1.json` y el módulo `mapping.py` que mapea la topología *una sola vez antes de crear el `Context`*:

```json
{
  "protein_sidechains": {
    "TYR": {"subunit": "phenol_TYR",   "atoms": ["CG", "CE1", "CE2"]},
    "TRP": {"subunit": "indole_TRP",   "atoms": ["CD2", "CZ2", "CH2"]},
    "ASP": {"subunit": "acid_ASP_GLU", "atoms": ["CG", "OD1", "OD2"]},
    "GLN": {"subunit": "amide_ASN_GLN","atoms": ["CD", "OE1", "NE2"]}
  }
}
```

El flujo completo de uso en Python ocupa apenas cinco líneas:

```python
from smf_openmm import (
    map_diamagnetic_subunits,
    save_diamagnetic_map_json,
    add_diamagnetic_forces_from_map,
    compute_babaei_susceptibility_tensor_from_map,
)

smap = map_diamagnetic_subunits(
    topology, include_aromatics=True,
    include_sidechain_polar=True, include_lipids=True,
)
save_diamagnetic_map_json(smap, "mapa_diamagnetico.json")
add_diamagnetic_forces_from_map(system, smap, B_tesla=(0.0, 0.0, 10.0))
chi_info = compute_babaei_susceptibility_tensor_from_map(pos_nm, smap)
```

#fuente(
  "Código fuente SMF-OPENMM",
  "smf_openmm/mapping.py",
  linea: "45-294",
  nota: "Mapeador unificado proteína + lípido, serialización JSON, constructor de fuerzas y cálculo del tensor 3×3 global."
)

== Implementación de la fuerza de gradiente de Kelvin

La fuerza de Kelvin se añade con una sola `CustomExternalForce` en el grupo de energía `4`:

```python
def create_kelvin_gradient_force(
    B_squared_expr="(B0_grad + Gz_grad*z)^2",
    global_params=None,
    force_group=4,
):
    force = mm.CustomExternalForce(f"-kelvin_conv * chi_ucgs * ({B_squared_expr})")
    force.addGlobalParameter("kelvin_conv", 5.0e-9)
    for k, v in (global_params or {}).items():
        force.addGlobalParameter(k, float(v))
    force.addPerParticleParameter("chi_ucgs")
    force.setForceGroup(int(force_group))
    return force
```

#ejercicios[
  + ¿Por qué el mapeador de lípidos en `mapping.py` descarta enlaces carbono-carbono cuando cualquiera de los dos carbonos está unido a `O`, `N`, `P` o `S`?
  + Escriba la expresión `B_squared_expr` que pasaría a `create_kelvin_gradient_force` para un gradiente periódico seguro en PBC de periodo `Lz`.
  + ¿Qué ocurre si se omite `+ 1.0e-18` en el denominador `n2` de una fuerza planar de 3 átomos?
  + Explique cómo agregaría un nuevo residuo aromático sintético al catálogo `babaei_table_s1.json` sin modificar `mapping.py`.
]
