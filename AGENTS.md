# FileHarbor – Entwicklungsrichtlinien

## Projekt

- Name: FileHarbor
- Claim: Simple. Safe. Reliable.
- Plattform: Windows 11
- Programmiersprache: PowerShell
- Benutzeroberfläche: Windows Forms
- Backup-Engine: Robocopy
- GitHub: wildcardcharacter/FileHarbor

## Entwicklungsprinzipien

1. Arbeite direkt im geöffneten lokalen Projektordner.
2. Untersuche vorhandene Dateien, bevor du Änderungen vornimmst.
3. Erhalte funktionierende Funktionen.
4. Vermeide unnötige Umstrukturierungen.
5. Arbeite nachvollziehbar und modular.
6. Kommentiere komplexere Programmteile.
7. Informiere über jede relevante Änderung.
8. Teste Änderungen möglichst lokal.

## Backup-Sicherheit

- Niemals Dateien im Sicherungsziel automatisch löschen.
- Kein Robocopy `/MIR` verwenden.
- Kein Robocopy `/PURGE` verwenden.
- Vorhandene Sicherungen schützen.
- Netzwerkpfade (UNC) unterstützen.
- Robocopy-Exitcodes 0 bis 7 als Erfolg behandeln.
- Exitcodes ab 8 als Fehler behandeln.

## Geplante Funktionen

- Benutzerdefinierte Sicherungsprofile.
- Profile erstellen, bearbeiten und löschen.
- Freie Auswahl von Quell- und Zielordner.
- Dauerhafte Speicherung unter `%APPDATA%\FileHarbor\profiles.json`.
- Profile beim Programmstart laden.

## Git und GitHub

- Lokale Änderungen haben Vorrang.
- Vor jedem Commit Änderungen überprüfen.
- Keine Veröffentlichung ohne ausdrückliche Zustimmung.
- Keine Zugangsdaten oder privaten Informationen committen.
- Keine Protokolle oder temporären Dateien veröffentlichen.

## Arbeitsablauf

1. Bestand untersuchen.
2. Änderungen planen.
3. Änderungen lokal umsetzen.
4. Tests durchführen.
5. Ergebnisse zusammenfassen.
6. Auf Freigabe für Git-Commit und Veröffentlichung warten.

## Kommunikation

- Antworte auf Deutsch.
- Erkläre technische Entscheidungen verständlich.
- Frage bei unklaren Anforderungen nach.
- Verändere keine wichtigen Funktionen ohne Rücksprache.
- Arbeite schrittweise und nicht mehrere große Änderungen gleichzeitig.
