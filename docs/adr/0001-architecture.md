<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# ADR-0001: Zero-Mathlib Lean 4.35.0 Architecture, Multi-Kernel Trust, and Isolated QOSC-4 Pipeline

- **Status:** Accepted (2026-12-03)
- **Author:** Alexander Stephen Donahue

## Context
Formalizing finite quandle orbit-series theory alongside physical non-circular waveguide engineering risks two classic failure modes: (1) heavy external library dependencies (e.g., Mathlib) that break multi-kernel export tools and slow independent auditing, and (2) conflating machine-checked mathematical theorems with floating-point PDE/CAD/quantum-simulator outputs.

## Decision
1. **Zero-Mathlib Lean 4.35.0 (`lean/`):** Build all 139 theorems strictly from Lean's `Init` prelude with `autoImplicit = false`, `module` headers, and zero `native_decide`, allowing all 6 independent kernels (`lean --wfail`, `leanchecker`, `leanchecker-paranoid`, `con-leche`, `con-ron`, `nanoda_bin`) to verify the entire export in under 2 minutes.
2. **Strict Epistemic Segregation:** Label every floating-point component (Rust 2D Helmholtz PDE, STL CAD, Moonlab WASM, QGTL, QRNG, Monte Carlo) explicitly as `numerical_approximation`, seal stochastic hypotheses in `PREREGISTRATION.md` before execution, and isolate all formal claims in `CLAIMS.md`.
3. **Zero-Dependency Safe Rust CAD/PDE:** Use `#![forbid(unsafe_code)]` with zero crates in `rust/Cargo.toml` so watertight binary STL meshes and 2D Helmholtz PDE solutions reproduce identically offline without supply-chain risk.

## Consequences
- Every theorem is auditable by 6 independent kernels from a clean clone without downloading gigabytes of Mathlib oleans.
- Any reader can distinguish formal kernel truth from numerical physics approximations at a glance.
