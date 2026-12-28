# Verification plan

The RTL testbench checks:
1. Active-low asynchronous reset clears the count.
2. The count increments on rising clock edges while `enable` is high.
3. The count holds while `enable` is low.
4. The terminal-count output asserts at `8'hFF`.
5. The counter wraps from `8'hFF` to `8'h00`.

Run with `make sim`. The ASIC flow is a separate physical-design run and should only be attempted after RTL simulation passes.
