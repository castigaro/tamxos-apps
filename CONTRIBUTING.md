# Working on TamXOs apps

The rules of this repository and how a program is laid out. The
language, its library and the services are TamXOs': its
`docs/language/` and its `CONTRIBUTING.md` hold them. German:
[docs/de/CONTRIBUTING.md](docs/de/CONTRIBUTING.md).

## Rules

- **One repository, for convenience only:** each program stands alone,
  apart from what its page names as needed. The repository itself has
  no version, no tags and no releases; only the programs have versions.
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
  program makes its own.
- **Code comments:** one factual sentence.
- **No personal data:** no real names, host names, addresses of a home
  network or machine paths; the checkout's path lives in the untracked
  `scripts/site.env`.
- **Line endings:** LF; `*.ps1` CRLF with UTF-8 BOM
  (`.gitattributes` enforces it).
- **Git:** work on branches, PR to `main`, merge commits (no squash, no
  rebase). Commit messages: a short English subject line, the body says
  why.

## A program

Each program is a folder under `programs/`, named as `ps` shows it:

| File | Holds |
| --- | --- |
| `app.txt` | `name` (as on the desktop), `version`, `needs` (the oldest TamXOs it runs on), optionally `icon` |
| `main.tmxl` | the start, with the window and the services; `start /programs/<name>` runs it |
| `*.tmxl` | the rest of the program, used by `main.tmxl` |
| `*_test.tmxl` | host tests; each ends with `result: 0` |
| `icon.ppm` | its picture for a shortcut, a PPM of up to 30 × 30 pixels |

- **Version:** each program has its own in `app.txt`; the middle number
  goes up with a change that adds something, the last with one that
  only fixes. A new program or a new version changes the table in
  `README.md` in both languages.
- **Docs:** each program has its page, `docs/<name>.md` and
  `docs/de/<name>.md`: how to install it, how to play or use it, then
  how it is built.
- **Installing** is the user's step, by the program's page: the TamXOs
  it needs, anything else it needs and where that comes from, and the
  steps by hand. The repository has no installer.

## Testing

1. **Always:** `scripts/test.ps1` – every `main.tmxl` compiles and every
   host test ends with `result: 0`.
2. **When a program changed:** `scripts/live-test.ps1` on
   `tamxos-next`. A program adds its steps there; they read its log
   lines over SSH, so a change to them changes the test too. It runs
   alone, never beside a test of the TamXOs repository that uses the
   screen.
3. **On a real PC:** install it as its page says and play once.
