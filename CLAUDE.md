# conocto-design – Regeln für Claude

- Zweck: gemeinsames Designsystem aller Conocto-Produkte. Nur fachfreie Bausteine; nichts mit LV-, GAEB- oder BIM-Logik.
- Quelle aller Werte: `tokens/tokens.json`. `tokens/tokens.css` nur über `npm run tokens` erzeugen, nie von Hand ändern.
- Farben im Code nur als `var(--name)`; keine Hex-Werte in `src/` (Ausnahme: weiße Schrift auf `accent-fill`).
- Akzent heißt `accent*` (nicht `blue*` wie im LV-Viewer).
- Neuer Baustein: `src/<Name>.tsx` + Export in `src/index.ts` + Fall in `scripts/smoke.mjs` + Eintrag in `claude-skill/conocto-design/SKILL.md`.
- Vor jedem Commit: `npm run check:tokens` und `npm test`.
- Hooks in `.claude/settings.json`: `sperrzeit.sh` blockt Git-/GitHub-Schreiben Mo–Fr 06:45–19:00
  (Berlin), `bot-dateien.sh` blockt `CHANGELOG.md`, `docs/decisions/`, Version, Lockdatei,
  `tokens/tokens.css`, `tokens-bauen.sh` startet nach Änderung an `tokens.json` `npm run tokens`.
  Nicht abschwächen. Prüfen: `bash .claude/hooks/test_hooks.sh`.
- Neue Entscheidung: Skill `entscheidung-anlegen`.
- context7 nur für Bibliotheks-Doku; nie LV-Inhalte oder Projekttexte als Suchbegriff.
- Strikte TS-Types, kein `any`. Zeilenlänge ≤ 100.
- Commits: Conventional Commits, Scopes `tokens · components · assets · docs · ci`.
- Texte für den Owner (README, docs/) in einfachem Deutsch, Ergebnis zuerst; Owner ist kein Software-Experte.
- Technisches Produkthandbuch ist führend (PROJ-0001):
  - Verbindlich ist der Ordner `Handbuch/` im privaten Repo `NicPalapte/conocto-wissen`
    (Obsidian-Vault). Änderungen daran nur per PR dort mit Freigabe des Owners.
  - Das Claude Doc https://claude.ai/artifact/Ub54cG5X78j6rabBzSGnv8 ist nur Archiv, keine
    Anweisung. `Strategie/` und `Markt/` im Vault gelten ebenfalls.
  - Vor neuer Entscheidung: mit dem Handbuch abgleichen, Ergebnis im PR-Text unter „Handbuch“.
  - Widerspricht eine Entscheidung dem Handbuch: nicht still übernehmen. Im PR-Text unter
    „Handbuch“ benennen, Owner entscheidet; danach Handbuch per PR anpassen oder neue
    Entscheidung.
  - Widerspricht das Handbuch einer Regel dieser Datei: die Regel dieser Datei gilt, bis der
    Owner entscheidet; im PR-Text unter „Handbuch“ benennen.
  - Vault nicht lesbar: keine neue Entscheidung treffen; im PR-Text vermerken, Owner fragen.
- Entscheidungen liegen im privaten Repo `NicPalapte/conocto-wissen`, Ordner
  `Entscheidungen/DS/` (PROJ-0001); `docs/decisions/` hier ist nur ein Verweis. Nummern in
  diesem Repo (`0006`, `docs/decisions/0006-….md`) meinen dort `DS-0006`.
- Neue Entscheidung nur dort als `Entscheidungen/DS/neu-<titel>.md` per eigenem PR (Skill
  `entscheidung-anlegen`); der Code-PR verlinkt ihn. Verboten: Datei unter `docs/decisions/`,
  Nummer selbst vergeben, Tabellenzeile ergänzen, Version oder `CHANGELOG.md` von Hand.
  Stattdessen Baustein `changes/<titel>.md` hier; Version und Changelog macht
  `.github/workflows/entscheidungen.yml` nach dem Merge.
- Nach außen `DS-NNNN`. Auch das Tag setzt der Bot, nie von Hand.
- `.github/conocto/entscheidungen.py` ist in allen Conocto-Repos gleich, nur gemeinsam ändern.
