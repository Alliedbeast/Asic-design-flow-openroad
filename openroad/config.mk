# OpenROAD Flow Scripts design configuration.
# Paths are absolute inside the Docker container via /workspace mount.
export PLATFORM         = sky130hd
export DESIGN_NAME      = asic_demo_counter
export DESIGN_NICKNAME  = asic_demo_counter

export VERILOG_FILES    = /workspace/rtl/asic_demo_counter.v
export SDC_FILE         = /workspace/constraints/asic_demo_counter.sdc

export CORE_UTILIZATION = 35
export PLACE_DENSITY    = 0.55
export TNS_END_PERCENT  = 100
