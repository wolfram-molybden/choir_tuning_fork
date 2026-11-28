param(
  [Parameter(Mandatory = $true)]
  [string]$RepoUrl
)

# Publishes this folder to a GitHub repository you created (empty, no README).
# Usage:  powershell -ExecutionPolicy Bypass -File .\publish-to-github.ps1 https://github.com/USER/choir-pitch-pipe.git

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  throw 'Git is not installed. Install it from https://git-scm.com/download/win first.'
}

$files = @('index.html', 'manifest.json', 'sw.js', '.nojekyll', 'README.md', 'serve.js', 'icons')
$missing = $files | Where-Object { -not (Test-Path $_) }
if ($missing) { throw "Missing files: $($missing -join ', ')" }

if (-not (Test-Path '.git')) {
  git init -b main | Out-Null
}

# Use the repository owner as the commit identity when Git has none configured.
if (-not (git config user.name)) {
  $m = [regex]::Match($RepoUrl, 'github\.com[/:]([^/]+)/')
  $owner = if ($m.Success) { $m.Groups[1].Value } else { 'choir-pitch' }
  git config user.name $owner
  git config user.email "$owner@users.noreply.github.com"
}

git add -- $files
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
  git commit -m "Choir Pitch Pipe PWA" | Out-Null
} else {
  Write-Host 'Nothing new to commit.'
}

$remotes = git remote
if ($remotes -contains 'origin') { git remote remove origin }
git remote add origin $RepoUrl

Write-Host ''
Write-Host 'Pushing to GitHub. A browser window may open for sign-in...' -ForegroundColor Cyan
git push -u origin main

Write-Host ''
Write-Host 'Done. Now enable Pages:' -ForegroundColor Green
Write-Host '  Repo -> Settings -> Pages -> Source: Deploy from a branch -> main -> / (root) -> Save'
Write-Host 'Your app will be at: https://<user>.github.io/<repo>/'
