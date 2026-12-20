# Circuit estimation labs

The two examples use dimensionless or explicitly scaled integer inputs. They are analytical learning models, not substitutes for transistor simulation, extracted timing, or library characterization.

## RC-tree first moment

[Python source](../examples/elmore.py) · [Rust source](../examples/elmore.rs)

Place an ideal step source at the root. A resistance on edge $e$ sees the sum of all grounded capacitances downstream of that edge. For target $t$, sum the resulting $R_e C_{\mathrm{downstream},e}$ terms along the path to $t$. One reverse traversal accumulates capacitance, then one forward traversal accumulates moments. The parent array must list each parent before its children; index zero denotes the root. The model excludes inductance, loops, and coupling capacitance.

For a fork with a 2-unit trunk resistor and capacitances 1, 4, and 2, the trunk contributes $2(1+4+2)=14$. The branch with a 3-unit resistor to the capacitor of 4 contributes 12, so its time moment is 26 resistance-capacitance units. The other branch affects this result through the shared trunk, even though it is not on the route to the selected sink. This moment is not generally the time of crossing a 50% threshold.

The oracle constructs each source-to-node path explicitly and finds resistances shared by the target and each capacitor; it does not use subtree accumulation. Tests cover all six parent-before-child four-node topologies and all allocations of two resistor and two capacitor choices across the three non-root nodes, for 384 fixtures.

```sh
python3 examples/elmore.py
rustc --edition=2021 -D warnings examples/elmore.rs -o /tmp/rab-elmore
/tmp/rab-elmore
```

Expected output: `elmore fixtures=384 fork_sink=26`.

## Discrete inverter-chain widths

[Python source](../examples/size_chain.py) · [Rust source](../examples/size_chain.rs)

Fix the first width at one and each later inverter's width in the set 1–4. Minimize the sum of stage fan-outs, including the final stage's fan-out into the specified external load. This is a simplified delay objective for identical inverter types and fixed stage count: a constant per-stage parasitic term would not change the optimizer. The model excludes wire capacitance, slew limits, leakage, and input rise/fall asymmetry. It is not a prescription for cell selection without library data.

Starting at the final stage, store the best suffix cost for each possible width. To extend one stage, consider each of four next widths and add current fan-out to its suffix cost. This reuses common suffixes. The exhaustive oracle instead enumerates all middle-width tuples and evaluates each complete path. Both multiply every ratio by 12, an exact integer scale since all allowed denominator widths divide 12.

For three stages driving load 16, widths 1, 2, and 4 yield fan-outs 2, 2, and 4. The total is 8, and the program reports the minimum cost rather than recovering a width assignment. The dynamic program agrees with exhaustive search for 192 combinations (stage counts 1–6, loads 1–32).

```sh
python3 examples/size_chain.py
rustc --edition=2021 -D warnings examples/size_chain.rs -o /tmp/rab-sizing
/tmp/rab-sizing
```

Expected output: `sizing fixtures=192 three_stage_load16=96/12`.
