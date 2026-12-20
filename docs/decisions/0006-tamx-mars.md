# ADR 0006 – TamX Mars

Status: accepted (1.0.0)

The last part of this page, [Spoilers](#spoilers), gives away what comes
later in a stay. Everything before it can be read by whoever still wants
to play.

## Context

After two games of skill a third one was wanted that is calm: a researcher
explores Mars on foot and with a rover that helps, brings things to a
lab, learns from them and builds a station from what Mars has to offer.
It is science fiction and may be a little unreal. It is to be harmonious
and never aggressive, to invite one to come back regularly, to save its
worlds, and to go a little differently depending on chance and on what the
player decides. It is to be playable on a phone from the start.

## Decision

- **TamX Mars, a program on the disk** like the two games before it. It
  needs nothing in the kernel; the rules, the pictures and the pages are
  free of services, so that host tests play them. It takes the pieces of
  the older games it needs as copies, since each package stands alone.
- **3D from behind the figure**, low-poly with a depth buffer, drawn by
  the processor in stripes on every core. Whether a crew of threads that
  stays between the frames or fresh threads are quicker depends on the
  machine, so the title measures both and keeps the quicker.
- **A world from one number.** A basin of 2 × 2 km with six regions on a
  grid of 4 m. Every part has a stream of chance of its own, so that a
  later part of the game never shifts what an older world holds.
- **The world is frozen from 1.0.0 on.** A saved world holds the seed and
  what was done, not the land. So for a seed the land, the rocks, the
  finds, the modules' places and all that stands in the land never change
  again; `mars_test.tmxl` and `caves_test.tmxl` hold checksums of the
  seeds 1 to 3 that are the same on x86 and AArch64. New things get new
  streams and places that are still free.
- **Nothing is out of reach.** The rover's ways are searched from the base
  over the grid; finds, jobs and places lie only where it gets and comes
  back from, and the host test proves it with a search of its own in 200
  worlds.
- **One Mars day is one round** of about 18 minutes, and one event of the
  night waits for whoever comes back on another date. Staying away takes
  nothing.
- **No punishment.** Energy that runs out means a ride home with the whole
  cargo; a wrong pair in the oven gives a hint; no answer is wrong; the
  board is voluntary.
- **The stay is one table of words.** Everything a player changes lies in
  `mr_g` in the order it is saved. A new format appends words at the end
  and fills them for older files; formats are read for good. A file is
  taken only with the right checksum and with every word inside its
  bounds. `sys_save` replaces a file only once the new one is whole.
- **Texts are keys** with English and German side by side in `text.tmxl`;
  a name is set into a text in label form, so that nothing has to be bent.
  A test lays every text out in every window.
- **One way for keys, pointer and fingers.** A page lays itself out by one
  procedure that also draws it and notes its fields; whatever presses, it
  presses a field.
- **Sound from code**, five quiet pieces with long silence between them,
  no drums, no hats, no arpeggios, and no noise that lasts.
- **A bot plays the game.** The same procedures let a simple player finish
  200 stays in the host test, which keeps the pace of days within bounds;
  the word `blind` plays three days on any machine to the same sum.
- **Quality follows the machine:** the inner resolution goes down when
  frames take too long, and comes back.

## Consequences

- The game needs TamXOs 1.28.0, for the language: `match`, compound
  assignment, small signed integers.
- The host tests take about two and a half minutes, most of it for 200
  whole stays.
- The generator can never be improved for existing worlds. A better land
  would need a second generator beside the first, chosen by a word in the
  saved world.
- Saves lie in the folder the game was started in, as with the other
  programs; the desktop shortcut starts it in the home, and the page of the
  worlds names the folder.
- Two more parts are planned. Their streams of chance are kept free in
  `world.tmxl`.

## Spoilers

What follows tells how the stay goes on and ends.

- **Three caves** open in hollows of the field of lava, on foot, with the
  rover's headlights. Each is a room of its own outside the map's frame: a
  path of circles gives floor, walls and roof, and `mr_ground`,
  `mr_support` and `mr_push_out` ask it while one is below. Each keeps one
  quiet wonder for whoever stands still. The daylight, the rope with `R`
  and tiredness lead out, and a world can be saved inside.
- **Traces of the others.** From the third day on some mornings show a
  sign; one place answers a stone that was laid down; a tone or a light
  comes from far off. Nothing is explained and nobody is seen. The three
  hidden values – curiosity, care and the joy of building – tint which
  signs come. They only grow, and no answer is wrong.
- **The feast.** When all ten houses stand, a table waits before the dome.
  Its light and words follow the value that leads, or a fourth version when
  none does. It ends nothing: from the next day on the board holds a small
  wish each day.
- **Streams of chance.** Taken: 1 to 6 the land, 7 and 8 finds and
  keepsakes, 9 the weather, 10 to 12 the oven's book and the lens, 13 to 15
  the board, the story and the events, 16 the tower, 17 the nights, 18 the
  sights, 19 the caves, 20 the traces, 21 the wishes, 100 and 101 the
  figure and the bot, 900 to 999 the tests. Kept free: 30 to 39 for the
  others (30 places, 31 words, 32 manners, 33 gifts, 34 guests), 40 to 49
  for the tales and the rover (40 places, 41 answers, 42 hints, 43 its
  ways, 44 its stones).
- **What the next parts find prepared.** `mr_lean()` names the value that
  leads, the word `MR_G_STONES` the pattern at the place of the stones,
  those from `MR_G_SIGN` on what was seen and heard, and the guest house
  stands with two cups.
