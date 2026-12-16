// Distributed RAM for one seven-bit partial product on a Xilinx 7-series device.
// The four two-bit ports share one address. The eighth bit is unused.
// Writes are synchronous. Reads are combinational. The seed loader initializes
// every address that can be selected before it asserts seed_loaded.
module gf_table (
    input  wire       clk,
    input  wire       we,
    input  wire [4:0] a,    // Window select followed by the partial-product index.
    input  wire [6:0] d,
    output wire [6:0] q
);

    wire unused;

    RAM32M mem (
        .WCLK  (clk),
        .WE    (we),
        .ADDRA (a),
        .ADDRB (a),
        .ADDRC (a),
        .ADDRD (a),
        .DIA   (d[1:0]),
        .DIB   (d[3:2]),
        .DIC   (d[5:4]),
        .DID   ({1'b0, d[6]}),
        .DOA   (q[1:0]),
        .DOB   (q[3:2]),
        .DOC   (q[5:4]),
        .DOD   ({unused, q[6]})
    );
endmodule
