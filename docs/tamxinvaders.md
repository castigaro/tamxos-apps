# TamX Invaders

A game in space for TamXOs 1.30.0 and later. It shows what the system
can do: floating point, raw keys and mouse, gamepads, threads on every
core, the FM synthesizer and the mixer. Decision: [ADR 0002](decisions/0002-tamx-invaders.md).
German: [de/tamxinvaders.md](de/tamxinvaders.md).

## Installing

The game needs TamXOs 1.30.0 or later (1.4.0 for its version 1.4.2, 1.3.0 for 1.1.1, 1.1.0 for 1.1.0); `version` in a shell names the
running one. It needs nothing else; a gamepad is optional.

1. Get the folder `tamxinvaders`: from `tamxinvaders.zip` of the
   release `tamxinvaders-latest` of this repository, which always
   carries the newest version, or as `programs/tamxinvaders` of a
   checkout.
2. Copy it to `/programs/` on the TamXOs, as an admin, since only admins
   may create entries there. Without a network, unzip it onto a FAT32 or
   exFAT USB stick, plug the stick in and mount it (`mount` lists the
   partitions and asks which one), then copy it:

   ```
   mount
   cp -r /mnt/<stick>/tamxinvaders /programs/
   ```

   Over the network, after `access ssh on` and with a password or key:

   ```
   scp -O -r tamxinvaders <admin>@<address>:/programs/
   ```

3. It starts with `start /programs/tamxinvaders`. To put it on the
   desktop with its own picture, press the right button on free space
   and choose `new shortcut...`, or type in a shell:

   ```
   shortcut add "TamX Invaders" start /programs/tamxinvaders
   shortcut icon "TamX Invaders" /programs/tamxinvaders/icon.ppm
   ```

A newer version is installed the same way over the old one; the best
runs stay in the home.

## Playing

You fly freely through a space without walls – what leaves it on one
side comes back on the other – and shoot the rocks that drift through
it. A hit splits a rock into two smaller ones, from big to middle to
small; a small one is gone. Little alien saucers come close and dance
in front of you to keep you from your work, and now and then they
shoot. A wave's goal is its aliens: two in the first wave, more in
every wave after it, a few at a time. Rocks keep drifting in as
obstacles and for points but do not count. When the wave's last alien
is gone, `WAVE n CLEARED` shows for a moment with a bonus of 500 points
times the wave, doubled when the ship took no hit, and the next wave
starts at once. Every wave is harder than the one before, and from wave 10 on
sharply so, so a run usually ends somewhere around there; only a very
good pilot gets much further.

| Key or button | Does |
| --- | --- |
| mouse, arrow keys | turn the ship left, right, up and down; the crosshair is in the middle |
| `W`, `S` | raise and lower the throttle, which stays where it was left; the HUD shows the speed and the throttle's gauge |
| `A`, `D` | slide left and right |
| `Q`, `E` | roll |
| left button, Space | fire the cannons |
| right button, `F` | fire the blaster |
| Esc | pause with the menu; the mouse is free again |
| F11 | full screen on and off; Alt+Tab or another window ends it too |

On a phone, in the web desktop, the fingers play (TamXOs 1.4.0). The
first tap puts the game on the whole screen and does nothing else;
F11 on the page's bar (behind `Fn`, TamXOs 1.4.2) switches it back.
Once a finger touched, rings show the controls. The left half is a thumb
stick that starts where the thumb goes down and turns the ship the
way it is pushed; at the bottom right are FIRE, GO (thrust) and BLAST,
held as long as a finger rests on them, and II at the top right
pauses. In the menus a tap chooses an entry, after a run a tap goes
on, and a new best run takes a tap as Enter (YOU without letters).
While fingers play, the wave stands under the guns at the top left and
the scrap bar above the energy, away from the buttons. On a short
window the best runs stand beside the menu, and the keyboard's help
takes two lines when one is too wide.

A gamepad plays too (TamXOs 1.30.0), such as a DualShock 4 or a
compatible one paired over Bluetooth; keys, mouse and fingers keep
working beside it. The buttons are named as on a PlayStation pad; on
others Cross is the bottom face button (A), Circle the right one,
Square the left one and Options the start button.

