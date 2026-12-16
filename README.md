# FileHarbor

**Simple. Safe. Reliable.**

FileHarbor is a lightweight Windows folder-backup utility built with Windows
PowerShell, Windows Forms and Robocopy.

## Features

- Ready-to-use Documents and Pictures profiles
- Create, edit, and delete custom backup profiles
- Per-user profile storage in `%APPDATA%\FileHarbor\profiles.json`
- Editable source and destination paths
- Folder browser for local and network/UNC paths
- Desktop shortcut helper with a FileHarbor icon
- Live list of newly copied and updated files
- New files are highlighted in green; updated files in blue
- Robocopy output and log files
- Confirmation before stopping an active backup
- No automatic deletion from the destination

## Safety first

FileHarbor does not use Robocopy `/MIR` or `/PURGE`. Files that exist only in
the destination are not automatically deleted.

Robocopy exit codes 0-7 are treated as successful completion; codes 8 and
higher indicate a copy error. Closing the application during an active run
requires confirmation and stops that Robocopy process. Files already copied
remain in the destination.

Always keep more than one backup copy of important data and verify backups.

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1
- Robocopy (included with Windows)

No third-party PowerShell modules are required.

## Quick start

1. Download or clone this repository.
2. Run `launcher/FileHarbor starten.bat`.
3. Use **Neu** to create a profile, or **Bearbeiten** to set the paths for a
   built-in profile.
4. Run the backup from the application.

The built-in source folders are initialized from the current Windows user's
standard Documents and Pictures folders. Profiles are stored per user under
`%APPDATA%\FileHarbor\profiles.json`. If an existing profile file is invalid,
FileHarbor reports the problem and asks before replacing it.

To create a desktop shortcut with the FileHarbor icon, run
`launcher/Verknüpfung erstellen.bat`. The shortcut is created for the current
Windows user and resolves its target from the downloaded project folder. Run
the helper again if you move the project folder.

## Logs

Runtime logs are written to `src/Protokolle/`. This folder is excluded from Git
because logs can contain personal filenames and paths.

## Project layout

```text
FileHarbor/
├── src/
│   └── FileHarbor.ps1
├── launcher/
│   └── FileHarbor starten.bat
│   ├── Verknüpfung erstellen.bat
│   └── Verknüpfung erstellen.ps1
├── assets/
│   ├── FileHarbor-icon.svg
│   ├── FileHarbor-icon.png
│   └── FileHarbor.ico
├── README.md
├── PROJECT_STATUS.md
├── AGENTS.md
├── CHANGELOG.md
├── LICENSE
├── .gitignore
└── setup-github.ps1
```

## GitHub

The private repository is `wildcardcharacter/FileHarbor`, using the `main`
branch and SSH remote `git@github.com:wildcardcharacter/FileHarbor.git`.
`setup-github.ps1` checks access to the existing private repository and can
attach the SSH remote if it is missing. It does not create a repository,
commit, or push changes.

Review changes before committing or publishing. Never publish credentials,
private information, personal data, or backup logs.

## License

MIT. See [LICENSE](LICENSE).
