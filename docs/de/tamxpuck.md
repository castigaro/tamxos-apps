# TamX Puck

Air-Hockey für TamXOs, in einer schwebenden Arena seiner
eigenen Sci-Fi-Welt: ein Tisch, der im All schwebt, und sechs Gegner
von anderen Welten, jeder mit eigenem Himmel, eigener Musik, eigenem
Tisch und eigener Spezialaktion, oder ein Duell zweier Spieler über das
Netz. Entscheidungen: [ADR 0004](../decisions/0004-tamx-puck.md),
[ADR 0005](../decisions/0005-tamx-puck-duel.md) für das Duell.
Englisch: [tamxpuck.md](../tamxpuck.md).

## Installieren

Das Spiel braucht TamXOs ab 1.30.0, das Programmen Gamepads brachte;
`version` in einer Shell nennt das laufende. Sonst braucht es nichts;
ein Gamepad ist freiwillig. Für ein Duell stehen beide Rechner
im selben Netz und erreichen einander über TCP-Port 7300; ein TamXOs in
Docker ist von außen nur über den Port erreichbar, den sein Container
auf 7300 weiterleitet.

1. Den Ordner `tamxpuck` besorgen: aus `tamxpuck.zip` des Releases
   `tamxpuck-latest` dieses Repositorys, das immer die neueste Version
   führt, oder als `programs/tamxpuck` eines Checkouts.
2. Ihn nach `/programs/` auf dem TamXOs kopieren, als Admin, denn nur
   Admins dürfen dort Einträge anlegen. Ohne Netz ihn auf einen
   USB-Stick mit FAT32 oder exFAT entpacken, den Stick einstecken und einhängen
   (`mount` zeigt die Partitionen und fragt, welche), dann kopieren:

   ```
   mount
   cp -r /mnt/<stick>/tamxpuck /programs/
   ```

   Über das Netz, nach `access ssh on` und mit Passwort oder Schlüssel:

   ```
   scp -O -r tamxpuck <admin>@<adresse>:/programs/
   ```

3. Es startet mit `start /programs/tamxpuck`. Für eine Verknüpfung mit
   eigenem Bild auf dem Desktop die rechte Taste auf freier Fläche
   drücken und `new shortcut...` wählen, oder in einer Shell:

   ```
   shortcut add "TamX Puck" start /programs/tamxpuck
   shortcut icon "TamX Puck" /programs/tamxpuck/icon.ppm
   ```

Eine neuere Version wird genauso über die alte installiert; der
Fortschritt bleibt im Home.

## Spielen

Der Tisch steht zwischen dir und deinem Gegner; du schaust über dein
eigenes Ende zu seinem, hinter dessen Bande er schwebt. Jede Seite
hütet ein Tor in ihrer Endbande und darf ihren Schläger nur in der
eigenen Hälfte bewegen. Ein Puck, der in ein Tor gleitet, zählt; wer
zuerst 7 Tore hat, gewinnt das Match. Ein Match beginnt mit einem
Countdown 3, 2, 1, je mit einem Piepton, und GO. Nach einem Tor hat die Seite
Anstoß, die es bekommen hat: Der Puck liegt still in ihrer Hälfte, und
die Schläger gehen nach Hause.

Drei Gegner sind von Anfang an frei. Wer alle drei besiegt, holt die
anderen drei dazu. Wer alle sechs besiegt, ist Champion der Arena.

| Gegner | Herkunft | Spielt | Tisch in der Arena | Spezialaktion |
| --- | --- | --- | --- | --- |
| Glimm | eine Qualle aus Licht von einem Gasriesen | langsam, mit weichen Schüssen | schlicht | DECOY: ein zweiter Puck spiegelt den echten 3 s lang |
| Brakk | ein Bergmann mit Steinhaut aus dem Gürtel | hart und gerade, aber spät | zwei Steine auf der Mittellinie | ROCK: ein Felsbrocken liegt 6 s in deiner Hälfte |
| Vessa | eine Pilotin von einem Wüstenmond | schnell, über die Bande | lebhafte Banden, die kein Tempo nehmen | TURBO SHOT: 3 s lang schlägt sie doppelt so hart, und der Puck darf schneller laufen |
| Ix & Ox | zwei Kleine mit einem Schläger | mal so, mal so | ein Pfosten in der Mitte | TWO PADDLES: ein zweiter Schläger hütet 6 s ihr Tor |
| Ombra | ein Schatten aus einem dunklen Nebel | flink, erst mit einer Finte | eine enge Mitte | INTO THE DARK: der Puck ist 4 s im mittleren Drittel unsichtbar |
| Solenne | die Meisterin der Arena | stark in allem | ein Bumper, der über die Mitte wandert | SHRINK: dein Schläger ist 6 s kleiner; das nächste Mal GRAVITY: ein Schwerefeld vor deinem Tor zieht 5 s am Puck |

