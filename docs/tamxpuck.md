# TamX Puck

Air hockey for TamXOs, in a floating arena of its own
sci-fi world: a table that hovers in space and six opponents from
other worlds, each with its own sky, music, table and special move, or
a duel of two players over the network. Decisions: [ADR
0004](decisions/0004-tamx-puck.md), [ADR 0005](decisions/0005-tamx-puck-duel.md)
for the duel. German: [de/tamxpuck.md](de/tamxpuck.md).

## Installing

The game needs TamXOs 1.30.0 or later, which brought gamepads to
programs; `version` in a shell names the running one. It needs nothing
else; a gamepad is optional. For a duel both machines are in
the same network and reach each other on TCP port 7300; a TamXOs in
Docker is reached from outside only on the port its container forwards
to 7300.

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

A gamepad plays too, such as a DualShock 4 or a clone of it that
TamXOs has paired over Bluetooth, beside the mouse, the keys and the
fingers:

| Gamepad | In a match | Elsewhere |
| --- | --- | --- |
| left stick | moves your paddle, the faster the further it is tilted; about a fifth of its way around the middle does nothing | moves the choice of the menus and the list as the arrows do, again and again while held |
| d-pad | moves the paddle as the arrow keys do | as the left stick |
| Cross | – | chooses, as Enter |
| Circle | – | goes back, as Esc |
| Options | pauses; in a duel asks LEAVE DUEL? | resumes from the pause, and goes back from LEAVE DUEL? |
| Square | – | takes the last character of an address back |

Left and right turn MUSIC and EFFECTS, step the JUKEBOX and the duel's
STAGE, as the arrows do. Once a pad was used, the help at the bottom
and the hints name its buttons, until a key, a click or a finger comes
again. A pad acts only while the game's window is on top; up to four
pads move the same paddle. The log names a pad when its state comes,
`tamxpuck: pad <n>`, again whenever the window comes on top, and
`tamxpuck: pad gone <n>` when it went away.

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
PLAY, DUEL, MODE, MUSIC, EFFECTS, JUKEBOX and QUIT. PLAY opens the list of opponents;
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

### Duel

Two players meet over the network, each on a TamXOs of their own, or in
two windows of one machine. DUEL in the title opens the duel's menu:

| Entry | Does |
| --- | --- |
| HOST | waits for a rival on port 7300 and shows this machine's address |
| JOIN | asks for the host's address and joins it |
| MODE | the arena or the classic game, as in the title and kept with it |
| STAGE | whose sky and table the duel takes: left and right step through the free opponents |
| BACK | the title |

- **Host and guest.** The host plays the match on its table; the guest
  sends its paddle and shows the host's table turned round, so that
  each sees their own end in front. HOST shows `HOSTING ON <address>
  PORT 7300`; Esc, a pad's Circle or a click or tap on CANCEL goes
  back, as while joining. Once a guest joined, the host
  stops listening, and a third one is refused.
- **The address.** JOIN offers the last address joined, kept with the
  progress; the first key typed replaces it. Digits of either key row,
  the dot and Backspace edit it, Enter joins, Esc goes back; a keypad
  for fingers and the mouse has 0 to 9, the dot, `<` and OK. A pad
  moves a yellow cursor over the keypad, starting on OK, so that Cross
  joins the address offered at once; Cross presses the key under the
  cursor, Square takes a character back and Circle goes back. An
  address that is not four numbers from 0 to 255 blinks red.
- **The match.** The host's MODE and STAGE hold for both. Things lie on
  the table in the arena, but nobody makes a special move, no figure
  stands behind the table, and the score reads YOU against RIVAL, the
  rival's paddle in orange. The first to 7 goals wins.
- **No pause.** A duel cannot stop on one side: Esc, II or a pad's
  Options asks LEAVE DUEL? with LEAVE and BACK while the match runs on and the mouse is
  free; a window that loses the focus plays on.
- **Rematch.** After the match Enter, Cross or a tap asks for the next
  one, which begins once both asked; `WAITING FOR THE RIVAL` shows
  until then. Esc or Circle leaves.
