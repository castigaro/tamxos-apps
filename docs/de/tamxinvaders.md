# TamX Invaders

Ein Spiel im Weltraum für TamXOs ab 1.30.0. Es zeigt, was das System
kann: Gleitkommazahlen, Rohtasten und Rohmaus, Gamepads, Threads auf
allen Kernen, den FM-Synthesizer und den Mischer. Entscheidung:
[ADR 0002](../decisions/0002-tamx-invaders.md). Englisch:
[tamxinvaders.md](../tamxinvaders.md).

## Installieren

Das Spiel braucht TamXOs ab 1.30.0 (ab 1.4.0 für seine Version 1.4.2, ab 1.3.0 für 1.1.1, ab 1.1.0 für 1.1.0); `version` in einer Shell nennt das
laufende. Sonst braucht es nichts; ein Gamepad ist freiwillig.

1. Den Ordner `tamxinvaders` besorgen: aus `tamxinvaders.zip` des
   Releases `tamxinvaders-latest` dieses Repositorys, das immer die
   neueste Version führt, oder als `programs/tamxinvaders` eines
   Checkouts.
2. Ihn nach `/programs/` auf dem TamXOs kopieren, als Admin, da nur
   Admins dort Einträge anlegen dürfen. Ohne Netz ihn auf einen USB-Stick
   mit FAT32 oder exFAT entpacken, den Stick einstecken und einhängen
   (`mount` listet die Partitionen und fragt nach einer), dann kopieren:

   ```
   mount
   cp -r /mnt/<Stick>/tamxinvaders /programs/
   ```

   Über das Netz, nach `access ssh on` und mit Passwort oder Schlüssel:

   ```
   scp -O -r tamxinvaders <Admin>@<Adresse>:/programs/
   ```

3. Es startet mit `start /programs/tamxinvaders`. Um es mit seinem
   eigenen Bild auf den Desktop zu legen, auf freier Fläche die rechte
   Maustaste drücken und `new shortcut...` wählen oder in einer Shell
   eingeben:

   ```
   shortcut add "TamX Invaders" start /programs/tamxinvaders
   shortcut icon "TamX Invaders" /programs/tamxinvaders/icon.ppm
   ```

Eine neuere Version wird genauso über die alte installiert; die besten
Läufe bleiben im Home.

## Spielen

Sie fliegen frei durch einen Raum ohne Wände – was ihn auf einer Seite
verlässt, kommt auf der anderen wieder herein – und schießen die
Brocken ab, die darin treiben. Ein Treffer teilt einen Brocken in zwei
kleinere, von groß über mittel zu klein; ein kleiner ist weg. Kleine
Alien-Untertassen kommen heran und tanzen vor Ihnen, um Sie von der
Arbeit abzuhalten, und schießen ab und zu. Das Ziel einer Welle sind
ihre Aliens: zwei in der ersten Welle, in jeder weiteren mehr, ein paar
auf einmal. Brocken treiben weiter als Hindernisse und für Punkte
herein, zählen aber nicht. Ist das letzte Alien der Welle weg, zeigt
sich kurz `WAVE n CLEARED` mit einem Bonus von 500 Punkten mal der
Welle, doppelt, wenn das Schiff keinen Treffer nahm, und die nächste
Welle beginnt sofort. Jede Welle ist
schwerer als die davor, ab Welle 10 deutlich, sodass ein Lauf meist
dort endet; nur ein sehr guter Pilot kommt viel weiter.

| Taste oder Knopf | Tut |
| --- | --- |
| Maus, Pfeiltasten | drehen das Schiff nach links, rechts, oben und unten; das Fadenkreuz ist in der Mitte |
| `W`, `S` | den Schub heben und senken; er bleibt, wo er losgelassen wurde, und das HUD zeigt die Geschwindigkeit und die Anzeige des Schubs |
| `A`, `D` | seitwärts gleiten |
| `Q`, `E` | rollen |
| linke Taste, Leertaste | feuern die Kanonen |
| rechte Taste, `F` | feuert den Blaster |
| Esc | Pause mit dem Menü; die Maus ist wieder frei |
| F11 | Vollbild an und aus; auch Alt+Tab oder ein anderes Fenster beendet es |

