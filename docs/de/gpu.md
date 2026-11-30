# GPU – Sprachmodelle und Videos auf der Grafikkarte

Ein Gastset für den Hypervisor von TamXOs: Debians Linux mit NVIDIAs
offenem Treiber, dem Sprachmodell-Server Ollama mit seinem kleinsten Modell und
ffmpeg für Videos. TamXOs übergibt die Grafikkarte dem Gast, und
Programme wie [Chat](chat.md) und [Video](video.md)
nutzen sie über den Daemon `tamxd` des Gasts. Englisch:
[../gpu.md](../gpu.md).

## Was es braucht

- **TamXOs 1.1.0 oder neuer** auf einem PC mit VT-x und VT-d (`virt`
  zeigt beides, `vm` antwortet `vmx: ready`).
- **Eine NVIDIA-Karte der Turing-Generation** (GTX 16xx, RTX 20xx);
  `pci` zeigt sie mit dem Hersteller `10de`. Eine andere Karte braucht
  ein geändertes Set, siehe unten.
- **Zum Bauen:** einen PC mit Docker, einen TamXOs-Checkout, Internet und
  etwa 15 GB freien Platz; das Docker-Image belegt etwa 4 GB.
- **Zum Hinüberbringen:** Das Set hat etwa 2,6 GB, mit Videos mehr. Man
  kopiert es mit `scp` oder legt es auf einen Stick, der groß genug ist.

## Bauen

Aus diesem Repository, mit dem TamXOs-Checkout daneben:

```
cp <tamxos>/docker/guest/tamxd.c guests/gpu/
docker build -t tamxos-gpu guests/gpu
docker run --rm -v /tmp/gpu:/out tamxos-gpu /make.sh
```

Der Lauf schreibt das Set nach `/tmp/gpu/`: `kernel`, `initrd`,
`cmdline`, das Plattenabbild `disk` mit Ollama, dem Modell
`qwen2.5:0.5b`, ffmpeg und ffprobe, und `about`. Ein Modell reicht, um
das Set auszuprobieren; wer andere will, etwa `qwen3.5:4b` für eine
Karte mit 4 GB, nennt sie beim Bau, und sie machen die Platte größer:

```
docker build -t tamxos-gpu --build-arg OLLAMA_MODELS_PULL="qwen2.5:0.5b qwen3.5:4b" guests/gpu
```

Videos für die Platte kommen aus einem Ordner, der unter `/videos`
eingehängt ist; ein Video reicht, um den Player auszuprobieren:

```
docker run --rm -v /tmp/gpu:/out -v /home/me/videos:/videos tamxos-gpu /make.sh
```

Der erste Bau holt Debians Pakete, NVIDIAs Treiber, Ollama und das
Modell und dauert eine Weile; spätere Bauten nutzen die Schichten von
Docker wieder.

## Installieren

1. Das Set als Admin (`tam`) nach `/vm/gpu/` auf TamXOs kopieren:

   ```
   ssh tam@<Adresse> "mkdir /vm"
   ssh tam@<Adresse> "mkdir /vm/gpu"
   scp -O /tmp/gpu/kernel /tmp/gpu/initrd /tmp/gpu/cmdline /tmp/gpu/disk /tmp/gpu/about tam@<Adresse>:/vm/gpu/
   ```

   Das erste `mkdir` braucht es nur einmal. Die Platte dauert über `scp`
   eine Weile (etwa 17 Minuten für 2,6 GB im Heimnetz).
