"""
External electric, Faraday-induction, and inhomogeneous Kelvin magnetic-gradient forces.
"""

from __future__ import annotations

from typing import Sequence
import openmm as mm
from .lorentz import extract_system_charges

# 1 e * 1 V/nm = F_A * 1e-3 kJ/(mol*nm) = 96.48533212331002 kJ/(mol*nm)
EFIELD_CONV: float = 96.48533212331002

# Molar susceptibility in 10^-6 cm^3/mol -> U_grad [kJ/mol] = -5.0e-9 * chi_mol_ucgs * |B(r)|^2
KELVIN_CONV_CGS: float = 5.0e-9


def create_uniform_electric_force(
    system: mm.System,
    E_v_per_nm: tuple[float, float, float] = (0.0, 0.0, 0.0),
    charges_override: Sequence[float] | None = None,
    force_group: int = 1,
) -> mm.CustomExternalForce:
    """
    Adds a uniform external electric field E = (Ex, Ey, Ez) in V/nm:
      U(x, y, z) = -q * (Ex_kj * x + Ey_kj * y + Ez_kj * z),  F = q * E.
    Placed in its own forceGroup so group 0 retains pure intermolecular potential energy.
    """
    charges = list(charges_override) if charges_override is not None else extract_system_charges(system)
    force = mm.CustomExternalForce("-q_ef * (Ex_kj*x + Ey_kj*y + Ez_kj*z)")
    force.addGlobalParameter("Ex_kj", float(E_v_per_nm[0]) * EFIELD_CONV)
    force.addGlobalParameter("Ey_kj", float(E_v_per_nm[1]) * EFIELD_CONV)
    force.addGlobalParameter("Ez_kj", float(E_v_per_nm[2]) * EFIELD_CONV)
    force.addPerParticleParameter("q_ef")
    force.setForceGroup(int(force_group))
    for p_idx, q_e in enumerate(charges):
        force.addParticle(p_idx, [float(q_e)])
    return force


def create_kelvin_gradient_force(
    B_squared_expr: str = "(B0_grad + Gz_grad*z)^2",
    global_params: dict[str, float] | None = None,
    force_group: int = 4,
) -> mm.CustomExternalForce:
    """
    Creates an inhomogeneous magnetic-gradient (Kelvin) force:
      U(r) = -5.0e-9 * chi_mol_ucgs * |B(r)|^2  [kJ/mol]
      F(r) = +5.0e-9 * chi_mol_ucgs * grad(|B(r)|^2)
    Per-particle parameter: chi_ucgs (molar susceptibility contrast in 10^-6 cm^3/mol).
    """
    expr = f"-kelvin_conv * chi_ucgs * ({B_squared_expr})"
    force = mm.CustomExternalForce(expr)
    force.addGlobalParameter("kelvin_conv", KELVIN_CONV_CGS)
    if global_params:
        for k, v in global_params.items():
            force.addGlobalParameter(k, float(v))
    force.addPerParticleParameter("chi_ucgs")
    force.setForceGroup(int(force_group))
    return force
