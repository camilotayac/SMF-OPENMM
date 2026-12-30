"""
Pre-MD diamagnetic subunit mapper for proteins and lipids in OpenMM 8.

Separates topological mapping (performed ONCE before creating an OpenMM Context)
from force construction and susceptibility tensor evaluation:
  1. map_diamagnetic_subunits(topology, ...) -> inspectable JSON-serializable dict
  2. save_diamagnetic_map_json / load_diamagnetic_map_json
  3. add_diamagnetic_forces_from_map(system, subunit_map, ...) -> OpenMM forces
  4. compute_babaei_susceptibility_tensor_from_map(positions_nm, subunit_map) -> 3x3 chi tensor
"""

from __future__ import annotations

import json
from collections import defaultdict
from pathlib import Path
from typing import Any, Sequence

import numpy as np
import openmm as mm

from .diamagnetism import create_axial_diamagnetic_force, create_planar_diamagnetic_force

DEFAULT_TABLE_PATH: Path = Path(__file__).resolve().parent / "data" / "babaei_table_s1.json"


def load_babaei_table_s1(path: str | Path | None = None) -> dict[str, Any]:
    """Loads the Babaei et al. (2017) Table S1 JSON parameter catalog."""
    target = Path(path) if path is not None else DEFAULT_TABLE_PATH
    with target.open("r", encoding="utf-8") as fh:
        return json.load(fh)


def _is_carbon(atom: mm.app.Atom) -> bool:
    if atom.element is not None:
        return atom.element.symbol == "C"
    return atom.name.startswith("C") and not atom.name.startswith("CL")


def _is_hetero_polar(atom: mm.app.Atom) -> bool:
    if atom.element is not None:
        return atom.element.symbol in ("O", "N", "P", "S")
    return atom.name[0] in ("O", "N", "P", "S")


