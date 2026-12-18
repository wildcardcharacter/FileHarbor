<div align="center">
  <img src="assets/FileHarbor-icon.png" width="132" alt="FileHarbor-Icon mit Leuchtturm und Schutzschild">
  <h1>FileHarbor</h1>
  <strong>Simple. Safe. Reliable.</strong><br>
  Ein unkompliziertes Windows-Programm zur Sicherung von Dateien und Ordnern.
  <p>
    <img src="https://img.shields.io/badge/version-1.7-blue" alt="Version 1.7">
    <img src="https://img.shields.io/badge/platform-Windows%2011-0078D4?logo=windows11&logoColor=white" alt="Windows 11">
    <img src="https://img.shields.io/badge/PowerShell-5.1-5391FE?logo=powershell&logoColor=white" alt="PowerShell 5.1">
    <img src="https://img.shields.io/badge/backup-Robocopy-2E8B57" alt="Robocopy">
    <img src="https://img.shields.io/badge/license-MIT-green" alt="MIT-Lizenz">
  </p>
  <p>Sprache: <a href="README.de.md">Deutsch</a> · <a href="README.md">English</a></p>
</div>

---

## Über FileHarbor

FileHarbor ist ein leichtgewichtiges Sicherungsprogramm für Windows 11. Die
Windows-Forms-Oberfläche nutzt Robocopy, um Dateien und Ordner auf lokale
Laufwerke oder Netzwerkspeicher zu kopieren.

Erstelle eigene Profile mit Namen und wähle für jedes Profil Quell- und
Zielordner aus. FileHarbor speichert die Profile zwischen den Programmstarts
und löscht niemals automatisch Dateien im Sicherungsziel.

## Funktionen

- Sicherungsprofile erstellen, bearbeiten und löschen.
- Profile benutzerspezifisch unter `%APPDATA%\FileHarbor\profiles.json`
  speichern.
- Mit den Profilen „Dokumente“ und „Fotos“ beginnen und sie anpassen oder
  eigene Profile anlegen.
- Ordner über Windows-Dialoge auswählen, auch UNC-Netzwerkpfade.
- Robocopy-Ausgabe und Dateiaktivität während der Sicherung sehen.
- Neue Dateien grün und aktualisierte Dateien blau anzeigen.
- Protokolldateien mit Zeitstempel über die Anwendung öffnen.
- Vor dem Schließen während einer laufenden Sicherung bestätigen.
- Desktop-Verknüpfung mit FileHarbor-Icon erstellen.

## Screenshot

<p align="center">
  <img src="assets/screenshots/main_window_public.png" width="900" alt="FileHarbor 1.7 mit Beispielpfaden für Quelle und Ziel">
</p>

Der Screenshot zeigt Beispielpfade und enthält keinen lokalen Benutzernamen
oder persönlichen Netzwerkpfad.

## Sicherheit

- FileHarbor löscht niemals automatisch Dateien im Sicherungsziel.
- Robocopy `/MIR` und `/PURGE` werden nicht verwendet.
- Dateien, die nur im Ziel vorhanden sind, bleiben erhalten.
- Robocopy-Exitcodes 0–7 bedeuten Erfolg; Exitcodes ab 8 bedeuten einen Fehler.
- Vor dem Schließen bei laufender Sicherung ist eine Bestätigung erforderlich.

Prüfe Quelle und Ziel vor dem Start. Dateien am gleichen Pfad können
aktualisiert werden, wenn die Quelle neuere oder geänderte Daten enthält.

## Voraussetzungen

- Windows 11
- Windows PowerShell 5.1
- Robocopy (in Windows enthalten)

Es werden keine zusätzlichen PowerShell-Module benötigt.

## Schnellstart

1. Repository herunterladen oder klonen und in einen dauerhaften Ordner
   entpacken.
2. `launcher/FileHarbor starten.bat` ausführen.
3. Mit **Neu** ein Profil erstellen oder über **Bearbeiten** die Profile
   „Dokumente“ und „Fotos“ konfigurieren.
4. Quell- und Zielordner wählen und die Sicherung starten.

Die Profile liegen getrennt vom Programmordner in den Roaming-App-Daten des
aktuellen Windows-Benutzers. Programmupdates entfernen sie daher nicht.

Für eine Desktop-Verknüpfung mit FileHarbor-Icon
`launcher/Verknüpfung erstellen.bat` ausführen. Die Verknüpfung wird für den
aktuellen Windows-Benutzer erstellt. Wenn du den FileHarbor-Ordner verschiebst,
führe den Helfer erneut aus.

## Protokolle

Protokolle werden in `src/Protokolle/` gespeichert. Sie können Datei- und
Pfadangaben enthalten; deshalb sind der Protokollordner und die Logdateien von
Git ausgeschlossen.

## Projektstruktur

```text
FileHarbor/
├── src/FileHarbor.ps1
├── launcher/
│   ├── FileHarbor starten.bat
│   ├── Verknüpfung erstellen.bat
│   └── Verknüpfung erstellen.ps1
├── assets/
│   ├── FileHarbor-icon.svg
│   ├── FileHarbor-icon.png
│   ├── FileHarbor.ico
│   └── screenshots/main_window_public.png
├── README.md
├── README.de.md
├── PROJECT_STATUS.md
├── AGENTS.md
├── CHANGELOG.md
├── LICENSE
└── setup-github.ps1
```

## GitHub

Das private Repository ist [wildcardcharacter/FileHarbor](https://github.com/wildcardcharacter/FileHarbor). Der Hauptbranch heißt `main`; der konfigurierte Remote nutzt SSH.

## 📄 Lizenz

FileHarbor wird unter der **MIT-Lizenz** veröffentlicht.

Den vollständigen Lizenztext findest du in [`LICENSE`](https://github.com/wildcardcharacter/FileHarbor/blob/main/LICENSE).

---

## 🔗 Links

- 🌐 **Website:** [https://wildcardcharacter.github.io](https://wildcardcharacter.github.io)
- 💻 **GitHub:** [https://github.com/wildcardcharacter/FileHarbor](https://github.com/wildcardcharacter/FileHarbor)
- ☕ **Support:** [https://buymeacoffee.com/wildcardcharacter](https://buymeacoffee.com/wildcardcharacter)

---

### ⚓ FileHarbor

**Simple. Safe. Reliable.**

Mit ❤️ und PowerShell für Windows 11 entwickelt 🪟

© 2026 Markus
