<img src="icon.svg" width="88" alt="Dartuvo">

# Dartuvo

**[Deutsch](#deutsch) · [English](#english)**

![Dartuvo auf dem TV / on the TV](bilder/de/screen-1.webp)

## Deutsch

Kostenloser Dart-Zähler für PC, TV und Handy. Kein Abo, kein Konto, keine Werbung. Alles läuft bei dir zu Hause.

### [⬇ Für Windows laden](https://lenfi19.github.io/bullseye-updates/)

Für Linux und den Raspberry Pi steht der Befehl [unten](#installieren).

| Bereich | Was drinsteckt |
|---|---|
| **Spiele** | 30 Spiele und 16 Varianten: X01, Cricket, Around the Clock, Killer, Shanghai und mehr |
| **Gegner** | Bots vom Neuling bis zum Profi, Karriere mit 21 Gegnern |
| **Online (Beta)** | Gegen Freunde an ihrem eigenen Board, Ende-zu-Ende verschlüsselt. Noch nicht zwischen echten Haushalten erprobt |
| **Wettkampf** | Turniere, Ligen, Clubs mit Wappen, Rangliste |
| **Training** | Übungen, Tagesaufgabe, Coach und Statistik |
| **Anzeigen** | 22 fertige Screens für TV und Monitor, eigene aus Kacheln |
| **Ton** | Caller mit 39 Stimmen auf Deutsch und Englisch, freche Sprüche, alles abschaltbar |
| **Handy** | Eingabe im Browser, ohne App |
| **Kameras (Beta)** | 1 bis 8 USB-Kameras oder Handys erkennen Darts. Noch kaum an echten Boards erprobt |

### Live-Show und Screens

![Live-Show mit Kommentator](bilder/de/live.webp)

- **Live-Show:** ein Screen wie im Fernsehen für alle, die zuschauen. Läuft im eigenen WLAN, mit Kommentator und QR-Codes zum Mittippen
- **Mehrere Screens:** auf jedem Monitor, TV und Tablet ein anderer, alle gleichzeitig
- **Eigene Screens:** aus Kacheln, mit deinem Logo

### Streamen und Discord

![Einblendung für einen Stream](bilder/de/stream.webp)

- **OBS und TikTok LIVE Studio:** durchsichtige Einblendungen als Browserquelle, mit Platz für die Webcam
- **Twitch:** Der Chat stimmt ab, stellt Aufgaben oder tritt selbst als Gegner an, ohne Anmeldung
- **Discord:** Ergebnisse, 180er und Turniersieger landen von selbst in deinem Kanal, auf Wunsch mit Video
- **Streamer-Schutz:** blendet Netzwerkadressen und QR-Codes aus

### Was du brauchst

| | Ohne Kameras | Mit 3 Kameras |
|---|---|---|
| Windows | 10 oder 11, 64 Bit | 10 oder 11, 64 Bit |
| Linux | ab Debian 12 oder Ubuntu 22.04, 64 Bit | ab Debian 12 oder Ubuntu 22.04, 64 Bit |
| Raspberry Pi | 4 oder 5, 64 Bit | noch nicht getestet |
| Arbeitsspeicher | 4 GB | 8 GB |
| Prozessor | aus den letzten 10 Jahren | 4 Kerne |
| Freier Platz | 2 GB | 4 GB |

### Installieren

1. Auf der [Download-Seite](https://lenfi19.github.io/bullseye-updates/) „Für Windows laden“ anklicken.
2. Datei starten. Windows warnt, weil der Installer noch nicht signiert ist: „Weitere Informationen“, dann „Trotzdem ausführen“.
3. Beim ersten Start zeigt eine kurze Tour das Wichtigste.

**Lieber mit der Eingabeaufforderung (CMD)?** Diese Zeile lädt Dartuvo, prüft die Datei und startet den Installer:

```bat
curl -fsSL https://lenfi19.github.io/bullseye-updates/install.cmd -o "%TEMP%\dartuvo.cmd" && "%TEMP%\dartuvo.cmd"
```

**Linux oder Raspberry Pi?** Diese Zeile im Terminal lädt, prüft und installiert Dartuvo:

```sh
curl -fsSL https://lenfi19.github.io/bullseye-updates/install.sh | sh
```

**Schon installiert?** Updates kommen im Programm, unter **Einstellungen → System**. Das gilt auch, wenn es bei dir noch Bullseye heißt: So hieß Dartuvo bis Version 0.13, alle Daten bleiben.

<details><summary>Von Hand laden</summary>

GitHub lehnt große Dateien ab, deshalb ist der Installer in Teile zerlegt.

1. Oben links statt `main` den Zweig mit der neuesten Version wählen, zum Beispiel `v0.15.1`.
2. Alle Teile (`.01`, `.02` und so weiter) in denselben leeren Ordner laden. Sie tragen noch den alten Namen, damit ältere Versionen sie finden.
3. Dort die Eingabeaufforderung öffnen: `copy /b Bullseye-Setup.exe.* Dartuvo-Setup.exe`

Die Prüfsumme (SHA-256) der fertigen Datei steht in `latest.json`.
</details>

---

## English

Free darts scorer for PC, TV and phone. No subscription, no account, no adverts. Everything runs at your home.

### [⬇ Download for Windows](https://lenfi19.github.io/bullseye-updates/)

For Linux and the Raspberry Pi the command is [below](#install).

| Area | What is inside |
|---|---|
| **Games** | 30 games and 16 variants: X01, cricket, Around the Clock, killer, Shanghai and more |
| **Opponents** | Bots from novice to pro, a career with 21 opponents |
| **Online (beta)** | Against friends at their own board, end-to-end encrypted. Not yet tried between real homes |
| **Competition** | Tournaments, leagues, clubs with a crest, ranking |
| **Training** | Exercises, daily task, coach and statistics |
| **Displays** | 22 ready screens for TV and monitor, your own made of tiles |
| **Sound** | Caller with 39 voices in German and English, cheeky lines, all of it can be switched off |
| **Phone** | Enter darts in the browser, no app needed |
| **Cameras (beta)** | 1 to 8 USB cameras or phones detect darts. Hardly tried at real boards yet |
| **Learns with every game** | Your answers teach the cameras where exactly the darts are. Only what passes a check is used |

### Live show and screens

![Live show with a commentator](bilder/en/live.webp)

- **Live show:** a screen like on TV for everyone watching. Runs in your own Wi-Fi, with a commentator and QR codes to guess along
- **Several screens:** a different one on every monitor, TV and tablet, all at the same time
- **Your own screens:** made of tiles, with your logo

### Streaming and Discord

![Overlay for a stream](bilder/en/stream.webp)

- **OBS and TikTok LIVE Studio:** transparent overlays as a browser source, with room for your webcam
- **Twitch:** the chat votes, sets tasks or plays as an opponent itself, no sign-in
- **Discord:** results, 180s and tournament winners appear in your channel by themselves, with video if you like
- **Streamer protection:** hides network addresses and QR codes

### What you need

| | Without cameras | With 3 cameras |
|---|---|---|
| Windows | 10 or 11, 64 bit | 10 or 11, 64 bit |
| Linux | from Debian 12 or Ubuntu 22.04, 64 bit | from Debian 12 or Ubuntu 22.04, 64 bit |
| Raspberry Pi | 4 or 5, 64 bit | not tested yet |
| Memory | 4 GB | 8 GB |
| Processor | from the last 10 years | 4 cores |
| Free space | 2 GB | 4 GB |

### Install

1. Click “Download for Windows” on the [download page](https://lenfi19.github.io/bullseye-updates/).
2. Start the file. Windows warns because the installer is not signed yet: “More info”, then “Run anyway”.
3. At the first start a short tour shows the essentials.

**Prefer the command prompt (CMD)?** This line loads Dartuvo, checks the file and starts the installer:

```bat
curl -fsSL https://lenfi19.github.io/bullseye-updates/install.cmd -o "%TEMP%\dartuvo.cmd" && "%TEMP%\dartuvo.cmd"
```

**Linux or Raspberry Pi?** This line in a terminal loads, checks and installs Dartuvo:

```sh
curl -fsSL https://lenfi19.github.io/bullseye-updates/install.sh | sh
```

**Already installed?** Updates arrive inside the program, under **Settings → System**. That is also true if yours is still called Bullseye: that was the name of Dartuvo up to version 0.13, all data stays.

<details><summary>Download by hand</summary>

GitHub refuses large files, so the installer is cut into parts.

1. At the top left choose the branch of the newest version instead of `main`, for example `v0.15.1`.
2. Load all parts (`.01`, `.02` and so on) into the same empty folder. They still carry the old name so that older versions find them.
3. Open a command prompt there: `copy /b Bullseye-Setup.exe.* Dartuvo-Setup.exe`

The checksum (SHA-256) of the finished file is in `latest.json`.
</details>

---

Made by [LenFi](https://www.lenfi.uk). Twitch, TikTok, Discord, OBS, Spotify and WLED belong to their owners. Dartuvo is not affiliated with them.
