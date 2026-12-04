<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Contributing

Thank you for contributing to `quandle-orbit-conduit-frontier`.

## Standards & Verification Requirements
1. **Zero `sorry` / zero custom axioms:** Any Lean 4.35.0 change must compile cleanly under `lake build --wfail` with zero Mathlib dependencies and pass all 6 independent kernels via `python3 scripts/verify_six_kernels.py`.
2. **Polyglot cleanliness:** Rust must keep `#![forbid(unsafe_code)]` and pass `cargo clippy --all-targets -- -D warnings`; C11/C++20 must pass `-Wall -Wextra -Werror`.
3. **Axiom & ledger synchronization:** Keep `README.md` synchronized with `results/lean_axioms.txt` (`python3 scripts/check_readme_axioms.py`) and update `CLAIMS.md` / `LIMITATIONS.md` whenever claims change.
4. **Epistemic honesty:** Label all floating-point/PDE/CAD/Moonlab/QGTL/QRNG code explicitly as `numerical_approximation`, separate from the Lean trust base.
5. **Workflow (`R1`–`R4`):** Work directly on `main` (CI is informational; no required status checks or git hooks). Classify review findings under the 10-class Build Standard v1.2.0 taxonomy (`bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`).
