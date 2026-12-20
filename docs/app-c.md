# Insert C. Choosing a simulation abstraction for a complex gate

## C.1 Keep voltages and currents when they matter
Transistor simulation can show a runt pulse, transient contention current, or a voltage droop. Use it for small, critical neighborhoods and provide realistic stimulus, load, and applicable device models.
## C.2 Discretize when checking logic
Event-driven logic simulation scales to more states and longer sequences. Four-state simulation can reveal ambiguous initialization, but an unknown is a modeling symbol, not an analog voltage.
## C.3 Raise the data model for system questions
An architectural model can process transactions or cycles, discarding individual gate events. Use it to compare algorithms or validate an interface contract, and cross-check the abstraction on small traces.
## C.4 Cross-check neighboring abstraction levels
Drive both models from the same timestamped inputs, align their initial conditions, and specify exactly which output observations should match. A mismatch can indicate omitted delay or a real logic error.
## Worked example
A narrow pulse drives a gate at 0 ns and vanishes at 0.07 ns. A symmetric transport model with 0.10 ns delay reproduces it at 0.10–0.17 ns; an inertial model that cancels pulses shorter than 0.10 ns suppresses it. Neither outcome determines the actual peak voltage without a circuit model.
## Self-check
**Does agreement about steady-state truth tables validate glitch behavior?** No. The models can agree on settled logic and disagree about short pulses or analog margins.
