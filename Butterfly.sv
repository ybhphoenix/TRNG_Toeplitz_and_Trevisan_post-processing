module Butterfly #(
    parameter EXPAND = 7 // accuracy bit-width of rotation factors in FFT
)(
    input wire clk,
    input wire en,         // enable signal to start the butterfly operation

    input wire   in1_real, // input data 1 real part
    input wire   in1_imag, // input data 1 imaginary part
    input wire   in2_real, // input data 2 real part
    input wire   in2_imag, // input data 2 imaginary part
    input wire signed [EXPAND:0] ro_real, // rotation factor real part
    input wire signed [EXPAND:0] ro_imag, // rotation factor imaginary part

    output wire  out1_real, // output data 1 real part
    output wire  out1_imag, // output data 1 imaginary part
    output wire  out2_real, // output data 2 real part
    output wire  out2_imag, // output data 2 imaginary part
    output wire valid       // valid signal to indicate the output is ready

);

	reg en_r; // register to hold the enable signal state

    // Internal registers to hold the output values
    // The output values are signed and expanded to accommodate the calculations
    // The EXPAND parameter is used to define the bit-width of the output
	reg signed [EXPAND:0] out1_real_r;
    reg signed [EXPAND:0] out1_imag_r;
    reg signed [EXPAND:0] out2_real_r;
    reg signed [EXPAND:0] out2_imag_r;

    always @(posedge clk) begin
        en_r <= en;
    end
    // Butterfly operation
    always @(posedge clk) begin
        if(en) begin
            out1_real_r <= (in2_real*ro_real - in2_imag*ro_imag)+(in1_real <<< EXPAND);
            out1_imag_r <= (in2_real*ro_imag + in2_imag*ro_real)+(in1_imag <<< EXPAND);
            out2_real_r <= (in1_real <<< EXPAND)-(in2_real&ro_real - in2_imag&ro_imag);
            out2_imag_r <= (in1_imag <<< EXPAND)-(in2_real&ro_imag + in2_imag&ro_real);
           
        end
        else;
    end
    // Since the input and output bit widths are only one bit, 
    // the highest bit of the calculation result is taken to minimize the loss of precision.
    assign out1_real = {out1_real_r[EXPAND]};
    assign out1_imag = {out1_imag_r[EXPAND]};
    assign out2_real = {out2_real_r[EXPAND]};
    assign out2_imag = {out2_imag_r[EXPAND]};
    
    assign valid = en_r;

endmodule
