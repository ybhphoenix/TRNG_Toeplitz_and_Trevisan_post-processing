module datasel #(
    parameter integer LENGTH = 512,  // Length of the input data
    parameter integer INDEX  = 9,    // Index size for selecting bits
    parameter integer EXTEND = 16    // Length of the select sequence
) (
    input  wire              clk,      // Clock signal
    input  wire              reset,    // Reset signal, active high
    input  wire [LENGTH-1:0] datain,   // N-bit input data
    input  wire [INDEX-1:0]  seed,     // Seed used to select bits from datain
    output reg  [EXTEND-1:0] dataout   // Output data wire
);

    reg [LENGTH+EXTEND-1:0] temp;  // Temporary register to hold extended data

    always @(posedge clk) begin
        if (reset)
            temp <= '0;
        else
            temp <= {datain[EXTEND-1:0], datain};  // Prevent index data overflow and extend input data
    end

    // Select EXTEND bits from the temp register starting from the position specified by seed
    // The output dataout is updated with the selected bits
    always @(posedge clk) begin
        if (reset)
            dataout <= '0;
        else
            dataout <= temp[seed +: EXTEND];
    end

endmodule
