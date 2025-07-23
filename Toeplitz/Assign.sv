module Assign #(parameter L=16)(
    input              clk,
    input      [L-1:0] in,
    input              en,
    output reg [L-1:0] out
);
    // This module assigns the L-bit input to the L-bit output when enabled, otherwise sets the output to zero.
    always@(posedge clk)begin
        if(en)
            out <= in;
        else
            out <= 0;    
    end
endmodule