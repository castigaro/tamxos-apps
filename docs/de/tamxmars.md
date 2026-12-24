# TamX Mars

Vor dir liegt eine unbekannte Welt, die kein Mensch vor dir betreten
hat. Du bist in einem weiten Becken auf dem Mars gelandet, mit einer
kleinen Basis, einem Labor, einem Kaffee, der noch warm ist, und einem
Rover, der gern einen Namen hätte. Was da draußen liegt, kann dir
niemand sagen. Du musst schon selbst nachsehen.

TamX Mars ist ein ruhiges 3D-Spiel für TamXOs: Zu Fuß und mit dem Rover
erkundest du das Land, sammelst, was dir begegnet, findest im Labor
heraus, was sich daraus machen lässt, und baust eine Station aus dem,
was der Mars hergibt. Nichts jagt dich, nichts geht verloren, und keine
falsche Entscheidung lauert. Ein Tag dauert etwa so lange wie eine Tasse
Kaffee und noch ein bisschen. Jede Welt wächst aus einer Zahl, deine
gehört also nur dir. Entscheidungen:
[ADR 0006](../decisions/0006-tamx-mars.md). Englisch:
[tamxmars.md](../tamxmars.md).

## Installieren

Das Spiel braucht TamXOs 1.30.0 oder neuer; `version` in einer Shell
nennt das laufende. Sonst braucht es nichts, kein Netz und keine
Grafikkarte.

1. Den Ordner `tamxmars` holen: aus `tamxmars.zip` des Release
   `tamxmars-latest` dieses Repositorys, das immer die neueste Version
   enthält, oder als `programs/tamxmars` eines Checkouts.
2. Ihn auf dem TamXOs nach `/programs/` kopieren, als Admin, denn nur
   Admins dürfen dort etwas anlegen. Ohne Netz das ZIP auf einen
   USB-Stick mit FAT32 oder exFAT entpacken, den Stick einstecken und
   einhängen (`mount` zeigt die Partitionen und fragt, welche), dann
   kopieren:

   ```
   mount
   cp -r /mnt/<Stick>/tamxmars /programs/
   ```

   Über das Netz, nach `access ssh on` und mit Passwort oder Schlüssel:

   ```
   scp -O -r tamxmars <Admin>@<Adresse>:/programs/
   ```

3. Es mit seinem eigenen Bild auf den Desktop legen: mit der rechten
   Taste auf eine freie Stelle klicken und `new shortcut...` wählen, oder
   in einer Shell:

   ```
   shortcut add "TamX Mars" start /programs/tamxmars
   shortcut icon "TamX Mars" /programs/tamxmars/icon.ppm
   ```

**Starte es mit dieser Verknüpfung.** Sie startet das Spiel jedes Mal in
deinem Home, und dort findet es deine Welten wieder. `start
/programs/tamxmars` in einer Shell geht auch, dann legt das Spiel seine
Welten aber in den Ordner, in dem die Shell gerade steht: Aus einem
anderen Ordner gestartet, zeigt es leere Plätze, obwohl nichts verloren
ist.

Eine neuere Version wird genauso über die alte installiert; die Welten
bleiben im Home.

### Wo die Welten liegen

| Datei | Enthält |
| --- | --- |
| `tamxmars-1.save`, `tamxmars-2.save`, `tamxmars-3.save` | die drei Welten |
| `tamxmars.cfg` | die Sprache, den Anzug, die Lautstärken und die Maus |

Sie liegen in dem Ordner, in dem das Spiel gestartet wurde, mit der
Verknüpfung also in deinem Home; die Seite WELTEN nennt diesen Ordner in
ihrer letzten Zeile. Es sind kleine Dateien, die man einfach kopieren
kann, als Sicherung in einen anderen Ordner oder auf einen anderen
Rechner:

```
cp tamxmars-1.save /mnt/<Stick>/
```

## Spielen

Das Spiel spricht Deutsch und Englisch; beim ersten Start fragt es
danach, später ändert man es unter EINSTELLUNGEN. WEITER macht dort
weiter, wo du aufgehört hast, WELTEN zeigt die drei Plätze für Welten.
Vor dem ersten Morgen gibst du dem Rover einen Namen und suchst die Farbe
deines Anzugs aus.

