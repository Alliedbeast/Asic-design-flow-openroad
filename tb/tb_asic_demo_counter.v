`timescale 1ns/1ps

module tb_asic_demo_counter;
    reg clk = 1'b0;
    reg rst_n = 1'b1;
    reg enable = 1'b0;
    wire [7:0] count;
    wire carry_out;

    integer errors = 0;

    asic_demo_counter dut (
        .clk(clk),
        .rst_n(rst_n),
        .enable(enable),
        .count(count),
        .carry_out(carry_out)
    );

    always #5 clk = ~clk;

    task check_count;
        input [7:0] expected;
        input [255:0] label_text;
        begin
            if (count !== expected) begin
                $display("FAIL: %0s expected=%0d actual=%0d",
                         label_text, expected, count);
                errors = errors + 1;
            end else begin
                $display("PASS: %0s", label_text);
            end
        end
    endtask

    initial begin
        // Assert asynchronous active-low reset.
        #2 rst_n = 1'b0;
        #1 check_count(8'd0, "reset");
        #7 rst_n = 1'b1;

        // Count increments only when enabled.
        enable = 1'b1;
        @(posedge clk); #1 check_count(8'd1, "first enabled increment");
        @(posedge clk); #1 check_count(8'd2, "second enabled increment");

        // Disabled counter holds its value.
        enable = 1'b0;
        @(posedge clk); #1 check_count(8'd2, "counter holds when disabled");

        // Reach 255, then verify carry and rollover.
        enable = 1'b1;
        repeat (253) begin
            @(posedge clk); #1;
        end
        check_count(8'd255, "counter reaches 255");
        if (carry_out !== 1'b1) begin
            $display("FAIL: carry_out should be high at 255");
            errors = errors + 1;
        end else begin
            $display("PASS: carry_out at 255");
        end

        @(posedge clk); #1 check_count(8'd0, "counter wraps from 255 to 0");
        if (carry_out !== 1'b0) begin
            $display("FAIL: carry_out should clear after rollover");
            errors = errors + 1;
        end

        if (errors == 0)
            $display("ALL RTL TESTS PASSED");
        else
            $display("RTL TESTS FAILED: %0d error(s)", errors);

        $finish;
    end
endmodule
