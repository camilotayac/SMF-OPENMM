"""
Audited differentiable diamagnetic anisotropy forces and Babaei 3x3 susceptibility tensors.

Exact unit derivation:
  chi_SI [m^3/mol] = 4 * pi * 1e-6 * chi_cgs [cm^3/mol]
  For values tabulated in micro-CGS (10^-6 cm^3/mol):
    chi_SI [m^3/mol] = 4 * pi * 1e-12 * chi_ucgs
  Magnetic energy in SI [J/mol]:
    U = - (1 / (2 * mu_0)) * B^T * chi_SI * B
  Since 2 * mu_0 = 8 * pi * 1e-7 N/A^2, the 4*pi cancels identically:
    (4 * pi * 1e-12) / (8 * pi * 1e-7) = 0.5e-5 J / (mol * T^2) = 5.0e-9 kJ / (mol * T^2).
"""

from __future__ import annotations

from typing import Any
import numpy as np
import openmm as mm

# Exact conversion: kJ/mol per (10^-6 cm^3/mol * T^2)
DIA_CONV: float = 5.0e-9

# Verified Table S1 from Babaei et al. (2017), J. Chem. Theory Comput. 13, 2945-2953 (SI pp. 3-5)
# Units: 10^-6 cm^3/mol. For planar groups, dchi = K_perp - K_inplane (< 0).
BABAEI_SUBUNITS_UCGS: dict[str, dict[str, Any]] = {
    "peptide_bond":  {"dchi": -5.36,  "chi_mean": -40.30, "geometry": "planar"},
    "indole_TRP":    {"dchi": -86.08, "chi_mean": -85.00, "geometry": "planar"},
    "benzene_PHE":   {"dchi": -63.40, "chi_mean": -55.30, "geometry": "planar"},
    "phenol_TYR":    {"dchi": -63.40, "chi_mean": -60.90, "geometry": "planar"},
    "imidazole_HIS": {"dchi": -24.41, "chi_mean": -43.05, "geometry": "planar"},
    "acid_ASP_GLU":  {"dchi": -9.43,  "chi_mean": -19.20, "geometry": "planar"},
    "amide_ASN_GLN": {"dchi": -9.00,  "chi_mean": -22.97, "geometry": "planar"},
    "alkane_CH2":    {"dchi": -1.63,  "chi_mean": -11.64, "geometry": "axial"},
}

PEPTIDE_DCHI_UCGS: float = -5.36
PEPTIDE_CHI_MEAN_UCGS: float = -40.30

AROMATIC_PLANES: dict[str, tuple[tuple[str, str, str], float, float]] = {
    "PHE": (("CG", "CE1", "CE2"), -63.40, -55.30),
    "TYR": (("CG", "CE1", "CE2"), -63.40, -60.90),
    "TRP": (("CD2", "CZ2", "CH2"), -86.08, -85.00),
    "HIS": (("CG", "ND1", "CE1"), -24.41, -43.05),
    "HID": (("CG", "ND1", "CE1"), -24.41, -43.05),
    "HIE": (("CG", "ND1", "CE1"), -24.41, -43.05),
    "HIP": (("CG", "ND1", "CE1"), -24.41, -43.05),
}


def create_planar_diamagnetic_force(
    B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),
    force_group: int = 2,
) -> mm.CustomCompoundBondForce:
    """
    3-atom CustomCompoundBondForce for planar moieties (peptide bonds, aromatic rings).
    Uses collision-free global parameters Bx_dia, By_dia, Bz_dia.
    """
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


def create_axial_diamagnetic_force(
    B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),
    force_group: int = 3,
) -> mm.CustomCompoundBondForce:
    """
    2-atom CustomCompoundBondForce for uniaxial moieties (lipid acyl chains or coarse helices).
    Uses collision-free global parameters Bx_dia, By_dia, Bz_dia.
    """
    expr = (
        "-dia_conv * dchi * ((ux*Bx_dia + uy*By_dia + uz*Bz_dia)^2) / u2;"
        "u2 = ux^2 + uy^2 + uz^2 + 1.0e-18;"
        "ux = x2 - x1; uy = y2 - y1; uz = z2 - z1"
    )
    force = mm.CustomCompoundBondForce(2, expr)
    force.addGlobalParameter("dia_conv", DIA_CONV)
    force.addGlobalParameter("Bx_dia", float(B_tesla[0]))
    force.addGlobalParameter("By_dia", float(B_tesla[1]))
    force.addGlobalParameter("Bz_dia", float(B_tesla[2]))
    force.addPerBondParameter("dchi")
    force.setForceGroup(int(force_group))
    return force


