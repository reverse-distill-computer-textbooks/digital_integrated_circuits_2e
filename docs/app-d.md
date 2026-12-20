# Insert D. Layout for complex complementary gates

## Find a compact diffusion ordering
Begin with conduction graphs. Treat transistors as labeled edges and the diffusion connections as vertices. A common gate-label ordering along compatible trails in pull-up and pull-down networks can align polysilicon columns and reduce diffusion breaks. This is a placement heuristic; contacts and wire access still need physical review.
## Review what the topology hides
Continuous diffusion is not electrically free. The merged geometry changes internal junction capacitance, and an awkward output contact can undo an area gain. Run design-rule checking, verify extracted connectivity, then compare delay across the relevant input transitions.
## Worked example
For a two-input NAND, order input columns A then B on both rows. The nMOS series path goes output → internal diffusion → ground. The pMOS parallel paths allow a continuous trace supply → output → supply. The outer supply regions in the pMOS row still both need a connection to the power rail.
## Self-check
**Should a common diffusion ordering always win?** No. Pin access, output loading, transistor width, and design rules can make a deliberate break cheaper overall.
