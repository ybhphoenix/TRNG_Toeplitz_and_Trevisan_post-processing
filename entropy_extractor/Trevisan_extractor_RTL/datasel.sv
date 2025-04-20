module datasel #(
    parameter LENGTH = 512,
    parameter INDEX = 8,
    parameter EXTEND = 16
) (
    input clk,
    input reset,
    input [LENGTH-1:0] datain,
    input [INDEX-1:0] seed,
    output reg [EXTEND-1:0] dataout
);
    reg [LENGTH+EXTEND-1:0] temp; 
    
    always @(posedge clk) begin
        if(reset)begin
            temp <= 0;
        end
        else begin
            temp <= {datain[EXTEND-1:0],datain};
        end
        
    end

    always @(posedge clk) begin
        if(reset)begin
            dataout <= 0;
        end
        else begin
            dataout <= temp[seed+:EXTEND];
        end      
    end
endmodule