<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Pre-Registration & Standard Deviations Log

## 1. Pre-Registration (`PREREGISTRATION.md`) Compliance
- **Zero deviations** from the sealed primary hypotheses (H1, H2, H3), fixed sample size ($N = 64$ seeds `1000..1063`), zero exclusions, paired sign-flip permutation test ($B = 10{,}000$), Holm–Bonferroni correction ($m = 3$), Cohen's $d$, or 95% percentile bootstrap CIs ($B = 5{,}000$).
- **Transparent secondary metric reporting (H1):** The ungraded-radial-spacing inductance-imbalance secondary metric averaged `0.91x` (reported honestly in `paper/main.tex` §6 & `LIMITATIONS.md` without altering the sealed benchmark script).
- **QGTL dimension adaptation (H2):** Because vendored MIT `third_party/qgtl` enforces `DIFFGEO_MAX_DIMENSIONS = 16`, the QGTL Fubini–Study computation for `Q6A` vs `Q6B` operates directly on the exact 6-dimensional target register $\mathbb{CP}^5$ (`dim = 6 ≤ 16`) under the $y=4$ braid commutator generator $H_Q = \frac{i}{2}(R_4^Q - (R_4^Q)^\dagger)$, yielding the exact same theoretical metric separation $\Delta g_{\theta\theta} = 0.500000$ as the tensor-embedded $\mathbb{CP}^{35}$ action (while Moonlab WASM simulates the full 6-qubit $\mathbb{C}^{64}$ bipartite register).

## 2. Build Standard v1.2.0 Deviations
- None on hard rules `R1`–`R8`.
- Local `lean4lean.exe` in the Lean 4.35.0 distribution fails on `Init/*.olean` due to an upstream header version mismatch; excluded transparently rather than misrepresented (6/6 independent kernels pass).
