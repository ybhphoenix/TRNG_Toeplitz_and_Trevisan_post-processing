module sum #(parameter M=2304,N=1728,T=64,K=64) (
    input clk,                   // system clock    
    input reset,                 // system reset, active high
    input [4:0] count,           // count for the number of rounds processed
    input [M-1:0] sum_reg,       // register to store the product results between Toeplitz matrix and input vector
    input [M-1:0] data_pre,      // the first M-bit of input data
    output reg [  7:0] ans       // 8-bit output, because there are not too many output pins for FPGA. 
);
    localparam CNT = (N-M)/K;    // The number of rounds processed
    reg  [M-1:0] inter_reg;      // Register to store the intermediate results
    reg  [M-1:0] data_pre_reg;   // Register to store the first M-bit of input data
    reg  [M-1:0] out_reg;        // Register to store the final output 
    reg  [M-1:0] ans_reg;        // wrappper for the final output
    
    always@(posedge clk)begin
        if(reset)begin
            inter_reg <= 0;
            data_pre_reg <= 0;
            out_reg <= 0;
        end
        else if(count==0)begin      // Initialize the registers at the first round
            inter_reg <= sum_reg;
            data_pre_reg <= data_pre;
        end
        else if(count==(N-M)/K)begin   // At the last round, we need to add the first M-bit of input data to the intermediate results
            inter_reg <= sum_reg;      // Initialize the intermediate results after the last round
            data_pre_reg <= data_pre;  // Store the first M-bit of input data
            out_reg <= inter_reg ^ data_pre_reg;
        end
        else inter_reg <= inter_reg ^ sum_reg; // In other rounds, we just add the intermediate results to the previous results
    end
    // We just output the first (N-M)/K 8-bit of the final result. 
    // In actual application, the output is connected to the input of another module.
    always@(posedge clk)begin
        if(reset)begin
            ans <= 0;
            ans_reg <= 0;
        end
        else if(count==1)begin         
            ans <= ans_reg[M-1:M-8];
            ans_reg <= out_reg;     // Initialize the ans_reg with the final output
        end
        else begin
            ans <= ans_reg[M-1:M-8];// Output the first 8 bits of the final result
            ans_reg <= {ans_reg[M-9:0],8'b0}; // Shift the ans_reg to the right by 8 bits
        end
    end
    

    
endmodule