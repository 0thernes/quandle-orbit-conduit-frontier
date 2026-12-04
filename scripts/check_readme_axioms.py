# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Verify that README.md contains the EXACT verbatim `#print axioms` block from results/lean_axioms.txt."""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main() -> None:
    axioms = (ROOT / "results" / "lean_axioms.txt").read_text(encoding="utf-8").strip().replace("\r\n", "\n")
    readme = (ROOT / "README.md").read_text(encoding="utf-8").replace("\r\n", "\n")
    m = re.search(
        r"<!-- BEGIN_VERBATIM_AXIOMS -->\s*```text\n(.*?)\n```\s*<!-- END_VERBATIM_AXIOMS -->",
        readme,
        re.S,
    )
    if not m:
        print("[axioms-sync] FAIL: README.md missing BEGIN_VERBATIM_AXIOMS / END_VERBATIM_AXIOMS fenced block")
        sys.exit(1)
    block = m.group(1).strip()
    if block != axioms:
        print("[axioms-sync] FAIL: README.md axioms block drifted from results/lean_axioms.txt!")
        sys.exit(1)
    print(f"[axioms-sync] PASS: README.md matches results/lean_axioms.txt verbatim ({len(axioms.splitlines())} lines)")


if __name__ == "__main__":
    main()
