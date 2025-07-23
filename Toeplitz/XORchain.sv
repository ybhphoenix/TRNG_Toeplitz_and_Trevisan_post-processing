module XORchain #(parameter LENGTH=5)(
    input clk,
    input [LENGTH-1:0] in,
    input en,
    output reg out
);
    // out is the XOR of all bits in in
    always@(posedge clk) begin
        if(en)
            out <= ^in;
        else 
            out <= out;
    end

endmodule