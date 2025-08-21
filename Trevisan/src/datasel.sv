module datasel #(
    parameter LENGTH = 512,  // Length of the input data
    parameter INDEX = 9,     // Index size for selecting bits
    parameter EXTEND = 16    // Length of the select sequence
) (
    input clk,                          // Clock signal 
    input reset,                        // Reset signal, active high        
    input [LENGTH-1:0] datain,          // N-bit input data
    input [INDEX-1:0] seed,             // Seed used to select bits from datain
    output reg [EXTEND-1:0] dataout     // Output data wire
);                                      
    reg [LENGTH+EXTEND-1:0] temp;       // Temporary register to hold extended data
    always @(posedge clk) begin
        if(reset)begin
            temp <= 0;
        end
        else begin
            temp <= {datain[EXTEND-1:0],datain}; // Prevent index data overflow and extend input data
        end
        
    end
    // Select EXTEND bits from the temp register starting from the position specified by seed
    // The output dataout is updated with the selected bits
    always @(posedge clk) begin
        if(reset)begin
            dataout <= 0;
        end
        else begin
            dataout <= temp[seed+:EXTEND];
        end      
    end
endmodule