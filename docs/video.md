# Video

A video player for TamXOs 1.1.0 and later, version 1.0.0: a Linux guest
decodes the video, on the graphics card in the guest set [GPU](gpu.md),
and the player shows the pictures at the video's frame rate, with its
sound. [Videos](videos.md) lists the videos on the guest's disk. German:
[de/video.md](de/video.md).

## Installing

Video needs TamXOs 1.1.0 or later (`version` in a shell names the
running one) and uses the guest set [GPU](gpu.md), installed in
`/vm/gpu/` as its page says; it brings ffmpeg. Test pictures play from
TamXOs' small `linux` guest too.

1. Copy the folder `programs/video` of this repository to `/programs/`
   on the TamXOs, as an admin, since only admins may create entries
   there:

   ```
   scp -O -r programs/video <admin>@<address>:/programs/
   ```

2. It starts with `start /programs/video <source>`; the video list
   [Videos](videos.md) starts it from a row.

A newer version is installed the same way over the old one.

## Using it

The guest's daemon runs ffmpeg and writes the pictures into a ring in
the guest's shared memory, and the player takes them out at the video's
frame rate. Start the guest with a share large enough: one picture of
1280x720 takes 3686400 bytes, so `shm 8` holds two of them, `shm 16`
four and `shm 32` nine; the 4 MiB without `shm` are enough for small
sizes such as 320x180.

```
start /programs/video http://<server>/film.mp4
start /programs/video /mnt/disk/videos/film.mp4 gpu 960x540
start /programs/video test:300 linux 320x180
```

The arguments are the source, the guest's name (`gpu` by default) and
the size of the picture (16x16 to 1920x1080; the guest scales the video
to it), then `from=<seconds>` to start that far in and `sound=<where>`.
Without a size it is the largest 16:9 picture up to 1920x1080 that fits
the window's room; on a screen without a desktop it is 1280x720. The
source is anything ffmpeg in the guest reads: an `http://` URL the guest
reaches (a server that answers range requests, such as busybox's
`httpd`, nginx or Apache), or a path in the guest such as a file on its
disk; `test:<n>` makes n test pictures at 30 per second without ffmpeg
(`test:<n>:<fps>` at another rate).

The window shows the picture below a status line: the guest, the size,
the frame rate and how the guest decodes (`cuda` on the card,
`software` on the processor, `test`), then the picture's number, the
time into the video and the pictures dropped, and `paused`, `ended` or
an error at the end. A picture that comes too late is skipped for the
newest one that is due, so the video keeps its speed.

| Key | Does |
| --- | --- |
| Space | pauses and resumes |
| Left, Right | 10 s back or forward |
| PageUp, PageDown | a minute back or forward |
| F10, Esc, `q` | quit |

A seek closes the stream and opens one at the new position. Several
videos play at once: the daemon gives each a region of the share.

`sound=<where>` says where the sound goes: `browser` (the default) plays
it in the page of the web desktop and in the native viewer, `pc` out of
this PC's speakers, through TamXOs' own sound driver when it has the HD
Audio controller (`snd` names it) and else through the guest's sound
card, `both` both ways, `off` none. For the guest's sound card it needs
the HD Audio controller handed over with the graphics card (`pci
00:1f.3` among the start words). A browser plays sound only after a
touch, click or key on the page.

While the guest holds the graphics card the monitor belongs to the
guest, so the window is watched through the web desktop or the native
viewer. Started over SSH without a desktop session, the player plays
blind: it logs `video: no window, playing blind`, takes the pictures out
at the same rate and ends with its last line.

The log (`log <id>`) starts with the guest's first answer, such as
`video: video 1280x720 30/1 18000 9 cuda`, and ends with a line such as
`video: 1280x720 30/1 fps cuda, 17950 shown, 50 dropped of 18000 in
600110 ms`. Errors end it with a line of their own: `video: no guest
<name>`, `video: no shared memory`, `video: error: …` from the guest
(`share too small, 8 MiB needed`, `no ffmpeg` in a guest without the
gpu disk), `video: bad ring: …`. While a video plays, the guest's daemon
serves nothing else.

## How it is built

- `main.tmxl` – the window, the stream through `/lib/guest.tmxl`, the
  timing and the sound.
- `ring.tmxl` – reads and checks the ring in the shared memory: the
  header, the slots, the due frames, the sound region.
- `ring_test.tmxl` – host tests of the ring.