| Taste | Tut |
| --- | --- |
| Maus | bewegt deinen Schläger; eine schnelle Bewegung schlägt den Puck hart |
| Pfeiltasten, `W` `A` `S` `D` | bewegen den Schläger auch |
| Klick | nimmt die Maus nach einer Pause wieder |
| Esc | Pause mit Menü; die Maus ist wieder frei |
| `M` | schaltet die Musik in den Menüs stumm oder gibt ihr die Lautstärke zurück |
| F11 | Vollbild an und aus |

Auch ein Gamepad spielt, etwa ein DualShock 4 oder ein Nachbau, den
TamXOs über Bluetooth gekoppelt hat, neben Maus, Tasten und Fingern:

| Gamepad | Im Match | Sonst |
| --- | --- | --- |
| linker Stick | bewegt deinen Schläger, umso schneller, je weiter er geneigt ist; etwa ein Fünftel seines Wegs um die Mitte tut nichts | bewegt die Wahl in den Menüs und der Liste wie die Pfeile, immer wieder, solange er gehalten wird |
| Steuerkreuz | bewegt den Schläger wie die Pfeiltasten | wie der linke Stick |
| Kreuz | – | wählt, wie Enter |
| Kreis | – | geht zurück, wie Esc |
| Options | pausiert; im Duell fragt es LEAVE DUEL? | setzt die Pause fort und geht von LEAVE DUEL? zurück |
| Quadrat | – | nimmt das letzte Zeichen einer Adresse zurück |

Links und rechts drehen MUSIC und EFFECTS, schalten die JUKEBOX und die
STAGE des Duells weiter, wie die Pfeile. Sobald ein Pad benutzt wurde,
nennen die Hilfe unten und die Hinweise seine Knöpfe, bis wieder eine
Taste, ein Klick oder ein Finger kommt. Ein Pad wirkt nur, solange das
Fenster des Spiels vorn liegt; bis zu vier Pads bewegen denselben
Schläger. Das Log nennt ein Pad, wenn sein Zustand kommt,
`tamxpuck: pad <n>`, wieder jedes Mal, wenn das Fenster nach vorn
kommt, und `tamxpuck: pad gone <n>`, wenn es gegangen ist.

### Arena und klassisch

MODE im Titel wählt zwischen der Arena, der Voreinstellung, und dem
klassischen Spiel nur mit Schlägern, Puck und Toren; die Wahl bleibt
mit dem Fortschritt gespeichert. In der Arena spielt jeder Gegner auf
seinem eigenen Tisch und spart für seine Spezialaktion: Der dünne
Balken unter dem Stand füllt sich in 14 Sekunden, schneller, wenn du
triffst, blinkt kurz, und das Banner des Gegners nennt die Aktion, bevor
sie kommt. Außerdem erscheinen Dinge auf dem Tisch, eines nach dem
anderen für acht Sekunden, eine farbige Marke mit ihrem Zeichen. Ein
Puck, der hineinläuft, gibt es der Seite, deren Schläger ihn zuletzt
berührt hat:

| Ding | Zeichen | Gibt |
| --- | --- | --- |
| BIG PADDLE | B | einen um 40 % größeren Schläger für 8 s |
| EXTRA PUCK | + | einen zweiten Puck von der Marke aus; sein Tor zählt, das Spiel läuft weiter |
| GRAVITY WELL | G | ein Schwerefeld in der anderen Hälfte, das 6 s an den Pucks zieht |
| PORTAL | P | 8 s lang kommt ein Puck, der in die Stelle der Marke läuft, in der anderen Hälfte heraus |
| GOAL BAR | # | eine Sperre, die 6 s dein eigenes Tor schließt |

Auf dem Handy, im Web-Desktop, spielt ein Finger. Das erste Tippen legt
das Spiel über den ganzen Bildschirm und tut sonst nichts. Im Match
folgt der Schläger dem Finger zu der Stelle des Tisches darunter, in
deiner Hälfte gehalten; II oben rechts pausiert. In den Menüs und der
Liste wählt ein Tippen. Auf einem hohen Bildschirm schaut die Kamera
steiler hinab, damit der Tisch ihn füllt.

