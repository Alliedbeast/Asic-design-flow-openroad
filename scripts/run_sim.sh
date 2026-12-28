#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
iverilog -g2012 -Wall -o build/tb_counter.vvp rtl/asic_demo_counter.v tb/tb_asic_demo_counter.v
vvp build/tb_counter.vvp | tee build/rtl_simulation.log
grep -q "ALL RTL TESTS PASSED" build/rtl_simulation.log
