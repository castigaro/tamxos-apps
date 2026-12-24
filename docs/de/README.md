# TamXOs-Apps

Pakete für [TamXOs](https://github.com/castigaro/tamxos), die nicht zum
System gehören: Spiele und andere Anwendungen und die Gastsets, die
manche von ihnen brauchen. Ein Programm ist ein gewöhnliches Programm
auf der Platte, gestartet aus einer Shell oder über eine Verknüpfung auf
dem Desktop, und braucht nichts im Kernel; ein Gastset ist ein Linux,
das der Hypervisor von TamXOs startet. TamXOs selbst, seine Werkzeuge,
die Programme, die es einbettet, und sein kleiner Linux-Gast bleiben in
seinem eigenen Repository. Englisch: [README.md](../../README.md).

## Pakete

| Paket | Version | Braucht TamXOs | Benutzt | Was es ist |
| --- | --- | --- | --- | --- |
| [Chat](chat.md) | 1.0.0 | 1.1.0 | GPU | ein Chat mit einem Sprachmodell auf der Grafikkarte, und `llm.tmxl`, das einmal fragt und ins Log schreibt |
| [GPU](gpu.md) | 1.0.0 | 1.1.0 | – | ein Gastset: Debians Linux mit NVIDIAs Treiber, Ollama mit seinem kleinsten Modell und ffmpeg, gebaut auf einem PC mit Docker |
| [TamX Invaders](tamxinvaders.md) | 1.5.0 | 1.30.0 | – | ein 3D-Weltraumspiel in leuchtenden Vektorlinien oder beleuchteten Low-Poly-Flächen, jede mit eigener Musik: Brocken, die sich teilen, Aliens, Schrott für Upgrades, die besten zehn Läufe; mit Gamepad spielbar |
| [TamX Mars](tamxmars.md) | 1.1.0 | 1.30.0 | – | eine ruhige 3D-Expedition in eine unbekannte Welt: zu Fuß und mit einem Rover, der einen Namen bekommt, Funde für das Labor, Werkstoffe aus dem Ofen, eine Station, die daraus entsteht, und nichts, das dich jagt; drei gespeicherte Welten, auf Deutsch und Englisch, auf dem Handy mit den Fingern oder mit Gamepad spielbar |
| [TamX Puck](tamxpuck.md) | 1.4.0 | 1.30.0 | – | Air-Hockey in einer schwebenden Arena gegen sechs Gegner einer Sci-Fi-Welt, jeder mit eigenem Tisch und eigener Spezialaktion, Dinge auf dem Tisch zum Mitnehmen, drei Gegner frei, sobald die ersten drei besiegt sind; auf dem Handy mit dem Finger oder mit Gamepad spielbar, und ein Duell zweier Spieler über das Netz |
| [Video](video.md) | 1.0.0 | 1.1.0 | GPU | ein Videoplayer: Der Gast dekodiert auf der Grafikkarte, das Fenster zeigt die Bilder mit Ton |
| [Videos](videos.md) | 1.1.0 | 1.1.0 | Video, GPU | die Liste der Videos auf der Platte des Gasts; eine Zeile spielt mit Video |

## Installieren

Jedes Paket wird für sich installiert, wie seine Seite es sagt: welches
TamXOs es braucht, welche Pakete es benutzt, was es sonst braucht, und
die Schritte. Installieren heißt immer einen Ordner kopieren: den eines
Programms nach `/programs/<Name>/`, die Dateien eines Gastsets nach
`/vm/<Name>/`. Ein Programm mit Download hat ein mitlaufendes Release
`<Name>-latest`, dessen `<Name>.zip` immer die neueste Version enthält;
`scripts/release-app.ps1 -Name <Name>` baut dieses ZIP und ersetzt es
mit `-Publish`. TamX Invaders hat eines, `tamxinvaders-latest`, ebenso
TamX Mars, `tamxmars-latest`, und TamX Puck, `tamxpuck-latest`.

## Testen und die Skripte

Die Skripte brauchen einen Checkout von TamXOs mit gebautem
Seed-Compiler (`cd seed && cargo build --release`); ein Programm wird
gegen die `lib/` des Checkouts übersetzt.

1. `scripts/site.env.example` nach `scripts/site.env` kopieren und
   `TAMXOS_DIR` auf den Checkout setzen. Docker-Host und Schlüssel für
   `tam` kommen aus der `scripts/site.env` jenes Checkouts.
2. `scripts/test.ps1` prüft die Einstiege jedes Programms (`main.tmxl`
   und andere mit einem `kmain`) und führt seine Host-Tests aus.
3. `scripts/live-test.ps1` installiert die Programme auf `tamxos-next`,
   wie ihre Seiten es sagen, und spielt TamX Invaders, TamX Puck und TamX Mars
   über den Monitor von QEMU auf dessen Bildschirm; der kleine Gast `linux` von TamXOs
   steht für das Gastset GPU, sodass `llm.tmxl` von Chat und Video gegen
   ihn laufen.

Wie ein Paket aufgebaut ist und was eine Änderung braucht:
[CONTRIBUTING.md](CONTRIBUTING.md).

## Lizenz

MIT, siehe [LICENSE](../../LICENSE).
