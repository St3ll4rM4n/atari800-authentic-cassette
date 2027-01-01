# Changelog
## 1.0.2 - 2027-01-01
For Atari800 7.3.3 (tag `ATARI800_7_3_3`). For 7.3.1 use release 1.0.1.

### Changed
- Updated to Atari800 7.3.3.

### Fixed
- Builds with liba8cas and `--without-sound` compile for the SDL targets (the tape menu used sound settings that do not exist there).
- CAS recording: no empty `fsk ` chunk is left at the end of the tape.

## 1.0.1 - 2026-12-18

### Fixed
- `m4/a8cas.m4`, `configure.ac`: `HAVE_LIBA8CAS` is now defined only when liba8cas is really found and works. Before, the C code could be built with the define set and without the library.
- Read-only tape images (file permissions, read-only media) are accepted as tapes.
- WAV recording: a corrupt WAV header can no longer make the recorder generate gigabytes (sample rate and channel count are limited).
- Tape audio mixing: the audio buffer is never written past its end after a long stall or a loaded state.
- Turbo writing: the PWM encode parameter is passed to the library when set.
- Builds with `--without-sound` link again (the tape sound hooks are empty when no sound code is built).

## 1.0.0 - 2026-12-16
First public version, for Atari800 7.3.1. Port by St3ll4rM4n.

- Cassette emulation of the FUJI-modified Atari800 5.2.0 on the external
  liba8cas library: tape sound, audio and image formats, turbo loading
- CAS and WAV recording keeps the tape before and after the recorded stretch
- Correct two-tone sound while saving
- Fixed a CPU crash of clean 7.3.1 during tape boot with the SIO patch and the
  built-in AltirraOS
