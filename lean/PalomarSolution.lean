module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import Challenge
public import Solution

/-!
# Palomar Verified Solution Entry Point (`PalomarSolution`)

Provides exact proof witnesses matching `PalomarChallenge.lean` identically for
six-kernel verification (`lean`, `leanchecker`, `leanchecker-paranoid`, `con-leche`,
`con-ron`, `nanoda_bin`) and `lake comparator --paranoid`.
-/

namespace Palomar

@[expose] public section

theorem track1_bcnw_question525_unbounded : Challenge.Track1_BCNW_Question525_Unbounded :=
  Solution.track1_bcnw_question525_unbounded

theorem track2a_tmn_recognizable : Challenge.Track2A_Tmn_Recognizable :=
  Solution.track2a_tmn_recognizable

theorem track2b_height2_and_height3_nonrecognizable :
    Challenge.Track2B_Height2_And_Height3_NonRecognizable :=
  Solution.track2b_height2_and_height3_nonrecognizable

theorem track3_quadirectional_ybe_conduit : Challenge.Track3_Quadirectional_YBE_Conduit :=
  Solution.track3_quadirectional_ybe_conduit

theorem track4_noncircular_conduit_bounds : Challenge.Track4_NonCircular_Conduit_Bounds :=
  Solution.track4_noncircular_conduit_bounds

theorem track5_open_height3_reduction : Challenge.Track5_Open_Height3_Reduction :=
  Solution.track5_open_height3_reduction

end

end Palomar