- **The host's small advantage.** The host sees the table as it
  happens; the guest shows it a round trip and 33 ms later, so that the
  picture runs smoothly. The guest's own paddle follows its mouse at
  once. In a network of one house that is a few milliseconds.
- **The end.** A rival that leaves, a connection silent for two
  seconds, a host that does not answer within five seconds, another
  version of the game or a busy host end the duel with a message, then
  the duel's menu. A duel unlocks nothing and saves nothing but the
  address.

Start words begin a duel at once:

```
start /programs/tamxpuck duel host [port] [bot] [blind] [goals <n>]
start /programs/tamxpuck duel join <address> [port] [bot] [blind]
```

`bot` lets the game's own play move your paddle, Vessa's for a host and
Brakk's for a guest, so that one person can play against a machine;
`blind` opens no window, takes the bot, plays one match into the log
and ends three seconds later, so that its log can still be read, a blind
host's match after 180 seconds at the latest. `goals`
from 1 to 7 shortens a match, for tests. A duel writes these lines into
`log <id>`, besides the frame rate:

| Line | When |
| --- | --- |
| `tamxpuck: duel host <port> at <address>` | the host listens |
| `tamxpuck: duel guest from <address>` | a guest joined the host |
| `tamxpuck: duel join <address> <port>` | the guest connects |
| `tamxpuck: duel joined arena\|classic stage <k> goals <n>` | the host welcomed the guest |
| `tamxpuck: duel start` | a match begins |
| `tamxpuck: duel goal you\|rival <yours>:<rival's>` | a goal |
| `tamxpuck: duel over win\|lose\|draw <yours>:<rival's> ticks <n>` | the match ended |
| `tamxpuck: duel net rtt <ms> gap <ms> records <n>` | every five seconds: the guest's mean round trip, the longest gap between records and the records that came; the host's line has no round trip |
| `tamxpuck: duel bye`, `left`, `lost`, `protocol`, `no answer`, `refused …` | the duel ended: you left, the rival left, the connection was lost or broken, nobody answered, or the host, the port or the network refused |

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
| `net.tmxl` | the duel's protocol: the records, the host's state as a snapshot, the reader of the byte stream, the guest's view turned round; no services |
| `duel.tmxl` | the duel's session: the host's match, the guest's smooth view, handshake, rematch, deadlines, the address typed; no services |
| `touch.tmxl` | a finger on the paddle and the pause button |
| `gamepad.tmxl` | the gamepads: presses as edges, the stick's dead zone, the paddle's speed, the directions of the menus with their repeats, the keypad's cursor; no services |
| `layout.tmxl` | the places of the title, the menus, the list, the score, the pause button and the keypad for any window |
| `sound.tmxl` | the table's sounds and the effects made in code, the five FM pieces and the volumes |
| `main.tmxl` | the window, raw keys and mouse, fingers, gamepads, states and screens, the duel's sockets, the progress file |
| `puck_test.tmxl` | the host test |
| `pad_test.tmxl` | the host test of the gamepad |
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

### The duel

- The host plays the match on its table as against an opponent, with
  its own paddle from the mouse, the keys, a finger, a gamepad or its
  bot, and
  the guest's paddle moving towards the last target the guest sent,
  turned round (`pk_duel_host_tick`). Special moves are off
  (`pk_moves_on`); a duel's goals set `pk_to_win`.
- Every record has a header of eight bytes, `TP`, the version, its
  kind and a tick, and a fixed length; numbers are little-endian,
  places, speeds and radii thousandths in an `i32`. The host's STATE
  of 264 bytes holds the phase, the goals, the pucks, both paddles,
  the arena's thing, well, portal, big paddles, bars and bumpers, the
  events since the last STATE, the guest's time it answers and the
  table's time. The guest's INPUT of 24 bytes holds its target, its
  wish for a rematch and its time.
- `pk_net_next` takes whole records from the byte stream however TCP
  cuts and glues them; `pk_net_read_state` holds every value to its
  range, and a record that is not the protocol ends the duel.