Auf einem Handy spielen im Web-Desktop die Finger (TamXOs 1.4.0). Das
erste Tippen legt das Spiel über den ganzen Bildschirm und tut sonst
nichts; F11 in der Leiste der Seite (hinter `Fn`, TamXOs 1.4.2)
schaltet zurück. Sobald ein Finger den Bildschirm berührt hat, zeigen
Ringe die Steuerung. Die linke Hälfte ist ein Daumen-Joystick, der dort beginnt,
wo der Daumen aufsetzt, und das Schiff in die Richtung dreht, in die er
geschoben wird; unten rechts liegen FIRE, GO (Schub) und BLAST, gehalten,
solange ein Finger darauf liegt, und II oben rechts pausiert. In den
Menüs wählt ein Tippen einen Eintrag, nach einem Lauf geht ein Tippen
weiter, und ein neuer bester Lauf nimmt ein Tippen als Enter (YOU ohne
Buchstaben).
Während Finger spielen, steht die Welle oben links unter den Kanonen
und der Schrottbalken über der Energie, abseits der Knöpfe. Auf einem
niedrigen Fenster stehen die besten Läufe neben dem Menü, und die
Hilfe für die Tastatur nimmt zwei Zeilen, wenn eine zu breit ist.

Auch ein Gamepad spielt (TamXOs 1.30.0), etwa ein DualShock 4 oder ein
kompatibles, über Bluetooth gekoppelt; Tasten, Maus und Finger gehen
daneben weiter. Die Knöpfe heißen wie auf einem PlayStation-Pad; auf
anderen ist Kreuz der untere Aktionsknopf (A), Kreis der rechte,
Quadrat der linke und Options der Startknopf.

| Knopf oder Stick | Tut |
| --- | --- |
| linker Stick | dreht das Schiff in die Richtung, in die er gedrückt wird, wie die Maus |
| rechter Stick | auf und ab heben und senken den Schub wie `W` und `S`; links und rechts gleiten seitwärts |
| L1, R1 | rollen |
| R2, Kreuz | feuern die Kanonen |
| L2, Quadrat | feuern den Blaster |
| Options | Pause und weiter; auf dem Titelbild startet es einen Lauf |
| Steuerkreuz, linker Stick | bewegen sich durch die Menüs; gehalten wiederholen sie |
| Kreuz | wählt in den Menüs und geht nach einem Lauf weiter |
| Kreis | macht aus der Pause weiter und geht nach einem Lauf weiter |

Auch ein neuer bester Lauf nimmt das Pad: Auf und ab ändern den
blinkenden Buchstaben, rechts oder Kreuz setzen ihn und gehen zur
nächsten Stelle, links oder Kreis nehmen den letzten zurück, und Kreuz
auf dem dritten Buchstaben oder Options speichern die Initialen. Sobald
das Pad gespielt hat, nennen die Hilfe des Titelbilds, die Beschriftung
des Blasters und die Texte nach einem Lauf seine Knöpfe; eine Taste
oder ein Klick bringt die der Tastatur zurück.

- **Energie** geht von 100 bis 0. Ein Brocken nimmt umso mehr, je
  größer er ist (6, 12, 18), der Schuss eines Aliens 8, ein Zusammenstoß
  mit einem Alien 15. Nach vier Sekunden ohne Treffer kommt sie langsam
  zurück. Bei 0 bricht das Schiff auseinander.
