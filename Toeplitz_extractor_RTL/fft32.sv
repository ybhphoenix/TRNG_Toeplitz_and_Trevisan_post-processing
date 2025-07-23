module fft32 #(
    parameter DATA_NUM = 32
)
(
    input wire clk,
    input wire en,
    
    input  wire [DATA_NUM-1:0] in_real ,
    input  wire [DATA_NUM-1:0] in_imag ,

    output reg  [DATA_NUM-1:0] out_real ,
    output reg  [DATA_NUM-1:0] out_imag ,

    output wire valid
);
    
    localparam EXPAND = 7;
    integer j;
    
    reg signed [EXPAND:0] RO_ARRAY_RE[DATA_NUM/2-1:0];
    reg signed [EXPAND:0] RO_ARRAY_IM[DATA_NUM/2-1:0];

  
    reg [DATA_NUM-1:0] in_real_step0;
    reg [DATA_NUM-1:0] in_imag_step0;

    reg [DATA_NUM-1:0] in_real_step1;
    reg [DATA_NUM-1:0] in_imag_step1;

    reg [DATA_NUM-1:0] in_real_step2;
    reg [DATA_NUM-1:0] in_imag_step2;

    reg [DATA_NUM-1:0] in_real_step3;
    reg [DATA_NUM-1:0] in_imag_step3;

    reg [DATA_NUM-1:0] in_real_step4;
    reg [DATA_NUM-1:0] in_imag_step4;

    reg [DATA_NUM-1:0] in_real_step5;
    reg [DATA_NUM-1:0] in_imag_step5;

    reg [DATA_NUM-1:0] in_real_step6;
    reg [DATA_NUM-1:0] in_imag_step6;
 
    reg en_connect [6:0][DATA_NUM/2-1:0];
    reg [7:0] i;
    
    always @(posedge clk) begin
        RO_ARRAY_RE[0] <= -128;  
        RO_ARRAY_RE[1] <= -127;  
        RO_ARRAY_RE[2] <= -127;  
        RO_ARRAY_RE[3] <= -126;
        RO_ARRAY_RE[4] <= -124;  
        RO_ARRAY_RE[5] <= -122;  
        RO_ARRAY_RE[6] <= -121;  
        RO_ARRAY_RE[7] <= -118;    
        RO_ARRAY_RE[8] <= -116;  
        RO_ARRAY_RE[9] <= -113;  
        RO_ARRAY_RE[10] <= -110;  
        RO_ARRAY_RE[11] <= -106;
        RO_ARRAY_RE[12] <= -103;  
        RO_ARRAY_RE[13] <= -99;  
        RO_ARRAY_RE[14] <= -95;  
        RO_ARRAY_RE[15] <= -91;
        RO_ARRAY_RE[16] <= -86;  
        RO_ARRAY_RE[17] <= -81;  
        RO_ARRAY_RE[18] <= -76;  
        RO_ARRAY_RE[19] <= -71;
        RO_ARRAY_RE[20] <= -66;  
        RO_ARRAY_RE[21] <= -60;  
        RO_ARRAY_RE[22] <= -55;  
        RO_ARRAY_RE[23] <= -49;    
        RO_ARRAY_RE[24] <= -43;  
        RO_ARRAY_RE[25] <= -37;  
        RO_ARRAY_RE[26] <= -31;  
        RO_ARRAY_RE[27] <= -25;
        RO_ARRAY_RE[28] <= -19;  
        RO_ARRAY_RE[29] <= -13;  
        RO_ARRAY_RE[30] <= -6;  
        RO_ARRAY_RE[31] <= 8'd0;  
        RO_ARRAY_RE[32] <= 8'd6;  
        RO_ARRAY_RE[33] <= 8'd13;  
        RO_ARRAY_RE[34] <= 8'd19;  
        RO_ARRAY_RE[35] <= 8'd25;
        RO_ARRAY_RE[36] <= 8'd31;  
        RO_ARRAY_RE[37] <= 8'd37;  
        RO_ARRAY_RE[38] <= 8'd43;  
        RO_ARRAY_RE[39] <= 8'd49;    
        RO_ARRAY_RE[40] <= 8'd55;  
        RO_ARRAY_RE[41] <= 8'd60;  
        RO_ARRAY_RE[42] <= 8'd66;  
        RO_ARRAY_RE[43] <= 8'd71;
        RO_ARRAY_RE[44] <= 8'd76;  
        RO_ARRAY_RE[45] <= 8'd81;  
        RO_ARRAY_RE[46] <= 8'd86;  
        RO_ARRAY_RE[47] <= 8'd91;  
        RO_ARRAY_RE[48] <= 8'd95;  
        RO_ARRAY_RE[49] <= 8'd99;  
        RO_ARRAY_RE[50] <= 8'd103;  
        RO_ARRAY_RE[51] <= 8'd106;
        RO_ARRAY_RE[52] <= 8'd110;  
        RO_ARRAY_RE[53] <= 8'd113;  
        RO_ARRAY_RE[54] <= 8'd116;  
        RO_ARRAY_RE[55] <= 8'd118;    
        RO_ARRAY_RE[56] <= 8'd121;  
        RO_ARRAY_RE[57] <= 8'd122;  
        RO_ARRAY_RE[58] <= 8'd124;  
        RO_ARRAY_RE[59] <= 8'd126;
        RO_ARRAY_RE[60] <= 8'd127;  
        RO_ARRAY_RE[61] <= 8'd127;  
        RO_ARRAY_RE[62] <= 8'd128;  
        RO_ARRAY_RE[63] <= 8'd128;
        RO_ARRAY_IM[0] <= 8'd6;  
        RO_ARRAY_IM[1] <= 8'd13;  
        RO_ARRAY_IM[2] <= 8'd19;  
        RO_ARRAY_IM[3] <= 8'd25;
        RO_ARRAY_IM[4] <= 8'd31;  
        RO_ARRAY_IM[5] <= 8'd37;  
        RO_ARRAY_IM[6] <= 8'd43;  
        RO_ARRAY_IM[7] <= 8'd49;    
        RO_ARRAY_IM[8] <= 8'd55;  
        RO_ARRAY_IM[9] <= 8'd60;  
        RO_ARRAY_IM[10] <= 8'd66;  
        RO_ARRAY_IM[11] <= 8'd71;
        RO_ARRAY_IM[12] <= 8'd76;  
        RO_ARRAY_IM[13] <= 8'd81;  
        RO_ARRAY_IM[14] <= 8'd86;  
        RO_ARRAY_IM[15] <= 8'd91;
        RO_ARRAY_IM[16] <= 8'd95;  
        RO_ARRAY_IM[17] <= 8'd99;  
        RO_ARRAY_IM[18] <= 8'd103;  
        RO_ARRAY_IM[19] <= 8'd106;
        RO_ARRAY_IM[20] <= 8'd110;  
        RO_ARRAY_IM[21] <= 8'd113;  
        RO_ARRAY_IM[22] <= 8'd116;  
        RO_ARRAY_IM[23] <= 8'd118;    
        RO_ARRAY_IM[24] <= 8'd121;  
        RO_ARRAY_IM[25] <= 8'd122;  
        RO_ARRAY_IM[26] <= 8'd124;  
        RO_ARRAY_IM[27] <= 8'd126;
        RO_ARRAY_IM[28] <= 8'd127;  
        RO_ARRAY_IM[29] <= 8'd127;  
        RO_ARRAY_IM[30] <= 8'd128;  
        RO_ARRAY_IM[31] <= -128;  
        RO_ARRAY_IM[32] <= -128;  
        RO_ARRAY_IM[33] <= -127;  
        RO_ARRAY_IM[34] <= -127;  
        RO_ARRAY_IM[35] <= -126;
        RO_ARRAY_IM[36] <= -124;  
        RO_ARRAY_IM[37] <= -122;  
        RO_ARRAY_IM[38] <= -121;  
        RO_ARRAY_IM[39] <= -118;    
        RO_ARRAY_IM[40] <= -116;  
        RO_ARRAY_IM[41] <= -113;  
        RO_ARRAY_IM[42] <= -110;  
        RO_ARRAY_IM[43] <= -106;
        RO_ARRAY_IM[44] <= -103;  
        RO_ARRAY_IM[45] <= -99;  
        RO_ARRAY_IM[46] <= -95;  
        RO_ARRAY_IM[47] <= -91;  
        RO_ARRAY_IM[48] <= -86;  
        RO_ARRAY_IM[49] <= -81;  
        RO_ARRAY_IM[50] <= -76;  
        RO_ARRAY_IM[51] <= -71;
        RO_ARRAY_IM[52] <= -66;  
        RO_ARRAY_IM[53] <= -60;  
        RO_ARRAY_IM[54] <= -55;  
        RO_ARRAY_IM[55] <= -49;    
        RO_ARRAY_IM[56] <= -43;  
        RO_ARRAY_IM[57] <= -37;  
        RO_ARRAY_IM[58] <= -31;  
        RO_ARRAY_IM[59] <= -25;
        RO_ARRAY_IM[60] <= -19;  
        RO_ARRAY_IM[61] <= -13;  
        RO_ARRAY_IM[62] <= -6;  
        RO_ARRAY_IM[63] <= 8'd0;       
    end

    always@(*)begin
        for(i=0;i<DATA_NUM;i=i+1)begin
            in_real_step0[i]=in_real[{i[0],i[1],i[2],i[3],i[4],i[5],i[6]}];
            in_imag_step0[i]=in_imag[{i[0],i[1],i[2],i[3],i[4],i[5],i[6]}];
        end
    end
    

    genvar gv_j;
    generate
    for(gv_j=0;gv_j<64;gv_j=gv_j+1)
	    begin:step1
             Butterfly #(.EXPAND(EXPAND)) step1(
            // ???????
            .clk(clk),
            .en(en),
            // ???? 
            .in1_real(in_real_step0[gv_j<<1]),
            .in1_imag(in_imag_step0[gv_j<<1]),
            .in2_real(in_real_step0[(gv_j<<1)+1]),
            .in2_imag(in_imag_step0[(gv_j<<1)+1]),
            // ???????
            .ro_real(RO_ARRAY_RE[0]),
            .ro_imag(RO_ARRAY_IM[0]),
            // ???
            .out1_real(in_real_step1[gv_j<<1]),
            .out1_imag(in_imag_step1[gv_j<<1]),
            .out2_real(in_real_step1[(gv_j<<1)+1]),
            .out2_imag(in_imag_step1[(gv_j<<1)+1]),
            .valid(en_connect[0][gv_j])
            );
       
        end
    endgenerate


    genvar j_2_1,j_2_2;
    generate
    for(j_2_2=0;j_2_2<2;j_2_2=j_2_2+1)
    for(j_2_1=0;j_2_1<32;j_2_1=j_2_1+1)
	    begin:step2
             Butterfly #(.EXPAND(EXPAND)) step2(
            // ???????
            .clk(clk),
            .en(en_connect[0][(j_2_1<<1)+j_2_2]),
            // ???? 
            .in1_real(in_real_step1[(j_2_1<<2)+j_2_2]),
            .in1_imag(in_imag_step1[(j_2_1<<2)+j_2_2]),
            .in2_real(in_real_step1[(j_2_1<<2)+2+j_2_2]),
            .in2_imag(in_imag_step1[(j_2_1<<2)+2+j_2_2]),
            // ???????
            .ro_real(RO_ARRAY_RE[j_2_2]),
            .ro_imag(RO_ARRAY_IM[j_2_2]),
            // ???
            .out1_real(in_real_step2[(j_2_1<<2)+j_2_2]),
            .out1_imag(in_imag_step2[(j_2_1<<2)+j_2_2]),
            .out2_real(in_real_step2[(j_2_1<<2)+2+j_2_2]),
            .out2_imag(in_imag_step2[(j_2_1<<2)+2+j_2_2]),
            .valid(en_connect[1][(j_2_1<<1)+j_2_2])
            );
        end
    endgenerate

    
    

    genvar j_3_1,j_3_2;
    generate
    for(j_3_2=0;j_3_2<4;j_3_2=j_3_2+1)
    for(j_3_1=0;j_3_1<16;j_3_1=j_3_1+1)
	    begin:step3
             Butterfly #(.EXPAND(EXPAND)) step3(
            // ???????
            .clk(clk),
            .en(en_connect[1][(j_3_1<<2)+j_3_2]),
            // ???? 
            .in1_real(in_real_step2[(j_3_1<<3)+j_3_2]),
            .in1_imag(in_imag_step2[(j_3_1<<3)+j_3_2]),
            .in2_real(in_real_step2[(j_3_1<<3)+4+j_3_2]),
            .in2_imag(in_imag_step2[(j_3_1<<3)+4+j_3_2]),
            // ???????
            .ro_real(RO_ARRAY_RE[j_3_2]),
            .ro_imag(RO_ARRAY_IM[j_3_2]),
            // ???
            .out1_real(in_real_step3[(j_3_1<<3)+j_3_2]),
            .out1_imag(in_imag_step3[(j_3_1<<3)+j_3_2]),
            .out2_real(in_real_step3[(j_3_1<<3)+4+j_3_2]),
            .out2_imag(in_imag_step3[(j_3_1<<3)+4+j_3_2]),
            .valid(en_connect[2][(j_3_1<<2)+j_3_2])
            );

        end
    endgenerate


    genvar j_4_1,j_4_2;
    generate
    for(j_4_2=0;j_4_2<8;j_4_2=j_4_2+1)
    for(j_4_1=0;j_4_1<8;j_4_1=j_4_1+1)
	    begin:step4
             Butterfly #(.EXPAND(EXPAND)) step4(
            // ???????
            .clk(clk),
            .en(en_connect[2][(j_4_1<<3)+j_4_2]),
            // ???? 
            .in1_real(in_real_step3[(j_4_1<<4)+j_4_2]),
            .in1_imag(in_imag_step3[(j_4_1<<4)+j_4_2]),
            .in2_real(in_real_step3[(j_4_1<<4)+8+j_4_2]),
            .in2_imag(in_imag_step3[(j_4_1<<4)+8+j_4_2]),
            // ???????
            .ro_real(RO_ARRAY_RE[j_4_2]),
            .ro_imag(RO_ARRAY_IM[j_4_2]),
            // ???
            .out1_real(in_real_step4[(j_4_1<<4)+j_4_2]),
            .out1_imag(in_imag_step4[(j_4_1<<4)+j_4_2]),
            .out2_real(in_real_step4[(j_4_1<<4)+8+j_4_2]),
            .out2_imag(in_imag_step4[(j_4_1<<4)+8+j_4_2]),
            .valid(en_connect[3][(j_4_1<<3)+j_4_2])
            );

        end
    endgenerate


    genvar j_5_1,j_5_2;
    generate
    for(j_5_2=0;j_5_2<16;j_5_2=j_5_2+1)
    for(j_5_1=0;j_5_1<4;j_5_1=j_5_1+1)
	    begin:step5
             Butterfly #(.EXPAND(EXPAND)) step5(
            // ???????
            .clk(clk),
            .en(en_connect[3][(j_5_1<<4)+j_5_2]),
            // ???? 
            .in1_real(in_real_step4[(j_5_1<<5)+j_5_2]),
            .in1_imag(in_imag_step4[(j_5_1<<5)+j_5_2]),
            .in2_real(in_real_step4[(j_5_1<<5)+16+j_5_2]),
            .in2_imag(in_imag_step4[(j_5_1<<5)+16+j_5_2]),
            // ???????
            .ro_real(RO_ARRAY_RE[j_5_2]),
            .ro_imag(RO_ARRAY_IM[j_5_2]),
            // ???
            .out1_real(in_real_step5[(j_5_1<<5)+j_5_2]),
            .out1_imag(in_imag_step5[(j_5_1<<5)+j_5_2]),
            .out2_real(in_real_step5[(j_5_1<<5)+16+j_5_2]),
            .out2_imag(in_imag_step5[(j_5_1<<5)+16+j_5_2]),
            .valid(en_connect[4][(j_5_1<<4)+j_5_2])
            );
        end
    endgenerate

    genvar j_6_1,j_6_2;
    generate
    for(j_6_2=0;j_6_2<32;j_6_2=j_6_2+1)
    for(j_6_1=0;j_6_1<2;j_6_1=j_6_1+1)
	    begin:step6
             Butterfly #(.EXPAND(EXPAND)) step6(
            // ???????
            .clk(clk),
            .en(en_connect[4][(j_6_1<<5)+j_6_2]),
            // ???? 
            .in1_real(in_real_step5[(j_6_1<<6)+j_6_2]),
            .in1_imag(in_imag_step5[(j_6_1<<6)+j_6_2]),
            .in2_real(in_real_step5[(j_6_1<<6)+32+j_6_2]),
            .in2_imag(in_imag_step5[(j_6_1<<6)+32+j_6_2]),
            // ???????
            .ro_real(RO_ARRAY_RE[j_6_2]),
            .ro_imag(RO_ARRAY_IM[j_6_2]),
            // ???
            .out1_real(in_real_step6[(j_6_1<<6)+j_6_2]),
            .out1_imag(in_imag_step6[(j_6_1<<6)+j_6_2]),
            .out2_real(in_real_step6[(j_6_1<<6)+32+j_6_2]),
            .out2_imag(in_imag_step6[(j_6_1<<6)+32+j_6_2]),
            .valid(en_connect[5][(j_6_1<<5)+j_6_2])
            );
        end
    endgenerate


    genvar j_7_1,j_7_2;
    generate
    for(j_7_2=0;j_7_2<64;j_7_2=j_7_2+1)
    for(j_7_1=0;j_7_1<1;j_7_1=j_7_1+1)
	    begin:step7
             Butterfly #(.EXPAND(EXPAND)) step7(
            // ???????
            .clk(clk),
            .en(en_connect[5][(j_7_1<<6)+j_7_2]),
            // ???? 
            .in1_real(in_real_step6[(j_7_1<<7)+j_7_2]),
            .in1_imag(in_imag_step6[(j_7_1<<7)+j_7_2]),
            .in2_real(in_real_step6[(j_7_1<<7)+64+j_7_2]),
            .in2_imag(in_imag_step6[(j_7_1<<7)+64+j_7_2]),
            // ???????
            .ro_real(RO_ARRAY_RE[j_7_2]),
            .ro_imag(RO_ARRAY_IM[j_7_2]),
            // ???
            .out1_real(out_real[(j_7_1<<7)+j_7_2]),
            .out1_imag(out_imag[(j_7_1<<7)+j_7_2]),
            .out2_real(out_real[(j_7_1<<7)+64+j_7_2]),
            .out2_imag(out_imag[(j_7_1<<7)+64+j_7_2]),
            .valid(en_connect[6][(j_7_1<<6)+j_7_2])
            );
        end
    endgenerate

    
    assign valid = en_connect[6][63];

    

endmodule