| Button or stick | Does |
| --- | --- |
| left stick | turns the ship the way it is pushed, like the mouse |
| right stick | up and down raise and lower the throttle, as `W` and `S`; left and right slide |
| L1, R1 | roll |
| R2, Cross | fire the cannons |
| L2, Square | fire the blaster |
| Options | pause and resume; on the title screen it starts a run |
| d-pad, left stick | move through the menus; held, they repeat |
| Cross | chooses in the menus and goes on after a run |
| Circle | resumes from the pause and goes on after a run |

A new best run takes the pad as well: up and down change the blinking
letter, right or Cross set it and go to the next place, left or Circle
take the last one back, and Cross on the third letter or Options save
the initials. Once the pad played, the title screen's help, the
blaster's labels and the texts after a run name its buttons; a key or a
click brings the keyboard's back.

- **Energy** goes from 100 to 0. A rock takes the more the bigger it
  is (6, 12, 18), an alien's shot 8, running into an alien 15. After
  four seconds without a hit it comes back slowly. At 0 the ship breaks
  apart.
- **Scrap**: a rock or an alien sometimes leaves a tumbling piece
  behind; near the ship it is drawn in. Orange scrap fills the bar at
  the bottom right, four pieces an upgrade, in this order: a third
  cannon, a fourth, the laser and the blaster, each named by a banner
  that says how it fires (1.4.2). Once the blaster is aboard, the same
  bar is the blaster's charge: every piece adds a quarter, and a piece
  beyond the full charge is worth 100 points times the wave. Since 1.4.0
  scrap falls twice as often. Green scrap fills the energy at once and comes
  more often while it is low.
- **The laser** fires a red shot beside the cannons' that splits a rock
  two sizes at once: a big one straight into two small ones, a middle
  one to nothing.
- **The blaster** charges in 60 seconds, or sooner with scrap; the full
  bar, `BLASTER READY: RIGHT BUTTON`, waits until a fresh press of the
  right button or `F` takes the rock or alien nearest the crosshair,
  whole, on a gamepad L2 or Square (`BLASTER READY: L2`). Holding the
  button does not fire it again (1.4.2).
- **Points**: 20 for a big rock, 50 for a middle one, 100 for a small
  one, 250 for an alien.
- **The scanner** at the bottom shows the space around the ship from
  above, ahead at the top: each thing a dot on a stalk that shows how
  far above or below the ship it is.
- **The best ten runs** stand on the title screen with three letters
  each; a run that makes the list asks for them (letters, Backspace,
  Enter, or the gamepad as above). They are kept in `tamxinvaders.scores` in the working
  directory, your home when the icon starts the game.

The menu takes the arrows or `W` and `S`, Enter or Space, a click, or
a gamepad's d-pad, left stick and Cross.
It starts a run, switches the graphics between retro, glowing vector
lines with a soft piece, and low-poly, lit faces with a faster synth
piece, switches the music on and off, and quits. The window can be
resized and maximized; the game draws at its size. Every five seconds
it logs its frame rate, `tamxinvaders: fps …` in `log <id>`, with the
milliseconds a frame spends in the world, the drawing and the flush to
the screen, and the longest gap in feeding the sound.

## How it is built

### Files

| File | Holds |
| --- | --- |
| `game.tmxl` | the world: ship, rocks, aliens, shots, scrap, sparks, upgrades, difficulty, the best ten runs; no services |
| `render.tmxl` | the drawing into the window's pixels: the view, the retro lines, stars, dust, meshes, HUD, scanner, texts |
| `lowpoly.tmxl` | the low-poly drawing: faces lit and fogged, sorted far to near, filled in stripes on every core |
| `sound.tmxl` | effects and drums made in code, their placing, the two FM pieces |
| `touch.tmxl` | the fingers: the places of the stick and the buttons, the roles fingers take, their input for a run, the rings drawn over the picture |
| `layout.tmxl` | small windows: the title screen's menu, best runs and help, and the places of the wave and the scrap bar while fingers play (game 1.3.1) |
| `gamepad.tmxl` | the gamepads: their states merged, the dead zones, the left stick as the d-pad, presses and their repeat, a run's input and the initials; no services |
| `main.tmxl` | the window, raw keys and mouse, states and menus, the 60 Hz tick, the file of the best runs |
| `game_test.tmxl` | the host test of the world, both looks and the synth piece |
| `gamepad_test.tmxl` | the host test of the gamepad |
| `icon.ppm` | the game's picture for its shortcut, 30 × 30 |
| `app.txt` | name, version and the TamXOs it needs |

