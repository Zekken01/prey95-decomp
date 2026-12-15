# Commit and push work-in-progress source every N minutes while module work is running.
# usage: pwsh -NoProfile -File tools\autocommit.ps1 [-Minutes 10]
param([int]$Minutes = 10)
$root = Split-Path $PSScriptRoot -Parent
Set-Location $root
while ($true) {
    python -I tools\status.py --no-build *> $null
    git add src docs/STATUS.md README.md 2>$null
    git diff --cached --quiet
    if ($LASTEXITCODE) {
        $sum = (Get-Content docs\STATUS.md | Select-String '^Functions matching').Line
        $files = (git diff --cached --name-only) -join ', '
        git commit -q -m "WIP: $sum" -m "Changed: $files" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" 2>$null
        git push -q 2>$null
        Write-Output "$(Get-Date -Format HH:mm) committed: $sum"
    }
    Start-Sleep -Seconds ($Minutes * 60)
}
