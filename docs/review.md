# Checks before trusting a circuit model

## Separate rise and fall

**Question.** An inverter has 18 ps falling and 46 ps rising propagation delay. Is 32 ps a safe clock-budget value?

**Answer.** Not by itself. Check which transitions the path can produce, their input slew and output load, and the corner-specific min/max arcs. Averages can be useful for rough energy-delay comparisons, not worst-case path budgets. Also separate propagation delay, measured between threshold crossings, from transition time, measured between two thresholds on one signal.

## Check hold even when setup passes

**Question.** An engineering change makes a register-to-register data path faster. Can that create a timing failure?

**Answer.** Yes. An earlier transition can break hold at the receiving register. Check minimum clock-to-Q and contamination delay against capture clock displacement and hold requirements, independent of maximum setup checks. Adding clock period does not ordinarily fix same-edge hold.

## Watch the growth of the load

**Question.** Does adding a repeat stage automatically reduce wire delay?

**Answer.** No. Buffers reduce effective distributed-RC span at a cost in gate delay and switched capacitance. A short metal segment may be faster without a buffer. Compare both paths under the same driver slew, signaling swing and receiver load.

## Read power units carefully

**Question.** A 50 fF load switched through 0.8 V at 1 GHz, once from low to high per ten cycles, consumes how much ideal dynamic power?

**Answer.** With activity defined as rising transitions per cycle, $P=\alpha C V^2 f$ gives 3.2 microwatts for that load. This excludes short-circuit current, leakage, and upstream capacitance. If your activity metric counts both edges, convert it before plugging it in.

## Simulate what the testbench observes

When replaying the [RTL lab](rtl.md), track input acceptance and output validity separately from combinational results. When running the [physical models](labs.md), vary the load or geometry assumptions and explain which trends should survive a more detailed model.
