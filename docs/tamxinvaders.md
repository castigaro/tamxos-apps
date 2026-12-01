# TamX Invaders

A game in space for TamXOs 1.1.0 and later, version 1.0.1. It shows
what the system can do: floating point, raw keys and mouse, the FM
synthesizer and the mixer. Decision: [ADR 0002](decisions/0002-tamx-invaders.md).
German: [de/tamxinvaders.md](de/tamxinvaders.md).

## Installing

The game needs TamXOs 1.1.0 or later; `version` in a shell names the
running one. It needs nothing else.

1. Copy the folder `programs/tamxinvaders` of this repository to
   `/programs/` on the TamXOs, as an admin, since only admins may
   create entries there:

   ```
   scp -O -r programs/tamxinvaders <admin>@<address>:/programs/
   ```

2. It starts with `start /programs/tamxinvaders`. To put it on the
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
shoot. The game has no end: every 40 seconds a new wave brings more
rocks and, from the second wave on, aliens, up to a limit, so that a
good pilot can fly for a long time.

| Key or button | Does |
| --- | --- |
| mouse, arrow keys | turn the ship left, right, up and down; the crosshair is in the middle |
| `W`, `S` | thrust forward and back |
| `A`, `D` | slide left and right |
| `Q`, `E` | roll |
| left button, Space | fire the cannons |
| right button, `F` | fire the blaster |
| Esc | pause with the menu; the mouse is free again |

- **Energy** goes from 100 to 0. A rock takes the more the bigger it
  is (6, 12, 18), an alien's shot 8, running into an alien 15. After
  four seconds without a hit it comes back slowly. At 0 the ship breaks
  apart.
- **Scrap**: a rock or an alien sometimes leaves a tumbling piece
  behind; near the ship it is drawn in. Orange scrap fills the bar at
  the bottom right, five pieces an upgrade, in this order: a third
  cannon, a fourth, the laser and the blaster; after that a full bar
  is worth 1000 points. Green scrap fills the energy at once and comes
  more often while it is low.
- **The laser** fires a red shot beside the cannons' that splits a rock
  two sizes at once: a big one straight into two small ones, a middle
  one to nothing.
- **The blaster** charges for 60 seconds; then the right button takes
  the rock or alien nearest the crosshair, whole.
- **Points**: 20 for a big rock, 50 for a middle one, 100 for a small
  one, 250 for an alien.
- **The scanner** at the bottom shows the space around the ship from
  above, ahead at the top: each thing a dot on a stalk that shows how
  far above or below the ship it is.
- **The best ten runs** stand on the title screen with three letters
  each; a run that makes the list asks for them (letters, Backspace,
  Enter). They are kept in `tamxinvaders.scores` in the working
  directory, your home when the icon starts the game.

The menu takes the arrows or `W` and `S`, Enter or Space, or a click.
It starts a run, switches the graphics (this version draws glowing
vector lines; a low-poly look with light follows), switches the music
on and off, and quits. The window can be resized and maximized; the
game draws at its size. Every five seconds it logs its frame rate,
`tamxinvaders: fps …` in `log <id>`, with the milliseconds a frame
spends in the world, the drawing and the flush to the screen.

## How it is built

### Files

| File | Holds |
| --- | --- |
| `game.tmxl` | the world: ship, rocks, aliens, shots, scrap, sparks, upgrades, difficulty, the best ten runs; no services |
| `render.tmxl` | the drawing into the window's pixels: the view, lines, stars, dust, meshes, HUD, scanner, texts |
| `sound.tmxl` | effects made in code, their placing, the FM piece |
| `main.tmxl` | the window, raw keys and mouse, states and menus, the 60 Hz tick, the file of the best runs |
| `game_test.tmxl` | the host test of the world and the drawing |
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
  blaster's none. The space keeps a rock mass (big 4, middle 2, small 1)
  of `4 * (4 + wave)` up to wave 14 by adding big rocks 800 to 1040
  away (`inv_rock_target`, `inv_rock_far`).
- Aliens (`inv_aliens_step`) steer to a point 230 ahead of the ship that
  swings across the view and shoot at the ship with a lead and a spread
  every `max(1.6, 5 - wave / 4)` seconds; `wave / 2` of them, at most
  eight, fly at once.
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
  `inv_draw_world` chooses by `inv_mode`; version 1.0 has
  `inv_draw_retro`.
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
  48 points in a tile of 260 around it that streak with its speed.
- The HUD and the scanner are lines and the kernel's 8 × 8 font
  (`sys_font`), scaled; from 900 × 560 pixels on everything is twice as
  big (`inv_ui`).

### Sound

- The effects are made at the start as 16-bit samples at 22050 Hz in one
  buffer (`inv_fx_make`): chirps, filtered noise and bell figures; the
  mixer of `lib/audio` plays some at other rates for higher or lower
  variants. The world's sounds are placed left or right by where they
  happened in the view and fade with distance; the ship's own come from
  the middle.
- The piece runs on six FM channels, three pads, a bass and two bell
  channels, over A minor, F, C and G at 80 beats a minute
  (`inv_mus_tick`, eighths of 375 ms). The menu switches it off.

### The program

- States: the title (the world drifts without the ship while the camera
  turns), play, pause, game over and the initials. The mouse is taken
  only while playing (`sys_mouse_raw`), the keys are raw all the time,
  so the menus take the arrows, `W`, `S`, Enter and Space, and the mouse
  while it is free.
- The window opens at 1024 × 640 or what the screen allows and can be
  resized and maximized up to the screen (`ui_win_area`,
  `sys_resizable`); a resize clears the frame. It is at least 480 × 320,
  or the desktop's room where that is smaller, as in phone mode
  (`inv_min_size`); version 1.0.0 asked for 480 × 320 there and, refused,
  ran without a window.
- Without a window, as under `tamxlc run`, a fixed minute from seed 1
  runs and logs its score (`inv_headless`).
- The log: `ready`, `start`, `wave`, `pause`, `over`, `highscores saved`,
  `bye`, and every five seconds `fps` with the milliseconds a frame
  spends in the ticks, the drawing and the flush.

### Measurements

On `tamxos-next` (QEMU, 1280 × 800 at scale 2) a 1024 × 640 window
draws in 5 ms and flushes in 18 ms, about 40 frames a second. The flush
is TamXOs' desktop copying the window pixel by pixel through
`fb_pixel`; a faster copy would be a round in TamXOs.

## Tests

- `game_test.tmxl`: the sine; splitting by cannon, laser and blaster
  with the points; a volley that flies and hits; damage, the wait and
  the recovery; the upgrades in order and the scrap, orange and green;
  the blaster's charge and target; the difficulty at waves 1, 10 and
  40; the best runs in, out, as text and back; a whole minute twice
  from one seed; a line's pixels and a whole frame.
- `scripts/live-test.ps1`: installed with tam's shortcut and its
  picture, started from a shell window of a throwaway user, a run with
  firing, turning and thrust, the pause, back to the title and out, the
  log in order, the frame rate printed.
