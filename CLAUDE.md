# conocto-design – Regeln für Claude

- Zweck: gemeinsames Designsystem aller Conocto-Produkte. Nur fachfreie Bausteine; nichts mit LV-, GAEB- oder BIM-Logik.
- Quelle aller Werte: `tokens/tokens.json`. `tokens/tokens.css` nur über `npm run tokens` erzeugen, nie von Hand ändern.
- Farben im Code nur als `var(--name)`; keine Hex-Werte in `src/` (Ausnahme: weiße Schrift auf `accent-fill`).
- Akzent heißt `accent*` (nicht `blue*` wie im LV-Viewer).
- Neuer Baustein: `src/<Name>.tsx` + Export in `src/index.ts` + Fall in `scripts/smoke.mjs` + Eintrag in `claude-skill/conocto-design/SKILL.md`.
- Vor jedem Commit: `npm run check:tokens` und `npm test`.
- Hooks in `.claude/settings.json`: `sperrzeit.sh` blockt Git-/GitHub-Schreiben Mo–Fr 06:45–19:00
  (Berlin), `bot-dateien.sh` blockt `CHANGELOG.md`, `docs/decisions/README.md`, Version, Lockdatei,
  `tokens/tokens.css`, `tokens-bauen.sh` startet nach Änderung an `tokens.json` `npm run tokens`.
  Nicht abschwächen. Prüfen: `bash .claude/hooks/test_hooks.sh`.
- Neue Entscheidung: Skill `entscheidung-anlegen`.
- context7 nur für Bibliotheks-Doku; nie LV-Inhalte oder Projekttexte als Suchbegriff.
- Strikte TS-Types, kein `any`. Zeilenlänge ≤ 100.
- Commits: Conventional Commits, Scopes `tokens · components · assets · docs · ci`.
- Texte für den Owner (README, docs/) in einfachem Deutsch, Ergebnis zuerst; Owner ist kein Software-Experte.
- Entscheidungen nur als `docs/decisions/neu-<titel>.md` mit `# NEU – Titel`; nach außen `DS-NNNN`.
  Verboten: Nummer selbst vergeben, Zeile in `docs/decisions/README.md`, Version in `package.json`,
  `CHANGELOG.md` oder Tag von Hand. Stattdessen `changes/<titel>.md`; Nummer, Version, Changelog
  und Tag macht `.github/workflows/entscheidungen.yml` nach dem Merge.
- `.github/conocto/entscheidungen.py` ist in allen vier Conocto-Repos gleich, nur gemeinsam ändern.
