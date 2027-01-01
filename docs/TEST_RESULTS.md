# Test results

## 1.0.2 on Atari800 7.3.3 (2027-01-01)
Ubuntu 24.04 x86_64, unmodified liba8cas 1.5.3, original Atari ROMs, PAL XL.
"1.0.1" below means the previous patch on Atari800 7.3.1.

- The patch applies to a clean `ATARI800_7_3_3` with
  `git apply --whitespace=error`, and also to the upstream commit fe78aee5
  (three commits later).
- SDL2 builds with and without liba8cas, each with and without sound: no
  compiler warnings.
- `make check` of Atari800 passes with and without liba8cas. Acid800: 26
  passed, 30 failed, 2 skipped with liba8cas; the expected result of clean
  7.3.3 is 25 / 31 / 2.
- Generated boot tape, CAS and WAV, with and without SIO patch: all 2560 bytes
  correct.
- Saving three records to CAS (with and without SIO patch) and to WAV (without
  it), then reading them back: correct. 1.0.1 and 1.0.2 read each other's CAS
  tapes.
- Sound while loading and while saving: identical to 1.0.1, byte for byte.
- Inspektor, Inny Swiat, Arkanoid (Turbo ROM, CAS and WAV), two Turbo Blizzard
  tapes, Arkanoid (AST, FLAC) and an MK.Turbo tape: same screen and tape
  position as 1.0.1 at every checkpoint (every 500 frames). Inny Swiat and the
  three Arkanoid tapes reach the game. The MK.Turbo tape runs to its end, then
  the self test appears, as with 1.0.1, so its loading is not confirmed.
  Single frames of one Blizzard tape differ from run to run, with 1.0.1 too.
- Appending three records behind three existing ones on CAS and WAV, with and
  without SIO patch: all six read back correctly.

Not tested for 1.0.2: macOS, Windows, real hardware, CLOAD/CSAVE from
BASIC, the remaining turbo systems.

# Earlier results: 1.0.0 on Atari800 7.3.1 (2026-12-16)

Ubuntu 24.04 x86_64, gcc 13.2, SDL 2.30, libsndfile 1.2.2, unmodified liba8cas
1.5.3, original Atari ROMs, mostly with a headless libatari800 harness. The
harness and test tapes are not part of this repository.

## Builds
SDL2 with the library and without it: no warnings. libatari800 with the
library: one warning (ULONG redefinition), built with
`make CFLAGS="-g -O2 -DNETSIO"`.

## Loading
CAS (with and without SIO patch) and WAV 44.1 kHz mono/stereo, 48 kHz 24 bit,
96 kHz 32 bit, noisy and quiet: all 2560 test bytes correct. WAV 22.05 kHz and
32 bit float: fail.

## Saving and recording
- CAS and WAV, with and without SIO patch: 3 of 3 records correct.
- CLOAD, add a line, CSAVE, then load both programs: passed for CAS and WAV in
  all SIO patch combinations.
- Recording over the start of a tape keeps the following program.
- Saving sound (audio dump): mark tone in the leader, mark and space
  alternating in the data. Not compared with real hardware.

## Turbo loading
Blizzard (CAS, WAV), Turbo ROM and AST samples reach their program or loader
screens. Screens do not prove that a game plays correctly.

## Regression
Acid800: 27 passed, 30 failed, 1 skipped (unmodified 7.3.1: 26 / 31 / 1).
MyDOS 3010 boots to its menu as in 7.3.1.

## Not tested
`scripts/build.sh` against the download servers, the GitHub workflow, Windows,
the current revision on macOS, digitised real cassettes, real hardware.
