"""
Comprehensive mathematical & numerical verification suite for smf_openmm.
"""

import math
import numpy as np
import openmm as mm
from openmm import app, unit

from smf_openmm import (
    DIA_CONV,
    EFIELD_CONV,
    LORENTZ_CONV,
    PEPTIDE_DCHI_UCGS,
    compute_babaei_susceptibility_tensor,
    count_effective_dofs,
    create_axial_diamagnetic_force,
    create_boris_baoab_integrator,
    create_kelvin_gradient_force,
    create_planar_diamagnetic_force,
    create_spreiter_walter_integrator,
    create_uniform_electric_force,
)


def test_codata_unit_conversions():
    """Verifies exact CODATA 2018 unit conversion constants."""
    e_c = 1.602176634e-19
    n_a = 6.02214076e23
    faraday = e_c * n_a
    assert math.isclose(LORENTZ_CONV, faraday * 1e-9, rel_tol=1e-12)
    assert math.isclose(EFIELD_CONV, faraday * 1e-3, rel_tol=1e-12)
    # (4*pi*1e-12 m^3/mol) / (2 * 4*pi*1e-7 T^2 m^3/J) * 1e-3 kJ/J = 5.0e-9
    assert math.isclose(DIA_CONV, 5.0e-9, rel_tol=1e-15)


def test_free_ion_cyclotron_and_1mt_energy_conservation():
    """Verifies Larmor radius, rotation sign, and machine-precision KE conservation at 1 MT."""
    mass_na = 22.98977
    b_tesla = 1_000_000.0  # 1 MT
    dt_ps = 0.010
    n_steps = 2000

    # 1) Boris NVE
    sys_b = mm.System()
    sys_b.addParticle(mass_na)
    integ_b = create_boris_baoab_integrator(
        sys_b, dt_ps=dt_ps, friction_per_ps=0.0, B_tesla=(0.0, 0.0, b_tesla),
        charges_override=[+1.0], nve=True,
    )
    ctx_b = mm.Context(sys_b, integ_b, mm.Platform.getPlatformByName("CPU"))
    ctx_b.setPositions([mm.Vec3(0.0, 0.0, 0.0)])
    ctx_b.setVelocities([mm.Vec3(0.50, 0.0, 0.20)])
    ke0 = ctx_b.getState(getEnergy=True).getKineticEnergy().value_in_unit(unit.kilojoules_per_mole)
    # Step 1 check: q > 0, vx > 0, Bz > 0 -> F_y = -q*vx*Bz < 0 -> vy becomes negative
    integ_b.step(1)
    v1 = ctx_b.getState(getVelocities=True).getVelocities(asNumpy=True)[0].value_in_unit(unit.nanometer / unit.picosecond)
    assert v1[1] < 0.0, "Positive ion with +vx under +Bz must deflect toward -y"
    integ_b.step(n_steps - 1)
    ke_end = ctx_b.getState(getEnergy=True).getKineticEnergy().value_in_unit(unit.kilojoules_per_mole)
    assert abs(ke_end - ke0) / ke0 < 1e-13

    # 2) Spreiter-Walter exact theoretical amplification: (1 + 0.25*(Omega*dt)^4)^N - 1
    sys_sw = mm.System()
    sys_sw.addParticle(mass_na)
    integ_sw = create_spreiter_walter_integrator(
        sys_sw, dt_ps=dt_ps, Bz_tesla=b_tesla, charges_override=[+1.0]
    )
    ctx_sw = mm.Context(sys_sw, integ_sw, mm.Platform.getPlatformByName("CPU"))
    ctx_sw.setPositions([mm.Vec3(0.0, 0.0, 0.0)])
    ctx_sw.setVelocities([mm.Vec3(0.50, 0.0, 0.0)])
    ke0_sw = ctx_sw.getState(getEnergy=True).getKineticEnergy().value_in_unit(unit.kilojoules_per_mole)
    integ_sw.step(n_steps)
    ke1_sw = ctx_sw.getState(getEnergy=True).getKineticEnergy().value_in_unit(unit.kilojoules_per_mole)
    omega = LORENTZ_CONV * b_tesla / mass_na
    expected_gain = (1.0 + 0.25 * (omega * dt_ps) ** 4) ** n_steps - 1.0
    measured_gain = (ke1_sw - ke0_sw) / ke0_sw
    assert math.isclose(measured_gain, expected_gain, rel_tol=1e-4)


