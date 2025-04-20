module And #(parameter L=30) (
    input      [L:0] a,b,
    input            clk,
    input            en,
    output reg [L:0] out,
    output reg       done
);
    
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