Der Titel zeigt hinter dem Menü zwei Gegner im Spiel gegeneinander:
PLAY, DUEL, MODE, MUSIC, EFFECTS, JUKEBOX und QUIT. PLAY öffnet die Liste der Gegner;
die Pfeile oder `W` und `S`, Enter oder ein Klick wählen, Esc geht
zurück. MUSIC und EFFECTS sind Lautstärken in zehn Stufen: links und
rechts oder `A` und `D` drehen sie leiser und lauter, Enter lauter, und
ein Klick oder Tippen links der Mitte leiser, rechts davon lauter; die
Effekte klingen beim Ändern in ihrer neuen Lautstärke. JUKEBOX wählt
die Musik unter fünf Stücken, IX & OX, SYNTHWAVE, CHIPTUNE,
AMBIENT und FUNK: rechts, Enter oder ein Klick rechts der Mitte geht zum
nächsten, links zum vorigen; das gewählte Stück spielt in jedem Match
weiter. Besiegte Gegner
sind markiert; der Fortschritt steht mit dem Modus und den Lautstärken
in `tamxpuck.save` im Arbeitsverzeichnis, deinem Home, wenn das Symbol
das Spiel startet. Die Pause hat RESUME, MUSIC, EFFECTS und GIVE UP,
das das Match ohne Ergebnis verlässt. Alle fünf Sekunden
schreibt das Spiel seine Bildrate ins Log, `tamxpuck: fps …` in
`log <id>`, mit den Millisekunden, die ein Bild in den Takten, im
Zeichnen und im Flush verbringt, und der längsten Lücke beim Füttern
des Tons. `start /programs/tamxpuck blind` öffnet kein Fenster und lässt
Glimm gegen Brakk aus einem festen Samen spielen, das Ergebnis im Log
(`tamxpuck: headless …`), wie dort, wo es kein Fenster bekommt.

### Duell

Zwei Spieler treffen sich über das Netz, jeder an seinem eigenen
TamXOs, oder in zwei Fenstern einer Maschine. DUEL im Titel öffnet das
Menü des Duells:

| Eintrag | Tut |
| --- | --- |
| HOST | wartet auf Port 7300 auf einen Rivalen und zeigt die Adresse dieser Maschine |
| JOIN | fragt nach der Adresse des Gastgebers und tritt bei |
| MODE | die Arena oder das klassische Spiel, wie im Titel und mit ihm gespeichert |
| STAGE | wessen Himmel und Tisch das Duell nimmt: links und rechts gehen durch die freien Gegner |
| BACK | der Titel |

- **Gastgeber und Gast.** Der Gastgeber spielt das Match auf seinem
  Tisch; der Gast schickt seinen Schläger und zeigt den Tisch des
  Gastgebers gedreht, sodass jeder sein eigenes Ende vorn sieht. HOST
  zeigt `HOSTING ON <adresse> PORT 7300`; Esc, der Kreis eines Pads
  oder ein Klick oder Tippen auf CANCEL bricht ab, wie beim Beitreten. Sobald ein Gast
  beigetreten ist, hört der Gastgeber nicht mehr zu, und ein dritter
  wird abgewiesen.
- **Die Adresse.** JOIN bietet die zuletzt genutzte Adresse an, im
  Fortschritt gespeichert; die erste getippte Taste ersetzt sie. Die
  Ziffern beider Tastenreihen, der Punkt und die Rücktaste bearbeiten
  sie, Enter tritt bei, Esc geht zurück; ein Ziffernblock für Finger
  und Maus hat 0 bis 9, den Punkt, `<` und OK. Ein Pad bewegt einen
  gelben Zeiger über den Ziffernblock, der auf OK beginnt, sodass Kreuz
  sofort der angebotenen Adresse beitritt; Kreuz drückt die Taste unter
  dem Zeiger, Quadrat nimmt ein Zeichen zurück und Kreis geht zurück.
  Eine Adresse, die nicht aus vier Zahlen von 0 bis 255 besteht, blinkt
  rot.
- **Das Match.** MODE und STAGE des Gastgebers gelten für beide. In der
  Arena liegen Dinge auf dem Tisch, aber niemand macht eine
  Spezialaktion, keine Figur steht hinter dem Tisch, und der Stand
  lautet YOU gegen RIVAL, der Schläger des Rivalen in Orange. Wer
  zuerst 7 Tore hat, gewinnt.
- **Keine Pause.** Ein Duell kann nicht einseitig anhalten: Esc, II oder
  Options eines Pads fragt LEAVE DUEL? mit LEAVE und BACK, während das Match weiterläuft
  und die Maus frei ist; ein Fenster, das den Fokus verliert, spielt
  weiter.
- **Revanche.** Nach dem Match wünscht Enter, Kreuz oder ein Tippen das
  nächste, das beginnt, sobald beide es wünschen; bis dahin steht
  `WAITING FOR THE RIVAL` da. Esc oder Kreis verlässt das Duell.
