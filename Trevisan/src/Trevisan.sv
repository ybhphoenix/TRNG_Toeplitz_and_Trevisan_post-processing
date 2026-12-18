// Trevisan extractor. A frame is sampled on every rising edge with reset low.
// The word sampled at edge t produces dataout just after edge t+7.
// A synchronous reset discards all pending words and clears the output.
module Trevisan #(
    parameter integer N = 512,
    parameter integer M = 8,
    parameter integer L = 229,
    parameter integer T = 1855
) (
    input  wire         clk,
    input  wire         reset,
    input  wire [N-1:0] datain,
    input  wire [T-1:0] total_seed,
    output reg  [M-1:0] dataout
);

    // The weak design uses a stride of ceil(0.97 * CHUNK).
    localparam integer INDEX  = $clog2(N);
    localparam integer CHUNK  = L + INDEX;
    localparam integer STRIDE = (97 * CHUNK + 99) / 100;

    // Offsets address all N data bits. The final lane must fit in T bits.
    generate
        if ((N < 2) || ((N & (N-1)) != 0) || (M < 1) || (L < 2) || (L > N) ||
            (T < (M-1) * STRIDE + CHUNK)) begin : invalid_parameters
            initial $error("Check N (power of two), M, L and the required seed length T.");
        end
    endgenerate

    // Limit the load on the input registers that drive all eight lanes.
    (* max_fanout = 12 *) reg [N-1:0] data_q;
    wire [M-1:0] results;

    always @(posedge clk)
        data_q <= datain;

    genvar i;
    generate
        for (i = 0; i < M; i = i + 1) begin : lanes
            localparam integer FIRST = i * STRIDE;
            wire [L-1:0]     mask   = total_seed[FIRST +: L];
            wire [INDEX-1:0] offset = total_seed[FIRST+L +: INDEX];
            wire [L:0]       window;
            wire             odd;

            datasel #(
                .LENGTH(N),
                .INDEX (INDEX),
                .EXTEND(L)
            ) u_select (
                .clk     (clk),
                .datain  (data_q),
                .seed    (offset),
                .window  (window),
                .odd     (odd)
            );

            dot #(
                .LENGTH(L)
            ) u_dot (
                .clk    (clk),
                .seed   (mask),
                .window (window),
                .odd    (odd),
                .out    (results[i])
            );
        end
    endgenerate

    // Only the validity pipeline and the output require reset. No internal
    // data can reach the output until a complete frame has traversed the core.
    reg [6:0] valid;
    always @(posedge clk) begin
        if (reset) begin
            valid   <= '0;
            dataout <= '0;
        end else begin
            valid   <= {valid[5:0], 1'b1};
            dataout <= valid[6] ? results : '0;
        end
    end

endmodule
