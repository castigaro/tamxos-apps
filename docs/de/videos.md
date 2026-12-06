# Videos

Die Videoliste für TamXOs ab 1.1.0, Version 1.1.0: die Videos auf der
Platte des Gastsets [GPU](gpu.md), eine Zeile je Video; eine Zeile
spielt mit [Video](video.md). Englisch: [../videos.md](../videos.md).

## Installieren

Videos braucht TamXOs ab 1.1.0 und benutzt [Video](video.md) und das
Gastset [GPU](gpu.md), mit Videos auf seiner Platte (gebaut mit einem
Ordner unter `/videos`, wie seine Seite es sagt). Beide zuerst
installieren.

1. Den Ordner `programs/videos` dieses Repositorys nach `/programs/` auf
   dem TamXOs kopieren, als Admin:

   ```
   scp -O -r programs/videos <Admin>@<Adresse>:/programs/
   ```

2. Es startet mit `start /programs/videos`. Um es auf den Desktop zu
   legen, auch für ein Handy, unter der rechten Maustaste `new
   shortcut...` wählen oder in einer Shell eingeben:

   ```
   shortcut add Videos start /programs/videos
   ```

Eine neuere Version wird genauso über die alte installiert.

## Benutzen

Die Liste fragt den Gast `gpu`, oder den, der als Argument genannt ist,
nach den Dateien unter `/mnt/disk/videos/`; diesen Gast zuerst starten.
Jede Zeile heißt wie die Datei, ohne Endung und mit Leerzeichen statt
Bindestrichen. Ein Tippen, ein Klick oder Enter startet `Video` darauf,
das sich darüber öffnet; wenn es endet, ist die Liste wieder da.

| Taste | Bewirkt |
| --- | --- |
| Hoch, Runter, Bild hoch, Bild runter, Pos1, Ende | bewegen in der Liste |
| Enter | spielt das Video der Zeile |
| F5, `r` | fragt den Gast erneut nach der Liste |
| `s`, ein Tippen auf den Titel | wohin der Ton geht: browser, pc, both, off; es beginnt mit `pc` am eigenen Bildschirm des Rechners und mit `browser` im Web-Desktop oder einem Viewer (1.1.0) |
| F10, Esc, `q` | beenden |

Mausrad oder Wischen blättert. Dateien auf `.mp4`, `.mkv`, `.webm`,
`.mov`, `.avi` und `.m4v` gelten als Videos. Das Log sagt `videos: <n>
videos`, `videos: play <Datei> <Gast>` bei jedem Start oder `videos: no
guest`, wenn der Gast nicht läuft.

## Wie es gebaut ist

- `main.tmxl` – das Fenster; es fragt den Daemon des Gasts nach der
  Liste und startet `/programs/video/main.tmxl` für eine Zeile.
- `list.tmxl` – macht aus der Liste die Videos und ihre Beschriftungen
  und nennt die Ziele für den Ton.
- `list_test.tmxl` – Host-Tests der Liste.