def test_massless_particle_and_virtual_site_safety():
    """Ensures particles with mass == 0.0 never cause 0/0 NaN in Boris-BAOAB."""
    sys_m = mm.System()
    sys_m.addParticle(0.0)       # frozen / virtual particle with nonzero charge!
    sys_m.addParticle(22.98977)  # mobile Na+
    integ = create_boris_baoab_integrator(
        sys_m, dt_ps=0.002, temperature_K=300.0, friction_per_ps=1.0,
        B_tesla=(10.0, -20.0, 50_000.0), charges_override=[-0.8, +1.0],
    )
    assert count_effective_dofs(sys_m) == 3
    ctx = mm.Context(sys_m, integ, mm.Platform.getPlatformByName("CPU"))
    ctx.setPositions([mm.Vec3(0.0, 0.0, 0.0), mm.Vec3(0.5, 0.0, 0.0)])
    ctx.setVelocities([mm.Vec3(0.0, 0.0, 0.0), mm.Vec3(0.3, -0.2, 0.1)])
    integ.step(200)
    pos = ctx.getState(getPositions=True).getPositions(asNumpy=True).value_in_unit(unit.nanometer)
    assert not np.isnan(pos).any()
    assert np.allclose(pos[0], [0.0, 0.0, 0.0])


def test_constrained_rigid_water_tangent_midpoint_energy_conservation():
    """
    Verifies that removeCMMotion + Constrained Tangent-Space Midpoint-Boris conserves
    total NVE energy of SETTLE-constrained rigid SPC/E water even at B = 500,000 T.
    """
    ff = app.ForceField("amber14-all.xml", "amber14/spce.xml")
    mod = app.Modeller(app.Topology(), [])
    mod.addSolvent(ff, model="spce", numAdded=1)
    # Intentionally leave default removeCMMotion=True to test automatic stripping!
    system = ff.createSystem(mod.topology, nonbondedMethod=app.NoCutoff, constraints=app.HBonds, rigidWater=True)

    integ = create_boris_baoab_integrator(
        system, dt_ps=0.001, friction_per_ps=0.0, B_tesla=(0.0, 0.0, 500_000.0),
        nve=True, constraint_midpoint_iters=2, strip_cm_remover=True,
    )
    ctx = mm.Context(system, integ, mm.Platform.getPlatformByName("CPU"))
    ctx.setPositions(mod.positions)
    ctx.applyConstraints(1e-12)
    ctx.setVelocitiesToTemperature(300.0, 2026)
    ctx.applyVelocityConstraints(1e-12)

    st0 = ctx.getState(getEnergy=True)
    e0 = (st0.getKineticEnergy() + st0.getPotentialEnergy()).value_in_unit(unit.kilojoules_per_mole)
    integ.step(3000)
    st1 = ctx.getState(getEnergy=True)
    e1 = (st1.getKineticEnergy() + st1.getPotentialEnergy()).value_in_unit(unit.kilojoules_per_mole)
    assert abs(e1 - e0) / abs(e0) < 5e-6


