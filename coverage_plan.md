# Coverage plan

Define measurable coverage goals before running tests. Track:
- Address decode and host/device crossbar paths.
- TL-UL request types, sizes, backpressure and error responses.
- Reset, clock and power-management state transitions.
- Interrupt and alert classes, escalation paths and acknowledgements.
- Lifecycle states and permitted/denied operations.
- Crypto algorithm/mode/key-size combinations supported by the selected IP.
- Entropy request/response and health-test outcomes.
- Secure boot valid/invalid image and key-version cases.
- Debug enabled/disabled lifecycle combinations.

Use the coverage model and reports supplied by the selected upstream DV environment.
Do not invent percentages or claim closure without report evidence.
