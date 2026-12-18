module weak_design #(
    parameter integer T = 100,
    parameter integer L = 16,
    parameter integer M = 8,
    parameter integer N = 256
) (
    input  wire                 clk,
    input  wire                 reset,          // Clock and reset signals
    input  wire [T-1:0]         total_seed,     // Total seed input
    output reg  [L-1:0]         seed1 [M-1:0],  // seed1 is used to perform dot product with the selected L-bit sequence
    output reg  [$clog2(N)-1:0] seed2 [M-1:0]   // seed2 is used to select L-bit bit sequence from input data
);

    localparam integer LENGTH = L + $clog2(N);             // Length of each seed chunk. Each seed chunk is of length L + log2(N)
    localparam integer DIV    = (LENGTH * 97 + 99) / 100;  // Nonoverlapping length of each seed chunk.
    reg [LENGTH-1:0] seed_reg [M-1:0];                     // Temporary register to hold the seed chunks

    // Generate M seed chunks from the total_seed input
    // Each seed chunk is of length LENGTH and is assigned to seed_reg
    // The seed_reg is then split into two parts: seed1 and seed2
    genvar j;
    generate
        for (j = 0; j < M; j = j + 1) begin : seed_chunk
            always @(posedge clk) begin
                if (reset)
                    seed_reg[j] <= '0;
                else
                    seed_reg[j] <= total_seed[DIV*j +: LENGTH];
            end

            // Split the seed_reg into two parts: seed1 and seed2
            // seed1 holds the first L bits of each seed chunk
            // seed2 holds the next log2(N) bits of each seed chunk
            always @(posedge clk) begin
                if (reset) begin
                    seed1[j] <= '0;
                    seed2[j] <= '0;
                end else begin
                    seed1[j] <= seed_reg[j][L-1:0];
                    seed2[j] <= seed_reg[j][LENGTH-1:L];
                end
            end
        end
    endgenerate

endmodule
