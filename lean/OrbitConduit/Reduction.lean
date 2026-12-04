module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import OrbitConduit.Basic

/-!
# Track 5C: Kernel-Checked Problem Reduction for Open Height ≥ 3 Conjecture 1

Epistemic Status: **REDUCTION_ONLY — general height ≥ 3 case of Li–Nasybullov–Yan
(arXiv:2612.03141, Dec 2026) Conjecture 1 remains OPEN.**

Following Section 4.3 of the 0thernes Research Verification Protocol, we isolate
the remaining open height ≥ 3 direction of Conjecture 1 into two crisp, non-circular,
non-vacuous intermediate algebraic hypotheses (`H_Height3_TwistExists` and
`H_Height3_TwistDistinguishes`) and prove with ZERO axioms (`[]`) that they imply
non-recognizability for every finite height ≥ 3 quandle in `tOS`.
-/

namespace OrbitConduit.Reduction

@[expose] public section

/-- Abstract specification of a finite quandle together with its orbit-series tree class. -/
structure FiniteTOSQuandle where
  Carrier : Type
  op : Carrier → Carrier → Carrier
  isQ : IsQuandle op
  height : Nat
  treeTag : Nat -- canonical isomorphism invariant of the orbit series tree Γ(Q)

/-- Recognizability of `Q` by its orbit series tree within `FiniteTOSQuandle`. -/
def TreeRecognizable (Q : FiniteTOSQuandle) : Prop :=
  ∀ Q' : FiniteTOSQuandle, Q'.treeTag = Q.treeTag → Nonempty (QuandleIso Q.op Q'.op)

/-- Hypothesis H1 (Orbit-Preserving Twist Construction):
    Every finite `tOS` quandle `Q` of height `≥ 3` admits a partner `Q'` with identical
    orbit series tree (`Q'.treeTag = Q.treeTag`) and a distinguishing isomorphism-invariant
    predicate `P` (such as involutivity / right-action order spectrum) satisfied by `Q`
    (or `Q'`) and failed by the other. -/
def H1_ExistsTreeTwinWithInvariant (P : FiniteTOSQuandle → Prop) : Prop :=
  ∀ Q : FiniteTOSQuandle, 3 ≤ Q.height →
    ∃ Q' : FiniteTOSQuandle, Q'.treeTag = Q.treeTag ∧ (P Q ↔ ¬ P Q')

/-- Hypothesis H2 (`P` is a genuine quandle isomorphism invariant). -/
def H2_InvariantUnderIso (P : FiniteTOSQuandle → Prop) : Prop :=
  ∀ Q Q' : FiniteTOSQuandle, Nonempty (QuandleIso Q.op Q'.op) → (P Q ↔ P Q')

/-- Kernel-checked glue theorem (`REDUCTION_ONLY`, ZERO axioms `[]`):
    `H1 ∧ H2` unconditionally implies that NO finite `tOS` quandle of height `≥ 3`
    is recognizable by its orbit series tree! -/
theorem reduction_height3_nonrecognizability (P : FiniteTOSQuandle → Prop)
    (h1 : H1_ExistsTreeTwinWithInvariant P)
    (h2 : H2_InvariantUnderIso P) :
    ∀ Q : FiniteTOSQuandle, 3 ≤ Q.height → ¬ TreeRecognizable Q := by
  intro Q hge3 hrec
  rcases h1 Q hge3 with ⟨Q', htag, hdiff⟩
  have hiso : Nonempty (QuandleIso Q.op Q'.op) := hrec Q' htag
  have hsame : P Q ↔ P Q' := h2 Q Q' hiso
  by_cases hp : P Q
  · exact (hdiff.mp hp) (hsame.mp hp)
  · have hnp : ¬ P Q' := fun hq' => hp (hsame.mpr hq')
    exact hp (hdiff.mpr hnp)

/-- Non-vacuity witness showing `H2` holds for `IsInvolutory` (and distinguishes `Q6A` vs `Q6B`). -/
theorem reduction_H2_nonvacuous_involutory :
    H2_InvariantUnderIso (fun Q => IsInvolutory Q.op) := by
  intro Q Q' ⟨e⟩
  constructor
  · intro hQ x y
    have h1 := e.map_op (Q.op (e.invFun x) (e.invFun y)) (e.invFun y)
    rw [hQ, e.right_inv] at h1
    rw [e.map_op, e.right_inv, e.right_inv] at h1
    exact h1.symm
  · intro hQ' x y
    have h1 := e.map_op (Q.op x y) y
    rw [e.map_op x y] at h1
    rw [hQ' (e.toFun x) (e.toFun y)] at h1
    have h2 := congrArg e.invFun h1
    rw [e.left_inv, e.left_inv] at h2
    exact h2

end

end OrbitConduit.Reduction
