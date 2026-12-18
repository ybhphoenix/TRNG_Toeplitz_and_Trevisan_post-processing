module extract #(
    parameter integer N = 16,
    parameter integer L = 16,
    parameter integer M = 8
) (
    input  wire                 clk,            // Clock signal
    input  wire                 reset,          // Reset signal, active high
    input  wire [N-1:0]         datain,         // N-bit input data
    input  wire [L-1:0]         seed1 [M-1:0],  // seed1 is used to perform shift dot product with the selected L-bit sequence
    input  wire [$clog2(N)-1:0] seed2 [M-1:0],  // seed2 is used to select L-bit bit sequence from input data
    output reg  [M-1:0]         dataout         // M-bit output data
);

    wire [M-1:0] inter_data;            // Intermediate data to hold the results of the shift dot products
    wire [L-1:0] dot_data     [M-1:0];  // M L-bit sequences selected from datain based on seed2
    reg  [L-1:0] dot_data_reg [M-1:0];  // Array holding M L-bit sequences selected from datain based on seed2
    reg  [M-1:0] out_reg;               // wrappper for the final output

    // The datasel module selects L-bit sequences from the N-bit input data based on the seed2 values
    // It uses the seed2 to index into the datain and extract the required bits
    // The dot module performs the shift dot product of the selected L-bit sequence with the corresponding seed1
    localparam integer GROUP_BITS = 64;
    localparam integer GROUPS = (L + GROUP_BITS - 1) / GROUP_BITS;

    genvar i, g;
    generate
        for (i = 0; i < M; i = i + 1) begin : lanes
            datasel #(
                .LENGTH(N),
                .INDEX ($clog2(N)),
                .EXTEND(L)
            ) u_datasel (
                .clk     (clk),
                .reset   (reset),
                .datain  (datain),
                .seed    (seed2[i]),
                .dataout (dot_data[i])
            );

            always @(posedge clk) begin
                if (reset)
                    dot_data_reg[i] <= '0;
                else
                    dot_data_reg[i] <= dot_data[i];
            end

            wire [L-1:0]      rotated = {dot_data_reg[i][0], dot_data_reg[i][L-1:1]};
            wire [GROUPS-1:0] partial;

            for (g = 0; g < GROUPS; g = g + 1) begin : groups
                localparam integer FIRST = g * GROUP_BITS;
                localparam integer WIDTH = (L - FIRST < GROUP_BITS) ? L - FIRST : GROUP_BITS;

                dot #(
                    .LENGTH(WIDTH)
                ) u_dot (
                    .clk   (clk),
                    .reset (reset),
                    .seed  (seed1[i][FIRST +: WIDTH]),
                    .data  (rotated[FIRST +: WIDTH]),
                    .out   (partial[g])
                );
            end

            assign inter_data[i] = ^partial;
        end
    endgenerate

    // The result is stored in inter_data
    always @(posedge clk) begin
        if (reset) begin
            out_reg <= '0;
            dataout <= '0;
        end else begin
            out_reg <= inter_data;
            dataout <= out_reg;
        end
    end

endmodule
