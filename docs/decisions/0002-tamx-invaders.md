# ADR 0002 – TamX Invaders

Status: accepted (1.0.0)

## Context

Doom ran on TamXOs as a port outside its repository and left raw keys,
the mixer, the FM synthesizer and the raw mouse behind; floating point
followed. A game of TamXOs' own should show all of it and have a fine
picture with its full name on the desktop. A first draft embedded the
game in the kernel with a fixed icon of its own; the user turned that
down: no game goes into the kernel.

## Decision

- **TamX Invaders**, the user's name: free flight in a 3D space that
  wraps around, rocks that split in two through three sizes, aliens that
  distract and shoot, energy that recovers, scrap that fills a bar for a
  fixed order of upgrades (a third cannon, a fourth, the laser, the
  blaster), green scrap that repairs, waves without end and the best ten
  runs with initials in the home.
- **A program on the disk** in this repository; its world and its
  drawing are free of services, so that `game_test.tmxl` tests them on
  the host.
- **Its picture** is `icon.ppm`, 30 × 30, given to its shortcut like any
  other picture (TamXOs 1.1.0 lets every shortcut show one).
- **Two steps:** glowing vector lines first, with the switch for the
  way of drawing from the start; low-poly with light second, chosen in
  the menu.
- **Its own arithmetic:** a polynomial sine and a xorshift generator in
  the game; TamXOs' `lib/math.tmxl` stays for exact work, and programs
  still get no random service.

## Consequences

- The game needs TamXOs 1.1.0.
- The frame rate is bound by the desktop's flush through `fb_pixel`,
  about 40 frames a second for 1024 × 640 on `tamxos-next`. A faster
  copy of program windows would change TamXOs' rule that only
  `fb_pixel` and `fb_read` touch `fb_base` and is a decision for TamXOs.
