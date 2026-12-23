# Bullseye

Hier liegen die fertigen Installer des Dart-Zählers Bullseye für Windows 10 und 11 (64 Bit).

**Download mit einem Klick:** https://lenfi19.github.io/bullseye-updates/

**Bullseye ist schon installiert (ab 0.11.0):** Neue Versionen kommen über das Programm, unter **Einstellungen → System → Nach Updates suchen**. Von Hand muss hier niemand etwas laden.

**Zum ersten Mal installieren:** Der Installer ist in Teile zerlegt, weil GitHub große Dateien ablehnt.

1. Oben links statt `main` den Zweig mit der neuesten Version wählen, zum Beispiel `v0.11.0`.
2. Alle Teile `Bullseye-Setup.exe.01`, `.02` und so weiter in denselben leeren Ordner laden.
3. In diesem Ordner die Eingabeaufforderung öffnen und die Teile zusammensetzen:
   `copy /b Bullseye-Setup.exe.* Bullseye-Setup.exe`
4. `Bullseye-Setup.exe` starten.

`latest.json` nennt die neueste Version, die Zahl der Teile und die Prüfsumme (SHA-256) des ganzen Installers. Das Programm prüft sie vor jeder Installation.

---

These are the installers of the darts scorer Bullseye for Windows 10 and 11 (64 bit).

**Download with one click:** https://lenfi19.github.io/bullseye-updates/

**Already installed (0.11.0 or newer):** new versions come through the program, under **Settings → System → Check for updates**.

**Installing for the first time:** choose the branch of the newest version at the top left, download all parts into one empty folder, open a command prompt there, join them with `copy /b Bullseye-Setup.exe.* Bullseye-Setup.exe` and start the result.

`latest.json` names the newest version, the number of parts and the checksum (SHA-256) of the whole installer. The program checks it before every installation.
