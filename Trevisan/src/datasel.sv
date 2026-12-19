// Select two adjacent circular windows. Four registered shifts consume
// the upper offset bits. The dot module uses the last bit (odd).
module datasel #(
    parameter integer N = 512,
    parameter integer L = 111
) (
    input  wire                 clk,
    input  wire [N-1:0]         data_q,
    input  wire [$clog2(N)-1:0] offset,
    output wire [L:0]           window,
    output wire                 odd
);

    localparam integer INDEX = $clog2(N);
    localparam integer WIDTH = N + L - 1;

    // Append the start of the input so a window can cross bit N-1.
    wire [WIDTH-1:0] stage [0:4];
    assign stage[0] = {data_q[L-2:0], data_q};

    (* shreg_extract = "no", max_fanout = 48 *) reg [INDEX-1:0] index_q [0:4];
    always @(posedge clk)
        index_q[0] <= offset;

    genvar k;
    generate
        for (k = 0; k < 4; k = k + 1) begin : select_stage
            // For N=512 the shift units are 128, 32, 8 and 2 bits.
            // Retain only the 238, 142, 118 and 112 bits still in use.
            localparam integer HI   = 1 + ((INDEX - 1) * (4 - k) + 3) / 4;
            localparam integer LO   = 1 + ((INDEX - 1) * (3 - k) + 3) / 4;
            localparam integer STEP = 1 << LO;
            localparam integer KEEP = L + STEP - 1;
            reg [KEEP-1:0] selected;

            always @(posedge clk)
                index_q[k+1] <= index_q[k];

            if (HI == LO) begin : delay_only
                always @(posedge clk)
                    selected <= stage[k][KEEP-1:0];
            end else begin : shift
                wire [HI-LO-1:0] choice = index_q[k][HI-1:LO];
                always @(posedge clk)
                    selected <= stage[k][choice * STEP +: KEEP];
            end

            assign stage[k+1] = {{(WIDTH-KEEP){1'b0}}, selected};
        end
    endgenerate

    assign window = stage[4][L:0];
    assign odd    = index_q[4][0];

endmodule