### The world

- Space is a cube of 2400 units whose opposite sides meet (`inv_wrap`;
  `inv_delta` takes the shortest way across them); nothing beyond the
  fog at 1100 is drawn. The ship has three axes, right, up and forward;
  the mouse and the keys turn them (`inv_turn`), and `inv_square` keeps
  them unit length and at right angles.
- One tick is 1/60 s (`inv_step`). `main.tmxl` runs as many ticks as the
  clock says, at most 100 ms' worth after a stall, and draws once per
  pass, so the game runs at the same speed at any frame rate.
- Rocks come in three sizes (radius 46, 26, 14) and six shapes, an
  icosahedron with its corners pushed in or out at random
  (`inv_shapes_init`). A cannon's hit splits one into two of the next
  size across the shot (`inv_rock_hit`), the laser's two sizes, the
  blaster's none. Wave n's goal is `2 + (4(n - 1) + 1) / 3` aliens,
  half as many again in every fifth wave (`inv_wave_aliens`, 1.4.1);
  rocks do not count. The space keeps a rock mass (big 4, middle 2,
  small 1) of `(16 (4 + wave) + 1) / 3`, wave capped at 14, a third more
  than before 1.4.0, by adding a big rock 800 to 1040 away every 1.5
  seconds while it is below (`inv_rock_target`, `inv_rock_far`).
- The difficulty `inv_hard` is `1 + (wave - 1) / 10` up to 1.9 in wave
  10 and then grows by 15 % a wave, at most 8. It shortens the aliens'
  shots' gap, speeds them up to at most 480, narrows their aim and
  drives the rocks faster, up to twice. From wave 10 an alien takes two
  hits, in every fifth wave three; the laser counts twice. Every hit
  is worth its points times the wave.
- Aliens (`inv_aliens_step`) steer to a point 230 ahead of the ship that
  swings across the view and shoot at the ship with a lead and a spread
  every `max(0.6, 4.75 / difficulty)` seconds; `(2 wave + 1) / 3` of
  them, at least two and at most twelve, fly at once.
- A shot is a segment per tick tested against spheres (`inv_seg_hits`),
  so a fast shot does not pass through a small rock.
- `inv_rand` is xorshift64* over one seed: a run from the same seed and
  the same input is the same run. Programs have no random service.
- `inv_sin` folds the angle to [-pi/2, pi/2] and evaluates a polynomial
  of degree 11 (within 1e-7); `float.sqrt` is the processor's.
  TamXOs' `lib/math.tmxl` is not used: its correctly rounded functions
  are slower than a game needs.
- The world asks for sounds through a queue with the place (`inv_snd`);
  `sound.tmxl` plays them.

### Drawing

- `render.tmxl` draws only into the pixels it is given (`inv_frame`), so
  `game_test.tmxl` draws a frame into a buffer of its own.
  `inv_draw_world` chooses by `inv_mode`: `inv_draw_retro` or
  `inv_draw_lowpoly`.
- Each frame first lets the last one fade to a quarter (`inv_fade`), a
  phosphor screen's afterglow, then adds to it: `inv_add` adds a colour
  at a strength of 256 parts, each channel saturating, so crossing lines
  glow brighter.
- `inv_line` cuts a line to the window (Liang–Barsky) and draws it
  antialiased (Xiaolin Wu) with a halo of 32 % on both sides;
  `inv_edge3` cuts it at the near plane, 2 units ahead, and projects
  with a focal length of 0.62 window widths.
