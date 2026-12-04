-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue
import OrbitConduit
import PalomarSolution

-- Headline Palomar targets (all 6)
#print axioms Palomar.track1_bcnw_question525_unbounded
#print axioms Palomar.track2a_tmn_recognizable
#print axioms Palomar.track2b_height2_and_height3_nonrecognizable
#print axioms Palomar.track3_quadirectional_ybe_conduit
#print axioms Palomar.track4_noncircular_conduit_bounds
#print axioms Palomar.track5_open_height3_reduction

-- Track 1: BCNW (2021) Question 5.25 Part 2 Resolution
#print axioms OrbitConduit.UTTransvection.utOp_isQuandle
#print axioms OrbitConduit.UTTransvection.utOp_isTwoLocallyReductive
#print axioms OrbitConduit.UTTransvection.utOp_isQuasiTrivial
#print axioms OrbitConduit.UTTransvection.utOp_not_reductive_below
#print axioms OrbitConduit.UTTransvection.utOp_is_reductive_exact
#print axioms OrbitConduit.UTTransvection.utAll_length
#print axioms OrbitConduit.UTTransvection.utAll_complete
#print axioms OrbitConduit.UTTransvection.bcnw_question_5_25_part2_unbounded

-- Track 2: Li–Nasybullov–Yan (Dec 2026) Conjecture 1 Resolution (Height ≤ 2 + Height-3 Twins)
#print axioms OrbitConduit.OrbitSeriesTree.trivial_recognizable
#print axioms OrbitConduit.OrbitSeriesTree.bicyclic_Tmn_recognizable
#print axioms OrbitConduit.OrbitSeriesTree.height2_ge3_orbits_not_recognizable
#print axioms OrbitConduit.OrbitSeriesTree.q6_height3_twins_not_iso
#print axioms OrbitConduit.OrbitSeriesTree.q6_twins_identical_orbits_and_subquandles
#print axioms OrbitConduit.central_orbit_twist_isQuandle

-- Track 3: Quadirectional Yang–Baxter Conduit Algebra
#print axioms OrbitConduit.QuadirectionalYBE.constructiveQuandle_iff_yangBaxter
#print axioms OrbitConduit.QuadirectionalYBE.phaseTwisted_ybe_holds
#print axioms OrbitConduit.QuadirectionalYBE.quadirectional_channel_bijection
#print axioms OrbitConduit.QuadirectionalYBE.quadirectional_zero_backscatter_and_ybe
#print axioms OrbitConduit.QuadirectionalYBE.orbit_cyclic_homogenization
#print axioms OrbitConduit.QuadirectionalYBE.utConduit_zero_intra_orbit_crosstalk

-- Track 4: Non-Circular Conduit Geometry & Skin-Effect / Velocity Bounds
#print axioms OrbitConduit.GeometryBounds.circle_packing_n3_strict_ceiling
#print axioms OrbitConduit.GeometryBounds.circle_packing_n4_strict_ceiling
#print axioms OrbitConduit.GeometryBounds.circle_packing_asymptotic_hex_ceiling
#print axioms OrbitConduit.GeometryBounds.conformal_voronoi_dominates_circles
#print axioms OrbitConduit.GeometryBounds.skin_effect_lamellar_amplification
#print axioms OrbitConduit.GeometryBounds.hollow_core_velocity_leap
#print axioms OrbitConduit.GeometryBounds.combined_conduit_paradigm_leap

-- Track 5: Non-Vacuity, Adversarial Tests, and Open Height ≥ 3 Reduction
#print axioms OrbitConduit.NonVacuity.nonvacuity_track1_Q4
#print axioms OrbitConduit.NonVacuity.nonvacuity_track2_T23
#print axioms OrbitConduit.NonVacuity.nonvacuity_track2_height2_order4
#print axioms OrbitConduit.NonVacuity.nonvacuity_track3_cocycle_and_quad48
#print axioms OrbitConduit.NonVacuity.nonvacuity_track4_conduit_params
#print axioms OrbitConduit.AdversarialTests.refute_quasitrivial_implies_2reductive
#print axioms OrbitConduit.AdversarialTests.refute_quasitrivial_reductivity_bounded_by_5
#print axioms OrbitConduit.AdversarialTests.refute_all_height2_recognizable
#print axioms OrbitConduit.AdversarialTests.refute_all_height3_recognizable
#print axioms OrbitConduit.AdversarialTests.refute_circle_packing_beats_91pct
#print axioms OrbitConduit.Reduction.reduction_height3_nonrecognizability
#print axioms OrbitConduit.Reduction.reduction_H2_nonvacuous_involutory
