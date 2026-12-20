# Insert F. Synthesis translates intent into cells

## Write the constraints with the RTL
Synthesis elaborates an RTL description, rewrites logic, and maps it onto a qualified library. Clocks, I/O arrival times and loads, and genuine timing exceptions define what the optimization is trying to satisfy. Avoid broad exceptions that hide unsolved paths.
## Review the mapped result
Compare behavior before and after mapping, accounting for reset and any deliberate transformations. If slack is inadequate, examine whether the critical path comes from expression structure, fanout, unconstrained I/O, or physical distance rather than immediately changing clock targets.
## Worked example
An eight-way priority selector and an eight-way one-hot reduction can return identical data under a proven one-hot enable contract. In the presence of multiple enables their meanings differ. Replacing one with the other needs a verified contract, not just a faster synthesis report.
## Self-check
**Does successful equivalence imply timing closure?** No. It checks modeled behavior, whereas static timing and extracted interconnect address whether signals arrive in the required windows.
