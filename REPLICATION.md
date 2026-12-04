<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Replication Protocol

This protocol enables any independent researcher to reproduce every formal proof, multi-kernel check, polyglot binary, STL CAD mesh, pre-registered empirical result, figure, and compiled PDF from a clean clone.

## 1. Prerequisites (Pinned Toolchains)

| Tool | Verified Version | Purpose |
|---|---|---|
| Lean 4 | `leanprover/lean4:v4.35.0` (`lean/lean-toolchain`) | 139 formal theorems + 6 independent kernels |
| Rust | `rustc 1.94.1` / `cargo` (`rust/Cargo.lock`) | Safe verifier, 2D Helmholtz PDE, STL CAD |
| GCC / G++ | `16.1.0` (ISO C11 / C++20 / GAS x86-64) | OEIS A181769 census, fuzz/mutate, constexpr, ASM, QGTL, QRNG |
| Zig | `0.17.0` | Native `Q_2..Q_6` & 4-sector YBE verifier |
| Eshkol | `v1.3.6-evolve` (`eshkol-run`) | Native LLVM symbolic/numeric companion |
| Node.js | `v20+` | Classical CPU Moonlab WASM simulation |
| Python | `3.12+` (`matplotlib`, `numpy`, `pypdfium2`, `Pillow`) | Oracle, tests, mutation suite, figures, benchmarks |
| Tectonic | `0.17.0` | AMS-LaTeX monograph & clean-room arXiv compilation |

## 2. Clean-Clone End-to-End Commands

```bash
# 1. Formal Lean 4.35.0 build + all 6 independent kernels + live negative tamper gate
python3 scripts/verify_six_kernels.py
python3 scripts/check_readme_axioms.py

# 2. Polyglot engines (Rust, C11, C++20, Zig, x86-64 ASM, Eshkol, Moonlab, QGTL, QRNG)
just polyglot   # or: pwsh scripts/dev.ps1 engines

# 3. Pre-registered N=64 benchmark (PREREGISTRATION.md) + Python oracle + test & mutation suites
python3 scripts/run_prereg_benchmark.py
python3 reference/oracle.py
python3 examples/quickstart_demo.py
python3 tests/test_all.py
python3 scripts/mutation_check.py

# 4. Figures, AMS-LaTeX monograph, and cryptographic hash manifest
python3 python/generate_figures.py
cd paper && tectonic -X compile main.tex --outdir build --keep-intermediates --keep-logs
pwsh scripts/Audit-Repo.ps1 -Path .
```

## 3. Replication Log

| Date | Replicator | Platform | Outcome | Notes |
|---|---|---|---|---|
| 2026-12-03 | Alexander Stephen Donahue (author clean replay) | Windows 11 x64 (`Lean 4.35.0`, `Rust 1.94.1`, `GCC 16.1.0`, `Zig 0.17.0`, `Eshkol 1.3.6-evolve`, `Tectonic 0.17.0`) | **PASS** | 6/6 Lean kernels, 9/9 languages, 6/6 C11 & 6/6 Python mutants killed, 12-page PDF 0 warnings, clean-room arXiv tarball verified. |
