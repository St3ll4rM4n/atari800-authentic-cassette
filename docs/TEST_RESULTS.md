# Test results (2026-12-16)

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