- The guest keeps the three newest states. Its clock of the host's
  ticks follows their arrival smoothly; it shows the state four ticks
  behind that clock, between the two states around it, at most two
  ticks beyond the newest (`pk_duel_view`), turned round into the
  table's statics (`pk_snap_apply_guest`). Its own paddle moves on its
  own record at the same speed as the host's copy of it.
- Events come once with the STATE that carries them; the guest plays
  their sounds and logs their goals as they come, a few milliseconds
  before the picture shows them.
- The round trip is the guest's time in its INPUT, echoed by the
  host's next STATE.

### The gamepad

- The game asks for the pads with `sys_pad` once its window is open.
  Every `EV_PAD` carries a pad's whole state, so `pk_gp_take` finds
  the buttons just pressed against the state before; a pad's first
  state, also when the window comes on top again, presses nothing, so
  a button still held from elsewhere does not act. `PAD_GONE` and a
  window that loses the focus let everything of a pad go.
- The left stick has a round dead zone of 22 % of its reach; the rest
  is scaled to reach 1 again, rising partly with the tilt and partly
  with its square, so that small tilts place the paddle finely
  (`pk_gp_stick`). Full tilt moves the paddle's target 250 units a
  second, the d-pad 140 as the arrow keys; `pk_gp_steer` adds that to
  the target after the mouse and the keys, so the table's limits and
  the paddle's own top speed hold as for them. The opponents, the
  title's match, a duel's bot and the blind runs never read the pads.
- In the menus the stick holds a direction from half its reach until
  it falls under three tenths, the d-pad before it; a direction acts
  once when it comes and repeats after 0.4 s every 0.12 s
  (`pk_gp_tick`). A direction held during a match stays muted until it
  is let go, so it does not run through the pause that opens.
- The actions become the presses of the arrows, Enter and Esc
  (`pk_key_press`), so a menu does with a pad what it does with the
  keys; Circle is silent during a match and Options acts only over one
  (`pk_gp_act`). On JOIN's keypad the directions move its cursor
  (`pk_gp_key_step`).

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
heard, those for goals after the signal, and differ from the others'.
Tests 21 to 28 check the duel: every record's length and header, a
STATE there and back within a thousandth, the reader with the records
cut at every byte and glued together and with a wrong mark, kind or
version; the host's state turned round for the guest; the guest's view
half way between two states, a serve's jump, the limit of its
prediction and its clock; a whole duel in memory, the host on the
table and the guest through its session alone, between them two pipes
three ticks long that deliver every fifth tick, which both end with the
same goals, the guest having seen each goal once and the guest's
paddle having moved on the host as it moved, twice the same; the
deadlines; the handshake, a refusal and the rematch; a minute of the
arena without special moves and the stages' tables; the title's seven
entries and the duel's menu on every window, the keypad, the address
and its line in the progress; and ten thousand random pieces thrown at
the reader. `scripts/live-test.ps1` installs the game on `tamxos-next`, starts it
on its screen, takes Glimm, hits the serve with QEMU's mouse, switches
waits for the countdown, the full screen, plays on until the arena's first thing appears,
pauses, gives up and quits, reads the log,
and starts it once more from SSH, where it plays its blind match. Then
two blind bots play a duel over the loop, the window joins a blind host
through DUEL, JOIN and the address typed and plays with QEMU's mouse,
and the window hosts with its bot while a blind guest joins; each side
must log the same match. With `-Peer <address>` it also copies the
game to another machine and plays a blind guest from `tamxos-next`
against a blind host there.

`pad_test.tmxl` checks the gamepad: the stick's dead zone, its
response from 0 to 1 also on the diagonal, the paddle's speed from the
sticks and d-pads of two pads and its target held at the edges of its
half, presses as edges with a pad's first state and `PAD_GONE`, the
stick's hysteresis as a direction, the repeats and their muting, what
Circle and Options do over a match, the keypad's cursor on both
keypads, the pad's help on every window, and a match of two opponents
that runs the same with a pad held.
