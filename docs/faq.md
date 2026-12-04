<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Frequently Asked Questions (FAQ)

### 1. Does this repository prove all of BCNW (2021) Question 5.25 and Li–Nasybullov–Yan (2026) Conjecture 1?
- **BCNW Question 5.25 Part 2:** **YES — completely resolved in the negative** in Lean 4.35.0 (`Q_d` for all `d >= 2`, constant orbit depth `j = 2`, unbounded sharp reductivity `i = d - 1`).
- **BCNW Question 5.25 Part 1:** **Still OPEN in general** (we contribute an explicit 16-element `UT_5(F_2)` witness with `k=2, j=3, i=4`).
- **Li–Nasybullov–Yan Conjecture 1:** **Completely resolved for ALL trees of height ≤ 2** in Lean 4.35.0, plus order-6 height-3 twins `(Q6A, Q6B)` and exhaustive C11 verification for `n ≤ 7`. The **general height ≥ 3 case remains OPEN** (`Reduction.lean` is explicitly tagged `REDUCTION_ONLY`).

### 2. Are Moonlab, QGTL, or `quantum_rng` running on quantum hardware?
**No.** All three run strictly as classical double-precision / 64-bit integer CPU programs (`numerical_approximation`, outside the Lean 4.35.0 trust base). Our pre-registered H3 null control explicitly verifies that `quantum_rng` behaves statistically identically to standard classical `SplitMix64` ($p_{\mathrm{Holm}} = 0.1904$).

### 3. Can the QOSC-4 conduit STL files actually be 3D printed?
**Yes.** Both `cad/qosc4_hypocycloid_conduit.stl` (`18,816` triangles) and `cad/qosc4_q4_braided_core.stl` (`5,808` triangles) are topologically verified watertight manifold binary STL meshes (`0` non-manifold edges, `0` open boundary edges, positive enclosed volume) scaled $5\times$ ($20\,$mm OD, $60\,$mm length) for direct SLA/FDM/DMLS printing. Note that RF/microwave VNA testing on fabricated hardware remains future work (`LIMITATIONS.md`).

### 4. Why is `lean4lean.exe` excluded from the kernel count?
The `lean4lean.exe` binary distributed inside the local Lean 4.35.0 installation currently rejects even Lean's own `Init/*.olean` files with an `incompatible header` error. Rather than misrepresent it, we report `6/6` verified independent kernels (`lean --wfail`, `leanchecker`, `leanchecker-paranoid`, `con-leche`, `con-ron`, `nanoda_bin`).
