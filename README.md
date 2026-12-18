<div align="center">
  <img src="assets/FileHarbor-icon.png" width="132" alt="FileHarbor lighthouse and shield icon">
  <h1>FileHarbor</h1>
  <strong>Simple. Safe. Reliable.</strong><br>
  A straightforward Windows backup utility for files and folders.
  <p>
    <img src="https://img.shields.io/badge/version-1.7-blue" alt="Version 1.7">
    <img src="https://img.shields.io/badge/platform-Windows%2011-0078D4?logo=windows11&logoColor=white" alt="Windows 11">
    <img src="https://img.shields.io/badge/PowerShell-5.1-5391FE?logo=powershell&logoColor=white" alt="PowerShell 5.1">
    <img src="https://img.shields.io/badge/backup-Robocopy-2E8B57" alt="Robocopy">
    <img src="https://img.shields.io/badge/license-MIT-green" alt="MIT License">
  </p>
  <p>Language: <a href="README.md">English</a> · <a href="README.de.md">Deutsch</a></p>
</div>

---

## About

FileHarbor is a lightweight backup application for Windows 11. It combines a
Windows Forms interface with Robocopy to copy files and folders to local drives
or network storage.

Create your own named profiles, choose source and destination folders, and keep
profile settings between launches. FileHarbor does not automatically delete
files from the destination.

## Features

- Create, edit, and delete backup profiles.
- Store profiles per Windows user in `%APPDATA%\FileHarbor\profiles.json`.
- Start with Documents and Pictures profiles, then customize or replace them.
- Choose folders through Windows folder dialogs, including UNC network paths.
- Follow Robocopy output and file activity while a backup runs.
- See new files in green and updated files in blue.
- Open timestamped log files from the application.
- Get a confirmation before closing while a backup is running.
- Use a desktop shortcut with the FileHarbor icon.

## Screenshot

<p align="center">
  <img src="assets/screenshots/main_window_public.png" width="900" alt="FileHarbor 1.7 main window with example source and destination paths">
</p>

The screenshot uses example paths; it does not contain a user's local folder
name or network share.

## Safety

- FileHarbor never automatically deletes files from the destination.
- Robocopy `/MIR` and `/PURGE` are not used.
- Files that exist only in the destination are left in place.
- Robocopy exit codes 0–7 mean success; codes 8 and higher mean an error.
- A running backup must be confirmed before the application closes.

Review the selected source and destination before starting a backup. Files with
matching paths can be updated when the source contains newer or changed data.

## Requirements

- Windows 11
- Windows PowerShell 5.1
- Robocopy, included with Windows

No third-party PowerShell modules are required.

## Quick start

1. Download or clone the repository and extract it to a folder you can keep.
2. Run `launcher/FileHarbor starten.bat`.
3. Use **Neu** to create a profile, or **Bearbeiten** to configure Documents or
   Pictures.
4. Choose the source and destination folders, then start the backup.

Profiles are stored in the current user's roaming application data, separate
from the program folder, so they remain available after application updates.

To create a desktop shortcut with the FileHarbor icon, run
`launcher/Verknüpfung erstellen.bat`. It creates a shortcut for the current
Windows user. Run the helper again if you move the FileHarbor folder.

## Logs

Logs are written to `src/Protokolle/`. They may contain file names and paths,
so the log folder and log files are excluded from Git.

## Project structure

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

The private repository is [wildcardcharacter/FileHarbor](https://github.com/wildcardcharacter/FileHarbor). The default branch is `main` and the configured remote uses SSH.

## 📄 License

FileHarbor is released under the **MIT License**.

See [`LICENSE`](https://github.com/wildcardcharacter/FileHarbor/blob/main/LICENSE) for the complete license text.

---

## 🔗 Links

- 🌐 **Website:** [https://wildcardcharacter.github.io](https://wildcardcharacter.github.io)
- 💻 **GitHub:** [https://github.com/wildcardcharacter/FileHarbor](https://github.com/wildcardcharacter/FileHarbor)
- ☕ **Support:** [https://buymeacoffee.com/wildcardcharacter](https://buymeacoffee.com/wildcardcharacter)

---

### ⚓ FileHarbor

**Simple. Safe. Reliable.**

Made with ❤️ and PowerShell on Windows 11 🪟

© 2026 Markus
