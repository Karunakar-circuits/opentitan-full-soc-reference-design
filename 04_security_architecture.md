# 4. Security architecture and threat model

OpenTitan aims to provide a hardware Root of Trust. Security must be considered across
hardware, firmware, manufacturing, provisioning, lifecycle and system integration.

## Security building blocks
- **Secure boot:** immutable/anchored ROM verifies the next boot stage; each stage
  authenticates the next stage in the chain.
- **OTP and lifecycle:** configuration and lifecycle state control debug, key use,
  memory access and manufacturing/ownership transitions.
- **Key manager:** derives hardware-bound keys with software binding and key versioning.
- **Entropy source / CSRNG / EDN:** entropy acquisition, conditioning/generation and
  distribution to consumers.
- **Cryptographic accelerators:** AES, HMAC, KMAC and OTBN.
- **Alert handler:** aggregates security alerts and applies configured escalation policy.
- **Memory protections:** scrambling, integrity checking and secure wipe where supported.
- **Debug controls:** debug availability is restricted according to lifecycle policy.

## Threat-model exercise
For each asset, identify attacker capability, trust boundary, countermeasure,
verification evidence and residual risk:
- Root keys and device identity.
- Boot ROM and firmware authenticity.
- Entropy and cryptographic state.
- Lifecycle configuration and debug authorization.
- SRAM/flash/OTP contents.
- Bus transactions and peripheral register access.
- Fault injection, side-channel leakage and glitching.

## Secure design principles
- Least privilege and explicit access control.
- Defense in depth and independent checks.
- Fail-safe response to integrity/security failures.
- Secret minimization and controlled key lifetimes.
- Clear separation of test, manufacturing and production modes.
- Security assertions and negative testing, not only happy-path tests.

This is educational material, not a complete threat model or security certification.