2. Oder vom Stick: den TamXOs-Stick mit den Sets in einem Ordner
   schreiben (`scripts\write-stick.ps1 -GuestsFrom <Ordner>` des
   TamXOs-Checkouts, mit dem Set in `<Ordner>\vm\gpu\`) und auf dem
   installierten System das Symbol Guests benutzen; es prüft die Karte
   und schreibt die Startwörter mit der Karte dieses PCs.
3. Die Startwörter festhalten, mit der Karte und ihrer Tonfunktion, wie
   `pci` sie zeigt:

   ```
   tamxos:/# vm default gpu 4096 pci 01:00.0 pci 01:00.1 shm 32 forward 11434
   ```

   `forward 11434` lässt Ollama unter der Adresse von TamXOs für andere
   Rechner im Netz antworten; ohne bleibt es innen.
4. Ein neueres Set ersetzt die Dateien in `/vm/gpu/`; die Startwörter
   bleiben.

## Benutzen

```
tamxos:/# vm start gpu
started 1 vm gpu
tamxos:/# vm output 1 4000
…
init: nvidia modules loaded
init: ollama started
TamXOs guest ready
tamxos:/# vm ask 1 run nvidia-smi --query-gpu=name,memory.used,memory.total --format=csv,noheader
NVIDIA GeForce GTX 1650, 1 MiB, 4096 MiB
tamxos:/# vm stream 1 http GET 11434 /api/tags
200
{"models":[{"name":"qwen2.5:0.5b", …}]}
vm: stream ended, 2 frames
```

Die erste Antwort dauert etwa zehn Sekunden, weil das Modell von der
Platte des Gasts lädt; spätere kommen im Tempo der Karte. Das Modell
trägt `num_gpu 99`, so bleibt es ganz auf der Karte. Solange der Gast die Karte hat,
zeigt sein Daemon den Desktop von TamXOs auf dem Monitor; nach dem Gast
bringt ein Neustart von TamXOs dessen eigenes Bild zurück.

## Ein Set für eine andere Grafikkarte

Das Set trägt NVIDIAs offenen Treiber 550 und die GSP-Firmware nur für
Turing. Für eine andere Karte ändert man:

- `Dockerfile`: einen Treiber der Generation der Karte (der offene
  Treiber deckt Turing und neuer ab; RTX 50xx braucht 570 oder neuer)
  und ihr Firmware-Paket;
- `make.sh`: die GSP-Firmware, die es kopiert (`gsp_tu10x.bin` für
  Turing, `gsp_ga10x.bin` für Ampere und Ada), den Anschluss in `video=`
  auf der Befehlszeile und die Zeile `gpu` der Datei `about` mit der
  Geräte-ID der Karte (`pci` auf TamXOs zeigt sie).

Karten von AMD und Intel brauchen eigene Treiber im Gast; ein solches
Set hat noch niemand gebaut.

## Wenn etwas nicht geht

- `vm: no kernel at /vm/gpu/kernel`: Das Set ist nicht kopiert, oder
  unter einem anderen Namen; `ls /vm`.
- `vm: device <bdf> in use by tamxos`, `vm: no iommu for the device`:
  siehe `pci` und `iommu`; nur ein freies Gerät unter einer IOMMU-Einheit
  geht hinüber.
- `init: no NVIDIA GPU, nvidia modules skipped`: Der Gast wurde ohne die
  Karte gestartet; die Startwörter mit `vm default gpu` prüfen.
- Kein `init: ollama started`: Der Gast hat keine Platte; `disk` mit
  kopieren.
- Der Monitor bleibt dunkel: Der Daemon des Gasts läuft noch nicht
  (`screen` sagt `waiting for guest <id>'s daemon`).

## Wie es gebaut ist

`Dockerfile` installiert Debians Kernel, busybox, NVIDIAs offene Module,
von DKMS gebaut, die GSP-Firmware, die Bibliotheken für CUDA und das
Dekodieren von Videos, Ollama mit seinen Modellen und ffmpeg, und
übersetzt `tamxd.c` aus dem TamXOs-Checkout. `make.sh` schreibt das
Initramfs (busybox, die Module für Platte, Netz, vsock und die
übergebenen Geräte des Gasts, NVIDIAs Module, `nvidia-smi`, `tamxd` und
ein `/init`, das NVIDIAs Module nur lädt, wenn die Karte da ist, und
Ollama von der Platte startet), die Befehlszeile, das Plattenabbild und
`about` mit der Version aus `app.txt`. Das Set folgt TamXOs: Ändern sich
der Daemon oder der Start des kleinen Linux-Gasts von TamXOs
(`docker/guest/` dort), wird dieses Set neu gebaut.