- **Der kleine Vorteil des Gastgebers.** Der Gastgeber sieht den Tisch,
  wie es geschieht; der Gast zeigt ihn eine Umlaufzeit und 33 ms später,
  damit das Bild ruhig läuft. Sein eigener Schläger folgt seiner Maus
  sofort. Im Netz eines Hauses sind das wenige Millisekunden.
- **Das Ende.** Ein Rivale, der geht, eine Verbindung, die zwei Sekunden
  schweigt, ein Gastgeber, der binnen fünf Sekunden nicht antwortet,
  eine andere Version des Spiels oder ein besetzter Gastgeber beenden
  das Duell mit einer Meldung, dann folgt das Menü des Duells. Ein
  Duell schaltet nichts frei und speichert nichts außer der Adresse.

Startworte beginnen ein Duell sofort:

```
start /programs/tamxpuck duel host [port] [bot] [blind] [goals <n>]
start /programs/tamxpuck duel join <adresse> [port] [bot] [blind]
```

`bot` lässt das Spiel selbst deinen Schläger führen, für einen
Gastgeber wie Vessa und für einen Gast wie Brakk, sodass ein Mensch
gegen eine Maschine spielen kann; `blind` öffnet kein Fenster, nimmt
den Bot, spielt ein Match ins Log und endet drei Sekunden später, damit
sein Log noch lesbar ist, das Match eines blinden Gastgebers spätestens
nach 180 Sekunden. `goals` von 1 bis 7 verkürzt
ein Match, für Tests. Ein Duell schreibt neben der Bildrate diese Zeilen
in `log <id>`:

| Zeile | Wann |
| --- | --- |
| `tamxpuck: duel host <port> at <adresse>` | der Gastgeber hört zu |
| `tamxpuck: duel guest from <adresse>` | ein Gast ist dem Gastgeber beigetreten |
| `tamxpuck: duel join <adresse> <port>` | der Gast verbindet sich |
| `tamxpuck: duel joined arena\|classic stage <k> goals <n>` | der Gastgeber hat den Gast begrüßt |
| `tamxpuck: duel start` | ein Match beginnt |
| `tamxpuck: duel goal you\|rival <deine>:<die des rivalen>` | ein Tor |
| `tamxpuck: duel over win\|lose\|draw <deine>:<die des rivalen> ticks <n>` | das Match ist vorbei |
| `tamxpuck: duel net rtt <ms> gap <ms> records <n>` | alle fünf Sekunden: die mittlere Umlaufzeit des Gasts, die längste Lücke zwischen Sätzen und die angekommenen Sätze; die Zeile des Gastgebers hat keine Umlaufzeit |
| `tamxpuck: duel bye`, `left`, `lost`, `protocol`, `no answer`, `refused …` | das Duell ist zu Ende: du bist gegangen, der Rivale ist gegangen, die Verbindung ging verloren oder war kaputt, niemand antwortete, oder der Gastgeber, der Port oder das Netz hat abgewiesen |

## Wie es gebaut ist

### Dateien

| Datei | Enthält |
| --- | --- |
| `table.tmxl` | den Tisch: Pucks, Schläger, Banden, Tore, Bumper, Portale, das Schwerefeld, Sperren, Stand, Anstöße, den Takt mit 120 Hz; ohne Dienste |
| `ai.tmxl` | die Gegner im Spiel: einen Puck wählen, schauen, schätzen, verteidigen, schlagen, das Tor hüten; ohne Dienste |
| `arena.tmxl` | die Arena: die Tische der Gegner, ihre Spezialaktionen, die Dinge auf dem Tisch, ein Match in der Arena; ohne Dienste |
| `cast.tmxl` | die sechs Gegner: Namen, Farben, Spiel, Himmel, Figuren, wer frei ist, den Fortschritt als Text, ein Match zweier Gegner |
| `raster.tmxl` | die Dreiecke: geschnitten, projiziert, nach Ebene und Tiefe geschlüsselt, sortiert und in Streifen auf allen Kernen gefüllt |
| `render.tmxl` | die Kamera und ihre Umkehrung, die Lichter, Quader, Kugeln und Röhren, den Himmel, den Tisch, die Figuren, leuchtende Linien, Leuchten und Texte |
| `net.tmxl` | das Protokoll des Duells: die Sätze, den Stand des Gastgebers als Momentaufnahme, den Leser des Bytestroms, die gedrehte Sicht des Gasts; ohne Dienste |
| `duel.tmxl` | die Sitzung des Duells: das Match des Gastgebers, die weiche Sicht des Gasts, Handschlag, Revanche, Fristen, die getippte Adresse; ohne Dienste |
| `touch.tmxl` | einen Finger am Schläger und den Pausenknopf |
| `gamepad.tmxl` | die Gamepads: Drücke als Flanken, die Totzone des Sticks, das Tempo des Schlägers, die Richtungen der Menüs mit ihren Wiederholungen, den Zeiger des Ziffernblocks; ohne Dienste |
| `layout.tmxl` | die Plätze des Titels, der Menüs, der Liste, des Stands, des Pausenknopfs und des Ziffernblocks für jedes Fenster |
| `sound.tmxl` | die Geräusche des Tisches und die Effekte aus Code, die fünf FM-Stücke und die Lautstärken |
| `main.tmxl` | das Fenster, Rohtasten und Rohmaus, Finger, Gamepads, Zustände und Bildschirme, die Sockets des Duells, die Fortschrittsdatei |
| `puck_test.tmxl` | den Host-Test |
| `pad_test.tmxl` | den Host-Test des Gamepads |
| `icon.ppm` | das Bild des Spiels für seine Verknüpfung, 30 × 30 |
| `app.txt` | Name, Version und das TamXOs, das es braucht |

