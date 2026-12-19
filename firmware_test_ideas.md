# Firmware-driven chip test ideas

Use the official OpenTitan software build and chip-level test infrastructure.
Possible educational tests:
- Read/write a documented UART or GPIO register.
- Exercise timer interrupt and handler.
- Verify a peripheral access through the CPU's bus path.
- Exercise supported crypto peripheral through official driver/API.
- Verify expected access denial in a locked lifecycle configuration.
- Validate boot-stage handoff using supported test images.

Build with the toolchain and targets from the exact repository revision. Do not
write arbitrary physical addresses; use the generated register headers and datasheets.
