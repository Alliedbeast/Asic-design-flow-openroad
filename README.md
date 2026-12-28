# ASIC Design Flow using OpenROAD

A beginner-friendly RTL-to-GDSII demonstration using an 8-bit synchronous counter, Icarus Verilog, Yosys, OpenROAD, and the SKY130 HD platform.

> This is an educational open-source ASIC implementation flow. It does not represent fabrication, silicon validation, or a commercial tapeout.

## Design

The top-level module `asic_demo_counter` contains:
- 8-bit counter register
- Active-low asynchronous reset (`rst_n`)
- Synchronous enable (`enable`)
- Carry/terminal-count output (`carry_out`)

## Flow

```text
Verilog RTL
    |
    v
RTL simulation (Icarus Verilog)
    |
    v
Logic synthesis (Yosys)
    |
    v
Floorplanning + power planning
    |
    v
Placement
    |
    v
Clock-tree synthesis
    |
    v
Global + detailed routing
    |
    v
GDSII layout output
```

## Repository layout

```text
.
├── rtl/                 # Synthesizable Verilog
├── tb/                  # RTL testbench
├── constraints/         # Timing constraints (SDC)
├── openroad/            # SKY130HD flow configuration
├── scripts/             # Simulation and ASIC flow launchers
├── docs/                # Flow notes
├── .gitignore
└── Makefile
```

## Requirements

- Git
- Docker (Codespaces must allow Docker commands)
- Internet connection for the first image pull
- Icarus Verilog for the standalone RTL test (`iverilog`, `vvp`)

The OpenROAD Flow Scripts Docker image provides the physical-design toolchain and its dependencies. The official ORFS documentation recommends Docker and documents the SKY130HD platform.

## Run RTL simulation

```bash
sudo apt-get update
sudo apt-get install -y iverilog
make sim
```

Expected result:

```text
PASS: reset
PASS: count increments when enabled
PASS: count holds when disabled
PASS: counter wraps from 255 to 0
ALL RTL TESTS PASSED
```

## Run the RTL-to-GDSII flow

First confirm Docker is available:

```bash
docker --version
docker info
```

Then run:

```bash
make asic
```

The first run downloads the `openroad/orfs:latest` container image. This may take some time and disk space. The flow runs the design configuration in `openroad/config.mk` on the SKY130HD platform.

The launcher mounts persistent `build/orfs-*` folders into the container, so generated results survive after the container exits. The final GDSII is also copied to `build/asic_demo_counter_6_final.gds`.

## Important outputs

- Synthesized netlist
- Floorplan and placement databases
- Clock-tree synthesis results
- Routing results
- Final GDSII layout
- Synthesis and timing reports

The exact output files depend on the OpenROAD Flow Scripts version. Use the run log and `build/` directory to inspect generated artifacts.

## Notes

- SKY130HD is an open PDK platform used for educational and research flows.
- A successful flow run is not the same as a verified manufacturing tapeout.
- GUI-based layout viewing may not work directly in a headless Codespace. The generated GDS can be downloaded and opened in KLayout on a machine with a GUI.
- If Docker is unavailable in the Codespace, do not try to compile the complete OpenROAD toolchain inside the Codespace. Report the Docker check output first so the environment can be assessed.

## References

- [OpenROAD Flow Scripts documentation](https://openroad-flow-scripts.readthedocs.io/)
- [OpenROAD Flow Scripts tutorial](https://openroad-flow-scripts.readthedocs.io/en/latest/tutorials/FlowTutorial.html)
- [Adding a design to ORFS](https://openroad-flow-scripts.readthedocs.io/en/latest/user/AddingNewDesign.html)
- [SKY130 PDK](https://skywater-pdk.readthedocs.io/)