def test_planar_and_axial_diamagnetic_exact_torque_and_worcester_theorem():
    """Verifies analytical energy, torque, zero net force, and Worcester's (N/2)|dchi_pep| law."""
    bz = 1000.0
    dchi_trp = -86.08

    # 1) Planar 3-atom force
    sys_p = mm.System()
    for _ in range(3):
        sys_p.addParticle(12.0)
    fp = create_planar_diamagnetic_force((0.0, 0.0, bz))
    fp.addBond([0, 1, 2], [dchi_trp])
    sys_p.addForce(fp)
    ctx_p = mm.Context(sys_p, mm.VerletIntegrator(0.001), mm.Platform.getPlatformByName("CPU"))

    for deg in (15.0, 37.0, 60.0, 90.0):
        th = math.radians(deg)
        r1 = np.array([0.0, 0.0, 0.0])
        r2 = np.array([0.14, 0.0, 0.0])
        r3 = np.array([0.0, 0.14 * math.cos(th), 0.14 * math.sin(th)])
        ctx_p.setPositions([mm.Vec3(*r1), mm.Vec3(*r2), mm.Vec3(*r3)])
        st = ctx_p.getState(getEnergy=True, getForces=True)
        u_sim = st.getPotentialEnergy().value_in_unit(unit.kilojoules_per_mole)
        f_sim = st.getForces(asNumpy=True).value_in_unit(unit.kilojoules_per_mole / unit.nanometer)
        assert np.linalg.norm(f_sim.sum(axis=0)) < 1e-13
        coords = np.vstack([r1, r2, r3])
        tau_x = float(np.sum(np.cross(coords - coords.mean(axis=0), f_sim), axis=0)[0])
        u_ex = -DIA_CONV * dchi_trp * (bz ** 2) * (math.cos(th) ** 2)
        tau_ex = -DIA_CONV * dchi_trp * (bz ** 2) * math.sin(2.0 * th)
        assert math.isclose(u_sim, u_ex, rel_tol=1e-11, abs_tol=1e-13)
        assert math.isclose(tau_x, tau_ex, rel_tol=1e-11, abs_tol=1e-13)

    # 2) Axial 2-atom force
    sys_a = mm.System()
    sys_a.addParticle(14.0)
    sys_a.addParticle(14.0)
    fa = create_axial_diamagnetic_force((0.0, 0.0, bz))
    fa.addBond([0, 1], [-24.45])
    sys_a.addForce(fa)
    ctx_a = mm.Context(sys_a, mm.VerletIntegrator(0.001), mm.Platform.getPlatformByName("CPU"))
    th = math.radians(40.0)
    ctx_a.setPositions([mm.Vec3(0.0, 0.0, 0.0), mm.Vec3(0.0, -1.2 * math.sin(th), 1.2 * math.cos(th))])
    st_a = ctx_a.getState(getEnergy=True, getForces=True)
    f_a = st_a.getForces(asNumpy=True).value_in_unit(unit.kilojoules_per_mole / unit.nanometer)
    assert np.linalg.norm(f_a.sum(axis=0)) < 1e-13

    # 3) Worcester (1978) cylindrical symmetry theorem: N ideal peptide planes parallel to helix axis Z
    # Each peptide normal lies radially in XY at uniform angles phi_k = 2*pi*k / N_pep -> dchi_helix = (N/2)|dchi_pep|
    n_pep = 36
    coords_list = []
    subunits = []
    for k in range(n_pep):
        phi = 2.0 * math.pi * k / n_pep
        # Plane normal n = (cos(phi), sin(phi), 0) -> spanned by u = (0, 0, 1) and w = (-sin(phi), cos(phi), 0)
        base_idx = 3 * k
        p0 = np.array([0.0, 0.0, 0.15 * k])
        p1 = p0 + np.array([0.0, 0.0, 0.12])
        p2 = p0 + np.array([-0.12 * math.sin(phi), 0.12 * math.cos(phi), 0.0])
        coords_list.extend([p0, p1, p2])
        subunits.append(("peptide", [base_idx, base_idx + 1, base_idx + 2], PEPTIDE_DCHI_UCGS, -40.30))

    res_tensor = compute_babaei_susceptibility_tensor(np.array(coords_list), subunits)
    expected_worcester = 0.5 * n_pep * abs(PEPTIDE_DCHI_UCGS)
    assert math.isclose(res_tensor["anisotropy"], expected_worcester, rel_tol=1e-12)
    assert math.isclose(res_tensor["mean_susceptibility"], n_pep * (-40.30), rel_tol=1e-12)


