# TamX Puck

Air hockey for TamXOs 1.4.0 and later, in a floating arena of its own
sci-fi world: a table that hovers in space and six opponents from
other worlds, each with its own sky, music, table and special move.
Decision: [ADR 0004](decisions/0004-tamx-puck.md). German:
[de/tamxpuck.md](de/tamxpuck.md).

## Installing

The game needs TamXOs 1.4.0 or later; `version` in a shell names the
running one. It needs nothing else.

1. Get the folder `tamxpuck`: from `tamxpuck.zip` of the release
   `tamxpuck-latest` of this repository, which always carries the
   newest version, or as `programs/tamxpuck` of a checkout.
2. Copy it to `/programs/` on the TamXOs, as an admin, since only admins
   may create entries there. Without a network, unzip it onto a FAT32 or
   exFAT USB stick, plug the stick in and mount it (`mount` lists the
   partitions and asks which one), then copy it:

   ```
   mount
   cp -r /mnt/<stick>/tamxpuck /programs/
   ```

   Over the network, after `access ssh on` and with a password or key:

   ```
   scp -O -r tamxpuck <admin>@<address>:/programs/
   ```

3. It starts with `start /programs/tamxpuck`. To put it on the desktop
   with its own picture, press the right button on free space and
   choose `new shortcut...`, or type in a shell:

   ```
   shortcut add "TamX Puck" start /programs/tamxpuck
   shortcut icon "TamX Puck" /programs/tamxpuck/icon.ppm
   ```

A newer version is installed the same way over the old one; the
progress stays in the home.

## Playing

The table stands between you and your opponent; you look over your own
end towards theirs, where they float behind the far rail. Each side
guards a goal in its end rail and may move its paddle only in its own
half. A puck that slides into a goal scores; the first to 7 goals wins
the match. A match begins with a countdown of 3, 2 and 1, a beep for
each, and GO. After a goal the side that conceded serves: the puck lies
still in its half and the paddles go home.

Three opponents are free from the start. Beat all three and the other
three arrive. Beat all six and you are the champion of the arena.

| Opponent | From | Plays | Table in the arena | Special move |
| --- | --- | --- | --- | --- |
| Glimm | a jelly of light from a gas giant | slowly, with soft shots | plain | DECOY: a second puck mirrors the real one for 3 s |
| Brakk | a stone miner from the belt | hard and straight, but late | two stones on the middle line | ROCK: a rock lies in your half for 6 s |
| Vessa | a pilot from a desert moon | fast, off the rails | lively rails that lose no speed | TURBO SHOT: for 3 s she strikes twice as hard and the puck may run faster |
| Ix & Ox | two small ones with one paddle | either way, by chance | a post in the middle | TWO PADDLES: a second paddle keeps their goal for 6 s |
| Ombra | a shadow of a dark nebula | quick, with a feint first | a narrow middle | INTO THE DARK: the puck is unseen in the middle third for 4 s |
| Solenne | the master of the arena | strong in everything | a bumper that wanders across the middle | SHRINK: your paddle is smaller for 6 s; next time GRAVITY: a well before your goal pulls the puck for 5 s |

| Key or button | Does |
| --- | --- |
| mouse | moves your paddle; a quick move hits the puck hard |
| arrow keys, `W` `A` `S` `D` | move the paddle too |
| click | takes the mouse again after a pause |
| Esc | pauses with the menu; the mouse is free again |
| `M` | silences the music in the menus, or gives its volume back |
| F11 | full screen on and off |

### Arena and classic

The title's MODE chooses between the arena, the default, and the
classic game of paddles, puck and goals alone; the choice is kept with
the progress. In the arena each opponent plays on its own table and
saves up for its special move: the thin bar under the score fills in 14
seconds, faster when you score, blinks for a moment and the opponent's
banner names the move before it comes. Things also appear on the table,
one at a time for eight seconds, a coloured token with its sign. A puck
that runs into one gives it to the side whose paddle touched it last:

| Thing | Sign | Gives |
| --- | --- | --- |
| BIG PADDLE | B | a paddle 40 % larger for 8 s |
| EXTRA PUCK | + | a second puck off the token; its goal counts, the play goes on |
| GRAVITY WELL | G | a well in the other half that pulls the pucks for 6 s |
| PORTAL | P | for 8 s a puck entering the token's place comes out in the other half |
| GOAL BAR | # | a bar that closes your own goal for 6 s |

On a phone, in the web desktop, a finger plays. The first tap puts the
game on the whole screen and does nothing else. During a match the
paddle follows the finger to the point of the table under it, kept in
your half; II at the top right pauses. In the menus and the list a tap
chooses. On a tall screen the camera looks down more steeply, so the
table fills it.

