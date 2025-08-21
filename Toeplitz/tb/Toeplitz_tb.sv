module Toeplitz_tb;
    parameter M = 1728; //rows of Toeplitz matrix
    parameter N = 2304; //columns of Toeplitz matrix
    parameter K = 64;   //columns of small matrix
    parameter T = 64;   //rows of small matrix
    reg             clk; 
    reg             rst;
    wire     [7:0]  ans; //8-bit output   
    


    Toeplitz #(.M(M),.N(N),.K(K),.T(T)) T1 (
        .sys_clk(clk),
        .sys_rst(rst),
        .ans(ans)
    );

    initial begin
        forever #10 clk <= ~clk;
    end

    initial begin
        clk = 0;rst = 1;
        #200 rst = 0;
        #100_000 $finish;
    end

endmodule
