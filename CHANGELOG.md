<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Changelog

All notable changes to `quandle-orbit-conduit-frontier` are documented in this file following [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and Semantic Versioning (`VERSION`).

## [1.0.0] - 2026-12-03

### Added
- **Track 1 (Lean 4.35.0, zero Mathlib):** Complete negative resolution of Bonatto–Crans–Nasybullov–Whitney (2021) Question 5.25 Part 2 via rank-1 superdiagonal transvection quandles $Q_d \subset \mathrm{Conj}(\mathrm{UT}_d(\mathbb{F}_2))$ (`|Q_d| = (d-1)2^{d-2}`, involutory, 2-locally reductive, quasi-trivial `tOS_2`, sharp reductivity `i = d - 1`), plus 16-element $\mathrm{UT}_5(\mathbb{F}_2)$ witness `(k=2, j=3, i=4)`.
- **Track 2 (Lean 4.35.0 + ISO C11):** Complete height $\le 2$ resolution of Li–Nasybullov–Yan (2026) Conjecture 1 (`T_n` and `T_{m,n}` recognizable; all `k ≥ 3` height-2 trees non-recognizable), minimal order-6 height-3 non-recognizable twins `(Q6A, Q6B)`, exhaustive $n = 1..7$ OEIS A181769 census (`1, 1, 3, 7, 22, 73, 298`; `tOS`: `1, 1, 2, 5, 15, 57, 250`), and formal `REDUCTION_ONLY` theorem for open height $\ge 3$.
- **Track 3 & Track 4 (Lean 4.35.0):** Constructive quandle $\iff$ YBE, 2-cocycle phase-twisted YBE, 4-sector quadirectional bijection, zero intra-orbit crosstalk, exact rational circle-packing ceilings (`<78%`, `<91%`), lamellar skin-effect gain, and hollow-core vacuum velocity leap (`>1.46×`).
- **6-Kernel Verification:** Verified across `lean --wfail`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `con-leche --verified`, `con-ron --verified`, and `nanoda_bin` + live negative tamper gate (`139` theorems total).
- **9-Language Engineering & Empirical Stack:** Safe Rust (`#![forbid(unsafe_code)]`) 2D complex Helmholtz PDE solver + watertight binary STL CAD (`18,816` & `5,808` triangles, `0` open edges), ISO C11 census/fuzz/mutation, ISO C++20 `constexpr`, Zig 0.17.0, dual-ABI x86-64 ASM, native LLVM Eshkol v1.3.6-evolve, classical CPU Moonlab WASM + QGTL + QRNG, and sealed pre-registered ($N=64$) H1/H2/H3 benchmark.
- **Monograph & Blueprint:** Zero-warning 12-page AMS-LaTeX preprint (`dist/Donahue_2026_Quandle_Orbit_Conduit_Frontier.pdf`), clean-room `dist/arxiv_submission.tar.gz`, 4 visually inspected Okabe-Ito figures, and Lean Blueprint.