### Der Tisch

- Der Tisch ist 100 × 200 Einheiten groß, x quer und z längs, das Tor
  des Spielers bei z = -100. Ein Tor ist 36 breit, der Puck hat den
  Radius 4, ein Schläger 6,5.
- Ein Takt dauert 1/120 s (`pk_table_step`). Jeder Schläger fährt mit
  seiner Höchstgeschwindigkeit auf sein Ziel zu; dann bewegt sich der
  Puck in Teilschritten von höchstens seinem halben Radius, die Schläger
  mitbewegt, sodass ihn weder Bande noch Schläger durchlassen, auch
  nicht mit seiner Höchstgeschwindigkeit von 330.
- Eine Bande gibt neun Zehntel des Tempos zurück. Ein Schläger gilt als
  schwer: Der Puck prallt von seiner Bewegung ab (`pk_paddle_hit`), ein
  Schläger, der in den Puck fährt, schickt ihn also bis doppelt so
  schnell weg. Die Luft nimmt 12 % des Tempos je Sekunde. Ein Puck, der
  sich sechs Sekunden kaum bewegt, geht zurück zum Anstoß.
- In der Arena spielen bis zu zwei weitere Pucks neben dem ersten; ein
  Tor eines weiteren Pucks zählt, nimmt aber nur ihn vom Tisch. Bumper
  und Felsen sind Kreise, von denen der Puck mit 95 % seines Tempos
  abprallt und um die die Schläger herumgleiten. Ein Portal setzt einen
  Puck von seiner Öffnung A knapp hinter B, wo er wie zuvor weiterläuft,
  und lässt ihn dann 0,4 s in Ruhe. Ein Schwerefeld zieht jeden Puck mit
  einer Kraft, die mit dem Quadrat des Abstands fällt. Eine Sperre macht
  ihr Tor zur Bande.
- `pk_rand` ist xorshift64* über einen Samen, ein Match aus demselben
  Samen und derselben Eingabe läuft also gleich; `pk_sim_match` lässt
  zwei Gegner gegeneinander spielen, wie das Spiel ohne Fenster.

### Die Gegner

- Ein Gegner schaut nur alle `react` Sekunden auf den Puck
  (`pk_ai_look`). Einen Puck, der auf sein Tor zukommt, erwartet er auf
  seiner Linie, wo ihn `pk_fold` mit den eingerechneten Abprallern von
  den Banden kreuzen sieht, um einen zufälligen Fehler daneben. Einen
  langsamen Puck in seiner Hälfte schlägt er: Er stellt sich auf der
  Linie zu seinem Ziel hinter den Puck und stößt mit seinem Schlagtempo
  hindurch. Er zielt gerade aufs Tor oder auf das Spiegelbild des Tores
  hinter einer Bande, sodass der Schuss über die Bande hineingeht; Ombra
  täuscht vorher zur Seite an.
- Bei mehreren Pucks beobachtet ein Gegner den, der auf sein Tor
  zukommt und ihm am nächsten ist. Der zweite Schläger von Ix & Ox
  gleitet nur mit diesem Puck vor der Toröffnung hin und her
  (`pk_ai_keeper`).
- Tempo, Schlagtempo, die Zeit zwischen zwei Blicken, der Fehler, wie
  weit vorn er den Puck annimmt und wie oft ein Blick gründlich
  danebengeht, steigen von Glimm bis Solenne. In Matches des Spiels
  gegen sich selbst schlägt jeder Gegner meistens den vor ihm.

### Zeichnen