- **Schrott**: Ein Brocken oder ein Alien lässt manchmal ein
  taumelndes Stück zurück; nahe am Schiff wird es angezogen. Oranger
  Schrott füllt die Leiste unten rechts, vier Stück ein Upgrade, in
  dieser Folge: eine dritte Kanone, eine vierte, der Laser und der
  Blaster, jedes mit einem Banner, das sagt, wie es feuert (1.4.2). Ist
  der Blaster an Bord, ist dieselbe Leiste seine Ladung: Jedes Stück
  bringt ein Viertel, und ein Stück über die volle Ladung hinaus 100
  Punkte mal der Welle. Seit 1.4.0 fällt Schrott doppelt so oft. Grüner Schrott
  füllt die Energie sofort und kommt öfter, solange sie niedrig ist.
- **Der Laser** feuert neben den Kanonen einen roten Schuss, der einen
  Brocken um zwei Größen teilt: einen großen gleich in zwei kleine,
  einen mittleren zu nichts.
- **Der Blaster** lädt in 60 Sekunden, mit Schrott schneller; die volle
  Leiste, `BLASTER READY: RIGHT BUTTON`, wartet, bis ein neuer Druck auf
  die rechte Taste oder `F` den Brocken oder das Alien, das dem
  Fadenkreuz am nächsten ist, ganz nimmt, auf einem Gamepad L2 oder
  Quadrat (`BLASTER READY: L2`). Gehaltene Taste feuert nicht erneut
  (1.4.2).
- **Punkte**: 20 für einen großen Brocken, 50 für einen mittleren, 100
  für einen kleinen, 250 für ein Alien.
- **Der Scanner** unten zeigt den Raum um das Schiff von oben, vorne
  oben: jedes Ding ein Punkt auf einem Stiel, der zeigt, wie weit über
  oder unter dem Schiff es ist.
- **Die besten zehn Läufe** stehen auf dem Titelbild mit je drei
  Buchstaben; ein Lauf, der in die Liste kommt, fragt danach
  (Buchstaben, Rücktaste, Enter oder das Gamepad wie oben). Sie liegen in `tamxinvaders.scores`
  im Arbeitsverzeichnis, Ihrem Home, wenn das Symbol das Spiel startet.

Das Menü nimmt die Pfeile oder `W` und `S`, Enter oder Leertaste, einen
Klick oder Steuerkreuz, linken Stick und Kreuz eines Gamepads. Es startet einen Lauf, schaltet die Grafik zwischen Retro,
leuchtenden Vektorlinien mit einem sanften Stück, und Low-Poly,
beleuchteten Flächen mit einem schnelleren Synthesizer-Stück, um,
schaltet die Musik an und aus und beendet. Das Fenster lässt sich in
der Größe ändern und maximieren; das Spiel zeichnet in seiner Größe.
Alle fünf Sekunden schreibt es seine Bildrate ins Log,
`tamxinvaders: fps …` in `log <id>`, mit den Millisekunden, die ein
Bild in der Welt, beim Zeichnen und beim Übertragen auf den Bildschirm
braucht, und der längsten Lücke beim Versorgen des Tons.

## Wie es gebaut ist

### Dateien

| Datei | Enthält |
| --- | --- |
| `game.tmxl` | die Welt: Schiff, Brocken, Aliens, Schüsse, Schrott, Funken, Upgrades, Schwierigkeit, die besten zehn Läufe; keine Dienste |
| `render.tmxl` | das Zeichnen in die Pixel des Fensters: die Sicht, die Retro-Linien, Sterne, Staub, Netze, HUD, Scanner, Texte |
| `lowpoly.tmxl` | das Low-Poly-Zeichnen: Flächen beleuchtet und im Nebel, von fern nach nah sortiert, in Streifen auf allen Kernen gefüllt |
| `sound.tmxl` | im Code erzeugte Effekte und Trommeln, ihre Platzierung, die beiden FM-Stücke |
| `touch.tmxl` | die Finger: die Orte von Joystick und Knöpfen, die Rollen der Finger, ihre Eingabe für einen Lauf, die Ringe über dem Bild |
| `layout.tmxl` | kleine Fenster: Menü, beste Läufe und Hilfe des Titelbildschirms und die Orte von Welle und Schrottbalken, während Finger spielen (Spiel 1.3.1) |
| `gamepad.tmxl` | die Gamepads: ihre Zustände vereint, die Totzonen, der linke Stick als Steuerkreuz, Drücke und ihre Wiederholung, die Eingabe eines Laufs und die Initialen; keine Dienste |
| `main.tmxl` | das Fenster, Rohtasten und Rohmaus, Zustände und Menüs, der 60-Hz-Takt, die Datei der besten Läufe |
| `game_test.tmxl` | der Host-Test der Welt, beider Grafiken und des Synthesizer-Stücks |
| `gamepad_test.tmxl` | der Host-Test des Gamepads |
| `icon.ppm` | das Bild des Spiels für seine Verknüpfung, 30 × 30 |
| `app.txt` | Name, Version und das TamXOs, das es braucht |

