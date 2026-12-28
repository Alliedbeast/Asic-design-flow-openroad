# ASIC flow stages

| Stage | Main purpose | Typical output |
|---|---|---|
| RTL simulation | Verify the Verilog behavior before implementation | Test log |
| Synthesis | Convert RTL into a technology-mapped gate-level netlist | Synthesized Verilog netlist |
| Floorplanning | Define die/core geometry and initialize physical design | Floorplan database |
| Power planning | Build the power distribution network | PDN database |
| Placement | Place standard cells within the core | Placed database |
| Clock-tree synthesis | Build a clock distribution network | Clock-tree database |
| Routing | Connect placed cells using metal layers | Routed database |
| GDSII generation | Export the physical layout database | GDSII file |

The exact sequence and report names are controlled by the OpenROAD Flow Scripts release and platform configuration.
