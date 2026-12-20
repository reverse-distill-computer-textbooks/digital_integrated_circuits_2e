`timescale 1ns/1ps
`default_nettype none
module carry_select (
    input logic clk, rst, in_valid,
    input logic [7:0] a, b,
    output logic out_valid,
    output logic [8:0] sum
);
    logic pending;
    logic [4:0] lo, hi0, hi1;

    always_ff @(posedge clk) begin
        if (rst) begin
            pending <= 1'b0;
            out_valid <= 1'b0;
            lo <= '0;
            hi0 <= '0;
            hi1 <= '0;
            sum <= '0;
        end else begin
            pending <= in_valid;
            if (in_valid) begin
                lo  <= {1'b0,a[3:0]} + {1'b0,b[3:0]};
                hi0 <= {1'b0,a[7:4]} + {1'b0,b[7:4]};
                hi1 <= {1'b0,a[7:4]} + {1'b0,b[7:4]} + 5'd1;
            end
            out_valid <= pending;
            if (pending) sum <= {(lo[4] ? hi1 : hi0), lo[3:0]};
        end
    end
endmodule
`default_nettype wire
