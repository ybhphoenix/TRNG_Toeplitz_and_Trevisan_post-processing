module fft #(parameter M=2304,N=1728,T=64,K=64) (
    input clk,                              // System clock
    input reset,                            // System reset, active high
    input [K-1:0] data_in,                  // K-bit input data, which is the output of the fifo module
    input [T+K-2:0] sub_matrix,             // T+K-1 bit sub-matrix vector of Toeplitz matrix
    output reg [T+K-2:0] mul_fft [M/T-1:0], // M/T T+K-1-bit frequency domain product results
    output reg [M/T-1:0] fft_done           // M/T 1-bit done signal for each frequency domain product
);
    // Initial values of sub-matrix FFT results, just for simulation
    // We can see that the sub-matrices of each cycle are different only in one T by K sized matrix block 
    // while the rest are from the submatrices of the previous cycle. Therefore, we can just perform the 
    // FFT operation on one T by K block and pop it into the FFT result of the sub-matrix of the previous cycle. 
    // So the initial FFT result of the submatrix is not important.
    reg [T+K-2:0] fft_sub [M/T-1:0] = '{default:0};
    reg [T+K-2:0] data_fft;    // T+K-1 bit FFT results for input vctor
    reg [T+K-1:0] total_real;  // Real part of FFT results for input vectors and sub-matrix
    reg [T+K-1:0] total_imag;  // Imaginary part of FFT results for input vectors and sub-matrix
    reg valid,valid_reg;       // Valid signal for FFT results
    
    localparam HE = T+K;        
    // FFT operation for input vector and sub-matrix
    fft128 #(.DATA_NUM(128)) sub_matrix_fft_1(
        .clk(clk),
        .en((~reset)&&(data_in!=0)),
        .in_real({sub_matrix[T-1+:K],sub_matrix[0+:T-1],1'b0}),
        .in_imag({data_in,{T{1'b0}}}),
        .out_real(total_real),
        .out_imag(total_imag),
        .valid(valid)
    );
    // real-valued FFT: Calculate data_fft and fft_sub based on the real and imaginary parts of the FFT result respectively
    genvar k;
	generate
		for (k=1; k<=T+K-1; k=k+1)
			begin: XOR_fft
				XORchain #(.LENGTH(2)) u_XOR_data(
                    .clk(clk),
                    .en(1'b1),
					.in ({total_imag[k],total_imag[T+K-1-k]}),
					.out(data_fft[k-1])
				); 
                XORchain #(.LENGTH(2)) u_XOR_submatrix(
                    .clk(clk),
                    .en(1'b1),
					.in ({total_real[k],total_real[T+K-1-k]}),
					.out(fft_sub[0][k-1])
				); 
			end
	endgenerate
    // Shift the fft_sub array to the right by one position when valid is high
    always@(posedge clk)begin
        if(valid)
            fft_sub[M/T-1:1] <= fft_sub[M/T-2:0];
        else
            fft_sub <= fft_sub;    
    end
    // Register the valid signal
    always@(posedge clk)begin
        if(reset)
            valid_reg <= 1'b0;
        else
            valid_reg <= valid;    
    end
    // Perform the frequency domain multiplication: bitwise-AND operations 
    genvar gv_i;
	generate
		for (gv_i = 0; gv_i < M/T; gv_i = gv_i + 1)
			begin: mul_and
				And #(.L(HE-2)) mul_and(
                    .clk(clk),
					.a(fft_sub[gv_i]),
					.b(data_fft),
					.en(valid_reg),
					.out(mul_fft[gv_i]),
					.done(fft_done[gv_i])
				); 
			end
	endgenerate

endmodule

