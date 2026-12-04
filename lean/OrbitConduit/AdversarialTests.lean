module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import OrbitConduit.Basic
public import OrbitConduit.UTTransvection
public import OrbitConduit.OrbitSeriesTree
public import OrbitConduit.GeometryBounds

/-!
# Track 5B: Adversarial Refutations & Soundness Tests

Explicit theorems refuting deliberately false/weakened statements (Playbook v1.3 Gate 12):
1. `refute_quasitrivial_implies_2reductive`: Refutes the naive belief that quasi-trivial
   (`tOS₂`) implies 2-reductive (counterexample: `Q_4`, order 12).
2. `refute_quasitrivial_reductivity_bounded_by_5`: Refutes `∀ Q ∈ tOS₂, IsReductive Q 5`
   (counterexample: `Q_7`, order 192, which is in `tOS₂` and NOT 5-reductive!).
3. `refute_all_height2_recognizable`: Refutes recognizability of height-2 trees with 3 orbits.
4. `refute_all_height3_recognizable`: Refutes recognizability of height-3 trees (`Q6A ≄ Q6B`).
5. `refute_circle_packing_beats_91pct`: Refutes `π/(2√3) ≥ 91/100` and `η₇ ≥ 78/100`.
-/

namespace OrbitConduit.AdversarialTests

@[expose] public section

theorem refute_quasitrivial_implies_2reductive :
    ¬ (∀ (d : Nat), IsQuandle (@UTTransvection.utOp d) →
        IsQuasiTrivial (@UTTransvection.utOp d) → IsReductive (@UTTransvection.utOp d) 2) := by
  intro hall
  exact UTTransvection.utOp_not_reductive_below 4 (by omega)
    (hall 4 (UTTransvection.utOp_isQuandle 4) (UTTransvection.utOp_isQuasiTrivial 4))

theorem refute_quasitrivial_reductivity_bounded_by_5 :
    ¬ (∀ (d : Nat), IsQuandle (@UTTransvection.utOp d) →
        IsQuasiTrivial (@UTTransvection.utOp d) → IsReductive (@UTTransvection.utOp d) 5) := by
  intro hall
  exact UTTransvection.utOp_not_reductive_below 7 (by omega)
    (hall 7 (UTTransvection.utOp_isQuandle 7) (UTTransvection.utOp_isQuasiTrivial 7))

theorem refute_all_height2_recognizable :
    ∃ (k : Nat) (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i),
      3 ≤ k ∧
      IsQuandle (OrbitSeriesTree.starMinOp sizes hpos) ∧
      IsQuandle (OrbitSeriesTree.starFullOp sizes hpos) ∧
      ¬ Nonempty (QuandleIso (OrbitSeriesTree.starMinOp sizes hpos)
                             (OrbitSeriesTree.starFullOp sizes hpos)) := by
  let sizes : Fin 3 → Nat := fun i => if i.val = 0 then 2 else 1
  have hpos : ∀ i : Fin 3, 0 < sizes i := by
    intro i; dsimp only [sizes]; split <;> omega
  exact ⟨3, sizes, hpos, by omega,
    OrbitSeriesTree.starMin_isQuandle sizes hpos,
    OrbitSeriesTree.starFull_isQuandle sizes hpos,
    OrbitSeriesTree.height2_ge3_orbits_not_recognizable (by omega) sizes hpos (by decide)⟩

theorem refute_all_height3_recognizable :
    IsQuandle OrbitSeriesTree.q6A_op ∧
    IsQuandle OrbitSeriesTree.q6B_op ∧
    ¬ Nonempty (QuandleIso OrbitSeriesTree.q6A_op OrbitSeriesTree.q6B_op) :=
  ⟨OrbitSeriesTree.q6A_isQuandle, OrbitSeriesTree.q6B_isQuandle,
   OrbitSeriesTree.q6_height3_twins_not_iso⟩

theorem refute_circle_packing_beats_91pct :
    ¬ (91 * (2 * 17320) ≤ 31416 * 100) ∧
    ¬ GeometryBounds.PosRat.le ⟨78, 100, by omega⟩ GeometryBounds.etaCircle7 := by
  refine ⟨by decide, ?_⟩
  intro h
  unfold GeometryBounds.PosRat.le GeometryBounds.etaCircle7 at h
  dsimp only at h
  omega

end

end OrbitConduit.AdversarialTests
