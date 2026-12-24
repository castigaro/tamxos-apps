# TamX Mars

Before you lies an unknown world that no human has set foot on before
you. You have landed in a wide basin on Mars, with a small base, a lab,
a coffee that is still warm and a rover that would like a name. What
lies out there, nobody can tell you. You will have to go and see.

TamX Mars is a quiet 3D game for TamXOs: on foot and with the rover you
explore the land, bring back what you find, learn in the lab what can be
made of it and build a station from what Mars has to offer. Nothing
chases you, nothing can be lost, and no wrong decision is waiting. A day
takes about as long as a cup of coffee and a little more. Every world
grows from one number, so yours is yours alone. Decisions:
[ADR 0006](decisions/0006-tamx-mars.md). German:
[de/tamxmars.md](de/tamxmars.md).

## Installing

The game needs TamXOs 1.30.0 or later; `version` in a shell names the
running one. It needs nothing else, no network and no graphics card.

1. Get the folder `tamxmars`: from `tamxmars.zip` of the release
   `tamxmars-latest` of this repository, which always carries the
   newest version, or as `programs/tamxmars` of a checkout.
2. Copy it to `/programs/` on the TamXOs, as an admin, since only admins
   may create entries there. Without a network, unzip it onto a FAT32 or
   exFAT USB stick, plug the stick in and mount it (`mount` lists the
   partitions and asks which one), then copy it:

   ```
   mount
   cp -r /mnt/<stick>/tamxmars /programs/
   ```

   Over the network, after `access ssh on` and with a password or key:

   ```
   scp -O -r tamxmars <admin>@<address>:/programs/
   ```

3. Put it on the desktop with its own picture: press the right button on
   free space and choose `new shortcut...`, or type in a shell:

   ```
   shortcut add "TamX Mars" start /programs/tamxmars
   shortcut icon "TamX Mars" /programs/tamxmars/icon.ppm
   ```

**Start it with this shortcut.** It starts the game in your home every
time, and there the game finds your worlds again. `start
/programs/tamxmars` in a shell works as well, but then the game keeps its
worlds in the folder the shell stands in: started from another folder it
shows empty places, although nothing is lost.

A newer version is installed the same way over the old one; the worlds
stay in the home.

### Where the worlds lie

| File | Holds |
| --- | --- |
| `tamxmars-1.save`, `tamxmars-2.save`, `tamxmars-3.save` | the three worlds |
| `tamxmars.cfg` | the language, the suit, the volumes and the mouse |

They lie in the folder the game was started in, with the shortcut in your
home; the page WORLDS names that folder in its last line. They are small
files that can simply be copied, as a backup, into another folder or to
another machine:

```
cp tamxmars-1.save /mnt/<stick>/
```

## Playing

The game speaks English and German; it asks at the first start, and
SETTINGS changes it. CONTINUE goes on where you stopped, WORLDS shows the
three places for worlds. Before the first morning you name the rover and
choose the colour of your suit.

### The first days

- **Go outside.** The scanner sends out a pulse, and what lies around
  answers with a light. Go there and take it.
- **The rover** stands beside the base. It is faster than you, carries
  what you find and comes when you call it. It finds its way around
  rocks and slopes and frees itself where it gets stuck.
- **The lab** is beside the dome. Under the LENS you slide the bright
  lines of a find onto the pale ones and learn what it is. In the OVEN
  two materials and the right heat become a building material; whatever
  goes wrong leaves a hint. The book of MATERIALS, the parts for the
  ROVER and the SHELF for what is simply beautiful are the other pages.
- **The board** beside the door holds new jobs every morning. Take the
  ones you like; nobody is counting.
- **The little flags** around the base show where the new houses will
  stand. Each needs a wall, a roof and a floor, and you choose of what.
  Every house likes something different, and each one that stands helps a
  little.
- **In the evening** you sleep at the dome's door until the next morning.
  Whoever comes back on another day may find that something happened in the
  night.

The land beyond the plain is wide, and each region asks for something of
the rover before it lets you in easily. What waits there is not written
here.

### Keys and buttons

| Key or button | Does |
| --- | --- |
| `W` `A` `S` `D` or the arrow keys | go, and drive the rover |
| mouse | looks around; a click takes the mouse |
| Shift | runs |
| Space | jumps, and brakes the rover |
| `E` | takes, opens, builds, gets in and out of the rover, sleeps at the dome's door |
| `F` | sends the scanner's pulse |
| `R` | calls the rover |
| `M` | opens the map |
| Tab | opens the notebook with the map, the jobs, the finds and what you noticed |
| `T` held down | lets the hours pass |
| Esc | the menu with saving, the music, the settings and the keys; closes a page |
| F11 | full screen on and off |

