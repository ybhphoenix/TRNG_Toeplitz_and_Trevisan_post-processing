module dot #(
    parameter LENGTH = 16       // Length of the dot product
) (
    input clk,reset,            // Clock and reset signals
    input [LENGTH-1:0] seed,    // Seed used for the dot product  
    input [LENGTH-1:0] data,    // Data to perform the dot product with
    output reg out              // Output of the dot product
);
    reg [LENGTH-1:0] seed_reg1,seed_reg2,seed_reg3;   // Registers to hold the seed values

    // This is to ensure that the seed is latched correctly for the dot product operation
    always@(posedge clk) begin
        if(reset) begin
            seed_reg1 <= {LENGTH{1'b0}};
            seed_reg2 <= {LENGTH{1'b0}};
            seed_reg3 <= {LENGTH{1'b0}};
        end
        else begin
            seed_reg1 <= seed;
            seed_reg2 <= seed_reg1;
            seed_reg3 <= seed_reg2;
        end
    end

    // Perform the dot product operation
    always@(posedge clk) begin
        if(reset)
            out <= 1'b0;
        else 
            out <= ^(seed_reg3&data);
    end
    
endmodule