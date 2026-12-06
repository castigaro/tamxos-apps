# Arbeiten an TamXOs-Apps

Die Regeln dieses Repositorys und wie ein Paket aufgebaut ist. Die
Sprache, ihre Bibliothek und die Dienste sind die von TamXOs: Sein
`docs/language/` und seine `CONTRIBUTING.md` halten sie. Englisch:
[CONTRIBUTING.md](../../CONTRIBUTING.md).

## Regeln

- **Ein Repository, nur der Einfachheit halber:** Jedes Paket steht für
  sich, bis auf das, was seine Seite als nötig nennt. Das Repository
  selbst hat keine Version, keine Tags und keine Releases; nur die
  Pakete haben Versionen.
- **Installieren heißt einen Ordner kopieren:** Der Ordner eines
  Programms kommt nach `/programs/<Name>/`, die Dateien eines Gastsets
  nach `/vm/<Name>/`. Kein Paket braucht ein Installationsprogramm.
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
  oder Klänge; ein Programm macht seine eigenen. Die einzige Ausnahme
  sind wie in TamXOs Gastsysteme: Ein Gastset wird außerhalb des
  Repositorys aus Debians Linux, dem Treiber und der Firmware eines
  Herstellers und Werkzeugen wie Ollama oder ffmpeg gebaut, und sein
  Daemon `tamxd` kommt aus dem TamXOs-Checkout.
- **Dem System folgen:** TamXOs hält seinen Hypervisor kompatibel zu den
  Gästen, die es gibt; eine Änderung, die sie bricht, kommt als Issue in
  dieses Repository.
- **Code-Kommentare:** ein sachlicher Satz.
- **Keine persönlichen Daten:** keine echten Namen, Hostnamen, Adressen
  eines Heimnetzes oder Pfade einer Maschine; der Pfad des Checkouts
  steht in der nicht eingecheckten `scripts/site.env`.
- **Zeilenenden:** LF; `*.ps1` CRLF mit UTF-8-BOM (`.gitattributes`
  erzwingt es).
- **Git:** auf Branches arbeiten, PR nach `main`, Merge-Commits (kein
  Squash, kein Rebase). Commit-Nachrichten: eine kurze englische
  Betreffzeile, der Text sagt, warum.

## Ein Paket

Ein Paket ist ein Ordner: ein Programm unter `programs/<Name>/`, so
benannt, wie `ps` es zeigt, oder der Bau eines Gastsets unter
`guests/<Name>/`, so benannt wie der Ordner des Sets unter `/vm/`. Jedes
hat eine `app.txt`, eine Angabe je Zeile:

| Zeile | Enthält |
| --- | --- |
| `name` | seinen Namen, wie auf dem Desktop |
| `version` | seine Version |
| `needs` | das älteste TamXOs, auf dem es läuft |
| `uses` | wahlweise die Pakete, die vorher installiert sein müssen, nach Ordnernamen |
| `kind` | wahlweise `game`, `app` oder `guest` |
| `icon` | wahlweise das Bild eines Programms für eine Verknüpfung |

Der Ordner eines Programms enthält:

| Datei | Enthält |
| --- | --- |
| `app.txt` | wie oben |
| `main.tmxl` | den Start mit dem Fenster und den Diensten; `start /programs/<Name>` führt ihn aus |
| `*.tmxl` | den Rest des Programms, von `main.tmxl` benutzt |
| `*_test.tmxl` | Host-Tests; jeder endet mit `result: 0` |
| `icon.ppm` | sein Bild für eine Verknüpfung, ein PPM von bis zu 30 × 30 Pixeln |

Der Ordner eines Gastsets enthält:

| Datei | Enthält |
| --- | --- |
| `app.txt` | wie oben, mit `kind guest` |
| `Dockerfile` | das Image, das das Set auf einem PC mit Docker baut; es übersetzt `tamxd.c`, hineinkopiert aus dem TamXOs-Checkout |
| `make.sh` | schreibt das Set nach `/out`: `kernel`, `initrd`, `cmdline`, wahlweise `disk`, und `about` |

- **Die `about` des Sets** ist die Beschreibung, die TamXOs liest, wenn
  es ein Set vom Stick übernimmt (Titel, Texte, Speicher, VT-d, die
  passenden Karten, die Startwörter, wie TamXOs'
  `docs/de/guide/guests.md` es beschreibt); `make.sh` ergänzt eine Zeile
  `version` aus der `app.txt`.
- **Version:** Jedes Paket hat seine eigene in `app.txt`; die mittlere
  Zahl steigt mit einer Änderung, die etwas hinzufügt, die letzte mit
  einer, die nur behebt. Ein neues Paket oder eine neue Version ändert
  die Tabelle in `README.md` in beiden Sprachen.
- **Versionsnummern in Texten werden weniger:** Im Idealfall steht die
  Version eines Programms an einer Stelle, seiner `app.txt`. Doku,
  Kommentare und Tests nennen eine Version nur, wo wirklich etwas davon
  abhängt, etwa `needs` oder „braucht TamXOs ab 1.4.0“. Eine Änderung
  fügt keine weiteren hinzu und streicht die in dem Text, den sie neu
  schreibt.
- **Doku:** Jedes Paket hat seine Seite, `docs/<Name>.md` und
  `docs/de/<Name>.md`: was es braucht und wie man es installiert, wie man
  es benutzt, dann, wie es gebaut ist.
- **Installieren** ist Sache des Nutzers, nach der Seite des Pakets: das
  TamXOs, das es braucht, die Pakete, die es benutzt, was es sonst
  braucht und woher das kommt, und die Schritte von Hand. Das Repository
  hat kein Installationsprogramm.

## Testen

1. **Immer:** `scripts/test.ps1` – jede `main.tmxl` übersetzt, und jeder
   Host-Test endet mit `result: 0`.
2. **Wenn sich ein Programm geändert hat:** `scripts/live-test.ps1` auf
   `tamxos-next`. Ein Programm fügt dort seine Schritte hinzu; sie lesen
   seine Log-Zeilen über SSH, sodass eine Änderung an ihnen auch den Test
   ändert. Er läuft allein, nie neben einem Test des TamXOs-Repositorys,
   der den Bildschirm benutzt.
3. **Wenn sich ein Gastset geändert hat:** es bauen, wie seine Seite es
   sagt, und auf einem PC starten, der hat, was es braucht.
4. **Auf einem echten PC:** es installieren, wie seine Seite es sagt, und
   einmal benutzen.
