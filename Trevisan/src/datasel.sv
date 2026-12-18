// Select a circular window in four registered steps. The top module
// registers the input word on the same edge that captures the offset.
// The last offset bit chooses between two adjacent windows in dot.
module datasel #(
    parameter integer LENGTH = 512,
    parameter integer INDEX  = 9,
    parameter integer EXTEND = 229
) (
    input  wire              clk,
    input  wire [LENGTH-1:0] datain,
    input  wire [INDEX-1:0]  seed,
    output wire [EXTEND:0]   window,
    output wire              odd
);

    (* shreg_extract = "no", max_fanout = 48 *)
    reg [INDEX-1:0] offset [0:4];
    integer i;
    always @(posedge clk) begin
        offset[0] <= seed;
        for (i = 1; i < 5; i = i + 1)
            offset[i] <= offset[i-1];
    end

    // The default steps are 128, 32, 8 and 2 bits. Keep only the bits
    // that a later stage can select (356, 260, 236 and 230 bits).
    wire [2*LENGTH-1:0] stage [0:4];
    assign stage[0] = {datain, datain};

    genvar k;
    generate
        for (k = 0; k < 4; k = k + 1) begin : select_stage
            // Divide the high offset bits between four stages. Bit 0 goes to dot.
            localparam integer LEFT  = 1 + ((INDEX-1) * (4-k) + 3) / 4;
            localparam integer SHIFT = 1 + ((INDEX-1) * (3-k) + 3) / 4;
            localparam integer BITS  = LEFT - SHIFT;
            localparam integer STEP  = 1 << SHIFT;
            localparam integer WIDTH = EXTEND + STEP - 1;
            reg [WIDTH-1:0] selected;

            if (BITS > 2) begin : wide
                always @(posedge clk)
                    selected <= stage[k][offset[k][SHIFT +: BITS] * STEP +: WIDTH];
            end else if (BITS == 2) begin : four_way
                always @(posedge clk) begin
                    case (offset[k][SHIFT +: 2])
                        2'd0: selected <= stage[k][0      +: WIDTH];
                        2'd1: selected <= stage[k][STEP   +: WIDTH];
                        2'd2: selected <= stage[k][2*STEP +: WIDTH];
                        2'd3: selected <= stage[k][3*STEP +: WIDTH];
                    endcase
                end
            end else if (BITS == 1) begin : two_way
                always @(posedge clk)
                    selected <= offset[k][SHIFT] ? stage[k][STEP +: WIDTH] : stage[k][0 +: WIDTH];
            end else begin : delay
                always @(posedge clk)
                    selected <= stage[k][0 +: WIDTH];
            end

            assign stage[k+1] = {{(2*LENGTH-WIDTH){1'b0}}, selected};
        end
    endgenerate

    assign window = stage[4][EXTEND:0];
    assign odd    = offset[4][0];

endmodule
