# Tape audio

## Sources
- POKEY sound is produced by the Atari800 sound engines as before.
- Tape audio is generated from the tape itself by liba8cas and mixed into the
  output buffer. For CAS images it is synthesised from the recorded data
  (mark and space tones). For WAV files the recording itself is played.
- For stereo WAV the left channel is played, plus 5 % data-track crosstalk
  (adjustable).

## POKEY behaviour during loading
While the receiver waits for a start bit, timers 3 and 4 are held in the sound
engine (mzpokeysnd only). Before the OS enables reception, during the leader,
channels 3/4 are also muted. The latter matches a recording of a real machine
and is NOT a documented POKEY property.

## Sound while saving
The saving sound is POKEY output. With two-tone mode on (SKCTL bit 3) and the
data line high, timer 1 restarts timer 2, so only the mark tone sounds; with the
line low timer 2 restarts timer 1, giving the space tone. Clean 7.3.1 does this
only during a forced break, so both tones sounded at once and the data was
inaudible. The logic follows FUJI's serial sound code (`mzpokeysnd` only). The
data line is updated once per scanline. The tape is silent while it records.
The baud timer (channel 4, about 600 Hz) is audible as well; this has not been
compared with a recording of a real machine saving.

## Controls (Tape Management menu)
Audio track volume (50 = unity gain, default 75), mute, crosstalk, data track
sample rate. No audio is added while the SIO patch is active.

## Measurements
- Mark tone measured 5326.9 Hz (specification 5327 Hz). Space 3995 Hz is the
  library constant (short-window measurement about 4007 Hz). 600 baud.
- A recording of one real machine (lossy, from video) showed a 5288 Hz pilot
  and a pilot/data level ratio of about 0.55; volume 75 gives about 0.50.
- CAS playback uses the NTSC nominal tones also on PAL.

## Limits
No objective hardware comparison beyond the single recording above. Mechanical
noises of the 410/1010 are not emulated.
