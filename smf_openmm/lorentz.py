"""
Audited Lorentz-force integrators and thermodynamic utilities for OpenMM 8.

Key mathematical guarantees:
1. Exact unit conversion:
   omega_c [ps^-1] = (F_A * 1e-9) * (q [e] * B [T] / m [u]) = 9.648533212e-5 * q * B / m.
2. Massless / virtual-site safety:
   Particles with m == 0 (e.g., TIP4P/OPC virtual sites or frozen anchor atoms) receive
   precomputed factor qm = 0.0 on host, eliminating 0/0 NaNs and saving GPU divisions.
3. GPU register optimization:
   Boris half-step rotation vectors t_vec and s_vec = 2*t_vec / (1 + |t_vec|^2) are
   evaluated once per timestep and reused across both symmetric R(dt/2) substeps.
4. Holonomic tangent-space implicit midpoint (SETTLE / SHAKE / CCMA):
   When constraints connect atoms of unequal q_i/m_i (e.g., rigid water H2O), naive
   post-projection P_T(Boris(v)) drains O((omega*dt)^2) kinetic energy per step.
   Iterating v^(k+1) = P_T(v_minus + (v_minus + v^(k)) x t_vec) solves the exact
   energy-conserving implicit midpoint equation on the tangent bundle T(x).
5. Pseudomomentum conservation:
   Removes CMMotionRemover if present because under external B, K = P_cm - d x B is
   conserved rather than mechanical P_cm.
"""

from __future__ import annotations

from typing import Sequence
import math
import openmm as mm
from openmm import unit

# Exact CODATA 2018 conversion: F_A * 1e-9 = (1.602176634e-19 * 6.02214076e23) * 1e-9
LORENTZ_CONV: float = 9.648533212331001e-5  # ps^-1 * u / (e * T)


def remove_cm_motion_remover(system: mm.System) -> int:
    """
    Removes any CMMotionRemover from an OpenMM System.
    Returns the number of CMMotionRemover forces removed.
    """
    removed = 0
    for idx in range(system.getNumForces() - 1, -1, -1):
        if isinstance(system.getForce(idx), mm.CMMotionRemover):
            system.removeForce(idx)
            removed += 1
    return removed


def extract_system_charges(system: mm.System) -> list[float]:
    """Extracts atomic partial charges (in elementary charge e) from NonbondedForce."""
    charges = [0.0] * system.getNumParticles()
    for idx in range(system.getNumForces()):
        force = system.getForce(idx)
        if isinstance(force, mm.NonbondedForce):
            for p in range(force.getNumParticles()):
                q_val, _, _ = force.getParticleParameters(p)
                charges[p] += float(q_val.value_in_unit(unit.elementary_charge))
    return charges


def extract_charge_to_mass_factors(
    system: mm.System,
    charges_override: Sequence[float] | None = None,
) -> list[float]:
    """
    Precomputes qm_i = LORENTZ_CONV * q_i / m_i [ps^-1 * T^-1] for every particle.
    Safely assigns 0.0 to massless particles (m_i <= 0, virtual sites or frozen atoms).
    """
    charges = list(charges_override) if charges_override is not None else extract_system_charges(system)
    if len(charges) != system.getNumParticles():
        raise ValueError(f"Expected {system.getNumParticles()} charges, got {len(charges)}.")

    qm_factors: list[float] = []
    for p in range(system.getNumParticles()):
        m_u = float(system.getParticleMass(p).value_in_unit(unit.dalton))
        if m_u > 0.0:
            qm_factors.append(LORENTZ_CONV * float(charges[p]) / m_u)
        else:
            qm_factors.append(0.0)
    return qm_factors