### Die Welt

- Der Raum ist ein Würfel von 2400 Einheiten, dessen gegenüberliegende
  Seiten sich treffen (`inv_wrap`; `inv_delta` nimmt den kürzesten Weg
  über sie); nichts jenseits des Nebels bei 1100 wird gezeichnet. Das
  Schiff hat drei Achsen, rechts, oben und vorne; Maus und Tasten drehen
  sie (`inv_turn`), und `inv_square` hält sie auf Länge eins und
  rechtwinklig.
- Ein Takt ist 1/60 s (`inv_step`). `main.tmxl` führt so viele Takte
  aus, wie die Uhr sagt, nach einem Stocken höchstens 100 ms, und
  zeichnet einmal je Durchgang, sodass das Spiel bei jeder Bildrate
  gleich schnell läuft.
- Brocken gibt es in drei Größen (Radius 46, 26, 14) und sechs Formen,
  ein Ikosaeder mit zufällig hinein- oder herausgeschobenen Ecken
  (`inv_shapes_init`). Ein Kanonentreffer teilt einen in zwei der
  nächsten Größe quer zum Schuss (`inv_rock_hit`), der des Lasers um
  zwei Größen, der des Blasters gar nicht. Das Ziel von Welle n sind
  `2 + (4(n - 1) + 1) / 3` Aliens, in jeder fünften Welle die Hälfte
  mehr (`inv_wave_aliens`, 1.4.1); Brocken zählen nicht. Der Raum hält
  eine Brockenmasse (groß 4, mittel 2, klein 1) von
  `(16 (4 + Welle) + 1) / 3`, die Welle bis 14 gezählt, ein Drittel
  mehr als vor 1.4.0, indem er alle 1,5 Sekunden einen großen Brocken
  800 bis 1040 entfernt hinzufügt, solange sie darunter liegt
  (`inv_rock_target`, `inv_rock_far`).
- Die Schwierigkeit `inv_hard` ist `1 + (Welle - 1) / 10` bis 1,9 in
  Welle 10 und wächst dann um 15 % je Welle, höchstens 8. Sie verkürzt
  den Abstand der Schüsse der Aliens, macht sie bis 480 schneller,
  zielt genauer und treibt die Brocken schneller, bis aufs Doppelte. Ab
  Welle 10 braucht ein Alien zwei Treffer, in jeder fünften Welle drei;
  der Laser zählt doppelt. Jeder Treffer bringt seine Punkte mal der
  Welle.
- Aliens (`inv_aliens_step`) steuern auf einen Punkt 230 vor dem Schiff
  zu, der durch die Sicht schwingt, und schießen mit Vorhalt und
  Streuung alle `max(0,6, 4,75 / Schwierigkeit)` Sekunden auf das
  Schiff; `(2 Welle + 1) / 3` von ihnen, mindestens zwei und höchstens
  zwölf, fliegen zugleich.
- Ein Schuss ist je Takt eine Strecke, die gegen Kugeln geprüft wird
  (`inv_seg_hits`), sodass ein schneller Schuss nicht durch einen
  kleinen Brocken hindurchgeht.
