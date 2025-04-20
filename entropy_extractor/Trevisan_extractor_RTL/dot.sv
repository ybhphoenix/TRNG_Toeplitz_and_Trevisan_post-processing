module dot #(
    parameter LENGTH = 16
) (
    input clk,reset,
    input [LENGTH-1:0] seed,
    input [LENGTH-1:0] data,
    output reg out
);
    reg [LENGTH-1:0] seed_reg1,seed_reg2;
    
    always@(posedge clk) begin
        if(reset) begin
            seed_reg1 <= {LENGTH{1'b0}};
            seed_reg2 <= {LENGTH{1'b0}};
        end
        else begin
            seed_reg1 <= seed;
            seed_reg2 <= seed_reg1;
        end
    end
    
    always@(posedge clk) begin
        if(reset)
            out <= 1'b0;
        else 
            out <= ^(seed_reg2&data);
    end
    
endmodule