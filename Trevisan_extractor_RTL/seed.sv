module seed #(parameter T = 100) (
    input clk,reset,
    output reg [T-1:0] total_seed
);

    localparam K = 10;
    wire [K-1:0] new_seed;
    reg [T-1:0] seed;

    always@(posedge clk) begin
        if(reset)begin
            total_seed <= {T{1'b0}};
        end
        else begin
            total_seed <= seed;    
        end
    end
 
    always@(posedge clk) begin
        if(reset) begin
            seed <= 1855'h6c484f1d1b51c6d4f7430f5c2c262dd41bb35593b211f4e9acaa824e4a9f39c67713e833bb80bd3d036808f30867e9f6608b19dbc56129dae4f8d8e290d39bf20cfa8e35c3f55c41abac478f3c13c686ffd59c135f3d28fae5d30605dcc967f6369e93dcace30013557f67f370886fd5eae97e1b088320068d4377a83c1911c54e86ac1ab6f18265193bd3859b829441c21bc6e94e2e41e4f248df4657c62358aecf689f61f1ac7ff5dd8bb73c9cf8f01fcafc17c0798e432f4b2da902042e47e86c909bb0245f46fcc243207c9a2814d4f785067ab1f8ab9590d74f2057b0a3d44bc35d432234cf;
        end
        else begin
            seed[T-K-1:0] <= seed[T-1:K];
            seed[T-1:T-K] <= new_seed;
        end
    end
    
    genvar j;
	generate
		for (j = 0; j < K; j = j + 1)
			begin: multiple_LFSR
				XORchain #(.LENGTH(5)) u_XOR(
                    .clk(clk),
                    .en (1'b1),
					.in ({seed[T-1-j],seed[7+j],seed[6+j],seed[1],seed[0]}),
					.out(new_seed[j])
				); 
			end
	endgenerate

endmodule