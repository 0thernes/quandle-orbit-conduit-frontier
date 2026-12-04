# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Mutation Testing Suite for `reference/oracle.py` (requires 100% mutant kill rate)."""

from __future__ import annotations

import json
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ORACLE = ROOT / "reference" / "oracle.py"

MUTANTS: list[tuple[str, str, str]] = [
    ("M1_drop_pivot_bit_u", "yfu = y.u_mask | (1 << y.k)", "yfu = y.u_mask"),
    ("M2_invert_lt_parity", "if ((xfv & yfu).bit_count() & 1) == 1:", "if ((xfv & yfu).bit_count() & 1) == 0:"),
    ("M3_invert_gt_parity", "if ((yfv & xfu).bit_count() & 1) == 1:", "if ((yfv & xfu).bit_count() & 1) == 0:"),
    ("M4_corrupt_xor_to_or", "(self.v_mask ^ yfv) & above", "(self.v_mask | yfv) & above"),
    ("M5_drop_idem_check", "if len(tbl[x]) != n or tbl[x][x] != x:", "if len(tbl[x]) != n:"),
    ("M6_corrupt_q6b_row2", "(3, 3, 2, 2, 1, 0),", "(3, 3, 2, 2, 0, 1),"),
]


def main() -> None:
    orig = ORACLE.read_text(encoding="utf-8")
    killed = 0
    details = []
    try:
        for name, target, repl in MUTANTS:
            assert target in orig, f"Mutant target missing: {name}"
            mutated = orig.replace(target, repl, 1)
            ORACLE.write_text(mutated, encoding="utf-8", newline="\n")
            p = subprocess.run(
                [sys.executable, "-B", str(ROOT / "tests" / "test_all.py")],
                cwd=str(ROOT),
                capture_output=True,
                text=True,
            )
            was_killed = p.returncode != 0
            if was_killed:
                killed += 1
            details.append({"mutant": name, "killed": was_killed, "rc": p.returncode})
            print(f"[mutate] {name}: {'KILLED' if was_killed else 'SURVIVED'} (rc={p.returncode})")
    finally:
        ORACLE.write_text(orig, encoding="utf-8", newline="\n")

    # Verify baseline restored and passing (with -B to avoid stale bytecode)
    p0 = subprocess.run([sys.executable, "-B", str(ROOT / "tests" / "test_all.py")], cwd=str(ROOT), capture_output=True, text=True)
    assert p0.returncode == 0, "Baseline failed after restoring oracle.py!"

    report = {
        "engine": "python-mutation-tester",
        "mutants_total": len(MUTANTS),
        "mutants_killed": killed,
        "kill_rate": killed / len(MUTANTS),
        "details": details,
        "all_passed": killed == len(MUTANTS),
    }
    (ROOT / "results" / "python_mutation_report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8", newline="\n")
    print(f"[mutate] SUMMARY: {killed}/{len(MUTANTS)} killed ({100.0 * killed / len(MUTANTS):.1f}%)")
    if killed != len(MUTANTS):
        sys.exit(1)


if __name__ == "__main__":
    main()
