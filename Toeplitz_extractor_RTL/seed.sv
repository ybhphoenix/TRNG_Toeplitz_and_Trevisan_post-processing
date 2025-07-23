module seed #(parameter M=576,N=768,T=16,K=16) (
    input clk,
    input reset,
    output reg [T+K-2:0] sub_matrix
);
    localparam LE = T + K - 1;
    reg  [  K-1:0] new_seed;
    reg  [T+K-2:0] seed;
    
    always@(posedge clk) begin
        if(reset) begin
            seed <= 127'h687B0D5C45ED39E2AF77E5CF8E34DC56;
        end
        else begin
            seed[T-2:0] <= seed[T+K-2:K];
            seed[T+K-2:T-1] <= new_seed;
        end
    end

    always@(posedge clk) begin
        if(reset)begin
            sub_matrix <= {LE{1'b0}};
        end
        else begin
            sub_matrix <= seed;    
        end
    end
 
    genvar j;
	generate
		for (j = 0; j < K; j = j + 1)
			begin: multiple_LFSR
				XORchain #(.LENGTH(5)) u_XOR(
                    .clk(clk),
                    .en(1'b1),
					.in ({seed[T+K-2-j],seed[7+j],seed[6+j],seed[1],seed[0]}),
					.out(new_seed[j])
				); 
			end
	endgenerate
    


endmodule