# Architecture

## Build switch
`configure` looks for liba8cas (`--with-a8cas`, default: check). When found,
`HAVE_LIBA8CAS` and `SYNCHRONIZED_SOUND` are defined.

| With liba8cas | Without |
|---|---|
| `src/cassette_a8cas.c` | `src/cassette.c` (official, unchanged) |
| `src/img_tape_a8cas.c` | `src/img_tape.c` (official, unchanged) |

`cassette.h` and `img_tape.h` hold both interfaces under `#if HAVE_LIBA8CAS`.
`m4/a8cas.m4` comes from the FUJI tree.

## Recording (`src/img_tape_rec.c`, new code, not from FUJI)
liba8cas cuts an image off at the position where writing starts. For CAS and
WAV the emulator therefore collects the recording in a session and then puts it
into the image itself: for CAS the recording is encoded by liba8cas into a
temporary image and the chunks are merged by tape time; for WAV the samples are
written in place. The image is closed meanwhile and reopened afterwards. The
library is not modified.

## Hooks (all guarded by HAVE_LIBA8CAS)
- `pokey.c`: bit-level output shift register while the tape records,
  asynchronous receiver for DATA IN, per-scanline tape clock, timer 4 stopped
  while waiting for a start bit, and early timer IRQ on IRQST reads during
  turbo loading.
- `pia.c`: motor and turbo control lines.
- `cpu.c`: TapeWiz turbo edge interrupts.
- `sio.c`, `afile.c`: tape image handling.
- `pokeysnd.c`, `mzpokeysnd.c`: mixing tape audio, serial timer hold.
- `ui.c`: tape menu with the additional options.

Upstream timer, PIA and ANTIC code is kept. The merged FUJI versions of
`pia.c` and `antic.c` were not taken.

## One unguarded change
`src/esc.c`: the SIO patch hook for the OS "cassette wait" routine is now
located by signature. Clean 7.3.1 used fixed addresses, which crashed during
tape boot with the bundled AltirraOS. This affects builds with and without
the library.

## Not saved in state files
The bit-level serial output state used while recording is not stored.
