module XORchain #(parameter LENGTH=5)(
    input clk,
    input [LENGTH-1:0] in,
    input en,
    output reg out
);
    // This module computes the XOR of the input bits when enabled
    // If not enabled, it retains the previous output value
    always@(posedge clk) begin
        if(en)
            out <= ^in;
        else 
            out <= out;
    end

endmodule