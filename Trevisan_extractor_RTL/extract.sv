module extract #(parameter N = 16,L = 16,M = 8) (
    input clk,
    input reset,
    input [N-1:0] datain,
    input [L-1:0] seed1 [M-1:0],
    input [$clog2(N)-1:0] seed2 [M-1:0],
    output reg [M-1:0] dataout
);
    
    reg [M-1:0] inter_data;
    reg [L-1:0] dot_data [M-1:0];


    genvar gv_i;
    generate
        for (gv_i = 0; gv_i < M; gv_i = gv_i + 1)
            begin: dot
                datasel #(
                    .LENGTH(N),
                    .INDEX($clog2(N)),
                    .EXTEND(L)) 
                A0( .clk(clk),
                    .reset(reset),
                    .datain(datain),
                    .seed(seed2[gv_i]),
                    .dataout(dot_data[gv_i])
                );
                dot #(
                    .LENGTH(L)) 
                A1( .clk(clk),
                    .reset(reset),
                    .seed({seed1[gv_i]}),
                    .data({dot_data[gv_i][0],dot_data[gv_i][L-1:1]}),
                    .out(inter_data[gv_i])
                );
            end
    endgenerate
    
    always @(posedge clk) begin
        if(reset)begin
            dataout <= 0;
        end 
        else begin
            dataout <= inter_data;
        end
        
    end

endmodule