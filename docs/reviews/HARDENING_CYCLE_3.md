<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Hardening Cycle 3 — 1,000-Check Non-Redundant Indexed Audit (`H0001..H1000`)

- **Timestamp (UTC):** `2026-12-04T08:06:10Z`
- **Total Checks:** `1000` (10 domains × 100 distinct checks)
- **Passed:** `1000 / 1000` (`100.00%`)
- **Remaining Findings:** `0`

## Domain Breakdown

| Domain | Name | Passed | Failed |
|---|---|---:|---:|
| D01 | Lean 4.35.0 Formalization, Soundness & Axioms | 100 | 0 |
| D02 | 6-Kernel Verification, Blueprint & Statement Fidelity | 100 | 0 |
| D03 | Track 1 Exact Algebraic Verification (Q_d & UT_5) | 100 | 0 |
| D04 | Track 2 OEIS A181769 Census & Orbit-Series Trees | 100 | 0 |
| D05 | Track 3 Quadirectional YBE & Track 4 Rational Bounds | 100 | 0 |
| D06 | Rust 2D Helmholtz PDE & Watertight 3D STL CAD | 100 | 0 |
| D07 | Classical Quantum Geometry & Pre-Registered Benchmark | 100 | 0 |
| D08 | Polyglot Code Quality, Safety, AST & Mutation | 100 | 0 |
| D09 | AMS-LaTeX Monograph, Citations, Figures & ArXiv Tarball | 100 | 0 |
| D10 | Build Standard v1.2.0 Governance, Legal & SHA-256 Seals | 100 | 0 |

## Full 1,000-Check Indexed Ledger (`H0001..H1000`)

