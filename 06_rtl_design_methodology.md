# 6. RTL design methodology and quality

OpenTitan uses a constrained SystemVerilog feature set and project style guidance.
Its design methodology emphasizes documented IP interfaces, comportability, lint,
formal checks, simulation, review and hardware security guidelines.

## RTL review checklist
- Use `always_ff` and `always_comb` consistently with the project style.
- Use nonblocking assignments in sequential logic.
- Ensure complete combinational assignments; avoid unintended latches.
- Make reset polarity, synchronization and reset values explicit.
- Size constants and casts; review signed/unsigned arithmetic.
- Document assumptions on clock, reset, power and security state.
- Review CDC/RDC and cross-domain handshakes.
- Avoid secret-dependent control/data leakage where relevant.
- Ensure error paths fail safely and trigger intended alerts.
- Run the official formatter, linter and static checks for the selected revision.

## Design review questions
1. What assets does this IP access or protect?
2. What happens on malformed input or protocol integrity failure?
3. What is the reset and lifecycle behavior?
4. Are outputs stable under backpressure?
5. Are security alerts generated and routed correctly?
6. Are all parameters and configurations covered?
7. What formal properties capture the intended invariant?