def add_protein_diamagnetic_force(
    topology: mm.app.Topology,
    system: mm.System,
    B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),
    include_aromatics: bool = True,
    scale_factor: float = 1.0,
    force_group: int = 2,
) -> tuple[mm.CustomCompoundBondForce, list[tuple[str, list[int], float, float]]]:
    """
    Parses an OpenMM Topology to detect non-overlapping peptide bonds (C_i, O_i, N_{i+1})
    and aromatic rings (PHE, TYR, TRP, HIS) and adds the planar diamagnetic force.
    Returns (force, subunits) where each subunit is (label, [i1, i2, i3], dchi_ucgs, chi_mean_ucgs).
    """
    force = create_planar_diamagnetic_force(B_tesla=B_tesla, force_group=force_group)
    subunits: list[tuple[str, list[int], float, float]] = []

    neighbors: dict[int, set[int]] = {}
    for a1, a2 in topology.bonds():
        neighbors.setdefault(a1.index, set()).add(a2.index)
        neighbors.setdefault(a2.index, set()).add(a1.index)

    for chain in topology.chains():
        residues = list(chain.residues())
        atom_maps = [{a.name: a.index for a in res.atoms()} for res in residues]

        for i in range(len(residues) - 1):
            am_cur, am_nxt = atom_maps[i], atom_maps[i + 1]
            if "C" in am_cur and "O" in am_cur and "N" in am_nxt:
                c_idx, n_idx = am_cur["C"], am_nxt["N"]
                if neighbors.get(c_idx) and neighbors.get(n_idx) and (n_idx not in neighbors[c_idx]):
                    continue
                tri = [c_idx, am_cur["O"], n_idx]
                force.addBond(tri, [PEPTIDE_DCHI_UCGS * float(scale_factor)])
                subunits.append(("peptide", tri, PEPTIDE_DCHI_UCGS, PEPTIDE_CHI_MEAN_UCGS))

        if include_aromatics:
            for res, am in zip(residues, atom_maps):
                if res.name in AROMATIC_PLANES:
                    names, dchi, chi_m = AROMATIC_PLANES[res.name]
                    if all(n in am for n in names):
                        tri = [am[n] for n in names]
                        force.addBond(tri, [dchi * float(scale_factor)])
                        subunits.append((res.name, tri, dchi, chi_m))

    system.addForce(force)
    return force, subunits


def compute_babaei_susceptibility_tensor(
    positions_nm: np.ndarray,
    subunits: list[tuple[str, list[int], float, float]],
) -> dict[str, Any]:
    """
    Computes the complete 3x3 molar magnetic susceptibility tensor (in 10^-6 cm^3/mol):
      chi_total = sum_s [ (chi_mean_s - dchi_s / 3) * I_3 + dchi_s * (n_s outer n_s) ]
    following Babaei et al. (2017) Eqs. 3-9.

    Returns dict with:
      - tensor: (3, 3) ndarray
      - eigenvalues: sorted [chi_1 <= chi_2 <= chi_3]
      - mean_susceptibility: trace / 3
      - anisotropy: chi_3 - chi_1 (>= 0)
    """
    chi_total = np.zeros((3, 3), dtype=np.float64)
    eye3 = np.eye(3, dtype=np.float64)

    for _, (i1, i2, i3), dchi, chi_mean in subunits:
        u = positions_nm[i2] - positions_nm[i1]
        w = positions_nm[i3] - positions_nm[i1]
        n = np.cross(u, w)
        n_norm = float(np.linalg.norm(n))
        if n_norm < 1e-12:
            continue
        n /= n_norm
        k_inplane = chi_mean - (dchi / 3.0)
        chi_total += k_inplane * eye3 + dchi * np.outer(n, n)

    eigvals, eigvecs = np.linalg.eigh(chi_total)
    return {
        "tensor": chi_total,
        "eigenvalues": eigvals,
        "eigenvectors": eigvecs,
        "mean_susceptibility": float(np.trace(chi_total) / 3.0),
        "anisotropy": float(eigvals[-1] - eigvals[0]),
        "axial_anisotropy": float(eigvals[-1] - 0.5 * (eigvals[0] + eigvals[1])),
    }


def create_cooperative_domain_diamagnetic_force(
    group_neg_indices: list[int],
    group_pos_indices: list[int],
    dchi_eff_ucgs: float,
    B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),
    force_group: int = 3,
) -> mm.CustomCentroidBondForce:
    """
    Creates a 2-centroid CustomCentroidBondForce transmitting cooperative whole-domain
    diamagnetic torque along the domain axis connecting mass-weighted backbone centroids
    (group_neg_indices -> group_pos_indices), preserving internal sidechain torsion barriers
    and guaranteeing identically zero net translational force (sum_i F_i == 0).
    """
    expr = (
        "-dia_conv * dchi_coop * ((ux*Bx_dia + uy*By_dia + uz*Bz_dia)^2) / u2;"
        "u2 = ux^2 + uy^2 + uz^2 + 1.0e-18;"
        "ux = x2 - x1; uy = y2 - y1; uz = z2 - z1"
    )
    force = mm.CustomCentroidBondForce(2, expr)
    force.addGlobalParameter("dia_conv", DIA_CONV)
    force.addGlobalParameter("Bx_dia", float(B_tesla[0]))
    force.addGlobalParameter("By_dia", float(B_tesla[1]))
    force.addGlobalParameter("Bz_dia", float(B_tesla[2]))
    force.addPerBondParameter("dchi_coop")
    g1 = force.addGroup([int(i) for i in group_neg_indices])
    g2 = force.addGroup([int(i) for i in group_pos_indices])
    force.addBond([g1, g2], [float(dchi_eff_ucgs)])
    force.setForceGroup(int(force_group))
    return force

