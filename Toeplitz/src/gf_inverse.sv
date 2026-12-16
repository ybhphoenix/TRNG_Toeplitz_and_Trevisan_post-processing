// Recover samples 63..126 of a 127-point inverse transform.
// These 64 samples give the valid Toeplitz block after circular convolution.
// With bin exponents e in gf_forward order, sample n is the DC bit XOR
// the sum of Tr(X[e] * alpha^(-e*n)). The field trace returns a single bit.
// In characteristic two the inverse scale factor 1/127 equals one.
//
// The fixed XOR network shares parities of small input groups. Register
// partial trace sums once, then reduce each row to one output bit.
module gf_inverse (
    input  wire         clk,
    input  wire [126:0] x,
    output wire [63:0]  y
);

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr0 = x[4] ^ x[7];
    (* keep = "true" *) wire pr1 = x[16] ^ x[19];
    (* keep = "true" *) wire pr2 = x[28] ^ x[31];
    (* keep = "true" *) wire pr3 = x[34] ^ x[35];
    (* keep = "true" *) wire pr4 = x[40] ^ x[41] ^ x[43];
    (* keep = "true" *) wire pr5 = x[46] ^ x[47];
    (* keep = "true" *) wire pr6 = x[52] ^ x[53] ^ x[55];
    (* keep = "true" *) wire pr7 = x[56] ^ x[57] ^ x[58];
    (* keep = "true" *) wire pr8 = x[60] ^ x[61] ^ x[63];
    (* keep = "true" *) wire pr9 = x[64] ^ x[66] ^ x[67];
    (* keep = "true" *) wire pr10 = x[72] ^ x[73] ^ x[75];
    (* keep = "true" *) wire pr11 = x[77] ^ x[78];
    (* keep = "true" *) wire pr12 = x[80] ^ x[82] ^ x[83];
    (* keep = "true" *) wire pr13 = x[88] ^ x[89] ^ x[91];
    (* keep = "true" *) wire pr14 = x[92] ^ x[94] ^ x[95];
    (* keep = "true" *) wire pr15 = x[97] ^ x[98] ^ x[99];
    (* keep = "true" *) wire pr16 = x[100] ^ x[101] ^ x[103];
    (* keep = "true" *) wire pr17 = x[104] ^ x[106];
    (* keep = "true" *) wire pr18 = x[108] ^ x[109];
    (* keep = "true" *) wire pr19 = x[116] ^ x[117] ^ x[119];
    (* keep = "true" *) wire pr20 = x[120] ^ x[122];

    // Recover sample 63 as output bit 0.
    reg [5:0] r0;
    always @(posedge clk) begin
        r0[0] <= x[0] ^ pr0 ^ x[10] ^ x[13] ^ pr1 ^ x[22];
        r0[1] <= x[25] ^ pr2 ^ pr3 ^ x[37] ^ pr4 ^ pr5;
        r0[2] <= x[49] ^ pr6 ^ pr7 ^ pr8 ^ pr9 ^ x[69];
        r0[3] <= pr10 ^ pr11 ^ pr12 ^ x[86] ^ pr13 ^ pr14;
        r0[4] <= pr15 ^ pr16 ^ pr17 ^ pr18 ^ pr19 ^ pr20;
        r0[5] <= x[125];
    end
    assign y[0] = ^r0;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr21 = x[0] ^ x[1];
    (* keep = "true" *) wire pr22 = x[8] ^ x[9];
    (* keep = "true" *) wire pr23 = x[13] ^ x[15];
    (* keep = "true" *) wire pr24 = x[16] ^ x[17];
    (* keep = "true" *) wire pr25 = x[21] ^ x[23];
    (* keep = "true" *) wire pr26 = x[24] ^ x[25];
    (* keep = "true" *) wire pr27 = x[32] ^ x[33];
    (* keep = "true" *) wire pr28 = x[40] ^ x[41];
    (* keep = "true" *) wire pr29 = x[48] ^ x[49] ^ x[50];
    (* keep = "true" *) wire pr30 = x[56] ^ x[57] ^ x[59];
    (* keep = "true" *) wire pr31 = x[64] ^ x[65] ^ x[67];
    (* keep = "true" *) wire pr32 = x[78] ^ x[79];
    (* keep = "true" *) wire pr33 = x[80] ^ x[81] ^ x[82];
    (* keep = "true" *) wire pr34 = x[84] ^ x[86] ^ x[87];
    (* keep = "true" *) wire pr35 = x[88] ^ x[89] ^ x[90];
    (* keep = "true" *) wire pr36 = x[94] ^ x[95];
    (* keep = "true" *) wire pr37 = x[96] ^ x[97] ^ x[98] ^ x[99];
    (* keep = "true" *) wire pr38 = x[100] ^ x[102];
    (* keep = "true" *) wire pr39 = x[104] ^ x[107];
    (* keep = "true" *) wire pr40 = x[108] ^ x[109] ^ x[111];
    (* keep = "true" *) wire pr41 = x[114] ^ x[115];
    (* keep = "true" *) wire pr42 = x[118] ^ x[119];
    (* keep = "true" *) wire pr43 = x[125] ^ x[126];

    // Recover sample 64 as output bit 1.
    reg [5:0] r1;
    always @(posedge clk) begin
        r1[0] <= pr21 ^ x[5] ^ pr22 ^ pr23 ^ pr24 ^ pr25;
        r1[1] <= pr26 ^ x[31] ^ pr27 ^ x[39] ^ pr28 ^ x[47];
        r1[2] <= pr29 ^ x[55] ^ pr30 ^ pr31 ^ x[71] ^ pr10;
        r1[3] <= pr32 ^ pr33 ^ pr34 ^ pr35 ^ pr36 ^ pr37;
        r1[4] <= pr38 ^ pr39 ^ pr40 ^ pr41 ^ pr42 ^ x[123];
        r1[5] <= pr43;
    end
    assign y[1] = ^r1;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr44 = x[0] ^ x[1] ^ x[2];
    (* keep = "true" *) wire pr45 = x[10] ^ x[11];
    (* keep = "true" *) wire pr46 = x[12] ^ x[15];
    (* keep = "true" *) wire pr47 = x[20] ^ x[21] ^ x[22] ^ x[23];
    (* keep = "true" *) wire pr48 = x[29] ^ x[30] ^ x[31];
    (* keep = "true" *) wire pr49 = x[32] ^ x[33] ^ x[35];
    (* keep = "true" *) wire pr50 = x[36] ^ x[39];
    (* keep = "true" *) wire pr51 = x[40] ^ x[41] ^ x[42];
    (* keep = "true" *) wire pr52 = x[44] ^ x[46];
    (* keep = "true" *) wire pr53 = x[49] ^ x[50] ^ x[51];
    (* keep = "true" *) wire pr54 = x[52] ^ x[54];
    (* keep = "true" *) wire pr55 = x[60] ^ x[63];
    (* keep = "true" *) wire pr56 = x[69] ^ x[70];
    (* keep = "true" *) wire pr57 = x[80] ^ x[81] ^ x[82] ^ x[83];
    (* keep = "true" *) wire pr58 = x[90] ^ x[91];
    (* keep = "true" *) wire pr59 = x[96] ^ x[99];
    (* keep = "true" *) wire pr60 = x[108] ^ x[109] ^ x[110] ^ x[111];
    (* keep = "true" *) wire pr61 = x[112] ^ x[113];
    (* keep = "true" *) wire pr62 = x[116] ^ x[117];
    (* keep = "true" *) wire pr63 = x[124] ^ x[126];

    // Recover sample 65 as output bit 2.
    reg [5:0] r2;
    always @(posedge clk) begin
        r2[0] <= pr44 ^ x[6] ^ pr45 ^ pr46 ^ pr47 ^ x[25];
        r2[1] <= pr48 ^ pr49 ^ pr50 ^ pr51 ^ pr52 ^ pr53;
        r2[2] <= pr54 ^ pr30 ^ pr55 ^ x[67] ^ pr56 ^ x[73];
        r2[3] <= x[77] ^ pr57 ^ x[86] ^ pr58 ^ x[94] ^ pr59;
        r2[4] <= x[100] ^ x[107] ^ pr60 ^ pr61 ^ pr62 ^ x[121];
        r2[5] <= pr63;
    end
    assign y[2] = ^r2;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr64 = x[0] ^ x[1] ^ x[2] ^ x[3];
    (* keep = "true" *) wire pr65 = x[13] ^ x[14] ^ x[15];
    (* keep = "true" *) wire pr66 = x[16] ^ x[17] ^ x[18];
    (* keep = "true" *) wire pr67 = x[20] ^ x[23];
    (* keep = "true" *) wire pr68 = x[26] ^ x[27];
    (* keep = "true" *) wire pr69 = x[28] ^ x[29] ^ x[30] ^ x[31];
    (* keep = "true" *) wire pr70 = x[33] ^ x[35];
    (* keep = "true" *) wire pr71 = x[37] ^ x[38];
    (* keep = "true" *) wire pr72 = x[41] ^ x[42] ^ x[43];
    (* keep = "true" *) wire pr73 = x[52] ^ x[55];
    (* keep = "true" *) wire pr74 = x[60] ^ x[62];
    (* keep = "true" *) wire pr75 = x[66] ^ x[67];
    (* keep = "true" *) wire pr76 = x[88] ^ x[89] ^ x[90] ^ x[91];
    (* keep = "true" *) wire pr77 = x[96] ^ x[98];
    (* keep = "true" *) wire pr78 = x[100] ^ x[101] ^ x[102] ^ x[103];
    (* keep = "true" *) wire pr79 = x[105] ^ x[106] ^ x[107];
    (* keep = "true" *) wire pr80 = x[109] ^ x[110];
    (* keep = "true" *) wire pr81 = x[112] ^ x[113] ^ x[114];
    (* keep = "true" *) wire pr82 = x[124] ^ x[125];

    // Recover sample 66 as output bit 3.
    reg [4:0] r3;
    always @(posedge clk) begin
        r3[0] <= pr64 ^ x[7] ^ x[8] ^ pr65 ^ pr66 ^ pr67;
        r3[1] <= pr68 ^ pr69 ^ pr70 ^ pr71 ^ pr72 ^ x[47];
        r3[2] <= pr53 ^ pr73 ^ pr74 ^ pr75 ^ x[72] ^ pr32;
        r3[3] <= pr33 ^ x[86] ^ pr76 ^ x[94] ^ pr77 ^ pr78;
        r3[4] <= pr79 ^ pr80 ^ pr81 ^ x[116] ^ x[122] ^ pr82;
    end
    assign y[3] = ^r3;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr83 = x[0] ^ x[2] ^ x[3];
    (* keep = "true" *) wire pr84 = x[8] ^ x[9] ^ x[11];
    (* keep = "true" *) wire pr85 = x[20] ^ x[21];
    (* keep = "true" *) wire pr86 = x[24] ^ x[25] ^ x[26];
    (* keep = "true" *) wire pr87 = x[32] ^ x[34] ^ x[35];
    (* keep = "true" *) wire pr88 = x[36] ^ x[37] ^ x[38] ^ x[39];
    (* keep = "true" *) wire pr89 = x[52] ^ x[53];
    (* keep = "true" *) wire pr90 = x[57] ^ x[58] ^ x[59];
    (* keep = "true" *) wire pr91 = x[64] ^ x[66];
    (* keep = "true" *) wire pr92 = x[68] ^ x[69] ^ x[70];
    (* keep = "true" *) wire pr93 = x[72] ^ x[73];
    (* keep = "true" *) wire pr94 = x[76] ^ x[79];
    (* keep = "true" *) wire pr95 = x[84] ^ x[85] ^ x[86];
    (* keep = "true" *) wire pr96 = x[96] ^ x[97];
    (* keep = "true" *) wire pr97 = x[100] ^ x[101] ^ x[102];
    (* keep = "true" *) wire pr98 = x[104] ^ x[106] ^ x[107];
    (* keep = "true" *) wire pr99 = x[108] ^ x[111];
    (* keep = "true" *) wire pr100 = x[113] ^ x[114] ^ x[115];
    (* keep = "true" *) wire pr101 = x[120] ^ x[123];

    // Recover sample 67 as output bit 4.
    reg [4:0] r4;
    always @(posedge clk) begin
        r4[0] <= pr83 ^ x[4] ^ pr84 ^ pr1 ^ pr85 ^ pr86;
        r4[1] <= x[28] ^ pr87 ^ pr88 ^ x[42] ^ pr52 ^ pr89;
        r4[2] <= pr90 ^ x[60] ^ pr91 ^ pr92 ^ pr93 ^ pr94;
        r4[3] <= x[82] ^ pr95 ^ pr58 ^ pr14 ^ pr96 ^ pr97;
        r4[4] <= pr98 ^ pr99 ^ pr100 ^ pr101 ^ pr43;
    end
    assign y[4] = ^r4;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr102 = x[0] ^ x[3];
    (* keep = "true" *) wire pr103 = x[4] ^ x[5];
    (* keep = "true" *) wire pr104 = x[8] ^ x[9] ^ x[10] ^ x[11];
    (* keep = "true" *) wire pr105 = x[12] ^ x[14] ^ x[15];
    (* keep = "true" *) wire pr106 = x[16] ^ x[17] ^ x[19];
    (* keep = "true" *) wire pr107 = x[25] ^ x[27];
    (* keep = "true" *) wire pr108 = x[32] ^ x[33] ^ x[34];
    (* keep = "true" *) wire pr109 = x[50] ^ x[51];
    (* keep = "true" *) wire pr110 = x[52] ^ x[53] ^ x[54];
    (* keep = "true" *) wire pr111 = x[58] ^ x[59];
    (* keep = "true" *) wire pr112 = x[68] ^ x[70] ^ x[71];
    (* keep = "true" *) wire pr113 = x[73] ^ x[74];
    (* keep = "true" *) wire pr114 = x[82] ^ x[83];
    (* keep = "true" *) wire pr115 = x[86] ^ x[87];
    (* keep = "true" *) wire pr116 = x[92] ^ x[93] ^ x[94] ^ x[95];
    (* keep = "true" *) wire pr117 = x[97] ^ x[99];
    (* keep = "true" *) wire pr118 = x[106] ^ x[107];
    (* keep = "true" *) wire pr119 = x[121] ^ x[123];

    // Recover sample 68 as output bit 5.
    reg [5:0] r5;
    always @(posedge clk) begin
        r5[0] <= pr102 ^ pr103 ^ pr104 ^ pr105 ^ pr106 ^ x[21];
        r5[1] <= pr107 ^ pr2 ^ pr108 ^ x[36] ^ x[41] ^ x[45];
        r5[2] <= pr109 ^ pr110 ^ pr111 ^ pr55 ^ x[65] ^ pr112;
        r5[3] <= pr113 ^ x[79] ^ pr114 ^ pr115 ^ x[88] ^ pr116;
        r5[4] <= pr117 ^ pr97 ^ pr118 ^ pr99 ^ pr61 ^ pr19;
        r5[5] <= pr119 ^ x[124];
    end
    assign y[5] = ^r5;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr120 = x[4] ^ x[5] ^ x[6];
    (* keep = "true" *) wire pr121 = x[8] ^ x[11];
    (* keep = "true" *) wire pr122 = x[12] ^ x[13] ^ x[14];
    (* keep = "true" *) wire pr123 = x[28] ^ x[29];
    (* keep = "true" *) wire pr124 = x[40] ^ x[43];
    (* keep = "true" *) wire pr125 = x[45] ^ x[46] ^ x[47];
    (* keep = "true" *) wire pr126 = x[53] ^ x[54];
    (* keep = "true" *) wire pr127 = x[57] ^ x[58];
    (* keep = "true" *) wire pr128 = x[60] ^ x[61];
    (* keep = "true" *) wire pr129 = x[65] ^ x[66];
    (* keep = "true" *) wire pr130 = x[68] ^ x[70];
    (* keep = "true" *) wire pr131 = x[77] ^ x[78] ^ x[79];
    (* keep = "true" *) wire pr132 = x[81] ^ x[83];
    (* keep = "true" *) wire pr133 = x[89] ^ x[91];
    (* keep = "true" *) wire pr134 = x[100] ^ x[102] ^ x[103];
    (* keep = "true" *) wire pr135 = x[104] ^ x[105];
    (* keep = "true" *) wire pr136 = x[108] ^ x[109] ^ x[110];
    (* keep = "true" *) wire pr137 = x[117] ^ x[119];
    (* keep = "true" *) wire pr138 = x[124] ^ x[125] ^ x[126];

    // Recover sample 69 as output bit 6.
    reg [4:0] r6;
    always @(posedge clk) begin
        r6[0] <= x[0] ^ pr120 ^ pr121 ^ pr122 ^ pr24 ^ pr47;
        r6[1] <= pr26 ^ pr123 ^ x[34] ^ pr124 ^ pr125 ^ pr29;
        r6[2] <= pr126 ^ pr127 ^ pr128 ^ pr129 ^ pr130 ^ x[74];
        r6[3] <= pr131 ^ pr132 ^ x[85] ^ pr133 ^ x[93] ^ pr15;
        r6[4] <= pr134 ^ pr135 ^ pr136 ^ pr137 ^ x[122] ^ pr138;
    end
    assign y[6] = ^r6;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr139 = x[5] ^ x[6] ^ x[7];
    (* keep = "true" *) wire pr140 = x[9] ^ x[11];
    (* keep = "true" *) wire pr141 = x[14] ^ x[15];
    (* keep = "true" *) wire pr142 = x[36] ^ x[38] ^ x[39];
    (* keep = "true" *) wire pr143 = x[40] ^ x[41] ^ x[42] ^ x[43];
    (* keep = "true" *) wire pr144 = x[44] ^ x[45];
    (* keep = "true" *) wire pr145 = x[48] ^ x[49] ^ x[51];
    (* keep = "true" *) wire pr146 = x[93] ^ x[95];
    (* keep = "true" *) wire pr147 = x[102] ^ x[103];
    (* keep = "true" *) wire pr148 = x[113] ^ x[115];
    (* keep = "true" *) wire pr149 = x[120] ^ x[122] ^ x[123];

    // Recover sample 70 as output bit 7.
    reg [5:0] r7;
    always @(posedge clk) begin
        r7[0] <= x[0] ^ pr139 ^ pr140 ^ pr141 ^ x[19] ^ pr25;
        r7[1] <= x[25] ^ x[31] ^ pr142 ^ pr143 ^ pr144 ^ pr145;
        r7[2] <= pr54 ^ x[57] ^ pr55 ^ pr91 ^ x[71] ^ pr10;
        r7[3] <= x[77] ^ x[82] ^ x[84] ^ x[90] ^ pr146 ^ pr15;
        r7[4] <= pr147 ^ pr39 ^ x[108] ^ pr148 ^ x[116] ^ pr149;
        r7[5] <= x[126];
    end
    assign y[7] = ^r7;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr150 = x[6] ^ x[7];
    (* keep = "true" *) wire pr151 = x[8] ^ x[9] ^ x[10];
    (* keep = "true" *) wire pr152 = x[44] ^ x[45] ^ x[47];
    (* keep = "true" *) wire pr153 = x[56] ^ x[59];
    (* keep = "true" *) wire pr154 = x[60] ^ x[61] ^ x[62] ^ x[63];
    (* keep = "true" *) wire pr155 = x[68] ^ x[69];
    (* keep = "true" *) wire pr156 = x[72] ^ x[74];
    (* keep = "true" *) wire pr157 = x[80] ^ x[82];
    (* keep = "true" *) wire pr158 = x[84] ^ x[85] ^ x[87];
    (* keep = "true" *) wire pr159 = x[92] ^ x[93] ^ x[94];
    (* keep = "true" *) wire pr160 = x[96] ^ x[97] ^ x[99];
    (* keep = "true" *) wire pr161 = x[116] ^ x[118] ^ x[119];

    // Recover sample 71 as output bit 8.
    reg [5:0] r8;
    always @(posedge clk) begin
        r8[0] <= pr21 ^ pr150 ^ pr151 ^ pr105 ^ pr24 ^ x[20];
        r8[1] <= pr26 ^ pr48 ^ pr27 ^ pr50 ^ x[40] ^ pr152;
        r8[2] <= x[51] ^ pr126 ^ pr153 ^ pr154 ^ x[66] ^ pr155;
        r8[3] <= pr156 ^ x[78] ^ pr157 ^ pr158 ^ pr13 ^ pr159;
        r8[4] <= pr160 ^ pr78 ^ x[104] ^ pr40 ^ pr161 ^ pr119;
        r8[5] <= pr82;
    end
    assign y[8] = ^r8;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr162 = x[0] ^ x[2];
    (* keep = "true" *) wire pr163 = x[12] ^ x[13] ^ x[15];
    (* keep = "true" *) wire pr164 = x[32] ^ x[34];
    (* keep = "true" *) wire pr165 = x[41] ^ x[42];
    (* keep = "true" *) wire pr166 = x[72] ^ x[73] ^ x[74] ^ x[75];
    (* keep = "true" *) wire pr167 = x[84] ^ x[87];
    (* keep = "true" *) wire pr168 = x[88] ^ x[90] ^ x[91];
    (* keep = "true" *) wire pr169 = x[92] ^ x[94];
    (* keep = "true" *) wire pr170 = x[101] ^ x[102];
    (* keep = "true" *) wire pr171 = x[104] ^ x[105] ^ x[106];
    (* keep = "true" *) wire pr172 = x[112] ^ x[113] ^ x[115];
    (* keep = "true" *) wire pr173 = x[121] ^ x[122];

    // Recover sample 72 as output bit 9.
    reg [5:0] r9;
    always @(posedge clk) begin
        r9[0] <= pr162 ^ x[7] ^ pr121 ^ pr163 ^ x[19] ^ pr85;
        r9[1] <= x[25] ^ x[30] ^ pr164 ^ pr50 ^ pr165 ^ pr152;
        r9[2] <= pr29 ^ x[54] ^ x[59] ^ x[63] ^ pr129 ^ x[71];
        r9[3] <= pr166 ^ pr94 ^ x[80] ^ pr167 ^ pr168 ^ pr169;
        r9[4] <= x[99] ^ pr170 ^ pr171 ^ pr99 ^ pr172 ^ pr62;
        r9[5] <= pr173 ^ pr43;
    end
    assign y[9] = ^r9;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr174 = x[0] ^ x[1] ^ x[3];
    (* keep = "true" *) wire pr175 = x[8] ^ x[10] ^ x[11];
    (* keep = "true" *) wire pr176 = x[20] ^ x[22] ^ x[23];
    (* keep = "true" *) wire pr177 = x[30] ^ x[31];
    (* keep = "true" *) wire pr178 = x[32] ^ x[35];
    (* keep = "true" *) wire pr179 = x[36] ^ x[37] ^ x[39];
    (* keep = "true" *) wire pr180 = x[52] ^ x[53] ^ x[54] ^ x[55];
    (* keep = "true" *) wire pr181 = x[65] ^ x[67];
    (* keep = "true" *) wire pr182 = x[72] ^ x[74] ^ x[75];
    (* keep = "true" *) wire pr183 = x[76] ^ x[78] ^ x[79];
    (* keep = "true" *) wire pr184 = x[88] ^ x[90];
    (* keep = "true" *) wire pr185 = x[100] ^ x[101];
    (* keep = "true" *) wire pr186 = x[104] ^ x[105] ^ x[106] ^ x[107];
    (* keep = "true" *) wire pr187 = x[116] ^ x[117] ^ x[118];

    // Recover sample 73 as output bit 10.
    reg [5:0] r10;
    always @(posedge clk) begin
        r10[0] <= pr174 ^ pr175 ^ x[14] ^ x[18] ^ pr176 ^ pr26;
        r10[1] <= pr177 ^ pr178 ^ pr179 ^ pr124 ^ x[46] ^ x[49];
        r10[2] <= pr180 ^ x[56] ^ pr128 ^ pr181 ^ pr92 ^ pr182;
        r10[3] <= pr183 ^ x[80] ^ pr95 ^ pr184 ^ pr36 ^ pr96;
        r10[4] <= pr185 ^ pr186 ^ x[108] ^ pr41 ^ pr187 ^ pr149;
        r10[5] <= pr63;
    end
    assign y[10] = ^r10;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr188 = x[13] ^ x[14];
    (* keep = "true" *) wire pr189 = x[17] ^ x[18];
    (* keep = "true" *) wire pr190 = x[24] ^ x[26] ^ x[27];
    (* keep = "true" *) wire pr191 = x[28] ^ x[30];
    (* keep = "true" *) wire pr192 = x[40] ^ x[42] ^ x[43];
    (* keep = "true" *) wire pr193 = x[52] ^ x[54] ^ x[55];
    (* keep = "true" *) wire pr194 = x[64] ^ x[67];
    (* keep = "true" *) wire pr195 = x[69] ^ x[70] ^ x[71];
    (* keep = "true" *) wire pr196 = x[76] ^ x[77] ^ x[79];
    (* keep = "true" *) wire pr197 = x[81] ^ x[82];
    (* keep = "true" *) wire pr198 = x[85] ^ x[86];
    (* keep = "true" *) wire pr199 = x[96] ^ x[97] ^ x[98];
    (* keep = "true" *) wire pr200 = x[104] ^ x[105] ^ x[107];
    (* keep = "true" *) wire pr201 = x[112] ^ x[113] ^ x[114] ^ x[115];
    (* keep = "true" *) wire pr202 = x[116] ^ x[117] ^ x[118] ^ x[119];
    (* keep = "true" *) wire pr203 = x[120] ^ x[121];

    // Recover sample 74 as output bit 11.
    reg [5:0] r11;
    always @(posedge clk) begin
        r11[0] <= pr44 ^ x[4] ^ x[11] ^ pr188 ^ pr189 ^ x[22];
        r11[1] <= pr190 ^ pr191 ^ pr70 ^ pr71 ^ pr192 ^ x[45];
        r11[2] <= pr193 ^ x[58] ^ pr154 ^ pr194 ^ pr195 ^ pr156;
        r11[3] <= pr196 ^ pr197 ^ pr198 ^ x[91] ^ pr14 ^ pr199;
        r11[4] <= pr78 ^ pr200 ^ pr80 ^ pr201 ^ pr202 ^ pr203;
        r11[5] <= pr138;
    end
    assign y[11] = ^r11;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr204 = x[24] ^ x[27];
    (* keep = "true" *) wire pr205 = x[29] ^ x[31];
    (* keep = "true" *) wire pr206 = x[42] ^ x[43];
    (* keep = "true" *) wire pr207 = x[49] ^ x[51];
    (* keep = "true" *) wire pr208 = x[60] ^ x[61] ^ x[62];
    (* keep = "true" *) wire pr209 = x[93] ^ x[94];
    (* keep = "true" *) wire pr210 = x[98] ^ x[99];
    (* keep = "true" *) wire pr211 = x[101] ^ x[103];
    (* keep = "true" *) wire pr212 = x[112] ^ x[114];
    (* keep = "true" *) wire pr213 = x[121] ^ x[122] ^ x[123];

    // Recover sample 75 as output bit 12.
    reg [5:0] r12;
    always @(posedge clk) begin
        r12[0] <= pr64 ^ x[5] ^ x[10] ^ x[14] ^ x[16] ^ x[23];
        r12[1] <= pr204 ^ pr205 ^ x[32] ^ x[39] ^ pr206 ^ pr152;
        r12[2] <= pr207 ^ x[53] ^ x[58] ^ pr208 ^ pr31 ^ pr195;
        r12[3] <= pr156 ^ x[78] ^ pr95 ^ pr133 ^ pr209 ^ pr210;
        r12[4] <= pr211 ^ pr17 ^ x[110] ^ pr212 ^ x[117] ^ pr213;
        r12[5] <= pr43;
    end
    assign y[12] = ^r12;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr214 = x[4] ^ x[6];
    (* keep = "true" *) wire pr215 = x[21] ^ x[22] ^ x[23];
    (* keep = "true" *) wire pr216 = x[25] ^ x[26] ^ x[27];
    (* keep = "true" *) wire pr217 = x[61] ^ x[62] ^ x[63];
    (* keep = "true" *) wire pr218 = x[85] ^ x[87];
    (* keep = "true" *) wire pr219 = x[112] ^ x[115];

    // Recover sample 76 as output bit 13.
    reg [4:0] r13;
    always @(posedge clk) begin
        r13[0] <= pr64 ^ pr214 ^ pr151 ^ x[13] ^ pr215 ^ pr216;
        r13[1] <= x[30] ^ pr49 ^ pr179 ^ x[43] ^ x[46] ^ x[54];
        r13[2] <= pr111 ^ pr217 ^ x[65] ^ x[70] ^ x[72] ^ pr183;
        r13[3] <= pr114 ^ pr218 ^ pr35 ^ pr199 ^ pr134 ^ pr118;
        r13[4] <= x[110] ^ pr219 ^ x[116] ^ pr101 ^ pr82;
    end
    assign y[13] = ^r13;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr220 = x[4] ^ x[5] ^ x[7];
    (* keep = "true" *) wire pr221 = x[16] ^ x[17] ^ x[18] ^ x[19];
    (* keep = "true" *) wire pr222 = x[33] ^ x[34];
    (* keep = "true" *) wire pr223 = x[49] ^ x[50];
    (* keep = "true" *) wire pr224 = x[56] ^ x[57] ^ x[58] ^ x[59];
    (* keep = "true" *) wire pr225 = x[68] ^ x[71];
    (* keep = "true" *) wire pr226 = x[77] ^ x[79];
    (* keep = "true" *) wire pr227 = x[112] ^ x[114] ^ x[115];
    (* keep = "true" *) wire pr228 = x[120] ^ x[121] ^ x[122];

    // Recover sample 77 as output bit 14.
    reg [5:0] r14;
    always @(posedge clk) begin
        r14[0] <= pr64 ^ pr220 ^ pr45 ^ pr163 ^ pr221 ^ x[23];
        r14[1] <= x[26] ^ pr191 ^ pr222 ^ pr179 ^ x[41] ^ x[47];
        r14[2] <= pr223 ^ pr54 ^ pr224 ^ x[63] ^ pr181 ^ pr225;
        r14[3] <= pr226 ^ pr12 ^ pr95 ^ x[88] ^ pr159 ^ x[97];
        r14[4] <= pr134 ^ pr135 ^ x[109] ^ pr227 ^ pr19 ^ pr228;
        r14[5] <= pr138;
    end
    assign y[14] = ^r14;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr229 = x[16] ^ x[18] ^ x[19];
    (* keep = "true" *) wire pr230 = x[28] ^ x[30] ^ x[31];
    (* keep = "true" *) wire pr231 = x[40] ^ x[42];
    (* keep = "true" *) wire pr232 = x[48] ^ x[50];
    (* keep = "true" *) wire pr233 = x[64] ^ x[65];
    (* keep = "true" *) wire pr234 = x[70] ^ x[71];
    (* keep = "true" *) wire pr235 = x[72] ^ x[75];
    (* keep = "true" *) wire pr236 = x[88] ^ x[89];
    (* keep = "true" *) wire pr237 = x[108] ^ x[110];
    (* keep = "true" *) wire pr238 = x[122] ^ x[123];

    // Recover sample 78 as output bit 15.
    reg [5:0] r15;
    always @(posedge clk) begin
        r15[0] <= pr83 ^ pr120 ^ x[9] ^ pr188 ^ pr229 ^ pr47;
        r15[1] <= x[27] ^ pr230 ^ x[32] ^ x[36] ^ pr231 ^ pr232;
        r15[2] <= pr110 ^ pr7 ^ pr74 ^ pr233 ^ pr234 ^ pr235;
        r15[3] <= pr131 ^ x[81] ^ pr115 ^ pr236 ^ pr116 ^ pr96;
        r15[4] <= pr16 ^ x[105] ^ pr237 ^ x[113] ^ x[116] ^ pr238;
        r15[5] <= pr63;
    end
    assign y[15] = ^r15;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr239 = x[4] ^ x[5] ^ x[6] ^ x[7];
    (* keep = "true" *) wire pr240 = x[17] ^ x[19];
    (* keep = "true" *) wire pr241 = x[21] ^ x[22];
    (* keep = "true" *) wire pr242 = x[24] ^ x[25] ^ x[26] ^ x[27];
    (* keep = "true" *) wire pr243 = x[48] ^ x[49] ^ x[50] ^ x[51];
    (* keep = "true" *) wire pr244 = x[80] ^ x[83];
    (* keep = "true" *) wire pr245 = x[85] ^ x[86] ^ x[87];
    (* keep = "true" *) wire pr246 = x[109] ^ x[111];
    (* keep = "true" *) wire pr247 = x[120] ^ x[121] ^ x[123];

    // Recover sample 79 as output bit 16.
    reg [5:0] r16;
    always @(posedge clk) begin
        r16[0] <= pr102 ^ pr239 ^ x[10] ^ x[12] ^ pr240 ^ pr241;
        r16[1] <= pr242 ^ pr48 ^ pr164 ^ x[37] ^ pr165 ^ pr52;
        r16[2] <= pr243 ^ pr193 ^ x[59] ^ pr208 ^ pr9 ^ pr92;
        r16[3] <= pr93 ^ pr131 ^ pr244 ^ pr245 ^ pr35 ^ x[95];
        r16[4] <= pr77 ^ x[102] ^ pr171 ^ pr246 ^ pr172 ^ pr19;
        r16[5] <= pr247 ^ pr82;
    end
    assign y[16] = ^r16;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr248 = x[18] ^ x[19];
    (* keep = "true" *) wire pr249 = x[24] ^ x[26];
    (* keep = "true" *) wire pr250 = x[28] ^ x[29] ^ x[30];
    (* keep = "true" *) wire pr251 = x[44] ^ x[46] ^ x[47];
    (* keep = "true" *) wire pr252 = x[93] ^ x[94] ^ x[95];

    // Recover sample 80 as output bit 17.
    reg [4:0] r17;
    always @(posedge clk) begin
        r17[0] <= pr21 ^ pr239 ^ x[8] ^ pr23 ^ pr248 ^ x[23];
        r17[1] <= pr249 ^ pr250 ^ pr164 ^ pr4 ^ pr251 ^ pr232;
        r17[2] <= pr126 ^ x[56] ^ x[60] ^ x[66] ^ pr92 ^ x[73];
        r17[3] <= pr183 ^ pr115 ^ x[89] ^ pr252 ^ pr38 ^ pr186;
        r17[4] <= pr136 ^ pr172 ^ pr42 ^ pr213 ^ x[125];
    end
    assign y[17] = ^r17;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr253 = x[36] ^ x[37] ^ x[38];
    (* keep = "true" *) wire pr254 = x[48] ^ x[51];
    (* keep = "true" *) wire pr255 = x[56] ^ x[57];
    (* keep = "true" *) wire pr256 = x[68] ^ x[69] ^ x[71];
    (* keep = "true" *) wire pr257 = x[81] ^ x[82] ^ x[83];
    (* keep = "true" *) wire pr258 = x[88] ^ x[91];
    (* keep = "true" *) wire pr259 = x[117] ^ x[118] ^ x[119];

    // Recover sample 81 as output bit 18.
    reg [4:0] r18;
    always @(posedge clk) begin
        r18[0] <= pr162 ^ pr139 ^ pr45 ^ x[15] ^ pr229 ^ x[20];
        r18[1] <= pr204 ^ pr2 ^ pr222 ^ pr253 ^ x[43] ^ x[47];
        r18[2] <= pr254 ^ pr255 ^ pr74 ^ pr91 ^ pr256 ^ pr156;
        r18[3] <= pr94 ^ pr257 ^ pr258 ^ x[94] ^ pr210 ^ pr134;
        r18[4] <= x[105] ^ x[110] ^ pr148 ^ pr259 ^ pr149 ^ x[124];
    end
    assign y[18] = ^r18;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr260 = x[37] ^ x[39];
    (* keep = "true" *) wire pr261 = x[41] ^ x[43];
    (* keep = "true" *) wire pr262 = x[45] ^ x[47];

    // Recover sample 82 as output bit 19.
    reg [4:0] r19;
    always @(posedge clk) begin
        r19[0] <= pr174 ^ pr150 ^ pr188 ^ pr240 ^ pr47 ^ x[24];
        r19[1] <= pr230 ^ pr27 ^ pr260 ^ pr261 ^ pr262 ^ pr254;
        r19[2] <= pr6 ^ pr111 ^ x[61] ^ x[64] ^ pr195 ^ x[73];
        r19[3] <= pr226 ^ pr12 ^ pr218 ^ pr258 ^ pr159 ^ x[100];
        r19[4] <= pr39 ^ pr136 ^ pr81 ^ x[118] ^ pr228 ^ pr63;
    end
    assign y[19] = ^r19;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr263 = x[84] ^ x[86];
    (* keep = "true" *) wire pr264 = x[92] ^ x[93] ^ x[95];

    // Recover sample 83 as output bit 20.
    reg [4:0] r20;
    always @(posedge clk) begin
        r20[0] <= pr162 ^ pr0 ^ x[10] ^ pr106 ^ x[22] ^ x[24];
        r20[1] <= pr70 ^ pr179 ^ pr28 ^ x[46] ^ pr53 ^ pr89;
        r20[2] <= pr30 ^ pr74 ^ pr9 ^ pr234 ^ pr166 ^ x[78];
        r20[3] <= pr244 ^ pr263 ^ pr264 ^ x[98] ^ pr38 ^ pr39;
        r20[4] <= pr99 ^ pr61 ^ x[119] ^ pr213 ^ x[126];
    end
    assign y[20] = ^r20;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr265 = x[38] ^ x[39];
    (* keep = "true" *) wire pr266 = x[44] ^ x[45] ^ x[46];
    (* keep = "true" *) wire pr267 = x[69] ^ x[71];
    (* keep = "true" *) wire pr268 = x[73] ^ x[74] ^ x[75];

    // Recover sample 84 as output bit 21.
    reg [4:0] r21;
    always @(posedge clk) begin
        r21[0] <= pr174 ^ x[5] ^ x[13] ^ pr24 ^ pr241 ^ pr216;
        r21[1] <= pr191 ^ pr265 ^ pr261 ^ pr266 ^ x[48] ^ pr126;
        r21[2] <= x[58] ^ x[63] ^ x[64] ^ pr267 ^ pr268 ^ pr226;
        r21[3] <= x[81] ^ pr218 ^ pr236 ^ x[92] ^ x[96] ^ pr170;
        r21[4] <= pr200 ^ pr246 ^ pr172 ^ pr161 ^ pr247 ^ x[125];
    end
    assign y[21] = ^r21;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr269 = x[24] ^ x[25] ^ x[27];
    (* keep = "true" *) wire pr270 = x[48] ^ x[50] ^ x[51];
    (* keep = "true" *) wire pr271 = x[62] ^ x[63];
    (* keep = "true" *) wire pr272 = x[65] ^ x[66] ^ x[67];
    (* keep = "true" *) wire pr273 = x[68] ^ x[69] ^ x[70] ^ x[71];
    (* keep = "true" *) wire pr274 = x[73] ^ x[75];
    (* keep = "true" *) wire pr275 = x[110] ^ x[111];

    // Recover sample 85 as output bit 22.
    reg [5:0] r22;
    always @(posedge clk) begin
        r22[0] <= pr44 ^ pr214 ^ pr22 ^ pr221 ^ pr25 ^ pr269;
        r22[1] <= pr48 ^ x[32] ^ pr179 ^ pr143 ^ pr5 ^ pr270;
        r22[2] <= pr180 ^ pr111 ^ pr271 ^ pr272 ^ pr273 ^ pr274;
        r22[3] <= pr94 ^ pr257 ^ pr34 ^ pr133 ^ x[95] ^ pr15;
        r22[4] <= x[102] ^ x[107] ^ pr275 ^ pr41 ^ pr62 ^ pr228;
        r22[5] <= pr43;
    end
    assign y[22] = ^r22;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr276 = x[5] ^ x[7];
    (* keep = "true" *) wire pr277 = x[54] ^ x[55];
    (* keep = "true" *) wire pr278 = x[89] ^ x[90] ^ x[91];
    (* keep = "true" *) wire pr279 = x[109] ^ x[110] ^ x[111];

    // Recover sample 86 as output bit 23.
    reg [4:0] r23;
    always @(posedge clk) begin
        r23[0] <= pr64 ^ pr276 ^ pr104 ^ x[12] ^ pr229 ^ x[21];
        r23[1] <= pr190 ^ pr205 ^ pr70 ^ pr50 ^ pr192 ^ pr266;
        r23[2] <= pr53 ^ pr277 ^ x[59] ^ x[61] ^ pr181 ^ pr256;
        r23[3] <= x[73] ^ pr197 ^ pr263 ^ pr278 ^ pr210 ^ x[102];
        r23[4] <= x[104] ^ pr279 ^ pr212 ^ pr137 ^ pr20 ^ x[124];
    end
    assign y[23] = ^r23;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr280 = x[9] ^ x[10] ^ x[11];
    (* keep = "true" *) wire pr281 = x[12] ^ x[13] ^ x[14] ^ x[15];
    (* keep = "true" *) wire pr282 = x[92] ^ x[95];
    (* keep = "true" *) wire pr283 = x[97] ^ x[98];
    (* keep = "true" *) wire pr284 = x[100] ^ x[103];
    (* keep = "true" *) wire pr285 = x[108] ^ x[110] ^ x[111];

    // Recover sample 87 as output bit 24.
    reg [4:0] r24;
    always @(posedge clk) begin
        r24[0] <= pr83 ^ pr214 ^ pr280 ^ pr281 ^ pr229 ^ pr215;
        r24[1] <= pr204 ^ pr48 ^ pr3 ^ pr265 ^ x[40] ^ pr144;
        r24[2] <= pr6 ^ pr90 ^ pr181 ^ pr112 ^ x[75] ^ x[77];
        r24[3] <= x[81] ^ pr167 ^ x[89] ^ pr282 ^ pr283 ^ pr284;
        r24[4] <= pr98 ^ pr285 ^ pr201 ^ pr137 ^ pr203 ^ pr82;
    end
    assign y[24] = ^r24;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr286 = x[8] ^ x[10];
    (* keep = "true" *) wire pr287 = x[20] ^ x[21] ^ x[22];
    (* keep = "true" *) wire pr288 = x[76] ^ x[77] ^ x[78] ^ x[79];

    // Recover sample 88 as output bit 25.
    reg [4:0] r25;
    always @(posedge clk) begin
        r25[0] <= pr102 ^ pr220 ^ pr286 ^ pr122 ^ x[17] ^ pr287;
        r25[1] <= x[24] ^ pr123 ^ pr87 ^ pr265 ^ pr143 ^ x[44];
        r25[2] <= x[50] ^ pr193 ^ pr90 ^ pr271 ^ pr92 ^ pr288;
        r25[3] <= pr114 ^ pr158 ^ pr133 ^ x[93] ^ pr59 ^ pr185;
        r25[4] <= pr39 ^ pr219 ^ pr137 ^ pr119 ^ x[126];
    end
    assign y[25] = ^r25;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr289 = x[36] ^ x[37];
    (* keep = "true" *) wire pr290 = x[57] ^ x[59];

    // Recover sample 89 as output bit 26.
    reg [5:0] r26;
    always @(posedge clk) begin
        r26[0] <= pr21 ^ pr120 ^ pr140 ^ pr23 ^ x[19] ^ x[23];
        r26[1] <= x[24] ^ pr177 ^ x[35] ^ pr289 ^ pr51 ^ pr262;
        r26[2] <= pr53 ^ x[55] ^ pr290 ^ x[60] ^ pr129 ^ pr195;
        r26[3] <= x[74] ^ x[76] ^ pr197 ^ pr198 ^ pr236 ^ pr14;
        r26[4] <= x[98] ^ pr185 ^ x[104] ^ x[111] ^ x[112] ^ pr187;
        r26[5] <= pr101 ^ x[124];
    end
    assign y[26] = ^r26;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr291 = x[12] ^ x[14];
    (* keep = "true" *) wire pr292 = x[53] ^ x[54] ^ x[55];
    (* keep = "true" *) wire pr293 = x[105] ^ x[107];

    // Recover sample 90 as output bit 27.
    reg [4:0] r27;
    always @(posedge clk) begin
        r27[0] <= pr44 ^ pr139 ^ pr22 ^ pr291 ^ pr248 ^ x[20];
        r27[1] <= x[24] ^ pr205 ^ pr87 ^ pr253 ^ pr261 ^ pr125;
        r27[2] <= pr223 ^ pr292 ^ pr153 ^ pr271 ^ pr112 ^ x[72];
        r27[3] <= pr196 ^ pr244 ^ pr278 ^ x[95] ^ x[99] ^ x[102];
        r27[4] <= pr293 ^ x[108] ^ x[112] ^ x[117] ^ pr20 ^ pr43;
    end
    assign y[27] = ^r27;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr294 = x[16] ^ x[18];
    (* keep = "true" *) wire pr295 = x[22] ^ x[23];
    (* keep = "true" *) wire pr296 = x[45] ^ x[46];
    (* keep = "true" *) wire pr297 = x[53] ^ x[55];
    (* keep = "true" *) wire pr298 = x[56] ^ x[58] ^ x[59];
    (* keep = "true" *) wire pr299 = x[64] ^ x[65] ^ x[66] ^ x[67];
    (* keep = "true" *) wire pr300 = x[84] ^ x[85];

    // Recover sample 91 as output bit 28.
    reg [4:0] r28;
    always @(posedge clk) begin
        r28[0] <= pr83 ^ pr150 ^ pr121 ^ pr46 ^ pr294 ^ pr295;
        r28[1] <= x[24] ^ x[29] ^ pr49 ^ pr192 ^ pr296 ^ pr297;
        r28[2] <= pr298 ^ pr208 ^ pr299 ^ pr92 ^ pr235 ^ x[79];
        r28[3] <= pr33 ^ pr300 ^ x[88] ^ pr14 ^ pr77 ^ pr78;
        r28[4] <= pr118 ^ pr237 ^ pr227 ^ pr137 ^ pr238 ^ x[126];
    end
    assign y[28] = ^r28;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr301 = x[17] ^ x[18] ^ x[19];
    (* keep = "true" *) wire pr302 = x[20] ^ x[21] ^ x[23];

    // Recover sample 92 as output bit 29.
    reg [5:0] r29;
    always @(posedge clk) begin
        r29[0] <= pr174 ^ pr0 ^ pr280 ^ x[14] ^ pr301 ^ pr302;
        r29[1] <= pr216 ^ pr69 ^ x[35] ^ x[39] ^ x[43] ^ pr296;
        r29[2] <= x[48] ^ pr54 ^ x[58] ^ x[62] ^ pr9 ^ pr112;
        r29[3] <= pr274 ^ x[78] ^ x[83] ^ pr95 ^ x[93] ^ pr160;
        r29[4] <= pr147 ^ pr118 ^ pr60 ^ pr212 ^ pr42 ^ x[121];
        r29[5] <= pr138;
    end
    assign y[29] = ^r29;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr303 = x[37] ^ x[38] ^ x[39];
    (* keep = "true" *) wire pr304 = x[76] ^ x[77];
    (* keep = "true" *) wire pr305 = x[116] ^ x[118];

    // Recover sample 93 as output bit 30.
    reg [5:0] r30;
    always @(posedge clk) begin
        r30[0] <= pr162 ^ pr103 ^ pr151 ^ pr281 ^ pr240 ^ pr295;
        r30[1] <= x[26] ^ pr69 ^ x[33] ^ pr303 ^ pr143 ^ pr144;
        r30[2] <= x[49] ^ x[55] ^ x[59] ^ x[60] ^ pr9 ^ pr56;
        r30[3] <= x[72] ^ pr304 ^ x[80] ^ pr300 ^ pr168 ^ pr282;
        r30[4] <= pr96 ^ x[101] ^ pr17 ^ pr40 ^ x[115] ^ pr305;
        r30[5] <= pr173 ^ x[125];
    end
    assign y[30] = ^r30;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr306 = x[5] ^ x[6];
    (* keep = "true" *) wire pr307 = x[20] ^ x[22];
    (* keep = "true" *) wire pr308 = x[72] ^ x[73] ^ x[74];
    (* keep = "true" *) wire pr309 = x[113] ^ x[114];

    // Recover sample 94 as output bit 31.
    reg [5:0] r31;
    always @(posedge clk) begin
        r31[0] <= pr102 ^ pr306 ^ pr140 ^ pr163 ^ pr248 ^ pr307;
        r31[1] <= pr86 ^ pr205 ^ x[33] ^ pr265 ^ x[42] ^ pr125;
        r31[2] <= pr145 ^ pr297 ^ pr290 ^ pr154 ^ x[67] ^ pr256;
        r31[3] <= pr308 ^ x[83] ^ x[87] ^ pr58 ^ x[92] ^ x[98];
        r31[4] <= pr147 ^ pr186 ^ x[110] ^ pr309 ^ pr259 ^ pr101;
        r31[5] <= pr138;
    end
    assign y[31] = ^r31;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr310 = x[4] ^ x[6] ^ x[7];
    (* keep = "true" *) wire pr311 = x[116] ^ x[119];

    // Recover sample 95 as output bit 32.
    reg [5:0] r32;
    always @(posedge clk) begin
        r32[0] <= x[0] ^ pr310 ^ x[9] ^ pr291 ^ pr240 ^ pr307;
        r32[1] <= pr107 ^ pr191 ^ pr27 ^ x[38] ^ pr143 ^ pr296;
        r32[2] <= pr207 ^ pr292 ^ pr290 ^ pr8 ^ pr233 ^ pr92;
        r32[3] <= pr308 ^ pr288 ^ pr12 ^ pr167 ^ pr13 ^ pr264;
        r32[4] <= pr160 ^ pr185 ^ pr186 ^ pr275 ^ x[115] ^ pr311;
        r32[5] <= pr203 ^ pr63;
    end
    assign y[32] = ^r32;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr312 = x[9] ^ x[10];

    // Recover sample 96 as output bit 33.
    reg [4:0] r33;
    always @(posedge clk) begin
        r33[0] <= pr21 ^ pr276 ^ pr312 ^ pr46 ^ x[18] ^ x[22];
        r33[1] <= pr68 ^ pr48 ^ pr178 ^ pr142 ^ pr5 ^ pr243;
        r33[2] <= pr6 ^ pr7 ^ pr154 ^ x[67] ^ x[69] ^ pr182;
        r33[3] <= pr226 ^ pr157 ^ x[84] ^ pr236 ^ pr209 ^ pr160;
        r33[4] <= x[103] ^ x[107] ^ pr18 ^ pr148 ^ pr238 ^ pr138;
    end
    assign y[33] = ^r33;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr313 = x[12] ^ x[13];

    // Recover sample 97 as output bit 34.
    reg [4:0] r34;
    always @(posedge clk) begin
        r34[0] <= pr162 ^ x[6] ^ x[8] ^ pr313 ^ pr301 ^ pr67;
        r34[1] <= pr86 ^ x[28] ^ pr164 ^ pr179 ^ pr165 ^ x[47];
        r34[2] <= pr254 ^ pr277 ^ pr127 ^ x[62] ^ pr299 ^ pr155;
        r34[3] <= x[72] ^ x[77] ^ pr57 ^ pr300 ^ pr236 ^ pr159;
        r34[4] <= pr77 ^ x[100] ^ pr186 ^ pr81 ^ pr101 ^ x[125];
    end
    assign y[34] = ^r34;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr314 = x[44] ^ x[45] ^ x[46] ^ x[47];
    (* keep = "true" *) wire pr315 = x[76] ^ x[77] ^ x[78];
    (* keep = "true" *) wire pr316 = x[101] ^ x[102] ^ x[103];

    // Recover sample 98 as output bit 35.
    reg [5:0] r35;
    always @(posedge clk) begin
        r35[0] <= pr102 ^ x[7] ^ pr175 ^ pr294 ^ pr295 ^ pr107;
        r35[1] <= pr123 ^ x[35] ^ x[38] ^ pr261 ^ pr314 ^ x[50];
        r35[2] <= x[52] ^ pr290 ^ x[61] ^ pr272 ^ pr56 ^ x[74];
        r35[3] <= pr315 ^ pr114 ^ pr158 ^ pr168 ^ x[95] ^ pr59;
        r35[4] <= pr316 ^ x[107] ^ pr237 ^ x[115] ^ pr161 ^ pr213;
        r35[5] <= pr82;
    end
    assign y[35] = ^r35;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr317 = x[36] ^ x[38];
    (* keep = "true" *) wire pr318 = x[84] ^ x[85] ^ x[86] ^ x[87];

    // Recover sample 99 as output bit 36.
    reg [4:0] r36;
    always @(posedge clk) begin
        r36[0] <= pr21 ^ x[4] ^ pr104 ^ pr65 ^ x[16] ^ pr25;
        r36[1] <= pr68 ^ pr48 ^ pr317 ^ pr144 ^ x[48] ^ pr110;
        r36[2] <= pr298 ^ pr128 ^ pr129 ^ pr92 ^ x[75] ^ pr183;
        r36[3] <= pr57 ^ pr318 ^ pr13 ^ pr159 ^ pr15 ^ pr185;
        r36[4] <= pr293 ^ pr275 ^ x[112] ^ pr305 ^ x[122] ^ pr63;
    end
    assign y[36] = ^r36;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr319 = x[120] ^ x[121] ^ x[122] ^ x[123];

    // Recover sample 100 as output bit 37.
    reg [4:0] r37;
    always @(posedge clk) begin
        r37[0] <= pr44 ^ x[5] ^ pr84 ^ pr122 ^ pr47 ^ x[27];
        r37[1] <= x[30] ^ pr87 ^ pr317 ^ pr124 ^ x[46] ^ pr145;
        r37[2] <= pr110 ^ x[59] ^ pr75 ^ x[68] ^ pr274 ^ pr131;
        r37[3] <= x[81] ^ pr300 ^ pr278 ^ pr209 ^ pr77 ^ pr38;
        r37[4] <= pr118 ^ pr41 ^ x[119] ^ pr319 ^ pr63;
    end
    assign y[37] = ^r37;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr320 = x[48] ^ x[49];
    (* keep = "true" *) wire pr321 = x[61] ^ x[63];
    (* keep = "true" *) wire pr322 = x[76] ^ x[78];
    (* keep = "true" *) wire pr323 = x[117] ^ x[118];

    // Recover sample 101 as output bit 38.
    reg [5:0] r38;
    always @(posedge clk) begin
        r38[0] <= pr64 ^ x[6] ^ pr140 ^ pr291 ^ x[19] ^ x[23];
        r38[1] <= pr250 ^ pr222 ^ x[39] ^ pr72 ^ pr266 ^ pr320;
        r38[2] <= pr277 ^ x[59] ^ pr321 ^ pr194 ^ pr256 ^ x[75];
        r38[3] <= pr322 ^ x[81] ^ pr158 ^ pr76 ^ pr146 ^ pr210;
        r38[4] <= pr16 ^ pr171 ^ pr40 ^ pr219 ^ pr323 ^ pr119;
        r38[5] <= x[125];
    end
    assign y[38] = ^r38;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr324 = x[33] ^ x[34] ^ x[35];
    (* keep = "true" *) wire pr325 = x[80] ^ x[81] ^ x[83];
    (* keep = "true" *) wire pr326 = x[89] ^ x[90];
    (* keep = "true" *) wire pr327 = x[92] ^ x[93];

    // Recover sample 102 as output bit 39.
    reg [4:0] r39;
    always @(posedge clk) begin
        r39[0] <= pr64 ^ pr0 ^ pr312 ^ pr105 ^ pr24 ^ pr242;
        r39[1] <= pr2 ^ pr324 ^ x[36] ^ pr51 ^ pr296 ^ pr243;
        r39[2] <= pr180 ^ pr7 ^ pr55 ^ x[66] ^ pr225 ^ x[74];
        r39[3] <= pr226 ^ pr325 ^ x[85] ^ pr326 ^ pr327 ^ x[98];
        r39[4] <= pr316 ^ pr246 ^ pr227 ^ pr311 ^ pr319 ^ x[125];
    end
    assign y[39] = ^r39;

    // Recover sample 103 as output bit 40.
    reg [5:0] r40;
    always @(posedge clk) begin
        r40[0] <= pr83 ^ pr103 ^ pr312 ^ pr313 ^ pr221 ^ pr47;
        r40[1] <= pr249 ^ pr250 ^ pr3 ^ x[39] ^ x[40] ^ pr5;
        r40[2] <= pr270 ^ pr73 ^ pr298 ^ pr321 ^ pr299 ^ x[68];
        r40[3] <= pr156 ^ pr131 ^ pr318 ^ x[91] ^ pr36 ^ x[98];
        r40[4] <= x[102] ^ pr17 ^ pr246 ^ pr100 ^ pr19 ^ pr20;
        r40[5] <= pr63;
    end
    assign y[40] = ^r40;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr328 = x[25] ^ x[26];
    (* keep = "true" *) wire pr329 = x[64] ^ x[65] ^ x[66];
    (* keep = "true" *) wire pr330 = x[96] ^ x[98] ^ x[99];

    // Recover sample 104 as output bit 41.
    reg [5:0] r41;
    always @(posedge clk) begin
        r41[0] <= pr102 ^ pr120 ^ x[9] ^ pr163 ^ pr240 ^ pr25;
        r41[1] <= pr328 ^ pr177 ^ pr324 ^ pr289 ^ x[43] ^ x[45];
        r41[2] <= pr320 ^ pr126 ^ pr255 ^ pr271 ^ pr329 ^ pr273;
        r41[3] <= x[75] ^ pr304 ^ pr157 ^ x[84] ^ pr168 ^ pr146;
        r41[4] <= pr330 ^ pr316 ^ x[105] ^ pr99 ^ pr100 ^ pr187;
        r41[5] <= pr228 ^ x[124];
    end
    assign y[41] = ^r41;

    // Recover sample 105 as output bit 42.
    reg [5:0] r42;
    always @(posedge clk) begin
        r42[0] <= x[0] ^ pr239 ^ x[9] ^ x[12] ^ pr24 ^ pr176;
        r42[1] <= x[26] ^ x[31] ^ pr87 ^ pr317 ^ pr231 ^ x[46];
        r42[2] <= pr243 ^ pr297 ^ pr7 ^ pr217 ^ pr31 ^ pr273;
        r42[3] <= pr93 ^ pr32 ^ pr197 ^ x[89] ^ pr282 ^ pr199;
        r42[4] <= x[103] ^ pr200 ^ x[109] ^ x[113] ^ pr311 ^ pr119;
        r42[5] <= pr43;
    end
    assign y[42] = ^r42;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr331 = x[56] ^ x[58];

    // Recover sample 106 as output bit 43.
    reg [4:0] r43;
    always @(posedge clk) begin
        r43[0] <= pr21 ^ pr139 ^ x[8] ^ x[12] ^ pr66 ^ pr25;
        r43[1] <= x[27] ^ pr250 ^ x[34] ^ pr142 ^ pr124 ^ x[45];
        r43[2] <= pr53 ^ x[52] ^ pr331 ^ x[60] ^ pr272 ^ x[71];
        r43[3] <= pr10 ^ pr304 ^ pr33 ^ pr115 ^ pr168 ^ x[95];
        r43[4] <= pr117 ^ x[104] ^ pr285 ^ pr227 ^ pr247;
    end
    assign y[43] = ^r43;

    // Recover sample 107 as output bit 44.
    reg [4:0] r44;
    always @(posedge clk) begin
        r44[0] <= pr162 ^ pr150 ^ pr280 ^ x[15] ^ pr301 ^ pr215;
        r44[1] <= pr250 ^ x[32] ^ pr71 ^ x[40] ^ x[44] ^ x[51];
        r44[2] <= pr277 ^ pr7 ^ pr75 ^ pr112 ^ pr113 ^ pr304;
        r44[3] <= pr132 ^ pr34 ^ pr326 ^ pr282 ^ x[97] ^ pr211;
        r44[4] <= pr186 ^ pr40 ^ pr100 ^ pr161 ^ pr20 ^ pr138;
    end
    assign y[44] = ^r44;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr332 = x[61] ^ x[62];

    // Recover sample 108 as output bit 45.
    reg [4:0] r45;
    always @(posedge clk) begin
        r45[0] <= pr174 ^ x[7] ^ pr281 ^ x[17] ^ pr67 ^ x[30];
        r45[1] <= pr178 ^ pr142 ^ pr28 ^ pr314 ^ pr29 ^ x[54];
        r45[2] <= pr7 ^ pr332 ^ pr181 ^ x[71] ^ pr304 ^ x[80];
        r45[3] <= pr218 ^ x[89] ^ pr264 ^ pr199 ^ x[100] ^ x[105];
        r45[4] <= x[109] ^ x[115] ^ x[119] ^ pr20;
    end
    assign y[45] = ^r45;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr333 = x[44] ^ x[47];
    (* keep = "true" *) wire pr334 = x[80] ^ x[81];

    // Recover sample 109 as output bit 46.
    reg [4:0] r46;
    always @(posedge clk) begin
        r46[0] <= pr162 ^ x[4] ^ pr286 ^ x[15] ^ x[19] ^ pr176;
        r46[1] <= pr205 ^ pr178 ^ pr265 ^ pr72 ^ pr333 ^ x[48];
        r46[2] <= pr297 ^ pr111 ^ x[63] ^ pr299 ^ pr274 ^ pr94;
        r46[3] <= pr334 ^ pr300 ^ x[90] ^ pr116 ^ pr77 ^ pr185;
        r46[4] <= pr118 ^ pr40 ^ pr227 ^ pr161 ^ pr119 ^ pr138;
    end
    assign y[46] = ^r46;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr335 = x[74] ^ x[75];

    // Recover sample 110 as output bit 47.
    reg [5:0] r47;
    always @(posedge clk) begin
        r47[0] <= pr102 ^ x[5] ^ pr104 ^ pr23 ^ pr106 ^ pr307;
        r47[1] <= pr242 ^ pr69 ^ x[34] ^ pr303 ^ x[43] ^ pr52;
        r47[2] <= x[49] ^ pr331 ^ pr332 ^ pr31 ^ pr155 ^ pr335;
        r47[3] <= x[79] ^ pr197 ^ pr300 ^ pr184 ^ pr169 ^ x[98];
        r47[4] <= pr284 ^ pr79 ^ pr275 ^ pr212 ^ pr259 ^ x[121];
        r47[5] <= x[126];
    end
    assign y[47] = ^r47;

    // Recover sample 111 as output bit 48.
    reg [5:0] r48;
    always @(posedge clk) begin
        r48[0] <= x[0] ^ pr214 ^ pr45 ^ pr122 ^ pr106 ^ pr287;
        r48[1] <= pr107 ^ x[31] ^ x[33] ^ pr303 ^ pr4 ^ pr251;
        r48[2] <= pr320 ^ pr54 ^ pr224 ^ pr8 ^ pr9 ^ pr155;
        r48[3] <= pr156 ^ pr183 ^ pr325 ^ pr115 ^ pr13 ^ pr169;
        r48[4] <= pr330 ^ pr38 ^ x[106] ^ pr285 ^ pr212 ^ pr202;
        r48[5] <= pr149 ^ pr138;
    end
    assign y[48] = ^r48;

    // Recover sample 112 as output bit 49.
    reg [5:0] r49;
    always @(posedge clk) begin
        r49[0] <= x[0] ^ pr276 ^ pr286 ^ pr188 ^ pr106 ^ pr25;
        r49[1] <= pr26 ^ x[28] ^ pr3 ^ pr50 ^ pr28 ^ x[45];
        r49[2] <= pr320 ^ pr193 ^ pr255 ^ pr321 ^ pr329 ^ x[70];
        r49[3] <= pr335 ^ pr226 ^ pr33 ^ pr218 ^ pr116 ^ pr283;
        r49[4] <= pr147 ^ x[106] ^ pr80 ^ pr61 ^ x[117] ^ x[120];
        r49[5] <= pr43;
    end
    assign y[49] = ^r49;

    // Recover sample 113 as output bit 50.
    reg [4:0] r50;
    always @(posedge clk) begin
        r50[0] <= pr21 ^ x[6] ^ pr84 ^ pr23 ^ pr248 ^ x[21];
        r50[1] <= pr190 ^ pr250 ^ pr289 ^ x[40] ^ x[44] ^ pr207;
        r50[2] <= pr110 ^ pr298 ^ pr272 ^ x[69] ^ x[73] ^ pr288;
        r50[3] <= pr334 ^ pr245 ^ pr258 ^ pr264 ^ x[99] ^ pr38;
        r50[4] <= x[105] ^ pr60 ^ pr42 ^ pr213 ^ pr138;
    end
    assign y[50] = ^r50;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr336 = x[28] ^ x[29] ^ x[31];

    // Recover sample 114 as output bit 51.
    reg [5:0] r51;
    always @(posedge clk) begin
        r51[0] <= pr44 ^ x[7] ^ pr45 ^ pr291 ^ x[17] ^ x[20];
        r51[1] <= pr328 ^ pr336 ^ pr324 ^ x[39] ^ pr261 ^ pr52;
        r51[2] <= x[48] ^ pr73 ^ pr298 ^ pr154 ^ pr91 ^ pr234;
        r51[3] <= x[73] ^ pr315 ^ pr132 ^ pr318 ^ pr236 ^ x[95];
        r51[4] <= pr37 ^ pr97 ^ pr98 ^ pr279 ^ pr41 ^ pr259;
        r51[5] <= pr138;
    end
    assign y[51] = ^r51;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr337 = x[60] ^ x[62] ^ x[63];

    // Recover sample 115 as output bit 52.
    reg [4:0] r52;
    always @(posedge clk) begin
        r52[0] <= pr83 ^ pr312 ^ pr188 ^ pr66 ^ pr295 ^ pr269;
        r52[1] <= pr123 ^ pr27 ^ x[38] ^ x[45] ^ pr53 ^ x[53];
        r52[2] <= pr111 ^ pr337 ^ pr329 ^ pr335 ^ pr315 ^ pr197;
        r52[3] <= pr95 ^ pr258 ^ pr146 ^ pr199 ^ pr171 ^ x[111];
        r52[4] <= pr201 ^ pr311 ^ pr319 ^ pr138;
    end
    assign y[52] = ^r52;

    // Recover sample 116 as output bit 53.
    reg [5:0] r53;
    always @(posedge clk) begin
        r53[0] <= pr102 ^ x[4] ^ x[10] ^ pr313 ^ x[16] ^ pr241;
        r53[1] <= pr190 ^ x[30] ^ pr108 ^ pr88 ^ pr51 ^ x[46];
        r53[2] <= pr232 ^ pr292 ^ pr290 ^ pr208 ^ pr9 ^ pr225;
        r53[3] <= x[72] ^ x[78] ^ pr157 ^ x[87] ^ x[90] ^ pr14;
        r53[4] <= pr170 ^ x[104] ^ pr275 ^ x[113] ^ pr161 ^ x[123];
        r53[5] <= pr82;
    end
    assign y[53] = ^r53;

    // Recover sample 117 as output bit 54.
    reg [5:0] r54;
    always @(posedge clk) begin
        r54[0] <= x[0] ^ pr103 ^ x[9] ^ pr23 ^ pr221 ^ pr241;
        r54[1] <= pr328 ^ pr123 ^ pr222 ^ pr71 ^ x[41] ^ x[47];
        r54[2] <= pr180 ^ x[57] ^ x[61] ^ pr272 ^ pr112 ^ pr182;
        r54[3] <= x[76] ^ pr132 ^ pr115 ^ pr58 ^ x[92] ^ pr283;
        r54[4] <= pr78 ^ pr98 ^ x[111] ^ pr81 ^ pr305 ^ pr319;
        r54[5] <= pr82;
    end
    assign y[54] = ^r54;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr338 = x[29] ^ x[30];
    (* keep = "true" *) wire pr339 = x[32] ^ x[33] ^ x[34] ^ x[35];

    // Recover sample 118 as output bit 55.
    reg [5:0] r55;
    always @(posedge clk) begin
        r55[0] <= x[0] ^ pr306 ^ pr22 ^ pr46 ^ x[17] ^ pr287;
        r55[1] <= x[26] ^ pr338 ^ pr339 ^ pr260 ^ pr4 ^ pr262;
        r55[2] <= pr320 ^ x[55] ^ pr331 ^ pr55 ^ pr233 ^ x[69];
        r55[3] <= pr10 ^ pr196 ^ pr132 ^ pr300 ^ x[91] ^ pr116;
        r55[4] <= x[98] ^ x[100] ^ pr118 ^ pr246 ^ x[114] ^ pr305;
        r55[5] <= pr238 ^ x[124];
    end
    assign y[55] = ^r55;

    // Recover sample 119 as output bit 56.
    reg [5:0] r56;
    always @(posedge clk) begin
        r56[0] <= x[0] ^ pr150 ^ pr280 ^ x[12] ^ pr66 ^ pr307;
        r56[1] <= x[27] ^ pr230 ^ pr222 ^ pr71 ^ pr206 ^ pr125;
        r56[2] <= x[51] ^ pr180 ^ pr224 ^ pr55 ^ pr329 ^ pr130;
        r56[3] <= x[75] ^ pr288 ^ x[83] ^ pr34 ^ pr258 ^ pr116;
        r56[4] <= pr37 ^ x[103] ^ pr98 ^ pr60 ^ x[115] ^ pr62;
        r56[5] <= pr319 ^ x[124];
    end
    assign y[56] = ^r56;

    // Recover sample 120 as output bit 57.
    reg [4:0] r57;
    always @(posedge clk) begin
        r57[0] <= pr21 ^ x[7] ^ x[8] ^ pr281 ^ pr189 ^ pr25;
        r57[1] <= pr242 ^ x[29] ^ x[33] ^ pr317 ^ pr28 ^ pr5;
        r57[2] <= pr207 ^ pr89 ^ pr331 ^ x[65] ^ pr56 ^ pr182;
        r57[3] <= pr32 ^ x[83] ^ pr198 ^ pr168 ^ x[92] ^ pr160;
        r57[4] <= pr147 ^ pr200 ^ pr237 ^ x[112] ^ x[116] ^ pr213;
    end
    assign y[57] = ^r57;

    // Recover sample 121 as output bit 58.
    reg [4:0] r58;
    always @(posedge clk) begin
        r58[0] <= pr162 ^ pr140 ^ x[16] ^ pr176 ^ pr107 ^ pr205;
        r58[1] <= x[37] ^ x[40] ^ pr251 ^ pr223 ^ pr277 ^ x[58];
        r58[2] <= pr74 ^ pr233 ^ pr113 ^ x[78] ^ pr334 ^ pr300;
        r58[3] <= pr76 ^ pr36 ^ x[96] ^ x[102] ^ x[106] ^ x[109];
        r58[4] <= pr309 ^ pr161 ^ pr319;
    end
    assign y[58] = ^r58;

    // Share these input parities across the trace sums.
    (* keep = "true" *) wire pr340 = x[105] ^ x[106];

    // Recover sample 122 as output bit 59.
    reg [4:0] r59;
    always @(posedge clk) begin
        r59[0] <= pr102 ^ pr105 ^ pr66 ^ pr241 ^ pr26 ^ pr336;
        r59[1] <= pr3 ^ x[37] ^ x[42] ^ x[45] ^ pr254 ^ pr54;
        r59[2] <= pr30 ^ x[62] ^ pr272 ^ pr234 ^ pr274 ^ x[77];
        r59[3] <= x[83] ^ pr263 ^ x[88] ^ pr282 ^ pr185 ^ pr340;
        r59[4] <= pr80 ^ x[113] ^ pr259 ^ pr228 ^ x[126];
    end
    assign y[59] = ^r59;

    // Recover sample 123 as output bit 60.
    reg [4:0] r60;
    always @(posedge clk) begin
        r60[0] <= x[0] ^ x[4] ^ pr312 ^ x[16] ^ pr287 ^ x[25];
        r60[1] <= pr177 ^ pr3 ^ pr260 ^ pr206 ^ pr152 ^ x[51];
        r60[2] <= pr89 ^ pr127 ^ pr337 ^ pr299 ^ pr56 ^ pr113;
        r60[3] <= pr322 ^ pr197 ^ x[86] ^ pr168 ^ pr116 ^ x[99];
        r60[4] <= x[101] ^ pr186 ^ x[108] ^ pr227 ^ x[117] ^ pr228;
    end
    assign y[60] = ^r60;

    // Recover sample 124 as output bit 61.
    reg [4:0] r61;
    always @(posedge clk) begin
        r61[0] <= x[0] ^ x[5] ^ pr313 ^ x[19] ^ pr241 ^ pr68;
        r61[1] <= pr250 ^ x[33] ^ x[38] ^ pr28 ^ pr125 ^ pr223;
        r61[2] <= pr73 ^ x[56] ^ pr217 ^ x[64] ^ x[68] ^ pr235;
        r61[3] <= pr183 ^ pr257 ^ pr158 ^ x[88] ^ pr209 ^ x[96];
        r61[4] <= pr17 ^ x[111] ^ x[113] ^ pr187 ^ pr203 ^ x[125];
    end
    assign y[61] = ^r61;

    // Recover sample 125 as output bit 62.
    reg [4:0] r62;
    always @(posedge clk) begin
        r62[0] <= x[0] ^ x[6] ^ x[9] ^ pr248 ^ x[22] ^ x[27];
        r62[1] <= x[30] ^ x[32] ^ x[39] ^ pr143 ^ pr144 ^ pr254;
        r62[2] <= x[55] ^ x[57] ^ pr208 ^ pr31 ^ x[69] ^ pr235;
        r62[3] <= pr315 ^ x[80] ^ pr35 ^ pr327 ^ pr117 ^ pr134;
        r62[4] <= pr118 ^ x[109] ^ pr227 ^ x[118] ^ pr203;
    end
    assign y[62] = ^r62;

    // Recover sample 126 as output bit 63.
    reg [4:0] r63;
    always @(posedge clk) begin
        r63[0] <= x[0] ^ x[7] ^ x[12] ^ x[17] ^ x[22] ^ x[28];
        r63[1] <= pr222 ^ pr265 ^ x[43] ^ x[44] ^ x[49] ^ x[54];
        r63[2] <= pr30 ^ x[63] ^ x[64] ^ pr92 ^ pr268 ^ pr183;
        r63[3] <= x[82] ^ x[87] ^ x[91] ^ x[92] ^ pr330 ^ pr211;
        r63[4] <= x[106] ^ pr279 ^ pr212 ^ x[119] ^ x[120] ^ x[124];
    end
    assign y[63] = ^r63;
endmodule
