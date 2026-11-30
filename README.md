# TamXOs apps

Programs for [TamXOs](https://github.com/castigaro/tamxos) that are not
part of the system: games and other apps. Each is an ordinary program on
the disk, started from a shell or a desktop shortcut, and needs nothing
in the kernel. TamXOs itself, its tools and the programs it embeds stay
in its own repository. German: [docs/de/README.md](docs/de/README.md).

## Programs

| Program | Version | Needs TamXOs | What it is |
| --- | --- | --- | --- |
| [TamX Invaders](docs/tamxinvaders.md) | 1.0.0 | 1.1.0 | a 3D space game in glowing vector lines: rocks that split, aliens, scrap for upgrades, the best ten runs |

## Installing

Each program is installed on its own, as its page says: which TamXOs
it needs, what else it needs, and the steps.

## Testing and the scripts

The scripts need a checkout of TamXOs with the seed compiler built
(`cd seed && cargo build --release`); a program is compiled against the
checkout's `lib/`.

1. Copy `scripts/site.env.example` to `scripts/site.env` and set
   `TAMXOS_DIR` to the checkout. The Docker host and the key for `tam`
   come from that checkout's `scripts/site.env`.
2. `scripts/test.ps1` checks every program's `main.tmxl` and runs its
   host tests.
3. `scripts/live-test.ps1` installs each program on `tamxos-next` as
   its page says and plays it on its screen through QEMU's monitor.

How a program is laid out and what a change needs:
[CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT, see [LICENSE](LICENSE).
