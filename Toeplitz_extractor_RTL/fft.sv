module fft #(parameter M=576,N=768,T=16,K=16) (
    input clk,
    input reset,
    input [K-1:0] data_in,
    input [T+K-2:0] sub_matrix,
    output reg [T+K-2:0] mul_fft [M/T-1:0],
    output reg [M/T-1:0] fft_done
);
    reg [T+K-2:0] fft_sub [M/T-1:0];
    reg [T+K-2:0] data_fft;
    reg [T+K-1:0] total_real;
    reg [T+K-1:0] total_imag;
    reg valid,valid_reg;
    integer i;

    localparam HE = T+K;
    localparam LE = T+K-1;

    fft32 #(.DATA_NUM(128)) sub_matrix_fft_1(
        .clk(clk),
        .en((~reset)&&(data_in!=0)),
        .in_real({sub_matrix[T-1+:K],sub_matrix[0+:T-1],1'b0}),
        .in_imag({data_in,{T{1'b0}}}),
        .out_real(total_real),
        .out_imag(total_imag),
        .valid(valid)
    );
    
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
    
    always@(posedge clk)begin
        if(reset) begin
        for(i=0;i<M/T;i=i+1)
            fft_sub[i] <= {LE{1'b0}};
        end
        else if(valid) begin
            fft_sub[M/T-1:1] <= fft_sub[M/T-2:0];
        end
        else begin
            fft_sub <= fft_sub;    
        end
    end
    
    always@(posedge clk)begin
        if(reset)
            valid_reg <= 1'b0;
        else
            valid_reg <= valid;    
    end
    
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

