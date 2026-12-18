// Combine the one-bit window selection with the binary inner product.
// Moving the right rotation of the data to a left rotation of the mask
// preserves the product and keeps adjacent data bits in the same pair.
module dot #(
    parameter integer LENGTH = 229
) (
    input  wire              clk,
    input  wire [LENGTH-1:0] seed,
    input  wire [LENGTH:0]   window,
    input  wire              odd,
    output wire              out
);

    // Delay the mask to the fourth window stage. Only the output and
    // validity registers in Trevisan need a reset.
    (* srl_style = "srl" *) reg [LENGTH-1:0] masks [0:4];
    integer i;
    always @(posedge clk) begin
        masks[0] <= seed;
        for (i = 1; i < 5; i = i + 1)
            masks[i] <= masks[i-1];
    end

    wire [LENGTH-1:0] rotated = {masks[4][LENGTH-2:0], masks[4][LENGTH-1]};
    localparam integer PAIRS  = (LENGTH + 1) / 2;
    localparam integer GROUPS = (PAIRS + 5) / 6;
    reg [PAIRS-1:0]  pairs;
    reg [GROUPS-1:0] partial;

    // Three data bits, two mask bits and the offset bit fit one LUT6.
    genvar p, g;
    generate
        for (p = 0; p < LENGTH/2; p = p + 1) begin : pair
            wire [1:0] bits = odd ? window[2*p+1 +: 2] : window[2*p +: 2];
            always @(posedge clk)
                pairs[p] <= ^(bits & rotated[2*p +: 2]);
        end

        if (LENGTH % 2 != 0) begin : last
            always @(posedge clk)
                pairs[PAIRS-1] <= (odd ? window[LENGTH] : window[LENGTH-1]) & rotated[LENGTH-1];
        end

        for (g = 0; g < GROUPS; g = g + 1) begin : reduce
            localparam integer FIRST = 6 * g;
            localparam integer WIDTH = (PAIRS - FIRST < 6) ? PAIRS - FIRST : 6;
            always @(posedge clk)
                partial[g] <= ^pairs[FIRST +: WIDTH];
        end
    endgenerate

    assign out = ^partial;

endmodule