- `inv_rand` ist xorshift64* über einen Startwert: Ein Lauf vom selben
  Startwert mit derselben Eingabe ist derselbe Lauf. Programme haben
  keinen Zufallsdienst.
- `inv_sin` faltet den Winkel nach [-pi/2, pi/2] und wertet ein Polynom
  vom Grad 11 aus (auf 1e-7 genau); `float.sqrt` ist die des Prozessors.
  Die `lib/math.tmxl` von TamXOs wird nicht benutzt: Ihre korrekt
  gerundeten Funktionen sind langsamer, als ein Spiel braucht.
- Die Welt bittet über eine Warteschlange mit dem Ort um Klänge
  (`inv_snd`); `sound.tmxl` spielt sie.

### Zeichnen

- `render.tmxl` zeichnet nur in die Pixel, die es bekommt (`inv_frame`),
  sodass `game_test.tmxl` ein Bild in einen eigenen Puffer zeichnet.
  `inv_draw_world` wählt nach `inv_mode`: `inv_draw_retro` oder
  `inv_draw_lowpoly`.
- Jedes Bild lässt zuerst das letzte auf ein Viertel verblassen
  (`inv_fade`), das Nachleuchten eines Phosphorschirms, und addiert dann
  darauf: `inv_add` addiert eine Farbe mit einer Stärke von 256 Teilen,
  jeder Kanal sättigend, sodass sich kreuzende Linien heller leuchten.
- `inv_line` schneidet eine Linie auf das Fenster zu (Liang–Barsky) und
  zeichnet sie geglättet (Xiaolin Wu) mit einem Schein von 32 % auf
  beiden Seiten; `inv_edge3` schneidet sie an der nahen Ebene, 2
  Einheiten voraus, und projiziert mit einer Brennweite von 0,62
  Fensterbreiten.
- Brocken drehen sich um ihre eigene Achse (Formel von Rodrigues),
  Untertassen kreiseln, Schrott taumelt; alles verblasst mit dem Quadrat
  seiner Entfernung im Nebel.
- Die Sterne sind 360 Richtungen, die sich nur mit dem Schiff drehen;
  der Staub sind 96 Punkte in einer Kachel von 260 um es herum, die mit
  seiner Geschwindigkeit Striche ziehen.
- HUD und Scanner sind Linien und die 8 × 8-Schrift des Kernels
  (`sys_font`), vergrößert; ab 900 × 560 Pixeln ist alles doppelt so
  groß (`inv_ui`).
- **Low-Poly** (`lowpoly.tmxl`) nimmt die Flächen der Netze – das
  Ikosaeder der Brocken, 24 für die Untertasse, 12 für den Würfel – in
  die Sicht, dreht jede Normale von der Mitte des Netzes nach außen,
  lässt die Rückseiten weg, schneidet den Rest an der nahen Ebene
  (Sutherland–Hodgman, aus einem Dreieck werden bis zu zwei) und
  projiziert ihn.
- Die Farbe einer Fläche: Umgebungslicht, ein Scheinwerfer vom Auge,
  eine warme Sonne und ein kühles Fülllicht, fest in der Welt, ein Rand,
  wo sich die Fläche abwendet, und ein eigenes Leuchten für Aliens und
  Schrott; dann die Farbe des Nebels mit dem Quadrat der Entfernung
  (`inv_shade`).
- Ein Zählsortieren über 1024 Tiefen-Eimer bringt die Flächen von fern
  nach nah (Maleralgorithmus). `par_for` aus `lib/thread.tmxl` füllt
  Streifen von 32 Zeilen auf allen Kernen, jeder mit dem Farbverlauf des
  Himmels, den Sternen und jeder Fläche, die ihn kreuzt (`inv_raster`,
  das kein Static benutzt, sodass Threads es nebeneinander ausführen);
  ohne Threads, wie unter `tamxlc run`, füllt das Programm das Bild
  selbst. Schüsse, Funken, der Strahl und der Staub bleiben leuchtende
  Linien darüber.

