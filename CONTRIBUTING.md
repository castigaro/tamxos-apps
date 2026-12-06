# Working on TamXOs apps

The rules of this repository and how a package is laid out. The
language, its library and the services are TamXOs': its
`docs/language/` and its `CONTRIBUTING.md` hold them. German:
[docs/de/CONTRIBUTING.md](docs/de/CONTRIBUTING.md).

## Rules

- **One repository, for convenience only:** each package stands alone,
  apart from what its page names as needed. The repository itself has
  no version, no tags and no releases; only the packages have versions.
- **Installing is copying a folder:** a program's folder goes to
  `/programs/<name>/`, a guest set's files to `/vm/<name>/`. No package
  needs an installer.
- **Language:** code, identifiers, comments, commit messages, PR and
  issue texts and the decisions under `docs/decisions/` are English.
  Every other page is written in English first and has a German
  counterpart under `docs/de/` with the same name; a change to one side
  is a change to both.
- **Nothing in the kernel:** a program uses only the services of
  `lib/sys.tmxl` and the library under `/lib/`. What a program needs
  from the system is a round in TamXOs first; the program's `needs`
  names the first version that has it.
- **Testable on the host:** a program keeps its logic free of services,
  so its host tests run under `tamxlc run`; the services sit in
  `main.tmxl`.
- **From scratch,** as TamXOs: no foreign code, pictures or sounds; a
  program makes its own. The one exception, as in TamXOs, are guest
  systems: a guest set is built outside the repository from Debian's
  Linux, a vendor's driver and firmware and tools such as Ollama or
  ffmpeg, and its daemon `tamxd` comes from the TamXOs checkout.
- **Following the system:** TamXOs keeps its hypervisor compatible with
  the guests that exist; a change that breaks them comes as an issue in
  this repository.
- **Code comments:** one factual sentence.
- **No personal data:** no real names, host names, addresses of a home
  network or machine paths; the checkout's path lives in the untracked
  `scripts/site.env`.
- **Line endings:** LF; `*.ps1` CRLF with UTF-8 BOM
  (`.gitattributes` enforces it).
- **Git:** work on branches, PR to `main`, merge commits (no squash, no
  rebase). Commit messages: a short English subject line, the body says
  why.

## A package

A package is a folder: a program under `programs/<name>/`, named as
`ps` shows it, or the builder of a guest set under `guests/<name>/`,
named as the set's folder under `/vm/`. Each has an `app.txt`, one fact
per line:

| Line | Holds |
| --- | --- |
| `name` | its name, as on the desktop |
| `version` | its version |
| `needs` | the oldest TamXOs it runs on |
| `uses` | optionally, the packages that must be installed first, by folder name |
| `kind` | optionally, `game`, `app` or `guest` |
| `icon` | optionally, a program's picture for a shortcut |

A program's folder holds:

| File | Holds |
| --- | --- |
| `app.txt` | as above |
| `main.tmxl` | the start, with the window and the services; `start /programs/<name>` runs it |
| `*.tmxl` | the rest of the program, used by `main.tmxl` |
| `*_test.tmxl` | host tests; each ends with `result: 0` |
| `icon.ppm` | its picture for a shortcut, a PPM of up to 30 × 30 pixels |

A guest set's folder holds:

| File | Holds |
| --- | --- |
| `app.txt` | as above, with `kind guest` |
| `Dockerfile` | the image that builds the set on a PC with Docker; it compiles `tamxd.c`, copied in from the TamXOs checkout |
| `make.sh` | writes the set into `/out`: `kernel`, `initrd`, `cmdline`, optionally `disk`, and `about` |

- **The set's `about`** is the description TamXOs reads when it takes a
  set over from a stick (titles, texts, memory, VT-d, the cards it
  fits, the start words, as TamXOs' `docs/guide/guests.md` describes);
  `make.sh` adds a line `version` from `app.txt`.
- **Version:** each package has its own in `app.txt`; the middle number
  goes up with a change that adds something, the last with one that
  only fixes. A new package or a new version changes the table in
  `README.md` in both languages.
- **Version numbers in texts get fewer:** ideally a program's version
  stands in one place, its `app.txt`. Docs, comments and tests name a
  version only where something really depends on it, such as `needs` or
  "needs TamXOs 1.4.0 or later". A change adds no others and drops the
  ones in the text it rewrites.
- **Docs:** each package has its page, `docs/<name>.md` and
  `docs/de/<name>.md`: what it needs and how to install it, how to use
  it, then how it is built.
- **Installing** is the user's step, by the package's page: the TamXOs
  it needs, the packages it uses, anything else and where that comes
  from, and the steps by hand. The repository has no installer.

## Testing

1. **Always:** `scripts/test.ps1` – every `main.tmxl` compiles and every
   host test ends with `result: 0`.
2. **When a program changed:** `scripts/live-test.ps1` on
   `tamxos-next`. A program adds its steps there; they read its log
   lines over SSH, so a change to them changes the test too. It runs
   alone, never beside a test of the TamXOs repository that uses the
   screen.
3. **When a guest set changed:** build it as its page says and start it
   on a PC that has what it needs.
4. **On a real PC:** install it as its page says and use it once.
