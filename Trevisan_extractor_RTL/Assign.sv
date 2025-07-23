module Assign #(
    parameter L=16
) (
    input clk,reset,
    input [L-1:0] in,
    output reg [L-1:0] out
);
    always@(posedge clk)begin
        if(reset)
            out <= {L{1'b0}};
        else
            out <= in;
    end
endmodule