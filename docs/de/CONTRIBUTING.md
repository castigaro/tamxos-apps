# Arbeiten an TamXOs-Apps

Die Regeln dieses Repositorys und wie ein Programm aufgebaut ist. Die
Sprache, ihre Bibliothek und die Dienste sind die von TamXOs: Sein
`docs/language/` und seine `CONTRIBUTING.md` halten sie. Englisch:
[CONTRIBUTING.md](../../CONTRIBUTING.md).

## Regeln

- **Ein Repository, nur der Einfachheit halber:** Jedes Programm steht
  für sich, bis auf das, was seine Seite als nötig nennt. Das Repository
  selbst hat keine Version, keine Tags und keine Releases; nur die
  Programme haben Versionen.
- **Sprache:** Code, Bezeichner, Kommentare, Commit-Nachrichten, PR- und
  Issue-Texte und die Entscheidungen unter `docs/decisions/` sind
  englisch. Jede andere Seite wird zuerst englisch geschrieben und hat
  ein deutsches Gegenstück unter `docs/de/` mit demselben Namen; eine
  Änderung an einer Seite ist eine Änderung an beiden.
- **Nichts im Kernel:** Ein Programm nutzt nur die Dienste von
  `lib/sys.tmxl` und die Bibliothek unter `/lib/`. Was ein Programm vom
  System braucht, ist zuerst eine Runde in TamXOs; `needs` des
  Programms nennt die erste Version, die es hat.
- **Auf dem Host testbar:** Ein Programm hält seine Logik frei von
  Diensten, sodass seine Host-Tests unter `tamxlc run` laufen; die
  Dienste sitzen in `main.tmxl`.
- **Von Grund auf,** wie TamXOs: kein fremder Code, keine fremden Bilder
  oder Klänge; ein Programm macht seine eigenen.
- **Code-Kommentare:** ein sachlicher Satz.
- **Keine persönlichen Daten:** keine echten Namen, Hostnamen, Adressen
  eines Heimnetzes oder Pfade einer Maschine; der Pfad des Checkouts
  steht in der nicht eingecheckten `scripts/site.env`.
- **Zeilenenden:** LF; `*.ps1` CRLF mit UTF-8-BOM (`.gitattributes`
  erzwingt es).
- **Git:** auf Branches arbeiten, PR nach `main`, Merge-Commits (kein
  Squash, kein Rebase). Commit-Nachrichten: eine kurze englische
  Betreffzeile, der Text sagt, warum.

## Ein Programm

Jedes Programm ist ein Ordner unter `programs/`, so benannt, wie `ps` es
zeigt:

| Datei | Enthält |
| --- | --- |
| `app.txt` | `name` (wie auf dem Desktop), `version`, `needs` (das älteste TamXOs, auf dem es läuft), wahlweise `icon` |
| `main.tmxl` | den Start mit dem Fenster und den Diensten; `start /programs/<Name>` führt ihn aus |
| `*.tmxl` | den Rest des Programms, von `main.tmxl` benutzt |
| `*_test.tmxl` | Host-Tests; jeder endet mit `result: 0` |
| `icon.ppm` | sein Bild für eine Verknüpfung, ein PPM von bis zu 30 × 30 Pixeln |

- **Version:** Jedes Programm hat seine eigene in `app.txt`; die mittlere
  Zahl steigt mit einer Änderung, die etwas hinzufügt, die letzte mit
  einer, die nur behebt. Ein neues Programm oder eine neue Version ändert
  die Tabelle in `README.md` in beiden Sprachen.
- **Doku:** Jedes Programm hat seine Seite, `docs/<Name>.md` und
  `docs/de/<Name>.md`: wie man es installiert, wie man es spielt oder
  benutzt, dann, wie es gebaut ist.
- **Installieren** ist Sache des Nutzers, nach der Seite des Programms:
  das TamXOs, das es braucht, was es sonst braucht und woher das kommt,
  und die Schritte von Hand. Das Repository hat kein Installationsprogramm.

## Testen

1. **Immer:** `scripts/test.ps1` – jede `main.tmxl` übersetzt, und jeder
   Host-Test endet mit `result: 0`.
2. **Wenn sich ein Programm geändert hat:** `scripts/live-test.ps1` auf
   `tamxos-next`. Ein Programm fügt dort seine Schritte hinzu; sie lesen
   seine Log-Zeilen über SSH, sodass eine Änderung an ihnen auch den Test
   ändert. Er läuft allein, nie neben einem Test des TamXOs-Repositorys,
   der den Bildschirm benutzt.
3. **Auf einem echten PC:** es installieren, wie seine Seite es sagt, und
   einmal spielen.
