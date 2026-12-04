<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Third-Party Classical Stack Files

This directory contains unmodified copies of files from three MIT-licensed projects by Tsotchke, used exclusively by the classical CPU quantum-information & geometric-tensor companion demonstrations in `stack/` (`numerical_approximation`, strictly outside the Lean 4.35.0 formal trust base):

| Directory | Contents | Used By | Pinned Upstream Commit | License |
|---|---|---|---|---|
| `moonlab/` | `moonlab.wasm`, `moonlab.js` (prebuilt WASM state-vector simulator v1.2.1) | `stack/conduit_moonlab.cjs` | `cd3b2347e3739327548708073d7e4ac710cc6a6c` | MIT |
| `qgtl/` | `differential_geometry.c`, headers, and CBLAS stub | `stack/conduit_qgtl.c` | `770994aa8ddd858e6bb16eebb25250a7b9f67c96` | MIT |
| `quantum_rng/` | `quantum_rng.c`, `quantum_rng.h`, `secure_memory.h` | `stack/conduit_qrng.c` | `1a77e77f803c63883349b658361c06401cd8ceb7` | MIT |

## Honest Verification Labels

- **No Lean theorem, formal proof, finite-quandle census count, or exact algebraic bound in this repository depends on any file in `third_party/`.**
- `moonlab` runs a **classical CPU** state-vector simulation (no physical quantum processor is accessed).
- The mixer block referenced from `quantum_rng` is a **deterministic 64-bit integer mixer**, NOT a physical quantum entropy source; it is used solely in our pre-registered null-control benchmark (`H3` in `PREREGISTRATION.md`).
- Attribution to upstream MIT projects does not imply endorsement by their authors.
