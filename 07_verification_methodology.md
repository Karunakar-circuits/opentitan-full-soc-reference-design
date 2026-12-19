# 7. OpenTitan verification methodology

OpenTitan verification is organized at multiple levels:
- **IP-level DV:** focused stimulus, scoreboards, assertions and coverage for individual IP.
- **Ibex/core-level DV:** processor verification using the core's own environment.
- **Chip-level DV:** integration tests ensuring IPs work together in the complete SoC.
- **Formal property verification:** proofs for selected properties under explicit assumptions.
- **Security verification:** countermeasure checks, negative tests and security-focused analysis.

## Verification plan
1. Establish a clean baseline at a recorded upstream commit.
2. Run official lint and elaboration/build checks.
3. Run IP-level unit and regression tests for selected blocks.
4. Run CPU/core tests and software-driven chip tests.
5. Run security countermeasure and negative tests.
6. Collect functional and code coverage.
7. Run formal checks where the upstream flow supports them.
8. Review failures and archive all evidence.

## Security-focused scenarios
- Unauthorized register access and lifecycle-gated access.
- Bus integrity fault and malformed transaction.
- Alert generation, escalation and ping response.
- Entropy health-test failure and consumer error propagation.
- Invalid boot signature / corrupted boot image.
- Illegal lifecycle transition request.
- Debug request in disallowed lifecycle state.
- Memory integrity error and secure wipe behavior.

## Evidence requirements
Archive exact commands, tool versions, random seeds, test names, logs, coverage
reports, assertion summaries, and source commit. Do not claim pass rates without
actual generated reports.