### Die ersten Tage

- **Geh hinaus.** Der Scanner schickt einen Puls los, und was herumliegt,
  antwortet mit einem Licht. Geh hin und nimm es mit.
- **Der Rover** steht neben der Basis. Er ist schneller als du, trägt,
  was du findest, und kommt, wenn du ihn rufst. Um Felsen und Hänge
  findet er selbst herum, und wo er feststeckt, zieht er sich frei.
- **Das Labor** liegt neben der Kuppel. Unter der LINSE schiebst du die
  hellen Linien eines Fundes auf die blassen und erfährst, was es ist. Im
  OFEN wird aus zwei Stoffen und der richtigen Hitze ein Werkstoff; was
  schiefgeht, lässt einen Hinweis da. Das Buch der WERKSTOFFE, die Teile
  für den ROVER und das REGAL für alles, was einfach nur schön ist, sind
  die anderen Seiten.
- **Am Brett** neben der Tür hängen jeden Morgen neue Aufträge. Nimm, was
  dir gefällt; niemand zählt mit.
- **Die kleinen Fähnchen** rund um die Basis zeigen, wo die neuen Häuser
  hinkommen. Jedes braucht Wand, Dach und Boden, und woraus, bestimmst
  du. Jedes Haus mag etwas anderes, und jedes, das steht, hilft ein
  wenig.
- **Am Abend** schläfst du an der Tür der Kuppel bis zum nächsten Morgen.
  Und wer an einem anderen Tag wiederkommt, findet manchmal, dass in der
  Nacht etwas geschehen ist.

Das Land jenseits der Ebene ist weit, und jede Gegend wünscht sich etwas
vom Rover, bevor sie dich leicht hineinlässt. Was dort wartet, steht hier
nicht.

### Tasten und Knöpfe

| Taste oder Knopf | Macht |
| --- | --- |
| `W` `A` `S` `D` oder die Pfeiltasten | gehen und den Rover fahren |
| Maus | umsehen; ein Klick fängt die Maus ein |
| Umschalt | laufen |
| Leertaste | springen, und den Rover bremsen |
| `E` | nehmen, öffnen, bauen, in den Rover ein- und aussteigen, an der Tür der Kuppel schlafen |
| `F` | schickt den Puls des Scanners los |
| `R` | ruft den Rover |
| `M` | öffnet die Karte |
| Tab | öffnet das Notizbuch mit der Karte, den Aufträgen, den Funden und dem, was dir aufgefallen ist |
| `T` gedrückt halten | lässt die Stunden vergehen |
| Esc | das Menü mit Speichern, der Musik, den Einstellungen und der Steuerung; schließt eine Seite |
| F11 | ganzer Bildschirm an und aus |

Auf den Seiten wählen die Pfeile und Enter drückt, Tab blättert zur
nächsten Seite, und die Maus kann das alles auch. Die Zeile unten im Bild
sagt immer, was `E` dort tut, wo du gerade stehst.

Auf dem Handy, im Web-Desktop, spielen die Finger. Der erste Tipp legt
das Spiel auf den ganzen Bildschirm. Links ziehen heißt gehen, weiter
ziehen laufen, rechts ziehen umsehen; die runden Knöpfe nehmen und
benutzen, springen, scannen und rufen den Rover, und im Buch oben stecken
die Karte und die Notizen. Auf den Seiten wählt ein Tipp. Es spielt sich
hochkant und quer.

### Gamepad

Ein Gamepad, das mit TamXOs verbunden ist, spielt ebenfalls, neben
Tastatur, Maus und Fingern, solange das Fenster des Spiels vorne liegt.
Die Knöpfe heißen wie auf einem PlayStation-Controller; auf anderen Pads
ist Kreuz der untere der vier Knöpfe rechts, Kreis der rechte, Quadrat
der linke und Dreieck der obere.

