# 2. IP catalog and integration responsibilities

| IP / subsystem | Role in the SoC | Integration questions |
|---|---|---|
| Ibex | 32-bit RISC-V CPU | Reset vector, interrupts, debug, instruction/data paths |
| TL-UL crossbar | On-chip interconnect | Address decode, host/device ports, integrity, arbitration |
| ROM controller | Protected boot ROM access | Boot address, integrity check, access policy |
| SRAM controller | Main SRAM interface | Scrambling, integrity, wipe, lifecycle permissions |
| Flash controller | Nonvolatile storage | Partition policy, scrambling, erase/program, access control |
| OTP controller | Fuse/OTP configuration | Lifecycle state, secret partitions, DAI/DIG interfaces |
| Lifecycle controller | Device lifecycle and transitions | Debug gating, escalation, transition authorization |
| Alert handler | Aggregates security alerts | Alert classes, escalation, ping, interrupt policy |
| Entropy source | Conditions raw entropy | Health tests, entropy quality, test/production modes |
| CSRNG | Cryptographic random generation | Seed path, reseed, request/acknowledge |
| EDN | Distributes entropy/random data | Consumer connections, request routing |
| AES | Symmetric cryptography | Key source, modes, data path, countermeasures |
| HMAC/KMAC | Hash and MAC acceleration | Key handling, message framing, digest validation |
| OTBN | Asymmetric/bignum accelerator | Firmware, memory access, key isolation |
| Key manager | Derives/manages hardware-bound keys | Lifecycle, software binding, versioning |
| Pinmux/padctrl | Maps internal signals to pads | Pin ownership, reset state, security policy |
| Power/clock/reset managers | System sequencing | Clock domains, reset domains, low-power transitions |
| UART/I2C/SPI/GPIO/timers | External and timing peripherals | Address map, interrupts, pad mapping |

Use the official IP catalog and top-level datasheet for the exact revision and
configuration. IP availability and maturity vary by design and release.

## Integration checklist
- Address map and register ownership are documented.
- Every TL-UL host/device connection is accounted for.
- Reset and clock domains are reviewed.
- Interrupt and alert routing is reviewed.
- Lifecycle and access-control policy is explicit.
- Memory integrity/scrambling/wipe behavior is understood.
- DFT, debug and test modes are constrained by lifecycle policy.
- IP status/maturity is checked before making a production claim.
