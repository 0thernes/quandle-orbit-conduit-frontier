<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Upgrading & Versioning Policy

This repository follows Semantic Versioning (`VERSION`, currently `1.0.0`):
- **Patch (`1.0.x`):** Documentation clarifications, typo fixes, or auxiliary script improvements with zero changes to Lean theorem statements or frozen data checksums.
- **Minor (`1.x.0`):** Backward-compatible additions (new Lean theorems, extended census orders $n \ge 8$, physical VNA datasets) preserving all existing `PalomarChallenge.lean` theorem signatures.
- **Major (`x.0.0`):** Toolchain migrations (e.g., Lean 4.36+) or breaking signature refactors, accompanied by explicit migration notes and updated `MANIFEST.sha256`.
