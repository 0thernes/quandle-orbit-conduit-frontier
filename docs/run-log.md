<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Verification Run Log (Audit Trail)

| Timestamp (PT) | Stage / Command | Key Observed Output | Status |
|---|---|---|---|
| 2026-12-03 17:32 | Initial isolated repo scaffold & `PREREGISTRATION.md` sealed | Commit `7360ff5` on `main` prior to any stochastic runs | **PASS** |
| 2026-12-03 17:53 | `lake build --wfail` (Lean 4.35.0, zero Mathlib) | 17/17 jobs built, 0 errors, 0 warnings, 139 theorems | **PASS** |
| 2026-12-03 17:59 | `python scripts/verify_six_kernels.py` | 6/6 kernels PASS, 45/45 axioms clean, 6/6 Palomar sigs match, live tamper rejected | **PASS** |
| 2026-12-03 18:01 | `cargo clippy -- -D warnings && cargo test --release && cargo run --release` | 0 warnings, 5/5 tests, PDE `3.98x`/`13.40x`, STLs `18,816` & `5,808` tris watertight | **PASS** |
| 2026-12-03 18:07 | ISO C11 census + fuzz/mutate, C++20 constexpr, x86-64 ASM, Zig 0.17.0 | OEIS A181769 `1,1,3,7,22,73,298`, 100k fuzz, 6/6 C11 mutants, 6/6 C++20, 7,585 ASM pairs, 4,096 Zig YBE | **PASS** |
| 2026-12-03 18:09 | Native LLVM Eshkol v1.3.6-evolve, Moonlab WASM, QGTL C11, QRNG C11, `run_prereg_benchmark.py` | Eshkol PASS, Moonlab `0.00e+0` QYBE, QGTL `Δg=0.5000`, QRNG KAT exact, H1 `13.445x`, H2 `0.5000`, H3 null `p=0.1904` | **PASS** |
| 2026-12-03 18:12 | `oracle.py`, `quickstart_demo.py`, `test_all.py`, `mutation_check.py`, `generate_figures.py` | 9/9 tests, 6/6 (100%) Python mutants killed, 4 figures visually inspected & polished | **PASS** |
| 2026-12-03 18:22 | `tectonic -X compile main.tex` + clean-room `arxiv_submission.tar.gz` + 12-page visual audit | 12 pages, 0 warnings, 0.00 pt overfull, all 13 clickable DOIs/arXivs, clean-room PDF verified | **PASS** |
