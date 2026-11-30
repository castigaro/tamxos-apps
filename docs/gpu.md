# GPU – language models and videos on the graphics card

A guest set for TamXOs' hypervisor: Debian's Linux with NVIDIA's open
driver, the language model server Ollama with its smallest model, and ffmpeg
for videos. TamXOs hands the graphics card to the guest, and programs
such as [Chat](chat.md) and [Video](video.md) use it
through the guest's daemon `tamxd`. German: [de/gpu.md](de/gpu.md).

## What it needs

- **TamXOs 1.1.0 or later** on a PC with VT-x and VT-d (`virt` shows
  both, `vm` answers `vmx: ready`).
- **An NVIDIA card of the Turing generation** (GTX 16xx, RTX 20xx); `pci`
  shows it with vendor `10de`. Another card needs a changed set, see
  below.
- **To build it:** a PC with Docker, a TamXOs checkout, internet access
  and about 15 GB free; the Docker image takes about 4 GB.
- **To bring it over:** the set is about 2.6 GB, with videos more. Copy
  it with `scp`, or put it on a stick that is big enough.

## Building

From this repository, with the TamXOs checkout beside it:

```
cp <tamxos>/docker/guest/tamxd.c guests/gpu/
docker build -t tamxos-gpu guests/gpu
docker run --rm -v /tmp/gpu:/out tamxos-gpu /make.sh
```

The run writes the set into `/tmp/gpu/`: `kernel`, `initrd`, `cmdline`,
the disk image `disk` with Ollama, the model `qwen2.5:0.5b`, ffmpeg
and ffprobe, and `about`. One model is enough to try the set; who wants
others, such as `qwen3.5:4b` for a card with 4 GB, names them at the
build, and they make the disk bigger:

```
docker build -t tamxos-gpu --build-arg OLLAMA_MODELS_PULL="qwen2.5:0.5b qwen3.5:4b" guests/gpu
```

Videos for the disk come from a folder mounted at `/videos`; one video
is enough to try the player:

```
docker run --rm -v /tmp/gpu:/out -v /home/me/videos:/videos tamxos-gpu /make.sh
```

The first build fetches Debian's packages, NVIDIA's driver, Ollama and
the model and takes a while; later builds reuse Docker's layers.

## Installing

1. Copy the set as an admin (`tam`) into `/vm/gpu/` on TamXOs:

   ```
   ssh tam@<address> "mkdir /vm"
   ssh tam@<address> "mkdir /vm/gpu"
   scp -O /tmp/gpu/kernel /tmp/gpu/initrd /tmp/gpu/cmdline /tmp/gpu/disk /tmp/gpu/about tam@<address>:/vm/gpu/
   ```

   The first `mkdir` is only needed once. The disk takes a while over
   `scp` (about 17 minutes for 2.6 GB on a home network).
2. Or from a stick: write the TamXOs stick with the sets in a folder
   (`scripts\write-stick.ps1 -GuestsFrom <folder>` of the TamXOs
   checkout, with the set in `<folder>\vm\gpu\`), and use the icon
   Guests on the installed system; it checks the card and writes the
   start words with this PC's card.
3. Keep the start words, with the card and its sound function as `pci`
   shows them:

   ```
   tamxos:/# vm default gpu 4096 pci 01:00.0 pci 01:00.1 shm 32 forward 11434
   ```

   `forward 11434` makes Ollama answer under TamXOs' address for other
   machines in the network; leave it out to keep it inside.
4. A newer set replaces the files in `/vm/gpu/`; the start words stay.

## Using it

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

The first answer takes about ten seconds as the model loads from the
guest's disk; later ones come at the card's speed. The model carries
`num_gpu 99`, so it stays on the card as a whole. While the guest has the card, its
daemon shows TamXOs' desktop on the monitor; after the guest a reboot of
TamXOs brings TamXOs' own picture back.

## A set for another graphics card

The set carries NVIDIA's open driver 550 and the GSP firmware for
Turing only. For another card change:

- `Dockerfile`: a driver of the card's generation (the open driver
  covers Turing and newer; RTX 50xx needs 570 or later) and its firmware
  package;
- `make.sh`: the GSP firmware file it copies (`gsp_tu10x.bin` for
  Turing, `gsp_ga10x.bin` for Ampere and Ada), the `video=` port on the
  command line, and the `gpu` line of the `about` file with the card's
  device id (`pci` on TamXOs shows it).

AMD and Intel cards need their own drivers in the guest; nobody has
built such a set yet.

## When something does not work

- `vm: no kernel at /vm/gpu/kernel`: the set is not copied, or under
  another name; `ls /vm`.
- `vm: device <bdf> in use by tamxos`, `vm: no iommu for the device`:
  see `pci` and `iommu`; only a free device under an IOMMU unit goes
  over.
- `init: no NVIDIA GPU, nvidia modules skipped`: the guest was started
  without the card; check the start words with `vm default gpu`.
- No `init: ollama started`: the guest has no disk; copy `disk` too.
- The monitor stays dark: the guest's daemon is not up yet (`screen`
  says `waiting for guest <id>'s daemon`).

## How it is built

`Dockerfile` installs Debian's kernel, busybox, NVIDIA's open modules
built by DKMS, the GSP firmware, the CUDA and video decode libraries,
Ollama with its models and ffmpeg, and compiles `tamxd.c` from the
TamXOs checkout. `make.sh` writes the initramfs (busybox, the modules
for the guest's disk, network, vsock and the devices handed over,
NVIDIA's modules, `nvidia-smi`, `tamxd` and an `/init` that loads
NVIDIA's modules only when the card is there and starts Ollama from the
disk), the command line, the disk image and `about` with the version of
`app.txt`. The set follows TamXOs: when the daemon or the start of
TamXOs' small Linux guest (`docker/guest/` there) changes, this set is
built again.
