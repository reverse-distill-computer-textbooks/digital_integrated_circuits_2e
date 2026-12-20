# From devices to systems

These notes cover the second edition (©2003) of Rabaey, Chandrakasan, and Nikolić. Start with [the chapter index](../CHAPTERS.md) or [edition and source record](references.md). Timing closure is not functional correctness: a circuit can produce the right Boolean value yet get there after its consumer sampled it.

![Three views of a digital path: device, cell and timed system](../figures/path.svg)

## Choose the model by the question

Use a gate truth table to decide whether a carry or selection signal is functionally right. Use an RC model to see why a far receiver can be slow even when the Boolean expression stays unchanged. Use characterized library arcs and extracted parasitics for timing, then validate the crossings and power assumptions under the specified corners. These are not interchangeable tools.

For instance, replacing a small inverter with a stronger one can reduce the rising edge delay to a large load while presenting larger input capacitance to its own driver. A useful experiment measures both stages and the energy spent charging upstream gates. Do not optimize a local arc if the endpoint or energy budget gets worse.

## Read and test

Work in order from [process](02.md) and [devices](03.md) to [wiring](04.md), [combinational](06.md), and [sequential blocks](07.md). Follow the clock and interfaces through [distribution and signaling](09.md) and [timing](10.md). Connect the models to [arithmetic](11.md) and [memory](12.md). Use the [Python and Rust labs](labs.md) for small model checks and the [SystemVerilog lab](rtl.md) for cycle-level behavior. The [review](review.md) separates measured behavior from modeling assumptions.
