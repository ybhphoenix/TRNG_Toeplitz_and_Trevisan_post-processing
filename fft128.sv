module fft128 #(
    parameter DATA_NUM = 128 // FFT length, must be a power of 2 (e.g., 128, 256, 512, etc.)
)
(
    input wire clk, // Clock signal
    input wire en, // Enable signal to start the FFT operation
    
    input  logic [DATA_NUM-1:0] in_real, // Real part of the input data
    input  logic [DATA_NUM-1:0] in_imag, // Imaginary part of the input data

    output logic [DATA_NUM-1:0] out_real, // Real part of the output data
    output logic [DATA_NUM-1:0] out_imag, // Imaginary part of the output data

    output wire valid // Valid signal to indicate that the output data is ready
);
    
    localparam EXPAND = 7; // Accuracy bit-width of rotation factors in FFT

    // Rotation factors for FFT, precomputed for 32-point FFT
    // These are the real and imaginary parts of the rotation factors for each stage of the FFT
    reg signed [EXPAND:0] RO_ARRAY_RE[DATA_NUM/2-1:0]='{128,128,127,127,126,124,122,121,118,116,113,110,106,103,99,95,91,86,81,76,71,66,60,55,49,43,37,31,25,19,13,6,0,
    -6,-13,-19,-25,-31,-37,-43,-49,-55,-60,-66,-71,-76,-81,-86,-91,-95,-99,-103,-106,-110,-113,-116,-118,-121,-122,-124,-126,-127,-127,-128};
    reg signed [EXPAND:0] RO_ARRAY_IM[DATA_NUM/2-1:0]='{0,-6,-13,-19,-25,-31,-37,-43,-49,-55,-60,-66,-71,-76,-81,-86,-91,-95,-99,-103,-106,-110,-113,-116,-118,-121,-122,-124,-126,-127,-127,-128,-128,
    128,127,127,126,124,122,121,118,116,113,110,106,103,99,95,91,86,81,76,71,66,60,55,49,43,37,31,25,19,13,6};
    
    // Intermediate registers to hold the real and imaginary parts of the input data at each stage
    logic [DATA_NUM-1:0] in_real_step0;
    logic [DATA_NUM-1:0] in_imag_step0;

    logic [DATA_NUM-1:0] in_real_step1;
    logic [DATA_NUM-1:0] in_imag_step1;

    logic [DATA_NUM-1:0] in_real_step2;
    logic [DATA_NUM-1:0] in_imag_step2;

    logic [DATA_NUM-1:0] in_real_step3;
    logic [DATA_NUM-1:0] in_imag_step3;

    logic [DATA_NUM-1:0] in_real_step4;
    logic [DATA_NUM-1:0] in_imag_step4;

    logic [DATA_NUM-1:0] in_real_step5;
    logic [DATA_NUM-1:0] in_imag_step5;

    logic [DATA_NUM-1:0] in_real_step6;
    logic [DATA_NUM-1:0] in_imag_step6;
    
    // Intermediate registers to hold the enable signal at each stage
    logic en_connect [6:0][DATA_NUM/2-1:0];
    logic [7:0] i;
    
    // Input reordering
    always@(*)begin
        for(i=0;i<DATA_NUM;i=i+1)begin
            in_real_step0[i]=in_real[{i[0],i[1],i[2],i[3],i[4],i[5],i[6]}];
            in_imag_step0[i]=in_imag[{i[0],i[1],i[2],i[3],i[4],i[5],i[6]}];
        end
    end
    
    // Layer 1 butterfly arithmetic
    genvar gv_j;
    generate
    for(gv_j=0;gv_j<64;gv_j=gv_j+1)
	    begin:step1
            Butterfly #(.EXPAND(EXPAND)) step1(
            .clk(clk),
            .en(en),
            .in1_real(in_real_step0[gv_j<<1]),
            .in1_imag(in_imag_step0[gv_j<<1]),
            .in2_real(in_real_step0[(gv_j<<1)+1]),
            .in2_imag(in_imag_step0[(gv_j<<1)+1]),
            .ro_real(RO_ARRAY_RE[0]),
            .ro_imag(RO_ARRAY_IM[0]),
            .out1_real(in_real_step1[gv_j<<1]),
            .out1_imag(in_imag_step1[gv_j<<1]),
            .out2_real(in_real_step1[(gv_j<<1)+1]),
            .out2_imag(in_imag_step1[(gv_j<<1)+1]),
            .valid(en_connect[0][gv_j])
            );
        end
    endgenerate

    // Layer 2 butterfly arithmetic
    genvar j_2_1,j_2_2;
    generate
    for(j_2_2=0;j_2_2<2;j_2_2=j_2_2+1)
    for(j_2_1=0;j_2_1<32;j_2_1=j_2_1+1)
	    begin:step2
             Butterfly #(.EXPAND(EXPAND)) step2(
            .clk(clk),
            .en(en_connect[0][(j_2_1<<1)+j_2_2]),
            .in1_real(in_real_step1[(j_2_1<<2)+j_2_2]),
            .in1_imag(in_imag_step1[(j_2_1<<2)+j_2_2]),
            .in2_real(in_real_step1[(j_2_1<<2)+2+j_2_2]),
            .in2_imag(in_imag_step1[(j_2_1<<2)+2+j_2_2]),
            .ro_real(RO_ARRAY_RE[j_2_2]),
            .ro_imag(RO_ARRAY_IM[j_2_2]),
            .out1_real(in_real_step2[(j_2_1<<2)+j_2_2]),
            .out1_imag(in_imag_step2[(j_2_1<<2)+j_2_2]),
            .out2_real(in_real_step2[(j_2_1<<2)+2+j_2_2]),
            .out2_imag(in_imag_step2[(j_2_1<<2)+2+j_2_2]),
            .valid(en_connect[1][(j_2_1<<1)+j_2_2])
            );
        end
    endgenerate

    // Layer 3 butterfly arithmetic
    genvar j_3_1,j_3_2;
    generate
    for(j_3_2=0;j_3_2<4;j_3_2=j_3_2+1)
    for(j_3_1=0;j_3_1<16;j_3_1=j_3_1+1)
	    begin:step3
             Butterfly #(.EXPAND(EXPAND)) step3(
            .clk(clk),
            .en(en_connect[1][(j_3_1<<2)+j_3_2]),
            .in1_real(in_real_step2[(j_3_1<<3)+j_3_2]),
            .in1_imag(in_imag_step2[(j_3_1<<3)+j_3_2]),
            .in2_real(in_real_step2[(j_3_1<<3)+4+j_3_2]),
            .in2_imag(in_imag_step2[(j_3_1<<3)+4+j_3_2]),
            .ro_real(RO_ARRAY_RE[j_3_2]),
            .ro_imag(RO_ARRAY_IM[j_3_2]),
            .out1_real(in_real_step3[(j_3_1<<3)+j_3_2]),
            .out1_imag(in_imag_step3[(j_3_1<<3)+j_3_2]),
            .out2_real(in_real_step3[(j_3_1<<3)+4+j_3_2]),
            .out2_imag(in_imag_step3[(j_3_1<<3)+4+j_3_2]),
            .valid(en_connect[2][(j_3_1<<2)+j_3_2])
            );
        end
    endgenerate

    // Layer 4 butterfly arithmetic
    genvar j_4_1,j_4_2;
    generate
    for(j_4_2=0;j_4_2<8;j_4_2=j_4_2+1)
    for(j_4_1=0;j_4_1<8;j_4_1=j_4_1+1)
	    begin:step4
             Butterfly #(.EXPAND(EXPAND)) step4(
            .clk(clk),
            .en(en_connect[2][(j_4_1<<3)+j_4_2]),
            .in1_real(in_real_step3[(j_4_1<<4)+j_4_2]),
            .in1_imag(in_imag_step3[(j_4_1<<4)+j_4_2]),
            .in2_real(in_real_step3[(j_4_1<<4)+8+j_4_2]),
            .in2_imag(in_imag_step3[(j_4_1<<4)+8+j_4_2]),
            .ro_real(RO_ARRAY_RE[j_4_2]),
            .ro_imag(RO_ARRAY_IM[j_4_2]),
            .out1_real(in_real_step4[(j_4_1<<4)+j_4_2]),
            .out1_imag(in_imag_step4[(j_4_1<<4)+j_4_2]),
            .out2_real(in_real_step4[(j_4_1<<4)+8+j_4_2]),
            .out2_imag(in_imag_step4[(j_4_1<<4)+8+j_4_2]),
            .valid(en_connect[3][(j_4_1<<3)+j_4_2])
            );
        end
    endgenerate

    // Layer 5 butterfly arithmetic
    genvar j_5_1,j_5_2;
    generate
    for(j_5_2=0;j_5_2<16;j_5_2=j_5_2+1)
    for(j_5_1=0;j_5_1<4;j_5_1=j_5_1+1)
	    begin:step5
             Butterfly #(.EXPAND(EXPAND)) step5(
            .clk(clk),
            .en(en_connect[3][(j_5_1<<4)+j_5_2]),
            .in1_real(in_real_step4[(j_5_1<<5)+j_5_2]),
            .in1_imag(in_imag_step4[(j_5_1<<5)+j_5_2]),
            .in2_real(in_real_step4[(j_5_1<<5)+16+j_5_2]),
            .in2_imag(in_imag_step4[(j_5_1<<5)+16+j_5_2]),
            .ro_real(RO_ARRAY_RE[j_5_2]),
            .ro_imag(RO_ARRAY_IM[j_5_2]),
            .out1_real(in_real_step5[(j_5_1<<5)+j_5_2]),
            .out1_imag(in_imag_step5[(j_5_1<<5)+j_5_2]),
            .out2_real(in_real_step5[(j_5_1<<5)+16+j_5_2]),
            .out2_imag(in_imag_step5[(j_5_1<<5)+16+j_5_2]),
            .valid(en_connect[4][(j_5_1<<4)+j_5_2])
            );
        end
    endgenerate

    // Layer 6 butterfly arithmetic
    genvar j_6_1,j_6_2;
    generate
    for(j_6_2=0;j_6_2<32;j_6_2=j_6_2+1)
    for(j_6_1=0;j_6_1<2;j_6_1=j_6_1+1)
	    begin:step6
             Butterfly #(.EXPAND(EXPAND)) step6(
            .clk(clk),
            .en(en_connect[4][(j_6_1<<5)+j_6_2]),
            .in1_real(in_real_step5[(j_6_1<<6)+j_6_2]),
            .in1_imag(in_imag_step5[(j_6_1<<6)+j_6_2]),
            .in2_real(in_real_step5[(j_6_1<<6)+32+j_6_2]),
            .in2_imag(in_imag_step5[(j_6_1<<6)+32+j_6_2]),
            .ro_real(RO_ARRAY_RE[j_6_2]),
            .ro_imag(RO_ARRAY_IM[j_6_2]),
            .out1_real(in_real_step6[(j_6_1<<6)+j_6_2]),
            .out1_imag(in_imag_step6[(j_6_1<<6)+j_6_2]),
            .out2_real(in_real_step6[(j_6_1<<6)+32+j_6_2]),
            .out2_imag(in_imag_step6[(j_6_1<<6)+32+j_6_2]),
            .valid(en_connect[5][(j_6_1<<5)+j_6_2])
            );
        end
    endgenerate

    // Layer 7 butterfly arithmetic
    genvar j_7_1,j_7_2;
    generate
    for(j_7_2=0;j_7_2<64;j_7_2=j_7_2+1)
    for(j_7_1=0;j_7_1<1;j_7_1=j_7_1+1)
	    begin:step7
             Butterfly #(.EXPAND(EXPAND)) step7(
            .clk(clk),
            .en(en_connect[5][(j_7_1<<6)+j_7_2]),
            .in1_real(in_real_step6[(j_7_1<<7)+j_7_2]),
            .in1_imag(in_imag_step6[(j_7_1<<7)+j_7_2]),
            .in2_real(in_real_step6[(j_7_1<<7)+64+j_7_2]),
            .in2_imag(in_imag_step6[(j_7_1<<7)+64+j_7_2]),
            .ro_real(RO_ARRAY_RE[j_7_2]),
            .ro_imag(RO_ARRAY_IM[j_7_2]),
            .out1_real(out_real[(j_7_1<<7)+j_7_2]),
            .out1_imag(out_imag[(j_7_1<<7)+j_7_2]),
            .out2_real(out_real[(j_7_1<<7)+64+j_7_2]),
            .out2_imag(out_imag[(j_7_1<<7)+64+j_7_2]),
            .valid(en_connect[6][(j_7_1<<6)+j_7_2])
            );
        end
    endgenerate

    // Register the valid signal for the final output
    assign valid = en_connect[6][63];
 

endmodule

