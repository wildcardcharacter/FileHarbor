# Verify and connect the existing private FileHarbor repository.
# This script never initializes Git, commits, creates a repository, or pushes.
$ErrorActionPreference = "Stop"

$expectedLogin = "wildcardcharacter"
$repository = "wildcardcharacter/FileHarbor"
$sshUrl = "git@github.com:wildcardcharacter/FileHarbor.git"

foreach ($tool in @("git", "gh")) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "$tool wurde nicht gefunden. Bitte installiere Git for Windows bzw. GitHub CLI."
    }
}

if (-not (Test-Path -LiteralPath ".git" -PathType Container)) {
    throw "Dieser Ordner ist kein lokales Git-Repository. Es wurden keine Änderungen vorgenommen."
}

$null = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) { throw "Keine gültige GitHub-CLI-Anmeldung gefunden." }

$login = gh api user --jq .login
if ($LASTEXITCODE -ne 0 -or $login -ne $expectedLogin) {
    throw "Bei GitHub ist nicht das erwartete Konto '$expectedLogin' angemeldet."
}

$visibility = gh repo view $repository --json visibility --jq .visibility
if ($LASTEXITCODE -ne 0) { throw "Das bestehende Repository '$repository' konnte nicht geprüft werden." }
if ($visibility -ne "PRIVATE") { throw "Das Repository '$repository' ist nicht privat. Es wurde kein Remote geändert." }

$existingOrigin = git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0) {
    if ($existingOrigin -ne $sshUrl) { throw "origin ist bereits auf eine andere Adresse gesetzt: $existingOrigin" }
} else {
    git remote add origin $sshUrl
    if ($LASTEXITCODE -ne 0) { throw "Der SSH-Remote konnte nicht hinzugefügt werden." }
}

Write-Host "Repository-Zugriff geprüft. SSH-Remote: $sshUrl" -ForegroundColor Green
Write-Host "Es wurden keine Commits erstellt und keine Daten übertragen."
