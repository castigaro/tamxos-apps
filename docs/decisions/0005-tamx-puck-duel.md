# ADR 0005 – TamX Puck's duel over the network

Status: accepted (1.3.0)

## Context

ADR 0004 put a duel of two people over the network aside, since TamXOs
gave programs no network. TamXOs 1.25.0 gives them TCP over IPv4
through the services 64 to 72: listening, taking a connection,
connecting, sending and receiving without waiting, and a loop to the
machine's own address. TamX Puck is their first user.

## Decision

- **The host computes everything.** The host plays the match on its
  table; the guest sends only its paddle's target, absolute, so that
  records that arrive together lose nothing, and the host sets it,
  turned round, as the far paddle's target.
- **TCP on port 7300**, which start words may change; IPv4 addresses
  as four numbers, no names, no UDP. In a network of one house TCP is
  enough: TamXOs sends at once and acknowledges at once.
- **The protocol** is records of fixed length per kind with a header of
  eight bytes (`TP`, version 1, kind, a tick), little-endian, places,
  speeds and times as `i32` in thousandths: HELLO, WELCOME, INPUT,
  STATE, BYE and REFUSE. HELLO and REFUSE keep their layout across
  versions and are read in every version, so that another version gets
  a clear refusal.
- **Rates and deadlines.** The host sends a STATE every second tick
  (60 Hz) in the countdown, in play and after a goal, else every
  twelfth (10 Hz); the guest an INPUT every second tick. Two seconds
  without a whole record lose the connection; connecting may take five
  seconds, the handshake three.
- **The guest draws smoothly.** It draws four ticks (33 ms) behind the
  host's newest state on a clock that follows the states' arrival, and
  interpolates between the two states around that time; a puck that
  jumps more than 20 units, at a serve or through a portal, jumps with
  it, and it predicts at most two ticks beyond the newest state. It
  moves its own paddle itself, as the host will, and takes only its
  radius from the state, so that the paddle follows the mouse without a
  delay.
- **The guest sees the table turned round:** x and z and the speeds
  negated; the record names the sides host and guest, and at the guest
  the host plays far and the guest near.
- **Events travel in the state.** Each STATE carries the events since
  the last one, at most six, goals and things before touches when there
  are more; the guest plays them once as they come. TCP loses and doubles nothing,
  and a sound a little before the picture is better than one lost.
- **The arena in a duel.** The host chooses the arena or the classic
  game and the stage, the sky and table of one of its free opponents.
  Things lie on the table; special moves are off. No figure stands
  behind the table, the far paddle has the rival's colour, and the
  score reads YOU against RIVAL, since the rival is a person.
- **No pause.** Esc or the pause button asks LEAVE DUEL? while the
  match runs on; losing the focus pauses nothing. A game of two in real
  time cannot stop on one side.
- **Rematch.** After a match both press Enter or tap; once both are
  ready, the host starts the next one. Esc leaves.
- **One guest per host.** Once it took a guest the host stops
  listening, so another guest gets a reset; one that came in at the
  same moment gets REFUSE busy.
- **The menu.** The title has DUEL after PLAY; the duel's menu has
  HOST, JOIN, MODE, STAGE and BACK. JOIN asks for the address with keys
  or a keypad for fingers and keeps the last one in the progress, a
  line `duel` that older versions skip.
- **Start words** `duel host [port] [bot] [blind] [goals <n>]` and
  `duel join <ip> [port] [bot] [blind]`: `bot` lets the game's own play
  move the paddle (the host as Vessa, the guest as Brakk), `blind` opens
  no window, takes the bot and plays one match. They let a duel run
  without a second person and from SSH in tests.
- **Goals.** Seven, as against an opponent; `goals <n>` from 1 to 7 is
  for tests, and the host sends it along. A blind host's match also
  ends after 180 s, a limit the WELCOME carries; the leader wins, an
  even score is a draw.
- **The parts.** `net.tmxl` (the protocol) and `duel.tmxl` (the
  session) use no services and are tested on the host, both sides of a
  whole duel in memory included; the sockets, the screens and the log
  are in `main.tmxl`. The match against an opponent stays the same to
  the bit.
- **Fairness.** The host sees without a delay, the guest a round trip
  and 33 ms later; there is no correction for the delay.
- **Hardness.** The reader holds every value to its range (places,
  speeds, counts, kinds, sides); a record that is not the protocol ends
  the duel as broken. A test throws garbage at the reader.

## Consequences

- TamX Puck needs TamXOs 1.25.0, whose library has the network's
  services.
- The host has a small advantage, which its page names.
- Both machines must reach each other on TCP 7300; a TamXOs in a
  container is reached from outside on that port only.
