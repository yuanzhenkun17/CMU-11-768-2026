Set-Location -LiteralPath $PSScriptRoot

Write-Host "`nCurrent changes:" -ForegroundColor Cyan
git status --short
if ($LASTEXITCODE -ne 0) { exit 1 }

git diff --cached --quiet
$result = $LASTEXITCODE
if ($result -eq 0) {
    Write-Host "No staged changes. Select files first using git add." -ForegroundColor Yellow
    exit 1
}
if ($result -ne 1) { Write-Host "Could not inspect staged changes." -ForegroundColor Red; exit 1 }

Write-Host "`nFiles staged for commit:" -ForegroundColor Cyan
git diff --cached --name-status
$message = Read-Host "Enter commit message (leave blank to cancel)"
if ([string]::IsNullOrWhiteSpace($message)) { Write-Host "Cancelled."; exit 1 }
$confirm = Read-Host "Commit and push the staged files? Type yes to continue"
if ($confirm -cne 'yes') { Write-Host "Cancelled."; exit 1 }

git commit -m $message
if ($LASTEXITCODE -ne 0) { Write-Host "Commit failed; nothing was pushed." -ForegroundColor Red; exit 1 }
git push -u origin HEAD
if ($LASTEXITCODE -ne 0) { Write-Host "Local commit succeeded, but push failed. Retry with git push." -ForegroundColor Red; exit 1 }
Write-Host "Commit and push completed." -ForegroundColor Green
