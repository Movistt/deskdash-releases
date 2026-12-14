# Desk Dashboard – Claude-Plugin

Meldet Claude Code (Freigaben, Fragen, "fertig") an dein Handy. Nötig: die Desk-Dashboard-PC-App läuft.

## Vorher: Git muss installiert sein

Claude Code holt das Plugin über Git. Ohne Git kommt der Fehler "failed to clone marketplace repository" oder "git not found".

1. Prüfen, ob Git da ist (PowerShell): `git --version`. Kommt eine Versionsnummer, weiter bei "Installieren".
2. Git installieren (PowerShell): `winget install --id Git.Git -e`
   Ohne winget: von https://git-scm.com/download/win laden und installieren, alles auf Standard lassen.
3. PowerShell und Claude Code ganz schließen und neu öffnen. Dann nochmal `git --version` prüfen.

## Installieren

1. In Claude Code: `/plugin marketplace add Movistt/deskdash-releases`
2. `/plugin install deskdash@deskdash`
3. Claude Code einmal neu starten (die PC-App setzt beim Start die Variable `DESKDASH_HOOK_TOKEN`).

Tut `/plugin` in der Claude-Desktop-App nichts (öffnet nur die Plugin-Seite), dann in einem PowerShell-Fenster:
`claude plugin marketplace add Movistt/deskdash-releases` und danach `claude plugin install deskdash@deskdash`.

Ist die PC-App aus, fragt Claude wie gewohnt am PC.
