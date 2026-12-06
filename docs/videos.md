# Videos

The video list for TamXOs 1.1.0 and later, version 1.1.0: the videos on
the disk of the guest set [GPU](gpu.md), one row each; a row plays with
[Video](video.md). German: [de/videos.md](de/videos.md).

## Installing

Videos needs TamXOs 1.1.0 or later and uses [Video](video.md) and the
guest set [GPU](gpu.md), with videos on its disk (built with a folder
at `/videos`, as its page says). Install both first.

1. Copy the folder `programs/videos` of this repository to `/programs/`
   on the TamXOs, as an admin:

   ```
   scp -O -r programs/videos <admin>@<address>:/programs/
   ```

2. It starts with `start /programs/videos`. To put it on the desktop,
   for a phone too, choose `new shortcut...` under the right button, or
   type in a shell:

   ```
   shortcut add Videos start /programs/videos
   ```

A newer version is installed the same way over the old one.

## Using it

The list asks the guest `gpu`, or the one named as its argument, for
the files under `/mnt/disk/videos/`; start that guest first. Each row
is named after the file without its extension and with spaces for
dashes. A tap, a click or Enter starts `Video` on it, which opens on
top; when it ends the list is there again.

| Key | Does |
| --- | --- |
| Up, Down, PageUp, PageDown, Home, End | move in the list |
| Enter | plays the video of the row |
| F5, `r` | asks the guest for the list again |
| `s`, a tap on the title | where the sound goes: browser, pc, both, off; it starts at `pc` on the machine's own screen and at `browser` in the web desktop or a viewer (1.1.0) |
| F10, Esc, `q` | quit |

The wheel or a swipe scrolls. Files ending in `.mp4`, `.mkv`, `.webm`,
`.mov`, `.avi` and `.m4v` count as videos. The log says `videos: <n>
videos`, `videos: play <file> <guest>` for each start, or `videos: no
guest` when the guest does not run.

## How it is built

- `main.tmxl` – the window; it asks the guest's daemon for the listing
  and starts `/programs/video/main.tmxl` for a row.
- `list.tmxl` – turns the listing into the videos and their labels, and
  names the sound choices.
- `list_test.tmxl` – host tests of the list.
