module weak_design #(parameter T = 100,L = 16,M = 8,N = 256) (
    input clk,reset,						// Clock and reset signals
    input [T-1:0] total_seed,				// Total seed input
    output reg [L-1:0] seed1 [M-1:0],   	// seed1 is used to perform dot product with the selected L-bit sequence
    output reg [$clog2(N)-1:0] seed2 [M-1:0]// seed2 is used to select L-bit bit sequence from input data
);
    genvar j;
    localparam LENGTH = L + $clog2(N);  			// Length of each seed chunk. Each seed chunk is of length L + log2(N)
    localparam DIV = (LENGTH * 97 + 100 -1) / 100;	// Nonoverlapping length of each seed chunk. 
    reg [LENGTH-1:0] seed_reg [M-1:0];  			// Temporary register to hold the seed chunks

	// Generate M seed chunks from the total_seed input
	// Each seed chunk is of length LENGTH and is assigned to seed_reg
	// The seed_reg is then split into two parts: seed1 and seed2
    generate
		for (j = 0; j < M; j = j + 1)
			begin: seed_chunk
				Assign #(.L(LENGTH)) u0(
                    .clk(clk),
                    .reset(reset),
					.in (total_seed[DIV*j+:LENGTH]),
					.out(seed_reg[j])
				); 
			end
	endgenerate

	// Split the seed_reg into two parts: seed1 and seed2
	// seed1 holds the first L bits of each seed chunk
	// seed2 holds the next log2(N) bits of each seed chunk
    generate
		for (j = 0; j < M; j = j + 1)
			begin: seed_chunk1
				Assign #(.L(L)) u1(
                    .clk(clk),
                    .reset(reset),
					.in (seed_reg[j][L-1:0]),
					.out(seed1[j])
				); 
			end
	endgenerate

    generate
		for (j = 0; j < M; j = j + 1)
			begin: seed_chunk2
				Assign #(.L($clog2(N))) u2(
                    .clk(clk),
                    .reset(reset),
					.in (seed_reg[j][LENGTH-1:L]),
					.out(seed2[j])
				); 
			end
	endgenerate
endmodule