# Changelog

## 1.7 - Custom profiles and app icon

- Added per-user backup profiles stored in `%APPDATA%\FileHarbor\profiles.json`.
- Added profile creation, editing, deletion, and startup loading.
- Added a FileHarbor lighthouse and shield icon to the application.
- Added a helper to create a desktop shortcut with the FileHarbor icon.
- Generalized the application subtitle and minimized the PowerShell console on startup.
- Added the version number to the application title bar.
- Fixed profile loading and rollback compatibility with Windows PowerShell 5.1.
- Kept backup completion and error dialogs in front of the main window.
- Read Robocopy output asynchronously so the window remains responsive during backups.
- Added English and German README files with a privacy-safe application screenshot.

## 1.6 - Live file activity

- Added a live list for newly copied and updated files.
- New files are highlighted in green; updated files in blue.
- Added full file paths to Robocopy output.
- Kept the raw Robocopy output and log files.

## 1.5 - Close button

- Added a dedicated application close button.
- Added a confirmation prompt when a backup is running.

## 1.4 - Editable paths

- Added editable source and destination paths.
- Added folder browsing for local and network paths.