def map_diamagnetic_subunits(
    topology: mm.app.Topology,
    include_aromatics: bool = True,
    include_sidechain_polar: bool = True,
    include_lipids: bool = True,
    lipid_resnames: Sequence[str] | None = None,
    table: dict[str, Any] | None = None,
) -> dict[str, Any]:
    """
    Scans an OpenMM Topology once before MD and produces a JSON-serializable map
    linking each residue to all magnetic subunits (atoms, geometry, dchi, chi_mean).

    A single residue can carry multiple subunits (e.g., TYR has both peptide_bond
    and phenol_TYR; a lipid like POPC has multiple aliphatic alkane_CH2 segments).
    """
    catalog = table if table is not None else load_babaei_table_s1()
    subunits_db = catalog["subunits"]
    bb_rule = catalog["protein_backbone"]
    sc_rules = catalog["protein_sidechains"]
    solvent_set = set(catalog.get("solvent_ignore", []))
    lipid_set = set(lipid_resnames) if lipid_resnames is not None else set(catalog.get("lipid_resnames", []))

    # Pre-index bonded neighbors for chain-break validation and aliphatic lipid carbon detection
    neighbors: dict[int, set[int]] = defaultdict(set)
    atom_by_index: dict[int, mm.app.Atom] = {}
    for atom in topology.atoms():
        atom_by_index[atom.index] = atom
    for a1, a2 in topology.bonds():
        neighbors[a1.index].add(a2.index)
        neighbors[a2.index].add(a1.index)

    residues_map: dict[str, list[dict[str, Any]]] = {}
    flat_subunits: list[dict[str, Any]] = []
    counts_by_subunit: dict[str, int] = {}

    def _register(entry: dict[str, Any]) -> None:
        rkey = entry["residue_key"]
        residues_map.setdefault(rkey, []).append(entry)
        flat_subunits.append(entry)
        sname = entry["subunit"]
        counts_by_subunit[sname] = counts_by_subunit.get(sname, 0) + 1

    for chain in topology.chains():
        chain_id = str(chain.id) if chain.id else f"idx{chain.index}"
        all_res = list(chain.residues())

        # Protein residues inside this chain (excluding solvent/ions/lipids)
        prot_res = [r for r in all_res if r.name not in solvent_set and r.name not in lipid_set]
        prot_maps = [{a.name: a.index for a in res.atoms()} for res in prot_res]

        # 1) Backbone peptide bonds: C_i, O_i, N_{i+1} (skipping crystallographic chain breaks)
        bb_sub = bb_rule["subunit"]
        bb_params = subunits_db[bb_sub]
        cur_names = bb_rule["current_atoms"]
        nxt_names = bb_rule["next_atoms"]
        for i in range(len(prot_res) - 1):
            r_cur, r_nxt = prot_res[i], prot_res[i + 1]
            am_cur, am_nxt = prot_maps[i], prot_maps[i + 1]
            if all(n in am_cur for n in cur_names) and all(n in am_nxt for n in nxt_names):
                c_idx = am_cur.get("C")
                n_idx = am_nxt.get("N")
                if (
                    c_idx is not None
                    and n_idx is not None
                    and neighbors.get(c_idx)
                    and neighbors.get(n_idx)
                    and (n_idx not in neighbors[c_idx])
                ):
                    continue
                atom_ids = [am_cur[n] for n in cur_names] + [am_nxt[n] for n in nxt_names]
                atom_names = [f"{n}_i" for n in cur_names] + [f"{n}_i+1" for n in nxt_names]
                _register({
                    "residue_key": f"chain_{chain_id}:{r_cur.name}:{r_cur.id}",
                    "chain_id": chain_id,
                    "residue_name": r_cur.name,
                    "residue_id": str(r_cur.id),
                    "molecule_type": "protein",
                    "subunit": bb_sub,
                    "atoms": atom_ids,
                    "atom_names": atom_names,
                    "geometry": bb_params["geometry"],
                    "dchi": float(bb_params["dchi"]),
                    "chi_mean": float(bb_params["chi_mean"]),
                })

        # 2) Protein sidechains (aromatics and/or polar planar groups)
        for res, am in zip(prot_res, prot_maps):
            rule = sc_rules.get(res.name)
            if rule is None:
                continue
            sub_key = rule["subunit"]
            params = subunits_db[sub_key]
            category = params.get("category", "")
            if category == "protein_aromatic" and not include_aromatics:
                continue
            if category == "protein_polar" and not include_sidechain_polar:
                continue
            req_atoms = rule["atoms"]
            if all(n in am for n in req_atoms):
                _register({
                    "residue_key": f"chain_{chain_id}:{res.name}:{res.id}",
                    "chain_id": chain_id,
                    "residue_name": res.name,
                    "residue_id": str(res.id),
                    "molecule_type": "protein",
                    "subunit": sub_key,
                    "atoms": [am[n] for n in req_atoms],
                    "atom_names": list(req_atoms),
                    "geometry": params["geometry"],
                    "dchi": float(params["dchi"]),
                    "chi_mean": float(params["chi_mean"]),
                })

        # 3) Lipid aliphatic acyl segments (C-C bonds free of O/N/P/S heteroatom neighbors)
        if include_lipids and lipid_set:
            alk_params = subunits_db["alkane_CH2"]
            for res in all_res:
                if res.name not in lipid_set:
                    continue
                res_atom_ids = {a.index for a in res.atoms()}
                seen_bonds: set[tuple[int, int]] = set()
                for atom in res.atoms():
                    if not _is_carbon(atom):
                        continue
                    nbrs_i = neighbors.get(atom.index, set())
                    if any(_is_hetero_polar(atom_by_index[n]) for n in nbrs_i):
                        continue
                    for nb_idx in nbrs_i:
                        if nb_idx not in res_atom_ids:
                            continue
                        nb_atom = atom_by_index[nb_idx]
                        if not _is_carbon(nb_atom):
                            continue
                        if any(_is_hetero_polar(atom_by_index[n2]) for n2 in neighbors.get(nb_idx, set())):
                            continue
                        pair = (min(atom.index, nb_idx), max(atom.index, nb_idx))
                        if pair in seen_bonds:
                            continue
                        seen_bonds.add(pair)
                        a_lo, a_hi = atom_by_index[pair[0]], atom_by_index[pair[1]]
                        _register({
                            "residue_key": f"chain_{chain_id}:{res.name}:{res.id}",
                            "chain_id": chain_id,
                            "residue_name": res.name,
                            "residue_id": str(res.id),
                            "molecule_type": "lipid",
                            "subunit": "alkane_CH2",
                            "atoms": [pair[0], pair[1]],
                            "atom_names": [a_lo.name, a_hi.name],
                            "geometry": alk_params["geometry"],
                            "dchi": float(alk_params["dchi"]),
                            "chi_mean": float(alk_params["chi_mean"]),
                        })

    n_planar = sum(1 for e in flat_subunits if e["geometry"] == "planar")
    n_axial = sum(1 for e in flat_subunits if e["geometry"] == "axial")
    return {
        "metadata": {
            "source": catalog.get("metadata", {}).get("source", "Babaei et al. (2017) Table S1"),
            "units": catalog.get("metadata", {}).get("units", "10^-6 cm^3/mol"),
            "include_aromatics": bool(include_aromatics),
            "include_sidechain_polar": bool(include_sidechain_polar),
            "include_lipids": bool(include_lipids),
        },
        "residues": residues_map,
        "subunits": flat_subunits,
        "summary": {
            "num_residues_mapped": len(residues_map),
            "num_subunits_total": len(flat_subunits),
            "num_planar": n_planar,
            "num_axial": n_axial,
            "counts_by_subunit": counts_by_subunit,
        },
    }


