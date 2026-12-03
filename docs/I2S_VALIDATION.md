 confirmed by user terminal output, 2026-12-03.

Observer source: 1901e34f7e369f80883ac39ea5649f4bb64ae93a. Rust integrated assembler, RV32IMAC target, .option norvc, extract relocation-free .text. Payload 164 bytes, SHA256 f56f827bd74c31b9d9a0b767b16b9afb38e0740400fc37dd9e5a25d4a5132d3b.

Injected reference: core 1, nominal 700 MHz, half-period 342 ticks, first slot starts at cycle 10000. Four stereo frames: 5555/AAAA, 1234/FEDC, 7FFF/8000, 0001/FFFF. Serialize 16-bit words into upper bits of 32-bit slots, delay entire wire stream by one bit relative to WS. Capture 256 rising edges. FIFO0 exports status 0x5c0e0001, count 256, 512 record words. All eight PCM words matched. BCLK period min 675, max 698, mean 684.0196078431372 ticks; nominal inferred frequency 1023362 Hz. Decoder assumed known start and fixed slots. No physical capture yet.

Next: explicitly loop driven GPIO24/26/27 outputs to simulator inputs; run autonomous TX core 0 and observer core 1 concurrently. Verify capture against independent GPIO monitor, then integrate a single two-core resource grant in Xous. Digital observation cannot certify analog signal integrity.
