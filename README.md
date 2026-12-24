# TamXOs apps

Packages for [TamXOs](https://github.com/castigaro/tamxos) that are not
part of the system: games and other apps, and the guest sets some of
them need. A program is an ordinary program on the disk, started from a
shell or a desktop shortcut, and needs nothing in the kernel; a guest
set is a Linux that TamXOs' hypervisor runs. TamXOs itself, its tools,
the programs it embeds and its small Linux guest stay in its own
repository. German: [docs/de/README.md](docs/de/README.md).

## Packages

| Package | Version | Needs TamXOs | Uses | What it is |
| --- | --- | --- | --- | --- |
| [Chat](docs/chat.md) | 1.0.0 | 1.1.0 | GPU | a chat with a language model on the graphics card, and `llm.tmxl`, which asks once into its log |
| [GPU](docs/gpu.md) | 1.0.0 | 1.1.0 | – | a guest set: Debian's Linux with NVIDIA's driver, Ollama with its smallest model and ffmpeg, built on a PC with Docker |
| [TamX Invaders](docs/tamxinvaders.md) | 1.5.0 | 1.30.0 | – | a 3D space game in glowing vector lines or lit low-poly faces, each with its own music: rocks that split, aliens, scrap for upgrades, the best ten runs; playable with a gamepad |
| [TamX Mars](docs/tamxmars.md) | 1.1.0 | 1.30.0 | – | a quiet 3D expedition into an unknown world: on foot and with a rover that gets a name, finds to study in the lab, building materials to bake, a station to build from them, and nothing that chases you; three saved worlds, in English and German, playable with fingers on a phone or with a gamepad |
| [TamX Puck](docs/tamxpuck.md) | 1.4.0 | 1.30.0 | – | air hockey in a floating arena against six opponents of a sci-fi world, each with its own table and special move, things on the table to take, three opponents freed by beating the first three; playable with a finger on a phone or with a gamepad, and a duel of two players over the network |
| [Video](docs/video.md) | 1.0.0 | 1.1.0 | GPU | a video player: the guest decodes on the graphics card, the window shows the pictures with sound |
| [Videos](docs/videos.md) | 1.1.0 | 1.1.0 | Video, GPU | the list of the videos on the guest's disk; a row plays with Video |

## Installing

Each package is installed on its own, as its page says: which TamXOs it
needs, the packages it uses, what else it needs, and the steps.
Installing always means copying a folder: a program's to
`/programs/<name>/`, a guest set's files to `/vm/<name>/`. A program
with a download has a rolling release `<name>-latest` whose
`<name>.zip` always holds the newest version; `scripts/release-app.ps1
-Name <name>` builds that ZIP and with `-Publish` replaces it. TamX
Invaders has one, `tamxinvaders-latest`, as have TamX Mars,
`tamxmars-latest`, and TamX Puck, `tamxpuck-latest`.

## Testing and the scripts

The scripts need a checkout of TamXOs with the seed compiler built
(`cd seed && cargo build --release`); a program is compiled against the
checkout's `lib/`.

1. Copy `scripts/site.env.example` to `scripts/site.env` and set
   `TAMXOS_DIR` to the checkout. The Docker host and the key for `tam`
   come from that checkout's `scripts/site.env`.
2. `scripts/test.ps1` checks every program's entries (`main.tmxl` and
   others with a `kmain`) and runs its host tests.
3. `scripts/live-test.ps1` installs the programs on `tamxos-next` as
   their pages say and plays TamX Invaders, TamX Puck and TamX Mars on its
   screen through QEMU's monitor; TamXOs' small `linux` guest stands in for the guest set GPU,
   so Chat's `llm.tmxl` and Video run against it.

How a package is laid out and what a change needs:
[CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT, see [LICENSE](LICENSE).
