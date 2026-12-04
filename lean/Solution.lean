module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import Challenge
public import OrbitConduit

/-!
# Verified Solutions (`Solution`)

Discharges every proposition declared in `Challenge` with zero `sorry`, zero
`native_decide`, zero custom axioms, and zero `Classical.choice`!
-/

namespace Solution

@[expose] public section

theorem track1_bcnw_question525_unbounded : Challenge.Track1_BCNW_Question525_Unbounded := by
  refine ⟨OrbitConduit.UTTransvection.bcnw_question_5_25_part2_unbounded, ?_⟩
  intro d hd
  exact ⟨OrbitConduit.UTTransvection.utOp_is_reductive_exact d (by omega),
         OrbitConduit.UTTransvection.utOp_not_reductive_below d hd,
         OrbitConduit.UTTransvection.utAll_length d⟩

theorem track2a_tmn_recognizable : Challenge.Track2A_Tmn_Recognizable :=
  fun hm hn op hq hAA hBB hAB hBA hOA hOB =>
    OrbitConduit.OrbitSeriesTree.bicyclic_Tmn_recognizable hm hn op hq hAA hBB hAB hBA hOA hOB

theorem track2b_height2_and_height3_nonrecognizable :
    Challenge.Track2B_Height2_And_Height3_NonRecognizable := by
  refine ⟨?_, OrbitConduit.OrbitSeriesTree.q6A_isQuandle,
    OrbitConduit.OrbitSeriesTree.q6B_isQuandle,
    OrbitConduit.OrbitSeriesTree.q6_height3_twins_not_iso⟩
  intro k hk sizes hpos hge2
  exact ⟨OrbitConduit.OrbitSeriesTree.starMin_isQuandle sizes hpos,
         OrbitConduit.OrbitSeriesTree.starFull_isQuandle sizes hpos,
         OrbitConduit.OrbitSeriesTree.height2_ge3_orbits_not_recognizable hk sizes hpos hge2⟩

theorem track3_quadirectional_ybe_conduit : Challenge.Track3_Quadirectional_YBE_Conduit := by
  refine ⟨fun d => (OrbitConduit.QuadirectionalYBE.utConduit_constructive_ybe d).2,
          fun n => OrbitConduit.QuadirectionalYBE.quadirectional_channel_bijection n,
          fun d x y h => OrbitConduit.QuadirectionalYBE.utConduit_zero_intra_orbit_crosstalk d x y h⟩

theorem track4_noncircular_conduit_bounds : Challenge.Track4_NonCircular_Conduit_Bounds :=
  ⟨OrbitConduit.GeometryBounds.circle_packing_n3_strict_ceiling,
   OrbitConduit.GeometryBounds.circle_packing_n4_strict_ceiling,
   OrbitConduit.GeometryBounds.circle_packing_asymptotic_hex_ceiling,
   OrbitConduit.GeometryBounds.hollow_core_velocity_leap.1,
   OrbitConduit.GeometryBounds.combined_conduit_paradigm_leap⟩

theorem track5_open_height3_reduction : Challenge.Track5_Open_Height3_Reduction :=
  OrbitConduit.Reduction.reduction_height3_nonrecognizability

end

end Solution
