# Initial RTL calibration

User-reported results, 2026-12-03. Observer capture.S at afe7feefba9c40b54cd04237ce140f1b3aeb814d. Simulator nominal fclk 700 MHz, core 1, GPIO27, 32 injected transitions. No physical silicon capture yet.

| Hz | Edges | Expected interval ticks | Min | Max | Max absolute error ticks |
|---:|---:|---:|---:|---:|---:|
|1000|32|350000|349995|350018|18|
|10000|32|35000|34987|35010|13|
|100000|32|3500|3500|3500|0|
|250000|32|1400|1384|1407|16|
|500000|32|700|694|717|17|
|1000000|32|350|349|372|22|
|1024000|32|342|326|349|16|
|2000000|32|175|165|188|13|
|3072000|32|114|96|119|18|
|5000000|32|70|50|73|20|
|10000000|incomplete|||||
|20000000|incomplete|||||

Initial 100 kHz capture returned success 0x5C0E0001 and 32 timestamps with core ID 1. All intervals exactly 3500 ticks; offset from simulator monitor cycle was 44 ticks, including unknown counter-origin offset. Do not interpret as absolute latency. All ten complete cases passed count/status/core-ID checks, not a separate timing tolerance. Incomplete exports may reflect insufficient simulation time to reach timeout. Periodic stimulus at one phase per rate does not prove general bandwidth. Observed maximum interval error 22 ticks (~31.4 ns nominal), so this observer cannot certify 10 ns setup/hold. Prefer endpoint/aggregate frequency estimates rather than median half-period alone. Next: capture timestamp and GPIO state on BCLK edges, independent I2S decode, validate with injected reference then physical two-core test. No physical or analogue claims.
