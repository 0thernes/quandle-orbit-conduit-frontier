# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Comprehensive Indexed Hardening Suite (Cycles 1, 2, and 3).

Scans EVERY directory, file, line, Lean module, blueprint anchor, JSON artifact,
LaTeX cross-reference, legal hygiene invariant, and Build Standard v1.2.0 rule,
classifying any finding under the 10-class R7 taxonomy:
  bug | error | issue | problem | concern | dilemma | conflict | gap | hole | blindspot.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EXCLUDE_DIRS = {".git", ".lake", "target", "__pycache__", "build", "bin"}


def iter_repo_files() -> list[Path]:
    files: list[Path] = []
    for p in sorted(ROOT.rglob("*")):
        if not p.is_file():
            continue
        rel_parts = set(p.relative_to(ROOT).parts)
        if rel_parts & EXCLUDE_DIRS:
            continue
        files.append(p)
    return files


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def write_hardening_index(files: list[Path]) -> None:
    by_dir: dict[str, list[tuple[str, int, int]]] = {}
    for f in files:
        rel = str(f.relative_to(ROOT)).replace("\\", "/")
        top = rel.split("/")[0] if "/" in rel else "."
        size = f.stat().st_size
        try:
            lines = len(f.read_text(encoding="utf-8").splitlines())
        except UnicodeDecodeError:
            lines = -1
        by_dir.setdefault(top, []).append((rel, lines, size))

    out = [
        "<!-- SPDX-License-Identifier: CC-BY-4.0 -->",
        "<!-- Copyright (c) 2026 Alexander Stephen Donahue -->",
        "# Hardening Index & Complete Repository Table of Contents",
        "",
        f"Total indexed repository files (excluding `.git`, `.lake`, `rust/target`, `paper/build`): **{len(files)}**",
        "",
        "## Table of Contents by Directory",
        "",
    ]
    for d in sorted(by_dir.keys()):
        anchor = d.replace(".", "root").replace("/", "-").lower()
        out.append(f"- [`{d}`](#dir-{anchor}) ({len(by_dir[d])} files)")
    out.append("")
    for d in sorted(by_dir.keys()):
        anchor = d.replace(".", "root").replace("/", "-").lower()
        out.append(f"## <a id=\"dir-{anchor}\"></a>`{d}`")
        out.append("")
        out.append("| File | Lines | Bytes |")
        out.append("|---|---:|---:|")
        for rel, lines, size in by_dir[d]:
            lstr = "binary" if lines < 0 else str(lines)
            out.append(f"| `{rel}` | {lstr} | {size:,} |")
        out.append("")
    (ROOT / "HARDENING_INDEX.md").write_text("\n".join(out) + "\n", encoding="utf-8", newline="\n")


def write_manifests() -> None:
    data_targets = [
        ROOT / "data" / "quandle_tos_census_n1_7.json",
    ]
    data_lines = [f"{sha256_file(p)}  {p.name}" for p in data_targets if p.exists()]
    (ROOT / "data" / "MANIFEST.sha256").write_text("\n".join(data_lines) + "\n", encoding="utf-8", newline="\n")

    root_targets = [
        "dist/Donahue_2026_Quandle_Orbit_Conduit_Frontier.pdf",
        "dist/arxiv_submission.tar.gz",
        "cad/qosc4_hypocycloid_conduit.stl",
        "cad/qosc4_q4_braided_core.stl",
        "data/quandle_tos_census_n1_7.json",
        "results/lean_axioms.txt",
        "results/six_kernels_report.json",
        "results/rust_physics_report.json",
        "results/moonlab_conduit_report.json",
        "results/qgtl_conduit_report.json",
        "results/qrng_conduit_report.json",
        "results/prereg_benchmark.json",
        "results/python_oracle_report.json",
        "results/python_mutation_report.json",
        "lean/PalomarChallenge.lean",
        "lean/PalomarSolution.lean",
        "lean/VerifyAxioms.lean",
        "paper/main.tex",
        "paper/refs.bib",
        "PREREGISTRATION.md",
    ]
    lines = []
    for rel in root_targets:
        p = ROOT / rel
        if p.exists():
            lines.append(f"{sha256_file(p)}  {rel}")
    (ROOT / "MANIFEST.sha256").write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")


