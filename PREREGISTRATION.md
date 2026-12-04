<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Pre-Registration Protocol (Empirical & Stochastic Benchmarks)

**Committed before executing any stochastic / QRNG / tolerance-Monte-Carlo runs.**
**Author:** Alexander Stephen Donahue (ORCID `0009-0006-8168-9648`), Independent Researcher, Spokane, WA, USA
**Date:** 2026-12-03 (America/Los_Angeles, PT)
**Version:** `1.0.0`

---

## 1. Hypotheses Pre-Registered

We separate **deterministic formal/exact claims** (which require zero statistical inference and are proven in Lean 4.35.0 or exact arithmetic) from **stochastic numerical benchmarks** (tagged `numerical_approximation`), for which we pre-register three falsifiable hypotheses:

1. **H1 (Tolerance-Robustness Advantage — QOSC-4 vs. 7-Circle-in-Circle Bundle):**
   Under independent Gaussian manufacturing perturbations ($\sigma \in \{0.5\%, 1.0\%, 2.0\%\}$ wall/position jitter across $N_{\mathrm{seeds}} = 64$ paired realizations), the QOSC-4 non-circular hypocycloid multi-lamellar conduit with $Q_4$ depth-2 transposition maintains strictly lower worst-case inter-channel inductance/proximity imbalance and strictly lower AC resistance ratio $R_{\mathrm{ac}}/R_{\mathrm{dc}}$ at $f = 10\text{ MHz}$ than an equal-cross-sectional-area 7-wire circular-in-circular copper bundle.
   - **Primary Metric:** Paired difference $\Delta_k = R_{\mathrm{ac}}^{\mathrm{circle}}(k) / R_{\mathrm{ac}}^{\mathrm{QOSC4}}(k) - 1$ (and crosstalk-imbalance ratio).
   - **Success Criterion:** Median ratio $> 5.0\times$ with two-sided paired sign-flip $p_{\mathrm{Holm}} < 0.01$ and 95% BCa/percentile bootstrap CI lower bound $> 4.5\times$.
2. **H2 (Quantum Braid Entanglement & Metric Sensitivity across Height-3 Twins):**
   In the classical Moonlab 6-qubit state-vector simulation of the unitary Yang–Baxter braid operator $R_Q |x, y\rangle = |y, x * y\rangle$ induced by the height-3 orbit-series twin pair $(Q_6^{(A)}, Q_6^{(B)})$ (order 6, identical orbit series tree $\Gamma(Q_6^{(A)}) = \Gamma(Q_6^{(B)})$), the Fubini–Study quantum geometric tensor $\mathrm{tr}(g)$ computed by QGTL and the cyclic braiding entanglement spectrum distinguish the involutory twin $Q_6^{(A)}$ from the order-4 twin $Q_6^{(B)}$ despite identical orbit series trees.
   - **Primary Metric:** Exact deterministic operator-norm and Fubini–Study trace gap $|\mathrm{tr}(g_B) - \mathrm{tr}(g_A)|$ at $\theta = \pi/2$, plus 100-state random product-state entanglement ensemble ($N = 64$ seeds).
   - **Falsification Criterion:** Refuted if $\max_{\theta} |\mathrm{tr}(g_B(\theta)) - \mathrm{tr}(g_A(\theta))| < 10^{-6}$ or if the 6-qubit QYBE error exceeds $10^{-11}$.
3. **H3 (Honest Null Control — QRNG Mixer vs. Standard SplitMix64 PRNG):**
   Replacing the deterministic SplitMix64 PRNG with the vendored Tsotchke `quantum_rng` deterministic 64-bit mixer block in our Monte Carlo tolerance trials produces **no statistically significant difference** in estimated mean AC resistance ratio or inductance imbalance.
   - **Primary Metric:** Paired difference across $N = 64$ matched seeds (`seed = 1000..1063`).
   - **Statistical Test:** Exact paired sign-flip permutation test ($B = 10,000$ flips) with **Holm–Bonferroni step-down correction** across the $m = 3$ primary endpoints, reporting Cohen's $d$ and 95% bootstrap confidence intervals ($B = 5,000$).
   - **Honesty Commitment:** All outcomes — including nulls and any failed hypotheses — will be reported verbatim in `results/prereg_benchmark.json` and the main manuscript without outcome switching; any post-registration change will be logged in `DEVIATIONS.md`.

## 2. Stopping Rule, Exclusions, and Hardware Disclosure

- **Fixed sample size:** $N = 64$ seeds (`1000..1063`), zero interim peeking or optional stopping.
- **Exclusion rule:** Zero exclusions; all 64 seeds included unconditionally.
- **Labeling:** Every floating-point simulation output carries `"classification": "numerical_approximation"` and is strictly segregated from the Lean 4.35.0 formal trust base.