def test_coupled_integrator_and_external_forces_no_name_collision():
    """Ensures Boris-BAOAB, diamagnetic force, electric field, and Kelvin gradient coexist cleanly."""
    sys_all = mm.System()
    for _ in range(3):
        sys_all.addParticle(12.0)
    fp = create_planar_diamagnetic_force((0.0, 0.0, 10.0))
    fp.addBond([0, 1, 2], [-63.40])
    sys_all.addForce(fp)

    fe = create_uniform_electric_force(sys_all, E_v_per_nm=(0.1, 0.0, 0.0), charges_override=[0.5, -0.5, 0.0])
    sys_all.addForce(fe)

    fk = create_kelvin_gradient_force("(B0_grad + Gz_grad*z)^2", {"B0_grad": 10.0, "Gz_grad": 100.0})
    for p in range(3):
        fk.addParticle(p, [-55.30])
    sys_all.addForce(fk)

    integ = create_boris_baoab_integrator(
        sys_all, dt_ps=0.001, temperature_K=300.0, friction_per_ps=1.0,
        B_tesla=(0.0, 0.0, 10.0), charges_override=[0.5, -0.5, 0.0],
    )
    ctx = mm.Context(sys_all, integ, mm.Platform.getPlatformByName("CPU"))
    ctx.setPositions([mm.Vec3(0.0, 0.0, 0.0), mm.Vec3(0.14, 0.0, 0.0), mm.Vec3(0.0, 0.14, 0.0)])
    integ.step(50)
    st = ctx.getState(getPositions=True, getEnergy=True)
    assert not np.isnan(st.getPositions(asNumpy=True).value_in_unit(unit.nanometer)).any()


def test_cooperative_domain_centroid_diamagnetic_force_exact_torque():
    """Verifies zero net force and exact analytical torque on mass-weighted domain centroids."""
    from smf_openmm import create_cooperative_domain_diamagnetic_force

    bz = 2500.0
    dchi_coop = 170.0 * 1000.0
    sys_c = mm.System()
    for _ in range(4):
        sys_c.addParticle(12.011)
    fc = create_cooperative_domain_diamagnetic_force([0, 1], [2, 3], dchi_coop, B_tesla=(0.0, 0.0, bz))
    sys_c.addForce(fc)
    ctx_c = mm.Context(sys_c, mm.VerletIntegrator(0.001), mm.Platform.getPlatformByName("CPU"))

    th = math.radians(55.0)
    # Group 1 centroid at (0, 0, 0), Group 2 centroid at (2*sin(th), 0, 2*cos(th))
    pos = [
        mm.Vec3(-0.1, 0.0, 0.0),
        mm.Vec3(+0.1, 0.0, 0.0),
        mm.Vec3(2.0 * math.sin(th) - 0.1, 0.0, 2.0 * math.cos(th)),
        mm.Vec3(2.0 * math.sin(th) + 0.1, 0.0, 2.0 * math.cos(th)),
    ]
    ctx_c.setPositions(pos)
    st = ctx_c.getState(getEnergy=True, getForces=True)
    u_sim = st.getPotentialEnergy().value_in_unit(unit.kilojoules_per_mole)
    f_sim = st.getForces(asNumpy=True).value_in_unit(unit.kilojoules_per_mole / unit.nanometer)
    assert np.linalg.norm(f_sim.sum(axis=0)) < 1e-11
    coords = np.array([[p.x, p.y, p.z] for p in pos])
    tau_y = float(np.sum(np.cross(coords - coords.mean(axis=0), f_sim), axis=0)[1])
    u_ex = -DIA_CONV * dchi_coop * (bz ** 2) * (math.cos(th) ** 2)
    # Rotating toward smaller theta in xz plane corresponds to negative y-torque (right-hand rule: z x x = +y increases theta)
    tau_ex = -DIA_CONV * dchi_coop * (bz ** 2) * math.sin(2.0 * th)
    assert math.isclose(u_sim, u_ex, rel_tol=1e-11)
    assert math.isclose(tau_y, tau_ex, rel_tol=1e-11)