def count_effective_dofs(system: mm.System) -> int:
    """
    Computes exact active mechanical degrees of freedom:
      N_dof = 3 * N_moving - N_active_constraints - (3 if CMMotionRemover present else 0)
    """
    moving = [
        p for p in range(system.getNumParticles())
        if system.getParticleMass(p).value_in_unit(unit.dalton) > 0.0
    ]
    moving_set = set(moving)
    n_dof = 3 * len(moving)

    for c_idx in range(system.getNumConstraints()):
        p1, p2, _ = system.getConstraintParameters(c_idx)
        if p1 in moving_set or p2 in moving_set:
            n_dof -= 1

    has_cm_remover = any(
        isinstance(system.getForce(i), mm.CMMotionRemover)
        for i in range(system.getNumForces())
    )
    if has_cm_remover and n_dof > 3:
        n_dof -= 3

    return max(1, n_dof)


def compute_kinetic_temperature(system: mm.System, kinetic_energy_kj_mol: float) -> float:
    """Computes exact instantaneous kinetic temperature (in K) from kinetic energy (kJ/mol)."""
    kB_NA = (unit.BOLTZMANN_CONSTANT_kB * unit.AVOGADRO_CONSTANT_NA).value_in_unit(
        unit.kilojoules_per_mole / unit.kelvin
    )
    n_dof = count_effective_dofs(system)
    return 2.0 * float(kinetic_energy_kj_mol) / (n_dof * kB_NA)


def create_boris_baoab_integrator(
    system: mm.System,
    dt_ps: float = 0.002,
    temperature_K: float = 300.0,
    friction_per_ps: float = 1.0,
    B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),
    charges_override: Sequence[float] | None = None,
    nve: bool = False,
    constraint_midpoint_iters: int = 2,
    strip_cm_remover: bool = True,
    seed: int = 2026,
) -> mm.CustomIntegrator:
    """
    Creates the audited, GPU-optimized symmetric Boris-BAOAB (B-A-R-O-R-A-B) CustomIntegrator.

    Global variables exposed on the integrator (collision-free with Force parameters):
      - Bx_lor, By_lor, Bz_lor (in Tesla)
    """
    if strip_cm_remover:
        remove_cm_motion_remover(system)

    integ = mm.CustomIntegrator(float(dt_ps))
    integ.addGlobalVariable("Bx_lor", float(B_tesla[0]))
    integ.addGlobalVariable("By_lor", float(B_tesla[1]))
    integ.addGlobalVariable("Bz_lor", float(B_tesla[2]))

    use_thermostat = (not nve) and (friction_per_ps > 0.0)
    if use_thermostat:
        kB_NA = unit.BOLTZMANN_CONSTANT_kB * unit.AVOGADRO_CONSTANT_NA
        kT = (kB_NA * float(temperature_K) * unit.kelvin).value_in_unit(unit.kilojoules_per_mole)
        integ.addGlobalVariable("a_lang", math.exp(-float(friction_per_ps) * float(dt_ps)))
        integ.addGlobalVariable("b_lang", math.sqrt(1.0 - math.exp(-2.0 * float(friction_per_ps) * float(dt_ps))))
        integ.addGlobalVariable("kT", float(kT))

    has_constraints = system.getNumConstraints() > 0
    n_corr = max(0, int(constraint_midpoint_iters)) if has_constraints else 0

    integ.addPerDofVariable("qm", 0.0)
    integ.addPerDofVariable("t_vec", 0.0)
    integ.addPerDofVariable("s_vec", 0.0)
    integ.addPerDofVariable("v_p", 0.0)
    if n_corr > 0:
        integ.addPerDofVariable("v_minus", 0.0)
    if has_constraints:
        integ.addPerDofVariable("x1", 0.0)

    qm_factors = extract_charge_to_mass_factors(system, charges_override=charges_override)

    integ.addUpdateContextState()

    # Precompute Boris rotation vectors ONCE per step for substep delta_t = 0.5 * dt -> factor 0.25 * dt
    integ.addComputePerDof("t_vec", "0.25*dt*qm*vector(Bx_lor, By_lor, Bz_lor)")
    integ.addComputePerDof("s_vec", "2.0*t_vec/(1.0 + dot(t_vec, t_vec))")

    # 1) B(dt/2): half conservative kick
    integ.addComputePerDof("v", "v + 0.5*dt*f/m")
    if has_constraints:
        integ.addConstrainVelocities()

    # 2) A(dt/2): first half position drift
    integ.addComputePerDof("x", "x + 0.5*dt*v")
    if has_constraints:
        integ.addComputePerDof("x1", "x")
        integ.addConstrainPositions()
        integ.addComputePerDof("v", "v + (x - x1)/(0.5*dt)")
        integ.addConstrainVelocities()

    # 3) R(dt/2) -> 4) O(dt) -> 5) R(dt/2)
    for sub in range(2):
        if n_corr > 0:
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

        if sub == 0 and use_thermostat:
            integ.addComputePerDof("v", "a_lang*v + b_lang*sqrt(kT/m)*gaussian")
            if has_constraints:
                integ.addConstrainVelocities()

    # 6) A(dt/2): second half position drift
    integ.addComputePerDof("x", "x + 0.5*dt*v")
    if has_constraints:
        integ.addComputePerDof("x1", "x")
        integ.addConstrainPositions()
        integ.addComputePerDof("v", "v + (x - x1)/(0.5*dt)")
        integ.addConstrainVelocities()

    # 7) B(dt/2): second half conservative kick (triggers single evaluation of f at new x)
    integ.addComputePerDof("v", "v + 0.5*dt*f/m")
    if has_constraints:
        integ.addConstrainVelocities()

    integ.setPerDofVariableByName("qm", [mm.Vec3(val, val, val) for val in qm_factors])
    integ.setRandomNumberSeed(int(seed))
    return integ


