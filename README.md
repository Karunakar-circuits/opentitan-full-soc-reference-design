# Waveform capture guide

No fabricated waveform is included. Capture waveforms from actual upstream simulation.

Suggested signals depend on the selected test and top:
- clock, reset, power/clock enables
- TL-UL host/device request and response handshakes
- CPU fetch/retire or trace signals
- memory request/response and integrity error
- interrupt and alert signals
- lifecycle state and debug gating
- entropy/CSRNG/EDN request/valid handshakes
- crypto command/data/done interfaces

Annotate each waveform with commit, test name, configuration, simulator and cycle range.
