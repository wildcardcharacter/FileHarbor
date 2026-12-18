# FileHarbor – Projektstatus

## Projektbeschreibung

FileHarbor ist ein einfaches Backup-Programm für Windows 11. Es nutzt PowerShell, Windows Forms und Robocopy, um Dateien und Ordner auf lokale Laufwerke oder Netzwerkspeicher zu sichern.

- **Claim:** Simple. Safe. Reliable.
- **Plattform:** Windows 11
- **Programmiersprache:** PowerShell
- **Oberfläche:** Windows Forms
- **Backup-Engine:** Robocopy

## Aktueller Entwicklungsstand

Version 1.7 erweitert die Basis aus Commit `82227da` (`Initial release: FileHarbor 1.6`) auf Branch `main` um Profilverwaltung, Icon und aktualisierte Starter und Dokumentation.

Die Übergabe nennt `wildcardcharacter/FileHarbor` als privates GitHub-Repository und bestätigt eine funktionierende SSH-Verbindung. Lokal ist `origin` als `git@github.com:wildcardcharacter/FileHarbor.git` eingetragen. Die GitHub-CLI war in der zuletzt geprüften Codex-Umgebung nicht verfügbar; Repository-Sichtbarkeit und Anmeldung konnten dort daher nicht unabhängig verifiziert werden.

## Vorhandene Funktionen

- Voreingestellte Profile für Dokumente und Fotos.
- Quell- und Zielpfade können in der Oberfläche bearbeitet werden.
- Ordnerauswahl über Dialoge, einschließlich UNC-Netzwerkpfaden.
- Robocopy-Ausgabe wird während des Laufs angezeigt und protokolliert.
- Neu kopierte Dateien erscheinen grün, aktualisierte Dateien blau.
- Robocopy-Exitcodes 0 bis 7 gelten als Erfolg; ab 8 als Fehler.
- Beim Schließen während einer Sicherung wird eine Bestätigung eingeholt.
- Profile werden aus `%APPDATA%\FileHarbor\profiles.json` geladen, sofern die Datei gültig ist.
- Profile können über die Oberfläche erstellt, bearbeitet und gelöscht werden.
- Profiländerungen werden in `profiles.json` gespeichert; bei ungültiger vorhandener Datei wird vor dem Ersetzen nachgefragt.
- Die Profilverwaltung wurde unter Windows praktisch geprüft; Erstellen, Speichern, Laden, Bearbeiten und Löschen funktionieren.
- Das Leuchtturm-und-Schutzschild-Icon wird im Fenster und in der Taskleiste angezeigt.
- `launcher/Verknüpfung erstellen.bat` erstellt eine Desktop-Verknüpfung mit dem FileHarbor-Icon.
- Der Untertitel beschreibt allgemein Datei- und Ordnersicherungen auf lokalen Laufwerken oder Netzwerkspeichern.
- Der Batch-Starter öffnet das PowerShell-Terminal minimiert.
- Die Version wird in der Titelleiste angezeigt.
- Abschluss- und Fehlerdialoge sind dem Hauptfenster zugeordnet, damit sie bei minimierter Konsole sichtbar bleiben.
- Robocopy-Ausgabe wird asynchron eingelesen; die Oberfläche und Dateiliste bleiben während der Sicherung bedienbar.

## Programmstruktur

```text
FileHarbor/
├── src/
│   └── FileHarbor.ps1
├── launcher/
│   ├── FileHarbor starten.bat
│   ├── Verknüpfung erstellen.bat
│   └── Verknüpfung erstellen.ps1
├── assets/
│   ├── FileHarbor-icon.svg
│   ├── FileHarbor-icon.png
│   ├── FileHarbor.ico
│   └── screenshots/
│       └── main_window_public.png
├── AGENTS.md
├── CHANGELOG.md
├── LICENSE
├── README.md
├── README.de.md
├── .gitignore
└── setup-github.ps1
```

Laufzeitprotokolle werden im Verzeichnis `src/Protokolle/` abgelegt und durch `.gitignore` ausgeschlossen.

## Sicherheitsprinzipien

- FileHarbor darf niemals automatisch Dateien im Sicherungsziel löschen.
- Robocopy `/MIR` darf nicht verwendet werden.
- Robocopy `/PURGE` darf nicht verwendet werden.
- Robocopy-Exitcodes 0 bis 7 gelten als erfolgreicher Abschluss.
- Robocopy-Exitcodes ab 8 gelten als Fehler.
- Private Informationen, Zugangsdaten und persönliche Daten dürfen nicht auf GitHub veröffentlicht werden.
- Bestehende Sicherungen sind zu schützen.
- Lokale und UNC-Netzwerkpfade sollen unterstützt werden.
- Protokolle und temporäre Dateien dürfen nicht veröffentlicht werden.
- GitHub-Veröffentlichungen erfolgen nur nach ausdrücklicher Freigabe.

## GitHub-Verbindung

- **Konto:** `wildcardcharacter`
- **Repository:** `https://github.com/wildcardcharacter/FileHarbor`
- **Sichtbarkeit laut Projektübergabe:** Private
- **Hauptbranch:** `main`
- **Lokaler Remote:** `origin` → `git@github.com:wildcardcharacter/FileHarbor.git` (SSH)
- **Basis-Commit:** `82227da` – `Initial release: FileHarbor 1.6`

## Bekannte offene Punkte

- GitHub-CLI und Repository-Sichtbarkeit konnten aus der aktuellen Codex-Umgebung nicht geprüft werden.

## Geplante Funktionen

- Vor einer Veröffentlichung Änderungen reviewen und auf Freigabe für Commit warten.

## Nächste Entwicklungsschritte

1. Fehlerfälle der JSON-Datei und Speicherberechtigungen prüfen.
2. Vorhandene Sicherungs-, Protokollierungs- und Sicherheitseigenschaften erhalten.
3. Änderungen reviewen und auf Freigabe für einen Commit warten.
4. Diese Statusdatei bei wesentlichen Änderungen aktualisieren.
