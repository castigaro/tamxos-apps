# ADR 0003 – Packages and guest sets

Status: accepted

## Context

TamXOs carried a graphics card guest with a language model server and
video decoding, and the programs that use it: the chat, the video
player and the video list. They are not what an operating system needs.
The user decided that TamXOs ships only that; everything else is
installed afterwards, as Docker is on Windows. The hypervisor, the
connector to a guest and a small Linux guest that tests them stay in
TamXOs.

## Decision

- **A package** is a folder: a program under `programs/<name>/` or the
  builder of a guest set under `guests/<name>/`. Installing it means
  copying a folder: a program's to `/programs/<name>/`, a set's files to
  `/vm/<name>/`.
- **`app.txt` names what a package needs:** `needs` the oldest TamXOs,
  `uses` the packages to install first, `kind` whether it is a game, an
  app or a guest. One place for every program, games included.
- **A guest set** is built on a PC with Docker. Its builder stands
  alone: its own `Dockerfile` and `make.sh`, with `tamxd.c` copied in
  from the TamXOs checkout. Guest systems are the exception to "from
  scratch", as in TamXOs.
- **TamXOs may know this repository** (a stick that carries packages, a
  package manager later), but depends on none of its packages.
- **The hypervisor stays compatible** with the guests that exist; a
  change that breaks them comes as an issue here.

## Consequences

- A later package manager, a stick script or updates read only the
  `app.txt` and the set's `about` and copy folders.
- A guest set's builder follows TamXOs: when the daemon or the start of
  the small Linux guest changes, the set changes too.
- What needs a real graphics card is checked by hand on a PC that has
  one.
