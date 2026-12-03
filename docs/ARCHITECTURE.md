# Architecture

## Capture contract

Observer reads x21 and x31 only; it must not write GPIO mask, direction or output registers until their per-core/shared semantics have been audited. x31 lower 30 bits are a candidate timestamp counter; confirm units and wrap on silicon. Reserve x16–x31 from ordinary register allocation. Capture finite records in local memory or bounded FIFO, with explicit overflow reporting. Do not assume FIFO writes are nonblocking.

First experiment: one transmitter toggles a single already-claimed pin; observer reads the same pad. Verify whether Xous can grant a second core without granting duplicate pin ownership. If not, use a single resource grant with two cores, subject to HAL audit. No bypass of ownership.

## Host trace format

CSV header: tick,gpio. Each row is a timestamp and full sampled GPIO word (decimal or 0x-prefixed). Include initial state. Ticks must be monotonically increasing after wrap normalization. Tick frequency and sampling uncertainty are separate metadata. A trace is not proof of every edge unless sampling bandwidth and overflow are established.

## I2S

Decode on BCLK rising edges. Detect WS transitions, skip the first sampled bit after each transition for Philips I2S, and decode the next 16 bits MSB first. Require 32 rising edges between successive WS transitions for 32-bit slots. Ignore incomplete startup and trailing slots, but report their existence. Compare against independently specified signed PCM. Use distinct channel patterns to detect swaps. Verify clock periods separately; decoder alone is not a timing compliance certificate.

## Gates

- Source audit of RTL and HAL at actual local revisions.
- Single-pin simulation with observer noninterference and bounded timeout.
- Physical low-frequency capture and counter calibration.
- I2S capture at 16 kHz, nominal BCLK 1.024 MHz.
- Compare captured PCM and timing with simulator and receiver requirements.

Do not infer analog voltage, external wiring integrity or amplifier health from internal pad readback. No firmware implemented yet.
