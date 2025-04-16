module Toeplitz #(parameter M=1728,N=2304,T=64,K=64) (
    input sys_clk,
    input sys_rst,
    input [N-1:0] data_in,
    output reg [M-1:0] ans
);


    wire [ T+K-2:0] sub_matrix;
    wire [   M-1:0] sum_reg;
    wire [ K+T-2:0] mul_fft    [M/T-1:0];
    wire [   M-1:0] data_pre;
    wire [   K-1:0] data_com;
    wire [     4:0] count;
    wire [ M/T-1:0] fft_done;
   
    
    
    seed #(.M(M),.N(N),.T(T),.K(K)) u1 (
        .clk         (sys_clk),
        .reset       (sys_rst),
        .sub_matrix  (sub_matrix)
    );
    fft #(.M(M),.N(N),.T(T),.K(K)) u2 (
        .clk       (sys_clk),
        .reset     (sys_rst),
        .sub_matrix(sub_matrix),
        .data_in   (data_com),
        .mul_fft   (mul_fft),
        .fft_done  (fft_done)
    );  
    ifft #(.M(M),.N(N),.T(T),.K(K)) u3 (
        .clk      (sys_clk),
        .reset    (sys_rst),
        .mul_fft  (mul_fft),
        .fft_done (fft_done),
        .sum_reg  (sum_reg),
        .count    (count)
    );
    sum #(.M(M),.N(N),.T(T),.K(K)) u4 (
        .clk       (sys_clk),
        .reset     (sys_rst),
        .count     (count),
        .sum_reg   (sum_reg),
        .data_pre  (data_pre),
        .ans       (ans)
    );
    fifo #(.M(M),.N(N),.T(T),.K(K)) u5 (
        .clk       (sys_clk),
        .reset     (sys_rst),
        .data_input(data_in),
        .data_pre  (data_pre),
        .data_com  (data_com)
    );


endmodule
