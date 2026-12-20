# Insert G: Verify the design before fabrication

## Connect intent to checks
Write executable properties for externally visible contracts, such as exactly one response for each accepted transaction. Use directed simulation for boundary scenarios, randomized sequences for combinations, and formal checks for reachable counterexamples under stated assumptions. Review assumptions for vacuity.

## Compare at the right abstraction
Compare RTL, synthesis output and a reference at agreed boundaries. If either implementation retimes or pipelines, cycle-by-cycle equality may be inappropriate; use transaction alignment or an explicit latency map.

## Worked example: two-entry queue
Define occupancy after an edge as previous occupancy plus accepts minus retires. In a full queue, allow a new accept only if the same edge removes an item (or intentionally forbid it). Check the occupied range, ordering using unique tags, and a cover trace that fills and drains the queue. A range proof alone cannot distinguish swapped outputs.

## Self-check
**Q.** Is no counterexample in a ten-cycle run a proof? **A.** Only of the bounded claim; deeper runs or induction are needed for an unbounded claim.

**Q.** Does logic equivalence check manufacturing defects? **A.** No. It checks equivalence of models; fabricated parts need separate tests.