- Rocks turn about their own axis (Rodrigues' formula), saucers spin,
  scrap tumbles; everything fades with the square of its distance into
  the fog.
- The stars are 360 directions that only turn with the ship; the dust is
  96 points in a tile of 260 around it that streak with its speed.
- The HUD and the scanner are lines and the kernel's 8 × 8 font
  (`sys_font`), scaled; from 900 × 560 pixels on everything is twice as
  big (`inv_ui`).
- **Low-poly** (`lowpoly.tmxl`) takes the meshes' faces – the rocks'
  icosahedron, 24 for the saucer, 12 for the cube – into the view, turns
  each normal outward from the mesh's middle, drops the back faces, cuts
  the rest at the near plane (Sutherland–Hodgman, a triangle becomes up
  to two) and projects them.
- A face's colour: ambient light, a headlight from the eye, a warm sun
  and a cool fill light fixed in the world, a rim where the face turns
  away and a glow of its own for aliens and scrap; then the fog's colour
  with the square of the distance (`inv_shade`).
- A counting sort over 1024 depth buckets puts the faces far to near
  (painter's algorithm). `par_for` of `lib/thread.tmxl` fills stripes of
  32 rows on every core, each the sky's gradient, the stars and every
  face that crosses it (`inv_raster`, which uses no static, so threads
  run it side by side); without threads, as under `tamxlc run`, the
  program fills the frame itself. Shots, sparks, the beam and the dust
  stay glowing lines on top.

### Sound

- The effects are made at the start as 16-bit samples at 22050 Hz in one
  buffer (`inv_fx_make`): chirps, filtered noise and bell figures; the
  mixer of `lib/audio` plays some at other rates for higher or lower
  variants. The world's sounds are placed left or right by where they
  happened in the view and fade with distance; the ship's own come from
  the middle.
- The sound plays where the session is shown (`sys_place`, TamXOs
  1.3.0): in the browser or viewer while they hold the desktop, as on a
  phone, else on the machine's speakers. Once a second the game asks
  again and moves the sound when it changed (`inv_sound_follow`).
- The retro piece, in the manner of the title tunes of old home
  computers' games, runs at 140 beats a minute (`inv_mus_tick`,
  sixteenths of 107 ms) on seven FM channels: three quiet pads, a
  punchy bass bouncing between the root and its octave every sixteenth,
  two channels of a fast arpeggio up and down from the third bar and a
  singing lead from the ninth, over A minor, F, C, G, A minor, F, G and
  E, 24 bars to the cycle, with a light snare and hi-hats but no kick
  (1.4.1). It is the game's own tune.
- The pieces run by the sound they made, not by the clock: each
  sixteenth plays at its frame of the mixer (5143 frames at 48 kHz for
  the retro piece, 5625 for the synth piece), in the middle of the
  frames a call renders (`inv_sound_pump`), so the tempo holds however
  slowly the pictures come (1.4.1).
- The world ticks 60 times a second of the uptime; a slow picture is
  caught up by up to 250 ms of ticks, so the game keeps its pace down
  to four pictures a second (1.4.1; 100 ms before).
- The low-poly piece runs on seven: three slow pads, a punchy octave
  bass, two channels of a bright sixteenth arpeggio and a lead with
  vibrato, over D minor, B flat, F and C at 128 beats a minute
  (`inv_syn_tick`, sixteenths of 117 ms), with kick, snare and hi-hat
  made like the effects and played through the mixer. Every 16 bars it
  builds up again: pads, bass and drums first, the arpeggio and the
  snare from the fifth bar, the lead from the ninth, soft sixteenth
  hats in the last four.
- Switching the graphics switches the piece (`inv_music_track`); the
  menu switches the music off.
- The mixer of `lib/audio` stays 60 ms ahead of the clock. A big
  window's flush takes longer than that, so `inv_flush_fed` sends the
  frame in stripes of about 262144 pixels and feeds the sound between
  them. The log's `sound gap` is the longest gap since the last line and
  must stay below 60 ms; version 1.0 fed the sound once a frame and
  stuttered in a maximized window.

### The program

- States: the title (the world drifts without the ship while the camera
  turns), play, pause, game over and the initials. The mouse is taken
  only while playing (`sys_mouse_raw`), the keys are raw all the time,
  so the menus take the arrows, `W`, `S`, Enter and Space, the mouse
  while it is free, and the gamepads.
- The window opens at 1024 × 640 or what the screen allows and can be
  resized and maximized up to the screen (`ui_win_area`,
  `sys_resizable`); a resize clears the frame. It is at least 480 × 320,
  or the desktop's room where that is smaller, as in phone mode
  (`inv_min_size`); version 1.0.0 asked for 480 × 320 there and, refused,
  ran without a window.
- The fingers (`sys_touch_raw`, TamXOs 1.4.0) come as `EV_TOUCH`;
  `inv_on_touch` gives them to `touch.tmxl` during a run and turns a tap
  into a choice elsewhere. A finger takes its role where it goes down
  (`inv_touch_role`) and keeps it until it lifts; the stick's push turns
  like the arrow keys at full push, with a dead zone of 8 %
  (`inv_stick_axis`), and the buttons' size is a ninth of the shorter
  side, at least 26 pixels (`inv_tb_r`).
- The gamepads (`sys_pad`, TamXOs 1.30.0) come as `EV_PAD` while the
  window is on top, each event with a pad's whole state; `inv_gp_take`
  keeps up to four and merges them, the buttons together and the sticks
  added. The left stick has a round dead zone of 22 % of its reach
  (`inv_gp_round`), the right stick one per axis, so the throttle and
  the slide do not move each other (`inv_gp_dead`); past it the push
  rises from 0 at its edge to 1 at the rim. At the rim the left stick
  turns 2 radians a second, the right stick moves the throttle as fast
  as `W` and `S`, and a trigger counts as pressed from 30 % of its pull.
  A press is a button that went down since the state before, so a held
  one acts once; in the menus the left stick gives a direction past half
  its push when that axis leads and takes it back below 30 %, and a held
  direction repeats after 0.4 s every 0.12 s (`inv_gp_repeat`). A
  direction held when the screen changes, as the stick at a pause, does
  not repeat until it is let go (`inv_gp_settle`). A pad that goes away,
  or the window losing the focus, lets everything go.
- F11 asks TamXOs for full screen (`sys_fullscreen_toggle`, 1.3.0),
  and so does the first finger of a start (`sys_fullscreen`, game
  1.3.0) unless F11 chose before (`inv_full_chosen`); that press does
  nothing else, since the places under it move with the new size:
  the window covers the whole screen without frame and status bar at the
  size the desktop sends. The game reserves pixels for the whole screen
  (`sys_screen_size`) besides the room of a maximized window, so the
  picture has no bars.
- Without a window, as under `tamxlc run`, a fixed minute from seed 1
  runs and logs its score (`inv_headless`).
- The log: `gamepads on` or `off`, `ready`, `graphics retro` or `graphics low-poly`,
  `full screen on` or `off`, `gamepad n here` and `gone`, `start`, `wave`, `pause`, `over`, `highscores saved`, `bye`, and every five
  seconds `fps` with the milliseconds a frame spends in the ticks, the
  drawing and the flush, and the `sound gap`.

### Measurements

On `tamxos-next` (QEMU, four cores, watched through the web desktop) a
1024 × 640 window draws in 1 to 2 ms in low-poly and 4 to 5 ms in retro
and flushes in 13 to 14 ms, about 55 to 60 frames a second. Maximized
to 1278 × 770 the flush takes 20 ms, about 40 frames a second, and the
sound gap stays at 10 to 20 ms. Since TamXOs 1.3.0 the desktop copies
a row at a time: on the local screen the 1024 × 640 window flushes in 8
to 9 ms instead of 19, and full screen at 1280 × 800 in 9 ms.

## Tests

- `game_test.tmxl`: the sine; splitting by cannon, laser and blaster
  with the points; a volley that flies and hits; damage, the wait and
  the recovery; the upgrades in order and the scrap, orange and green;
  the blaster's charge and target; the difficulty at waves 1, 10 and
  40; the waves' aliens and difficulty, a cleared wave's banner and
  bonus with and without a hit while rocks still drift, the next wave,
  an armoured alien, points by wave and the throttle; the best runs in, out, as text and back; a whole minute twice
  from one seed; a line's pixels and a whole frame; the closed meshes
  of the saucer, the cube and the rocks, the near plane, the order far
  to near, a filled triangle and a low-poly frame; the synth piece's
  first bars, its drums and the switch back; the fingers' buttons and
  roles, the stick's push and a run's input from held fingers; the
  title screen on windows of phones and PCs with 0 to 10 best runs,
  where nothing overlaps, and the wave and the scrap bar off the
  buttons while fingers play.
- `gamepad_test.tmxl`: the dead zones of both sticks; two pads merged,
  a pad's number out of range, a pad that goes, the triggers by their
  pull and by their bit, the hat left out; the left stick as the d-pad
  with its hysteresis and the leading axis; the repeat, its hold after a
  change of screen and a fresh press after it; a run's input and the
  throttle from the right stick; the initials with every button; the
  help no wider than the keyboard's.
- `scripts/live-test.ps1`: installed with tam's shortcut and its
  picture, started from a shell window of a throwaway user, switched to
  low-poly, a run with firing, turning and thrust, the pause, back to
  the title and out, the log in order, the frame rate printed, the sound
  gap below 60 ms.
