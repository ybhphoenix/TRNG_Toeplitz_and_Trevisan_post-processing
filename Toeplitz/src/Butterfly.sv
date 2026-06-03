module Butterfly #(
    parameter int DATA_W = 1,
    parameter int TW_W = 8
) (
    input wire clk,

    input wire signed [DATA_W-1:0] u_real,
    input wire signed [DATA_W-1:0] u_imag,
    input wire signed [DATA_W-1:0] odd_real,
    input wire signed [DATA_W-1:0] odd_imag,

    input wire tw_re_pos,
    input wire tw_im_pos,
    input wire tw_im_neg,
    input wire tw_im_lt_tw_re,
    input wire tw_sum_pos,

    output logic signed [DATA_W-1:0] even_real,
    output logic signed [DATA_W-1:0] even_imag,
    output logic signed [DATA_W-1:0] odd_out_real,
    output logic signed [DATA_W-1:0] odd_out_imag
);

    logic t_real_neg;
    logic t_imag_neg;

    // Real part sign
    function automatic logic cmul_real_neg(
        input logic odd_real_neg,
        input logic odd_imag_neg,
        input logic tw_re_pos_value,
        input logic tw_im_neg_value,
        input logic tw_im_lt_tw_re_value
    );
        begin
            case ({odd_real_neg, odd_imag_neg})
                2'b00: cmul_real_neg = 1'b0;
                2'b01: cmul_real_neg = tw_im_neg_value;
                2'b10: cmul_real_neg = tw_re_pos_value;
                default: cmul_real_neg = tw_im_lt_tw_re_value;
            endcase
        end
    endfunction

    // Imaginary part sign
    function automatic logic cmul_imag_neg(
        input logic odd_real_neg,
        input logic odd_imag_neg,
        input logic tw_re_pos_value,
        input logic tw_im_pos_value,
        input logic tw_sum_pos_value
    );
        begin
            case ({odd_real_neg, odd_imag_neg})
                2'b00: cmul_imag_neg = 1'b0;
                2'b01: cmul_imag_neg = tw_re_pos_value;
                2'b10: cmul_imag_neg = tw_im_pos_value;
                default: cmul_imag_neg = tw_sum_pos_value;
            endcase
        end
    endfunction

    always_comb begin 
        t_real_neg = cmul_real_neg(odd_real[DATA_W-1], odd_imag[DATA_W-1], tw_re_pos, tw_im_neg, tw_im_lt_tw_re);
        t_imag_neg = cmul_imag_neg(odd_real[DATA_W-1], odd_imag[DATA_W-1], tw_re_pos, tw_im_pos, tw_sum_pos);
    end

    always_ff @(posedge clk) begin
        even_real <= u_real | t_real_neg;
        even_imag <= u_imag | t_imag_neg;
        odd_out_real <= u_real & ~t_real_neg;
        odd_out_imag <= u_imag & ~t_imag_neg;
    end

endmodule
