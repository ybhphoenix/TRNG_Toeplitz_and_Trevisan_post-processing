module Assign #(parameter L=16)(
    input              clk,
    input      [L-1:0] in,
    input              en,
    output reg [L-1:0] out
);

    always@(posedge clk)begin
        if(en)
            out <= in;
        else
            out <= 0;    
    end
endmodule