def test_pre_md_protein_and_lipid_mapping_json_roundtrip(tmp_path):
    """Verifies JSON Table S1 loading, multi-subunit protein+lipid mapping, JSON round-trip, forces, and tensor."""
    from smf_openmm import (
        add_diamagnetic_forces_from_map,
        compute_babaei_susceptibility_tensor_from_map,
        load_babaei_table_s1,
        load_diamagnetic_map_json,
        map_diamagnetic_subunits,
        save_diamagnetic_map_json,
    )

    table = load_babaei_table_s1()
    assert math.isclose(table["subunits"]["indole_TRP"]["dchi"], -86.08, rel_tol=1e-12)
    assert math.isclose(table["subunits"]["acid_ASP_GLU"]["dchi"], -9.43, rel_tol=1e-12)
    assert math.isclose(table["subunits"]["alkane_CH2"]["dchi"], -1.63, rel_tol=1e-12)

    top = app.Topology()
    c_prot = top.addChain("A")
    # Residue 1: TYR (peptide_bond + phenol_TYR)
    r_tyr = top.addResidue("TYR", c_prot, id="1")
    a_c1 = top.addAtom("C", app.element.carbon, r_tyr)
    a_o1 = top.addAtom("O", app.element.oxygen, r_tyr)
    a_cg = top.addAtom("CG", app.element.carbon, r_tyr)
    a_ce1 = top.addAtom("CE1", app.element.carbon, r_tyr)
    a_ce2 = top.addAtom("CE2", app.element.carbon, r_tyr)
    # Residue 2: ASP (peptide_bond to GLN + acid_ASP_GLU)
    r_asp = top.addResidue("ASP", c_prot, id="2")
    a_n2 = top.addAtom("N", app.element.nitrogen, r_asp)
    a_c2 = top.addAtom("C", app.element.carbon, r_asp)
    a_o2 = top.addAtom("O", app.element.oxygen, r_asp)
    a_acg = top.addAtom("CG", app.element.carbon, r_asp)
    a_od1 = top.addAtom("OD1", app.element.oxygen, r_asp)
    a_od2 = top.addAtom("OD2", app.element.oxygen, r_asp)
    # Residue 3: GLN (amide_ASN_GLN)
    r_gln = top.addResidue("GLN", c_prot, id="3")
    top.addAtom("N", app.element.nitrogen, r_gln)
    top.addAtom("CD", app.element.carbon, r_gln)
    top.addAtom("OE1", app.element.oxygen, r_gln)
    top.addAtom("NE2", app.element.nitrogen, r_gln)

    # Synthetic lipid POPC in chain L: headgroup O21-C21(=O)-C22-C23-C24-C25
    # Only C21 is bonded to O21 -> (C22,C23), (C23,C24), (C24,C25) = 3 aliphatic alkane_CH2 bonds!
    c_lip = top.addChain("L")
    r_popc = top.addResidue("POPC", c_lip, id="10")
    o_est = top.addAtom("O21", app.element.oxygen, r_popc)
    c_carb = top.addAtom("C21", app.element.carbon, r_popc)
    c_a = top.addAtom("C22", app.element.carbon, r_popc)
    c_b = top.addAtom("C23", app.element.carbon, r_popc)
    c_c = top.addAtom("C24", app.element.carbon, r_popc)
    c_d = top.addAtom("C25", app.element.carbon, r_popc)
    top.addBond(o_est, c_carb)
    top.addBond(c_carb, c_a)
    top.addBond(c_a, c_b)
    top.addBond(c_b, c_c)
    top.addBond(c_c, c_d)

    # Solvent (must be ignored)
    c_sol = top.addChain("W")
    r_wat = top.addResidue("HOH", c_sol, id="100")
    top.addAtom("O", app.element.oxygen, r_wat)

    smap = map_diamagnetic_subunits(top, include_aromatics=True, include_sidechain_polar=True, include_lipids=True)
    counts = smap["summary"]["counts_by_subunit"]
    assert counts == {
        "peptide_bond": 2,
        "phenol_TYR": 1,
        "acid_ASP_GLU": 1,
        "amide_ASN_GLN": 1,
        "alkane_CH2": 3,
    }
    assert len(smap["residues"]["chain_A:TYR:1"]) == 2
    assert len(smap["residues"]["chain_L:POPC:10"]) == 3

    json_file = tmp_path / "egfr_lip_map.json"
    save_diamagnetic_map_json(smap, json_file)
    reloaded = load_diamagnetic_map_json(json_file)
    assert reloaded["summary"] == smap["summary"]

    # Build OpenMM System & forces directly from reloaded JSON map
    sys_test = mm.System()
    for _ in range(top.getNumAtoms()):
        sys_test.addParticle(12.0)
    built = add_diamagnetic_forces_from_map(sys_test, reloaded, B_tesla=(0.0, 0.0, 100.0))
    assert built["n_planar"] == 5
    assert built["n_axial"] == 3
    assert built["planar_force"] is not None
    assert built["axial_force"] is not None

    # Simple non-degenerate positions & verify zero net force and valid 3x3 susceptibility tensor
    rng = np.random.default_rng(42)
    pos = rng.normal(0.0, 0.5, size=(top.getNumAtoms(), 3))
    ctx = mm.Context(sys_test, mm.VerletIntegrator(0.001), mm.Platform.getPlatformByName("CPU"))
    ctx.setPositions(pos)
    forces = ctx.getState(getForces=True).getForces(asNumpy=True).value_in_unit(
        unit.kilojoules_per_mole / unit.nanometer
    )
    assert np.linalg.norm(forces.sum(axis=0)) < 1e-10

    tensor_info = compute_babaei_susceptibility_tensor_from_map(pos, reloaded)
    assert tensor_info["tensor"].shape == (3, 3)
    assert tensor_info["anisotropy"] > 0.0
    assert np.allclose(tensor_info["tensor"], tensor_info["tensor"].T)


