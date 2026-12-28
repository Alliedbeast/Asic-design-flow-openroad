.PHONY: help sim asic clean

help:
	@echo "Targets:"
	@echo "  make sim    - Run Icarus Verilog RTL testbench"
	@echo "  make asic   - Run OpenROAD Flow Scripts using Docker"
	@echo "  make clean  - Remove generated local outputs"

sim:
	@bash scripts/run_sim.sh

asic:
	@bash scripts/run_asic.sh

clean:
	rm -rf build