| Knopf | Macht |
| --- | --- |
| linker Stick oder Steuerkreuz | gehen und den Rover fahren; je weiter der Stick, desto schneller |
| rechter Stick | umsehen; MAUS in den Einstellungen bestimmt das Tempo |
| R2, L2 | vorwärts und rückwärts, so weit gedrückt: das Gaspedal des Rovers |
| R1 gedrückt halten, oder den linken Stick drücken | laufen; nach dem Drücken, bis der Stick ruht |
| Kreis | springen, und den Rover bremsen |
| Kreuz | was `E` tut: nehmen, öffnen, bauen, ein- und aussteigen, schlafen |
| Quadrat | schickt den Puls des Scanners los |
| Dreieck | ruft den Rover |
| Touchpad drücken | öffnet die Karte |
| Share | öffnet das Notizbuch |
| L1 gedrückt halten | lässt die Stunden vergehen |
| Options | das Menü, und schließt es wieder |

Auf den Seiten wählen das Steuerkreuz und der linke Stick und machen
weiter, solange sie gehalten werden, Kreuz drückt, Kreis und Options gehen
zurück, L1 und R1 blättern durch die Reiter von Labor und Notizbuch, und
Share schließt das Notizbuch. Auf der Seite für den Namen wählt das
Steuerkreuz einen der angebotenen Namen, und Kreuz beginnt; einen eigenen
Namen tippst du auf der Tastatur. Sobald das Pad benutzt wurde, nennt die
Seite der Steuerung seine Knöpfe. Ein Knopf, der gehalten wird, während
eine Seite auf- oder zugeht, zählt erst wieder, nachdem er losgelassen
wurde.

### Ein Tag

Ein Tag dauert etwa 18 Minuten, von der Dämmerung bis in den späten
Abend, mit dem blauen Sonnenuntergang, den nur der Mars hat. Die kleine
Batterie oben links zeigt deine Energie; ein gewöhnlicher Tag braucht
weniger, als du hast, nahe der Basis kommt sie von allein zurück, und
wenn sie ausgeht, bringt dich der Rover mit allem, was du trägst, nach
Hause. Jeder Tag hat sein Wetter, und jedes Wetter ist für etwas gut, auch
das, bei dem man drinnen bleibt.

### Speichern

Das Spiel speichert von selbst: nach jeder Nacht, wenn du gehst, und
dazwischen alle drei Minuten. SPEICHERN im Menü tut es sofort, auch
mitten auf der Fahrt. Eine Welt wird erst neben die alte geschrieben und
nimmt dann ihren Platz ein; fällt der Strom aus, bleibt die alte. Eine
beschädigte Datei wird nie geöffnet und nie ungefragt überschrieben;
LÖSCHEN macht Platz.

### Das Log

Alle fünf Sekunden schreibt das Spiel seine Bildrate ins Log,
`tamxmars: fps …` in `log <id>`, mit den Millisekunden, die ein Bild in
den Ticks, der Szene, dem Zeichnen und dem Anzeigen verbringt, dem
längsten Bild und der längsten Lücke beim Füttern des Tons. Ist der
Rechner zu langsam, wird das Bild für eine Weile gröber, und wieder
feiner, sobald Zeit ist.

### Startwörter

| Start | Macht |
| --- | --- |
| `start /programs/tamxmars seed <n>` | besucht die Welt, die aus der Zahl n wächst, ohne die gespeicherten anzurühren |
| `start /programs/tamxmars blind` | öffnet kein Fenster: Ein einfacher Spieler verbringt drei Tage in Welt 1, mit einer Zeile im Log für jeden und am Ende einer Summe, die auf jedem Rechner gleich ist |
| `start /programs/tamxmars bench` | öffnet kein Fenster und misst das Bild ins Log; mit einer Zahl dahinter auch die ferneren Orte |

## Wie es gebaut ist

### Dateien

