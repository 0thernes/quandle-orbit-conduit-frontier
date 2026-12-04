<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright (c) 2026 Alexander Stephen Donahue -->
# Operations, Archival Backups, and Mirroring Protocol

Although `quandle-orbit-conduit-frontier` is an offline mathematical research repository (not a live network service), long-term archival integrity is maintained through:

1. **Deterministic Cryptographic Manifests:** Root `MANIFEST.sha256` and `data/MANIFEST.sha256` record SHA-256 digests of the frozen monograph PDF, clean-room arXiv tarball, watertight STL CAD meshes, OEIS A181769 census JSON, and all verification JSON receipts.
2. **Offsite Mirror & Git Bundle Backup:** Before any archival deposit, create a complete self-contained mirror bundle:
   ```bash
   git bundle create ../quandle-orbit-conduit-frontier-v1.0.0.bundle --all
   git bundle verify ../quandle-orbit-conduit-frontier-v1.0.0.bundle
   ```
3. **Permanent Scholarly Archiving:** Frozen releases are designed for mirroring to GitHub (`0thernes/quandle-orbit-conduit-frontier`), Zenodo (`.zenodo.json`), Software Heritage, and the master `0thernes-research-archive` repository.
