module Butterfly #(
    parameter EXPAND = 7 
)(
    input wire clk,
    input wire en,

   
    input wire   in1_real,
    input wire   in1_imag,
    input wire   in2_real,
    input wire   in2_imag,

    input wire signed [EXPAND:0] ro_real,
    input wire signed [EXPAND:0] ro_imag,

    output wire  out1_real,
    output wire  out1_imag,
    output wire  out2_real,
    output wire  out2_imag,
    output wire  valid

);

	reg en_r;
	reg signed [EXPAND:0] out1_real_r;
    reg signed [EXPAND:0] out1_imag_r;
    reg signed [EXPAND:0] out2_real_r;
    reg signed [EXPAND:0] out2_imag_r;

    always @(posedge clk) begin
        en_r <= en;
    end

    always @(posedge clk) begin
        if(en) begin
            out1_real_r <= $signed(in2_real?ro_real:8'sd0 - in2_imag?ro_imag:8'sd0)+$signed(in1_real <<< EXPAND);
            out1_imag_r <= $signed(in2_real?ro_imag:8'sd0 + in2_imag?ro_real:8'sd0)+$signed(in1_imag <<< EXPAND);
            out2_real_r <= $signed(in1_real <<< EXPAND)-$signed(in2_real?ro_real:8'sd0 - in2_imag?ro_imag:8'sd0);
            out2_imag_r <= $signed(in1_imag <<< EXPAND)-$signed(in2_real?ro_imag:8'sd0 + in2_imag?ro_real:8'sd0);
           
        end
        else;
    end
    
    
    
    assign out1_real = {out1_real_r[EXPAND]};
    assign out1_imag = {out1_imag_r[EXPAND]};
    assign out2_real = {out2_real_r[EXPAND]};
    assign out2_imag = {out2_imag_r[EXPAND]};
    
    assign valid = en_r;

endmodule
