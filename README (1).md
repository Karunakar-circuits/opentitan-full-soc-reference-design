# OpenTitan – Full SoC Reference Design Study Project

A structured learning and verification companion for the open-source OpenTitan
silicon Root of Trust ecosystem. It covers SoC architecture, IP integration,
security architecture, RTL methodology, verification planning, and reproducible
upstream setup.

> Scope: This ZIP is an educational project workspace, not a copy of the complete
> OpenTitan source tree and not a claim that a silicon-ready design has been built
> or verified here. Fetch the official repository and follow the instructions for
> the exact revision used.

## Quick start
1. Install Git and the tools required by the selected OpenTitan revision.
2. Run `chmod +x scripts/*.sh`.
3. Run `./scripts/get_opentitan.sh`.
4. Read `upstream/README.md`, `upstream/doc/README.md`, and the official tool setup docs.
5. Use the official build/test flows documented by that checkout. OpenTitan uses
   Bazel and a project-managed toolchain; commands and targets can evolve.
6. Record exact commit, tool versions, commands, logs, test results, and waveform
   evidence under `results/` and `waves/`.

## Main study areas
- Earl Grey discrete secure microcontroller architecture.
- Darjeeling integrated Secure Execution Environment architecture.
- Ibex CPU, TL-UL interconnect, memory and peripheral integration.
- Security IP: entropy source, CSRNG, EDN, AES, HMAC, KMAC, OTBN, key manager.
- Security infrastructure: OTP, lifecycle controller, alert handler, ROM controller.
- Secure boot, provisioning, attestation, ownership transfer and lifecycle.
- IP-, core- and chip-level DV; assertions, formal, coverage and security verification.

## Official resources
- Repository: https://github.com/lowRISC/opentitan
- Documentation: https://opentitan.org/documentation/
- Product architecture: https://opentitan.org/book/doc/productarchitecture.html
- Verification methodology: https://opentitan.org/book/doc/contributing/dv/methodology/
- Security model: https://opentitan.org/book/doc/security/specs/

## Project tree
`docs/` architecture and security guides; `rtl/` assertion examples; `tb/` testbench
starter; `verification/` matrices and plans; `scripts/` upstream checkout helpers;
`results/` report templates; `waves/` capture guide; `software/` firmware test plan.
