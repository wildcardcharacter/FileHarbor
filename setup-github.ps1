# FileHarbor - GitHub initial setup
# Run this script from the FileHarbor project directory.
$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "FileHarbor - GitHub Setup" -ForegroundColor Cyan
Write-Host "-------------------------" -ForegroundColor Cyan

foreach ($tool in @("git", "gh")) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "$tool wurde nicht gefunden. Bitte installiere Git for Windows bzw. GitHub CLI und starte dieses Skript erneut."
    }
}

Write-Host "`nPrüfe GitHub-Anmeldung ..."
gh auth status
if ($LASTEXITCODE -ne 0) {
    throw "Keine gültige GitHub-CLI-Anmeldung. Bitte zuerst 'gh auth login' ausführen."
}

$login = gh api user --jq .login
if ($LASTEXITCODE -ne 0 -or -not $login) {
    throw "GitHub-Benutzername konnte nicht ermittelt werden."
}
Write-Host "Angemeldet als: $login" -ForegroundColor Green

$repoName = "FileHarbor"
$remoteUrl = "git@github.com:$login/$repoName.git"

if (-not (Test-Path ".git")) {
    git init
    if ($LASTEXITCODE -ne 0) { throw "git init fehlgeschlagen." }
}
git branch -M main

git config user.name "wildcardcharacter"
git config user.email "wildcardcharacter@icloud.com"

git add .
git status --short

Write-Host "`nDie folgenden Dateien werden in ein ÖFFENTLICHES GitHub-Repository hochgeladen."
Write-Host "Bitte kontrolliere die Dateiliste oben sorgfältig."
$confirm = Read-Host "Öffentliches Repository '$login/$repoName' erstellen und veröffentlichen? (ja/nein)"
if ($confirm -notin @("ja","JA","j","J")) {
    Write-Host "Abgebrochen. Es wurde nichts auf GitHub veröffentlicht." -ForegroundColor Yellow
    exit 0
}

git commit -m "Initial release: FileHarbor 1.6"
if ($LASTEXITCODE -ne 0) {
    throw "Commit fehlgeschlagen. Prüfe 'git status' und die Git-Konfiguration."
}

gh repo create $repoName --public --source . --remote origin --push --description "A lightweight Windows backup utility with PowerShell GUI and Robocopy."
if ($LASTEXITCODE -ne 0) {
    throw "GitHub-Veröffentlichung fehlgeschlagen. Prüfe, ob das Repository bereits existiert und ob dein Konto Schreibrechte besitzt."
}

Write-Host "`nFileHarbor wurde erfolgreich auf GitHub veröffentlicht:" -ForegroundColor Green
Write-Host "https://github.com/$login/$repoName" -ForegroundColor Cyan