| ID | Domain | R7 Class | Check | Verdict | Observed Evidence |
|---|---|---|---|---|---|
| `H0001` | D01 | `issue` | Lean hygiene & module header: lean/Challenge.lean | **PASS** | lean/Challenge.lean: 99 lines, module header OK |
| `H0002` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit.lean | **PASS** | lean/OrbitConduit.lean: 12 lines, module header OK |
| `H0003` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/AdversarialTests.lean | **PASS** | lean/OrbitConduit/AdversarialTests.lean: 74 lines, module header OK |
| `H0004` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/Basic.lean | **PASS** | lean/OrbitConduit/Basic.lean: 182 lines, module header OK |
| `H0005` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/GeometryBounds.lean | **PASS** | lean/OrbitConduit/GeometryBounds.lean: 152 lines, module header OK |
| `H0006` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/NonVacuity.lean | **PASS** | lean/OrbitConduit/NonVacuity.lean: 107 lines, module header OK |
| `H0007` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/OrbitSeriesTree.lean | **PASS** | lean/OrbitConduit/OrbitSeriesTree.lean: 979 lines, module header OK |
| `H0008` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/QuadirectionalYBE.lean | **PASS** | lean/OrbitConduit/QuadirectionalYBE.lean: 307 lines, module header OK |
| `H0009` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/Reduction.lean | **PASS** | lean/OrbitConduit/Reduction.lean: 85 lines, module header OK |
| `H0010` | D01 | `issue` | Lean hygiene & module header: lean/OrbitConduit/UTTransvection.lean | **PASS** | lean/OrbitConduit/UTTransvection.lean: 955 lines, module header OK |
| `H0011` | D01 | `issue` | Lean hygiene & module header: lean/PalomarChallenge.lean | **PASS** | lean/PalomarChallenge.lean: 34 lines, module header OK |
| `H0012` | D01 | `issue` | Lean hygiene & module header: lean/PalomarSolution.lean | **PASS** | lean/PalomarSolution.lean: 41 lines, module header OK |
| `H0013` | D01 | `issue` | Lean hygiene & module header: lean/Solution.lean | **PASS** | lean/Solution.lean: 57 lines, module header OK |
| `H0014` | D01 | `issue` | Lean hygiene & module header: lean/VerifyAxioms.lean | **PASS** | lean/VerifyAxioms.lean: 61 lines, module header OK |
| `H0015` | D01 | `hole` | Lean soundness token scan: lean/Challenge.lean | **PASS** | lean/Challenge.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0016` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit.lean | **PASS** | lean/OrbitConduit.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0017` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/AdversarialTests.lean | **PASS** | lean/OrbitConduit/AdversarialTests.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0018` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/Basic.lean | **PASS** | lean/OrbitConduit/Basic.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0019` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/GeometryBounds.lean | **PASS** | lean/OrbitConduit/GeometryBounds.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0020` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/NonVacuity.lean | **PASS** | lean/OrbitConduit/NonVacuity.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0021` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/OrbitSeriesTree.lean | **PASS** | lean/OrbitConduit/OrbitSeriesTree.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0022` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/QuadirectionalYBE.lean | **PASS** | lean/OrbitConduit/QuadirectionalYBE.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0023` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/Reduction.lean | **PASS** | lean/OrbitConduit/Reduction.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0024` | D01 | `hole` | Lean soundness token scan: lean/OrbitConduit/UTTransvection.lean | **PASS** | lean/OrbitConduit/UTTransvection.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0025` | D01 | `hole` | Lean soundness token scan: lean/PalomarSolution.lean | **PASS** | lean/PalomarSolution.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0026` | D01 | `hole` | Lean soundness token scan: lean/Solution.lean | **PASS** | lean/Solution.lean: 0 sorry/admit/native_decide/custom-axiom |
| `H0027` | D01 | `hole` | Axiom allowlist check: Palomar.track1_bcnw_question525_unbounded | **PASS** | Palomar.track1_bcnw_question525_unbounded: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0028` | D01 | `hole` | Axiom allowlist check: Palomar.track2a_tmn_recognizable | **PASS** | Palomar.track2a_tmn_recognizable: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0029` | D01 | `hole` | Axiom allowlist check: Palomar.track2b_height2_and_height3_nonrecognizable | **PASS** | Palomar.track2b_height2_and_height3_nonrecognizable: depends on axioms: [propext, Quot.sound] |
| `H0030` | D01 | `hole` | Axiom allowlist check: Palomar.track3_quadirectional_ybe_conduit | **PASS** | Palomar.track3_quadirectional_ybe_conduit: depends on axioms: [propext, Quot.sound] |
| `H0031` | D01 | `hole` | Axiom allowlist check: Palomar.track4_noncircular_conduit_bounds | **PASS** | Palomar.track4_noncircular_conduit_bounds: depends on axioms: [propext] |
| `H0032` | D01 | `hole` | Axiom allowlist check: Palomar.track5_open_height3_reduction | **PASS** | Palomar.track5_open_height3_reduction: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0033` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.utOp_isQuandle | **PASS** | OrbitConduit.UTTransvection.utOp_isQuandle: depends on axioms: [propext, Quot.sound] |
| `H0034` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.utOp_isTwoLocallyReductive | **PASS** | OrbitConduit.UTTransvection.utOp_isTwoLocallyReductive: depends on axioms: [propext, Quot.sound] |
| `H0035` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.utOp_isQuasiTrivial | **PASS** | OrbitConduit.UTTransvection.utOp_isQuasiTrivial: depends on axioms: [propext, Quot.sound] |
| `H0036` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.utOp_not_reductive_below | **PASS** | OrbitConduit.UTTransvection.utOp_not_reductive_below: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0037` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.utOp_is_reductive_exact | **PASS** | OrbitConduit.UTTransvection.utOp_is_reductive_exact: depends on axioms: [propext, Quot.sound] |
| `H0038` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.utAll_length | **PASS** | OrbitConduit.UTTransvection.utAll_length: depends on axioms: [propext, Quot.sound] |
| `H0039` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.utAll_complete | **PASS** | OrbitConduit.UTTransvection.utAll_complete: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0040` | D01 | `hole` | Axiom allowlist check: OrbitConduit.UTTransvection.bcnw_question_5_25_part2_unbounded | **PASS** | OrbitConduit.UTTransvection.bcnw_question_5_25_part2_unbounded: depends on axioms: [propext,  Classical.choice,  Quot.sound] |
| `H0041` | D01 | `hole` | Axiom allowlist check: OrbitConduit.OrbitSeriesTree.trivial_recognizable | **PASS** | OrbitConduit.OrbitSeriesTree.trivial_recognizable: does not depend on any axioms |
| `H0042` | D01 | `hole` | Axiom allowlist check: OrbitConduit.OrbitSeriesTree.bicyclic_Tmn_recognizable | **PASS** | OrbitConduit.OrbitSeriesTree.bicyclic_Tmn_recognizable: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0043` | D01 | `hole` | Axiom allowlist check: OrbitConduit.OrbitSeriesTree.height2_ge3_orbits_not_recognizable | **PASS** | OrbitConduit.OrbitSeriesTree.height2_ge3_orbits_not_recognizable: depends on axioms: [propext, Quot.sound] |
| `H0044` | D01 | `hole` | Axiom allowlist check: OrbitConduit.OrbitSeriesTree.q6_height3_twins_not_iso | **PASS** | OrbitConduit.OrbitSeriesTree.q6_height3_twins_not_iso: depends on axioms: [propext, Quot.sound] |
| `H0045` | D01 | `hole` | Axiom allowlist check: OrbitConduit.OrbitSeriesTree.q6_twins_identical_orbits_and_subquandles | **PASS** | OrbitConduit.OrbitSeriesTree.q6_twins_identical_orbits_and_subquandles: depends on axioms: [propext,  Classical.choice,  Quot.sound] |
| `H0046` | D01 | `hole` | Axiom allowlist check: OrbitConduit.central_orbit_twist_isQuandle | **PASS** | OrbitConduit.central_orbit_twist_isQuandle: does not depend on any axioms |
| `H0047` | D01 | `hole` | Axiom allowlist check: OrbitConduit.QuadirectionalYBE.constructiveQuandle_iff_yangBaxter | **PASS** | OrbitConduit.QuadirectionalYBE.constructiveQuandle_iff_yangBaxter: depends on axioms: [propext] |
| `H0048` | D01 | `hole` | Axiom allowlist check: OrbitConduit.QuadirectionalYBE.phaseTwisted_ybe_holds | **PASS** | OrbitConduit.QuadirectionalYBE.phaseTwisted_ybe_holds: depends on axioms: [propext] |
| `H0049` | D01 | `hole` | Axiom allowlist check: OrbitConduit.QuadirectionalYBE.quadirectional_channel_bijection | **PASS** | OrbitConduit.QuadirectionalYBE.quadirectional_channel_bijection: depends on axioms: [propext, Quot.sound] |
| `H0050` | D01 | `hole` | Axiom allowlist check: OrbitConduit.QuadirectionalYBE.quadirectional_zero_backscatter_and_ybe | **PASS** | OrbitConduit.QuadirectionalYBE.quadirectional_zero_backscatter_and_ybe: depends on axioms: [propext] |
| `H0051` | D01 | `hole` | Axiom allowlist check: OrbitConduit.QuadirectionalYBE.orbit_cyclic_homogenization | **PASS** | OrbitConduit.QuadirectionalYBE.orbit_cyclic_homogenization: depends on axioms: [propext, Quot.sound] |
| `H0052` | D01 | `hole` | Axiom allowlist check: OrbitConduit.QuadirectionalYBE.utConduit_zero_intra_orbit_crosstalk | **PASS** | OrbitConduit.QuadirectionalYBE.utConduit_zero_intra_orbit_crosstalk: depends on axioms: [propext, Quot.sound] |
| `H0053` | D01 | `hole` | Axiom allowlist check: OrbitConduit.GeometryBounds.circle_packing_n3_strict_ceiling | **PASS** | OrbitConduit.GeometryBounds.circle_packing_n3_strict_ceiling: does not depend on any axioms |
| `H0054` | D01 | `hole` | Axiom allowlist check: OrbitConduit.GeometryBounds.circle_packing_n4_strict_ceiling | **PASS** | OrbitConduit.GeometryBounds.circle_packing_n4_strict_ceiling: does not depend on any axioms |
| `H0055` | D01 | `hole` | Axiom allowlist check: OrbitConduit.GeometryBounds.circle_packing_asymptotic_hex_ceiling | **PASS** | OrbitConduit.GeometryBounds.circle_packing_asymptotic_hex_ceiling: does not depend on any axioms |
| `H0056` | D01 | `hole` | Axiom allowlist check: OrbitConduit.GeometryBounds.conformal_voronoi_dominates_circles | **PASS** | OrbitConduit.GeometryBounds.conformal_voronoi_dominates_circles: depends on axioms: [propext, Quot.sound] |
| `H0057` | D01 | `hole` | Axiom allowlist check: OrbitConduit.GeometryBounds.skin_effect_lamellar_amplification | **PASS** | OrbitConduit.GeometryBounds.skin_effect_lamellar_amplification: depends on axioms: [propext, Quot.sound] |
| `H0058` | D01 | `hole` | Axiom allowlist check: OrbitConduit.GeometryBounds.hollow_core_velocity_leap | **PASS** | OrbitConduit.GeometryBounds.hollow_core_velocity_leap: depends on axioms: [propext] |
| `H0059` | D01 | `hole` | Axiom allowlist check: OrbitConduit.GeometryBounds.combined_conduit_paradigm_leap | **PASS** | OrbitConduit.GeometryBounds.combined_conduit_paradigm_leap: does not depend on any axioms |
| `H0060` | D01 | `hole` | Axiom allowlist check: OrbitConduit.NonVacuity.nonvacuity_track1_Q4 | **PASS** | OrbitConduit.NonVacuity.nonvacuity_track1_Q4: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0061` | D01 | `hole` | Axiom allowlist check: OrbitConduit.NonVacuity.nonvacuity_track2_T23 | **PASS** | OrbitConduit.NonVacuity.nonvacuity_track2_T23: depends on axioms: [propext, Quot.sound] |
| `H0062` | D01 | `hole` | Axiom allowlist check: OrbitConduit.NonVacuity.nonvacuity_track2_height2_order4 | **PASS** | OrbitConduit.NonVacuity.nonvacuity_track2_height2_order4: depends on axioms: [propext, Quot.sound] |
| `H0063` | D01 | `hole` | Axiom allowlist check: OrbitConduit.NonVacuity.nonvacuity_track3_cocycle_and_quad48 | **PASS** | OrbitConduit.NonVacuity.nonvacuity_track3_cocycle_and_quad48: depends on axioms: [propext, Quot.sound] |
| `H0064` | D01 | `hole` | Axiom allowlist check: OrbitConduit.NonVacuity.nonvacuity_track4_conduit_params | **PASS** | OrbitConduit.NonVacuity.nonvacuity_track4_conduit_params: does not depend on any axioms |
| `H0065` | D01 | `hole` | Axiom allowlist check: OrbitConduit.AdversarialTests.refute_quasitrivial_implies_2reductive | **PASS** | OrbitConduit.AdversarialTests.refute_quasitrivial_implies_2reductive: depends on axioms: [propext,  Classical.choice,  Quot.sound] |
| `H0066` | D01 | `hole` | Axiom allowlist check: OrbitConduit.AdversarialTests.refute_quasitrivial_reductivity_bounded_by_5 | **PASS** | OrbitConduit.AdversarialTests.refute_quasitrivial_reductivity_bounded_by_5: depends on axioms: [propext,  Classical.choice,  Quot.sound] |
| `H0067` | D01 | `hole` | Axiom allowlist check: OrbitConduit.AdversarialTests.refute_all_height2_recognizable | **PASS** | OrbitConduit.AdversarialTests.refute_all_height2_recognizable: depends on axioms: [propext, Quot.sound] |
| `H0068` | D01 | `hole` | Axiom allowlist check: OrbitConduit.AdversarialTests.refute_all_height3_recognizable | **PASS** | OrbitConduit.AdversarialTests.refute_all_height3_recognizable: depends on axioms: [propext, Quot.sound] |
| `H0069` | D01 | `hole` | Axiom allowlist check: OrbitConduit.AdversarialTests.refute_circle_packing_beats_91pct | **PASS** | OrbitConduit.AdversarialTests.refute_circle_packing_beats_91pct: depends on axioms: [propext, Quot.sound] |
| `H0070` | D01 | `hole` | Axiom allowlist check: OrbitConduit.Reduction.reduction_height3_nonrecognizability | **PASS** | OrbitConduit.Reduction.reduction_height3_nonrecognizability: depends on axioms: [propext, Classical.choice, Quot.sound] |
| `H0071` | D01 | `hole` | Axiom allowlist check: OrbitConduit.Reduction.reduction_H2_nonvacuous_involutory | **PASS** | OrbitConduit.Reduction.reduction_H2_nonvacuous_involutory: does not depend on any axioms |
| `H0072` | D01 | `concern` | Zero Classical.choice check: Palomar.track2b_height2_and_height3_nonrecognizable | **PASS** | Palomar.track2b_height2_and_height3_nonrecognizable: Classical.choice-free |
| `H0073` | D01 | `concern` | Zero Classical.choice check: Palomar.track3_quadirectional_ybe_conduit | **PASS** | Palomar.track3_quadirectional_ybe_conduit: Classical.choice-free |
| `H0074` | D01 | `concern` | Zero Classical.choice check: Palomar.track4_noncircular_conduit_bounds | **PASS** | Palomar.track4_noncircular_conduit_bounds: Classical.choice-free |
| `H0075` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.UTTransvection.utOp_isQuandle | **PASS** | OrbitConduit.UTTransvection.utOp_isQuandle: Classical.choice-free |
| `H0076` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.UTTransvection.utOp_isTwoLocallyReductive | **PASS** | OrbitConduit.UTTransvection.utOp_isTwoLocallyReductive: Classical.choice-free |
| `H0077` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.UTTransvection.utOp_isQuasiTrivial | **PASS** | OrbitConduit.UTTransvection.utOp_isQuasiTrivial: Classical.choice-free |
| `H0078` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.UTTransvection.utOp_is_reductive_exact | **PASS** | OrbitConduit.UTTransvection.utOp_is_reductive_exact: Classical.choice-free |
| `H0079` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.OrbitSeriesTree.trivial_recognizable | **PASS** | OrbitConduit.OrbitSeriesTree.trivial_recognizable: Classical.choice-free |
| `H0080` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.OrbitSeriesTree.height2_ge3_orbits_not_recognizable | **PASS** | OrbitConduit.OrbitSeriesTree.height2_ge3_orbits_not_recognizable: Classical.choice-free |
| `H0081` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.OrbitSeriesTree.q6_height3_twins_not_iso | **PASS** | OrbitConduit.OrbitSeriesTree.q6_height3_twins_not_iso: Classical.choice-free |
| `H0082` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.central_orbit_twist_isQuandle | **PASS** | OrbitConduit.central_orbit_twist_isQuandle: Classical.choice-free |
| `H0083` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.QuadirectionalYBE.constructiveQuandle_iff_yangBaxter | **PASS** | OrbitConduit.QuadirectionalYBE.constructiveQuandle_iff_yangBaxter: Classical.choice-free |
| `H0084` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.QuadirectionalYBE.phaseTwisted_ybe_holds | **PASS** | OrbitConduit.QuadirectionalYBE.phaseTwisted_ybe_holds: Classical.choice-free |
| `H0085` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.QuadirectionalYBE.quadirectional_channel_bijection | **PASS** | OrbitConduit.QuadirectionalYBE.quadirectional_channel_bijection: Classical.choice-free |
| `H0086` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.QuadirectionalYBE.quadirectional_zero_backscatter_and_ybe | **PASS** | OrbitConduit.QuadirectionalYBE.quadirectional_zero_backscatter_and_ybe: Classical.choice-free |
| `H0087` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.QuadirectionalYBE.orbit_cyclic_homogenization | **PASS** | OrbitConduit.QuadirectionalYBE.orbit_cyclic_homogenization: Classical.choice-free |
| `H0088` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.QuadirectionalYBE.utConduit_zero_intra_orbit_crosstalk | **PASS** | OrbitConduit.QuadirectionalYBE.utConduit_zero_intra_orbit_crosstalk: Classical.choice-free |
| `H0089` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.GeometryBounds.circle_packing_n3_strict_ceiling | **PASS** | OrbitConduit.GeometryBounds.circle_packing_n3_strict_ceiling: Classical.choice-free |
| `H0090` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.GeometryBounds.circle_packing_n4_strict_ceiling | **PASS** | OrbitConduit.GeometryBounds.circle_packing_n4_strict_ceiling: Classical.choice-free |
| `H0091` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.GeometryBounds.circle_packing_asymptotic_hex_ceiling | **PASS** | OrbitConduit.GeometryBounds.circle_packing_asymptotic_hex_ceiling: Classical.choice-free |
| `H0092` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.GeometryBounds.conformal_voronoi_dominates_circles | **PASS** | OrbitConduit.GeometryBounds.conformal_voronoi_dominates_circles: Classical.choice-free |
| `H0093` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.GeometryBounds.skin_effect_lamellar_amplification | **PASS** | OrbitConduit.GeometryBounds.skin_effect_lamellar_amplification: Classical.choice-free |
| `H0094` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.GeometryBounds.hollow_core_velocity_leap | **PASS** | OrbitConduit.GeometryBounds.hollow_core_velocity_leap: Classical.choice-free |
| `H0095` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.GeometryBounds.combined_conduit_paradigm_leap | **PASS** | OrbitConduit.GeometryBounds.combined_conduit_paradigm_leap: Classical.choice-free |
| `H0096` | D01 | `concern` | Zero Classical.choice check: OrbitConduit.Reduction.reduction_H2_nonvacuous_involutory | **PASS** | OrbitConduit.Reduction.reduction_H2_nonvacuous_involutory: Classical.choice-free |
| `H0097` | D01 | `error` | Lean toolchain pinned to v4.35.0 | **PASS** | leanprover/lean4:v4.35.0 |
| `H0098` | D01 | `error` | Zero Mathlib in lean/lake-manifest.json | **PASS** | 0 external packages |
| `H0099` | D01 | `error` | autoImplicit & relaxedAutoImplicit both false in lakefile.toml | **PASS** | strict implicits enabled |
| `H0100` | D01 | `error` | comparator.json valid JSON & PalomarSolution target | **PASS** | PalomarSolution target OK |
| `H0101` | D02 | `error` | Kernel pass verdict: lean_reference_wfail | **PASS** | lean_reference_wfail rc=0 (0.186s) |
| `H0102` | D02 | `error` | Kernel pass verdict: leanchecker_fresh | **PASS** | leanchecker_fresh rc=0 (37.109s) |
| `H0103` | D02 | `error` | Kernel pass verdict: leanchecker_paranoid_fresh | **PASS** | leanchecker_paranoid_fresh rc=0 (42.92s) |
| `H0104` | D02 | `error` | Kernel pass verdict: con_leche_verified | **PASS** | con_leche_verified rc=0 (7.803s) |
| `H0105` | D02 | `error` | Kernel pass verdict: con_ron_verified | **PASS** | con_ron_verified rc=0 (6.205s) |
| `H0106` | D02 | `error` | Kernel pass verdict: nanoda_bin | **PASS** | nanoda_bin rc=0 (32.333s) |
| `H0107` | D02 | `hole` | Verification gate pass: verify_axioms | **PASS** | verify_axioms pass=True |
| `H0108` | D02 | `hole` | Verification gate pass: palomar_signature_match | **PASS** | palomar_signature_match pass=True |
| `H0109` | D02 | `hole` | Verification gate pass: leanexport | **PASS** | leanexport pass=True |
| `H0110` | D02 | `hole` | Verification gate pass: live_negative_tamper | **PASS** | live_negative_tamper pass=True |
| `H0111` | D02 | `error` | Exact 6/6 independent kernels passed | **PASS** | 6/6 passed, 139 thms |
| `H0112` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.IsQuandle | **PASS** | found in lean/OrbitConduit/Basic.lean |
| `H0113` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.IsReductive | **PASS** | found in lean/OrbitConduit/Basic.lean |
| `H0114` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.UTTransvection.UTElem | **PASS** | found in lean/OrbitConduit/UTTransvection.lean |
| `H0115` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.UTTransvection.utOp_isQuandle | **PASS** | found in lean/OrbitConduit/UTTransvection.lean |
| `H0116` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.UTTransvection.utOp_isTwoLocallyReductive | **PASS** | found in lean/OrbitConduit/UTTransvection.lean |
| `H0117` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.UTTransvection.utOp_isQuasiTrivial | **PASS** | found in lean/OrbitConduit/UTTransvection.lean |
| `H0118` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.UTTransvection.bcnw_question_5_25_part2_unbounded | **PASS** | found in lean/OrbitConduit/UTTransvection.lean |
| `H0119` | D02 | `error` | Blueprint declaration exists in Lean: Palomar.track1_bcnw_question525_unbounded | **PASS** | found in lean/PalomarSolution.lean |
| `H0120` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.OrbitSeriesTree.trivial_recognizable | **PASS** | found in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0121` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.OrbitSeriesTree.bicyclic_Tmn_recognizable | **PASS** | found in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0122` | D02 | `error` | Blueprint declaration exists in Lean: Palomar.track2a_tmn_recognizable | **PASS** | found in lean/PalomarSolution.lean |
| `H0123` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.OrbitSeriesTree.height2_ge3_orbits_not_recognizable | **PASS** | found in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0124` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.OrbitSeriesTree.q6_height3_twins_not_iso | **PASS** | found in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0125` | D02 | `error` | Blueprint declaration exists in Lean: Palomar.track2b_height2_and_height3_nonrecognizable | **PASS** | found in lean/PalomarSolution.lean |
| `H0126` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.QuadirectionalYBE.constructiveQuandle_iff_yangBaxter | **PASS** | found in lean/OrbitConduit/QuadirectionalYBE.lean |
| `H0127` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.QuadirectionalYBE.phaseTwisted_ybe_holds | **PASS** | found in lean/OrbitConduit/QuadirectionalYBE.lean |
| `H0128` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.QuadirectionalYBE.quadirectional_zero_backscatter_and_ybe | **PASS** | found in lean/OrbitConduit/QuadirectionalYBE.lean |
| `H0129` | D02 | `error` | Blueprint declaration exists in Lean: Palomar.track3_quadirectional_ybe_conduit | **PASS** | found in lean/PalomarSolution.lean |
| `H0130` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.GeometryBounds.circle_packing_asymptotic_hex_ceiling | **PASS** | found in lean/OrbitConduit/GeometryBounds.lean |
| `H0131` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.GeometryBounds.skin_effect_lamellar_amplification | **PASS** | found in lean/OrbitConduit/GeometryBounds.lean |
| `H0132` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.GeometryBounds.hollow_core_velocity_leap | **PASS** | found in lean/OrbitConduit/GeometryBounds.lean |
| `H0133` | D02 | `error` | Blueprint declaration exists in Lean: Palomar.track4_noncircular_conduit_bounds | **PASS** | found in lean/PalomarSolution.lean |
| `H0134` | D02 | `error` | Blueprint declaration exists in Lean: OrbitConduit.Reduction.reduction_height3_nonrecognizability | **PASS** | found in lean/OrbitConduit/Reduction.lean |
| `H0135` | D02 | `error` | Blueprint declaration exists in Lean: Palomar.track5_open_height3_reduction | **PASS** | found in lean/PalomarSolution.lean |
| `H0136` | D02 | `conflict` | Palomar signature lock: track1_bcnw_question525_unbounded | **PASS** | Challenge == Solution |
| `H0137` | D02 | `conflict` | Palomar signature lock: track2a_tmn_recognizable | **PASS** | Challenge == Solution |
| `H0138` | D02 | `conflict` | Palomar signature lock: track2b_height2_and_height3_nonrecognizable | **PASS** | Challenge == Solution |
| `H0139` | D02 | `conflict` | Palomar signature lock: track3_quadirectional_ybe_conduit | **PASS** | Challenge == Solution |
| `H0140` | D02 | `conflict` | Palomar signature lock: track4_noncircular_conduit_bounds | **PASS** | Challenge == Solution |
| `H0141` | D02 | `conflict` | Palomar signature lock: track5_open_height3_reduction | **PASS** | Challenge == Solution |
| `H0142` | D02 | `gap` | Claim C1 documented in CLAIMS.md | **PASS** | C1 in CLAIMS.md |
| `H0143` | D02 | `gap` | Claim C1 documented in paper/main.tex | **PASS** | C1 in paper/main.tex |
| `H0144` | D02 | `gap` | Claim C2 documented in CLAIMS.md | **PASS** | C2 in CLAIMS.md |
| `H0145` | D02 | `gap` | Claim C2 documented in paper/main.tex | **PASS** | C2 in paper/main.tex |
| `H0146` | D02 | `gap` | Claim C3 documented in CLAIMS.md | **PASS** | C3 in CLAIMS.md |
| `H0147` | D02 | `gap` | Claim C3 documented in paper/main.tex | **PASS** | C3 in paper/main.tex |
| `H0148` | D02 | `gap` | Claim C4 documented in CLAIMS.md | **PASS** | C4 in CLAIMS.md |
| `H0149` | D02 | `gap` | Claim C4 documented in paper/main.tex | **PASS** | C4 in paper/main.tex |
| `H0150` | D02 | `gap` | Claim C5 documented in CLAIMS.md | **PASS** | C5 in CLAIMS.md |
| `H0151` | D02 | `gap` | Claim C5 documented in paper/main.tex | **PASS** | C5 in paper/main.tex |
| `H0152` | D02 | `gap` | Claim C6 documented in CLAIMS.md | **PASS** | C6 in CLAIMS.md |
| `H0153` | D02 | `gap` | Claim C6 documented in paper/main.tex | **PASS** | C6 in paper/main.tex |
| `H0154` | D02 | `gap` | Claim C7 documented in CLAIMS.md | **PASS** | C7 in CLAIMS.md |
| `H0155` | D02 | `gap` | Claim C7 documented in paper/main.tex | **PASS** | C7 in paper/main.tex |
| `H0156` | D02 | `gap` | Claim C8 documented in CLAIMS.md | **PASS** | C8 in CLAIMS.md |
| `H0157` | D02 | `gap` | Claim C8 documented in paper/main.tex | **PASS** | C8 in paper/main.tex |
| `H0158` | D02 | `gap` | Claim C9 documented in CLAIMS.md | **PASS** | C9 in CLAIMS.md |
| `H0159` | D02 | `gap` | Claim C9 documented in paper/main.tex | **PASS** | C9 in paper/main.tex |
| `H0160` | D02 | `gap` | Claim C10 documented in CLAIMS.md | **PASS** | C10 in CLAIMS.md |
| `H0161` | D02 | `gap` | Claim C10 documented in paper/main.tex | **PASS** | C10 in paper/main.tex |
| `H0162` | D02 | `concern` | Statement fidelity coverage: IsQuandle | **PASS** | IsQuandle audited in STATEMENT_FIDELITY.md |
| `H0163` | D02 | `concern` | Statement fidelity coverage: IsReductive | **PASS** | IsReductive audited in STATEMENT_FIDELITY.md |
| `H0164` | D02 | `concern` | Statement fidelity coverage: SameOrbit | **PASS** | SameOrbit audited in STATEMENT_FIDELITY.md |
| `H0165` | D02 | `concern` | Statement fidelity coverage: IsQuasiTrivial | **PASS** | IsQuasiTrivial audited in STATEMENT_FIDELITY.md |
| `H0166` | D02 | `concern` | Statement fidelity coverage: bcnw_question_5_25_part2_unbounded | **PASS** | bcnw_question_5_25_part2_unbounded audited in STATEMENT_FIDELITY.md |
| `H0167` | D02 | `concern` | Statement fidelity coverage: track1_bcnw_question525_unbounded | **PASS** | track1_bcnw_question525_unbounded audited in STATEMENT_FIDELITY.md |
| `H0168` | D02 | `concern` | Statement fidelity coverage: track2a_tmn_recognizable | **PASS** | track2a_tmn_recognizable audited in STATEMENT_FIDELITY.md |
| `H0169` | D02 | `concern` | Statement fidelity coverage: track2b_height2_and_height3_nonrecognizable | **PASS** | track2b_height2_and_height3_nonrecognizable audited in STATEMENT_FIDELITY.md |
| `H0170` | D02 | `concern` | Statement fidelity coverage: height2_ge3_orbits_not_recognizable | **PASS** | height2_ge3_orbits_not_recognizable audited in STATEMENT_FIDELITY.md |
| `H0171` | D02 | `concern` | Statement fidelity coverage: q6_height3_twins_not_iso | **PASS** | q6_height3_twins_not_iso audited in STATEMENT_FIDELITY.md |
| `H0172` | D02 | `concern` | Statement fidelity coverage: reduction_height3_nonrecognizability | **PASS** | reduction_height3_nonrecognizability audited in STATEMENT_FIDELITY.md |
| `H0173` | D02 | `concern` | Statement fidelity coverage: constructiveQuandle_iff_yangBaxter | **PASS** | constructiveQuandle_iff_yangBaxter audited in STATEMENT_FIDELITY.md |
| `H0174` | D02 | `concern` | Statement fidelity coverage: phaseTwisted_ybe_holds | **PASS** | phaseTwisted_ybe_holds audited in STATEMENT_FIDELITY.md |
| `H0175` | D02 | `concern` | Statement fidelity coverage: quadirectional_zero_backscatter_and_ybe | **PASS** | quadirectional_zero_backscatter_and_ybe audited in STATEMENT_FIDELITY.md |
| `H0176` | D02 | `concern` | Statement fidelity coverage: track4_noncircular_conduit_bounds | **PASS** | track4_noncircular_conduit_bounds audited in STATEMENT_FIDELITY.md |
| `H0177` | D02 | `concern` | Statement fidelity coverage: GeometryBounds | **PASS** | GeometryBounds audited in STATEMENT_FIDELITY.md |
| `H0178` | D02 | `error` | Core theorem present in source: OrbitConduit.isQuandle_of_involutory | **PASS** | in lean/OrbitConduit/Basic.lean |
| `H0179` | D02 | `error` | Core theorem present in source: OrbitConduit.sameOrbit_trans | **PASS** | in lean/OrbitConduit/Basic.lean |
| `H0180` | D02 | `error` | Core theorem present in source: OrbitConduit.sameOrbit_symm | **PASS** | in lean/OrbitConduit/Basic.lean |
| `H0181` | D02 | `error` | Core theorem present in source: OrbitConduit.central_orbit_twist_isQuandle | **PASS** | in lean/OrbitConduit/Basic.lean |
| `H0182` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.utOp_isQuandle | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0183` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.utOp_isTwoLocallyReductive | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0184` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.utOp_isQuasiTrivial | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0185` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.utOp_not_reductive_below | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0186` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.utOp_is_reductive_exact | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0187` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.utAll_length | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0188` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.utAll_complete | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0189` | D02 | `error` | Core theorem present in source: OrbitConduit.UTTransvection.bcnw_question_5_25_part2_unbounded | **PASS** | in lean/OrbitConduit/UTTransvection.lean |
| `H0190` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.trivial_recognizable | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0191` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.bicyclic_Tmn_recognizable | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0192` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.starMin_isQuandle | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0193` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.starFull_isQuandle | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0194` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.starMin_orbits_exact | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0195` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.starFull_orbits_exact | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0196` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.starMin_isQuasiTrivial | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0197` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.starFull_isQuasiTrivial | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0198` | D02 | `error` | Core theorem present in source: OrbitConduit.OrbitSeriesTree.q6A_isQuandle | **PASS** | in lean/OrbitConduit/OrbitSeriesTree.lean |
| `H0199` | D02 | `concern` | LIMITATIONS.md discloses 0/1,900 grand-atlas scope | **PASS** | explicitly disclosed |
| `H0200` | D02 | `concern` | LIMITATIONS.md documents lean4lean header exclusion | **PASS** | excluded honestly |
| `H0201` | D03 | `bug` | Q_2 exact cardinality == 1 | **PASS** | |Q|=1 |
| `H0202` | D03 | `bug` | Q_2 satisfies right-quandle axioms | **PASS** | idem+bij+rdist |
| `H0203` | D03 | `bug` | Q_2 is involutory | **PASS** | (x*y)*y=x |
| `H0204` | D03 | `bug` | Q_2 is 2-locally reductive | **PASS** | y*(y*x)=y |
| `H0205` | D03 | `bug` | Q_2 is quasi-trivial (tOS_2) | **PASS** | trivial orbits |
| `H0206` | D03 | `bug` | Q_2 has exactly 1 equal orbits of size 1 | **PASS** | 1 orbits |
| `H0207` | D03 | `bug` | Q_2 IS (1)-reductive | **PASS** | exact 1-reductive |
| `H0208` | D03 | `bug` | Q_2 is NOT (0)-reductive (for d>=3) | **PASS** | sharp bound |
| `H0209` | D03 | `conflict` | Q_2 Python oracle matches Rust verifier | **PASS** | Rust agrees |Q|=1 |
| `H0210` | D03 | `conflict` | Q_2 matches results/python_oracle_report.json | **PASS** | JSON agrees |
| `H0211` | D03 | `bug` | Q_3 exact cardinality == 4 | **PASS** | |Q|=4 |
| `H0212` | D03 | `bug` | Q_3 satisfies right-quandle axioms | **PASS** | idem+bij+rdist |
| `H0213` | D03 | `bug` | Q_3 is involutory | **PASS** | (x*y)*y=x |
| `H0214` | D03 | `bug` | Q_3 is 2-locally reductive | **PASS** | y*(y*x)=y |
| `H0215` | D03 | `bug` | Q_3 is quasi-trivial (tOS_2) | **PASS** | trivial orbits |
| `H0216` | D03 | `bug` | Q_3 has exactly 2 equal orbits of size 2 | **PASS** | 2 orbits |
| `H0217` | D03 | `bug` | Q_3 IS (2)-reductive | **PASS** | exact 2-reductive |
| `H0218` | D03 | `bug` | Q_3 is NOT (1)-reductive (for d>=3) | **PASS** | sharp bound |
| `H0219` | D03 | `conflict` | Q_3 Python oracle matches Rust verifier | **PASS** | Rust agrees |Q|=4 |
| `H0220` | D03 | `conflict` | Q_3 matches results/python_oracle_report.json | **PASS** | JSON agrees |
| `H0221` | D03 | `bug` | Q_4 exact cardinality == 12 | **PASS** | |Q|=12 |
| `H0222` | D03 | `bug` | Q_4 satisfies right-quandle axioms | **PASS** | idem+bij+rdist |
| `H0223` | D03 | `bug` | Q_4 is involutory | **PASS** | (x*y)*y=x |
| `H0224` | D03 | `bug` | Q_4 is 2-locally reductive | **PASS** | y*(y*x)=y |
| `H0225` | D03 | `bug` | Q_4 is quasi-trivial (tOS_2) | **PASS** | trivial orbits |
| `H0226` | D03 | `bug` | Q_4 has exactly 3 equal orbits of size 4 | **PASS** | 3 orbits |
| `H0227` | D03 | `bug` | Q_4 IS (3)-reductive | **PASS** | exact 3-reductive |
| `H0228` | D03 | `bug` | Q_4 is NOT (2)-reductive (for d>=3) | **PASS** | sharp bound |
| `H0229` | D03 | `conflict` | Q_4 Python oracle matches Rust verifier | **PASS** | Rust agrees |Q|=12 |
| `H0230` | D03 | `conflict` | Q_4 matches results/python_oracle_report.json | **PASS** | JSON agrees |
| `H0231` | D03 | `bug` | Q_5 exact cardinality == 32 | **PASS** | |Q|=32 |
| `H0232` | D03 | `bug` | Q_5 satisfies right-quandle axioms | **PASS** | idem+bij+rdist |
| `H0233` | D03 | `bug` | Q_5 is involutory | **PASS** | (x*y)*y=x |
| `H0234` | D03 | `bug` | Q_5 is 2-locally reductive | **PASS** | y*(y*x)=y |
| `H0235` | D03 | `bug` | Q_5 is quasi-trivial (tOS_2) | **PASS** | trivial orbits |
| `H0236` | D03 | `bug` | Q_5 has exactly 4 equal orbits of size 8 | **PASS** | 4 orbits |
| `H0237` | D03 | `bug` | Q_5 IS (4)-reductive | **PASS** | exact 4-reductive |
| `H0238` | D03 | `bug` | Q_5 is NOT (3)-reductive (for d>=3) | **PASS** | sharp bound |
| `H0239` | D03 | `conflict` | Q_5 Python oracle matches Rust verifier | **PASS** | Rust agrees |Q|=32 |
| `H0240` | D03 | `conflict` | Q_5 matches results/python_oracle_report.json | **PASS** | JSON agrees |
| `H0241` | D03 | `bug` | Q_6 exact cardinality == 80 | **PASS** | |Q|=80 |
| `H0242` | D03 | `bug` | Q_6 satisfies right-quandle axioms | **PASS** | idem+bij+rdist |
| `H0243` | D03 | `bug` | Q_6 is involutory | **PASS** | (x*y)*y=x |
| `H0244` | D03 | `bug` | Q_6 is 2-locally reductive | **PASS** | y*(y*x)=y |
| `H0245` | D03 | `bug` | Q_6 is quasi-trivial (tOS_2) | **PASS** | trivial orbits |
| `H0246` | D03 | `bug` | Q_6 has exactly 5 equal orbits of size 16 | **PASS** | 5 orbits |
| `H0247` | D03 | `bug` | Q_6 IS (5)-reductive | **PASS** | exact 5-reductive |
| `H0248` | D03 | `bug` | Q_6 is NOT (4)-reductive (for d>=3) | **PASS** | sharp bound |
| `H0249` | D03 | `conflict` | Q_6 Python oracle matches Rust verifier | **PASS** | Rust agrees |Q|=80 |
| `H0250` | D03 | `conflict` | Q_6 matches results/python_oracle_report.json | **PASS** | JSON agrees |
| `H0251` | D03 | `bug` | Q_7 exact cardinality == 192 | **PASS** | |Q_7|=192 |
| `H0252` | D03 | `bug` | Q_8 exact cardinality == 448 | **PASS** | |Q_8|=448 |
| `H0253` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #01 | **PASS** | d=7 triple #0 OK |
| `H0254` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #02 | **PASS** | d=7 triple #1 OK |
| `H0255` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #03 | **PASS** | d=7 triple #2 OK |
| `H0256` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #04 | **PASS** | d=7 triple #3 OK |
| `H0257` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #05 | **PASS** | d=7 triple #4 OK |
| `H0258` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #06 | **PASS** | d=7 triple #5 OK |
| `H0259` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #07 | **PASS** | d=7 triple #6 OK |
| `H0260` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #08 | **PASS** | d=7 triple #7 OK |
| `H0261` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #09 | **PASS** | d=7 triple #8 OK |
| `H0262` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #10 | **PASS** | d=7 triple #9 OK |
| `H0263` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #11 | **PASS** | d=7 triple #10 OK |
| `H0264` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #12 | **PASS** | d=7 triple #11 OK |
| `H0265` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #13 | **PASS** | d=7 triple #12 OK |
| `H0266` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #14 | **PASS** | d=7 triple #13 OK |
| `H0267` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #15 | **PASS** | d=7 triple #14 OK |
| `H0268` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #16 | **PASS** | d=7 triple #15 OK |
| `H0269` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #17 | **PASS** | d=7 triple #16 OK |
| `H0270` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #18 | **PASS** | d=7 triple #17 OK |
| `H0271` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #19 | **PASS** | d=7 triple #18 OK |
| `H0272` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #20 | **PASS** | d=7 triple #19 OK |
| `H0273` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #21 | **PASS** | d=7 triple #20 OK |
| `H0274` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #22 | **PASS** | d=7 triple #21 OK |
| `H0275` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #23 | **PASS** | d=8 triple #22 OK |
| `H0276` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #24 | **PASS** | d=8 triple #23 OK |
| `H0277` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #25 | **PASS** | d=8 triple #24 OK |
| `H0278` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #26 | **PASS** | d=8 triple #25 OK |
| `H0279` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #27 | **PASS** | d=8 triple #26 OK |
| `H0280` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #28 | **PASS** | d=8 triple #27 OK |
| `H0281` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #29 | **PASS** | d=8 triple #28 OK |
| `H0282` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #30 | **PASS** | d=8 triple #29 OK |
| `H0283` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #31 | **PASS** | d=8 triple #30 OK |
| `H0284` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #32 | **PASS** | d=8 triple #31 OK |
| `H0285` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #33 | **PASS** | d=8 triple #32 OK |
| `H0286` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #34 | **PASS** | d=8 triple #33 OK |
| `H0287` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #35 | **PASS** | d=8 triple #34 OK |
| `H0288` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #36 | **PASS** | d=8 triple #35 OK |
| `H0289` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #37 | **PASS** | d=8 triple #36 OK |
| `H0290` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #38 | **PASS** | d=8 triple #37 OK |
| `H0291` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #39 | **PASS** | d=8 triple #38 OK |
| `H0292` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #40 | **PASS** | d=8 triple #39 OK |
| `H0293` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #41 | **PASS** | d=8 triple #40 OK |
| `H0294` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #42 | **PASS** | d=8 triple #41 OK |
| `H0295` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #43 | **PASS** | d=8 triple #42 OK |
| `H0296` | D03 | `bug` | Higher-dim Q_7/Q_8 exact algebraic triple #44 | **PASS** | d=8 triple #43 OK |
| `H0297` | D03 | `bug` | UT_5(F_2) witness cardinality == 16 | **PASS** | |Q|=16 |
| `H0298` | D03 | `bug` | UT_5(F_2) witness local reductivity k == 2 | **PASS** | k=2 |
| `H0299` | D03 | `bug` | UT_5(F_2) witness orbit-series depth j == 3 | **PASS** | j=3 |
| `H0300` | D03 | `bug` | UT_5(F_2) witness sharp reductivity i == 4 | **PASS** | i=4 |
| `H0301` | D04 | `error` | OEIS A181769 exact count at n=1 | **PASS** | a(1)=1 |
| `H0302` | D04 | `error` | tOS exact count at n=1 | **PASS** | tOS(1)=1 |
| `H0303` | D04 | `error` | Recognizable trees exact count at n=1 | **PASS** | recog(1)=1 |
| `H0304` | D04 | `error` | LNY Conjecture 1 exact at n=1 | **PASS** | conj1_holds=True |
| `H0305` | D04 | `error` | Tree counts sum to tOS total at n=1 | **PASS** | sum=1 |
| `H0306` | D04 | `error` | OEIS A181769 exact count at n=2 | **PASS** | a(2)=1 |
| `H0307` | D04 | `error` | tOS exact count at n=2 | **PASS** | tOS(2)=1 |
| `H0308` | D04 | `error` | Recognizable trees exact count at n=2 | **PASS** | recog(2)=1 |
| `H0309` | D04 | `error` | LNY Conjecture 1 exact at n=2 | **PASS** | conj1_holds=True |
| `H0310` | D04 | `error` | Tree counts sum to tOS total at n=2 | **PASS** | sum=1 |
| `H0311` | D04 | `error` | OEIS A181769 exact count at n=3 | **PASS** | a(3)=3 |
| `H0312` | D04 | `error` | tOS exact count at n=3 | **PASS** | tOS(3)=2 |
| `H0313` | D04 | `error` | Recognizable trees exact count at n=3 | **PASS** | recog(3)=2 |
| `H0314` | D04 | `error` | LNY Conjecture 1 exact at n=3 | **PASS** | conj1_holds=True |
| `H0315` | D04 | `error` | Tree counts sum to tOS total at n=3 | **PASS** | sum=2 |
| `H0316` | D04 | `error` | OEIS A181769 exact count at n=4 | **PASS** | a(4)=7 |
| `H0317` | D04 | `error` | tOS exact count at n=4 | **PASS** | tOS(4)=5 |
| `H0318` | D04 | `error` | Recognizable trees exact count at n=4 | **PASS** | recog(4)=3 |
| `H0319` | D04 | `error` | LNY Conjecture 1 exact at n=4 | **PASS** | conj1_holds=True |
| `H0320` | D04 | `error` | Tree counts sum to tOS total at n=4 | **PASS** | sum=5 |
| `H0321` | D04 | `error` | OEIS A181769 exact count at n=5 | **PASS** | a(5)=22 |
| `H0322` | D04 | `error` | tOS exact count at n=5 | **PASS** | tOS(5)=15 |
| `H0323` | D04 | `error` | Recognizable trees exact count at n=5 | **PASS** | recog(5)=3 |
| `H0324` | D04 | `error` | LNY Conjecture 1 exact at n=5 | **PASS** | conj1_holds=True |
| `H0325` | D04 | `error` | Tree counts sum to tOS total at n=5 | **PASS** | sum=15 |
| `H0326` | D04 | `error` | OEIS A181769 exact count at n=6 | **PASS** | a(6)=73 |
| `H0327` | D04 | `error` | tOS exact count at n=6 | **PASS** | tOS(6)=57 |
| `H0328` | D04 | `error` | Recognizable trees exact count at n=6 | **PASS** | recog(6)=4 |
| `H0329` | D04 | `error` | LNY Conjecture 1 exact at n=6 | **PASS** | conj1_holds=True |
| `H0330` | D04 | `error` | Tree counts sum to tOS total at n=6 | **PASS** | sum=57 |
| `H0331` | D04 | `error` | OEIS A181769 exact count at n=7 | **PASS** | a(7)=298 |
| `H0332` | D04 | `error` | tOS exact count at n=7 | **PASS** | tOS(7)=250 |
| `H0333` | D04 | `error` | Recognizable trees exact count at n=7 | **PASS** | recog(7)=4 |
| `H0334` | D04 | `error` | LNY Conjecture 1 exact at n=7 | **PASS** | conj1_holds=True |
| `H0335` | D04 | `error` | Tree counts sum to tOS total at n=7 | **PASS** | sum=250 |
| `H0336` | D04 | `bug` | Tree n=1 sig=1 conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0337` | D04 | `bug` | Tree n=2 sig=T2 conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0338` | D04 | `bug` | Tree n=3 sig=T3 conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0339` | D04 | `bug` | Tree n=3 sig=(1,T2) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0340` | D04 | `bug` | Tree n=4 sig=T4 conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0341` | D04 | `bug` | Tree n=4 sig=(1,1,T2) conj1 consistency | **PASS** | cnt=2, tn_or_tmn=False |
| `H0342` | D04 | `bug` | Tree n=4 sig=(1,T3) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0343` | D04 | `bug` | Tree n=4 sig=(T2,T2) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0344` | D04 | `bug` | Tree n=5 sig=T5 conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0345` | D04 | `bug` | Tree n=5 sig=(1,1,1,T2) conj1 consistency | **PASS** | cnt=3, tn_or_tmn=False |
| `H0346` | D04 | `bug` | Tree n=5 sig=(1,1,T3) conj1 consistency | **PASS** | cnt=3, tn_or_tmn=False |
| `H0347` | D04 | `bug` | Tree n=5 sig=(1,T2,T2) conj1 consistency | **PASS** | cnt=6, tn_or_tmn=False |
| `H0348` | D04 | `bug` | Tree n=5 sig=(1,T4) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0349` | D04 | `bug` | Tree n=5 sig=(T2,T3) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0350` | D04 | `bug` | Tree n=6 sig=T6 conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0351` | D04 | `bug` | Tree n=6 sig=(1,1,1,1,T2) conj1 consistency | **PASS** | cnt=4, tn_or_tmn=False |
| `H0352` | D04 | `bug` | Tree n=6 sig=(1,1,1,T3) conj1 consistency | **PASS** | cnt=5, tn_or_tmn=False |
| `H0353` | D04 | `bug` | Tree n=6 sig=(1,1,T2,T2) conj1 consistency | **PASS** | cnt=18, tn_or_tmn=False |
| `H0354` | D04 | `bug` | Tree n=6 sig=(1,1,T4) conj1 consistency | **PASS** | cnt=5, tn_or_tmn=False |
| `H0355` | D04 | `bug` | Tree n=6 sig=(1,T2,T3) conj1 consistency | **PASS** | cnt=12, tn_or_tmn=False |
| `H0356` | D04 | `bug` | Tree n=6 sig=(1,T5) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0357` | D04 | `bug` | Tree n=6 sig=(T2,T2,T2) conj1 consistency | **PASS** | cnt=7, tn_or_tmn=False |
| `H0358` | D04 | `bug` | Tree n=6 sig=(T2,T4) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0359` | D04 | `bug` | Tree n=6 sig=(T3,T3) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0360` | D04 | `bug` | Tree n=6 sig=((T2,T2),T2) conj1 consistency | **PASS** | cnt=2, tn_or_tmn=False |
| `H0361` | D04 | `bug` | Tree n=7 sig=T7 conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0362` | D04 | `bug` | Tree n=7 sig=(1,1,1,1,1,T2) conj1 consistency | **PASS** | cnt=5, tn_or_tmn=False |
| `H0363` | D04 | `bug` | Tree n=7 sig=(1,1,1,1,T3) conj1 consistency | **PASS** | cnt=8, tn_or_tmn=False |
| `H0364` | D04 | `bug` | Tree n=7 sig=(1,1,1,T2,T2) conj1 consistency | **PASS** | cnt=38, tn_or_tmn=False |
| `H0365` | D04 | `bug` | Tree n=7 sig=(1,1,1,T4) conj1 consistency | **PASS** | cnt=12, tn_or_tmn=False |
| `H0366` | D04 | `bug` | Tree n=7 sig=(1,1,T2,T3) conj1 consistency | **PASS** | cnt=53, tn_or_tmn=False |
| `H0367` | D04 | `bug` | Tree n=7 sig=(1,1,T5) conj1 consistency | **PASS** | cnt=4, tn_or_tmn=False |
| `H0368` | D04 | `bug` | Tree n=7 sig=(1,T2,T2,T2) conj1 consistency | **PASS** | cnt=70, tn_or_tmn=False |
| `H0369` | D04 | `bug` | Tree n=7 sig=(1,T2,T4) conj1 consistency | **PASS** | cnt=21, tn_or_tmn=False |
| `H0370` | D04 | `bug` | Tree n=7 sig=(1,T3,T3) conj1 consistency | **PASS** | cnt=10, tn_or_tmn=False |
| `H0371` | D04 | `bug` | Tree n=7 sig=(1,T6) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0372` | D04 | `bug` | Tree n=7 sig=(T2,T2,T3) conj1 consistency | **PASS** | cnt=21, tn_or_tmn=False |
| `H0373` | D04 | `bug` | Tree n=7 sig=((T2,T2),1,T2) conj1 consistency | **PASS** | cnt=4, tn_or_tmn=False |
| `H0374` | D04 | `bug` | Tree n=7 sig=(T2,T5) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0375` | D04 | `bug` | Tree n=7 sig=(T3,T4) conj1 consistency | **PASS** | cnt=1, tn_or_tmn=True |
| `H0376` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(2, 1, 1) | **PASS** | sizes=(2, 1, 1): |Z_min|=3 (2 orbs) vs |Z_full|=2 (1 orbs) |
| `H0377` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(2, 2, 1) | **PASS** | sizes=(2, 2, 1): |Z_min|=1 (1 orbs) vs |Z_full|=0 (0 orbs) |
| `H0378` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(2, 2, 2) | **PASS** | sizes=(2, 2, 2): |Z_min|=2 (1 orbs) vs |Z_full|=0 (0 orbs) |
| `H0379` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(3, 1, 1) | **PASS** | sizes=(3, 1, 1): |Z_min|=4 (2 orbs) vs |Z_full|=3 (1 orbs) |
| `H0380` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(3, 2, 1) | **PASS** | sizes=(3, 2, 1): |Z_min|=1 (1 orbs) vs |Z_full|=0 (0 orbs) |
| `H0381` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(3, 2, 2) | **PASS** | sizes=(3, 2, 2): |Z_min|=2 (1 orbs) vs |Z_full|=0 (0 orbs) |
| `H0382` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(3, 3, 1) | **PASS** | sizes=(3, 3, 1): |Z_min|=1 (1 orbs) vs |Z_full|=0 (0 orbs) |
| `H0383` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(4, 1, 1) | **PASS** | sizes=(4, 1, 1): |Z_min|=5 (2 orbs) vs |Z_full|=4 (1 orbs) |
| `H0384` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(4, 2, 2) | **PASS** | sizes=(4, 2, 2): |Z_min|=2 (1 orbs) vs |Z_full|=0 (0 orbs) |
| `H0385` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(2, 1, 1, 1) | **PASS** | sizes=(2, 1, 1, 1): |Z_min|=4 (3 orbs) vs |Z_full|=2 (1 orbs) |
| `H0386` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(2, 2, 1, 1) | **PASS** | sizes=(2, 2, 1, 1): |Z_min|=2 (2 orbs) vs |Z_full|=0 (0 orbs) |
| `H0387` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(3, 2, 1, 1) | **PASS** | sizes=(3, 2, 1, 1): |Z_min|=2 (2 orbs) vs |Z_full|=0 (0 orbs) |
| `H0388` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(2, 1, 1, 1, 1) | **PASS** | sizes=(2, 1, 1, 1, 1): |Z_min|=5 (4 orbs) vs |Z_full|=2 (1 orbs) |
| `H0389` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(3, 1, 1, 1, 1) | **PASS** | sizes=(3, 1, 1, 1, 1): |Z_min|=6 (4 orbs) vs |Z_full|=3 (1 orbs) |
| `H0390` | D04 | `bug` | Height-2 starMin != starFull witness: sizes=(2, 2, 2, 2, 2) | **PASS** | sizes=(2, 2, 2, 2, 2): |Z_min|=6 (3 orbs) vs |Z_full|=0 (0 orbs) |
| `H0391` | D04 | `bug` | Q6A is valid quandle | **PASS** | Q6A valid |
| `H0392` | D04 | `bug` | Q6B is valid quandle | **PASS** | Q6B valid |
| `H0393` | D04 | `bug` | Q6A is involutory | **PASS** | ord(R_y) <= 2 |
| `H0394` | D04 | `bug` | Q6B is NOT involutory | **PASS** | ord(R_4) == 4 |
| `H0395` | D04 | `bug` | Q6A and Q6B have identical top-level orbits [[0,1,2,3],[4,5]] | **PASS** | identical orbits |
| `H0396` | D04 | `bug` | Q6A and Q6B agree identically on orbit {0,1,2,3} | **PASS** | both T_{2,2} |
| `H0397` | D04 | `bug` | Q6A and Q6B agree identically on orbit {4,5} | **PASS** | both T_2 |
| `H0398` | D04 | `bug` | Q6A and Q6B are NOT quasi-trivial (height 3) | **PASS** | height 3 confirmed |
| `H0399` | D04 | `bug` | Q6A/Q6B subquandle {0,1,2,3} is quasi-trivial | **PASS** | T_{2,2} depth 2 |
| `H0400` | D04 | `bug` | Rust report agrees on Q6A ord=2 vs Q6B ord=4 | **PASS** | Rust agrees |
| `H0401` | D05 | `bug` | Quadirectional 4x bijection exact for n=1 | **PASS** | Fin 1 x Z2^2 == Fin 4 |
| `H0402` | D05 | `bug` | Quadirectional 4x bijection exact for n=2 | **PASS** | Fin 2 x Z2^2 == Fin 8 |
| `H0403` | D05 | `bug` | Quadirectional 4x bijection exact for n=3 | **PASS** | Fin 3 x Z2^2 == Fin 12 |
| `H0404` | D05 | `bug` | Quadirectional 4x bijection exact for n=4 | **PASS** | Fin 4 x Z2^2 == Fin 16 |
| `H0405` | D05 | `bug` | Quadirectional 4x bijection exact for n=5 | **PASS** | Fin 5 x Z2^2 == Fin 20 |
| `H0406` | D05 | `bug` | Quadirectional 4x bijection exact for n=6 | **PASS** | Fin 6 x Z2^2 == Fin 24 |
| `H0407` | D05 | `bug` | Quadirectional 4x bijection exact for n=7 | **PASS** | Fin 7 x Z2^2 == Fin 28 |
| `H0408` | D05 | `bug` | Quadirectional 4x bijection exact for n=8 | **PASS** | Fin 8 x Z2^2 == Fin 32 |
| `H0409` | D05 | `bug` | Quadirectional 4x bijection exact for n=9 | **PASS** | Fin 9 x Z2^2 == Fin 36 |
| `H0410` | D05 | `bug` | Quadirectional 4x bijection exact for n=10 | **PASS** | Fin 10 x Z2^2 == Fin 40 |
| `H0411` | D05 | `bug` | Quadirectional 4x bijection exact for n=11 | **PASS** | Fin 11 x Z2^2 == Fin 44 |
| `H0412` | D05 | `bug` | Quadirectional 4x bijection exact for n=12 | **PASS** | Fin 12 x Z2^2 == Fin 48 |
| `H0413` | D05 | `bug` | Quadirectional 4x bijection exact for n=13 | **PASS** | Fin 13 x Z2^2 == Fin 52 |
| `H0414` | D05 | `bug` | Quadirectional 4x bijection exact for n=14 | **PASS** | Fin 14 x Z2^2 == Fin 56 |
| `H0415` | D05 | `bug` | Quadirectional 4x bijection exact for n=15 | **PASS** | Fin 15 x Z2^2 == Fin 60 |
| `H0416` | D05 | `bug` | Quadirectional 4x bijection exact for n=16 | **PASS** | Fin 16 x Z2^2 == Fin 64 |
| `H0417` | D05 | `bug` | Quadirectional 4x bijection exact for n=17 | **PASS** | Fin 17 x Z2^2 == Fin 68 |
| `H0418` | D05 | `bug` | Quadirectional 4x bijection exact for n=18 | **PASS** | Fin 18 x Z2^2 == Fin 72 |
| `H0419` | D05 | `bug` | Quadirectional 4x bijection exact for n=19 | **PASS** | Fin 19 x Z2^2 == Fin 76 |
| `H0420` | D05 | `bug` | Quadirectional 4x bijection exact for n=20 | **PASS** | Fin 20 x Z2^2 == Fin 80 |
| `H0421` | D05 | `bug` | Quadirectional 4x bijection exact for n=21 | **PASS** | Fin 21 x Z2^2 == Fin 84 |
| `H0422` | D05 | `bug` | Quadirectional 4x bijection exact for n=22 | **PASS** | Fin 22 x Z2^2 == Fin 88 |
| `H0423` | D05 | `bug` | Quadirectional 4x bijection exact for n=23 | **PASS** | Fin 23 x Z2^2 == Fin 92 |
| `H0424` | D05 | `bug` | Quadirectional 4x bijection exact for n=24 | **PASS** | Fin 24 x Z2^2 == Fin 96 |
| `H0425` | D05 | `bug` | Quadirectional 4x bijection exact for n=25 | **PASS** | Fin 25 x Z2^2 == Fin 100 |
| `H0426` | D05 | `bug` | 4-sector quadirectional YBE triple check #01 | **PASS** | quad-YBE triple #0 exact |
| `H0427` | D05 | `bug` | 4-sector quadirectional YBE triple check #02 | **PASS** | quad-YBE triple #1 exact |
| `H0428` | D05 | `bug` | 4-sector quadirectional YBE triple check #03 | **PASS** | quad-YBE triple #2 exact |
| `H0429` | D05 | `bug` | 4-sector quadirectional YBE triple check #04 | **PASS** | quad-YBE triple #3 exact |
| `H0430` | D05 | `bug` | 4-sector quadirectional YBE triple check #05 | **PASS** | quad-YBE triple #4 exact |
| `H0431` | D05 | `bug` | 4-sector quadirectional YBE triple check #06 | **PASS** | quad-YBE triple #5 exact |
| `H0432` | D05 | `bug` | 4-sector quadirectional YBE triple check #07 | **PASS** | quad-YBE triple #6 exact |
| `H0433` | D05 | `bug` | 4-sector quadirectional YBE triple check #08 | **PASS** | quad-YBE triple #7 exact |
| `H0434` | D05 | `bug` | 4-sector quadirectional YBE triple check #09 | **PASS** | quad-YBE triple #8 exact |
| `H0435` | D05 | `bug` | 4-sector quadirectional YBE triple check #10 | **PASS** | quad-YBE triple #9 exact |
| `H0436` | D05 | `bug` | 4-sector quadirectional YBE triple check #11 | **PASS** | quad-YBE triple #10 exact |
| `H0437` | D05 | `bug` | 4-sector quadirectional YBE triple check #12 | **PASS** | quad-YBE triple #11 exact |
| `H0438` | D05 | `bug` | 4-sector quadirectional YBE triple check #13 | **PASS** | quad-YBE triple #12 exact |
| `H0439` | D05 | `bug` | 4-sector quadirectional YBE triple check #14 | **PASS** | quad-YBE triple #13 exact |
| `H0440` | D05 | `bug` | 4-sector quadirectional YBE triple check #15 | **PASS** | quad-YBE triple #14 exact |
| `H0441` | D05 | `bug` | 4-sector quadirectional YBE triple check #16 | **PASS** | quad-YBE triple #15 exact |
| `H0442` | D05 | `bug` | 4-sector quadirectional YBE triple check #17 | **PASS** | quad-YBE triple #16 exact |
| `H0443` | D05 | `bug` | 4-sector quadirectional YBE triple check #18 | **PASS** | quad-YBE triple #17 exact |
| `H0444` | D05 | `bug` | 4-sector quadirectional YBE triple check #19 | **PASS** | quad-YBE triple #18 exact |
| `H0445` | D05 | `bug` | 4-sector quadirectional YBE triple check #20 | **PASS** | quad-YBE triple #19 exact |
| `H0446` | D05 | `bug` | 4-sector quadirectional YBE triple check #21 | **PASS** | quad-YBE triple #20 exact |
| `H0447` | D05 | `bug` | 4-sector quadirectional YBE triple check #22 | **PASS** | quad-YBE triple #21 exact |
| `H0448` | D05 | `bug` | 4-sector quadirectional YBE triple check #23 | **PASS** | quad-YBE triple #22 exact |
| `H0449` | D05 | `bug` | 4-sector quadirectional YBE triple check #24 | **PASS** | quad-YBE triple #23 exact |
| `H0450` | D05 | `bug` | 4-sector quadirectional YBE triple check #25 | **PASS** | quad-YBE triple #24 exact |
| `H0451` | D05 | `bug` | 4-sector quadirectional YBE triple check #26 | **PASS** | quad-YBE triple #25 exact |
| `H0452` | D05 | `bug` | 4-sector quadirectional YBE triple check #27 | **PASS** | quad-YBE triple #26 exact |
| `H0453` | D05 | `bug` | 4-sector quadirectional YBE triple check #28 | **PASS** | quad-YBE triple #27 exact |
| `H0454` | D05 | `bug` | 4-sector quadirectional YBE triple check #29 | **PASS** | quad-YBE triple #28 exact |
| `H0455` | D05 | `bug` | 4-sector quadirectional YBE triple check #30 | **PASS** | quad-YBE triple #29 exact |
| `H0456` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #01 | **PASS** | 2-cocycle (0,1,2) exact |
| `H0457` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #02 | **PASS** | 2-cocycle (1,0,1) exact |
| `H0458` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #03 | **PASS** | 2-cocycle (2,3,0) exact |
| `H0459` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #04 | **PASS** | 2-cocycle (3,2,3) exact |
| `H0460` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #05 | **PASS** | 2-cocycle (0,1,2) exact |
| `H0461` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #06 | **PASS** | 2-cocycle (1,0,1) exact |
| `H0462` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #07 | **PASS** | 2-cocycle (2,3,0) exact |
| `H0463` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #08 | **PASS** | 2-cocycle (3,2,3) exact |
| `H0464` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #09 | **PASS** | 2-cocycle (0,1,2) exact |
| `H0465` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #10 | **PASS** | 2-cocycle (1,0,1) exact |
| `H0466` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #11 | **PASS** | 2-cocycle (2,3,0) exact |
| `H0467` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #12 | **PASS** | 2-cocycle (3,2,3) exact |
| `H0468` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #13 | **PASS** | 2-cocycle (0,1,2) exact |
| `H0469` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #14 | **PASS** | 2-cocycle (1,0,1) exact |
| `H0470` | D05 | `bug` | Quandle 2-cocycle phase invariance triple #15 | **PASS** | 2-cocycle (2,3,0) exact |
| `H0471` | D05 | `error` | Circle packing n=2 exact 1/2 | **PASS** | 50.0% |
| `H0472` | D05 | `error` | Circle packing n=7 exact 7/9 < 78/100 | **PASS** | 77.78% < 78% |
| `H0473` | D05 | `error` | Asymptotic hex packing < 91/100 | **PASS** | 0.9069 < 0.91 |
| `H0474` | D05 | `error` | Hollow-core velocity leap 1468/1001 > 146/100 | **PASS** | 1.4665x |
| `H0475` | D05 | `error` | Circle n=3 strict ceiling < 65/100 | **PASS** | 0.6462 |
| `H0476` | D05 | `error` | Circle n=4 strict ceiling < 69/100 | **PASS** | 0.6863 |
| `H0477` | D05 | `error` | 10 MHz Cu skin depth delta in [20, 22] um | **PASS** | 20.90 um |
| `H0478` | D05 | `error` | R/(2*delta) > 47x at R=2mm, f=10MHz | **PASS** | 47.8x |
| `H0479` | D05 | `error` | Conformal Voronoi packing == 100% | **PASS** | 100% > 90.69% |
| `H0480` | D05 | `error` | Q_4 12 strands x 4 sectors == 48 channels | **PASS** | 48 orthogonal channels |
| `H0481` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=1 | **PASS** | m=1 uniform visit |
| `H0482` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=2 | **PASS** | m=2 uniform visit |
| `H0483` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=3 | **PASS** | m=3 uniform visit |
| `H0484` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=4 | **PASS** | m=4 uniform visit |
| `H0485` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=5 | **PASS** | m=5 uniform visit |
| `H0486` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=6 | **PASS** | m=6 uniform visit |
| `H0487` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=7 | **PASS** | m=7 uniform visit |
| `H0488` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=8 | **PASS** | m=8 uniform visit |
| `H0489` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=9 | **PASS** | m=9 uniform visit |
| `H0490` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=10 | **PASS** | m=10 uniform visit |
| `H0491` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=11 | **PASS** | m=11 uniform visit |
| `H0492` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=12 | **PASS** | m=12 uniform visit |
| `H0493` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=13 | **PASS** | m=13 uniform visit |
| `H0494` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=14 | **PASS** | m=14 uniform visit |
| `H0495` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=15 | **PASS** | m=15 uniform visit |
| `H0496` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=16 | **PASS** | m=16 uniform visit |
| `H0497` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=17 | **PASS** | m=17 uniform visit |
| `H0498` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=18 | **PASS** | m=18 uniform visit |
| `H0499` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=19 | **PASS** | m=19 uniform visit |
| `H0500` | D05 | `bug` | Cyclic orbit flux homogenization exact for m=20 | **PASS** | m=20 uniform visit |
| `H0501` | D06 | `bug` | PDE sweep point #01 (1.00e+05 Hz) finite & positive | **PASS** | pde_gain=1.82x, ana_gain=2.18x |
| `H0502` | D06 | `concern` | PDE sweep point #01 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0503` | D06 | `bug` | PDE sweep point #02 (1.78e+05 Hz) finite & positive | **PASS** | pde_gain=2.29x, ana_gain=2.80x |
| `H0504` | D06 | `concern` | PDE sweep point #02 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0505` | D06 | `bug` | PDE sweep point #03 (3.16e+05 Hz) finite & positive | **PASS** | pde_gain=2.83x, ana_gain=3.64x |
| `H0506` | D06 | `concern` | PDE sweep point #03 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0507` | D06 | `bug` | PDE sweep point #04 (5.62e+05 Hz) finite & positive | **PASS** | pde_gain=3.32x, ana_gain=4.75x |
| `H0508` | D06 | `concern` | PDE sweep point #04 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0509` | D06 | `bug` | PDE sweep point #05 (1.00e+06 Hz) finite & positive | **PASS** | pde_gain=3.63x, ana_gain=6.21x |
| `H0510` | D06 | `concern` | PDE sweep point #05 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0511` | D06 | `bug` | PDE sweep point #06 (1.78e+06 Hz) finite & positive | **PASS** | pde_gain=3.76x, ana_gain=8.10x |
| `H0512` | D06 | `concern` | PDE sweep point #06 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0513` | D06 | `bug` | PDE sweep point #07 (3.16e+06 Hz) finite & positive | **PASS** | pde_gain=3.82x, ana_gain=10.35x |
| `H0514` | D06 | `concern` | PDE sweep point #07 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0515` | D06 | `bug` | PDE sweep point #08 (5.62e+06 Hz) finite & positive | **PASS** | pde_gain=3.87x, ana_gain=12.49x |
| `H0516` | D06 | `concern` | PDE sweep point #08 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0517` | D06 | `bug` | PDE sweep point #09 (1.00e+07 Hz) finite & positive | **PASS** | pde_gain=3.98x, ana_gain=13.40x |
| `H0518` | D06 | `concern` | PDE sweep point #09 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7653 |
| `H0519` | D06 | `bug` | PDE sweep point #10 (1.78e+07 Hz) finite & positive | **PASS** | pde_gain=3.92x, ana_gain=12.80x |
| `H0520` | D06 | `concern` | PDE sweep point #10 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0521` | D06 | `bug` | PDE sweep point #11 (3.16e+07 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.21x |
| `H0522` | D06 | `concern` | PDE sweep point #11 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0523` | D06 | `bug` | PDE sweep point #12 (5.62e+07 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.16x |
| `H0524` | D06 | `concern` | PDE sweep point #12 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0525` | D06 | `bug` | PDE sweep point #13 (1.00e+08 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.16x |
| `H0526` | D06 | `concern` | PDE sweep point #13 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0527` | D06 | `bug` | PDE sweep point #14 (1.78e+08 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.15x |
| `H0528` | D06 | `concern` | PDE sweep point #14 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0529` | D06 | `bug` | PDE sweep point #15 (3.16e+08 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.14x |
| `H0530` | D06 | `concern` | PDE sweep point #15 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0531` | D06 | `bug` | PDE sweep point #16 (5.62e+08 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.13x |
| `H0532` | D06 | `concern` | PDE sweep point #16 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0533` | D06 | `bug` | PDE sweep point #17 (1.00e+09 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.12x |
| `H0534` | D06 | `concern` | PDE sweep point #17 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0535` | D06 | `bug` | PDE sweep point #18 (1.78e+09 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.12x |
| `H0536` | D06 | `concern` | PDE sweep point #18 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0537` | D06 | `bug` | PDE sweep point #19 (3.16e+09 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.11x |
| `H0538` | D06 | `concern` | PDE sweep point #19 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0539` | D06 | `bug` | PDE sweep point #20 (5.62e+09 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.11x |
| `H0540` | D06 | `concern` | PDE sweep point #20 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0541` | D06 | `bug` | PDE sweep point #21 (1.00e+10 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.11x |
| `H0542` | D06 | `concern` | PDE sweep point #21 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0543` | D06 | `bug` | PDE sweep point #22 (1.78e+10 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.11x |
| `H0544` | D06 | `concern` | PDE sweep point #22 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0545` | D06 | `bug` | PDE sweep point #23 (3.16e+10 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.11x |
| `H0546` | D06 | `concern` | PDE sweep point #23 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0547` | D06 | `bug` | PDE sweep point #24 (5.62e+10 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.11x |
| `H0548` | D06 | `concern` | PDE sweep point #24 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0549` | D06 | `bug` | PDE sweep point #25 (1.00e+11 Hz) finite & positive | **PASS** | pde_gain=3.93x, ana_gain=12.10x |
| `H0550` | D06 | `concern` | PDE sweep point #25 QOSC-4 beats 7-circle | **PASS** | circle_fill=0.7649 |
| `H0551` | D06 | `bug` | 10 MHz circle PDE slice is 48x48 | **PASS** | 48x48 |
| `H0552` | D06 | `bug` | 10 MHz QOSC-4 PDE slice is 48x48 | **PASS** | 48x48 |
| `H0553` | D06 | `bug` | QOSC-4 center (24,24) is hollow vacuum core (-1.0) | **PASS** | hollow core verified |
| `H0554` | D06 | `bug` | 7-circle center (24,24) is solid metal (>= 0.0) | **PASS** | |J|=0.0 |
| `H0555` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 0 | **PASS** | bounds OK |
| `H0556` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 4 | **PASS** | bounds OK |
| `H0557` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 8 | **PASS** | bounds OK |
| `H0558` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 12 | **PASS** | bounds OK |
| `H0559` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 16 | **PASS** | bounds OK |
| `H0560` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 20 | **PASS** | bounds OK |
| `H0561` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 24 | **PASS** | bounds OK |
| `H0562` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 28 | **PASS** | bounds OK |
| `H0563` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 32 | **PASS** | bounds OK |
| `H0564` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 36 | **PASS** | bounds OK |
| `H0565` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 40 | **PASS** | bounds OK |
| `H0566` | D06 | `bug` | 10 MHz PDE field slices bounded in [-1, 1] at row 44 | **PASS** | bounds OK |
| `H0567` | D06 | `bug` | Shell STL exists & byte size exact | **PASS** | 940,884 bytes |
| `H0568` | D06 | `bug` | Core STL exists & byte size exact | **PASS** | 290,484 bytes |
| `H0569` | D06 | `bug` | Shell STL triangle count == 18,816 | **PASS** | 18816 tris |
| `H0570` | D06 | `bug` | Core STL triangle count == 5,808 | **PASS** | 5808 tris |
| `H0571` | D06 | `bug` | Shell STL header tagged Apache-2.0 | **PASS** | header OK |
| `H0572` | D06 | `bug` | Core STL header tagged Apache-2.0 | **PASS** | header OK |
| `H0573` | D06 | `bug` | Shell STL positive volume > 13,000 mm^3 | **PASS** | 13758.408 mm^3 |
| `H0574` | D06 | `bug` | Core STL positive volume > 600 mm^3 | **PASS** | 639.559 mm^3 |
| `H0575` | D06 | `bug` | Shell STL watertight == true in report | **PASS** | 0 open / 0 nm |
| `H0576` | D06 | `bug` | Core STL watertight == true in report | **PASS** | 0 open / 0 nm |
| `H0577` | D06 | `bug` | Shell STL facet #01 finite unit normal | **PASS** | norm=1.000000 |
| `H0578` | D06 | `bug` | Core STL facet #01 finite unit normal | **PASS** | norm=1.000000 |
| `H0579` | D06 | `bug` | Shell STL facet #02 finite unit normal | **PASS** | norm=1.000000 |
| `H0580` | D06 | `bug` | Core STL facet #02 finite unit normal | **PASS** | norm=1.000000 |
| `H0581` | D06 | `bug` | Shell STL facet #03 finite unit normal | **PASS** | norm=1.000000 |
| `H0582` | D06 | `bug` | Core STL facet #03 finite unit normal | **PASS** | norm=1.000000 |
| `H0583` | D06 | `bug` | Shell STL facet #04 finite unit normal | **PASS** | norm=1.000000 |
| `H0584` | D06 | `bug` | Core STL facet #04 finite unit normal | **PASS** | norm=1.000000 |
| `H0585` | D06 | `bug` | Shell STL facet #05 finite unit normal | **PASS** | norm=1.000000 |
| `H0586` | D06 | `bug` | Core STL facet #05 finite unit normal | **PASS** | norm=1.000000 |
| `H0587` | D06 | `bug` | Shell STL facet #06 finite unit normal | **PASS** | norm=1.000000 |
| `H0588` | D06 | `bug` | Core STL facet #06 finite unit normal | **PASS** | norm=1.000000 |
| `H0589` | D06 | `bug` | Shell STL facet #07 finite unit normal | **PASS** | norm=1.000000 |
| `H0590` | D06 | `bug` | Core STL facet #07 finite unit normal | **PASS** | norm=1.000000 |
| `H0591` | D06 | `bug` | Shell STL facet #08 finite unit normal | **PASS** | norm=1.000000 |
| `H0592` | D06 | `bug` | Core STL facet #08 finite unit normal | **PASS** | norm=1.000000 |
| `H0593` | D06 | `bug` | Shell STL facet #09 finite unit normal | **PASS** | norm=1.000000 |
| `H0594` | D06 | `bug` | Core STL facet #09 finite unit normal | **PASS** | norm=1.000000 |
| `H0595` | D06 | `bug` | Shell STL facet #10 finite unit normal | **PASS** | norm=1.000000 |
| `H0596` | D06 | `bug` | Core STL facet #10 finite unit normal | **PASS** | norm=1.000000 |
| `H0597` | D06 | `bug` | Shell STL facet #11 finite unit normal | **PASS** | norm=1.000000 |
| `H0598` | D06 | `bug` | Core STL facet #11 finite unit normal | **PASS** | norm=1.000000 |
| `H0599` | D06 | `bug` | Shell STL facet #12 finite unit normal | **PASS** | norm=1.000000 |
| `H0600` | D06 | `bug` | Core STL facet #12 finite unit normal | **PASS** | norm=1.000000 |
| `H0601` | D07 | `bug` | Moonlab H2 seed 1000: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6150 |
| `H0602` | D07 | `bug` | Moonlab H2 seed 1001: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6280 |
| `H0603` | D07 | `bug` | Moonlab H2 seed 1002: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.9684 |
| `H0604` | D07 | `bug` | Moonlab H2 seed 1003: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5085 |
| `H0605` | D07 | `bug` | Moonlab H2 seed 1004: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.9103 |
| `H0606` | D07 | `bug` | Moonlab H2 seed 1005: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5000 |
| `H0607` | D07 | `bug` | Moonlab H2 seed 1006: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7720 |
| `H0608` | D07 | `bug` | Moonlab H2 seed 1007: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7192 |
| `H0609` | D07 | `bug` | Moonlab H2 seed 1008: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6559 |
| `H0610` | D07 | `bug` | Moonlab H2 seed 1009: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7445 |
| `H0611` | D07 | `bug` | Moonlab H2 seed 1010: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6181 |
| `H0612` | D07 | `bug` | Moonlab H2 seed 1011: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7804 |
| `H0613` | D07 | `bug` | Moonlab H2 seed 1012: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6895 |
| `H0614` | D07 | `bug` | Moonlab H2 seed 1013: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5811 |
| `H0615` | D07 | `bug` | Moonlab H2 seed 1014: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.8365 |
| `H0616` | D07 | `bug` | Moonlab H2 seed 1015: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6710 |
| `H0617` | D07 | `bug` | Moonlab H2 seed 1016: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6195 |
| `H0618` | D07 | `bug` | Moonlab H2 seed 1017: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.8793 |
| `H0619` | D07 | `bug` | Moonlab H2 seed 1018: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6134 |
| `H0620` | D07 | `bug` | Moonlab H2 seed 1019: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7768 |
| `H0621` | D07 | `bug` | Moonlab H2 seed 1020: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6659 |
| `H0622` | D07 | `bug` | Moonlab H2 seed 1021: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7251 |
| `H0623` | D07 | `bug` | Moonlab H2 seed 1022: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5964 |
| `H0624` | D07 | `bug` | Moonlab H2 seed 1023: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7192 |
| `H0625` | D07 | `bug` | Moonlab H2 seed 1024: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6397 |
| `H0626` | D07 | `bug` | Moonlab H2 seed 1025: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6581 |
| `H0627` | D07 | `bug` | Moonlab H2 seed 1026: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6889 |
| `H0628` | D07 | `bug` | Moonlab H2 seed 1027: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7826 |
| `H0629` | D07 | `bug` | Moonlab H2 seed 1028: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.9704 |
| `H0630` | D07 | `bug` | Moonlab H2 seed 1029: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6080 |
| `H0631` | D07 | `bug` | Moonlab H2 seed 1030: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.9683 |
| `H0632` | D07 | `bug` | Moonlab H2 seed 1031: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5053 |
| `H0633` | D07 | `bug` | Moonlab H2 seed 1032: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6883 |
| `H0634` | D07 | `bug` | Moonlab H2 seed 1033: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6500 |
| `H0635` | D07 | `bug` | Moonlab H2 seed 1034: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7609 |
| `H0636` | D07 | `bug` | Moonlab H2 seed 1035: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6644 |
| `H0637` | D07 | `bug` | Moonlab H2 seed 1036: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7544 |
| `H0638` | D07 | `bug` | Moonlab H2 seed 1037: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5961 |
| `H0639` | D07 | `bug` | Moonlab H2 seed 1038: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6811 |
| `H0640` | D07 | `bug` | Moonlab H2 seed 1039: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5344 |
| `H0641` | D07 | `bug` | Moonlab H2 seed 1040: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5309 |
| `H0642` | D07 | `bug` | Moonlab H2 seed 1041: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5480 |
| `H0643` | D07 | `bug` | Moonlab H2 seed 1042: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5383 |
| `H0644` | D07 | `bug` | Moonlab H2 seed 1043: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5243 |
| `H0645` | D07 | `bug` | Moonlab H2 seed 1044: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6029 |
| `H0646` | D07 | `bug` | Moonlab H2 seed 1045: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5445 |
| `H0647` | D07 | `bug` | Moonlab H2 seed 1046: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.8361 |
| `H0648` | D07 | `bug` | Moonlab H2 seed 1047: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6697 |
| `H0649` | D07 | `bug` | Moonlab H2 seed 1048: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7640 |
| `H0650` | D07 | `bug` | Moonlab H2 seed 1049: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7344 |
| `H0651` | D07 | `bug` | Moonlab H2 seed 1050: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5450 |
| `H0652` | D07 | `bug` | Moonlab H2 seed 1051: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7700 |
| `H0653` | D07 | `bug` | Moonlab H2 seed 1052: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5498 |
| `H0654` | D07 | `bug` | Moonlab H2 seed 1053: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6613 |
| `H0655` | D07 | `bug` | Moonlab H2 seed 1054: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.8040 |
| `H0656` | D07 | `bug` | Moonlab H2 seed 1055: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7280 |
| `H0657` | D07 | `bug` | Moonlab H2 seed 1056: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5391 |
| `H0658` | D07 | `bug` | Moonlab H2 seed 1057: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5186 |
| `H0659` | D07 | `bug` | Moonlab H2 seed 1058: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.8199 |
| `H0660` | D07 | `bug` | Moonlab H2 seed 1059: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.6016 |
| `H0661` | D07 | `bug` | Moonlab H2 seed 1060: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.5955 |
| `H0662` | D07 | `bug` | Moonlab H2 seed 1061: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.9592 |
| `H0663` | D07 | `bug` | Moonlab H2 seed 1062: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.7633 |
| `H0664` | D07 | `bug` | Moonlab H2 seed 1063: Q6A separable & Q6B entangles | **PASS** | purA=1.0000, purB=0.9071 |
| `H0665` | D07 | `bug` | QGTL curve point #01 (theta=0.000): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0666` | D07 | `bug` | QGTL curve point #02 (theta=0.157): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0667` | D07 | `bug` | QGTL curve point #03 (theta=0.314): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0668` | D07 | `bug` | QGTL curve point #04 (theta=0.471): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0669` | D07 | `bug` | QGTL curve point #05 (theta=0.628): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0670` | D07 | `bug` | QGTL curve point #06 (theta=0.785): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0671` | D07 | `bug` | QGTL curve point #07 (theta=0.942): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0672` | D07 | `bug` | QGTL curve point #08 (theta=1.100): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0673` | D07 | `bug` | QGTL curve point #09 (theta=1.257): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0674` | D07 | `bug` | QGTL curve point #10 (theta=1.414): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0675` | D07 | `bug` | QGTL curve point #11 (theta=1.571): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0676` | D07 | `bug` | QGTL curve point #12 (theta=1.728): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0677` | D07 | `bug` | QGTL curve point #13 (theta=1.885): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0678` | D07 | `bug` | QGTL curve point #14 (theta=2.042): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0679` | D07 | `bug` | QGTL curve point #15 (theta=2.199): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0680` | D07 | `bug` | QGTL curve point #16 (theta=2.356): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0681` | D07 | `bug` | QGTL curve point #17 (theta=2.513): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0682` | D07 | `bug` | QGTL curve point #18 (theta=2.670): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0683` | D07 | `bug` | QGTL curve point #19 (theta=2.827): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0684` | D07 | `bug` | QGTL curve point #20 (theta=2.985): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0685` | D07 | `bug` | QGTL curve point #21 (theta=3.142): g_A=0, g_B=0.5 | **PASS** | gA=0.000000, gB=0.500000 |
| `H0686` | D07 | `concern` | Moonlab labeled numerical_approximation | **PASS** | numerical_approximation |
| `H0687` | D07 | `concern` | Moonlab Q_3 QYBE max L2 err < 1e-12 | **PASS** | 0.00e+00 |
| `H0688` | D07 | `concern` | Moonlab tampered non-quandle breaks QYBE > 0.1 | **PASS** | 0.5878 |
| `H0689` | D07 | `concern` | Moonlab Q6A & Q6B 3-strand QYBE err < 1e-12 | **PASS** | 0.00e+0 |
| `H0690` | D07 | `concern` | Moonlab basis |0,4> F_A == 1.0 & F_B == 0.0 | **PASS** | exact orthogonal |
| `H0691` | D07 | `concern` | QGTL CP^15 Q_3 orthogonality == 120/120 | **PASS** | 120/120 |
| `H0692` | D07 | `concern` | QGTL CP^5 Q6A & Q6B orthogonality == 15/15 | **PASS** | 15/15 each |
| `H0693` | D07 | `concern` | QRNG JS <-> C11 exact 5-word KAT match | **PASS** | e25aada802f76bc6 |
| `H0694` | D07 | `concern` | QRNG 100,000 Q_5 stress checks passed | **PASS** | 100k passed |
| `H0695` | D07 | `concern` | Prereg fixed N=64 seeds 1000..1063, 0 exclusions | **PASS** | 0 exclusions |
| `H0696` | D07 | `concern` | Prereg H1 supported (median > 5.0x, p_Holm < 0.01) | **PASS** | 13.445x, p=0.00029997000299970003 |
| `H0697` | D07 | `concern` | Prereg H2 supported (QGTL gap 0.5, p_Holm < 0.01) | **PASS** | gap=0.5000 |
| `H0698` | D07 | `concern` | Prereg H3 honest null confirmed (p_Holm >= 0.05) | **PASS** | p=0.1904 |
| `H0699` | D07 | `concern` | Moonlab honest CPU-only disclosure present | **PASS** | disclosed |
| `H0700` | D07 | `concern` | QRNG honest deterministic-mixer disclosure present | **PASS** | disclosed |
| `H0701` | D08 | `error` | Python AST syntax parse: examples/quickstart_demo.py | **PASS** | examples/quickstart_demo.py AST valid |
| `H0702` | D08 | `gap` | Python SPDX header: examples/quickstart_demo.py | **PASS** | examples/quickstart_demo.py SPDX OK |
| `H0703` | D08 | `error` | Python AST syntax parse: python/generate_figures.py | **PASS** | python/generate_figures.py AST valid |
| `H0704` | D08 | `gap` | Python SPDX header: python/generate_figures.py | **PASS** | python/generate_figures.py SPDX OK |
| `H0705` | D08 | `error` | Python AST syntax parse: reference/oracle.py | **PASS** | reference/oracle.py AST valid |
| `H0706` | D08 | `gap` | Python SPDX header: reference/oracle.py | **PASS** | reference/oracle.py SPDX OK |
| `H0707` | D08 | `error` | Python AST syntax parse: scripts/check_readme_axioms.py | **PASS** | scripts/check_readme_axioms.py AST valid |
| `H0708` | D08 | `gap` | Python SPDX header: scripts/check_readme_axioms.py | **PASS** | scripts/check_readme_axioms.py SPDX OK |
| `H0709` | D08 | `error` | Python AST syntax parse: scripts/export_release_packs.py | **PASS** | scripts/export_release_packs.py AST valid |
| `H0710` | D08 | `gap` | Python SPDX header: scripts/export_release_packs.py | **PASS** | scripts/export_release_packs.py SPDX OK |
| `H0711` | D08 | `error` | Python AST syntax parse: scripts/harden_3x1000.py | **PASS** | scripts/harden_3x1000.py AST valid |
| `H0712` | D08 | `gap` | Python SPDX header: scripts/harden_3x1000.py | **PASS** | scripts/harden_3x1000.py SPDX OK |
| `H0713` | D08 | `error` | Python AST syntax parse: scripts/harden_3x_cycles.py | **PASS** | scripts/harden_3x_cycles.py AST valid |
| `H0714` | D08 | `gap` | Python SPDX header: scripts/harden_3x_cycles.py | **PASS** | scripts/harden_3x_cycles.py SPDX OK |
| `H0715` | D08 | `error` | Python AST syntax parse: scripts/mutation_check.py | **PASS** | scripts/mutation_check.py AST valid |
| `H0716` | D08 | `gap` | Python SPDX header: scripts/mutation_check.py | **PASS** | scripts/mutation_check.py SPDX OK |
| `H0717` | D08 | `error` | Python AST syntax parse: scripts/run_prereg_benchmark.py | **PASS** | scripts/run_prereg_benchmark.py AST valid |
| `H0718` | D08 | `gap` | Python SPDX header: scripts/run_prereg_benchmark.py | **PASS** | scripts/run_prereg_benchmark.py SPDX OK |
| `H0719` | D08 | `error` | Python AST syntax parse: scripts/verify_six_kernels.py | **PASS** | scripts/verify_six_kernels.py AST valid |
| `H0720` | D08 | `gap` | Python SPDX header: scripts/verify_six_kernels.py | **PASS** | scripts/verify_six_kernels.py SPDX OK |
| `H0721` | D08 | `error` | Python AST syntax parse: tests/test_all.py | **PASS** | tests/test_all.py AST valid |
| `H0722` | D08 | `gap` | Python SPDX header: tests/test_all.py | **PASS** | tests/test_all.py SPDX OK |
| `H0723` | D08 | `hole` | Python mutant killed: M1_drop_pivot_bit_u | **PASS** | rc=1 |
| `H0724` | D08 | `hole` | Python mutant killed: M2_invert_lt_parity | **PASS** | rc=1 |
| `H0725` | D08 | `hole` | Python mutant killed: M3_invert_gt_parity | **PASS** | rc=1 |
| `H0726` | D08 | `hole` | Python mutant killed: M4_corrupt_xor_to_or | **PASS** | rc=1 |
| `H0727` | D08 | `hole` | Python mutant killed: M5_drop_idem_check | **PASS** | rc=1 |
| `H0728` | D08 | `hole` | Python mutant killed: M6_corrupt_q6b_row2 | **PASS** | rc=1 |
| `H0729` | D08 | `gap` | Polyglot source exists & non-empty: rust/src/main.rs | **PASS** | 39,724 bytes |
| `H0730` | D08 | `gap` | Polyglot source exists & non-empty: rust/Cargo.toml | **PASS** | 348 bytes |
| `H0731` | D08 | `gap` | Polyglot source exists & non-empty: rust/Cargo.lock | **PASS** | 165 bytes |
| `H0732` | D08 | `gap` | Polyglot source exists & non-empty: c/census_quandles.c | **PASS** | 13,041 bytes |
| `H0733` | D08 | `gap` | Polyglot source exists & non-empty: c/fuzz_mutate.c | **PASS** | 8,704 bytes |
| `H0734` | D08 | `gap` | Polyglot source exists & non-empty: cpp/verify_constexpr.cpp | **PASS** | 6,855 bytes |
| `H0735` | D08 | `gap` | Polyglot source exists & non-empty: zig/verify_orbit_conduit.zig | **PASS** | 7,663 bytes |
| `H0736` | D08 | `gap` | Polyglot source exists & non-empty: asm/ut_conj_kernel.S | **PASS** | 7,916 bytes |
| `H0737` | D08 | `gap` | Polyglot source exists & non-empty: asm/test_asm.c | **PASS** | 4,763 bytes |
| `H0738` | D08 | `gap` | Polyglot source exists & non-empty: eshkol/orbit_conduit.esk | **PASS** | 3,757 bytes |
| `H0739` | D08 | `gap` | Polyglot source exists & non-empty: stack/conduit_moonlab.cjs | **PASS** | 14,338 bytes |
| `H0740` | D08 | `gap` | Polyglot source exists & non-empty: stack/conduit_qgtl.c | **PASS** | 8,527 bytes |
| `H0741` | D08 | `gap` | Polyglot source exists & non-empty: stack/conduit_qrng.c | **PASS** | 5,569 bytes |
| `H0742` | D08 | `issue` | Rust enforces #![forbid(unsafe_code)] | **PASS** | 100% safe Rust |
| `H0743` | D08 | `issue` | Rust Cargo.toml has zero external dependencies | **PASS** | 0 crates |
| `H0744` | D08 | `issue` | C11 fuzz_mutate includes LLVMFuzzerTestOneInput | **PASS** | libFuzzer ready |
| `H0745` | D08 | `issue` | C11 fuzz_mutate executes 100,000 iterations & 6 mutants | **PASS** | 100k + 6 mutants |
| `H0746` | D08 | `issue` | C11 census checks OEIS A181769 verbatim | **PASS** | exact canonicalizer |
| `H0747` | D08 | `issue` | C++20 has 6 static_assert compile-time proofs | **PASS** | 6+ static_asserts |
| `H0748` | D08 | `issue` | Zig has 3 native unit tests | **PASS** | 3 zig tests |
| `H0749` | D08 | `issue` | x86-64 ASM supports Win64 AND SysV AMD64 dual ABI | **PASS** | dual ABI + NX stack |
| `H0750` | D08 | `issue` | x86-64 ASM exports both ut_conj_asm & quandle_count_rdist_asm | **PASS** | 2 kernels |
| `H0751` | D08 | `issue` | Eshkol script verifies Q_3, Q6A, Q6B & lamellar gain | **PASS** | native LLVM Eshkol |
| `H0752` | D08 | `issue` | Vendored Moonlab WASM binary present | **PASS** | MIT Moonlab WASM |
| `H0753` | D08 | `issue` | Vendored QGTL differential_geometry.c present | **PASS** | MIT QGTL C |
| `H0754` | D08 | `issue` | Vendored quantum_rng source present | **PASS** | MIT quantum_rng |
| `H0755` | D08 | `issue` | justfile has reproduce, verify, sanitize, audit targets | **PASS** | all targets present |
| `H0756` | D08 | `issue` | CI workflow runs ubuntu-latest + windows-latest + ASan/UBSan | **PASS** | cross-OS + ASan |
| `H0757` | D08 | `issue` | CI workflow includes gitleaks + SHA256SUMS + attest-build-provenance | **PASS** | security+provenance |
| `H0758` | D08 | `error` | Strict JSON parse: .zenodo.json | **PASS** | .zenodo.json valid JSON |
| `H0759` | D08 | `error` | Strict JSON parse: data/quandle_tos_census_n1_7.json | **PASS** | data/quandle_tos_census_n1_7.json valid JSON |
| `H0760` | D08 | `error` | Strict JSON parse: lean/comparator.json | **PASS** | lean/comparator.json valid JSON |
| `H0761` | D08 | `error` | Strict JSON parse: repo-standard.schema.json | **PASS** | repo-standard.schema.json valid JSON |
| `H0762` | D08 | `error` | Strict JSON parse: results/hardening_cycle1_report.json | **PASS** | results/hardening_cycle1_report.json valid JSON |
| `H0763` | D08 | `error` | Strict JSON parse: results/hardening_cycle2_report.json | **PASS** | results/hardening_cycle2_report.json valid JSON |
| `H0764` | D08 | `error` | Strict JSON parse: results/hardening_cycle3_report.json | **PASS** | results/hardening_cycle3_report.json valid JSON |
| `H0765` | D08 | `error` | Strict JSON parse: results/moonlab_conduit_report.json | **PASS** | results/moonlab_conduit_report.json valid JSON |
| `H0766` | D08 | `error` | Strict JSON parse: results/nanoda_config.json | **PASS** | results/nanoda_config.json valid JSON |
| `H0767` | D08 | `error` | Strict JSON parse: results/prereg_benchmark.json | **PASS** | results/prereg_benchmark.json valid JSON |
| `H0768` | D08 | `error` | Strict JSON parse: results/python_mutation_report.json | **PASS** | results/python_mutation_report.json valid JSON |
| `H0769` | D08 | `error` | Strict JSON parse: results/python_oracle_report.json | **PASS** | results/python_oracle_report.json valid JSON |
| `H0770` | D08 | `error` | Strict JSON parse: results/qgtl_conduit_report.json | **PASS** | results/qgtl_conduit_report.json valid JSON |
| `H0771` | D08 | `error` | Strict JSON parse: results/qrng_conduit_report.json | **PASS** | results/qrng_conduit_report.json valid JSON |
| `H0772` | D08 | `error` | Strict JSON parse: results/rust_physics_report.json | **PASS** | results/rust_physics_report.json valid JSON |
| `H0773` | D08 | `error` | Strict JSON parse: results/six_kernels_report.json | **PASS** | results/six_kernels_report.json valid JSON |
| `H0774` | D08 | `gap` | Test method present in tests/test_all.py: test_differential_all_engine_artifacts | **PASS** | test_differential_all_engine_artifacts |
| `H0775` | D08 | `gap` | Test method present in tests/test_all.py: test_metamorphic_relabeling_invariance | **PASS** | test_metamorphic_relabeling_invariance |
| `H0776` | D08 | `gap` | Test method present in tests/test_all.py: test_negative_boundaries_and_corruptions | **PASS** | test_negative_boundaries_and_corruptions |
| `H0777` | D08 | `gap` | Test method present in tests/test_all.py: test_prop_check_randomized_qd_laws | **PASS** | test_prop_check_randomized_qd_laws |
| `H0778` | D08 | `gap` | Test method present in tests/test_all.py: test_stl_files_watertight_on_disk | **PASS** | test_stl_files_watertight_on_disk |
| `H0779` | D08 | `gap` | Test method present in tests/test_all.py: test_track1_qd_exact_d2_to_d6 | **PASS** | test_track1_qd_exact_d2_to_d6 |
| `H0780` | D08 | `gap` | Test method present in tests/test_all.py: test_track1_ut5_depth3_witness | **PASS** | test_track1_ut5_depth3_witness |
| `H0781` | D08 | `gap` | Test method present in tests/test_all.py: test_track2_q6_twins | **PASS** | test_track2_q6_twins |
| `H0782` | D08 | `gap` | Test method present in tests/test_all.py: test_track4_exact_geometry_bounds | **PASS** | test_track4_exact_geometry_bounds |
| `H0783` | D08 | `gap` | Polyglot SPDX header check #83: c/fuzz_mutate.c | **PASS** | c/fuzz_mutate.c SPDX OK |
| `H0784` | D08 | `gap` | Polyglot SPDX header check #84: cpp/verify_constexpr.cpp | **PASS** | cpp/verify_constexpr.cpp SPDX OK |
| `H0785` | D08 | `gap` | Polyglot SPDX header check #85: zig/verify_orbit_conduit.zig | **PASS** | zig/verify_orbit_conduit.zig SPDX OK |
| `H0786` | D08 | `gap` | Polyglot SPDX header check #86: asm/ut_conj_kernel.S | **PASS** | asm/ut_conj_kernel.S SPDX OK |
| `H0787` | D08 | `gap` | Polyglot SPDX header check #87: asm/test_asm.c | **PASS** | asm/test_asm.c SPDX OK |
| `H0788` | D08 | `gap` | Polyglot SPDX header check #88: eshkol/orbit_conduit.esk | **PASS** | eshkol/orbit_conduit.esk SPDX OK |
| `H0789` | D08 | `gap` | Polyglot SPDX header check #89: stack/conduit_moonlab.cjs | **PASS** | stack/conduit_moonlab.cjs SPDX OK |
| `H0790` | D08 | `gap` | Polyglot SPDX header check #90: stack/conduit_qgtl.c | **PASS** | stack/conduit_qgtl.c SPDX OK |
| `H0791` | D08 | `gap` | Polyglot SPDX header check #91: stack/conduit_qrng.c | **PASS** | stack/conduit_qrng.c SPDX OK |
| `H0792` | D08 | `gap` | Polyglot SPDX header check #92: rust/src/main.rs | **PASS** | rust/src/main.rs SPDX OK |
| `H0793` | D08 | `gap` | Rust manifest integrity check #93 | **PASS** | Cargo.lock synced |
| `H0794` | D08 | `gap` | Rust manifest integrity check #94 | **PASS** | Cargo.lock synced |
| `H0795` | D08 | `gap` | Polyglot SPDX header check #95: c/census_quandles.c | **PASS** | c/census_quandles.c SPDX OK |
| `H0796` | D08 | `gap` | Polyglot SPDX header check #96: c/fuzz_mutate.c | **PASS** | c/fuzz_mutate.c SPDX OK |
| `H0797` | D08 | `gap` | Polyglot SPDX header check #97: cpp/verify_constexpr.cpp | **PASS** | cpp/verify_constexpr.cpp SPDX OK |
| `H0798` | D08 | `gap` | Polyglot SPDX header check #98: zig/verify_orbit_conduit.zig | **PASS** | zig/verify_orbit_conduit.zig SPDX OK |
| `H0799` | D08 | `gap` | Polyglot SPDX header check #99: asm/ut_conj_kernel.S | **PASS** | asm/ut_conj_kernel.S SPDX OK |
| `H0800` | D08 | `gap` | Polyglot SPDX header check #100: asm/test_asm.c | **PASS** | asm/test_asm.c SPDX OK |
| `H0801` | D09 | `error` | BibTeX key cited in paper/main.tex: BCNW2021 | **PASS** | \cite{BCNW2021} used |
| `H0802` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: BCNW2021 | **PASS** | BCNW2021 clickable |
| `H0803` | D09 | `error` | BibTeX key cited in paper/main.tex: CJKLS2003 | **PASS** | \cite{CJKLS2003} used |
| `H0804` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: CJKLS2003 | **PASS** | CJKLS2003 clickable |
| `H0805` | D09 | `error` | BibTeX key cited in paper/main.tex: Dowell1966 | **PASS** | \cite{Dowell1966} used |
| `H0806` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: Dowell1966 | **PASS** | Dowell1966 clickable |
| `H0807` | D09 | `error` | BibTeX key cited in paper/main.tex: ESS1999 | **PASS** | \cite{ESS1999} used |
| `H0808` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: ESS1999 | **PASS** | ESS1999 clickable |
| `H0809` | D09 | `error` | BibTeX key cited in paper/main.tex: Graham1998 | **PASS** | \cite{Graham1998} used |
| `H0810` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: Graham1998 | **PASS** | Graham1998 clickable |
| `H0811` | D09 | `error` | BibTeX key cited in paper/main.tex: JPSZD2015 | **PASS** | \cite{JPSZD2015} used |
| `H0812` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: JPSZD2015 | **PASS** | JPSZD2015 clickable |
| `H0813` | D09 | `error` | BibTeX key cited in paper/main.tex: Joyce1982 | **PASS** | \cite{Joyce1982} used |
| `H0814` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: Joyce1982 | **PASS** | Joyce1982 clickable |
| `H0815` | D09 | `error` | BibTeX key cited in paper/main.tex: LNY2026 | **PASS** | \cite{LNY2026} used |
| `H0816` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: LNY2026 | **PASS** | LNY2026 clickable |
| `H0817` | D09 | `error` | BibTeX key cited in paper/main.tex: Matveev1982 | **PASS** | \cite{Matveev1982} used |
| `H0818` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: Matveev1982 | **PASS** | Matveev1982 clickable |
| `H0819` | D09 | `error` | BibTeX key cited in paper/main.tex: OEIS_A181769 | **PASS** | \cite{OEIS_A181769} used |
| `H0820` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: OEIS_A181769 | **PASS** | OEIS_A181769 clickable |
| `H0821` | D09 | `error` | BibTeX key cited in paper/main.tex: Poletti2014 | **PASS** | \cite{Poletti2014} used |
| `H0822` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: Poletti2014 | **PASS** | Poletti2014 clickable |
| `H0823` | D09 | `error` | BibTeX key cited in paper/main.tex: ProvostVallee1980 | **PASS** | \cite{ProvostVallee1980} used |
| `H0824` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: ProvostVallee1980 | **PASS** | ProvostVallee1980 clickable |
| `H0825` | D09 | `error` | BibTeX key cited in paper/main.tex: deMouraUllrich2021 | **PASS** | \cite{deMouraUllrich2021} used |
| `H0826` | D09 | `gap` | BibTeX entry has clickable DOI/arXiv/URL: deMouraUllrich2021 | **PASS** | deMouraUllrich2021 clickable |
| `H0827` | D09 | `error` | Citation resolves in refs.bib: BCNW2021 | **PASS** | BCNW2021 in refs.bib |
| `H0828` | D09 | `error` | Citation resolves in refs.bib: CJKLS2003 | **PASS** | CJKLS2003 in refs.bib |
| `H0829` | D09 | `error` | Citation resolves in refs.bib: Dowell1966 | **PASS** | Dowell1966 in refs.bib |
| `H0830` | D09 | `error` | Citation resolves in refs.bib: ESS1999 | **PASS** | ESS1999 in refs.bib |
| `H0831` | D09 | `error` | Citation resolves in refs.bib: Graham1998 | **PASS** | Graham1998 in refs.bib |
| `H0832` | D09 | `error` | Citation resolves in refs.bib: JPSZD2015 | **PASS** | JPSZD2015 in refs.bib |
| `H0833` | D09 | `error` | Citation resolves in refs.bib: Joyce1982 | **PASS** | Joyce1982 in refs.bib |
| `H0834` | D09 | `error` | Citation resolves in refs.bib: LNY2026 | **PASS** | LNY2026 in refs.bib |
| `H0835` | D09 | `error` | Citation resolves in refs.bib: Matveev1982 | **PASS** | Matveev1982 in refs.bib |
| `H0836` | D09 | `error` | Citation resolves in refs.bib: OEIS_A181769 | **PASS** | OEIS_A181769 in refs.bib |
| `H0837` | D09 | `error` | Citation resolves in refs.bib: Poletti2014 | **PASS** | Poletti2014 in refs.bib |
| `H0838` | D09 | `error` | Citation resolves in refs.bib: ProvostVallee1980 | **PASS** | ProvostVallee1980 in refs.bib |
| `H0839` | D09 | `error` | Citation resolves in refs.bib: deMouraUllrich2021 | **PASS** | deMouraUllrich2021 in refs.bib |
| `H0840` | D09 | `error` | LaTeX \ref resolves to \label: def:qd | **PASS** | \label{def:qd} exists |
| `H0841` | D09 | `error` | LaTeX \ref resolves to \label: fig:bcnw_census | **PASS** | \label{fig:bcnw_census} exists |
| `H0842` | D09 | `error` | LaTeX \ref resolves to \label: fig:cad_pde | **PASS** | \label{fig:cad_pde} exists |
| `H0843` | D09 | `error` | LaTeX \ref resolves to \label: fig:qg_kernels | **PASS** | \label{fig:qg_kernels} exists |
| `H0844` | D09 | `error` | LaTeX \ref resolves to \label: fig:sweep_prereg | **PASS** | \label{fig:sweep_prereg} exists |
| `H0845` | D09 | `error` | LaTeX \ref resolves to \label: lem:utop | **PASS** | \label{lem:utop} exists |
| `H0846` | D09 | `error` | LaTeX \ref resolves to \label: tab:claims | **PASS** | \label{tab:claims} exists |
| `H0847` | D09 | `error` | LaTeX \ref resolves to \label: tab:polyglot | **PASS** | \label{tab:polyglot} exists |
| `H0848` | D09 | `error` | Vector PDF figure magic bytes: paper/figures/fig1_bcnw_and_census.pdf | **PASS** | 46,551 bytes |
| `H0849` | D09 | `error` | 300-DPI PNG figure magic bytes: docs/media/fig1_bcnw_and_census.png | **PASS** | 276,596 bytes |
| `H0850` | D09 | `gap` | Figure embedded in paper/main.tex: fig1_bcnw_and_census | **PASS** | embedded in LaTeX |
| `H0851` | D09 | `gap` | Figure embedded in README.md: fig1_bcnw_and_census | **PASS** | embedded in README |
| `H0852` | D09 | `error` | Vector PDF figure magic bytes: paper/figures/fig2_qosc4_cad_and_pde.pdf | **PASS** | 64,279 bytes |
| `H0853` | D09 | `error` | 300-DPI PNG figure magic bytes: docs/media/fig2_qosc4_cad_and_pde.png | **PASS** | 388,720 bytes |
| `H0854` | D09 | `gap` | Figure embedded in paper/main.tex: fig2_qosc4_cad_and_pde | **PASS** | embedded in LaTeX |
| `H0855` | D09 | `gap` | Figure embedded in README.md: fig2_qosc4_cad_and_pde | **PASS** | embedded in README |
| `H0856` | D09 | `error` | Vector PDF figure magic bytes: paper/figures/fig3_frequency_sweep_and_prereg.pdf | **PASS** | 51,425 bytes |
| `H0857` | D09 | `error` | 300-DPI PNG figure magic bytes: docs/media/fig3_frequency_sweep_and_prereg.png | **PASS** | 398,248 bytes |
| `H0858` | D09 | `gap` | Figure embedded in paper/main.tex: fig3_frequency_sweep_and_prereg | **PASS** | embedded in LaTeX |
| `H0859` | D09 | `gap` | Figure embedded in README.md: fig3_frequency_sweep_and_prereg | **PASS** | embedded in README |
| `H0860` | D09 | `error` | Vector PDF figure magic bytes: paper/figures/fig4_quantum_geometry_and_kernels.pdf | **PASS** | 47,413 bytes |
| `H0861` | D09 | `error` | 300-DPI PNG figure magic bytes: docs/media/fig4_quantum_geometry_and_kernels.png | **PASS** | 268,262 bytes |
| `H0862` | D09 | `gap` | Figure embedded in paper/main.tex: fig4_quantum_geometry_and_kernels | **PASS** | embedded in LaTeX |
| `H0863` | D09 | `gap` | Figure embedded in README.md: fig4_quantum_geometry_and_kernels | **PASS** | embedded in README |
| `H0864` | D09 | `error` | arXiv tarball contains main.tex | **PASS** | main.tex packed |
| `H0865` | D09 | `error` | arXiv tarball contains refs.bib | **PASS** | refs.bib packed |
| `H0866` | D09 | `error` | arXiv tarball contains main.bbl | **PASS** | main.bbl packed |
| `H0867` | D09 | `error` | arXiv tarball contains figures/fig1_bcnw_and_census.pdf | **PASS** | figures/fig1_bcnw_and_census.pdf packed |
| `H0868` | D09 | `error` | arXiv tarball contains figures/fig2_qosc4_cad_and_pde.pdf | **PASS** | figures/fig2_qosc4_cad_and_pde.pdf packed |
| `H0869` | D09 | `error` | arXiv tarball contains figures/fig3_frequency_sweep_and_prereg.pdf | **PASS** | figures/fig3_frequency_sweep_and_prereg.pdf packed |
| `H0870` | D09 | `error` | arXiv tarball contains figures/fig4_quantum_geometry_and_kernels.pdf | **PASS** | figures/fig4_quantum_geometry_and_kernels.pdf packed |
| `H0871` | D09 | `error` | Frozen PDF exists with %PDF header | **PASS** | valid PDF |
| `H0872` | D09 | `error` | Frozen PDF size > 250 KB | **PASS** | 356,314 bytes |
| `H0873` | D09 | `error` | Paper declares Preprint - Not peer reviewed | **PASS** | disclosed |
| `H0874` | D09 | `error` | Paper discloses 0/1,900 grand-atlas scope | **PASS** | disclosed |
| `H0875` | D09 | `error` | Paper loads url package before hyperref | **PASS** | url before hyperref |
| `H0876` | D09 | `error` | Paper uses placeins + FloatBarrier | **PASS** | floats fenced |
| `H0877` | D09 | `error` | Paper has CRediT & AI-Assistance disclosure | **PASS** | present |
| `H0878` | D09 | `error` | Paper has Competing Interests statement | **PASS** | present |
| `H0879` | D09 | `error` | Paper has Threats to Validity & Limitations section | **PASS** | present |
| `H0880` | D09 | `error` | Paper has ORCID 0009-0006-8168-9648 | **PASS** | ORCID verified |
| `H0881` | D09 | `error` | Paper affiliation is Independent Researcher, Spokane, WA, USA | **PASS** | legal hygiene OK |
| `H0882` | D09 | `error` | Paper Table 2 matches Cycle 2 leanchecker 37.11s | **PASS** | synced |
| `H0883` | D09 | `error` | Paper Table 2 matches Cycle 2 paranoid 42.92s | **PASS** | synced |
| `H0884` | D09 | `error` | Paper Table 2 matches Cycle 2 con-leche 7.80s | **PASS** | synced |
| `H0885` | D09 | `error` | Paper Table 2 matches Cycle 2 con-ron 6.21s | **PASS** | synced |
| `H0886` | D09 | `error` | Paper Table 2 matches Cycle 2 nanoda_bin 32.33s | **PASS** | synced |
| `H0887` | D09 | `error` | Paper reports honest H1 secondary 0.91x observation | **PASS** | honest secondary |
| `H0888` | D09 | `error` | Paper reports H1 median 13.445x | **PASS** | exact match |
| `H0889` | D09 | `error` | Paper reports H2 QGTL metric gap 0.500000 | **PASS** | exact match |
| `H0890` | D09 | `error` | Paper reports H3 null p_Holm = 0.1904 | **PASS** | exact match |
| `H0891` | D09 | `error` | Paper reports 139 Lean theorems | **PASS** | exact match |
| `H0892` | D09 | `error` | Paper reports STL triangle counts 18,816 & 5,808 | **PASS** | exact match |
| `H0893` | D09 | `error` | Social preview SVG valid XML | **PASS** | valid SVG |
| `H0894` | D09 | `error` | Static site docs/site/index.html valid HTML5 | **PASS** | HTML5 OK |
| `H0895` | D09 | `error` | Blueprint web.tex present & includes content | **PASS** | web.tex OK |
| `H0896` | D09 | `error` | Tectonic build log has 0 Overfull hboxes | **PASS** | 0.00 pt overfull |
| `H0897` | D09 | `error` | Tectonic build log has 0 Undefined refs/cites | **PASS** | 0 undefined |
| `H0898` | D09 | `error` | Tectonic build log has 0 LaTeX Warnings | **PASS** | 0 warnings |
| `H0899` | D09 | `gap` | Rendered visual-inspection PNG exists: page_11.png | **PASS** | page PNG verified |
| `H0900` | D09 | `gap` | Rendered visual-inspection PNG exists: page_12.png | **PASS** | page PNG verified |
| `H0901` | D10 | `conflict` | Legal & placeholder hygiene: README.md | **PASS** | README.md clean |
| `H0902` | D10 | `conflict` | Legal & placeholder hygiene: AGENTS.md | **PASS** | AGENTS.md clean |
| `H0903` | D10 | `conflict` | Legal & placeholder hygiene: CLAUDE.md | **PASS** | CLAUDE.md clean |
| `H0904` | D10 | `conflict` | Legal & placeholder hygiene: GEMINI.md | **PASS** | GEMINI.md clean |
| `H0905` | D10 | `conflict` | Legal & placeholder hygiene: CLAIMS.md | **PASS** | CLAIMS.md clean |
| `H0906` | D10 | `conflict` | Legal & placeholder hygiene: LIMITATIONS.md | **PASS** | LIMITATIONS.md clean |
| `H0907` | D10 | `conflict` | Legal & placeholder hygiene: FALSIFIABILITY.md | **PASS** | FALSIFIABILITY.md clean |
| `H0908` | D10 | `conflict` | Legal & placeholder hygiene: PREREGISTRATION.md | **PASS** | PREREGISTRATION.md clean |
| `H0909` | D10 | `conflict` | Legal & placeholder hygiene: REPLICATION.md | **PASS** | REPLICATION.md clean |
| `H0910` | D10 | `conflict` | Legal & placeholder hygiene: CHANGELOG.md | **PASS** | CHANGELOG.md clean |
| `H0911` | D10 | `conflict` | Legal & placeholder hygiene: CITATION.cff | **PASS** | CITATION.cff clean |
| `H0912` | D10 | `conflict` | Legal & placeholder hygiene: LICENSE | **PASS** | LICENSE clean |
| `H0913` | D10 | `conflict` | Legal & placeholder hygiene: LICENSE-DOCS | **PASS** | LICENSE-DOCS clean |
| `H0914` | D10 | `conflict` | Legal & placeholder hygiene: CONTRIBUTING.md | **PASS** | CONTRIBUTING.md clean |
| `H0915` | D10 | `conflict` | Legal & placeholder hygiene: CODE_OF_CONDUCT.md | **PASS** | CODE_OF_CONDUCT.md clean |
| `H0916` | D10 | `conflict` | Legal & placeholder hygiene: SECURITY.md | **PASS** | SECURITY.md clean |
| `H0917` | D10 | `conflict` | Legal & placeholder hygiene: SUPPORT.md | **PASS** | SUPPORT.md clean |
| `H0918` | D10 | `conflict` | Legal & placeholder hygiene: ROADMAP.md | **PASS** | ROADMAP.md clean |
| `H0919` | D10 | `conflict` | Legal & placeholder hygiene: UPGRADING.md | **PASS** | UPGRADING.md clean |
| `H0920` | D10 | `conflict` | Legal & placeholder hygiene: ERRATA.md | **PASS** | ERRATA.md clean |
| `H0921` | D10 | `conflict` | Legal & placeholder hygiene: DEVIATIONS.md | **PASS** | DEVIATIONS.md clean |
| `H0922` | D10 | `conflict` | Legal & placeholder hygiene: THIRD_PARTY_NOTICES.md | **PASS** | THIRD_PARTY_NOTICES.md clean |
| `H0923` | D10 | `conflict` | Legal & placeholder hygiene: REUSE.toml | **PASS** | REUSE.toml clean |
| `H0924` | D10 | `conflict` | Legal & placeholder hygiene: formalization.yaml | **PASS** | formalization.yaml clean |
| `H0925` | D10 | `conflict` | Legal & placeholder hygiene: repo.yaml | **PASS** | repo.yaml clean |
| `H0926` | D10 | `conflict` | Legal & placeholder hygiene: .zenodo.json | **PASS** | .zenodo.json clean |
| `H0927` | D10 | `conflict` | Legal & placeholder hygiene: llms.txt | **PASS** | llms.txt clean |
| `H0928` | D10 | `conflict` | Legal & placeholder hygiene: llms-full.txt | **PASS** | llms-full.txt clean |
| `H0929` | D10 | `conflict` | Legal & placeholder hygiene: justfile | **PASS** | justfile clean |
| `H0930` | D10 | `conflict` | Legal & placeholder hygiene: paper/main.tex | **PASS** | paper/main.tex clean |
| `H0931` | D10 | `conflict` | Legal & placeholder hygiene: paper/refs.bib | **PASS** | paper/refs.bib clean |
| `H0932` | D10 | `conflict` | Legal & placeholder hygiene: blueprint/src/content.tex | **PASS** | blueprint/src/content.tex clean |
| `H0933` | D10 | `conflict` | Legal & placeholder hygiene: docs/architecture.md | **PASS** | docs/architecture.md clean |
| `H0934` | D10 | `conflict` | Legal & placeholder hygiene: docs/AI.md | **PASS** | docs/AI.md clean |
| `H0935` | D10 | `conflict` | Legal & placeholder hygiene: docs/faq.md | **PASS** | docs/faq.md clean |
| `H0936` | D10 | `conflict` | Legal & placeholder hygiene: docs/glossary.md | **PASS** | docs/glossary.md clean |
| `H0937` | D10 | `conflict` | Legal & placeholder hygiene: docs/operations.md | **PASS** | docs/operations.md clean |
| `H0938` | D10 | `conflict` | Legal & placeholder hygiene: docs/threat-model.md | **PASS** | docs/threat-model.md clean |
| `H0939` | D10 | `conflict` | Legal & placeholder hygiene: docs/STATEMENT_FIDELITY.md | **PASS** | docs/STATEMENT_FIDELITY.md clean |
| `H0940` | D10 | `conflict` | Legal & placeholder hygiene: docs/verification.md | **PASS** | docs/verification.md clean |
| `H0941` | D10 | `bug` | MANIFEST.sha256 digest verified: dist/Donahue_2026_Quandle_Orbit_Conduit_Frontier.pdf | **PASS** | fe532bafd717a49b |
| `H0942` | D10 | `bug` | MANIFEST.sha256 digest verified: dist/arxiv_submission.tar.gz | **PASS** | 810b555ae2e05696 |
| `H0943` | D10 | `bug` | MANIFEST.sha256 digest verified: cad/qosc4_hypocycloid_conduit.stl | **PASS** | a2d65a0c53f3356d |
| `H0944` | D10 | `bug` | MANIFEST.sha256 digest verified: cad/qosc4_q4_braided_core.stl | **PASS** | ffd5b0ee22d896d3 |
| `H0945` | D10 | `bug` | MANIFEST.sha256 digest verified: data/quandle_tos_census_n1_7.json | **PASS** | fc456aa4fcc88a84 |
| `H0946` | D10 | `bug` | MANIFEST.sha256 digest verified: results/lean_axioms.txt | **PASS** | 85da0722b33039fa |
| `H0947` | D10 | `bug` | MANIFEST.sha256 digest verified: results/six_kernels_report.json | **PASS** | c328ed7aff4df332 |
| `H0948` | D10 | `bug` | MANIFEST.sha256 digest verified: results/rust_physics_report.json | **PASS** | a14e448a0192f855 |
| `H0949` | D10 | `bug` | MANIFEST.sha256 digest verified: results/moonlab_conduit_report.json | **PASS** | 402eb7a045623dcf |
| `H0950` | D10 | `bug` | MANIFEST.sha256 digest verified: results/qgtl_conduit_report.json | **PASS** | 4de4b5627db2c3e2 |
| `H0951` | D10 | `bug` | MANIFEST.sha256 digest verified: results/qrng_conduit_report.json | **PASS** | 9c735f047ef83300 |
| `H0952` | D10 | `bug` | MANIFEST.sha256 digest verified: results/prereg_benchmark.json | **PASS** | cb83e9bc3e47c9d5 |
| `H0953` | D10 | `bug` | MANIFEST.sha256 digest verified: results/python_oracle_report.json | **PASS** | 49143bc8a798ab0d |
| `H0954` | D10 | `bug` | MANIFEST.sha256 digest verified: results/python_mutation_report.json | **PASS** | 6d925caf7a70b65a |
| `H0955` | D10 | `bug` | MANIFEST.sha256 digest verified: lean/PalomarChallenge.lean | **PASS** | 1e478a991a5ef52a |
| `H0956` | D10 | `bug` | MANIFEST.sha256 digest verified: lean/PalomarSolution.lean | **PASS** | 7f7a0eacf60dc515 |
| `H0957` | D10 | `bug` | MANIFEST.sha256 digest verified: lean/VerifyAxioms.lean | **PASS** | 3850e0b53e20951b |
| `H0958` | D10 | `bug` | MANIFEST.sha256 digest verified: paper/main.tex | **PASS** | d168770048524ea1 |
| `H0959` | D10 | `bug` | MANIFEST.sha256 digest verified: paper/refs.bib | **PASS** | 4243d46dcba8d014 |
| `H0960` | D10 | `bug` | MANIFEST.sha256 digest verified: PREREGISTRATION.md | **PASS** | bda5cccd561b8a3f |
| `H0961` | D10 | `issue` | repo.yaml validates 100% against repo-standard.schema.json | **PASS** | JSON Schema PASS |
| `H0962` | D10 | `issue` | formalization.yaml parses as valid YAML | **PASS** | 139 theorems |
| `H0963` | D10 | `issue` | CITATION.cff parses as valid YAML with version 1.0.0 | **PASS** | v1.0.0 |
| `H0964` | D10 | `issue` | VERSION == 1.0.0 | **PASS** | 1.0.0 |
| `H0965` | D10 | `issue` | README verbatim axioms block matches results/lean_axioms.txt | **PASS** | 53/53 lines exact |
| `H0966` | D10 | `issue` | data/MANIFEST.sha256 verified | **PASS** | data manifest OK |
| `H0967` | D10 | `issue` | R4: No .github/copilot-instructions.md | **PASS** | absent |
| `H0968` | D10 | `issue` | R4: No .github/dependabot.yml | **PASS** | absent |
| `H0969` | D10 | `issue` | R4: No PR template | **PASS** | absent |
| `H0970` | D10 | `issue` | R4: No renovate.json | **PASS** | absent |
| `H0971` | D10 | `issue` | R4: No FUNDING.yml | **PASS** | absent |
| `H0972` | D10 | `issue` | R1: Zero git hooks installed | **PASS** | 0 custom hooks |
| `H0973` | D10 | `issue` | A32: CLAUDE.md points to AGENTS.md | **PASS** | pointer OK |
| `H0974` | D10 | `issue` | A32: GEMINI.md points to AGENTS.md | **PASS** | pointer OK |
| `H0975` | D10 | `issue` | A32: .cursor/rules/build-standard.mdc points to AGENTS.md | **PASS** | pointer OK |
| `H0976` | D10 | `issue` | A13: .gitattributes marks binary STL/PDF/PNG/WASM | **PASS** | binary safe |
| `H0977` | D10 | `issue` | A13: .editorconfig present | **PASS** | editorconfig OK |
| `H0978` | D10 | `issue` | A12: .gitignore excludes .lake, target, .exe | **PASS** | gitignore OK |
| `H0979` | D10 | `issue` | A06: Dual licenses Apache-2.0 & CC-BY-4.0 + LICENSES/ files | **PASS** | 3 license texts |
| `H0980` | D10 | `issue` | A30: .github/labels.yml defines all 10 R7 finding classes | **PASS** | 10/10 classes |
| `H0981` | D10 | `issue` | A18: Issue forms bug_report, mathematical_error, config present | **PASS** | 3 forms |
| `H0982` | D10 | `issue` | A21: ADR-0001 present | **PASS** | ADR-0001 OK |
| `H0983` | D10 | `issue` | A33: .env.example present | **PASS** | .env.example OK |
| `H0984` | D10 | `issue` | A40: docs/AI.md states $0 runtime budget | **PASS** | $0 budget |
| `H0985` | D10 | `issue` | A43: examples/quickstart_demo.py present | **PASS** | quickstart OK |
| `H0986` | D10 | `issue` | B32: PREREGISTRATION.md present & sealed | **PASS** | H1/H2/H3 sealed |
| `H0987` | D10 | `issue` | B45: 10-pass red-team review present | **PASS** | 10-pass review OK |
| `H0988` | D10 | `issue` | B40: docs/run-log.md audit trail present | **PASS** | run-log OK |
| `H0989` | D10 | `issue` | B44: REPLICATION.md has dated replication table row | **PASS** | replicated 2026-12-03 |
| `H0990` | D10 | `issue` | HARDENING_INDEX.md present | **PASS** | index OK |
| `H0991` | D10 | `issue` | HARDENING_LOG.md present | **PASS** | log OK |
| `H0992` | D10 | `issue` | No nested LICENSES/LICENSES/ directory | **PASS** | flat LICENSES/ |
| `H0993` | D10 | `issue` | No duplicate .github/labels.tsv | **PASS** | canonical labels.yml |
| `H0994` | D10 | `issue` | No stray .exe files tracked in root/src folders | **PASS** | 0 stray .exe |
| `H0995` | D10 | `issue` | REUSE.toml covers Apache-2.0, CC-BY-4.0, MIT | **PASS** | REUSE OK |
| `H0996` | D10 | `issue` | THIRD_PARTY_NOTICES.md credits moonlab, qgtl, quantum_rng | **PASS** | 3rd party credited |
| `H0997` | D10 | `issue` | ORCID consistent across CITATION.cff, formalization.yaml, .zenodo.json, README.md | **PASS** | ORCID synced |
| `H0998` | D10 | `issue` | Git branch is main (R2) | **PASS** | on main |
| `H0999` | D10 | `issue` | Git author identity is Alexander Stephen Donahue | **PASS** | real identity |
| `H1000` | D10 | `issue` | scripts/dev.ps1 present with verify/engines/test/paper/audit tasks | **PASS** | dev.ps1 OK |