The title shows two opponents playing each other behind the menu:
PLAY, MODE, MUSIC, EFFECTS, JUKEBOX and QUIT. PLAY opens the list of opponents;
the arrows or `W` and `S`, Enter or a click choose, Esc goes back.
MUSIC and EFFECTS are volumes of ten steps: left and right or `A` and
`D` turn them down and up, Enter up, and a click or a tap left of the
middle down and right of it up; the effects sound at their new volume
as they change. JUKEBOX chooses the music among five pieces,
IX & OX, SYNTHWAVE, CHIPTUNE, AMBIENT and FUNK: right, Enter or a click right
of the middle goes to the next, left to the one before; the piece
chosen plays on in every match. Beaten opponents are marked; the progress, with the
mode and the volumes, is kept in `tamxpuck.save` in the working
directory, your home when the icon starts the game. The pause has
RESUME, MUSIC, EFFECTS and GIVE UP, which leaves the match without a
result. Every five seconds the game logs
its frame rate, `tamxpuck: fps …` in `log <id>`, with the milliseconds a
frame spends in the ticks, the drawing and the flush, and the longest
gap in feeding the sound. `start /programs/tamxpuck blind` opens no
window and plays Glimm against Brakk from a fixed seed, its result in
the log (`tamxpuck: headless …`), as it does where it gets no window.

## How it is built

### Files

| File | Holds |
| --- | --- |
| `table.tmxl` | the table: pucks, paddles, rails, goals, bumpers, portals, the well, bars, score, serves, the 120 Hz tick; no services |
| `ai.tmxl` | the opponents at play: choosing a puck, looking, guessing, defending, striking, keeping the goal; no services |
| `arena.tmxl` | the arena: the opponents' tables, their special moves, the things on the table, a match in the arena; no services |
| `cast.tmxl` | the six opponents: names, colours, play, skies, figures, which are free, the progress as text, a match of two opponents |
| `raster.tmxl` | the triangles: cut, projected, keyed by layer and depth, sorted and filled in stripes on every core |
| `render.tmxl` | the camera and its reverse, the lights, boxes, spheres and tubes, the sky, the table, the figures, glowing lines, glow and texts |
| `touch.tmxl` | a finger on the paddle and the pause button |
| `layout.tmxl` | the places of the menus, the list, the score and the pause button for any window |
| `sound.tmxl` | the table's sounds and the effects made in code, the five FM pieces and the volumes |
| `main.tmxl` | the window, raw keys and mouse, fingers, states and screens, the progress file |
| `puck_test.tmxl` | the host test |
| `icon.ppm` | the game's picture for its shortcut, 30 × 30 |
| `app.txt` | name, version and the TamXOs it needs |

### The table

- The table is 100 × 200 units, x across and z along, the player's goal
  at z = -100. A goal is 36 wide, the puck's radius 4, a paddle's 6.5.
- One tick is 1/120 s (`pk_table_step`). Each paddle moves towards its
  target at its top speed; the puck then moves in substeps no longer
  than half its radius, with the paddles moved along, so neither a rail
  nor a paddle lets it through even at its top speed of 330.
- A rail gives back nine tenths of the speed. A paddle counts as heavy:
  the puck bounces off its motion (`pk_paddle_hit`), so a paddle that
  moves into the puck sends it off up to twice as fast. The air takes
  12 % of the speed a second. A puck that hardly moves for six seconds
  goes back to a serve.
- In the arena up to two extra pucks play beside the first; a goal of an
  extra puck counts but only takes it off the table. Bumpers and rocks
  are circles the puck bounces off with 95 % of its speed and the
  paddles slide around. A portal moves a puck from its mouth A to just
  beyond B, moving on as before, and then leaves it alone for 0.4 s. A
  well pulls every puck with a force falling off with the square of
  the distance. A bar turns its goal into rail.
- `pk_rand` is xorshift64* over one seed, so a match from the same seed
  and input runs the same way; `pk_sim_match` plays two opponents
  against each other, as the game does without a window.

### The opponents

- An opponent looks at the puck only every `react` seconds
  (`pk_ai_look`). A puck coming at its goal is met on its line, where
  `pk_fold` says the puck will cross it with the rails' bounces folded
  in, off by a random error. A slow puck in its half is struck: it goes
  behind the puck on the line towards its aim and pushes through it at
  its strike speed. It aims straight at the goal or at the goal's
  mirror beyond a rail, so that the shot banks in; Ombra first feints to
  the side.
- With more than one puck an opponent watches the one coming at its
  goal that is nearest to it. Ix & Ox's second paddle only slides
  across the goal's mouth with that puck (`pk_ai_keeper`).