### Klang

- Die Effekte entstehen beim Start als 16-Bit-Samples mit 22050 Hz in
  einem Puffer (`inv_fx_make`): Zwitschern, gefiltertes Rauschen und
  Glockenfiguren; der Mischer von `lib/audio` spielt manche mit anderen
  Raten für höhere oder tiefere Abwandlungen. Die Klänge der Welt liegen
  links oder rechts, je nachdem, wo sie in der Sicht geschahen, und
  werden mit der Entfernung leiser; die des Schiffs kommen aus der
  Mitte.
- Der Ton spielt dort, wo die Sitzung gezeigt wird (`sys_place`, TamXOs
  1.3.0): im Browser oder Viewer, solange sie den Desktop halten, wie auf
  einem Handy, sonst auf den Lautsprechern der Maschine. Einmal in der
  Sekunde fragt das Spiel neu und verlegt den Ton, wenn es sich geändert
  hat (`inv_sound_follow`).
- Das Retro-Stück, in der Art der Titelmelodien alter Heimcomputer-
  Spiele, läuft mit 140 Schlägen in der Minute (`inv_mus_tick`,
  Sechzehntel von 107 ms) auf sieben FM-Kanälen: drei leise Flächen, ein
  kräftiger Bass, der jede Sechzehntel zwischen Grundton und Oktave
  springt, zwei Kanäle eines schnellen Arpeggios auf und ab ab dem
  dritten Takt und eine singende Melodie ab dem neunten, über a-Moll, F,
  C, G, a-Moll, F, G und E, 24 Takte je Durchlauf, mit leichter Snare
  und Hi-Hats, aber ohne Kick (1.4.1). Es ist die eigene Melodie des
  Spiels.
- Die Stücke laufen nach dem Ton, den sie machten, nicht nach der Uhr:
  Jede Sechzehntel spielt an ihrem Frame des Mischers (5143 Frames bei
  48 kHz für das Retro-Stück, 5625 für das Synth-Stück), mitten in den
  Frames, die ein Aufruf rechnet (`inv_sound_pump`), sodass das Tempo
  hält, wie langsam die Bilder auch kommen (1.4.1).
- Die Welt tickt 60 Mal je Sekunde der Laufzeit; ein langsames Bild wird
  mit bis zu 250 ms an Ticks eingeholt, sodass das Spiel sein Tempo bis
  hinab zu vier Bildern je Sekunde hält (1.4.1; vorher 100 ms).
- Das Low-Poly-Stück läuft auf sieben: drei langsame Flächen, ein
  kräftiger Oktavbass, zwei Kanäle eines hellen Sechzehntel-Arpeggios
  und ein Lead mit Vibrato, über d-Moll, B, F und C mit 128 Schlägen in
  der Minute (`inv_syn_tick`, Sechzehntel von 117 ms), dazu Kick, Snare
  und Hi-Hat, erzeugt wie die Effekte und über den Mischer gespielt.
  Alle 16 Takte baut es sich neu auf: zuerst Flächen, Bass und
  Trommeln, ab dem fünften Takt Arpeggio und Snare, ab dem neunten der
  Lead, in den letzten vier leise Sechzehntel-Hi-Hats.
- Das Umschalten der Grafik wechselt das Stück (`inv_music_track`); das
  Menü schaltet die Musik aus.
- Der Mischer von `lib/audio` bleibt 60 ms vor der Uhr. Das Übertragen
  eines großen Fensters dauert länger, deshalb schickt `inv_flush_fed`
  das Bild in Streifen von rund 262144 Pixeln und versorgt den Ton
  dazwischen. `sound gap` im Log ist die längste Lücke seit der letzten
  Zeile und muss unter 60 ms bleiben; Version 1.0 versorgte den Ton
  einmal je Bild und stockte in einem maximierten Fenster.

### Das Programm

