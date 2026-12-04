<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# AI Usage, Runtime Budget, and Verification Disclosure

## Runtime AI Components & Budget
- **Runtime AI models shipped or called:** **None (`0`).**
- **Runtime API/inference budget:** **`$0.00 / run`** (all Lean proofs, Rust PDE/CAD, C11/C++20/Zig/ASM/Eshkol verifiers, Moonlab/QGTL/QRNG, and Python tests run 100% deterministically offline with zero LLM API calls).

## Development-Time AI Assistance Disclosure
In accordance with scholarly transparency policies (Playbook v1.3):
- Large language model coding and formalization assistants (Antigravity / Gemini) assisted extensively with Lean 4 tactic authoring, polyglot code implementation, PDE/CAD scripting, and manuscript LaTeX drafting under direct human authorship and oversight by Alexander Stephen Donahue.
- **Trust boundary:** No mathematical claim rests on AI output. Every formal theorem is mechanically verified by 6/6 independent Lean 4.35.0 type-checking kernels (`results/six_kernels_report.json`), every finite census matches OEIS A181769 (`data/quandle_tos_census_n1_7.json`), every empirical number is computed directly by executed code (`results/*.json`), and every cited DOI/arXiv ID was independently live-verified.
