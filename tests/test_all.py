# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Comprehensive Verification Test Suite for `quandle-orbit-conduit-frontier`.

Covers:
  - Unit tests for Tracks 1-4 in `reference/oracle.py`
  - Differential cross-checks across Lean 4.35.0 (6 kernels), Rust PDE/CAD, C11 OEIS census,
    Moonlab 6-qubit WASM, QGTL differential geometry, QRNG C11 twin, and pre-registered H1/H2/H3
  - Property-based randomized algebraic tests (200 trials)
  - Metamorphic invariance tests (random isomorphic relabelings preserve orbits, reductivity, YBE)
  - Negative / boundary tests (corrupted tables, invalid dimensions, out-of-range inputs)
  - Binary STL CAD structural & watertight manifold verification from disk
"""

from __future__ import annotations

import json
import random
import struct
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from reference.oracle import (  # noqa: E402
    Q6A,
    Q6B,
    UtElem,
    build_ut5_depth3_witness,
    exact_geometry_bounds,
    generate_qd,
    is_involutory,
    is_quandle,
    is_quasi_trivial,
    is_reductive,
    is_two_locally_reductive,
    orbits_of,
    qd_table,
)


def relabel_table(tbl: list[list[int]], perm: list[int]) -> list[list[int]]:
    n = len(tbl)
    inv = [0] * n
    for i, p in enumerate(perm):
        inv[p] = i
    return [[perm[tbl[inv[x]][inv[y]]] for y in range(n)] for x in range(n)]


def check_binary_stl_watertight(stl_path: Path) -> tuple[int, int, int]:
    raw = stl_path.read_bytes()
    assert len(raw) >= 84, f"STL too short: {stl_path}"
    tri_count = struct.unpack_from("<I", raw, 80)[0]
    assert len(raw) == 84 + 50 * tri_count, f"STL byte length mismatch: {len(raw)} vs {84 + 50 * tri_count}"
    edges: dict[tuple[tuple[int, int, int], tuple[int, int, int]], int] = {}
    off = 84
    for _ in range(tri_count):
        vals = struct.unpack_from("<12fH", raw, off)
        off += 50
        # Quantize vertices to 1e-4 mm integers for exact topological edge matching
        v = [
            (round(vals[3] * 1e4), round(vals[4] * 1e4), round(vals[5] * 1e4)),
            (round(vals[6] * 1e4), round(vals[7] * 1e4), round(vals[8] * 1e4)),
            (round(vals[9] * 1e4), round(vals[10] * 1e4), round(vals[11] * 1e4)),
        ]
        for a, b in ((v[0], v[1]), (v[1], v[2]), (v[2], v[0])):
            edges[(a, b)] = edges.get((a, b), 0) + 1
    non_manifold = sum(1 for c in edges.values() if c != 1)
    open_boundary = sum(1 for (a, b) in edges if edges.get((b, a), 0) != 1)
    return tri_count, non_manifold, open_boundary


class TestQuandleOrbitConduitFrontier(unittest.TestCase):
    def test_track1_qd_exact_d2_to_d6(self) -> None:
        expected = {2: 1, 3: 4, 4: 12, 5: 32, 6: 80}
        for d, sz in expected.items():
            _, tbl = qd_table(d)
            self.assertEqual(len(tbl), sz)
            self.assertTrue(is_quandle(tbl))
            self.assertTrue(is_involutory(tbl))
            self.assertTrue(is_two_locally_reductive(tbl))
            self.assertTrue(is_quasi_trivial(tbl))
            self.assertEqual(len(orbits_of(tbl)), d - 1)
            if d >= 3:
                self.assertFalse(is_reductive(tbl, d - 2))
            self.assertTrue(is_reductive(tbl, d - 1))

    def test_track1_ut5_depth3_witness(self) -> None:
        sz, k, j, i = build_ut5_depth3_witness()
        self.assertEqual((sz, k, j, i), (16, 2, 3, 4))

    def test_track2_q6_twins(self) -> None:
        self.assertTrue(is_quandle(Q6A))
        self.assertTrue(is_quandle(Q6B))
        self.assertTrue(is_involutory(Q6A))
        self.assertFalse(is_involutory(Q6B))
        self.assertEqual(orbits_of(Q6A), orbits_of(Q6B))
        self.assertEqual(orbits_of(Q6A), [[0, 1, 2, 3], [4, 5]])

    def test_track4_exact_geometry_bounds(self) -> None:
        gb = exact_geometry_bounds()
        self.assertTrue(gb["all_exact_bounds_hold"])

    def test_prop_check_randomized_qd_laws(self) -> None:
        """Property-based test (`prop_check`) across 200 random triples in Q_4, Q_5, Q_6, Q_8."""
        rng = random.Random(20261203)
        for d in (4, 5, 6, 8):
            elems = generate_qd(d)
            for _ in range(50):
                x = rng.choice(elems)
                y = rng.choice(elems)
                z = rng.choice(elems)
                self.assertEqual(x.op(x), x)
                self.assertEqual(x.op(y).op(y), x)
                self.assertEqual(y.op(y.op(x)), y)
                self.assertEqual(x.op(y).op(z), x.op(z).op(y.op(z)))

    def test_metamorphic_relabeling_invariance(self) -> None:
        rng = random.Random(42)
        _, tbl4 = qd_table(4)
        for _ in range(10):
            perm = list(range(12))
            rng.shuffle(perm)
            rt = relabel_table(tbl4, perm)
            self.assertTrue(is_quandle(rt))
            self.assertTrue(is_quasi_trivial(rt))
            self.assertFalse(is_reductive(rt, 2))
            self.assertTrue(is_reductive(rt, 3))
            self.assertEqual(sorted(len(o) for o in orbits_of(rt)), [4, 4, 4])

    def test_negative_boundaries_and_corruptions(self) -> None:
        with self.assertRaises(ValueError):
            generate_qd(1)
        with self.assertRaises(ValueError):
            UtElem(3, 0, 0, 0).op(UtElem(4, 0, 0, 0))
        with self.assertRaises(ValueError):
            is_reductive([[0]], -1)
        self.assertFalse(is_quandle([]))
        # Non-idempotent rack (bijective + rdist, fails ONLY idempotence!)
        self.assertFalse(is_quandle([[1, 1], [0, 0]]))
        bad = [list(r) for r in Q6A]
        bad[0][2] = 0
        self.assertFalse(is_quandle(bad))

    def test_differential_all_engine_artifacts(self) -> None:
        # 1. 6-Kernel Lean report
        sk = json.loads((ROOT / "results" / "six_kernels_report.json").read_text(encoding="utf-8"))
        self.assertTrue(sk["all_passed"])
        self.assertEqual(len(sk["kernels"]), 6)
        self.assertTrue(all(v["pass"] for v in sk["kernels"].values()))
        self.assertGreaterEqual(sk["stats"]["total_lean_theorems"], 130)

        # 2. C11 OEIS A181769 census
        census = json.loads((ROOT / "data" / "quandle_tos_census_n1_7.json").read_text(encoding="utf-8"))
        self.assertTrue(census["all_passed"])
        self.assertEqual([o["quandles_total"] for o in census["orders"]], [1, 1, 3, 7, 22, 73, 298])
        self.assertEqual([o["tos_count"] for o in census["orders"]], [1, 1, 2, 5, 15, 57, 250])
        self.assertTrue(all(o["conj1_holds"] for o in census["orders"]))

        # 3. Rust PDE/CAD report matches Python oracle
        rust_r = json.loads((ROOT / "results" / "rust_physics_report.json").read_text(encoding="utf-8"))
        self.assertEqual([x["size"] for x in rust_r["qd_exact_verification"]], [1, 4, 12, 32, 80])
        self.assertTrue(rust_r["cad_meshes"]["shell_watertight"])
        self.assertTrue(rust_r["cad_meshes"]["core_watertight"])

        # 4. Moonlab <-> QRNG exact 64-bit mixer KAT cross-match + QGTL H2 gap
        ml = json.loads((ROOT / "results" / "moonlab_conduit_report.json").read_text(encoding="utf-8"))
        qr = json.loads((ROOT / "results" / "qrng_conduit_report.json").read_text(encoding="utf-8"))
        qg = json.loads((ROOT / "results" / "qgtl_conduit_report.json").read_text(encoding="utf-8"))
        pr = json.loads((ROOT / "results" / "prereg_benchmark.json").read_text(encoding="utf-8"))
        self.assertTrue(ml["all_passed"] and qr["all_passed"] and qg["all_passed"])
        self.assertEqual(ml["mixer_first5"], qr["first5"])
        self.assertAlmostEqual(qg["h2_metric_gap_pi_over_2"], 0.5, places=5)
        self.assertTrue(pr["all_preregistered_checks_ok"])
        self.assertTrue(pr["H1_tolerance_robustness"]["supported"])
        self.assertTrue(pr["H2_height3_twins_quantum_geometry"]["supported"])
        self.assertTrue(pr["H3_honest_null_qrng_vs_splitmix64"]["null_control_confirmed"])

    def test_stl_files_watertight_on_disk(self) -> None:
        t1, nm1, ob1 = check_binary_stl_watertight(ROOT / "cad" / "qosc4_hypocycloid_conduit.stl")
        self.assertEqual((t1, nm1, ob1), (18816, 0, 0))
        t2, nm2, ob2 = check_binary_stl_watertight(ROOT / "cad" / "qosc4_q4_braided_core.stl")
        self.assertEqual((t2, nm2, ob2), (5808, 0, 0))


if __name__ == "__main__":
    unittest.main(verbosity=2)
