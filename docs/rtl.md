# RTL lab: pipelined carry selection

Related topics: [sequential design](07.md) and [arithmetic circuits](11.md). This original 8-bit unsigned adder illustrates how computing both high-half cases in parallel trades hardware for a shorter potential carry path. It also demonstrates why the arithmetic and the associated valid bit must cross the same register boundaries.

## Datapath and interface

At rising edge $n$, if `in_valid` is high, stage one records the 5-bit low-half sum and the two 5-bit high-half sums (assuming carry-in zero and one, respectively). At edge $n+1$, stage two uses the recorded low-half carry to pick the high result and appends the low four sum bits. The 9-bit output preserves the final carry. For example, adding `0xFD` and `0x07` produces low result 20, chooses the incremented high result 16, and gives `0x104`.

The interface accepts one input per cycle without backpressure. `out_valid` identifies the result one rising-edge interval after acceptance; data may hold its old value when invalid. Active-high synchronous reset takes priority over input and flushes both stages.

- [Datapath source](../examples/carry_select.sv)
- [Self-checking testbench](../examples/carry_select_tb.sv)

## Run and interpret

Run from the repository root with Icarus Verilog 12.0 or compatible:

```sh
iverilog -g2012 -Wall -s carry_select_tb -o /tmp/carry_select.vvp \
  examples/carry_select.sv examples/carry_select_tb.sv
vvp /tmp/carry_select.vvp
```

```text
carry_select checked=65537 bubbles=260 resets=2
```

The testbench checks all 65,536 operand pairs and one extra result before reset using a widened full addition, not the split datapath. It tests back-to-back transactions, invalid bubbles, flushing an in-flight token, and the priority of reset over a simultaneous valid input. Comparisons use four-state inequality so unknown bits cannot pass as a valid result.

This is functional simulation. It is not a speed, energy, synthesis, or timing signoff result. The two high-half expressions may be factored together by synthesis. For a physical comparison against another design, map both to the same library, apply the same timing constraints and input/output loads, and inspect the resulting path and area reports.
