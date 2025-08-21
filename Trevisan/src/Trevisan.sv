module Trevisan #(parameter N = 512,M = 8,L = 229,T = 1855) (
    input clk,              // Clock signal
    input reset,            // Reset signal, active high
    output [M-1:0] dataout  // Output data wire
);  
    // M: number of output bits, N: number of input bits, L: select length, T: total length of seed
    wire [T-1:0] total_seed;            // Total seed output from the seed module
    // Seed1 and Seed2 are arrays of wires to hold the extracted seeds
    wire [L-1:0] seed1 [M-1:0];         // seed1 is used to perform shift dot product with the selected L-bit sequence
    wire [$clog2(N)-1:0] seed2 [M-1:0]; // seed2 is used to select L-bit bit sequence from input data

    // N-bit input data, which is just a simulation input for the module. 
    // There are not too many input pins for FPGA and the input data is connected to the output of another module in actual application.
    reg [N-1:0] datain='{
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1,
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1,
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1,
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1,
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1,
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1,
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1,
        1,1,1,1,0,1,0,1,0,0,0,0,1,1,0,1,0,0,0,1,1,0,0,0,1,1,1,0,1,1,0,0,0,1,0,1,0,
        1,0,0,1,1,1,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,1,1,1,1,0,1
        };
    
    // Instantiate the seed, weak_design, and extract modules
    // The seed module simulates the generation of a section of total seed
    seed #(.T(T)) u1(
        .clk(clk),
        .reset(reset),
        .total_seed(total_seed)
    );
    // The weak_design module splits the total seed into M sections of L bits and log2(N) bits
    // Each section is then assigned to seed1 and seed2 respectively
    // Each vector of seed1 and seed2 has a small overlap
    weak_design #(.T(T),.L(L),.M(M),.N(N)) u2(
        .clk(clk),
        .reset(reset),
        .total_seed(total_seed),
        .seed1(seed1),
        .seed2(seed2)
    );
    // The extract module performs the extraction of M bits from the N-bit input data
    extract #(.N(N),.M(M),.L(L)) u3(
        .clk(clk),
        .reset(reset),
        .datain(datain),
        .seed1(seed1),
        .seed2(seed2),
        .dataout(dataout)
    );
    
endmodule