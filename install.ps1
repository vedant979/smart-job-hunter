$ErrorActionPreference = "Stop"

$SourceSkill = Join-Path $PSScriptRoot ".agents\skills\smart-job-hunter\SKILL.md"
$TargetDir   = Join-Path $env:USERPROFILE ".gemini\config\skills\smart-job-hunter"
$TargetSkill = Join-Path $TargetDir "SKILL.md"

if (-not (Test-Path $SourceSkill)) {
    Write-Error "Could not find source skill file at $SourceSkill"
    exit 1
}

New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
Copy-Item -Force -Path $SourceSkill -Destination $TargetSkill

Write-Host ""
Write-Host "Installed smart-job-hunter skill globally to:" -ForegroundColor Green
Write-Host "  $TargetSkill"
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Open a new Antigravity chat in a Hub window."
Write-Host "  2. Attach your resume (or let it read your Naukri/LinkedIn profile)."
Write-Host '  3. Say: "Use smart-job-hunter with my resume"'
Write-Host "     It will immediately ask which platforms you want (Naukri / Indeed / LinkedIn) and open them to verify login right away."