- `render.tmxl` zeichnet nur in die Pixel, die es bekommt (`pk_frame`),
  der Host-Test zeichnet also in einen eigenen Puffer. Die Kamera hängt
  bei einem breiten Fenster tief hinter dem Ende des Spielers, bei einem
  hohen Fenster hoch darüber; `pk_frame` passt Tisch und Figur ins
  Fenster ein. `pk_unproject` macht aus einem Punkt des Bildschirms
  wieder einen Punkt des Tisches, für die Finger.
- Jede Fläche beleuchten eine Sonne, ein Fülllicht, ein Licht vom Auge
  und eine Kante, dazu ihr eigenes Leuchten. Dreiecke tragen einen
  Schlüssel aus Ebene und Tiefe: zuerst der Himmel, dann die Figur, der
  Tisch, die Dinge darauf und zuletzt die nahe Bande; innerhalb einer
  Ebene von fern nach nah. `pk_raster_all` sortiert sie und füllt das
  Bild in Streifen mit `par_for`.
- Planeten, Ring, Mond und Brocken des Himmels stehen an festen
  Anteilen des Fensters und zeigen sich so bei jedem Winkel der Kamera.
  Die Figuren bestehen aus je zehn Teilen – Kugeln, Quadern, Röhren,
  Kegeln –, die sich wiegen, dem Puck folgen und nach einem Tor jubeln
  oder schmollen.
- Spur und Leuchten des Pucks, die Texte in der 8-×-8-Schrift des
  Kernels und die abgedunkelten Flächen kommen obendrauf.

### Ton

- Der Tisch klingt wie ein echter Air-Hockey-Tisch, und jede Berührung
  ist zu hören: Der Puck gibt an einem Schläger ein kurzes helles Tock,
  das binnen 30 ms verklingt und so ein Ton bleibt, und an einer Bande
  oder einem Bumper ein tieferes, lauter, je härter die
  Berührung, und von ihrer Seite, und poltert, wenn er ins Tor fällt.
  Ein schneller Schläger ist schneller als der Puck, den er trifft, und
  berührt ihn binnen Millisekunden erneut; diese Berührungen bleiben
  150 ms stumm, sodass ein Schlag einmal klingt (`pk_hit_due`).
  Die Tocks sind drei gedämpfte Töne über einem kurzen Rauschstoß
  (`pk_clack`).
- Ein Tor gibt zudem sein Signal, zwei helle Töne wie an einem
  Automatentisch, tiefer für ein Gegentor; der Countdown piept bei 3, 2
  und 1 und höher bei GO.
- Jeder Gegner hat neben seinem Aussehen vier eigene Laute: für sein
  Tor, für ein Tor gegen ihn, für seinen Sieg und für seine Niederlage.
  Glimm gluckert gläsern, Brakk poltert und grollt wie Fels, Vessa
  röhrt und stottert wie ein Triebwerk, Ix & Ox zwitschern zu zweit,
  Ombra raunt dunkel, und Solenne bläst ein Horn. Die Laute für Tore
  setzen 0,4 s nach dem Torsignal ein, damit sie es nicht verdecken
  (`pk_fx_voices`).
- In den Menüs und in jedem Match spielt eines von fünf Stücken: das
  verspielte von Ix & Ox und vier nach ihren Stilen benannte,
  SYNTHWAVE, CHIPTUNE, AMBIENT und FUNK; JUKEBOX im Titel wählt es, und
  die Wahl gilt, bis das Spiel endet.
- Die Stücke teilen sich einen Sequenzer (`pk_mus_tick`) für
  `lib/audio/opl.tmxl`: acht Akkorde, Flächen, die halten und von
  Akkord zu Akkord gleiten oder kurze Akkorde auf die Offbeats
  schlagen, einen Bass im Rhythmus des Stücks, die Melodie ab dem
  fünften Takt und in manchen einen kurzen dumpfen Kick. Keines hat
  Snare, Rim, Hi-Hats oder Arpeggio.
- Der Synthesizer beginnt die Welle eines Tons neu, und das knackt auf
  einem Kanal, der noch klingt; deshalb ändert eine gehaltene Fläche
  nur ihre Tonhöhe, und jeder neue Ton von Bass und Melodie beginnt auf
  dem nächsten ihrer Kanäle, zwei für den Bass und vier für die
  Melodie.
- Kurze Effekte zeigen den Rest an: ein Akkord, wenn drei Gegner frei
  werden, ein Plopp und ein kurzes Aufsteigen für ein
  Ding, das erscheint und genommen wird, zwei tiefe Pieptöne vor einer
  Spezialaktion, ein Rauschen für ein Portal und ein Piepen in den
  Menüs.
- Die Musik läuft nach den Frames, die sie erzeugt hat, ihr Tempo hält
  also bei jeder Bildrate. Ihre Lautstärke regelt den Synthesizer und
  seinen Kick, die der Effekte jeden Effekt.
