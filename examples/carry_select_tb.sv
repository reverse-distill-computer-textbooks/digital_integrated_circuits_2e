`timescale 1ns/1ps
`default_nettype none
module carry_select_tb;
    logic clk = 0;
    logic rst, in_valid, out_valid;
    logic [7:0] a,b;
    logic [8:0] sum;
    logic expected_valid = 0;
    logic [8:0] expected_sum;
    integer checked = 0, bubbles = 0, resets = 0;

    carry_select dut(.*);

    task automatic step(input logic reset_now, valid_now,
                        input logic [7:0] x, y);
        rst = reset_now;
        in_valid = valid_now;
        a = x;
        b = y;
        #5 clk = 1;
        #1;
        if (reset_now) begin
            if (out_valid !== 1'b0 || sum !== 9'd0)
                $fatal(1, "reset must clear validity and data");
            resets++;
        end else begin
            if (out_valid !== expected_valid)
                $fatal(1, "out_valid at cycle mismatch");
            if (expected_valid) begin
                if (sum !== expected_sum)
                    $fatal(1, "sum=%0d expected=%0d", sum, expected_sum);
                checked++;
            end else bubbles++;
        end
        expected_valid = !reset_now && valid_now;
        expected_sum = {1'b0,x} + {1'b0,y};
        #4 clk = 0;
    endtask

    initial begin
        step(1,0,0,0);
        // Set both a pending and an outgoing token, then flush.
        step(0,1,8'd250,8'd10);
        step(0,1,8'd99,8'd17);
        step(1,1,8'd42,8'd99);
        step(0,0,0,0);
        for (integer i = 0; i < 256; i++) begin
            for (integer j = 0; j < 256; j++) begin
                step(0,1,i[7:0],j[7:0]);
                if (j == 127) step(0,0,8'hff,8'hff);
            end
        end
        step(0,0,0,0);
        step(0,0,0,0);
        if (checked != 65537 || bubbles != 260 || resets != 2)
            $fatal(1, "incomplete fixture coverage");
        $display("carry_select checked=%0d bubbles=%0d resets=%0d", checked,bubbles,resets);
        $finish(0);
    end
endmodule
`default_nettype wire
