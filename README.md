# Atari800 authentic cassette support

A patch for the official [Atari800](https://github.com/atari800/atari800)
emulator 7.3.3 that brings back the extended cassette emulation of the
FUJI-modified Atari800 5.2.0: you hear the tape, and tapes behave like tapes.

**Port to Atari800 7.3.3 by St3ll4rM4n.**

This is an unofficial patch. It is not an Atari800 release; please report its
problems here, not to the Atari800 team.

## Features
- Tape sound while loading, and the POKEY two-tone signal while saving
- CAS (including extended chunks), WAV, FLAC, Ogg Vorbis, HEX, FSK and raw
  tape images, through the external library liba8cas
- Recording onto an existing CAS or WAV tape like on a real tape recorder
- Turbo loading: Turbo Blizzard, Turbo ROM and AST verified; more systems can
  be selected but are not verified

## Quick start
    git clone https://github.com/St3ll4rM4n/atari800-authentic-cassette.git
    cd atari800-authentic-cassette
    sh scripts/build.sh

The script downloads Atari800 and liba8cas, applies the patch and builds
everything in `build/`. Dependencies and manual steps: [INSTALL.md](INSTALL.md).

To hear the tape, turn the SIO patch off:

    LD_LIBRARY_PATH=build/a8cas/lib build/atari800/src/atari800 -nopatch -boottape game.cas

## Limitations
- Turbo saving does not work.
- WAV files of 22.05 kHz or 32 bit float do not load (liba8cas 1.5.3).
- HEX images are cut off at the position where recording starts.
- No mechanical noises of the Atari 410/1010, and no claim of hardware
  accuracy of the sound.

Full list: [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md).

## What is in this repository
| Path | Contents |
|---|---|
| `patch/` | The patch for Atari800 tag `ATARI800_7_3_3` (6367ce8f) |
| `scripts/build.sh` | Download, patch and build |
| `libraries/` | Unmodified archive of liba8cas 1.5.3 |
| `docs/` | Architecture, audio, compatibility, test results |

For Atari800 7.3.1 use release 1.0.1 of this patch.

Atari ROMs, loader cartridges and tape images are not included.

## Credits and license
GNU GPL version 2 or later, see [LICENSE](LICENSE). The work rests on
Atari800 and on liba8cas and the A8CAS support by Tomasz Krasuski; see
[CREDITS.md](CREDITS.md).
