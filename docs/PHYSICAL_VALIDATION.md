# First physical silicon validation

2026-12-03, user-reported Xous console output from `i2sclock capture`.

- TX Core0, observer Core1; HAL fclk 700000000 Hz; TX quantum 2046784 Hz.
- Capture status 0x5C0E0001; TX completion 0xA0D10C01.
- 256 captured rising edges; BCLK period min 675 and max 698 counter ticks; estimated BCLK 1023362 Hz; inferred LRCLK 15990 Hz.
- Four stereo frames: +512/+512, -512/-512, +512/+512, -512/-512. All eight PCM samples passed. Core ID and BCLK snapshot validation true. Console reported resources released.

This establishes successful physical digital readback for a short autonomous transmission. Timing summaries match the earlier injected reference at reported precision, not a raw trace comparison. Absolute frequency depends on HAL clock and counter calibration. Capture is rising-edge only, does not establish setup/hold, analog signal integrity, external amplifier input voltage, startup lock, or long-duration continuity. Audible output remains unresolved. Next diagnostic: bounded receiver startup/format tests, silent preamble, distinct channels, and amplifier enable/supply audit. Avoid high amplitude or sustained testing if abnormal heating occurs. Local Xous wrapper and raw capture logs are not included in this commit.
