<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# AGENTS.md — Canonical Agent Instructions

This repository implements **Quandle Orbit Series, Unbounded Reductivity, and Non-Circular Quadirectional Quantum-Topological Conduits** (`quandle-orbit-conduit-frontier`), governed by the **Build Standard for LLMs v1.2.0** (`docs/build-standard.md`).

## Hard Rules (R1–R8)

- **R1:** Nothing may gate, block, or slow a commit or push (no git hooks, no signed commits/tags, no branch protection).
- **R2:** Commit and push straight to `main`. No PRs or feature branches.
- **R3:** CI is strictly informational.
- **R4:** No Dependabot/Renovate, no PR templates, no Copilot instructions.
- **R5:** Lean one-person AI-native workflow; prefer direct verifiable scripts over ceremony.
- **R6:** Never fabricate numbers, citations, badges, or runs. Label floating-point simulations `numerical_approximation`.
- **R7:** Classify every audit finding as exactly one of: `bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`.
- **R8:** Precedence: owner instruction -> R1–R8 -> Build Standard v1.2.0 -> ecosystem conventions.

## Canonical Author & Identity Hygiene

- **Author:** Alexander Stephen Donahue (`Alexander S. Donahue`), ORCID `0009-0006-8168-9648`
- **Affiliation:** Independent Researcher, Spokane, WA, USA (do NOT assert an unformed LLC entity).
- **License:** Dual open — `Apache-2.0` for code (`LICENSE`), `CC-BY-4.0` for manuscripts and docs (`LICENSE-DOCS`), upstream `MIT` preserved for unmodified classical stack files in `third_party/`.

## Verification Commands

- Lean 4.35.0 (zero-Mathlib, 6 independent kernels): `python scripts/verify_six_kernels.py`
- Full Python oracle & test suite: `python tests/test_all.py`
- Rust zero-unsafe physics/CAD/quandle verifier: `cd rust && cargo clippy --all-targets -- -D warnings && cargo test --release && cargo run --release`
- Polyglot suite (Zig, C11, C++20, x86-64 ASM, Eshkol, Moonlab/QGTL/QRNG): `pwsh scripts/dev.ps1 polyglot`
- AMS-LaTeX manuscript via Tectonic: `pwsh scripts/dev.ps1 paper`
- Build Standard v1.2.0 audit: `pwsh scripts/Audit-Repo.ps1 -Path .`
