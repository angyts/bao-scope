# Reference implementations: Triangel

## Sources
- [Triangel ear audio wrapper](https://github.com/rowr111/triangel/blob/main/firmware/ear/src/audio.rs) (observed blob e7adafc7af5e002a329fae78fc98e0a4ca76cec9).
- [Generated BIO assembly](https://github.com/rowr111/triangel/blob/main/firmware/ear/src/i2s_bio.rs).
- [Pinned C source](https://github.com/rowr111/bio-sim/blob/3913e7275ab4441c8fce7c10315685d468da93ef/sw/i2s/main.c).
- [Microphone regeneration guide](https://github.com/rowr111/triangel/blob/main/docs/how-to/regenerate-the-mic-program.md).

Triangel is a documented physical Dabao/Xous audio-reactive installation using an ICS43434 microphone, not a speaker transmitter. Its nominal quantum is 6.144 MHz, BCLK 3.072 MHz, WS 48 kHz, 64 clocks per stereo frame, 24-bit microphone data. PB1=BCLK, PB2=SD input, PB3=WS. BaoBAB instead uses PC11=BCLK, PC8=DIN output, PC10=WS.

## Differences worth testing
- Triangel explicitly calls IoxHal.setup_pin with GPIO function and direction before BIO routing. BaoBAB currently relies on BIO mapping and BIO direction writes. Audit electrical configuration and test explicit output initialization under the existing resource grant; do not overwrite unrelated pins.
- Triangel starts BCLK and WS high, then changes WS and lowers BCLK after a quantum. BaoBAB starts both low. Compare startup traces and test the alternative startup independently.
- Triangel uses separate x22 set and x23 active-low clear operations, rather than whole masked x21 writes. Compare edge timing in RTL; neither approach is inherently proven superior.
- Triangel uses Overwrite IO configuration; do not blindly copy this global operation into a shared system. Audit inversion, synchronization and snapshot settings.
- Triangel uses FIFO room events and drops samples rather than stall clocks. For playback, investigate nonblocking sample availability and zero-fill underruns; autonomous playback already avoids refill starvation.
- Triangel discards 100 ms of startup microphone data. A silent playback preamble is a separate hypothesis, not a proven amplifier requirement.

## Next steps
Preserve the physical BaoScope regression. Validate linked receiver kernels with I2S and left-justified framing, startup and continuity. Audit explicit IOX configuration against local HAL before changing it. Measure physical signals with BaoScope, recognizing its rising-edge capture and timing resolution limitations. No claim that microphone success proves MAX98357A playback. No code copied or hardware tests performed in this documentation commit.
