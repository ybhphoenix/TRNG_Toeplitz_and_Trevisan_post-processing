module XORchain #(
    parameter integer LENGTH = 5
) (
    input  wire              clk,
    input  wire [LENGTH-1:0] in,
    input  wire              en,
    output reg               out
);

    // This module computes the XOR of the input bits when enabled
    // If not enabled, it retains the previous output value
    always @(posedge clk) begin
        if (en)
            out <= ^in;
    end

endmodule