On the pages the arrows choose and Enter does it, Tab turns to the next
page, and the mouse does all of it too. The line at the bottom of the
picture always says what `E` does where you stand.

On a phone, in the web desktop, fingers play. The first tap puts the game
on the whole screen. Drag on the left half to walk, farther to run, and
on the right half to look around; the round buttons take and use, jump,
scan and call the rover, and the book at the top opens the map and the
notes. On the pages a tap chooses. It plays upright and sideways.

### Gamepad

A gamepad connected to TamXOs plays as well, beside the keyboard, the
mouse and the fingers, while the game's window is in front. The buttons
are named as on a PlayStation controller; on other pads Cross is the
lower, Circle the right, Square the left and Triangle the upper face
button.

| Button | Does |
| --- | --- |
| left stick or d-pad | go, and drive the rover; the farther the stick, the faster |
| right stick | looks around; MOUSE in the settings sets its speed |
| R2, L2 | ahead and back, as far as pressed: the rover's throttle |
| R1 held, or a press of the left stick | runs; after the press until the stick rests |
| Circle | jumps, and brakes the rover |
| Cross | what `E` does: takes, opens, builds, gets in and out, sleeps |
| Square | sends the scanner's pulse |
| Triangle | calls the rover |
| touchpad, pressed | opens the map |
| Share | opens the notebook |
| L1 held | lets the hours pass |
| Options | the menu, and closes it again |

On the pages the d-pad and the left stick choose and go on while held,
Cross does it, Circle and Options go back, L1 and R1 turn the tabs of the
lab and the notebook, and Share closes the notebook. On the name page the
d-pad picks one of the names offered and Cross begins; a name of your own
is typed on the keyboard. Once the pad was used, the keys page names its
buttons. A button held while a page opens or closes counts again after it
was let go.

### A day

A day lasts about 18 minutes, from dawn to late evening, with the blue
sunset that only Mars has. The small battery at the top left shows your
energy; a normal day needs less than you have, near the base it comes
back by itself, and when it runs out the rover takes you home with
everything you carry. Each day has its weather, and each weather is good
for something, also the one that keeps you in.

### Saving

The game saves by itself: after every night, when you leave, and every
three minutes in between. SAVE in the menu does it at once, also in the
middle of a drive. A saved world is written beside the old one first and
only then takes its place, so a power cut leaves the old one. A file
that is damaged is never opened and never written over without asking;
DELETE makes room.

### The log

Every five seconds the game logs its frame rate, `tamxmars: fps …` in
`log <id>`, with the milliseconds a frame spends in the ticks, the scene,
the drawing and the flush, the longest frame and the longest gap in
feeding the sound. When the machine is too slow the picture gets coarser
for a while, and finer again when there is time.

### Start words

| Start | Does |
| --- | --- |
| `start /programs/tamxmars seed <n>` | visits the world that grows from the number n, without touching the saved ones |
| `start /programs/tamxmars blind` | opens no window: a simple player spends three days in world 1, a line in the log for each, and a sum at the end that is the same on every machine |
| `start /programs/tamxmars bench` | opens no window and measures the picture into the log; with a number behind it the farther places too |

## How it is built

### Files

| File | Holds |
| --- | --- |
| `world.tmxl` | the land from one number: the regions, the heights, the colours, the rocks, the base's place, and the list of the streams of chance |
| `ways.tmxl` | where the rover gets from the base and back, so that nothing lies out of reach |
| `walk.tmxl` | walking, running, jumping, the rover with its wheels, coming when called and freeing itself, and the camera |
| `goods.tmxl`, `day.tmxl`, `jobs.tmxl`, `station.tmxl` | the finds and the lab, the day with its weather and energy, the board, the houses |
| `stay.tmxl`, `play.tmxl` | everything a player changes as one table of words, and the rules put together |
| `sights.tmxl`, `caves.tmxl`, `traces.tmxl`, `feast.tmxl` | what comes later in a stay; whoever wants to be surprised reads them last |
| `raster.tmxl` | triangles with a depth buffer, in stripes on every core, soft lights and dust |
| `shapes.tmxl`, `things.tmxl`, `houses.tmxl`, `regions.tmxl`, `deep.tmxl`, `signs.tmxl` | the figure, the rover, the base, the finds, the houses, and what stands in the land |
| `render.tmxl` | the light of every hour, the sky, the land in rings, the lamps, a whole picture |
| `text.tmxl` | every text, English and German side by side under one key |
| `layout.tmxl`, `fields.tmxl`, `pages.tmxl`, `menus.tmxl`, `lab.tmxl`, `screens.tmxl` | the places on any window, the fields that keys, pointer and fingers press, the pages and the display |
| `touch.tmxl`, `pad.tmxl`, `act.tmxl` | fingers over the land, the gamepad's buttons and sticks, and what a pressed field does |
| `sound.tmxl` | the effects made in code and the five quiet pieces for the FM synthesizer |
| `save.tmxl` | the saved world and the settings |
| `bot.tmxl` | the simple player of `blind` and of the tests |
| `main.tmxl` | the window, keys, mouse, fingers, gamepads, files, the sound's pump, the start words |
| `*_test.tmxl` | the host tests |
| `icon.ppm`, `app.txt` | the picture for the shortcut; name, version and the TamXOs it needs |

