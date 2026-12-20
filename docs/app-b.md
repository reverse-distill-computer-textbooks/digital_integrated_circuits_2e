# Insert B. Make circuit simulation falsifiable

## Build the smallest bench that answers the question
Specify process models, power rails, input slew, load, and body connections. Run DC analysis for transfer and noise margins; use transient analysis for delay and energy. Define reproducible reference crossings before inspecting results.

## Worked example
An inverter input crosses half supply at 40 ps and its falling output crosses half supply at 66 ps, giving 26 ps for that edge. If the opposite direction yields 32 ps, report both before averaging. Double the load and test whether the timing change is compatible with a simple resistance-capacitance estimate.

## Separate numerical trouble from circuit trouble
Limit timestep relative to the edge you are measuring, and repeat with tighter tolerances. Confirm ideal sources are not masking supply droop and that a missing DC path is not creating an accidental floating node.

**Why exclude the first transient cycle when reporting periodic energy?** Initial stored energy can change the result; use a stationary period or state precisely that the measurement is startup energy.
