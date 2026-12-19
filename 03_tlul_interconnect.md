# 3. TL-UL interconnect study

TL-UL (TileLink Uncached Lightweight) is the lightweight interconnect protocol used
throughout OpenTitan IP. Learn its request and response channels, host/device roles,
handshake behavior, address decode, arbitration and integrity features.

## Study tasks
1. Identify TL-UL hosts (for example CPU or DMA paths) and devices (memory/peripherals).
2. Trace a read and write from host request through crossbar to device response.
3. Inspect how backpressure is represented and ensure request/response stability.
4. Understand bus integrity fields and how integrity failures are handled.
5. Review address-range checks and lifecycle-based access controls.
6. Identify how errors, timeouts and alert conditions are propagated.

## Verification scenarios
- Single read/write; back-to-back requests.
- Device wait states and host backpressure.
- Invalid address and denied access.
- Integrity-bit corruption and error response.
- Arbitration between multiple hosts.
- Reset during idle and outstanding transaction (where supported).
- No response loss, duplication, or reordering beyond protocol allowances.

Do not write a new bus agent from this outline alone; reuse the upstream TL-UL DV
agents, protocol assertions and documentation for the selected revision.
