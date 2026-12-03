# Receiver diagnostic checkpoint — 2026-12-03

## Latest results
User-reported short RTL tests at nominal 48 kHz: both standard I2S and left-justified variants returned 512/512 rising and falling BCLK edges, completion token, and 16 DIN transitions each. Configuration FIFO1 = [8,1,4096,4] (total frames, oscillator half-period, amplitude, silent frames). Expected PCM per channel: 0,0,0,0,+4096,-4096,+4096,-4096. Exact PCM and timing verification remain pending. No new physical playback result.

Latest extracted payloads:
- i2s.bin 300 bytes SHA256 0038cc905df794f89c7da8d845539b253fb03ec3505e40ffa7372cc09934b46b
- lj.bin 284 bytes SHA256 1116ea77e789631b1a5368454ca41c834d656b6115710004046d1516aa4df2aa

## History
Original fixed 1600-frame preamble stalled at exactly 102400 rising edges, 102399 falling edges, no completion, at 48 kHz in both formats. Short configurable-preamble candidate completed but DIN stayed zero. Subsequent simplified candidate was initially tested against stale extracted binaries (10:31 versus linked executable 10:58). Automatic extraction from linked ELF before each short test now avoids that workflow error. Latest DIN activity is encouraging but does not prove exact samples or establish root cause of original stall.

## Local firmware changes
xous-recovery: preserve original i2s_autonomous_kernel.rs and physical BaoScope regression; separate i2s_receiver_kernel.rs and i2s_receiver_lj_kernel.rs; i2s_audio.rs mode selection, receiver playback, four FIFO words, amplitude 1..32767, two seconds plus 1600 silent frames; console i2sclock receiver i2s|lj RATE PEAK. Simplified preamble uses x4 = total minus preamble; x11 starts zero; at frame start when x8 == x4 load x11=x10 and reset x12=x9; oscillator runs even during silence. Validate preamble <= total in future. LJ omits one-bit right shift. Explicit pad settings for experimental modes only: PC8/10/11, pullup disabled, slow slew disabled, Drive2mA, other settings unchanged. Settings persist after unmapping; restore in production.

IOX audit: SetOnly maps AF1 and PIOSEL only, not electrical settings. ClearOnly inverts selection; !PIN_MASK selects three audio pins. Port B mapping discrepancy: bulk maps pin directly, individual helper uses 15-pin; Port C agrees pin+16. Do not copy global Overwrite from Triangel. Suspected short/heating unresolved; do not power-test until checked.

## Resume
From bio-sim run python3 sw/i2s_receiver/test_short.py (automatically invokes extract.py), then decode GPIO monitor snapshots at rising BCLK edges, 32-bit slots, offset 1 for I2S and 0 for LJ; compare all 16 channel samples per mode to expected sequence above. Run python3 sw/verify_i2s_timing.py receiver-short-matrix/i2s-48000.log and same for lj. Check continuity across frame boundaries. Test short preambles at other rates and zero preamble before longer test. Full 1600-frame revised preamble unverified. Only after validation and electrical safety check consider flashing. Preserve i2sclock capture regression. No bootloader changes.

## Reproducibility limitation
This checkpoint records the conversation and reported results, not a byte-for-byte snapshot of the user's local Mac. Local Xous sources, simulator modifications, scripts, binaries and raw logs must be archived or committed from that machine. Do not claim they are present in this repository solely because this report exists.
