# 8. Toolchain, build, simulation and debug

OpenTitan has a project-managed tool flow. Follow the official setup guide and
tool versions associated with the checked-out revision. The repository uses Bazel
and project-specific scripts; exact command targets can change.

## Typical workflow
1. Clone official repository.
2. Read README and tool setup docs.
3. Install/bootstrap the supported toolchain.
4. Inspect documented Bazel targets and available test suites.
5. Build/lint selected IP or top-level target.
6. Run simulation/regression using supported simulator.
7. Preserve logs and generated artifacts.
8. Open VCD/FST with GTKWave or the viewer used by the flow.

## Debugging checklist
- Confirm exact commit and configuration.
- Check elaboration and parameter values.
- Inspect reset release and clock enable.
- Trace TL-UL request/response handshakes.
- Check interrupt and alert routing.
- Inspect lifecycle state and access policy.
- Correlate software logs with hardware waveforms.
- Minimize failing test and preserve seed/reproducer.

Do not copy generic commands from old tutorials without checking the current
upstream documentation.
