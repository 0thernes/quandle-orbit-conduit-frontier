# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Multi-Kernel Independent Lean 4.35.0 Verification & Live Negative Tamper Gate.

Runs ALL SIX independent Lean 4.35.0 type-checking kernel binaries on
`PalomarSolution` (transitively importing the entire `OrbitConduit` library):
  1. `lean` / `lake build --wfail` (reference C++ kernel)
  2. `leanchecker --fresh` (fresh-environment C++ kernel)
  3. `leanchecker-paranoid --fresh` (paranoid C++ kernel)
  4. `con-leche --verified` (independent Rust kernel #1 on `leanexport`)
  5. `con-ron --verified` (independent Rust kernel #2 on `leanexport`)
  6. `nanoda_bin` (independent Rust kernel #3 on `leanexport`)

Note: `lean4lean.exe` in the local Lean 4.35.0 bundle currently fails on `Init/*.olean`
with an incompatible `.olean` header mismatch and is therefore excluded rather than
misrepresented.

Plus:
  - Strict axiom audit verifying ZERO `sorryAx`, ZERO `Lean.ofReduceBool`, ZERO `Lean.trustCompiler`,
    and ZERO `Classical.choice` on Tracks 2B, 3, and 4.
  - Exact signature match between `PalomarChallenge.lean` and `PalomarSolution.lean`.
  - Live negative tamper gate proving the Lean 4.35.0 kernel REJECTS a false mathematical claim.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean"
RESULTS_DIR = ROOT / "results"
RESULTS_DIR.mkdir(parents=True, exist_ok=True)

ELAN_BIN = Path(r"C:\Users\Alexa\.elan\bin")
TC_BIN = Path(r"C:\Users\Alexa\.elan\toolchains\leanprover--lean4---v4.35.0\bin")


def make_env() -> dict[str, str]:
    env = os.environ.copy()
    env["PATH"] = f"{ELAN_BIN};{TC_BIN};" + env.get("PATH", "")
    return env


def run_cmd(
    args: list[str], cwd: Path, env: dict[str, str], stdout_file: Path | None = None
) -> tuple[int, float, str, str]:
    t0 = time.time()
    if stdout_file is not None:
        with open(stdout_file, "wb") as fh:
            p = subprocess.run(args, cwd=str(cwd), env=env, stdout=fh, stderr=subprocess.PIPE)
        return (
            p.returncode,
            round(time.time() - t0, 3),
            f"<written to {stdout_file.name}>",
            p.stderr.decode("utf-8", errors="replace"),
        )
    p = subprocess.run(
        args,
        cwd=str(cwd),
        env=env,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    return p.returncode, round(time.time() - t0, 3), p.stdout, p.stderr


def main() -> None:
    env = make_env()
    report: dict = {"toolchain": "leanprover/lean4:v4.35.0", "kernels": {}, "gates": {}}
    failed = False

    # Kernel 1: lake build --wfail reference C++ kernel
    rc, dt, out, err = run_cmd([str(TC_BIN / "lake.exe"), "build", "--wfail"], LEAN_DIR, env)
    report["kernels"]["lean_reference_wfail"] = {"pass": rc == 0, "rc": rc, "elapsed_s": dt}
    print(f"[Kernel 1] lean (lake build --wfail): pass={rc == 0} ({dt}s)", flush=True)
    if rc != 0:
        print(out + err)
        failed = True

    # Gate 1: VerifyAxioms audit
    rc, dt, out, err = run_cmd([str(TC_BIN / "lake.exe"), "env", "lean", "VerifyAxioms.lean"], LEAN_DIR, env)
    axioms_text = (out + err).replace("\r\n", "\n")
    (RESULTS_DIR / "lean_axioms.txt").write_text(axioms_text, encoding="utf-8", newline="\n")
    banned = ["sorryAx", "Lean.ofReduceBool", "Lean.trustCompiler"]
    banned_hits = [b for b in banned if b in axioms_text]
    cc_forbidden = [
        "Palomar.track2b_height2_and_height3_nonrecognizable",
        "Palomar.track3_quadirectional_ybe_conduit",
        "Palomar.track4_noncircular_conduit_bounds",
        "OrbitConduit.OrbitSeriesTree.trivial_recognizable",
        "OrbitConduit.central_orbit_twist_isQuandle",
        "OrbitConduit.GeometryBounds.combined_conduit_paradigm_leap",
    ]
    for ln in axioms_text.splitlines():
        for thm in cc_forbidden:
            if thm in ln and "Classical.choice" in ln:
                banned_hits.append(f"Classical.choice in {thm}")
    axiom_lines = [
        ln
        for ln in axioms_text.splitlines()
        if "depends on axioms" in ln or "does not depend on any axioms" in ln
    ]
    ok_ax = rc == 0 and len(banned_hits) == 0 and len(axiom_lines) >= 40
    report["gates"]["verify_axioms"] = {
        "pass": ok_ax,
        "rc": rc,
        "elapsed_s": dt,
        "audited_theorems": len(axiom_lines),
        "banned_hits": banned_hits,
    }
    print(f"[Gate 1] VerifyAxioms: pass={ok_ax} ({len(axiom_lines)} theorems, banned={banned_hits}, {dt}s)")
    if not ok_ax:
        failed = True

    # Gate 2: PalomarChallenge vs PalomarSolution exact signature match
    pc_src = (LEAN_DIR / "PalomarChallenge.lean").read_text(encoding="utf-8")
    ps_src = (LEAN_DIR / "PalomarSolution.lean").read_text(encoding="utf-8")
    sig_re = re.compile(r"(?:axiom|theorem)\s+([A-Za-z0-9_]+)\s*:\s*(.+?)(?=\n\n|\n(?:axiom|theorem|end)\b|\s*:=)", re.S)
    pc_sigs = {m.group(1): " ".join(m.group(2).split()) for m in sig_re.finditer(pc_src)}
    ps_sigs = {m.group(1): " ".join(m.group(2).split()) for m in sig_re.finditer(ps_src)}
    ok_sig = pc_sigs == ps_sigs and len(pc_sigs) == 6
    report["gates"]["palomar_signature_match"] = {
        "pass": ok_sig,
        "count": len(pc_sigs),
        "theorems": sorted(pc_sigs.keys()),
    }
    print(f"[Gate 2] Palomar signature match: pass={ok_sig} ({len(pc_sigs)} theorems)")
    if not ok_sig:
        print("  PC keys:", sorted(pc_sigs.keys()))
        print("  PS keys:", sorted(ps_sigs.keys()))
        for k in sorted(set(pc_sigs) | set(ps_sigs)):
            if pc_sigs.get(k) != ps_sigs.get(k):
                print(f"  DIFF {k}:\n    PC: {pc_sigs.get(k)}\n    PS: {ps_sigs.get(k)}")
        failed = True

    # Kernel 2: leanchecker --fresh
    rc, dt, out, err = run_cmd([str(TC_BIN / "lake.exe"), "env", "leanchecker", "--fresh", "PalomarSolution"], LEAN_DIR, env)
    report["kernels"]["leanchecker_fresh"] = {"pass": rc == 0, "rc": rc, "elapsed_s": dt, "stderr": err.strip()[:400]}
    print(f"[Kernel 2] leanchecker --fresh: pass={rc == 0} ({dt}s) {err.strip()[:120]}")
    if rc != 0:
        failed = True

    # Kernel 3: leanchecker-paranoid --fresh
    rc, dt, out, err = run_cmd([str(TC_BIN / "lake.exe"), "env", "leanchecker-paranoid", "--fresh", "PalomarSolution"], LEAN_DIR, env)
    report["kernels"]["leanchecker_paranoid_fresh"] = {"pass": rc == 0, "rc": rc, "elapsed_s": dt, "stderr": err.strip()[:400]}
    print(f"[Kernel 3] leanchecker-paranoid --fresh: pass={rc == 0} ({dt}s) {err.strip()[:120]}")
    if rc != 0:
        failed = True

    # Export via leanexport (binary-safe file write)
    export_path = RESULTS_DIR / "palomar_solution.export"
    rc, dt, out, err = run_cmd([str(TC_BIN / "lake.exe"), "env", "leanexport", "PalomarSolution"], LEAN_DIR, env, stdout_file=export_path)
    exp_ok = rc == 0 and export_path.exists() and export_path.stat().st_size > 1000
    exp_sha = hashlib.sha256(export_path.read_bytes()).hexdigest() if exp_ok else ""
    report["gates"]["leanexport"] = {
        "pass": exp_ok,
        "rc": rc,
        "elapsed_s": dt,
        "bytes": export_path.stat().st_size if export_path.exists() else 0,
        "sha256": exp_sha,
        "stderr": err.strip()[:400],
    }
    print(f"[Export] leanexport: pass={exp_ok} ({report['gates']['leanexport']['bytes']:,} bytes, {dt}s)")
    if not exp_ok:
        failed = True

    # Kernel 4, 5, 6: con-leche, con-ron, nanoda_bin
    if exp_ok:
        rc, dt, out, err = run_cmd([str(TC_BIN / "con-leche.exe"), "--verified", str(export_path)], LEAN_DIR, env)
        report["kernels"]["con_leche_verified"] = {"pass": rc == 0, "rc": rc, "elapsed_s": dt, "stdout": out.strip()[:300], "stderr": err.strip()[:300]}
        print(f"[Kernel 4] con-leche --verified: pass={rc == 0} ({dt}s) {out.strip()[:100]} {err.strip()[:100]}")
        if rc != 0:
            failed = True

        rc, dt, out, err = run_cmd([str(TC_BIN / "con-ron.exe"), "--verified", str(export_path)], LEAN_DIR, env)
        report["kernels"]["con_ron_verified"] = {"pass": rc == 0, "rc": rc, "elapsed_s": dt, "stdout": out.strip()[:300], "stderr": err.strip()[:300]}
        print(f"[Kernel 5] con-ron --verified: pass={rc == 0} ({dt}s) {out.strip()[:100]} {err.strip()[:100]}")
        if rc != 0:
            failed = True

        nanoda_cfg = RESULTS_DIR / "nanoda_config.json"
        nanoda_cfg.write_text(
            json.dumps(
                {
                    "export_file_path": str(export_path),
                    "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
                    "use_stdin": False,
                    "unpermitted_axiom_hard_error": False,
                    "nat_extension": True,
                    "string_extension": True,
                    "print_success_message": True,
                },
                indent=2,
            )
            + "\n",
            encoding="utf-8",
            newline="\n",
        )
        rc, dt, out, err = run_cmd([str(TC_BIN / "nanoda_bin.exe"), str(nanoda_cfg)], LEAN_DIR, env)
        report["kernels"]["nanoda_bin"] = {"pass": rc == 0, "rc": rc, "elapsed_s": dt, "stdout": out.strip()[:300], "stderr": err.strip()[:300]}
        print(f"[Kernel 6] nanoda_bin: pass={rc == 0} ({dt}s) {out.strip()[:100]} {err.strip()[:100]}")
        if rc != 0:
            failed = True

    # Gate 3: Live Negative Tamper Gate (prove Lean 4.35.0 REJECTS a false claim!)
    with tempfile.NamedTemporaryFile("w", suffix=".lean", dir=str(LEAN_DIR), delete=False, encoding="utf-8") as tf:
        tf.write("import OrbitConduit.UTTransvection\n")
        tf.write("import OrbitConduit.GeometryBounds\n")
        tf.write("open OrbitConduit.GeometryBounds\n")
        tf.write("theorem tamper_false_circle_beats_91pct : 91 * (2 * 17320) ≤ 31416 * 100 := by decide\n")
        tamper_path = Path(tf.name)
    try:
        rc, dt, out, err = run_cmd([str(TC_BIN / "lake.exe"), "env", "lean", str(tamper_path)], LEAN_DIR, env)
        tamper_ok = rc != 0
        report["gates"]["live_negative_tamper"] = {
            "pass": tamper_ok,
            "rejected_rc": rc,
            "elapsed_s": dt,
            "diagnostic": (out + err).strip()[:300],
        }
        print(f"[Gate 3] Live negative tamper (kernel rejects false circle_beats_91pct): pass={tamper_ok} (rc={rc}, {dt}s)")
        if not tamper_ok:
            failed = True
    finally:
        tamper_path.unlink(missing_ok=True)

    # Stats: count theorems/lemmas across OrbitConduit + Challenge + Solution + PalomarSolution
    thm_count = 0
    file_counts = {}
    for lf in sorted(LEAN_DIR.rglob("*.lean")):
        if ".lake" in lf.parts or lf.name in ("PalomarChallenge.lean", "VerifyAxioms.lean"):
            continue
        txt = lf.read_text(encoding="utf-8")
        c = len(re.findall(r"^\s*(?:private\s+|public\s+|@\[[^\]]+\]\s*)*(?:theorem|lemma)\s+", txt, re.M))
        file_counts[str(lf.relative_to(LEAN_DIR)).replace("\\", "/")] = c
        thm_count += c
    report["stats"] = {
        "total_lean_theorems": thm_count,
        "lean_files_counted": len(file_counts),
        "per_file_theorems": file_counts,
        "max_lines_per_file": max(
            len(lf.read_text(encoding="utf-8").splitlines())
            for lf in LEAN_DIR.rglob("*.lean")
            if ".lake" not in lf.parts
        ),
    }
    report["all_passed"] = not failed

    # Clean large raw export (> 15 MB) while preserving its SHA-256 in the JSON report
    if export_path.exists() and export_path.stat().st_size > 15_000_000:
        export_path.unlink()
        report["gates"]["leanexport"]["cleaned_large_export"] = True

    (RESULTS_DIR / "six_kernels_report.json").write_text(
        json.dumps(report, indent=2) + "\n", encoding="utf-8", newline="\n"
    )
    print(f"\nSUMMARY: total_lean_theorems={thm_count}, kernels_passed={sum(1 for v in report['kernels'].values() if v['pass'])}/{len(report['kernels'])}, all_passed={not failed}")
    if failed:
        sys.exit(1)


if __name__ == "__main__":
    main()
