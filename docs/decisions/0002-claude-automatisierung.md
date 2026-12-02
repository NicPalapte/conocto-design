# DS-0002 – Claude hält Sperrzeit und Bot-Regeln technisch ein

- **Status:** akzeptiert
- **Datum:** 2026-12-02
- **Anlass:** Nico, 02.12.2026: „Gerne aufsetzen, aber für die kommende Schicht“ (Empfehlung
  für Claude-Automatisierungen, gleich in allen vier Conocto-Repos)

## Entscheidung

- Zwei Prüfungen laufen, bevor Claude etwas ausführt (Hooks in `.claude/settings.json`):
  - `sperrzeit.sh`: Mo–Fr 06:45–19:00 (Berlin) kein Commit, Push, Branch, Merge, Tag, kein
    schreibender GitHub-Aufruf. Wochenende frei. Keine Abschaltung. Ausnahme: Läufe in GitHub
    Actions (z. B. der Review-Agent in der CI), erkannt an der Runner-Umgebung.
  - `bot-dateien.sh`: kein Ändern von `CHANGELOG.md`, `docs/decisions/README.md`,
    `package-lock.json`, `tokens/tokens.css` und der Version in `package.json`.
    Claude bekommt die erlaubte Alternative genannt.
- Nur im Designsystem: `tokens-bauen.sh` erzeugt nach jeder Änderung an `tokens/tokens.json`
  sofort `tokens/tokens.css` neu (läuft unter 1 s).
- Skill `entscheidung-anlegen` legt neue Entscheidungen nach DS-0001 an.
- context7 (`.mcp.json`) liefert aktuelle Bibliotheks-Doku. Es gehen nur Bibliotheksnamen und
  Suchbegriffe hinaus, kein Schlüssel im Repo.
- `sperrzeit.sh`, `bot-dateien.sh`, `test_hooks.sh` und der Skill sind in allen vier Repos
  wortgleich (wie `.github/conocto/entscheidungen.py`). Änderung nur gemeinsam.

## Verworfen

- Sperrzeit nur als Text-Regel: Claude kann sie übersehen; die Git-Historie muss sie belegen.
- Abschalt-Variable („Override“): würde die Sperrzeit aushebeln. Nur `test_hooks.sh` ersetzt die
  Uhr (`--testuhr` plus `CONOCTO_JETZT`); eine Variable allein wirkt nicht.

## Folgen

- Die Hooks sind eine Leitplanke, kein Schloss: Sie prüfen nur den Befehl selbst, nicht was in
  einem Skript steht, das er startet. Schreibt Claude per Shell (`sed`, `>`) in geschützte
  Dateien, greift der Hook ebenfalls nicht; das bleibt Regel in `CLAUDE.md`.
- Hooks prüfen mit `bash .claude/hooks/test_hooks.sh`.
