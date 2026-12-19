// Trevisan extractor with one circular-window inner product per output bit.
// Sample datain and total_seed together at edge k. The result is valid at
// edge k+7. A synchronous, active-high reset discards all pending frames.
module Trevisan #(
    parameter integer N = 512,  // Input bits
    parameter integer M = 8,    // Output bits
    parameter integer L = 111,  // Mask bits per lane
    parameter integer W = 1,    // Shared bits between adjacent seed segments
    parameter integer T = M * (L + $clog2(N)) - (M - 1) * W
) (
    input  wire         clk,
    input  wire         reset,
    input  wire [N-1:0] datain,
    input  wire [T-1:0] total_seed,
    output reg  [M-1:0] dataout
);

    localparam integer INDEX   = $clog2(N);
    localparam integer SEGMENT = L + INDEX;
    localparam integer STRIDE  = SEGMENT - W;
    localparam integer LATENCY = 7;

    generate
        if ((N < 2) || ((N & (N - 1)) != 0) || (M < 1) || (L < 2) ||
            (L > N) || (W < 0) || (2 * W > SEGMENT) ||
            (T != SEGMENT + (M - 1) * STRIDE)) begin : invalid_parameters
            initial $error("Check the input length, mask length, overlap and total seed length.");
        end
    endgenerate

    // The selectors capture their offsets on the same edge as data_q.
    (* max_fanout = 12 *) reg [N-1:0] data_q;
    wire [M-1:0] results;

    always @(posedge clk)
        data_q <= datain;

    genvar i;
    generate
        for (i = 0; i < M; i = i + 1) begin : lanes
            // Lane i starts at bit 119*i. The last segment ends at bit 952.
            localparam integer FIRST = i * STRIDE;
            wire [L-1:0]     mask   = total_seed[FIRST +: L];
            wire [INDEX-1:0] offset = total_seed[FIRST + L +: INDEX];
            wire [L:0]       window;
            wire             odd;

            datasel #(.N(N), .L(L)) u_select (
                .clk    (clk),
                .data_q (data_q),
                .offset (offset),
                .window (window),
                .odd    (odd)
            );

            dot #(.L(L)) u_dot (
                .clk    (clk),
                .mask   (mask),
                .window (window),
                .odd    (odd),
                .out    (results[i])
            );
        end
    endgenerate

    // Reset only the validity pipeline and the output. The first seven
    // rising edges after reset fill the pipeline and keep dataout at zero.
    reg [LATENCY-1:0] valid;

    always @(posedge clk) begin
        if (reset) begin
            valid   <= '0;
            dataout <= '0;
        end else begin
            valid   <= {valid[LATENCY-2:0], 1'b1};
            dataout <= valid[LATENCY-1] ? results : '0;
        end
    end

endmodule
