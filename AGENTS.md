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

- FileHarbor darf niemals automatisch Dateien im Sicherungsziel löschen.
- Robocopy `/MIR` darf nicht verwendet werden.
- Robocopy `/PURGE` darf nicht verwendet werden.
- Robocopy-Exitcodes 0 bis 7 gelten als erfolgreicher Abschluss.
- Robocopy-Exitcodes ab 8 gelten als Fehler.
- Private Informationen, Zugangsdaten und persönliche Daten dürfen nicht auf GitHub veröffentlicht werden.
- Vorhandene Sicherungen schützen.
- Netzwerkpfade (UNC) unterstützen.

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
