# 9. Suggested project execution plan

**Phase 1 – Orientation:** OpenTitan mission, repo structure, documentation, tool setup.

**Phase 2 – SoC architecture:** Earl Grey and Darjeeling block diagrams, domains,
bus hierarchy, address map, clock/reset and interrupt map.

**Phase 3 – IP deep dive:** Ibex, TL-UL, ROM/SRAM/flash/OTP, lifecycle, alert handler,
entropy/CSRNG/EDN, crypto engines and key manager.

**Phase 4 – Security analysis:** secure boot, key hierarchy, lifecycle, debug policy,
threat model, fault/side-channel countermeasures.

**Phase 5 – Verification:** choose one IP and one chip-level path; create a test matrix,
run upstream tests, add assertions, inspect coverage and waveforms.

**Phase 6 – Report:** archive reproducible results and clearly state limitations.

## Suggested demonstrator
Trace a software-controlled peripheral read/write from Ibex through TL-UL to a
memory-mapped IP, then observe the response and interrupt path. As a security
extension, investigate a denied access or integrity-error path using upstream
verification infrastructure.
