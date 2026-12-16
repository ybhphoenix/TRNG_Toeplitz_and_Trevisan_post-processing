// Compute the spectrum of one 127-bit seed window during a seed update.
// Pulse start to clear all bins. On each of the next 127 advance cycles,
// present the next bit, starting at the lowest seed address. The first bit
// represents degree 126. Each bin applies y = y * alpha^e XOR bit_in.
// Use the same basis and bin order as gf_forward. Hold y during table writes.
module gf_seed_serial (
    input  wire         clk,
    input  wire         start,
    input  wire         advance,
    input  wire         bit_in,
    output reg  [126:0] y
);

    always @(posedge clk) begin
        if (start)
            y <= 0;
        else if (advance) begin
            // Accumulate parity at the DC bin.
            y[0] <= y[0] ^ bit_in;

            // Horner update at alpha^1 for y[7:1].
            y[1] <= y[7] ^ bit_in;
            y[2] <= y[1] ^ y[7];
            y[3] <= y[2];
            y[4] <= y[3];
            y[5] <= y[4];
            y[6] <= y[5];
            y[7] <= y[6];

            // Horner update at alpha^3 for y[14:8].
            y[8] <= y[12] ^ bit_in;
            y[9] <= y[12] ^ y[13];
            y[10] <= y[13] ^ y[14];
            y[11] <= y[8] ^ y[14];
            y[12] <= y[9];
            y[13] <= y[10];
            y[14] <= y[11];

            // Horner update at alpha^5 for y[21:15].
            y[15] <= y[17] ^ bit_in;
            y[16] <= y[17] ^ y[18];
            y[17] <= y[18] ^ y[19];
            y[18] <= y[19] ^ y[20];
            y[19] <= y[20] ^ y[21];
            y[20] <= y[15] ^ y[21];
            y[21] <= y[16];

            // Horner update at alpha^7 for y[28:22].
            y[22] <= y[22] ^ y[28] ^ bit_in;
            y[23] <= y[22] ^ y[23] ^ y[28];
            y[24] <= y[23] ^ y[24];
            y[25] <= y[24] ^ y[25];
            y[26] <= y[25] ^ y[26];
            y[27] <= y[26] ^ y[27];
            y[28] <= y[27] ^ y[28];

            // Horner update at alpha^9 for y[35:29].
            y[29] <= y[33] ^ y[34] ^ bit_in;
            y[30] <= y[33] ^ y[35];
            y[31] <= y[29] ^ y[34];
            y[32] <= y[29] ^ y[30] ^ y[35];
            y[33] <= y[30] ^ y[31];
            y[34] <= y[31] ^ y[32];
            y[35] <= y[32] ^ y[33];

            // Horner update at alpha^11 for y[42:36].
            y[36] <= y[38] ^ y[39] ^ bit_in;
            y[37] <= y[38] ^ y[40];
            y[38] <= y[39] ^ y[41];
            y[39] <= y[40] ^ y[42];
            y[40] <= y[36] ^ y[41];
            y[41] <= y[36] ^ y[37] ^ y[42];
            y[42] <= y[37] ^ y[38];

            // Horner update at alpha^13 for y[49:43].
            y[43] <= y[43] ^ y[44] ^ y[49] ^ bit_in;
            y[44] <= y[43] ^ y[45] ^ y[49];
            y[45] <= y[44] ^ y[46];
            y[46] <= y[45] ^ y[47];
            y[47] <= y[46] ^ y[48];
            y[48] <= y[47] ^ y[49];
            y[49] <= y[43] ^ y[48];

            // Horner update at alpha^15 for y[56:50].
            y[50] <= y[54] ^ y[56] ^ bit_in;
            y[51] <= y[50] ^ y[54] ^ y[55] ^ y[56];
            y[52] <= y[51] ^ y[55] ^ y[56];
            y[53] <= y[50] ^ y[52] ^ y[56];
            y[54] <= y[51] ^ y[53];
            y[55] <= y[52] ^ y[54];
            y[56] <= y[53] ^ y[55];

            // Horner update at alpha^19 for y[63:57].
            y[57] <= y[57] ^ y[59] ^ y[63] ^ bit_in;
            y[58] <= y[57] ^ y[58] ^ y[59] ^ y[60] ^ y[63];
            y[59] <= y[58] ^ y[59] ^ y[60] ^ y[61];
            y[60] <= y[59] ^ y[60] ^ y[61] ^ y[62];
            y[61] <= y[60] ^ y[61] ^ y[62] ^ y[63];
            y[62] <= y[57] ^ y[61] ^ y[62] ^ y[63];
            y[63] <= y[58] ^ y[62] ^ y[63];

            // Horner update at alpha^21 for y[70:64].
            y[64] <= y[64] ^ y[68] ^ y[69] ^ y[70] ^ bit_in;
            y[65] <= y[64] ^ y[65] ^ y[68];
            y[66] <= y[64] ^ y[65] ^ y[66] ^ y[69];
            y[67] <= y[64] ^ y[65] ^ y[66] ^ y[67] ^ y[70];
            y[68] <= y[65] ^ y[66] ^ y[67] ^ y[68];
            y[69] <= y[66] ^ y[67] ^ y[68] ^ y[69];
            y[70] <= y[67] ^ y[68] ^ y[69] ^ y[70];

            // Horner update at alpha^23 for y[77:71].
            y[71] <= y[73] ^ y[74] ^ y[75] ^ y[76] ^ bit_in;
            y[72] <= y[73] ^ y[77];
            y[73] <= y[71] ^ y[74];
            y[74] <= y[71] ^ y[72] ^ y[75];
            y[75] <= y[71] ^ y[72] ^ y[73] ^ y[76];
            y[76] <= y[71] ^ y[72] ^ y[73] ^ y[74] ^ y[77];
            y[77] <= y[72] ^ y[73] ^ y[74] ^ y[75];

            // Horner update at alpha^27 for y[84:78].
            y[78] <= y[78] ^ y[79] ^ y[82] ^ bit_in;
            y[79] <= y[80] ^ y[82] ^ y[83];
            y[80] <= y[81] ^ y[83] ^ y[84];
            y[81] <= y[78] ^ y[82] ^ y[84];
            y[82] <= y[79] ^ y[83];
            y[83] <= y[80] ^ y[84];
            y[84] <= y[78] ^ y[81];

            // Horner update at alpha^29 for y[91:85].
            y[85] <= y[87] ^ y[91] ^ bit_in;
            y[86] <= y[85] ^ y[87] ^ y[88] ^ y[91];
            y[87] <= y[86] ^ y[88] ^ y[89];
            y[88] <= y[87] ^ y[89] ^ y[90];
            y[89] <= y[88] ^ y[90] ^ y[91];
            y[90] <= y[85] ^ y[89] ^ y[91];
            y[91] <= y[86] ^ y[90];

            // Horner update at alpha^31 for y[98:92].
            y[92] <= y[92] ^ y[96] ^ y[98] ^ bit_in;
            y[93] <= y[92] ^ y[93] ^ y[96] ^ y[97] ^ y[98];
            y[94] <= y[93] ^ y[94] ^ y[97] ^ y[98];
            y[95] <= y[92] ^ y[94] ^ y[95] ^ y[98];
            y[96] <= y[93] ^ y[95] ^ y[96];
            y[97] <= y[94] ^ y[96] ^ y[97];
            y[98] <= y[95] ^ y[97] ^ y[98];

            // Horner update at alpha^43 for y[105:99].
            y[99] <= y[99] ^ y[101] ^ y[103] ^ bit_in;
            y[100] <= y[100] ^ y[101] ^ y[102] ^ y[103] ^ y[104];
            y[101] <= y[101] ^ y[102] ^ y[103] ^ y[104] ^ y[105];
            y[102] <= y[99] ^ y[102] ^ y[103] ^ y[104] ^ y[105];
            y[103] <= y[100] ^ y[103] ^ y[104] ^ y[105];
            y[104] <= y[99] ^ y[101] ^ y[104] ^ y[105];
            y[105] <= y[100] ^ y[102] ^ y[105];

            // Horner update at alpha^47 for y[112:106].
            y[106] <= y[106] ^ y[109] ^ y[110] ^ y[111] ^ y[112] ^ bit_in;
            y[107] <= y[106] ^ y[107] ^ y[109];
            y[108] <= y[106] ^ y[107] ^ y[108] ^ y[110];
            y[109] <= y[106] ^ y[107] ^ y[108] ^ y[109] ^ y[111];
            y[110] <= y[106] ^ y[107] ^ y[108] ^ y[109] ^ y[110] ^ y[112];
            y[111] <= y[107] ^ y[108] ^ y[109] ^ y[110] ^ y[111];
            y[112] <= y[108] ^ y[109] ^ y[110] ^ y[111] ^ y[112];

            // Horner update at alpha^55 for y[119:113].
            y[113] <= y[114] ^ y[119] ^ bit_in;
            y[114] <= y[113] ^ y[114] ^ y[115] ^ y[119];
            y[115] <= y[114] ^ y[115] ^ y[116];
            y[116] <= y[115] ^ y[116] ^ y[117];
            y[117] <= y[116] ^ y[117] ^ y[118];
            y[118] <= y[117] ^ y[118] ^ y[119];
            y[119] <= y[113] ^ y[118] ^ y[119];

            // Horner update at alpha^63 for y[126:120].
            y[120] <= y[120] ^ y[124] ^ bit_in;
            y[121] <= y[121] ^ y[124] ^ y[125];
            y[122] <= y[122] ^ y[125] ^ y[126];
            y[123] <= y[120] ^ y[123] ^ y[126];
            y[124] <= y[121] ^ y[124];
            y[125] <= y[122] ^ y[125];
            y[126] <= y[123] ^ y[126];
        end
    end
endmodule
