module extract #(parameter N = 16,L = 16,M = 8) (
    input clk,                          // Clock signal 
    input reset,                        // Reset signal, active high
    input [N-1:0] datain,               // N-bit input data
    input [L-1:0] seed1 [M-1:0],        // seed1 is used to perform shift dot product with the selected L-bit sequence
    input [$clog2(N)-1:0] seed2 [M-1:0],// seed2 is used to select L-bit bit sequence from input data
    output reg [M-1:0] dataout          // M-bit output data
);
    
    reg [M-1:0] inter_data;             // Intermediate data to hold the results of the shift dot products
    reg [L-1:0] dot_data [M-1:0];       // M L-bit sequences selected from datain based on seed2
    reg [L-1:0] dot_data_reg [M-1:0];   // Array holding M L-bit sequences selected from datain based on seed2
    reg [M-1:0] out_reg;                // wrappper for the final output
    // The datasel module selects L-bit sequences from the N-bit input data based on the seed2 values
    // It uses the seed2 to index into the datain and extract the required bits
    // The dot module performs the shift dot product of the selected L-bit sequence with the corresponding seed1
    genvar gv_i;
    generate
        for (gv_i = 0; gv_i < M; gv_i = gv_i + 1)
            begin: dot
                datasel #(.LENGTH(N),.INDEX($clog2(N)),.EXTEND(L)) A0(
                    .clk(clk),
                    .reset(reset),
                    .datain(datain),
                    .seed(seed2[gv_i]),
                    .dataout(dot_data[gv_i])
                );
				Assign #(.L(L)) u2(
                    .clk(clk),
                    .reset(reset),
					.in (dot_data[gv_i]),
					.out(dot_data_reg[gv_i])
				); 
                dot #(.LENGTH(L)) A2(
                    .clk(clk),
                    .reset(reset),
                    .seed({seed1[gv_i]}),
                    .data({dot_data_reg[gv_i][0],dot_data_reg[gv_i][L-1:1]}),
                    .out(inter_data[gv_i])
                );
            end
    endgenerate

    // The result is stored in inter_data
    always @(posedge clk) begin
        if(reset)begin
            out_reg <= 0;
        end 
        else begin
            out_reg <= inter_data;
        end
    end
    
    always@(posedge clk)begin
        if(reset)begin
            dataout <= 0;
        end
        else begin
            dataout <= out_reg;
        end
    end
    
endmodule