def test_chain_break_missing_loop_does_not_create_fake_peptide_bond():
    """Ensures unbonded crystallographic chain breaks inside a chain do not create spurious peptide planes."""
    from smf_openmm import add_protein_diamagnetic_force, map_diamagnetic_subunits

    top = app.Topology()
    ch = top.addChain("A")
    # Segment 1: Res 10 bonded to Res 11
    r10 = top.addResidue("ALA", ch, id="10")
    ca10 = top.addAtom("CA", app.element.carbon, r10)
    c10 = top.addAtom("C", app.element.carbon, r10)
    o10 = top.addAtom("O", app.element.oxygen, r10)
    top.addBond(ca10, c10)
    top.addBond(c10, o10)

    r11 = top.addResidue("ALA", ch, id="11")
    n11 = top.addAtom("N", app.element.nitrogen, r11)
    ca11 = top.addAtom("CA", app.element.carbon, r11)
    c11 = top.addAtom("C", app.element.carbon, r11)
    o11 = top.addAtom("O", app.element.oxygen, r11)
    top.addBond(c10, n11)  # Real covalent peptide bond 10 -> 11
    top.addBond(n11, ca11)
    top.addBond(ca11, c11)
    top.addBond(c11, o11)

    # Missing loop 12..24 -> Segment 2 starts at Res 25 (NOT bonded to c11!)
    r25 = top.addResidue("ALA", ch, id="25")
    n25 = top.addAtom("N", app.element.nitrogen, r25)
    ca25 = top.addAtom("CA", app.element.carbon, r25)
    top.addBond(n25, ca25)

    smap = map_diamagnetic_subunits(top)
    assert smap["summary"]["counts_by_subunit"] == {"peptide_bond": 1}

    sys_p = mm.System()
    for _ in range(top.getNumAtoms()):
        sys_p.addParticle(12.0)
    _, subs = add_protein_diamagnetic_force(top, sys_p, B_tesla=(0.0, 0.0, 10.0))
    assert len(subs) == 1


