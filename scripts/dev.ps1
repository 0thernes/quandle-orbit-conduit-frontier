# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
<#
.SYNOPSIS
    Single-command Windows PowerShell task runner for quandle-orbit-conduit-frontier.
.EXAMPLE
    pwsh scripts/dev.ps1 verify
    pwsh scripts/dev.ps1 engines
    pwsh scripts/dev.ps1 audit
#>
param(
    [ValidateSet("build", "verify", "engines", "test", "figures", "paper", "harden", "export", "audit", "all")]
    [string]$Task = "verify"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Py = "C:\Users\Alexa\AppData\Local\Programs\Python\Python312\python.exe"
$GccBin = "C:\Users\Alexa\AppData\Local\Microsoft\WinGet\Packages\BrechtSanders.WinLibs.POSIX.UCRT_Microsoft.Winget.Source_8wekyb3d8bbwe\mingw64\bin"
$ZigParent = "C:\Users\Alexa\AppData\Local\Microsoft\WinGet\Packages\zig.zig_Microsoft.Winget.Source_8wekyb3d8bbwe"
$ZigBin = (Get-ChildItem -LiteralPath $ZigParent -Directory -ErrorAction SilentlyContinue | Select-Object -First 1).FullName
$env:PATH = "C:\Users\Alexa\.elan\bin;C:\Users\Alexa\.elan\toolchains\leanprover--lean4---v4.35.0\bin;C:\Users\Alexa\.cargo\bin;$GccBin;$ZigBin;C:\Users\Alexa\.local\bin;C:\Program Files\nodejs;Z:\Tools\cuda-12.9-redist\bin;Z:\Tools\eshkol\current\bin;" + $env:PATH

function Invoke-Build {
    Push-Location -LiteralPath (Join-Path $Root "lean")
    try { lake build --wfail } finally { Pop-Location }
}

function Invoke-Verify {
    & $Py (Join-Path $Root "scripts\verify_six_kernels.py")
    if ($LASTEXITCODE -ne 0) { throw "verify_six_kernels failed" }
    & $Py (Join-Path $Root "scripts\check_readme_axioms.py")
    if ($LASTEXITCODE -ne 0) { throw "check_readme_axioms failed" }
}

function Invoke-Engines {
    $binDir = Join-Path $Root "results\bin"
    New-Item -ItemType Directory -Path $binDir -Force | Out-Null
    Push-Location -LiteralPath (Join-Path $Root "rust")
    try {
        cargo clippy --all-targets -- -D warnings
        cargo test --release
        cargo run --release
    } finally { Pop-Location }

    Push-Location -LiteralPath $Root
    try {
        gcc -std=c11 -Wall -Wextra -Werror -Wshadow -O3 c/census_quandles.c -o results/bin/census_quandles.exe
        .\results\bin\census_quandles.exe
        gcc -std=c11 -Wall -Wextra -Werror -Wshadow -O3 c/fuzz_mutate.c -o results/bin/fuzz_mutate.exe
        .\results\bin\fuzz_mutate.exe
        g++ -std=c++20 -Wall -Wextra -Werror -O3 cpp/verify_constexpr.cpp -o results/bin/verify_constexpr.exe
        .\results\bin\verify_constexpr.exe
        gcc -std=c11 -Wall -Wextra -Werror -O3 asm/test_asm.c asm/ut_conj_kernel.S -o results/bin/test_asm.exe
        .\results\bin\test_asm.exe
        zig test zig/verify_orbit_conduit.zig
        zig run -O ReleaseFast zig/verify_orbit_conduit.zig
        & "Z:\Tools\eshkol\current\bin\eshkol-run.exe" eshkol/orbit_conduit.esk -o results/bin/orbit_conduit_esk.exe
        .\results\bin\orbit_conduit_esk.exe
        node stack/conduit_moonlab.cjs
        gcc -std=c11 -O2 -Ithird_party/qgtl/include -Ithird_party/qgtl/stub stack/conduit_qgtl.c third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c -lm -o results/bin/conduit_qgtl.exe
        .\results\bin\conduit_qgtl.exe
        gcc -std=c11 -O2 -Wall -Wextra -Werror stack/conduit_qrng.c -o results/bin/conduit_qrng.exe
        .\results\bin\conduit_qrng.exe
        & $Py scripts/run_prereg_benchmark.py
    } finally { Pop-Location }
}

function Invoke-Tests {
    Push-Location -LiteralPath $Root
    try {
        & $Py -B reference/oracle.py
        & $Py -B examples/quickstart_demo.py
        & $Py -B tests/test_all.py
        & $Py -B scripts/mutation_check.py
    } finally { Pop-Location }
}

function Invoke-Figures {
    & $Py (Join-Path $Root "python\generate_figures.py")
}

function Invoke-Paper {
    Push-Location -LiteralPath (Join-Path $Root "paper")
    try {
        tectonic -X compile main.tex --outdir build --keep-intermediates --keep-logs
        Copy-Item -LiteralPath (Join-Path $Root "paper\build\main.pdf") -Destination (Join-Path $Root "dist\Donahue_2026_Quandle_Orbit_Conduit_Frontier.pdf") -Force
    } finally { Pop-Location }
}

function Invoke-Harden {
    & $Py -B (Join-Path $Root "scripts\harden_3x1000.py") --cycle 3
    if ($LASTEXITCODE -ne 0) { throw "harden_3x1000 failed" }
}

function Invoke-Export {
    & $Py -B (Join-Path $Root "scripts\export_release_packs.py")
    if ($LASTEXITCODE -ne 0) { throw "export_release_packs failed" }
}

function Invoke-Audit {
    & pwsh (Join-Path $Root "scripts\Audit-Repo.ps1") -Path $Root
}

switch ($Task) {
    "build"   { Invoke-Build }
    "verify"  { Invoke-Build; Invoke-Verify }
    "engines" { Invoke-Engines }
    "test"    { Invoke-Tests }
    "figures" { Invoke-Figures }
    "paper"   { Invoke-Paper }
    "harden"  { Invoke-Harden }
    "export"  { Invoke-Export }
    "audit"   { Invoke-Audit }
    "all"     { Invoke-Build; Invoke-Verify; Invoke-Engines; Invoke-Tests; Invoke-Figures; Invoke-Paper; Invoke-Harden; Invoke-Audit }
}
