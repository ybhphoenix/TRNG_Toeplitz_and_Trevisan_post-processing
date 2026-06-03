module ifft #(parameter M=2304,N=1728,T=64,K=64) (
    input clk,                          // system clock
    input reset,                        // system reset, active high    
    input [T+K-2:0] mul_fft [M/T-1:0],  // M/T T+K-1-bit frequency domain product results
    input [M/T-1:0] fft_done,           // M/T 1-bit done signal for each frequency domain product
    output reg [M-1:0] sum_reg,         // register to store the product results between Toeplitz matrix and input vector 
    output reg [  4:0] count            // count for the number of rounds processed
);
    localparam HE = T+K;
    reg [M/T-1:0] valid,valid_reg;      // Valid signal for IFFT results
    reg [T+K-2:0] med_inter [M/T-1:0];  // M/T T+K-1-bit intermediate results for IFFT

    // Generate M/T instances of IFFT modules
    // Each instance performs IFFT on the corresponding frequency domain product result
    // and stores the result in med_inter. The valid signal indicates whether the IFFT result
    genvar i;
    generate
        for (i = 0; i < M/T; i = i + 1)
            begin: ifft
                fft128 #(.DATA_NUM(128)) ifft(
                    .clk(clk),
                    .en((~reset)&&fft_done[i]),
                    .in_real({mul_fft[i],1'b0}),
                    .in_imag({HE{1'b0}}),
                    .out_real(med_inter[i]),
                    .out_imag(),
                    .valid(valid[i])
                );
                // The shift of the transform result is the IFFT result
                Assign #(.L(T)) A1(
                    .clk(clk),
                    .en((~reset)&&(valid[i])),
                    .in(med_inter[i][T+6:7]), 
                    .out(sum_reg[i*T+:T])
                );
            end
    endgenerate
    // Register the valid signal
    always@(posedge clk)begin
        if(reset) begin
            valid_reg <= 0;
        end
        else begin
            valid_reg <= valid; 
        end             
    end
    // Count the number of rounds processed
    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
        end else if(&valid_reg && count==(N-M)/K) begin
            count <= 1;
        end else if(&valid_reg && count!=(N-M)/K) begin
            count <= count + 1;
        end
    end

endmodule
