module fifo #(parameter M=2304,N=1728,T=64,K=64) (
    input clk,reset,
    input [N-1:0] data_input, // N-bit input data
    output reg [M-1:0] data_pre, // the first M-bit of input data 
    output reg [K-1:0] data_com  // K-bit vector for FFT module
);
    reg [  9:0] cnt; // counter to control the data flow
    reg [N-1:0] data_input_reg; // register to hold the input data
    
    // The data_input_reg is used to store the input data and shift it
    // The data_pre is the first M-bit of the input data
    // The data_com is the K-bit vector that will be used in the FFT module
    always @(posedge clk) begin
        if(reset)begin
            data_input_reg <= 0;
        end
        else if(cnt==0)begin
            data_input_reg <= data_input;   
        end
        else begin
            data_input_reg <= {{K{1'b0}},data_input_reg[N-1:K]};   
        end
    end
    // The data_pre and data_com are updated based on the cnt value every clock cycle
    // When cnt is 1, data_pre is set to the first M bits of data_input_reg
    // data_com is set to the first K bits of data_input_reg
    always @(posedge clk) begin
        if(reset)begin
            data_pre <= 0;
            data_com <= 0;
        end
        else if(cnt==1) begin
            data_pre <= data_input_reg[N-1:N-M];
            data_com <= data_input_reg[K-1:0];
        end 
        else begin
            data_pre <= data_pre;
            data_com <= data_input_reg[K-1:0];
        end
    end
    // The cnt is incremented every clock cycle
    always @(posedge clk) begin
        if(reset)begin
            cnt <= 0;
        end
        else if(cnt==(N-M)/K-1) begin
            cnt <= 0;
        end 
        else begin
            cnt <= cnt + 1;
        end   
    end
        
        
endmodule