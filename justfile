# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
# Task runner for Quandle Orbit-Series Frontier & QOSC-4 Conduit

set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --list

# Reproduce the entire verified pipeline from a clean clone
reproduce: lean kernels polyglot test figures paper harden audit

# Run all formal proof, kernel, polyglot, and unit/mutation verifiers
verify: lean kernels polyglot test

# Run 1,000-check non-redundant hardening audit (Cycle 3)
harden:
    python3 scripts/harden_3x1000.py --cycle 3

# Export 14-format archival White Paper pack & Repo Checklist dossier (local archival helper)
export-packs:
    python3 scripts/export_release_packs.py

# Build all 17 Lean 4.35.0 modules (139 theorems, zero Mathlib) with zero warnings
lean:
    cd lean && lake build --wfail
    cd lean && lake env lean VerifyAxioms.lean

# Run all 6 independent Lean 4.35.0 type-checking kernels + live negative tamper gate + axiom sync
kernels:
    python3 scripts/verify_six_kernels.py
    python3 scripts/check_readme_axioms.py

# Build and execute Rust, C11, C++20, Zig, x86-64 ASM, Eshkol, Moonlab, QGTL, QRNG, and preregistered benchmark
polyglot:
    python3 reference/oracle.py
    cd rust && cargo clippy --all-targets -- -D warnings && cargo test --release && cargo run --release
    mkdir -p results/bin
    gcc -std=c11 -Wall -Wextra -Werror -Wshadow -O3 c/census_quandles.c -o results/bin/census_quandles && results/bin/census_quandles
    gcc -std=c11 -Wall -Wextra -Werror -Wshadow -O3 c/fuzz_mutate.c -o results/bin/fuzz_mutate && results/bin/fuzz_mutate
    g++ -std=c++20 -Wall -Wextra -Werror -O3 cpp/verify_constexpr.cpp -o results/bin/verify_constexpr && results/bin/verify_constexpr
    gcc -std=c11 -Wall -Wextra -Werror -O3 asm/test_asm.c asm/ut_conj_kernel.S -o results/bin/test_asm && results/bin/test_asm
    zig test zig/verify_orbit_conduit.zig && zig run -O ReleaseFast zig/verify_orbit_conduit.zig
    node stack/conduit_moonlab.cjs
    gcc -std=c11 -O2 -Ithird_party/qgtl/include -Ithird_party/qgtl/stub stack/conduit_qgtl.c third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c -lm -o results/bin/conduit_qgtl && results/bin/conduit_qgtl
    gcc -std=c11 -O2 -Wall -Wextra -Werror stack/conduit_qrng.c -o results/bin/conduit_qrng && results/bin/conduit_qrng
    python3 scripts/run_prereg_benchmark.py

# Optional AddressSanitizer/UBSan run on Linux/macOS (informational)
sanitize:
    mkdir -p results/bin
    cc -std=c11 -O1 -g -fsanitize=address,undefined -Wall -Wextra -Werror c/fuzz_mutate.c -o results/bin/fuzz_mutate_asan && results/bin/fuzz_mutate_asan

# Run Python unit, property, metamorphic, negative, and mutation tests
test:
    python3 examples/quickstart_demo.py
    python3 tests/test_all.py
    python3 scripts/mutation_check.py

# Regenerate Okabe-Ito publication figures and social preview
figures:
    python3 python/generate_figures.py

# Compile 12-page AMS-LaTeX monograph via Tectonic (0 warnings, 0.00 pt overfull)
paper:
    mkdir -p paper/build
    cd paper && tectonic -X compile main.tex --outdir build --keep-intermediates --keep-logs
    cp paper/build/main.pdf dist/Donahue_2026_Quandle_Orbit_Conduit_Frontier.pdf

# Run Build Standard v1.2.0 compliance audit
audit:
    bash scripts/audit-repo.sh
