# TamXOs-Apps

Programme für [TamXOs](https://github.com/castigaro/tamxos), die nicht
zum System gehören: Spiele und andere Anwendungen. Jedes ist ein
gewöhnliches Programm auf der Platte, gestartet aus einer Shell oder
über eine Verknüpfung auf dem Desktop, und braucht nichts im Kernel.
TamXOs selbst, seine Werkzeuge und die Programme, die es einbettet,
bleiben in seinem eigenen Repository. Englisch: [README.md](../../README.md).

## Programme

| Programm | Version | Braucht TamXOs | Was es ist |
| --- | --- | --- | --- |
| [TamX Invaders](tamxinvaders.md) | 1.0.0 | 1.1.0 | ein 3D-Weltraumspiel in leuchtenden Vektorlinien: Brocken, die sich teilen, Aliens, Schrott für Upgrades, die besten zehn Läufe |

## Installieren

Jedes Programm wird für sich installiert, wie seine Seite es sagt:
welches TamXOs es braucht, was es sonst braucht, und die Schritte.

## Testen und die Skripte

Die Skripte brauchen einen Checkout von TamXOs mit gebautem
Seed-Compiler (`cd seed && cargo build --release`); ein Programm wird
gegen die `lib/` des Checkouts übersetzt.

1. `scripts/site.env.example` nach `scripts/site.env` kopieren und
   `TAMXOS_DIR` auf den Checkout setzen. Docker-Host und Schlüssel für
   `tam` kommen aus der `scripts/site.env` jenes Checkouts.
2. `scripts/test.ps1` prüft die `main.tmxl` jedes Programms und führt
   seine Host-Tests aus.
3. `scripts/live-test.ps1` installiert jedes Programm auf `tamxos-next`,
   wie seine Seite es sagt, und spielt es über den Monitor von QEMU auf
   dessen Bildschirm.

Wie ein Programm aufgebaut ist und was eine Änderung braucht:
[CONTRIBUTING.md](CONTRIBUTING.md).

## Lizenz

MIT, siehe [LICENSE](../../LICENSE).