- Speed, strike speed, the time between looks, the error, how far
  forward it meets the puck and how often a look goes badly wrong rise
  from Glimm to Solenne. In matches of the game against itself each
  opponent beats the one before it most of the time.

### Drawing

- `render.tmxl` draws only into the pixels it is given (`pk_frame`), so
  the host test draws into a buffer of its own. The camera hangs low
  behind the player's end on a wide window and high above it on a tall
  one; `pk_frame` fits the table and the figure into the window.
  `pk_unproject` turns a point of the screen back into a point of the
  table, for fingers.
- Every face is lit by a sun, a fill light, a light from the eye and a
  rim, plus its own glow. Triangles carry a key of layer and depth: the
  sky first, then the figure, the table, the things on it and last the
  near rail; within a layer far to near. `pk_raster_all` sorts them and
  fills the frame in stripes with `par_for`.
- The sky's planets, ring, moon and rocks stand at fixed shares of the
  window, so they show whatever the camera's angle. The figures are ten
  parts each – spheres, boxes, tubes, cones – that sway, follow the puck
  and cheer or sulk after a goal.
- The puck's trail and glow, the texts in the kernel's 8 × 8 font and
  the dimmed panels are added on top.

### Sound

- The table sounds as a real air hockey table does, with every touch
  heard: the puck gives a short bright tock at a paddle, gone within
  30 ms so that it is one tone, and a lower one at a rail or a bumper, louder the harder the touch and from its side, and
  rattles when it drops into a goal. A fast paddle is quicker than the
  puck it strikes and touches it again within milliseconds; those
  touches stay silent for 150 ms, so a strike sounds once
  (`pk_hit_due`). The tocks are three damped
  tones over a short burst of noise (`pk_clack`).
- A goal also sounds its signal, two bright tones as on an arcade
  table, lower for a goal against; the countdown beeps for 3, 2 and 1
  and higher for GO.
- Every opponent has its own four sounds besides its looks: for its
  goal, for a goal against it, for its win and for its loss. Glimm
  bubbles like glass, Brakk thuds and grumbles like rock, Vessa roars
  and stalls like an engine, Ix & Ox chirp as two, Ombra murmurs darkly
  and Solenne sounds a horn. The sounds for goals start 0.4 s after the
  goal's signal, so that they do not cover it (`pk_fx_voices`).
- One of five pieces plays in the menus and in every match: Ix & Ox's
  playful one, and four named after their styles, SYNTHWAVE, CHIPTUNE,
  AMBIENT and FUNK; the title's JUKEBOX chooses it, and the choice holds
  until the game ends.
- The pieces share one sequencer (`pk_mus_tick`) for
  `lib/audio/opl.tmxl`: eight chords, pads that hold and glide from
  chord to chord or strike short chords on the off-beats, a bass in the
  piece's rhythm, the lead from the fifth bar, and in some a short dull
  kick. None has a snare, a rim, hats or an arpeggio.
- The synthesizer starts a note's wave anew, which clicks on a channel
  that still sounds; so a held pad only changes pitch, and each new bass
  and lead note starts on the next of their channels, two for the bass
  and four for the lead.
- Short effects mark the rest: a chord when three opponents are set
  free, a pop and a quick rise for a thing that appears and is taken, two low
  beeps before a special move, a whoosh for a portal and a blip in the
  menus.
- The music runs by the frames it made, so its tempo holds at any frame
  rate. Its volume scales the synthesizer and its kick, the effects'
  volume every effect.
- The sound goes where the session is shown (`sys_place`), the machine's
  speakers or the viewers' browser.

### Tests

`puck_test.tmxl` checks the sine and the fold, a rail bounce, a
paddle's strike, that nothing passes a paddle or a rail at top speed, a
goal and its serve, the end of a match, that Solenne keeps a fast shot
out and Brakk strikes a still puck, the freeing of opponents and the
progress text, a whole match twice from one seed, the screen and the
table back and forth on seven windows, a finger on the paddle and the
pause button, every arena drawn on a wide and a tall window, the five
pieces, the places on phones' and PCs' windows, the opponents' own
tables, every thing on the table, every special move and a whole match
in the arena twice from one seed.
Test 14 also lets the synthesizer run between the sixteenths and
checks that no sounding pad starts anew and no bass or lead note
starts on the channel of the one before; test 20 checks that a tock is
loud within 3 ms and gone after 70 ms, that a goal rattles several
times and that its signal rises, and that every opponent's sounds are
heard, those for goals after the signal, and differ from the others'. `scripts/live-test.ps1` installs the game on `tamxos-next`, starts it
on its screen, takes Glimm, hits the serve with QEMU's mouse, switches
waits for the countdown, the full screen, plays on until the arena's first thing appears,
pauses, gives up and quits, reads the log,
and starts it once more from SSH, where it plays its blind match.
