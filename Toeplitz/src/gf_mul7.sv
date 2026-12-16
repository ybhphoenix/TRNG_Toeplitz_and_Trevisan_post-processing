// Multiply two elements of GF(2^7) modulo z^7 + z + 1.
// Bit i is the coefficient of z^i. Register the polynomial product,
// then reduce it combinationally. The seed loader uses this one-stage
// multiplier to generate the low and high partial-product tables.
module gf_mul7 (
    input  wire       clk,
    input  wire [6:0] a,
    input  wire [6:0] b,
    output wire [6:0] p
);

    reg [12:0] u;

    // Form each coefficient of the degree-12 carryless product.
    always @(posedge clk) begin
        u[0] <= (a[0] & b[0]);
        u[1] <= (a[0] & b[1]) ^ (a[1] & b[0]);
        u[2] <= (a[0] & b[2]) ^ (a[1] & b[1]) ^ (a[2] & b[0]);
        u[3] <= (a[0] & b[3]) ^ (a[1] & b[2]) ^ (a[2] & b[1]) ^ (a[3] & b[0]);
        u[4] <= (a[0] & b[4]) ^ (a[1] & b[3]) ^ (a[2] & b[2]) ^ (a[3] & b[1]) ^ (a[4] & b[0]);
        u[5] <= (a[0] & b[5]) ^ (a[1] & b[4]) ^ (a[2] & b[3]) ^ (a[3] & b[2]) ^ (a[4] & b[1])
              ^ (a[5] & b[0]);
        u[6] <= (a[0] & b[6]) ^ (a[1] & b[5]) ^ (a[2] & b[4]) ^ (a[3] & b[3]) ^ (a[4] & b[2])
              ^ (a[5] & b[1]) ^ (a[6] & b[0]);
        u[7] <= (a[1] & b[6]) ^ (a[2] & b[5]) ^ (a[3] & b[4]) ^ (a[4] & b[3]) ^ (a[5] & b[2])
              ^ (a[6] & b[1]);
        u[8] <= (a[2] & b[6]) ^ (a[3] & b[5]) ^ (a[4] & b[4]) ^ (a[5] & b[3]) ^ (a[6] & b[2]);
        u[9] <= (a[3] & b[6]) ^ (a[4] & b[5]) ^ (a[5] & b[4]) ^ (a[6] & b[3]);
        u[10] <= (a[4] & b[6]) ^ (a[5] & b[5]) ^ (a[6] & b[4]);
        u[11] <= (a[5] & b[6]) ^ (a[6] & b[5]);
        u[12] <= (a[6] & b[6]);
    end

    // Reduce the high coefficients with z^7 = z + 1.
    assign p[0] = u[0] ^ u[7];
    assign p[1] = u[1] ^ u[7] ^ u[8];
    assign p[2] = u[2] ^ u[8] ^ u[9];
    assign p[3] = u[3] ^ u[9] ^ u[10];
    assign p[4] = u[4] ^ u[10] ^ u[11];
    assign p[5] = u[5] ^ u[11] ^ u[12];
    assign p[6] = u[6] ^ u[12];
endmodule
