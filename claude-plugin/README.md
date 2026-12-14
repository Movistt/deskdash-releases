# Desk Dashboard – Claude-Plugin

Meldet Claude Code (Freigaben, Fragen, "fertig") an dein Handy. Nötig: die Desk-Dashboard-PC-App läuft auf demselben PC.
Ist die PC-App aus, fragt Claude wie gewohnt am PC.

## 1. Vorher: Git muss installiert sein

Claude Code holt das Plugin über Git. Ohne Git kommt "failed to clone marketplace repository" oder "git not found".

1. Prüfen (PowerShell): `git --version`. Kommt eine Versionsnummer, weiter bei Schritt 2.
2. Installieren: `winget install --id Git.Git -e`
   Ohne winget: https://git-scm.com/download/win laden, alles auf Standard lassen.
3. PowerShell und Claude Code **ganz schließen und neu öffnen**, dann `git --version` nochmal prüfen.

## 2. Installieren

**Weg A: Knopf in der PC-App** (ab der Version, die ihn enthält)
Einstellungen, Bereich Claude, **"Plugin einrichten (mit Auto-Update)"**. Die App trägt Plugin und Auto-Update in `%USERPROFILE%\.claude\settings.json` ein und legt vorher `settings.json.bak` an. Danach Claude Code neu starten und die Rückfrage zum Vertrauen bestätigen.

**Weg B: Befehle in einem PowerShell-Fenster**
```
claude plugin marketplace add Movistt/deskdash-releases
claude plugin install deskdash@deskdash
```
Danach Claude Code neu starten. (In der Claude-Desktop-App öffnet `/plugin` nur die Plugin-Seite und führt nichts aus, deshalb das Terminal.)

**Weg C: In Claude Code selbst**
`/plugin marketplace add Movistt/deskdash-releases`, dann `/plugin install deskdash@deskdash`, dann Claude Code neu starten.

## 3. Kontrollieren, ob es geklappt hat

1. **Plugin da?** In PowerShell: `claude plugin list`. Dort steht `deskdash@deskdash`, aktiviert, Version 1.0.2 oder neuer.
2. **PC-App läuft?** Das Symbol der App ist im Infobereich (Tray) neben der Uhr.
3. **Schlüssel gesetzt?** Die App legt beim Start die Benutzer-Variable `DESKDASH_HOOK_TOKEN` an. Prüfen:
   `[Environment]::GetEnvironmentVariable('DESKDASH_HOOK_TOKEN','User')` gibt einen langen Text aus (nicht leer).
   Wurde sie gerade erst angelegt: PC-App und Claude Code einmal neu starten.
4. **Der echte Test:** Öffne in Claude Code einen neuen Chat und bitte Claude, eine Datei anzulegen oder einen Befehl auszuführen. Fragt Claude nach einer Erlaubnis, muss die Frage **auf dem Handy** erscheinen. Am Ende kommt eine "fertig"-Meldung.

## 4. Wenn es nicht klappt

| Problem | Was tun |
|---|---|
| "failed to clone ... git not found" | Git installieren (Schritt 1), alles neu öffnen. |
| "Invalid JSON syntax in settings file" | In `%USERPROFILE%\.claude\settings.json` fehlt ein Komma, oder ein Block steht doppelt. Datei öffnen (`notepad "$env:USERPROFILE\.claude\settings.json"`), den eingefügten `hooks`-Block löschen (mit Plugin braucht man ihn nicht). Prüfen: `Get-Content "$env:USERPROFILE\.claude\settings.json" -Raw \| ConvertFrom-Json \| Out-Null; "ok"`. Notfalls die Datei sichern und löschen. |
| `/plugin ...` tut nichts, man landet nur bei den Plugins | Weg B im PowerShell-Fenster nehmen. |
| Plugin ist nicht in `claude plugin list` | Alles entfernen und neu: `claude plugin uninstall deskdash@deskdash`, `claude plugin marketplace remove deskdash`, dann Weg B. Claude Code neu starten. |
| Es steht noch eine alte Version da (z. B. 1.0.1) | `claude plugin marketplace update deskdash` und `claude plugin update deskdash@deskdash`, Claude Code neu starten. Hilft das nicht: wie in der Zeile davor entfernen und neu hinzufügen. |
| Auto-Update lässt sich nicht einschalten | Weg A nehmen (Knopf in der App), oder in der `settings.json` bei `extraKnownMarketplaces` -> `deskdash` den Eintrag `"autoUpdate": true` ergänzen. Von Hand: die zwei Update-Befehle aus der Zeile davor. |
| Nichts kommt aufs Handy | PC-App läuft? Handy ist mit der App gekoppelt? `DESKDASH_HOOK_TOKEN` gesetzt (Schritt 3)? Claude Code nach dem Setzen neu gestartet? Das Plugin spricht nur mit der App auf **demselben PC**. |
| Umlaute (ü) sehen komisch aus | Plugin auf 1.0.2 oder neuer aktualisieren (Zeile "alte Version"). Schon gesendete Meldungen bleiben falsch. |

Hilft nichts davon: [Issue eröffnen](https://github.com/Movistt/deskdash-releases/issues/new/choose) und die Fehlermeldung (ohne Schlüssel und Zugangsdaten) dazuschreiben.
