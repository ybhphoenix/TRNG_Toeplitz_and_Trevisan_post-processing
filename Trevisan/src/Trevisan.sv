module Trevisan #(
    parameter integer N = 512,
    parameter integer M = 8,
    parameter integer L = 229,
    parameter integer T = 1855
) (
    input  wire         clk,     // Clock signal
    input  wire         reset,   // Reset signal, active high
    output wire [M-1:0] dataout  // Output data wire
);

    // M: number of output bits, N: number of input bits, L: select length, T: total length of seed
    wire [T-1:0] total_seed;  // Total seed output from the seed module

    // Seed1 and Seed2 are arrays of wires to hold the extracted seeds
    wire [L-1:0]         seed1 [M-1:0];  // seed1 is used to perform shift dot product with the selected L-bit sequence
    wire [$clog2(N)-1:0] seed2 [M-1:0];  // seed2 is used to select L-bit bit sequence from input data

    // N-bit input data, which is just a simulation input for the module.
    // There are not too many input pins for FPGA and the input data is connected to the output of another module in actual application.
    reg [N-1:0] datain = {8{64'hf50d_18ec_54f1_513d}};

    // Instantiate the seed, weak_design, and extract modules
    // The seed module simulates the generation of a section of total seed
    seed #(
        .T(T)
    ) u_seed (
        .clk        (clk),
        .reset      (reset),
        .total_seed (total_seed)
    );

    // The weak_design module splits the total seed into M sections of L bits and log2(N) bits
    // Each section is then assigned to seed1 and seed2 respectively
    // Each vector of seed1 and seed2 has a small overlap
    weak_design #(
        .T(T),
        .L(L),
        .M(M),
        .N(N)
    ) u_weak_design (
        .clk        (clk),
        .reset      (reset),
        .total_seed (total_seed),
        .seed1      (seed1),
        .seed2      (seed2)
    );

    // The extract module performs the extraction of M bits from the N-bit input data
    extract #(
        .N(N),
        .L(L),
        .M(M)
    ) u_extract (
        .clk     (clk),
        .reset   (reset),
        .datain  (datain),
        .seed1   (seed1),
        .seed2   (seed2),
        .dataout (dataout)
    );

endmodule
