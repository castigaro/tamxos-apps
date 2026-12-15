# TamX Puck

Air-Hockey für TamXOs ab 1.4.0, in einer schwebenden Arena seiner
eigenen Sci-Fi-Welt: ein Tisch, der im All schwebt, und sechs Gegner
von anderen Welten, jeder mit eigenem Himmel, eigener Musik, eigenem
Tisch und eigener Spezialaktion. Entscheidung: [ADR 0004](../decisions/0004-tamx-puck.md).
Englisch: [tamxpuck.md](../tamxpuck.md).

## Installieren

Das Spiel braucht TamXOs ab 1.4.0; `version` in einer Shell nennt das
laufende. Sonst braucht es nichts.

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
PLAY, MODE, MUSIC, EFFECTS, JUKEBOX und QUIT. PLAY öffnet die Liste der Gegner;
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
| `touch.tmxl` | einen Finger am Schläger und den Pausenknopf |
| `layout.tmxl` | die Plätze der Menüs, der Liste, des Stands und des Pausenknopfs für jedes Fenster |
| `sound.tmxl` | die Geräusche des Tisches und die Effekte aus Code, die fünf FM-Stücke und die Lautstärken |
| `main.tmxl` | das Fenster, Rohtasten und Rohmaus, Finger, Zustände und Bildschirme, die Fortschrittsdatei |
| `puck_test.tmxl` | den Host-Test |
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
unterscheiden. `scripts/live-test.ps1` installiert das Spiel auf
`tamxos-next`, startet es auf dessen Bildschirm, wählt Glimm, trifft
den Anstoß mit der Maus von QEMU, wartet den Countdown ab, schaltet das Vollbild, spielt weiter,
bis das erste Ding der Arena erscheint, pausiert, gibt auf und beendet es, liest das Log und startet es noch
einmal über SSH, wo es sein Blindmatch spielt.