| Datei | Enthält |
| --- | --- |
| `world.tmxl` | das Land aus einer Zahl: die Gegenden, die Höhen, die Farben, die Felsen, den Platz der Basis und die Liste der Zufallsströme |
| `ways.tmxl` | wohin der Rover von der Basis aus kommt und wieder zurück, damit nichts unerreichbar liegt |
| `walk.tmxl` | Gehen, Laufen, Springen, den Rover mit seinen Rädern, wie er auf Ruf kommt und sich befreit, und die Kamera |
| `goods.tmxl`, `day.tmxl`, `jobs.tmxl`, `station.tmxl` | die Funde und das Labor, den Tag mit Wetter und Energie, das Brett, die Häuser |
| `stay.tmxl`, `play.tmxl` | alles, was ein Spieler ändert, als eine Tabelle von Wörtern, und die Regeln zusammengefügt |
| `sights.tmxl`, `caves.tmxl`, `traces.tmxl`, `feast.tmxl` | was später in einem Aufenthalt kommt; wer sich überraschen lassen will, liest sie zuletzt |
| `raster.tmxl` | Dreiecke mit Tiefenpuffer, in Streifen auf allen Kernen, weiche Lichter und Staub |
| `shapes.tmxl`, `things.tmxl`, `houses.tmxl`, `regions.tmxl`, `deep.tmxl`, `signs.tmxl` | die Figur, den Rover, die Basis, die Funde, die Häuser und was im Land steht |
| `render.tmxl` | das Licht jeder Stunde, den Himmel, das Land in Ringen, die Lampen, ein ganzes Bild |
| `text.tmxl` | jeden Text, Englisch und Deutsch nebeneinander unter einem Schlüssel |
| `layout.tmxl`, `fields.tmxl`, `pages.tmxl`, `menus.tmxl`, `lab.tmxl`, `screens.tmxl` | die Plätze in jedem Fenster, die Felder, die Tasten, Zeiger und Finger drücken, die Seiten und die Anzeige |
| `touch.tmxl`, `pad.tmxl`, `act.tmxl` | Finger über dem Land, die Knöpfe und Sticks des Gamepads, und was ein gedrücktes Feld tut |
| `sound.tmxl` | die im Code gemachten Klänge und die fünf ruhigen Stücke für den FM-Synthesizer |
| `save.tmxl` | die gespeicherte Welt und die Einstellungen |
| `bot.tmxl` | den einfachen Spieler von `blind` und der Tests |
| `main.tmxl` | das Fenster, Tasten, Maus, Finger, Gamepads, Dateien, die Pumpe des Tons, die Startwörter |
| `*_test.tmxl` | die Host-Tests |
| `icon.ppm`, `app.txt` | das Bild für die Verknüpfung; Name, Version und das TamXOs, das es braucht |

Nur `main.tmxl` benutzt Dienste des Systems jenseits von Zeit und
Threads, deshalb laufen die Regeln, die Bilder und die Seiten auch auf
dem Entwicklungsrechner.

### Die Welt

- Eine Welt ist ein Becken von 2 × 2 km auf einem Gitter von 512 × 512
  Höhen, vier Meter auseinander. Berge schließen es ab, es gibt also
  keine Wand, gegen die man läuft.
- Jeder Teil einer Welt hat seinen eigenen Zufallsstrom (`mr_stream`):
  das Land, die Felsen, die Funde, das Wetter, die Nächte. Ein späterer
  Teil nimmt einen neuen Strom und ändert nichts, was schon da war.
- Die Welt ist eingefroren: Ab 1.0.0 ändern sich das Land, die Funde, die
  Plätze der Häuser und alles andere, was in einer Welt steht, für eine
  Zahl nie mehr, denn eine gespeicherte Welt enthält nur die Zahl und was
  in ihr getan wurde. Die Tests halten die Prüfsummen der Zahlen 1 bis 3
  fest, gleich auf x86 und AArch64.
- `ways.tmxl` sucht das Gitter von der Basis aus danach ab, wohin der
  Rover kommt und von wo er zurückfindet. Funde, Aufträge und Orte der
  Geschichte liegen nur dort.

### Bewegung

- Die Regeln laufen mit 60 Hz, gleich wie hoch die Bildrate ist. Die Figur
  steigt einen knappen halben Meter hoch, gleitet an dem entlang, was sie
  trifft, und fällt in der Schwerkraft des Mars.
- Der Rover steht auf sechs Rädern, jedes auf dem Boden unter sich. Wird
  er gerufen, fährt er von selbst zu dir, um alles herum, was im Weg ist,
  und setzt zurück, wo es nicht weitergeht; keilt ihn ein Spieler ein,
  zieht er sich nach ein paar Sekunden frei. `mars_test.tmxl` fährt
  Tausende zufällige Wege, damit er nirgends stecken bleibt.

### Zeichnen

