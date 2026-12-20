# Insert E. Characterizing logic and storage cells

## Measure arcs in defined contexts
An arc links a driven input transition to a resulting output transition. Sensitize it by holding other inputs to known values. Parameterize delay and output slew over input slew and output load; use separate surfaces for rise and fall, and keep explicit units and threshold definitions.
## Capture constraints in addition to delays
For storage, sweep data against the clock to measure setup and hold against a defined failure or delay criterion. Add relevant pulse-width and recovery/removal checks. Keep characterization within the voltage and temperature range that the library promises.
## Worked example
For a two-input NAND, hold B high to characterize A-to-output. An A rising edge pulls the output low and uses the falling-delay table. Holding B low disables the arc; a measured output glitch under that condition is not a propagation delay for the sensitized arc.
## Self-check
**Can the library report one delay per cell?** A coarse estimate might, but reliable path analysis needs the appropriate arc, direction, load, and incoming slew.
