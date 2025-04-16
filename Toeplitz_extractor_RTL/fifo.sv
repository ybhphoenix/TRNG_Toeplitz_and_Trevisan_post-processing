module fifo #(parameter M=576,N=768,T=16,K=16) (
    input clk,reset,
    input [N-1:0] data_input,
    output reg [M-1:0] data_pre,
    output reg [K-1:0] data_com
);

    reg [  9:0] cnt;
    reg [N-1:0] data_input_reg;
    
    always @(posedge clk) begin
        if(reset)begin
            data_input_reg <= 0;
        end
        else if(cnt==0)begin
            data_input_reg <= data_input;   
        end
        else begin
            data_input_reg <= {{K{1'b0}},data_input_reg[N-1:K]};   
        end
    end
    
    always @(posedge clk) begin
        if(reset)begin
            data_pre <= 0;
            data_com <= 0;
        end
        else if(cnt==1) begin
            data_pre <= data_input_reg[N-1:N-M];
            data_com <= data_input_reg[K-1:0];
        end 
        else begin
            data_pre <= data_pre;
            data_com <= data_input_reg[K-1:0];
        end
    end
    
    always @(posedge clk) begin
        if(reset)begin
            cnt <= 0;
        end
        else if(cnt==10'd8) begin
            cnt <= 0;
        end 
        else begin
            cnt <= cnt + 1;
        end   
    end
        
        
endmodule