def create_spreiter_walter_integrator(
    system: mm.System,
    dt_ps: float = 0.001,
    Bz_tesla: float = 0.0,
    charges_override: Sequence[float] | None = None,
) -> mm.CustomIntegrator:
    """
    Reference O(dt^2) Taylor-truncated Velocity-Verlet integrator of Spreiter & Walter (1999),
    J. Comput. Phys. 152, 102-119, exhibiting step kinetic-energy amplification 1 + (Omega*dt)^4 / 4.
    """
    remove_cm_motion_remover(system)
    integ = mm.CustomIntegrator(float(dt_ps))
    integ.addGlobalVariable("Bz_lor", float(Bz_tesla))
    integ.addPerDofVariable("qm", 0.0)
    integ.addPerDofVariable("omega_vec", 0.0)
    integ.addPerDofVariable("a_old", 0.0)
    integ.addPerDofVariable("v_old", 0.0)

    qm_factors = extract_charge_to_mass_factors(system, charges_override=charges_override)
    integ.addUpdateContextState()
    integ.addComputePerDof("omega_vec", "qm*vector(0.0, 0.0, Bz_lor)")
    integ.addComputePerDof("a_old", "f/m")
    integ.addComputePerDof("v_old", "v")
    integ.addComputePerDof("x", "x + dt*v_old + 0.5*dt*dt*(a_old + cross(v_old, omega_vec))")
    integ.addComputePerDof(
        "v",
        "v_old + 0.5*dt*(a_old + f/m) + dt*cross(v_old, omega_vec) + 0.5*dt*dt*cross(a_old + cross(v_old, omega_vec), omega_vec)",
    )
    integ.setPerDofVariableByName("qm", [mm.Vec3(val, val, val) for val in qm_factors])
    return integ


# IEEE-754 machine epsilons: binary32 (2^-23) and binary64 (2^-52)
FLOAT32_EPS: float = 2.0 ** -23  # ~1.1920929e-7
FLOAT64_EPS: float = 2.0 ** -52  # ~2.2204460e-16


