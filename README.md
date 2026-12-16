# FileHarbor

**Simple. Safe. Reliable.**

FileHarbor is a lightweight Windows folder-backup utility built with Windows
PowerShell, Windows Forms and Robocopy.

## Features

- Ready-to-use Documents and Pictures profiles
- Editable source and destination paths
- Folder browser for local and network/UNC paths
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
2. Open `src/FileHarbor.ps1` in a text editor.
3. At the top of the script, edit the `$profiles` destination paths to match
   your NAS or external drive.
4. Run `launcher/FileHarbor starten.bat`.

The source folders are initialized from the current Windows user's standard
Documents and Pictures folders. Source and destination paths can also be
changed in the GUI before a backup starts.

## Logs

Runtime logs are written to `Protokolle/` in the project folder. This folder is
excluded from Git because logs can contain personal filenames and paths.

## Project layout

```text
FileHarbor/
├── src/
│   └── FileHarbor.ps1
├── launcher/
│   └── FileHarbor starten.bat
├── docs/
├── Protokolle/                 # generated locally, not committed
├── README.md
├── CHANGELOG.md
├── LICENSE
├── .gitignore
└── setup-github.ps1
```

## GitHub

To initialize the local Git repository and publish it to the authenticated
GitHub account, run `setup-github.ps1` from this folder. The script checks
Git, GitHub CLI authentication, initializes the `main` branch, creates a
public repository named `FileHarbor`, and pushes the first commit.

Review the files before publishing. Do not commit credentials, private paths,
NAS addresses, or backup logs.

## License

MIT. See [LICENSE](LICENSE).