def test_ieee754_gpu_precision_guard_and_float32_regularizer_safety():
    """
    Verifies:
    1) At clinical B = 1.0 T (dt = 2 fs, Na+), |s_vec| < eps_float32 (swamped in float32),
       whereas float64 ('mixed'/'double' integration) preserves > 10^7 safety margin.
    2) select_magnetic_platform rejects precision='single' by default and configures 'mixed'.
    3) Regularizer 1.0e-18 in planar/axial diamagnetic denominators never underflows in float32.
    """
    import pytest
    from smf_openmm import (
        check_boris_precision_swamping,
        create_magnetic_context,
        select_magnetic_platform,
    )

    diag_1t = check_boris_precision_swamping((0.0, 0.0, 1.0), dt_ps=0.002, q_e=1.0, mass_dalton=22.98977)
    assert diag_1t["float32_safe"] is False
    assert diag_1t["float64_safe"] is True
    assert diag_1t["ratio_s_to_float64_eps"] > 1.0e7

    # Simulate single-step Boris update in raw IEEE-754 float32 vs float64 at B = 1.0 T on oblique velocity
    v0_64 = np.array([0.50, 0.50, 0.20], dtype=np.float64)
    t_64 = np.array([0.0, 0.0, diag_1t["t_norm"]], dtype=np.float64)
    s_64 = 2.0 * t_64 / (1.0 + np.dot(t_64, t_64))
    v1_64 = v0_64 + np.cross(v0_64 + np.cross(v0_64, t_64), s_64)

    v0_32 = v0_64.astype(np.float32)
    t_32 = t_64.astype(np.float32)
    s_32 = np.float32(2.0) * t_32 / (np.float32(1.0) + np.dot(t_32, t_32))
    v1_32 = v0_32 + np.cross(v0_32 + np.cross(v0_32, t_32), s_32)
    # In float32, 0.50 + (~2.1e-9) rounds back to 0.50 identically (complete swamping!)
    assert np.all(v1_32 == v0_32)
    # In float64 ('mixed'/'double' CustomIntegrator), rotation is resolved accurately
    assert not np.all(v1_64 == v0_64)
    assert abs(np.dot(v1_64, v1_64) - np.dot(v0_64, v0_64)) < 1e-15

    # Verify default rejection of single precision and clean creation of magnetic context
    with pytest.raises(ValueError, match="Precision='single'"):
        select_magnetic_platform(precision="single")

    sys_ion = mm.System()
    sys_ion.addParticle(22.98977)
    integ = create_boris_baoab_integrator(
        sys_ion, dt_ps=0.002, B_tesla=(0.0, 0.0, 1.0), charges_override=[+1.0], nve=True
    )
    ctx = create_magnetic_context(sys_ion, integ, preferred_platform="Reference", precision="mixed")
    ctx.setPositions([mm.Vec3(0.0, 0.0, 0.0)])
    ctx.setVelocities([mm.Vec3(0.50, 0.50, 0.20)])
    integ.step(1)
    v_omm = ctx.getState(getVelocities=True).getVelocities(asNumpy=True)[0].value_in_unit(
        unit.nanometer / unit.picosecond
    )
    assert not np.allclose(v_omm, v0_64, rtol=0.0, atol=1e-12)

    # Verify 1.0e-18 regularizer is strictly positive normal float32 (>> FLT_MIN = 1.175e-38)
    eps_32 = np.float32(1.0e-18)
    assert eps_32 > np.finfo(np.float32).tiny
    assert float(np.float32(0.0) + eps_32) > 0.0




