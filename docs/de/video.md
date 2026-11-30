# Video

Ein Videoplayer für TamXOs ab 1.1.0, Version 1.0.0: Ein Linux-Gast
dekodiert das Video, auf der Grafikkarte im Gastset [GPU](gpu.md), und
der Player zeigt die Bilder im Takt des Videos, mit seinem Ton.
[Videos](videos.md) listet die Videos auf der Platte des Gasts.
Englisch: [../video.md](../video.md).

## Installieren

Video braucht TamXOs ab 1.1.0 (`version` in einer Shell nennt das
laufende) und benutzt das Gastset [GPU](gpu.md), installiert in
`/vm/gpu/`, wie seine Seite es sagt; es bringt ffmpeg mit. Testbilder
spielt auch der kleine Gast `linux` von TamXOs.

1. Den Ordner `programs/video` dieses Repositorys nach `/programs/` auf
   dem TamXOs kopieren, als Admin, da nur Admins dort Einträge anlegen
   dürfen:

   ```
   scp -O -r programs/video <Admin>@<Adresse>:/programs/
   ```

2. Es startet mit `start /programs/video <Quelle>`; die Videoliste
   [Videos](videos.md) startet es aus einer Zeile.

Eine neuere Version wird genauso über die alte installiert.

## Benutzen

Der Daemon des Gasts startet ffmpeg und schreibt die Bilder in einen
Ring im gemeinsamen Speicher des Gasts, und der Player nimmt sie im
Takt des Videos heraus. Den Gast mit einem ausreichend großen Speicher
starten: Ein Bild von 1280x720 braucht 3686400 Bytes, `shm 8` fasst also
zwei davon, `shm 16` vier und `shm 32` neun; die 4 MiB ohne `shm`
reichen für kleine Größen wie 320x180.

```
start /programs/video http://<Server>/film.mp4
start /programs/video /mnt/disk/videos/film.mp4 gpu 960x540
start /programs/video test:300 linux 320x180
```

Die Argumente sind die Quelle, der Name des Gasts (Vorgabe `gpu`) und
die Größe des Bilds (16x16 bis 1920x1080; der Gast skaliert das Video
darauf), dann `from=<Sekunden>`, um so weit hinten zu beginnen, und
`sound=<wohin>`. Ohne Größe ist es das größte 16:9-Bild bis 1920x1080,
das in den Platz des Fensters passt; auf einem Bildschirm ohne Desktop
1280x720. Die Quelle ist alles, was ffmpeg im Gast liest: eine
`http://`-Adresse, die der Gast erreicht (ein Server, der
Range-Anfragen beantwortet, etwa busybox' `httpd`, nginx oder Apache),
oder ein Pfad im Gast wie eine Datei auf seiner Platte; `test:<n>`
erzeugt n Testbilder mit 30 je Sekunde ohne ffmpeg (`test:<n>:<fps>`
mit einer anderen Rate).

Das Fenster zeigt das Bild unter einer Statuszeile: der Gast, die
Größe, die Bildrate und wie der Gast dekodiert (`cuda` auf der Karte,
`software` auf dem Prozessor, `test`), dann die Nummer des Bilds, die
Zeit im Video und die verworfenen Bilder, und am Ende `paused`, `ended`
oder ein Fehler. Ein Bild, das zu spät kommt, wird zugunsten des
neuesten fälligen übersprungen, so behält das Video sein Tempo.

| Taste | Bewirkt |
| --- | --- |
| Leertaste | Pause und weiter |
| Links, Rechts | 10 s zurück oder vor |
| Bild hoch, Bild runter | eine Minute zurück oder vor |
| F10, Esc, `q` | beenden |

Ein Sprung schließt den Strom und öffnet einen an der neuen Stelle.
Mehrere Videos laufen gleichzeitig: Der Daemon gibt jedem einen Bereich
des gemeinsamen Speichers.

`sound=<wohin>` sagt, wohin der Ton geht: `browser` (Vorgabe) spielt ihn
in der Seite des Web-Desktops und im nativen Viewer, `pc` aus den
Lautsprechern dieses PCs, über den eigenen Tontreiber von TamXOs, wenn
es den HD-Audio-Controller hat (`snd` nennt ihn), sonst über die
Soundkarte des Gasts, `both` beides, `off` keinen. Für die Soundkarte
des Gasts braucht es den HD-Audio-Controller, mit der Grafikkarte
übergeben (`pci 00:1f.3` unter den Startwörtern). Ein Browser spielt Ton
erst nach einer Berührung, einem Klick oder einer Taste auf der Seite.

Solange der Gast die Grafikkarte hat, gehört der Monitor dem Gast, also
sieht man das Fenster über den Web-Desktop oder den nativen Viewer.
Über SSH ohne Desktop-Sitzung gestartet, spielt der Player blind: Er
loggt `video: no window, playing blind`, nimmt die Bilder im selben
Takt heraus und endet mit seiner letzten Zeile.

Das Log (`log <id>`) beginnt mit der ersten Antwort des Gasts, etwa
`video: video 1280x720 30/1 18000 9 cuda`, und endet mit einer Zeile wie
`video: 1280x720 30/1 fps cuda, 17950 shown, 50 dropped of 18000 in
600110 ms`. Fehler beenden es mit einer eigenen Zeile: `video: no guest
<Name>`, `video: no shared memory`, `video: error: …` vom Gast (`share
too small, 8 MiB needed`, `no ffmpeg` in einem Gast ohne die Platte von
gpu), `video: bad ring: …`. Während ein Video läuft, bedient der Daemon
des Gasts nichts anderes.

## Wie es gebaut ist

- `main.tmxl` – das Fenster, der Strom über `/lib/guest.tmxl`, der Takt
  und der Ton.
- `ring.tmxl` – liest und prüft den Ring im gemeinsamen Speicher: den
  Kopf, die Plätze, die fälligen Bilder, den Bereich für den Ton.
- `ring_test.tmxl` – Host-Tests des Rings.
