module Assign #(parameter L=16)(
    input clk,reset,
    input [L-1:0] in,
    output reg [L-1:0] out
);
    // This module assigns the L-bit input signal to the L-bit output signal on the rising edge of the clock
    always@(posedge clk)begin
        if(reset)
            out <= {L{1'b0}};
        else
            out <= in;
    end
endmodule