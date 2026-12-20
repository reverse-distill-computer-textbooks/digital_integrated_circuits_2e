# Insert H: Validate and test manufactured circuits

## H.1 Testing a physical instance
Functional verification checks a design model; validation studies representative actual silicon; production test screens manufactured parts in a limited time. A failure needs enough context to distinguish a test setup problem from a device fault.

## H.2 Applying a test sequence
Control power, reset, clocks and inputs; collect the response and compare to predetermined expectations. Pin sampling times and record the test program version, operating conditions and part ID for diagnosis.

## H.3 Designing in test access
Controllability means setting a useful state and observability means detecting its effects. Add test modes so the normal interface need not exercise every combination just to expose one internal path.

### H.3.1 Test-mode constraints
Consider extra area, test clock domains, shift power and timing during capture. Check that the mode cannot interfere with specified normal operation.

### H.3.2 Targeted manual hooks
For a small block, a resettable force mux or observation register can isolate a hard-to-reach signal. Cover the added hook itself and document when readings are meaningful.

### H.3.3 Shift and capture
Scan chains make state elements shift in test mode and capture functional responses. Distinguish the low-speed loading shift from the controlled-speed capture; these expose different problems.

### H.3.4 Observing board connections
Boundary scan can drive or observe compatible board pins without normal functional stimulus. Check the board configuration and avoid opposing drivers; logic-level interconnect checks are not high-speed signal-integrity tests.

### H.3.5 Self-contained tests
A built-in test can generate patterns, compare responses or compact them into a signature. State the coverage model, signature aliasing risk and what a failure can localize.

## H.4 Finding useful patterns
A good pattern activates a modeled failure and propagates a visible difference to a sampled output. Optimize pattern count against coverage and tester constraints.

### H.4.1 Modeling defects
Stuck-at faults approximate a forced Boolean value; transition faults target failure to change at the chosen time. Neither represents every bridge, intermittent defect or analog failure.

### H.4.2 Automated pattern search
For a modeled fault, choose inputs that excite it, then sensitize a path to an observable node. A redundant fault may have no distinguishing pattern even when search resources are unlimited.

### H.4.3 Simulating fault coverage
Compare each modeled circuit's response with a fault-free reference; discard faults already provably detected if only coverage counts matter. State whether the denominator includes redundant and unclassified faults.

## H.5 Follow-up experiment
Enumerate stuck-at faults on an original small Boolean design, compute detection sets and find a short pattern set. Then try a deliberately redundant logic path and explain its undetectable faults.

## Worked example: observe a single internal fault
Let $y=(a\land b)\lor c$. For the AND output stuck at zero, choose $a=b=1$ to excite and $c=0$ to propagate. The expected good response is 1 and the faulty response is 0; setting $c=1$ masks the discrepancy even when excitation succeeds.

## Self-check
**Q.** Does 100% stuck-at coverage prove correct silicon operation? **A.** No. Coverage is relative to the chosen fault model and constraints.

**Q.** Do different faulty responses always yield different signatures? **A.** No. Compaction can alias, which is why signature width and test assumptions matter.