- Der Ton geht dorthin, wo die Sitzung gezeigt wird (`sys_place`): an
  die Lautsprecher der Maschine oder in den Browser der Viewer.

### Das Duell

- Der Gastgeber spielt das Match auf seinem Tisch wie gegen einen
  Gegner, mit seinem eigenen Schläger von Maus, Tasten, Finger, Gamepad
  oder seinem Bot und dem Schläger des Gasts, der auf das zuletzt geschickte
  Ziel des Gasts zufährt, gedreht (`pk_duel_host_tick`).
  Spezialaktionen sind aus (`pk_moves_on`); die Tore eines Duells
  setzen `pk_to_win`.
- Jeder Satz hat einen Kopf von acht Bytes, `TP`, die Version, seine
  Art und einen Takt, und eine feste Länge; Zahlen sind little-endian,
  Orte, Tempo und Radien Tausendstel in einem `i32`. Der STATE des
  Gastgebers mit 264 Bytes enthält die Phase, die Tore, die Pucks,
  beide Schläger, Ding, Schwerefeld, Portal, große Schläger, Sperren
  und Bumper der Arena, die Ereignisse seit dem letzten STATE, die
  beantwortete Zeit des Gasts und die Zeit des Tisches. Das INPUT des
  Gasts mit 24 Bytes enthält sein Ziel, seinen Wunsch nach Revanche
  und seine Zeit.
- `pk_net_next` nimmt ganze Sätze aus dem Bytestrom, wie auch immer TCP
  sie schneidet und zusammenklebt; `pk_net_read_state` hält jeden Wert
  in seinem Bereich, und ein Satz, der nicht das Protokoll ist, beendet
  das Duell.
- Der Gast behält die drei neuesten Stände. Seine Uhr der Takte des
  Gastgebers folgt ihrer Ankunft weich; er zeigt den Stand vier Takte
  hinter dieser Uhr, zwischen den beiden Ständen um ihn herum,
  höchstens zwei Takte über den neuesten hinaus (`pk_duel_view`), in
  die Statics des Tisches gedreht (`pk_snap_apply_guest`). Sein eigener
  Schläger bewegt sich auf seinem eigenen Record mit demselben Tempo
  wie die Kopie des Gastgebers.
- Ereignisse kommen einmal mit dem STATE, der sie trägt; der Gast
  spielt ihre Klänge und schreibt ihre Tore ins Log, wenn sie kommen,
  wenige Millisekunden bevor das Bild sie zeigt.
- Die Umlaufzeit ist die Zeit des Gasts in seinem INPUT, die der
  nächste STATE des Gastgebers zurückgibt.

### Das Gamepad

- Das Spiel fragt mit `sys_pad` nach den Pads, sobald sein Fenster
  offen ist. Jedes `EV_PAD` trägt den ganzen Zustand eines Pads, also
  findet `pk_gp_take` die eben gedrückten Knöpfe gegen den Zustand
  davor; der erste Zustand eines Pads, auch wenn das Fenster wieder nach
  vorn kommt, drückt nichts, damit ein Knopf, der von anderswo noch
  gehalten wird, nicht wirkt. `PAD_GONE` und ein Fenster, das den Fokus
  verliert, lassen alles eines Pads los.
- Der linke Stick hat eine runde Totzone von 22 % seines Wegs; der Rest
  ist so gestreckt, dass er wieder 1 erreicht, und steigt teils mit der
  Neigung, teils mit ihrem Quadrat, damit kleine Neigungen den Schläger
  fein setzen (`pk_gp_stick`). Volle Neigung bewegt das Ziel des
  Schlägers 250 Einheiten je Sekunde, das Steuerkreuz 140 wie die
  Pfeiltasten; `pk_gp_steer` gibt das nach Maus und Tasten auf das Ziel,
  sodass die Grenzen des Tisches und das Höchsttempo des Schlägers wie
  für sie gelten. Die Gegner, das Match im Titel, der Bot eines Duells
  und die Blindläufe lesen die Pads nie.
- In den Menüs hält der Stick eine Richtung ab der Hälfte seines Wegs,
  bis er unter drei Zehntel fällt, das Steuerkreuz vor ihm; eine
  Richtung wirkt einmal, wenn sie kommt, und wiederholt sich nach 0,4 s
  alle 0,12 s (`pk_gp_tick`). Eine Richtung, die im Match gehalten wird,
  bleibt stumm, bis sie losgelassen wird, damit sie nicht durch die
  Pause läuft, die sich öffnet.
- Die Aktionen werden zu Drücken der Pfeile, von Enter und Esc
  (`pk_key_press`), also tut ein Menü mit einem Pad, was es mit den
  Tasten tut; Kreis schweigt im Match, und Options wirkt nur über einem
  (`pk_gp_act`). Auf dem Ziffernblock von JOIN bewegen die Richtungen
  seinen Zeiger (`pk_gp_key_step`).

