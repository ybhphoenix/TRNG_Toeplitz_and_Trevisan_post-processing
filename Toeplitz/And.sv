module And #(parameter L=30) (
    input      [L:0] a,b,
    input            clk,
    input            en,
    output reg [L:0] out,
    output reg       done
);
    // The module performs bitwise AND operation on two L-bit inputs a and b and outputs the result in out. 
    // The done signal indicates that the operation is complete.
    always@(posedge clk) begin
        if(en) begin
            out <= a & b;
            done <= 1'b1;
        end
        else begin
            out <= 0;
            done <= 1'b0;
        end        
    end
    
endmodule