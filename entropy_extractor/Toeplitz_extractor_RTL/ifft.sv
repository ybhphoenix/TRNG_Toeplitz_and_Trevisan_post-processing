module ifft #(parameter M=576,N=768,T=16,K=16) (
    input clk,
    input reset,
    input [T+K-2:0] mul_fft [M/T-1:0],
    input [M/T-1:0] fft_done,
    output reg [M-1:0] sum_reg,
    output reg [  4:0] count
);
    localparam HE = T+K;
    reg [M/T-1:0] valid,valid_reg;
    reg [T+K-1:0] med_inter [M/T-1:0];
     
    genvar i;
    generate
        for (i = 0; i < M/T; i = i + 1)
            begin: ifft
                fft32 #(.DATA_NUM(128)) ifft(
                    .clk(clk),
                    .en((~reset)&&fft_done[i]),
                    .in_real({mul_fft[i],1'b0}),
                    .in_imag({HE{1'b0}}),
                    .out_real(med_inter[i]),
                    .out_imag(),
                    .valid(valid[i])
                );
                Assign #(.L(T)) A1(
                    .clk(clk),
                    .en((~reset)&&(valid[i])),
                    .in(med_inter[i][T+6:7]),
                    .out(sum_reg[i*T+:T])
                );
            end
    endgenerate
    
    always@(posedge clk)begin
        if(reset) begin
            valid_reg <= 0;
        end
        else begin
            valid_reg <= valid; 
        end             
    end
    
    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
        end else if(&valid_reg && count==5'd9) begin
            count <= 1;
        end else if(&valid_reg && count!=5'd9) begin
            count <= count + 1;
        end
    end

endmodule
