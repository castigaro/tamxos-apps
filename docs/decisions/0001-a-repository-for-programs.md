# ADR 0001 – A repository for programs

Status: accepted

## Context

TamX Invaders was written in the TamXOs repository as a program on the
disk. Kept there, every new game or app would be a round of the system:
a new TamXOs version, its tests and the export to the public
repository, although the kernel does not change. The user decided that
no game goes into the kernel and asked for programs and tools to live
apart.

## Decision

- **This repository** holds programs that are not part of the system:
  games and other apps. Each runs from `/programs/<name>/` with the
  services of `lib/sys.tmxl` and needs nothing in the kernel.
- **TamXOs keeps** what it embeds (the file manager, the editor, the
  viewer, the calculator, the clock, the installer, `lib/`), the
  programs its tests and its course use, and its tools: `tamfs` follows
  the disk format, the viewer and the web client the protocol, the
  VS Code extension the language, so each changes with the system.
- **One repository for convenience only:** each program stands alone,
  apart from what its page names as needed; the repository has no
  version, tags or releases of its own.
- **A version per program** in its `app.txt`, with `needs`, the oldest
  TamXOs it runs on; a program does not change TamXOs' version.
- **Installed by hand:** each program's page says what it needs and how
  to install it; the user takes care of the rest. The repository ships
  no installer, and TamXOs depends on none of the programs here.
- **Built against a checkout:** the scripts take `tamxlc` and `lib/`
  from a TamXOs checkout named in `scripts/site.env` and the Docker
  host from that checkout's settings.
- **Clean from the first commit:** the history holds no data of an
  environment, so the repository can become public as it is.

## Consequences

- A program that needs something new from the system waits for a
  TamXOs round and names that version in `needs`.
- A change of a service or of `lib/` in TamXOs can break a program
  here; `scripts/test.ps1` against the new checkout shows it.
- The live test of a program lives here, beside it, and not in the
  TamXOs repository's `apps-test`.
