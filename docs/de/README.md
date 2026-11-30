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

Auf einem laufenden TamXOs von Hand: den Ordner eines Programms nach
`/programs/<Name>/` kopieren (`scp -O -r programs/tamxinvaders <Nutzer>@<Adresse>:/programs/`)
und es dann mit der rechten Maustaste auf freier Fläche,
`new shortcut...`, auf den Desktop legen oder in einer Shell:

```
shortcut add "TamX Invaders" start /programs/tamxinvaders
shortcut icon "TamX Invaders" /programs/tamxinvaders/icon.ppm
```

## Testen und die Skripte

Die Skripte brauchen einen Checkout von TamXOs mit gebautem
Seed-Compiler (`cd seed && cargo build --release`); ein Programm wird
gegen die `lib/` des Checkouts übersetzt.

1. `scripts/site.env.example` nach `scripts/site.env` kopieren und
   `TAMXOS_DIR` auf den Checkout setzen. Docker-Host und Schlüssel für
   `tam` kommen aus der `scripts/site.env` jenes Checkouts.
2. `scripts/test.ps1` prüft die `main.tmxl` jedes Programms und führt
   seine Host-Tests aus.
3. `scripts/install.ps1` kopiert die Programme nach `tamxos-next`
   (`-Instance ""` für `tamxos`, `-HostName <Adresse> -User <Name>` für
   einen PC, `-Key <Datei>` für seinen Schlüssel), nachdem es die TamXOs-Version geprüft hat, die jedes
   braucht; `-Shortcut` legt jedes mit seinem Bild auf den Desktop
   jenes Nutzers, `-Program <Name>` nimmt eines.
4. `scripts/live-test.ps1` installiert auf `tamxos-next` und spielt
   jedes Programm über den Monitor von QEMU auf dessen Bildschirm.

Wie ein Programm aufgebaut ist und was eine Änderung braucht:
[CONTRIBUTING.md](CONTRIBUTING.md).

## Lizenz

MIT, siehe [LICENSE](../../LICENSE).
