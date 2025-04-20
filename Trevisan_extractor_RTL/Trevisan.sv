module Trevisan #(parameter N = 512,M = 8,L = 229,T = 1855) (
    input clk,
    input reset,
    input  [N-1:0] datain,
    output [M-1:0] dataout
);  
 
    wire [T-1:0] total_seed;
    wire [L-1:0] seed1 [M-1:0];
    wire [$clog2(N)-1:0] seed2 [M-1:0];

    extract #(.N(N),.M(M),.L(L)) u1(
        .clk(clk),
        .reset(reset),
        .datain(datain),
        .seed1(seed1),
        .seed2(seed2),
        .dataout(dataout)
    );
    seed #(.T(T)) u2(
        .clk(clk),
        .reset(reset),
        .total_seed(total_seed)
    );
    weak_design #(.T(T),.L(L),.M(M),.N(N)) u3(
        .clk(clk),
        .reset(reset),
        .total_seed(total_seed),
        .seed1(seed1),
        .seed2(seed2)
    );

    
endmodule