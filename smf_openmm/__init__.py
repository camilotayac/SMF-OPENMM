"""
SMF-OPENMM: Unified GPU-ready magnetic field framework for OpenMM 8.

Modules:
- lorentz: Symmetric Boris-BAOAB CustomIntegrator with holonomic tangent-space
  midpoint correction, virtual-site (m=0) safety, and exact degree-of-freedom temperature.
- diamagnetism: Differentiable CustomCompoundBondForce builders (planar 3-atom and
  axial 2-atom) and full 3x3 Babaei susceptibility tensor evaluation.
- external_fields: Kelvin magnetic-gradient force and uniform electric/Faraday forces.
"""

from .lorentz import (
    FLOAT32_EPS,
    FLOAT64_EPS,
    LORENTZ_CONV,
    check_boris_precision_swamping,
    compute_kinetic_temperature,
    count_effective_dofs,
    create_boris_baoab_integrator,
    create_magnetic_context,
    create_spreiter_walter_integrator,
    extract_charge_to_mass_factors,
    extract_system_charges,
    remove_cm_motion_remover,
    select_magnetic_platform,
)
from .diamagnetism import (
    AROMATIC_PLANES,
    BABAEI_SUBUNITS_UCGS,
    DIA_CONV,
    PEPTIDE_DCHI_UCGS,
    add_protein_diamagnetic_force,
    compute_babaei_susceptibility_tensor,
    create_axial_diamagnetic_force,
    create_cooperative_domain_diamagnetic_force,
    create_planar_diamagnetic_force,
)
from .external_fields import (
    EFIELD_CONV,
    KELVIN_CONV_CGS,
    create_kelvin_gradient_force,
    create_uniform_electric_force,
)
from .mapping import (
    DEFAULT_TABLE_PATH,
    add_diamagnetic_forces_from_map,
    compute_babaei_susceptibility_tensor_from_map,
    load_babaei_table_s1,
    load_diamagnetic_map_json,
    map_diamagnetic_subunits,
    save_diamagnetic_map_json,
)

__all__ = [
    "LORENTZ_CONV",
    "FLOAT32_EPS",
    "FLOAT64_EPS",
    "DIA_CONV",
    "EFIELD_CONV",
    "KELVIN_CONV_CGS",
    "BABAEI_SUBUNITS_UCGS",
    "AROMATIC_PLANES",
    "PEPTIDE_DCHI_UCGS",
    "DEFAULT_TABLE_PATH",
    "extract_system_charges",
    "extract_charge_to_mass_factors",
    "remove_cm_motion_remover",
    "count_effective_dofs",
    "compute_kinetic_temperature",
    "create_boris_baoab_integrator",
    "create_spreiter_walter_integrator",
    "check_boris_precision_swamping",
    "select_magnetic_platform",
    "create_magnetic_context",
    "create_planar_diamagnetic_force",
    "create_axial_diamagnetic_force",
    "create_cooperative_domain_diamagnetic_force",
    "add_protein_diamagnetic_force",
    "compute_babaei_susceptibility_tensor",
    "load_babaei_table_s1",
    "map_diamagnetic_subunits",
    "save_diamagnetic_map_json",
    "load_diamagnetic_map_json",
    "add_diamagnetic_forces_from_map",
    "compute_babaei_susceptibility_tensor_from_map",
    "create_uniform_electric_force",
    "create_kelvin_gradient_force",
]