- Zustände: der Titel (die Welt treibt ohne Schiff, während sich die
  Kamera dreht), das Spiel, die Pause, das Spielende und die Initialen.
  Die Maus wird nur beim Spielen genommen (`sys_mouse_raw`), die Tasten
  sind die ganze Zeit roh, sodass die Menüs die Pfeile, `W`, `S`, Enter
  und Leertaste nehmen, die Maus, solange sie frei ist, und die Gamepads.
- Das Fenster öffnet sich mit 1024 × 640 oder dem, was der Bildschirm
  erlaubt, und lässt sich bis zum Bildschirm in der Größe ändern und
  maximieren (`ui_win_area`, `sys_resizable`); eine Größenänderung
  löscht das Bild. Es ist mindestens 480 × 320 groß oder so groß wie der
  Platz des Desktops, wo der kleiner ist, wie im Handy-Modus
  (`inv_min_size`); Version 1.0.0 verlangte dort 480 × 320 und lief nach
  der Absage ohne Fenster.
- Die Finger (`sys_touch_raw`, TamXOs 1.4.0) kommen als `EV_TOUCH`;
  `inv_on_touch` gibt sie während eines Laufs an `touch.tmxl` und macht
  sonst aus einem Tippen eine Wahl. Ein Finger nimmt seine Rolle dort, wo
  er aufsetzt (`inv_touch_role`), und behält sie, bis er sich hebt; der
  Joystick dreht bei vollem Schub wie die Pfeiltasten, mit 8 % totem
  Bereich (`inv_stick_axis`), und die Knöpfe sind ein Neuntel der
  kürzeren Seite groß, mindestens 26 Pixel (`inv_tb_r`).
- Die Gamepads (`sys_pad`, TamXOs 1.30.0) kommen als `EV_PAD`, solange
  das Fenster vorne liegt, jedes Ereignis mit dem ganzen Zustand eines
  Pads; `inv_gp_take` hält bis zu vier und vereint sie, die Knöpfe
  zusammen und die Sticks addiert. Der linke Stick hat eine runde
  Totzone von 22 % seiner Reichweite (`inv_gp_round`), der rechte eine je
  Achse, damit Schub und Gleiten einander nicht bewegen (`inv_gp_dead`);
  dahinter steigt der Druck von 0 an ihrem Rand bis 1 am Anschlag. Am
  Anschlag dreht der linke Stick 2 Radiant je Sekunde, der rechte bewegt
  den Schub so schnell wie `W` und `S`, und ein Trigger zählt ab 30 %
  seines Wegs als gedrückt. Ein Druck ist ein Knopf, der seit dem
  Zustand davor unten ist, sodass ein gehaltener einmal wirkt; in den
  Menüs gibt der linke Stick eine Richtung ab dem halben Weg, wenn diese
  Achse führt, und nimmt sie unter 30 % zurück, und eine gehaltene
  Richtung wiederholt nach 0,4 s alle 0,12 s (`inv_gp_repeat`). Eine
  Richtung, die beim Wechsel des Bildschirms gehalten wird, wie der
  Stick bei einer Pause, wiederholt erst, wenn sie losgelassen wurde
  (`inv_gp_settle`). Ein Pad, das geht, oder ein Fenster, das den Fokus
  verliert, lässt alles los.
- F11 bittet TamXOs um das Vollbild (`sys_fullscreen_toggle`, 1.3.0),
  ebenso der erste Finger eines Starts (`sys_fullscreen`, Spiel 1.3.0),
  wenn F11 nicht schon gewählt hat (`inv_full_chosen`); dieser Druck
  tut sonst nichts, da sich die Stellen unter ihm mit der neuen Größe
  verschieben:
  Das Fenster bedeckt ohne Rahmen und Statusleiste den ganzen Bildschirm
  in der Größe, die der Desktop schickt. Das Spiel reserviert Pixel für
  den ganzen Bildschirm (`sys_screen_size`) neben dem Platz eines
  maximierten Fensters, sodass das Bild keine Balken hat.
