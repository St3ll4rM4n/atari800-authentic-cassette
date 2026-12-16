# Compatibility

Verified means the loaded data was compared, or the loaded program's screen was
seen. Screens do not prove that a game plays correctly.

## Standard tapes (600 baud)
| Format | Load | Save |
|---|---|---|
| CAS | verified, byte compare, SIO patch on and off | verified |
| WAV 44.1 kHz 16 bit mono/stereo, 48 kHz 24 bit, 96 kHz 32 bit, quiet, noisy (synthetic) | verified | 16 bit mono output verified |
| WAV 32 bit float | does not load: reads as silence (liba8cas 1.5.3) | - |
| WAV 22.05 kHz | does not load (decoder needs at least 31960 Hz) | - |
| Inspektor (CAS, multi-stage loader) | title screen reached | - |
| Digitised real cassettes of standard tapes | not tested | - |
| HEX, FSK, FLAC, Ogg Vorbis (converted from the test tape), raw | verified, byte compare | blank HEX/raw creation only |

## Recording standard tapes

CAS and WAV images are recorded like on a tape recorder:

- Recording starts where the tape stands (after CLOAD: behind the program just
  loaded). Everything before that point is kept.
- Only the stretch of tape that passes the head while recording is replaced.
  What lies further on stays. A recording that runs past the end makes the tape
  longer. As on a real tape, a longer program recorded over a shorter one
  destroys the beginning of whatever follows.
- To append to a tape, first move to its end (load the last program, or use
  the position slider). To overwrite from the start, rewind (Backspace on the
  position entry).
- While Record is on and the motor runs, the tape is written over even if the
  computer sends nothing (that records the mark tone).
- The image is updated when the motor stops, Record is switched off, the tape
  is moved, ejected or the emulator quits. A crash in the middle of a save
  loses that recording only.
- Saving needs "Record: yes" in Tape Management (the SIO patch, on by default,
  switches it on by itself and saves at once, without tape sound). To hear the
  saving, run without the SIO patch (`-nopatch`). What is heard is the POKEY
  two-tone output; the tape itself is not heard while recording.
- After the motor stops the tape is treated as running on for 30 ms, so that
  recording right after CLOAD does not cut off the record just read.
- In WAV files the new part is written as a clean sine at 5327/3995 Hz, on all
  channels, at the file's sample rate and format. If the recording runs past
  the end, chunks stored after the audio data are dropped.
- While recording, temporary files (`.rectape`, `.newtape`) are created next to
  the image, so its directory must be writable.
- Turbo (PWM) saving and HEX images are not handled this way: liba8cas writes
  them directly, and everything after the current position is lost.
- liba8cas 1.5.3 (unchanged) never returns from its write-with-audio call on a
  CAS or HEX image opened from disk, so the emulator does not use that call and
  writes through `A8CAS_write`.

## Turbo (loading, `-nopatch`)
| System | Loader used | Result |
|---|---|---|
| Turbo Blizzard | `atares_phoenix_1.0.rom` (`-cart-type 40`, menu 4 or 7) | CAS and WAV samples load |
| Turbo ROM | `turbo_rom_plus.rom` (`-cart-type 39`, OPTION) | arkanoidll CAS and WAV load |
| AST | AST Utility XC12 cartridge (8 KB Phoenix, type 39; OPTION at boot, key 1, Space) with `-tape-turbo ast` | three FLAC tapes (Arkanoid, Jump!, Tiger Attack) load to the game screens, as in FUJI 5.2.0 |
| ATT | the same AST cartridge, `Pitfall1_ATT1.hex` | the tape is read to the end, then a blank screen; same in FUJI 5.2.0; inconclusive |
| KSO Turbo 2000 (`2000stick`) | "KSO Turbo2000 WZab 2T12" loader (XEX, `-run`) | the loader starts and begins reading in turbo; loading never completes (River Raid WAV, `sonix49` WAV), same for River Raid and `sonix49` in FUJI 5.2.0; not working or unverified |
| MK.Turbo | loader at the start of the tape (`unknown_1_A.wav`) | the first program's title screen is reached, as in FUJI 5.2.0 |
| Turbo 2000 (`sonix49`, IWAN 2000 loader) | on the tape | loader starts, but its L and S commands do not start loading; same in FUJI 5.2.0; inconclusive |
| UM, Hard, Turbo 2000 variants, 6000, TapeWiz, Super Turbo, Auto Turbo, Czech systems | none | selectable, not verified |
| Turbo saving | - | does not work: Blizzard Copy 2.0 writes nothing, the same in FUJI 5.2.0 |

The cartridges are on the A8CAS page at arus.net.pl.

Difference seen: on two Blizzard WAV samples (skarbek, black B) with loader
menu 7 this build loads the first program, while FUJI 5.2.0 asks about another
file. The cause is unknown.

## Known limits
- Tape position and serial state are not stored in emulator save states (same
  as 7.3.1 for the tape).
- FUJI also refreshes the POKEY timers on writes to STIMER. Ported onto the
  7.3.1 timer code this broke Turbo Blizzard loading, so it was left out.
- Atari 800 with `-boottape` does not boot (same in clean 7.3.1).
- Emulator save states during tape recording are incomplete.

## Test conditions
Load and save results above were obtained with original Atari ROMs (XL OS
rev. 2, OS-A PAL, BASIC C), not with the bundled AltirraOS. Turbo loading was
not verified with AltirraOS.