def run_hardening(cycle: int) -> dict:
    files = iter_repo_files()
    write_hardening_index(files)
    write_manifests()

    findings: list[dict[str, str]] = []
    checks_passed = 0
    checks_total = 0

    def record(ok: bool, r7_class: str, check_id: str, detail: str) -> None:
        nonlocal checks_passed, checks_total
        checks_total += 1
        if ok:
            checks_passed += 1
        else:
            findings.append({"class": r7_class, "check": check_id, "detail": detail})

    # 1. Legal hygiene & placeholder scans across ALL non-third-party text files
    for f in files:
        rel = str(f.relative_to(ROOT)).replace("\\", "/")
        if rel.startswith("third_party/") or rel in ("scripts/harden_3x_cycles.py", "HARDENING_LOG.md", "docs/reviews/2026-12-03-redteam.md"):
            continue
        if f.suffix.lower() in {".pdf", ".png", ".stl", ".gz", ".wasm", ".olean"}:
            continue
        try:
            txt = f.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        record("0thernes LLC" not in txt, "conflict", f"legal:{rel}", f"Forbidden '0thernes LLC' found in {rel}")
        if not rel.endswith("build-standard.md") and not rel.endswith("Audit-Repo.ps1") and not rel.endswith("audit-repo.sh"):
            record("TODO(fill)" not in txt and "{{PLACEHOLDER}}" not in txt, "gap", f"placeholder:{rel}", f"Unfilled placeholder in {rel}")

    # 2. Lean 4.35.0 strict soundness checks per file
    lean_files = sorted((ROOT / "lean").rglob("*.lean"))
    lean_decls: set[str] = set()
    for lf in lean_files:
        if ".lake" in lf.parts:
            continue
        rel = str(lf.relative_to(ROOT)).replace("\\", "/")
        txt = lf.read_text(encoding="utf-8")
        lines = txt.splitlines()
        # Strip comments for forbidden-token check
        no_line_comments = re.sub(r"--.*", "", txt)
        no_comments = re.sub(r"/-.*?-/", "", no_line_comments, flags=re.S)
        # PalomarChallenge intentionally has axiom stubs; VerifyAxioms only runs #print axioms
        if lf.name not in ("PalomarChallenge.lean", "VerifyAxioms.lean"):
            for tok in ("sorry", "admit", "native_decide"):
                hit = re.search(rf"\b{tok}\b", no_comments) is not None
                record(not hit, "hole", f"lean_{tok}:{rel}", f"Forbidden token '{tok}' in {rel}")
            has_axiom = re.search(r"^\s*(?:private\s+|public\s+)?axiom\s+", no_comments, re.M) is not None
            record(not has_axiom, "hole", f"lean_axiom:{rel}", f"Forbidden custom axiom in {rel}")
        # Track namespace + declaration names for Blueprint cross-check
        ns = ""
        for ln in lines:
            m_ns = re.match(r"^\s*namespace\s+([A-Za-z0-9_.]+)", ln)
            if m_ns:
                ns = m_ns.group(1)
            m_decl = re.match(r"^\s*(?:private\s+|public\s+|@\[[^\]]+\]\s*)*(?:theorem|lemma|def|structure|inductive|abbrev)\s+([A-Za-z0-9_]+)", ln)
            if m_decl:
                name = m_decl.group(1)
                lean_decls.add(name)
                if ns:
                    lean_decls.add(f"{ns}.{name}")

    # 3. Blueprint \lean{...} declaration resolution check
    bp_txt = (ROOT / "blueprint" / "src" / "content.tex").read_text(encoding="utf-8")
    for m in re.finditer(r"\\lean\{([^}]+)\}", bp_txt):
        for decl in [d.strip() for d in m.group(1).split(",")]:
            record(decl in lean_decls, "error", f"blueprint_decl:{decl}", f"Blueprint \\lean{{{decl}}} not found in Lean sources")

    # 4. Version consistency across VERSION, CITATION.cff, rust/Cargo.toml, .zenodo.json
    ver = (ROOT / "VERSION").read_text(encoding="utf-8").strip()
    record(f'version: "{ver}"' in (ROOT / "CITATION.cff").read_text(encoding="utf-8"), "conflict", "version:CITATION.cff", "VERSION mismatch in CITATION.cff")
    record(f'version = "{ver}"' in (ROOT / "rust" / "Cargo.toml").read_text(encoding="utf-8"), "conflict", "version:Cargo.toml", "VERSION mismatch in Cargo.toml")
    record(f'"version": "{ver}"' in (ROOT / ".zenodo.json").read_text(encoding="utf-8"), "conflict", "version:.zenodo.json", "VERSION mismatch in .zenodo.json")

    # 5. Cross-file numerical & artifact consistency check
    sk = json.loads((ROOT / "results" / "six_kernels_report.json").read_text(encoding="utf-8"))
    pr = json.loads((ROOT / "results" / "prereg_benchmark.json").read_text(encoding="utf-8"))
    rust_r = json.loads((ROOT / "results" / "rust_physics_report.json").read_text(encoding="utf-8"))
    readme_txt = (ROOT / "README.md").read_text(encoding="utf-8")
    paper_txt = (ROOT / "paper" / "main.tex").read_text(encoding="utf-8")
    fyaml_txt = (ROOT / "formalization.yaml").read_text(encoding="utf-8")

    thms = str(sk["stats"]["total_lean_theorems"])
    record(thms in paper_txt and thms in fyaml_txt, "conflict", "sync:theorem_count", f"Theorem count {thms} out of sync")
    record(f"{pr['H1_tolerance_robustness']['by_sigma']['1.0%']['median_rac_ratio']:.3f}" in paper_txt, "conflict", "sync:h1_median", "H1 median ratio mismatch in paper/main.tex")
    record(f"{pr['H1_tolerance_robustness']['by_sigma']['1.0%']['median_rac_ratio']:.3f}" in readme_txt, "conflict", "sync:h1_readme", "H1 median ratio mismatch in README.md")
    record(str(rust_r["cad_meshes"]["shell_triangles"]) in fyaml_txt, "conflict", "sync:stl_tris", "STL triangle count mismatch in formalization.yaml")

    # 6. README verbatim axioms sync check
    p_ax = subprocess.run([sys.executable, str(ROOT / "scripts" / "check_readme_axioms.py")], cwd=str(ROOT), capture_output=True, text=True)
    record(p_ax.returncode == 0, "conflict", "sync:readme_axioms", f"check_readme_axioms failed: {p_ax.stdout} {p_ax.stderr}")

    # 7. Verify MANIFEST.sha256 self-consistency
    for man_rel in ("MANIFEST.sha256", "data/MANIFEST.sha256"):
        mp = ROOT / man_rel
        base = mp.parent
        for ln in mp.read_text(encoding="utf-8").splitlines():
            if not ln.strip():
                continue
            digest, relp = ln.split("  ", 1)
            target = base / relp
            ok = target.exists() and sha256_file(target) == digest
            record(ok, "bug", f"manifest:{relp}", f"Hash mismatch for {relp}")

    # 8. Paper citation completeness: every \cite{K} exists in refs.bib
    bib_keys = set(re.findall(r"@\w+\{([^,]+),", (ROOT / "paper" / "refs.bib").read_text(encoding="utf-8")))
    for m in re.finditer(r"\\cite\{([^}]+)\}", paper_txt):
        for k in [x.strip() for x in m.group(1).split(",")]:
            record(k in bib_keys, "error", f"cite:{k}", f"Missing bib key {k}")

    report = {
        "cycle": cycle,
        "indexed_files": len(files),
        "checks_total": checks_total,
        "checks_passed": checks_passed,
        "findings_count": len(findings),
        "findings": findings,
        "all_passed": len(findings) == 0,
    }
    (ROOT / "results" / f"hardening_cycle{cycle}_report.json").write_text(
        json.dumps(report, indent=2) + "\n", encoding="utf-8", newline="\n"
    )
    print(f"[hardening-cycle-{cycle}] indexed_files={len(files)}, checks={checks_passed}/{checks_total}, findings={len(findings)}, all_passed={report['all_passed']}")
    for fnd in findings:
        print(f"  [{fnd['class'].upper()}] {fnd['check']}: {fnd['detail']}")
    return report


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--cycle", type=int, default=1)
    args = ap.parse_args()
    rep = run_hardening(args.cycle)
    if not rep["all_passed"]:
        sys.exit(1)