Only `main.tmxl` uses services of the system beyond time and threads, so
the rules, the pictures and the pages run on the developer machine too.

### The world

- A world is a basin of 2 × 2 km on a grid of 512 × 512 heights, four
  metres apart. Mountains close it, so there is no wall to run into.
- Each part of a world has its own stream of chance (`mr_stream`): the
  land, the rocks, the finds, the weather, the nights. A later part takes
  a new stream and changes nothing that was there.
- The world is frozen: from 1.0.0 on the land, the finds, the places of
  the houses and everything else that stands in a world never change for a
  seed, since a saved world holds only the seed and what was done in it.
  The tests keep checksums of the seeds 1 to 3, the same on x86 and
  AArch64.
- `ways.tmxl` searches the grid from the base for where the rover gets
  and comes back from. Finds, jobs and places of the story lie only
  there.

### Movement

- The rules run at 60 Hz, whatever the frame rate is. The figure steps up
  half a metre, slides along what it meets and falls in Mars' gravity.
- The rover stands on six wheels, each on the ground below it. When it is
  called it drives to you by itself, goes around what is in the way and
  backs off where it cannot go on; when a player wedges it in, it pulls
  itself free after a few seconds. `mars_test.tmxl` drives thousands of
  random ways to see that it never stays stuck.

### Drawing

- The picture is made by the processor alone: about 3000 to 6000
  triangles a frame, at most 13000, with a depth buffer. `mr_raster_all`
  sorts them into stripes of rows for threads on every core. The title
  tries a crew that stays between frames against threads started for each
  frame and keeps the quicker.
- The land is drawn in rings of cells that grow with the distance, its
  rows facing the camera only, and fades into the haze.
- The light follows the hour: a low orange morning, a pale noon, the blue
  sunset and the night with lamps as real lights that reach the ground.
- When frames take too long, the inner resolution goes down by quarters
  and comes back later (`mr_judge`).
- Everything on the screen is written in the system's 8 × 8 font, in
  whole multiples, so that it stays readable on a phone.

### The stay

- Everything a player changes lies in one table of 64-bit words
  (`mr_g`), in the order it is saved. `mr_g_sound` knows the bounds of
  every word, so a file with impossible numbers is refused.
- Two materials and a heat make a building material. Which pairs fit is
  the same in every world; the heat and the tint are drawn for each.
- The days are drawn from the seed and the day, the nights' events from
  the date: whoever comes back tomorrow meets one, whoever plays on does
  not, and nobody misses anything by staying away.
- No choice is wrong and none is punished; some of them are remembered.

### Sound

- The steps, the rover's hum and its small voice, the gusts, the lab and
  everything else are made in code at the start. Nothing sounds without
  an end except the hum while the rover drives.
- Five quiet pieces for `lib/audio/opl.tmxl` belong to the day, the dusk,
  the night and places. Each plays once and leaves a long silence. None
  has drums, hats or arpeggios.

### Saved worlds

A file begins with eight letters, the format, its length and a checksum,
followed by the places of the figure and the rover and the table of the
stay as words of 64 bits. `save.tmxl` reads the formats of every older
version; a file of a newer version is left alone and shown as such.
Saving goes through `sys_save`, which writes a new file first and then
puts it in the old one's place.

### Tests

`scripts/test.ps1` runs the host tests: `mars_test.tmxl` the land,
movement, pictures, files and sound, `rules_test.tmxl` the rules and the
texts in both languages, `pages_test.tmxl` every page on the windows of
phones and PCs, that no text is cut off and that keys, pointer and
fingers reach every field, `stay_test.tmxl` 200 whole stays played by the
bot from the first day to the last house, and `caves_test.tmxl` and
`feast_test.tmxl` what comes later, `pad_test.tmxl` the gamepad from the
dead zone to every page with the pad alone. Ten thousand damaged files
have to be refused. `scripts/live-test.ps1` plays the first steps on `tamxos-next`:
language, name, walking, the rover, a find, a night, saving and going on,
and compares the sum of `blind` with the developer machine's.
