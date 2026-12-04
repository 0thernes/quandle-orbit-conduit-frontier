<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Verification Summary & Kernel Assurance Log

## 1. Six Independent Lean 4.35.0 Type-Checking Kernels (`results/six_kernels_report.json`)

| # | Kernel Binary | Implementation | Declarations / Jobs | Elapsed | Verdict |
|---|---|---|---|---|---|
| 1 | `lean` (`lake build --wfail`) | Reference C++ kernel | 17 jobs, 139 theorems, 0 warnings | 0.19 s | **PASS** |
| 2 | `leanchecker --fresh` | Fresh-environment C++ kernel | Full `PalomarSolution` | 37.11 s | **PASS** |
| 3 | `leanchecker-paranoid --fresh` | Paranoid C++ kernel | Full `PalomarSolution` | 42.92 s | **PASS** |
| 4 | `con-leche --verified` | Independent Rust kernel #1 | 58,616 declarations (`leanexport`) | 7.80 s | **PASS** |
| 5 | `con-ron --verified` | Independent Rust kernel #2 | 58,616 declarations (`leanexport`) | 6.21 s | **PASS** |
| 6 | `nanoda_bin` | Independent Rust kernel #3 | 60,069 declarations, 0 typechecker errors | 32.33 s | **PASS** |

- **Gate 1 (`VerifyAxioms.lean`):** 45 audited theorems strictly within `[propext, Classical.choice, Quot.sound]`, zero `sorryAx`, zero `Lean.ofReduceBool`, zero `Lean.trustCompiler`, zero custom axioms; Tracks 2B, 3, and 4 strictly `Classical.choice`-free.
- **Gate 2 (Palomar Signature Lock):** Exact 6/6 theorem signature match between `PalomarChallenge.lean` and `PalomarSolution.lean`.
- **Gate 3 (Live Negative Tamper):** Lean 4.35.0 kernel strictly rejects false theorem (`rc = 1`).
- **Excluded Local Binary:** `lean4lean.exe` fails on Lean's own `Init/*.olean` (`incompatible header`) and is excluded honestly.

## 2. Polyglot & Empirical Assurance (9 Languages / Stacks)

- **Rust (`#![forbid(unsafe_code)]`, 0 crates):** `cargo clippy --all-targets -- -D warnings` (0 warnings), `5/5` release unit tests pass, 2D Helmholtz PDE converged `< 1e-8`, watertight binary STLs (`18,816` & `5,808` tris, `0` non-manifold, `0` open edges).
- **ISO C11 (`-std=c11 -Wall -Wextra -Werror -Wshadow`):** Exhaustive $n=1..7$ OEIS A181769 census (`1, 1, 3, 7, 22, 73, 298`; $t\mathcal{OS}$: `1, 1, 2, 5, 15, 57, 250`), 100,000-iteration fuzzer, `6/6` (100%) mutant kill rate.
- **ISO C++20 (`-Werror`):** `6/6` `constexpr static_assert` compile-time proofs.
- **Zig 0.17.0 (`zig test` + `ReleaseFast`):** `3/3` tests pass (`Q_2..Q_6`, `Q6A`/`Q6B`, `4,096` 4-sector YBE triples).
- **Dual-ABI x86-64 ASM:** `7,585` `ut_conj_asm` pairs bit-exact + `546,561` `rdist` triples verified.
- **Native LLVM Eshkol v1.3.6-evolve:** Compiled & verified `Q_3`, `Q6A`/`Q6B`, and `12×3` lamellar gain `11.459×`.
- **Tsotchke Classical Stack:** Moonlab 6-qubit QYBE (`0.00e+0` err, H2 purity gap `0.3125`), QGTL Fubini–Study (`Δg = 0.500000`), QRNG C11/JS exact KAT match + 100,000 `Q_5` checks, pre-registered `PREREGISTRATION.md` ($N=64$: H1 supported `13.445×`, H2 supported `0.5000`, H3 honest null confirmed `p_Holm = 0.1904`).
- **Python 3.12 Oracle:** `9/9` unit/differential/property/metamorphic/negative/STL tests pass + `6/6` (100%) mutation kill rate.
