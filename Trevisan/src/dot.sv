// Complete the window selection and compute one binary inner product.
// Window index 0 is the first element of the sequence in the paper.
module dot #(
    parameter integer L = 111
) (
    input  wire         clk,
    input  wire [L-1:0] mask,
    input  wire [L:0]   window,
    input  wire         odd,
    output wire         out
);

    // Capture the mask with the input, then delay it for the four shifts.
    (* srl_style = "srl" *) reg [L-1:0] delay_q [0:4];
    integer i;
    always @(posedge clk) begin
        delay_q[0] <= mask;
        for (i = 1; i <= 4; i = i + 1)
            delay_q[i] <= delay_q[i-1];
    end

    localparam integer PAIRS  = (L + 1) / 2;
    localparam integer GROUPS = (PAIRS + 5) / 6;
    wire [L-1:0] selected = odd ? window[L:1] : window[L-1:0];

    // Rotate the sequence right by one position. The last element moves
    // to index 0. Each other element moves from index j to index j+1.
    wire [L-1:0] rotated;
    assign rotated[0]     = selected[L-1];
    assign rotated[L-1:1] = selected[L-2:0];

    // For odd L, pair the wrapped element with zero. All other pairs
    // use adjacent window elements and fit in one LUT6 per pair.
    wire [2*PAIRS-1:0] products = {rotated & delay_q[4], {(2*PAIRS-L){1'b0}}};
    reg  [PAIRS-1:0] pairs;
    reg  [GROUPS-1:0] partial;
    wire [6*GROUPS-1:0] padded = {{(6*GROUPS-PAIRS){1'b0}}, pairs};

    genvar p, g;
    generate
        for (p = 0; p < PAIRS; p = p + 1) begin : pair
            always @(posedge clk)
                pairs[p] <= ^products[2*p +: 2];
        end

        for (g = 0; g < GROUPS; g = g + 1) begin : reduce
            always @(posedge clk)
                partial[g] <= ^padded[6*g +: 6];
        end
    endgenerate

    // The top module registers this final parity at edge k+7.
    assign out = ^partial;

endmodule
