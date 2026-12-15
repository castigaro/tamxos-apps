# ADR 0004 – TamX Puck

Status: accepted (1.0.0)

## Context

After TamX Invaders a second game was wanted, after the manner of an
old air hockey game played with the mouse over a table against one
opponent after another. It is not to be a copy: its name, its world,
its figures, its music and its look are its own. It is to be playable
on a phone from the start, and two people are to play each other over
the network later, which TamXOs does not yet offer programs.

## Decision

- **TamX Puck**, the user's name: air hockey seen over the player's end,
  first to 7 goals, in a floating arena of its own sci-fi world.
- **Six opponents** of that world – Glimm, Brakk, Vessa, Ix & Ox, Ombra
  and Solenne – each with its own sky, piece of music, figure and way
  of playing, growing stronger in that order. Three are free from the
  start; beating all three frees the other three. The progress is a
  small text file in the home.
- **A program on the disk** in this repository, like TamX Invaders: the
  table, the opponents and the drawing are free of services, so that
  `puck_test.tmxl` tests them on the host. The game copies the pieces
  of TamX Invaders it needs (its sine, random numbers, triangle filling,
  sound pump) instead of sharing them, since each package stands alone.
- **The physics in the program**: a 120 Hz tick with substeps, heavy
  paddles, rails that give back nine tenths. The opponents only look at
  the puck now and then and guess its way, which is what makes the
  weaker ones beatable.
- **Fingers from the start**: a finger drags the paddle to the point of
  the table under it; a tall window gets a steeper camera.
- **Three steps**: the game against the computer (1.0.0), the
  opponents' special moves and events on the table (1.1.0), and a duel
  of two TamXOs over the network (1.2.0) once a round of TamXOs gives
  programs network services.

## Consequences

- The game needs TamXOs 1.4.0.
- Its version 1.2.0 will need the TamXOs that gives programs the
  network; until then the duel waits.