### Tests

`puck_test.tmxl` prüft den Sinus und die Faltung, einen Abpraller von
der Bande, den Schlag eines Schlägers, dass bei Höchsttempo nichts durch
Schläger oder Bande geht, ein Tor und seinen Anstoß, das Ende eines
Matches, dass Solenne einen schnellen Schuss abwehrt und Brakk einen
ruhenden Puck schlägt, das Freischalten der Gegner und den Text des
Fortschritts, ein ganzes Match zweimal aus einem Samen, Bildschirm und
Tisch hin und zurück auf sieben Fenstern, einen Finger am Schläger und
den Pausenknopf, jede Arena auf einem breiten und einem hohen Fenster
gezeichnet, die fünf Stücke, die Plätze auf Fenstern von Handys und
PCs, die eigenen Tische der Gegner, jedes Ding auf dem Tisch, jede
Spezialaktion und ein ganzes Match in der Arena zweimal aus einem
Samen. Test 14 lässt zudem den Synthesizer zwischen den Sechzehnteln laufen
und prüft, dass keine klingende Fläche neu beginnt und kein Ton von
Bass oder Melodie auf dem Kanal des vorigen; Test 20 prüft, dass ein
Tock in 3 ms laut und nach 70 ms verklungen ist, ein Tor mehrmals
poltert und sein Signal ansteigt und die Laute jedes Gegners zu hören
sind, die für Tore nach dem Signal, und sich von denen der anderen
unterscheiden. Die Tests 21 bis 28 prüfen das Duell: Länge und Kopf
jedes Satzes, einen STATE hin und zurück bis auf ein Tausendstel, den
Leser mit Sätzen, die an jedem Byte geschnitten und zusammengeklebt
sind, und mit falscher Kennung, Art oder Version; den für den Gast
gedrehten Stand des Gastgebers; die Sicht des Gasts auf halbem Weg
zwischen zwei Ständen, den Sprung eines Anstoßes, die Grenze ihrer
Vorhersage und ihre Uhr; ein ganzes Duell im Speicher, der Gastgeber
auf dem Tisch und der Gast nur über seine Sitzung, dazwischen zwei
Rohre drei Takte lang, die jeden fünften Takt liefern, das auf beiden
Seiten mit denselben Toren endet, der Gast hat jedes Tor einmal
gesehen, und der Schläger des Gasts bewegte sich beim Gastgeber, wie er
sich bewegte, zweimal gleich; die Fristen; den Handschlag, eine Absage
und die Revanche; eine Minute Arena ohne Spezialaktionen und die Tische
der Bühnen; die sieben Einträge des Titels und das Menü des Duells auf
jedem Fenster, den Ziffernblock, die Adresse und ihre Zeile im
Fortschritt; und zehntausend Zufallsstücke für den Leser.
`scripts/live-test.ps1` installiert das Spiel auf
`tamxos-next`, startet es auf dessen Bildschirm, wählt Glimm, trifft
den Anstoß mit der Maus von QEMU, wartet den Countdown ab, schaltet das Vollbild, spielt weiter,
bis das erste Ding der Arena erscheint, pausiert, gibt auf und beendet es, liest das Log und startet es noch
einmal über SSH, wo es sein Blindmatch spielt. Danach spielen zwei
blinde Bots ein Duell über die Schleife, das Fenster tritt über DUEL,
JOIN und die getippte Adresse einem blinden Gastgeber bei und spielt
mit der Maus von QEMU, und das Fenster ist Gastgeber mit seinem Bot,
während ein blinder Gast beitritt; jede Seite muss dasselbe Match
loggen. Mit `-Peer <adresse>` kopiert es das Spiel auch auf eine
andere Maschine und lässt einen blinden Gast von `tamxos-next` gegen
einen blinden Gastgeber dort spielen.

`pad_test.tmxl` prüft das Gamepad: die Totzone des Sticks, seine
Antwort von 0 bis 1 auch auf der Diagonale, das Tempo des Schlägers von
Sticks und Steuerkreuzen zweier Pads und sein Ziel, das an den Rändern
seiner Hälfte gehalten wird, Drücke als Flanken mit dem ersten Zustand
eines Pads und `PAD_GONE`, die Hysterese des Sticks als Richtung, die
Wiederholungen und ihr Stummschalten, was Kreis und Options über einem
Match tun, den Zeiger auf beiden Ziffernblöcken, die Hilfe des Pads auf
jedem Fenster und ein Match zweier Gegner, das mit gehaltenem Pad
gleich läuft.