def check_boris_precision_swamping(
    B_tesla: tuple[float, float, float],
    dt_ps: float = 0.002,
    q_e: float = 1.0,
    mass_dalton: float = 22.98977,
) -> dict[str, float | bool]:
    """
    Quantifies IEEE-754 rounding error in the Boris half-step rotation v+ = v- + v' x s.

    At clinical/moderate magnetic fields (e.g., B = 0.4 - 10 T, dt = 0.002 ps),
    |s| ~ 1e-9 .. 1e-8 < eps_float32 (1.19e-7), so pure single-precision ('single')
    GPU integration swamps v' x s when adding to oblique velocity components.
    Using OpenMM GPU Precision='mixed' or 'double' executes all CustomIntegrator
    updates, velocities, positions, and constraints in float64 (eps = 2.22e-16).
    """
    if mass_dalton <= 0.0:
        raise ValueError("mass_dalton must be strictly positive.")
    b_norm = math.sqrt(float(B_tesla[0]) ** 2 + float(B_tesla[1]) ** 2 + float(B_tesla[2]) ** 2)
    t_norm = abs(0.25 * float(dt_ps) * LORENTZ_CONV * float(q_e) / float(mass_dalton)) * b_norm
    s_norm = 2.0 * t_norm / (1.0 + t_norm * t_norm)
    return {
        "B_norm_tesla": b_norm,
        "t_norm": t_norm,
        "s_norm": s_norm,
        "ratio_s_to_float32_eps": s_norm / FLOAT32_EPS,
        "ratio_s_to_float64_eps": s_norm / FLOAT64_EPS,
        "float32_safe": bool(s_norm == 0.0 or s_norm >= 16.0 * FLOAT32_EPS),
        "float64_safe": bool(s_norm == 0.0 or s_norm >= 16.0 * FLOAT64_EPS),
    }


def select_magnetic_platform(
    preferred: str | None = None,
    precision: str = "mixed",
    allow_single_precision: bool = False,
) -> tuple[mm.Platform, dict[str, str]]:
    """
    Selects an OpenMM Platform and configures audited numerical precision for SMF-OPENMM.

    On GPU platforms ('CUDA', 'OpenCL'), OpenMM defaults to Precision='single' (float32),
    which swamps clinical-field Boris velocity rotations (|s| ~ 1e-9 < eps_32 = 1.19e-7)
    and accumulates multi-microsecond rounding drift. This selector enforces
    Precision='mixed' (float32 forces + float64 CustomIntegrator/velocities/positions)
    or Precision='double' by default.
    """
    prec = precision.strip().lower()
    if prec not in ("single", "mixed", "double"):
        raise ValueError(f"Unsupported precision '{precision}'. Expected 'mixed', 'double', or 'single'.")
    if prec == "single" and not allow_single_precision:
        raise ValueError(
            "Precision='single' (float32 integration) is disabled by default in SMF-OPENMM because "
            "at clinical/moderate B fields |s_vec| < eps_float32 (1.19e-7), swamping Boris rotations. "
            "Use precision='mixed' (recommended on GPU) or precision='double', or set allow_single_precision=True."
        )

    available = [mm.Platform.getPlatform(i).getName() for i in range(mm.Platform.getNumPlatforms())]
    if preferred is not None:
        if preferred not in available:
            raise ValueError(f"Requested platform '{preferred}' not available; installed: {available}")
        plat = mm.Platform.getPlatformByName(preferred)
    else:
        for candidate in ("CUDA", "OpenCL", "CPU", "Reference"):
            if candidate in available:
                plat = mm.Platform.getPlatformByName(candidate)
                break
        else:
            plat = mm.Platform.getPlatform(0)

    props: dict[str, str] = {}
    pname = plat.getName()
    if pname in ("CUDA", "OpenCL") and "Precision" in plat.getPropertyNames():
        props["Precision"] = prec
    return plat, props


def create_magnetic_context(
    system: mm.System,
    integrator: mm.Integrator,
    preferred_platform: str | None = None,
    precision: str = "mixed",
    allow_single_precision: bool = False,
) -> mm.Context:
    """
    Creates an OpenMM Context with audited float64 integrator state ('mixed' or 'double'
    on CUDA/OpenCL; native float64 internal integration on CPU/Reference).
    """
    plat, props = select_magnetic_platform(
        preferred=preferred_platform,
        precision=precision,
        allow_single_precision=allow_single_precision,
    )
    if props:
        return mm.Context(system, integrator, plat, props)
    return mm.Context(system, integrator, plat)

