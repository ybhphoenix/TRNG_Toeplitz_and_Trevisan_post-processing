module sum #(parameter M=576,N=768,T=16,K=16) (
    input clk,
    input reset,
    input [4:0] count,
    input [M-1:0] sum_reg,
    input [M-1:0] data_pre,
    output reg [M-1:0] ans
);
    reg  [M-1:0] inter_reg;
    reg  [M-1:0] data_pre_reg;
    
    always@(posedge clk)begin
        if(reset)begin
            inter_reg <= 0;
            data_pre_reg <= 0;
            ans <= 0;
        end
        else if(count==0)begin
            inter_reg <= sum_reg;
            data_pre_reg <= data_pre;
            ans <= ans;
        end
        else if(count==5'd9)begin
            inter_reg <= sum_reg;
            data_pre_reg <= data_pre;
            ans <= inter_reg ^ data_pre_reg;
        end
        else begin
            inter_reg <= inter_reg ^ sum_reg;
            data_pre_reg <= data_pre_reg;
            ans <= ans;
        end
    end
    
    

    
endmodule