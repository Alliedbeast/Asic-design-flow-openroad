#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if ! command -v docker >/dev/null 2>&1; then
    echo "ERROR: Docker is not installed or not available in this Codespace."
    exit 1
fi

echo "Checking Docker daemon..."
if ! docker info >/dev/null 2>&1; then
    echo "ERROR: Docker daemon is unavailable. Check Codespaces Docker support."
    exit 1
fi

echo "Pulling the official OpenROAD Flow Scripts image (first run only)..."
docker pull openroad/orfs:latest

mkdir -p build/orfs-results build/orfs-reports build/orfs-logs build/orfs-objects

echo "Running SKY130HD RTL-to-GDSII flow..."
docker run --rm \
    -v "$PWD:/workspace" \
    -v "$PWD/build/orfs-results:/OpenROAD-flow-scripts/flow/results" \
    -v "$PWD/build/orfs-reports:/OpenROAD-flow-scripts/flow/reports" \
    -v "$PWD/build/orfs-logs:/OpenROAD-flow-scripts/flow/logs" \
    -v "$PWD/build/orfs-objects:/OpenROAD-flow-scripts/flow/objects" \
    -w /OpenROAD-flow-scripts/flow \
    openroad/orfs:latest \
    bash -lc 'make DESIGN_CONFIG=/workspace/openroad/config.mk'

GDS="build/orfs-results/sky130hd/asic_demo_counter/base/6_final.gds"
if [ ! -f "$GDS" ]; then
    echo "ERROR: Flow ended without the expected final GDSII: $GDS"
    echo "Inspect build/orfs-logs and build/orfs-reports for details."
    exit 1
fi

cp "$GDS" build/asic_demo_counter_6_final.gds
echo "ASIC flow completed successfully."
echo "Final GDSII: build/asic_demo_counter_6_final.gds"
echo "Reports:     build/orfs-reports/"
echo "Logs:        build/orfs-logs/"
