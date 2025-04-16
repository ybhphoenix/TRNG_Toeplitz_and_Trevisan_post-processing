module weak_design #(parameter T = 100,L = 16,M = 8,N = 256) (
    input clk,reset,
    input [T-1:0] total_seed,
    output reg [L-1:0] seed1 [M-1:0],
    output reg [$clog2(N)-1:0] seed2 [M-1:0] 
);
    genvar j;
    localparam LENGTH = L + $clog2(N);
    localparam DIV = 231;
    reg [LENGTH-1:0] seed_reg [M-1:0];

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