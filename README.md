# Desk Dashboard

Dein Android-Handy als Schreibtisch-Dashboard, gesteuert von deinem Windows-PC. Wischbare Kachel-Stapel für Musik, Steam, Discord, Stundenplan, Timer, Claude und mehr.

## Installieren

1. **PC:** [DeskDashboard.exe](https://github.com/Movistt/deskdash-releases/releases/latest/download/DeskDashboard.exe) laden und starten.
   Es gibt keinen Installer: Leg die Datei zuerst in einen festen Ordner (zum Beispiel `C:\Users\<Name>\DeskDashboard`) und starte sie von dort, nicht aus "Downloads". Der Dateiname muss `DeskDashboard.exe` bleiben, sonst klappen Updates nicht.
   Windows zeigt eventuell "Unbekannter Herausgeber": auf "Weitere Informationen" und "Trotzdem ausführen" klicken.
   Danach die Firewall-Frage einmal mit Ja beantworten.
2. **Handy (Android):** [app.apk](https://github.com/Movistt/deskdash-releases/releases/latest/download/app.apk) laden und installieren.
   Dafür "Unbekannte Quellen" für den Browser erlauben. Die App führt dich beim Start durch die nötigen Berechtigungen.
3. **Koppeln:** Am PC im Tray-Symbol (unten rechts bei der Uhr) "Handy koppeln" wählen und den QR-Code mit der App scannen.

Handy und PC müssen im selben WLAN sein (oder per Bluetooth gekoppelt).

## Bedienen

- Am PC: Tray-Symbol anklicken, "Desk Dashboard öffnen". Dort stellst du ein, welche Kacheln auf dem Handy erscheinen, ihre Größe und Reihenfolge.
- Am Handy: Kacheln antippen zum Aufklappen, Stapel nach links und rechts wischen.

## Updates

Die PC-App sucht alle 10 Minuten selbst nach Updates und installiert sie. Neue Handy-Versionen gibt sie ans Handy weiter. Von Hand: Tray-Symbol, "Nach Update suchen" (oder in den Einstellungen), "Nach Update suchen".

## Claude auf dem Handy

Claude Code kann dir Meldungen ("fertig", "braucht Antwort"), den Fortschritt der Aufgabenliste und Berechtigungsfragen aufs Handy schicken. Du kannst dort Berechtigungen erlauben oder ablehnen.

Einrichten, einmalig, in Claude Code eingeben (im Editor unter Einstellungen gibt es dafür Kopier-Knöpfe):

```
/plugin marketplace add Movistt/deskdash-releases
```

```
/plugin install deskdash@deskdash
```

Vorher muss **Git** installiert sein (Prüfen: `git --version`, Installieren: `winget install --id Git.Git -e`, danach PowerShell und Claude Code neu öffnen). Danach Claude Code neu starten. Das Plugin spricht nur mit der PC-App auf demselben PC. Mehr dazu: [claude-plugin/README.md](claude-plugin/README.md).

Hinweis: Damit ein Handy Berechtigungen erlauben darf, schaltest du es am PC frei: Einstellungen, "Claude-Code-Freigaben", Handy antippen und bestätigen.

## Beta-Version (für Tester)

Wer Vorab-Versionen testen will, bekommt von mir einen persönlichen Beta-Key. Eintragen am PC: "Desk Dashboard öffnen", Einstellungen, Feld "Beta-Key", "Speichern". Die App prüft den Key sofort. Leeres Feld und "Speichern" schaltet die Beta wieder aus.

## Probleme?

- **Handy findet den PC nicht:** gleiches WLAN? Firewall-Frage beim ersten Start mit Ja beantwortet? Sonst den QR-Code neu scannen.
- **Update kommt nicht:** Läuft die PC-App (Tray-Symbol)? Dann "Nach Update suchen" drücken. Das Protokoll liegt unter `%APPDATA%\DeskDashboard\log.txt`.
- **Claude-Meldungen kommen nicht an:** Plugin installiert und Claude Code neu gestartet? In einem neuen Chat testen.

## Fehler melden und Ideen

Hilft nichts davon? Dann bitte ein [Issue eröffnen](https://github.com/Movistt/deskdash-releases/issues/new). Bitte dazuschreiben:

- Was du gemacht hast und was passiert ist (am besten mit Screenshot).
- Deine Version (steht in "Desk Dashboard öffnen", Einstellungen).
- Die letzten Zeilen aus `%APPDATA%\DeskDashboard\log.txt`. Schau vorher kurz drüber, ob da nichts Persönliches steht.

Ideen und Wünsche sind genauso willkommen, ebenfalls als Issue.

## Datenschutz

Desk Dashboard hat keinen eigenen Server und sammelt nichts über dich. Handy und PC reden nur direkt miteinander (WLAN oder Bluetooth, verschlüsselt). Zugangsdaten und Kopplungsschlüssel bleiben auf deinem PC (an dein Windows-Konto gebunden) und auf deinem Handy.

Der PC spricht nur dann mit dem Internet, wenn du die jeweilige Kachel benutzt:

- **GitHub:** Update-Suche. GitHub sieht dabei deine IP-Adresse.
- **Spotify, Steam, Discord:** nur wenn du das Konto verbunden hast.
- **Stundenplan:** der Kalender-Link, den du selbst einfügst.
- **Liedtexte:** Titel und Interpret gehen an lrclib.net.

Was die Claude-Erweiterung sieht (Meldungen, Berechtigungsfragen), geht nur an die PC-App auf demselben PC und von dort an dein gekoppeltes Handy.

## Prüfen, ob die Dateien echt sind

Bei jedem [Release](https://github.com/Movistt/deskdash-releases/releases) stehen die SHA-256-Prüfsummen von `DeskDashboard.exe` und `app.apk`. Vergleichen mit:

```
Get-FileHash .\DeskDashboard.exe -Algorithm SHA256
```

Die Programme sind nicht digital signiert, deshalb warnt Windows beim ersten Start.

## Lizenz und Haftung

Desk Dashboard ist Freeware: Du darfst es kostenlos benutzen und unverändert weitergeben. Verändern, zerlegen oder verkaufen ist nicht erlaubt. Siehe [LICENSE](LICENSE). Es gibt keine Garantie, die Nutzung geschieht auf eigene Verantwortung.

Nicht verbunden mit Spotify, Discord, Steam, Google oder Anthropic. Alle Namen gehören ihren Besitzern.
