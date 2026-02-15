# Upload Nagaraju assessment solution to GitHub on a generic branch
# Repo: https://github.com/ProjectsForDataChapter/data_engineering_takehome1
# Run after installing Git: https://git-scm.com/download/win

$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/ProjectsForDataChapter/data_engineering_takehome1.git"
$BranchName = "solution-submission"   # generic branch name

Set-Location $PSScriptRoot

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Install from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Then close and reopen this terminal and run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host "Initializing repo and creating branch: $BranchName" -ForegroundColor Cyan

if (-not (Test-Path .git)) {
    git init
}
git add .
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$hasCommit = git rev-parse HEAD 2>$null
$status = git status --porcelain
if (-z $status -and $hasCommit) {
    Write-Host "Nothing to commit (working tree clean)." -ForegroundColor Yellow
} else {
    if (-z $status) { git commit -m "Data engineering takehome1 solution" --allow-empty }
    else { git commit -m "Data engineering takehome1 solution" }
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

$remote = git remote get-url origin 2>$null
if (-not $remote) {
    git remote add origin $RepoUrl
} else {
    git remote set-url origin $RepoUrl
}

git checkout -b $BranchName 2>$null
git push -u origin $BranchName

Write-Host "Done. Solution pushed to branch: $BranchName" -ForegroundColor Green
Write-Host "URL: https://github.com/ProjectsForDataChapter/data_engineering_takehome1/tree/$BranchName" -ForegroundColor Green