def save_diamagnetic_map_json(subunit_map: dict[str, Any], filepath: str | Path) -> Path:
    """Saves a pre-MD diamagnetic subunit map to a human-readable JSON file."""
    out = Path(filepath)
    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("w", encoding="utf-8") as fh:
        json.dump(subunit_map, fh, indent=2, ensure_ascii=False)
    return out


def load_diamagnetic_map_json(filepath: str | Path) -> dict[str, Any]:
    """Loads a previously generated pre-MD diamagnetic subunit map from JSON."""
    with Path(filepath).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def add_diamagnetic_forces_from_map(
    system: mm.System,
    subunit_map: dict[str, Any],
    B_tesla: tuple[float, float, float] = (0.0, 0.0, 0.0),
    scale_factor: float = 1.0,
    planar_force_group: int = 2,
    axial_force_group: int = 3,
) -> dict[str, Any]:
    """
    Constructs and attaches OpenMM planar (3-atom) and/or axial (2-atom)
    CustomCompoundBondForce objects directly from a pre-MD subunit map.
    """
    planar_entries = [e for e in subunit_map["subunits"] if e["geometry"] == "planar"]
    axial_entries = [e for e in subunit_map["subunits"] if e["geometry"] == "axial"]

    planar_force = None
    if planar_entries:
        planar_force = create_planar_diamagnetic_force(B_tesla=B_tesla, force_group=planar_force_group)
        for e in planar_entries:
            planar_force.addBond([int(i) for i in e["atoms"]], [float(e["dchi"]) * float(scale_factor)])
        system.addForce(planar_force)

    axial_force = None
    if axial_entries:
        axial_force = create_axial_diamagnetic_force(B_tesla=B_tesla, force_group=axial_force_group)
        for e in axial_entries:
            axial_force.addBond([int(i) for i in e["atoms"]], [float(e["dchi"]) * float(scale_factor)])
        system.addForce(axial_force)

    return {
        "planar_force": planar_force,
        "axial_force": axial_force,
        "n_planar": len(planar_entries),
        "n_axial": len(axial_entries),
    }


def compute_babaei_susceptibility_tensor_from_map(
    positions_nm: np.ndarray,
    subunit_map: dict[str, Any],
) -> dict[str, Any]:
    """
    Computes the total 3x3 molar magnetic susceptibility tensor (10^-6 cm^3/mol)
    directly from a pre-MD subunit map containing both planar and axial subunits.
    """
    chi_total = np.zeros((3, 3), dtype=np.float64)
    eye3 = np.eye(3, dtype=np.float64)

    for e in subunit_map["subunits"]:
        dchi = float(e["dchi"])
        chi_mean = float(e["chi_mean"])
        atoms = e["atoms"]

        if e["geometry"] == "planar" and len(atoms) == 3:
            u = positions_nm[atoms[1]] - positions_nm[atoms[0]]
            w = positions_nm[atoms[2]] - positions_nm[atoms[0]]
            axis = np.cross(u, w)
        elif e["geometry"] == "axial" and len(atoms) == 2:
            axis = positions_nm[atoms[1]] - positions_nm[atoms[0]]
        else:
            continue

        norm = float(np.linalg.norm(axis))
        if norm < 1e-12:
            continue
        axis = axis / norm
        k_perp = chi_mean - (dchi / 3.0)
        chi_total += k_perp * eye3 + dchi * np.outer(axis, axis)

    eigvals, eigvecs = np.linalg.eigh(chi_total)
    return {
        "tensor": chi_total,
        "eigenvalues": eigvals,
        "eigenvectors": eigvecs,
        "mean_susceptibility": float(np.trace(chi_total) / 3.0),
        "anisotropy": float(eigvals[-1] - eigvals[0]),
        "axial_anisotropy": float(eigvals[-1] - 0.5 * (eigvals[0] + eigvals[1])),
    }