- Ohne Fenster, wie unter `tamxlc run`, läuft eine feste Minute vom
  Startwert 1 und schreibt ihre Punkte ins Log (`inv_headless`).
- Das Log: `gamepads on` oder `off`, `ready`, `graphics retro` oder `graphics low-poly`,
  `full screen on` oder `off`, `gamepad n here` und `gone`, `start`, `wave`, `pause`, `over`, `highscores saved`, `bye` und alle fünf
  Sekunden `fps` mit den Millisekunden, die ein Bild in den Takten, beim
  Zeichnen und beim Übertragen braucht, und der `sound gap`.

### Messungen

Auf `tamxos-next` (QEMU, vier Kerne, über den Web-Desktop betrachtet)
zeichnet ein Fenster von 1024 × 640 in Low-Poly in 1 bis 2 ms und in
Retro in 4 bis 5 ms und überträgt in 13 bis 14 ms, rund 55 bis 60
Bilder in der Sekunde. Maximiert auf 1278 × 770 dauert das Übertragen
20 ms, rund 40 Bilder in der Sekunde, und die Lücke beim Ton bleibt bei
10 bis 20 ms. Seit TamXOs 1.3.0 kopiert der Desktop zeilenweise: Am
eigenen Bildschirm überträgt das Fenster mit 1024 × 640 in 8 bis 9 ms
statt 19, das Vollbild mit 1280 × 800 in 9 ms.

## Tests

- `game_test.tmxl`: der Sinus; das Teilen durch Kanone, Laser und
  Blaster mit den Punkten; eine Salve, die fliegt und trifft; Schaden,
  das Warten und die Erholung; die Upgrades in ihrer Folge und der
  Schrott, orange und grün; Ladung und Ziel des Blasters; die
  Schwierigkeit in den Wellen 1, 10 und 40; Aliens und Schwierigkeit
  der Wellen, Banner und Bonus einer geschafften Welle mit und ohne
  Treffer, während noch Brocken treiben, die nächste Welle, ein gepanzertes Alien, Punkte je
  Welle und der Schub; die besten Läufe hinein,
  heraus, als Text und zurück; eine ganze Minute zweimal vom selben
  Startwert; die Pixel einer Linie und ein ganzes Bild; die
  geschlossenen Netze von Untertasse, Würfel und Brocken, die nahe
  Ebene, die Folge von fern nach nah, ein gefülltes Dreieck und ein
  Low-Poly-Bild; die ersten Takte des Synthesizer-Stücks, seine
  Trommeln und das Zurückschalten; Knöpfe und Rollen der Finger, der
  Schub des Joysticks und die Eingabe eines Laufs aus gehaltenen Fingern;
  der Titelbildschirm auf Fenstern von Handys und PCs mit 0 bis 10
  besten Läufen, auf denen sich nichts überlappt, und Welle und
  Schrottbalken abseits der Knöpfe, während Finger spielen.
- `gamepad_test.tmxl`: die Totzonen beider Sticks; zwei Pads vereint,
  eine Pad-Nummer außerhalb des Bereichs, ein Pad, das geht, die Trigger
  nach ihrem Weg und nach ihrem Bit, der Hat ausgelassen; der linke
  Stick als Steuerkreuz mit seiner Hysterese und der führenden Achse;
  die Wiederholung, ihr Anhalten nach einem Wechsel des Bildschirms und
  ein neuer Druck danach; die Eingabe eines Laufs und der Schub vom
  rechten Stick; die Initialen mit jedem Knopf; die Hilfe nicht breiter
  als die der Tastatur.
- `scripts/live-test.ps1`: installiert mit der Verknüpfung von tam und
  ihrem Bild, gestartet aus dem Shell-Fenster eines Wegwerf-Nutzers, auf
  Low-Poly geschaltet, ein Lauf mit Feuern, Drehen und Schub, die Pause,
  zurück zum Titel und hinaus, das Log in seiner Folge, die Bildrate
  ausgegeben, die Lücke beim Ton unter 60 ms.
