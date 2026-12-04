<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Threat Model & Epistemic Integrity Model

Because `quandle-orbit-conduit-frontier` is an offline formal verification and scientific computing repository, the primary threats are **epistemic corruption, soundness loopholes, silent metric drift, and supply-chain tampering** rather than network intrusion.

| Threat Vector | Failure Mode | Concrete Mitigation Implemented |
|---|---|---|
| **T1: Formal Proof Loophole** | `sorry`, `admit`, `native_decide`, custom `axiom`, or vacuous hypotheses | Zero-Mathlib Lean 4.35.0; `VerifyAxioms.lean` strict audit; 6/6 independent kernels (`lean`, `leanchecker`, `paranoid`, `con-leche`, `con-ron`, `nanoda_bin`); `NonVacuity.lean` & `AdversarialTests.lean`; live negative tamper gate. |
| **T2: Statement-Fidelity Drift** | Lean signature proves a weaker or altered version of the published conjecture | Line-by-line audit in `docs/STATEMENT_FIDELITY.md`; exact signature lock between `PalomarChallenge.lean` and `PalomarSolution.lean` (`Gate 2`). |
| **T3: Single-Implementation Bug** | Subtle bitmask or permutation bug hidden in one language | Differential cross-checking across 9 independent languages/stacks (Lean, Rust, C11, C++20, Zig, x86-64 ASM, Eshkol, Node.js Moonlab/QGTL/QRNG, Python) + 100% mutation kill rate in both C11 (6/6) and Python (6/6). |
| **T4: HARKing / P-Hacking** | Changing hypotheses or seeds after inspecting stochastic runs | Sealed `PREREGISTRATION.md` committed (`7360ff5`) prior to any stochastic execution; fixed $N=64$ seeds `1000..1063`; Holm–Bonferroni correction; honest H3 null control & honest secondary metric reporting (`DEVIATIONS.md`). |
| **T5: README / Artifact Drift** | Published PDF, STL, or README diverges from live kernel outputs | `scripts/check_readme_axioms.py` enforces verbatim axiom match; `MANIFEST.sha256` & `data/MANIFEST.sha256` pin SHA-256 digests; clean-room `arxiv_submission.tar.gz` recompile check. |
| **T6: Secret / Memory Safety** | Committed credentials or C memory corruption | Safe Rust `#![forbid(unsafe_code)]`; ISO C11 `-Wall -Wextra -Werror -Wshadow` + Linux ASan/UBSan in CI; report-only `gitleaks` scan; zero credentials stored. |
