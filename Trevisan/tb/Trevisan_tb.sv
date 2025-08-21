module Trevisan_tb;
    parameter M=8;
    parameter N=512;
    parameter L=229;
    parameter T=1855;
    reg clk,reset;        // Clock and reset signals
    wire [M-1:0] dataout; // Output data wire

    // Instantiate the Trevisan module with parameters
    // M: number of output bits, N: number of input bits, L: select length, T: total length of seed
    Trevisan #(.N(N),.M(M),.L(L),.T(T)) T1(
        .clk(clk),
        .reset(reset),
        .dataout(dataout)
    );
    // clock generation
    initial    
    begin  
        forever #10 clk <= ~clk; 
    end
    // Testbench for Trevisan module
    initial
        begin
            clk=0;
            reset=1;
            #100 reset=0;
            #10_000 $finish;
        end
endmodule