- Das Bild macht allein der Prozessor: etwa 3000 bis 6000 Dreiecke je
  Bild, höchstens 13000, mit Tiefenpuffer. `mr_raster_all` sortiert sie
  in Streifen von Zeilen für Threads auf allen Kernen. Der Titel probiert
  eine Mannschaft, die zwischen den Bildern bleibt, gegen Threads, die für
  jedes Bild neu starten, und behält die schnellere Art.
- Das Land wird in Ringen von Feldern gezeichnet, die mit der Entfernung
  wachsen, nur die Reihen vor der Kamera, und verliert sich im Dunst.
- Das Licht folgt der Stunde: ein tiefer orangefarbener Morgen, ein
  blasser Mittag, der blaue Sonnenuntergang und die Nacht mit Lampen als
  echten Lichtern, die den Boden erreichen.
- Dauern Bilder zu lange, sinkt die innere Auflösung um Viertel und kommt
  später zurück (`mr_judge`).
- Alles auf dem Bildschirm steht in der 8 × 8-Schrift des Systems, in
  ganzen Vielfachen, damit es auch auf dem Handy lesbar bleibt.

### Der Aufenthalt

- Alles, was ein Spieler ändert, liegt in einer Tabelle von
  64-Bit-Wörtern (`mr_g`), in der Reihenfolge, in der sie gespeichert
  wird. `mr_g_sound` kennt die Grenzen jedes Worts, eine Datei mit
  unmöglichen Zahlen wird also abgelehnt.
- Zwei Stoffe und eine Hitze ergeben einen Werkstoff. Welche Paare passen,
  ist in jeder Welt gleich; die Hitze und der Farbton werden für jede neu
  gezogen.
- Die Tage entstehen aus der Zahl der Welt und dem Tag, die Ereignisse der
  Nacht aus dem Datum: Wer morgen wiederkommt, trifft eines, wer
  weiterspielt, nicht, und niemand verpasst etwas, weil er wegbleibt.
- Keine Wahl ist falsch und keine wird bestraft; manche merkt sich das
  Spiel.

### Klang

- Die Schritte, das Summen des Rovers und seine kleine Stimme, die Böen,
  das Labor und alles andere entstehen beim Start im Code. Nichts klingt
  ohne Ende, außer dem Summen, solange der Rover fährt.
- Fünf ruhige Stücke für `lib/audio/opl.tmxl` gehören zum Tag, zur
  Dämmerung, zur Nacht und zu Orten. Jedes spielt einmal und lässt eine
  lange Stille zurück. Keines hat Schlagzeug, Becken oder Arpeggios.

### Gespeicherte Welten

Eine Datei beginnt mit acht Buchstaben, dem Format, ihrer Länge und einer
Prüfsumme, danach kommen die Plätze der Figur und des Rovers und die
Tabelle des Aufenthalts als Wörter von 64 Bit. `save.tmxl` liest die
Formate aller älteren Versionen; die Datei einer neueren Version bleibt
unberührt und wird so angezeigt. Gespeichert wird über `sys_save`, das
erst eine neue Datei schreibt und sie dann an die Stelle der alten setzt.

### Tests

`scripts/test.ps1` führt die Host-Tests aus: `mars_test.tmxl` das Land,
die Bewegung, die Bilder, die Dateien und den Ton, `rules_test.tmxl` die
Regeln und die Texte in beiden Sprachen, `pages_test.tmxl` jede Seite in
den Fenstern von Handys und PCs, dass kein Text abgeschnitten ist und dass
Tasten, Zeiger und Finger jedes Feld erreichen, `stay_test.tmxl` 200 ganze
Aufenthalte, die der Bot vom ersten Tag bis zum letzten Haus spielt, und
`caves_test.tmxl` und `feast_test.tmxl`, was später kommt,
`pad_test.tmxl` das Gamepad von der toten Zone bis zu jeder Seite allein
mit dem Pad. Zehntausend beschädigte Dateien müssen abgelehnt werden. `scripts/live-test.ps1` spielt
die ersten Schritte auf `tamxos-next`: Sprache, Name, Gehen, den Rover,
einen Fund, eine Nacht, Speichern und Weitermachen, und vergleicht die
Summe von `blind` mit der des Entwicklungsrechners.
