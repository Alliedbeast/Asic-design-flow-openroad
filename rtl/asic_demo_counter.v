// 8-bit synchronous counter for the OpenROAD ASIC flow demonstration.
module asic_demo_counter (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       enable,
    output reg  [7:0] count,
    output wire       carry_out
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            count <= 8'd0;
        else if (enable)
            count <= count + 8'd1;
    end

    assign carry_out = &count;

endmodule
