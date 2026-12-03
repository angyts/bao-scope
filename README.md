# BaoScope

Turn Baochip into its own logic analyser. AKA the poor man's oscilloscope. Happens when you need to implement audio but you actually don't have an oscillscope.

Experimental on-chip digital signal capture and protocol verification for Baochip-1x using BIO. First application: diagnose silent MAX98357A I2S playback on BaoBAB.

## Status

Design stage. No capture firmware or physical capture results yet. This is a digital pad observer, not an analogue oscilloscope.

## First milestone

Use a transmitter and a separate read-only BIO observer to capture BCLK, WS and DIN with timestamps. Compare physical observations with RTL simulation and an independent I2S decoder. Start with a single GPIO square wave to establish readback semantics, counter units, sampling bandwidth and resource ownership before attempting I2S.

## Safety and scope

Never change direction, mux or output state from the observer. Verify shared pin observation in RTL and Xous resource manager before claiming resources. Bound capture duration, storage and polling; stop and release resources on all paths. No bootloader changes. Stop hardware tests if abnormal heating occurs.

Internal digital readback cannot certify voltage thresholds, analogue edge quality, wiring at a remote receiver or amplifier health.

## Roadmap

1. Audit pinned upstream RTL, register semantics and Xous ownership.
2. Simulate bounded read-only capture with known transitions.
3. Validate on silicon at low frequency.
4. Capture autonomous I2S at 16 kHz and compare independent decoding.
5. Add VCD export, SPI, I2C, UART and PWM decoders.

See [architecture](docs/ARCHITECTURE.md) and [reference decoder](tools/decode_i2s.py).

## References

- https://github.com/baochip/bio-sim
- https://github.com/betrusted-io/xous-core
- https://github.com/angyts/BaoBAB
- https://www.nxp.com/docs/en/user-manual/UM11732.pdf
- https://www.analog.com/media/en/technical-documentation/data-sheets/MAX98357A-MAX98357B.pdf
