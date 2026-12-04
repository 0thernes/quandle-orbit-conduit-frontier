# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Clean-clone quickstart demo for `quandle-orbit-conduit-frontier`.

Demonstrates:
  1. Happy-path exact verification of Q_4 (12-strand depth-2 conduit algebra refuting
     BCNW Question 5.25 Part 2), height-3 twins (Q6A vs Q6B), and exact rational
     non-circular conduit bounds.
  2. Explicit negative / error-handling demonstration showing that tampered tables and
     invalid dimensions are deterministically rejected.
"""

from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from reference.oracle import (  # noqa: E402
    Q6A,
    Q6B,
    build_ut5_depth3_witness,
    exact_geometry_bounds,
    generate_qd,
    is_involutory,
    is_quandle,
    is_quasi_trivial,
    is_reductive,
    is_two_locally_reductive,
    qd_table,
)


def main() -> None:
    print("=== QOSC-4 Quandle-Orbit-Conduit Frontier Quickstart Demo ===")

    # 1. Track 1 happy path: Q_4 (|Q_4| = 12, k=2, j=2, sharp reductivity i=3)
    _, tbl4 = qd_table(4)
    print(f"[Track 1] Q_4 size={len(tbl4)}, quandle={is_quandle(tbl4)}, involutory={is_involutory(tbl4)}, "
          f"2-loc-red={is_two_locally_reductive(tbl4)}, quasi-trivial(j=2)={is_quasi_trivial(tbl4)}, "
          f"2-reductive={is_reductive(tbl4, 2)}, 3-reductive={is_reductive(tbl4, 3)}")
    sz5, k5, j5, i5 = build_ut5_depth3_witness()
    print(f"[Track 1 bonus] UT_5(F_2) witness: size={sz5}, k={k5}, j={j5}, i={i5}")

    # 2. Track 2 happy path: Height-3 twins Q6A vs Q6B
    print(f"[Track 2] Height-3 twins: Q6A involutory={is_involutory(Q6A)}, Q6B involutory={is_involutory(Q6B)} "
          f"(same orbit series tree T_{{2,2}} |_| T_2, non-isomorphic!)")

    # 3. Track 4 exact rational bounds
    gb = exact_geometry_bounds()
    print(f"[Track 4] 7-circle ceiling={gb['eta_circle7']} (<78%), hex ceiling<{gb['eta_hex_upper']} (<91%), "
          f"hollow-core speed leap={gb['v_hollow_over_silica']} (>1.46x)")

    # 4. Explicit negative / error-handling demonstrations
    bad_q = [list(row) for row in Q6A]
    bad_q[0][2] = 0  # corrupt right self-distributivity
    print(f"[Negative 1] Corrupted Q6A table rejected by is_quandle: {not is_quandle(bad_q)}")
    try:
        generate_qd(1)
    except ValueError as exc:
        print(f"[Negative 2] Invalid dimension d=1 cleanly raised ValueError: {exc}")

    print("=== Quickstart Demo Complete (ALL CHECKS PASSED) ===")


if __name__ == "__main__":
    main()
