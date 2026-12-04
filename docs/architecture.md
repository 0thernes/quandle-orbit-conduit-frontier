<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Repository Architecture

`quandle-orbit-conduit-frontier` is organized into four strictly separated verification layers so formal trust bases and classical floating-point numerical engineering never commingle:

```
┌─────────────────────────────────────────────────────────────────────────┐
│ LAYER 1 — FORMAL KERNEL TRUST BASE (lean/, zero Mathlib, Lean 4.35.0)   │
│  Basic -> UTTransvection -> OrbitSeriesTree -> QuadirectionalYBE        │
│        -> GeometryBounds -> NonVacuity / AdversarialTests / Reduction   │
│        -> Challenge / Solution -> PalomarChallenge / PalomarSolution    │
│  Verified by 6/6 independent kernels (C++ ref/fresh/paranoid + 3 Rust)  │
├─────────────────────────────────────────────────────────────────────────┤
│ LAYER 2 — EXACT FINITE POLYGLOT CROSS-VERIFIERS (zero floats)           │
│  C11 OEIS A181769 census (n=1..7) + 100k fuzz + 6/6 mutation            │
│  C++20 constexpr static_assert | Zig 0.17.0 | x86-64 Dual-ABI ASM       │
│  LLVM Eshkol v1.3.6-evolve | Python 3.12 exact oracle (6/6 mutation)    │
├─────────────────────────────────────────────────────────────────────────┤
│ LAYER 3 — CLASSICAL NUMERICAL & CAD ENGINE (numerical_approximation)    │
│  Safe Rust (#![forbid(unsafe_code)]): 2D Helmholtz PDE + Watertight STL │
│  Vendored MIT Moonlab WASM (6-qubit) + QGTL C11 + QRNG C11              │
│  Sealed PREREGISTRATION.md N=64 benchmark (H1, H2, H3 honest null)      │
├─────────────────────────────────────────────────────────────────────────┤
│ LAYER 4 — MONOGRAPH, BLUEPRINT, & CRYPTOGRAPHIC ARCHIVE                 │
│  paper/main.tex (12pp AMS-LaTeX, Tectonic 0 warnings) + paper/figures/  │
│  dist/Donahue_2026_Quandle_Orbit_Conduit_Frontier.pdf + arXiv tarball   │
│  blueprint/src/ + docs/site/index.html + MANIFEST.sha256                │
└─────────────────────────────────────────────────────────────────────────┘
```
