# 1. Full SoC architecture

## OpenTitan at a glance
OpenTitan is an open-source silicon Root of Trust (RoT) ecosystem. It provides
reusable hardware IP and complete top-level designs. The two important top-level
families to compare are **Earl Grey**, a discrete secure microcontroller, and
**Darjeeling**, an integrated Secure Execution Environment intended to be embedded
within a larger SoC or chiplet system.

## Earl Grey conceptual architecture
The Earl Grey top-level is commonly understood in functional domains:

- **High-speed domain:** Ibex CPU subsystem, interrupt controller, ROM, main SRAM,
  debug support, TL-UL crossbar, and cryptographic/security accelerators.
- **Peripheral domain:** OTP/fuse controller, lifecycle controller, alert handler,
  UART, timers, GPIO, I2C, SPI device and pattern-generation peripherals.
- **Always-on domain:** power manager, clock/reset manager, retention SRAM,
  always-on timers, pinmux/pad control and system reset functions.
- **Memory and storage:** ROM, SRAM, flash controller and OTP-backed configuration.
- **Security services:** entropy source, CSRNG, EDN, AES, HMAC, KMAC, OTBN and key manager.

## Darjeeling
Darjeeling adapts the OpenTitan Root of Trust concept for integration into a larger
system. Study its SoC-facing integration wrapper, mailbox interfaces, access-control
boundaries, debug controls, and shared resources. Do not assume Earl Grey and
Darjeeling have identical top-level interfaces or IP inventories.

## Conceptual integration diagram
```text
       +---------------------------------------------+
       |               OpenTitan SoC                 |
       |                                             |
       |  +---------+     +-----------------------+  |
       |  |  Ibex   |---->| TL-UL interconnect    |  |
       |  |  CPU    |     +---+---+---+---+-------+  |
       |  +---------+         |   |   |   |          |
       |                   ROM  SRAM OTP  Peripherals|
       |                       |                       |
       |          +------------+-------------+        |
       |          | Security & crypto services|       |
       |          | AES HMAC KMAC OTBN KeyMgr |       |
       |          | Entropy CSRNG EDN         |       |
       |          +---------------------------+        |
       |                                             |
       |  Lifecycle | Alert Handler | Power/Clock    |
       +---------------------------------------------+
```
This is a study-level diagram, not a complete pin-accurate netlist.

## Architecture exercises
1. Find the actual Earl Grey top-level and draw the bus hierarchy.
2. Trace CPU instruction fetch from ROM and a data access to a peripheral.
3. Identify which blocks are always-on and why.
4. Compare Earl Grey and Darjeeling integration boundaries.
5. Document reset, clock, interrupt, alert and power-management paths.
