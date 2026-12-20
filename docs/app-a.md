# Insert A. Lay out the circuit and check what was built

## Turn a schematic into shapes
Draw wells and active regions, place poly where gates cross active, then add contacts and metal to implement actual electrical nets. Label supply and body ties before arranging signals. Neighboring transistors can share diffusion only if the adjoining terminals belong to the same net and the geometry obeys the deck.

## Worked example
For two series NMOS devices, the intermediate net can be represented by shared diffusion. An erroneous extra metal route from that shared diffusion to ground bypasses one transistor entirely. The shapes might pass width and spacing checks, but extracted connectivity would differ from the schematic.

## What each check tells you
DRC looks for geometric violations; LVS compares extracted connectivity and devices against the schematic; extraction estimates parasitics for electrical analysis. Passing any one does not stand in for the others.

**Why run extracted timing on an LVS-clean layout?** Two layouts may have the same connectivity and very different node capacitances and wire resistances.
