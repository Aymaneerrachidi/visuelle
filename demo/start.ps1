$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $PSScriptRoot
$runtime = Join-Path $env:LOCALAPPDATA "PrismVLM/runtime"
$demoPython = Join-Path $runtime "Scripts/python.exe"
Set-Location -LiteralPath $repo

if (-not (Test-Path -LiteralPath $demoPython)) {
    python -m venv $runtime
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

& $demoPython -m pip install -e ".[ml]"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$env:VLM_LAB_DATABASE_PATH = Join-Path $env:LOCALAPPDATA "PrismVLM/demo.sqlite3"
$env:OMP_NUM_THREADS = "4"
$env:MKL_NUM_THREADS = "4"
Write-Host "Prism : http://127.0.0.1:8000/#tester"
& $demoPython -m vlm_lab.cli --port 8000
exit $LASTEXITCODE
