module fft128 #(
    parameter DATA_NUM = 128, // This implementation is fixed to a 128-point FFT.
    parameter int TW_W = 8
)
(
    input wire clk, // Clock signal
    input wire en, // Enable signal to start the FFT operation

    input  logic [DATA_NUM-1:0] in_real, // x(n), packed 128-point binary real sequence
    input  logic [DATA_NUM-1:0] in_imag, // v(n), packed 128-point binary imaginary sequence

    output logic [DATA_NUM-1:0] out_real, // Sign bits of Re{FFT(x + jv)}
    output logic [DATA_NUM-1:0] out_imag, // Sign bits of Im{FFT(x + jv)}

    output wire valid // Valid signal to indicate that the output data is ready
);

    localparam int FFT_N = 128;
    localparam int STAGES = 7;
    localparam int PIPE_LATENCY = STAGES + 1;
    localparam int DATA_W = 1;

    typedef logic signed [DATA_W-1:0] data_t;
    typedef logic signed [TW_W-1:0] tw_t;
    // Full-pipeline storage: stages 1..7 are FFT layers
    data_t stage_real [0:STAGES][0:FFT_N-1];
    data_t stage_imag [0:STAGES][0:FFT_N-1];
    (* shreg_extract = "no" *) logic [PIPE_LATENCY:0] valid_pipe;

    tw_t tw_real_table [0:63];
    tw_t tw_imag_table [0:63];

    assign tw_real_table[0] = 8'sd127;
    assign tw_real_table[1] = 8'sd127;
    assign tw_real_table[2] = 8'sd126;
    assign tw_real_table[3] = 8'sd126;
    assign tw_real_table[4] = 8'sd125;
    assign tw_real_table[5] = 8'sd123;
    assign tw_real_table[6] = 8'sd122;
    assign tw_real_table[7] = 8'sd120;
    assign tw_real_table[8] = 8'sd117;
    assign tw_real_table[9] = 8'sd115;
    assign tw_real_table[10] = 8'sd112;
    assign tw_real_table[11] = 8'sd109;
    assign tw_real_table[12] = 8'sd106;
    assign tw_real_table[13] = 8'sd102;
    assign tw_real_table[14] = 8'sd98;
    assign tw_real_table[15] = 8'sd94;
    assign tw_real_table[16] = 8'sd90;
    assign tw_real_table[17] = 8'sd85;
    assign tw_real_table[18] = 8'sd81;
    assign tw_real_table[19] = 8'sd76;
    assign tw_real_table[20] = 8'sd71;
    assign tw_real_table[21] = 8'sd65;
    assign tw_real_table[22] = 8'sd60;
    assign tw_real_table[23] = 8'sd54;
    assign tw_real_table[24] = 8'sd49;
    assign tw_real_table[25] = 8'sd43;
    assign tw_real_table[26] = 8'sd37;
    assign tw_real_table[27] = 8'sd31;
    assign tw_real_table[28] = 8'sd25;
    assign tw_real_table[29] = 8'sd19;
    assign tw_real_table[30] = 8'sd12;
    assign tw_real_table[31] = 8'sd6;
    assign tw_real_table[32] = 8'sd0;
    assign tw_real_table[33] = -8'sd6;
    assign tw_real_table[34] = -8'sd12;
    assign tw_real_table[35] = -8'sd19;
    assign tw_real_table[36] = -8'sd25;
    assign tw_real_table[37] = -8'sd31;
    assign tw_real_table[38] = -8'sd37;
    assign tw_real_table[39] = -8'sd43;
    assign tw_real_table[40] = -8'sd49;
    assign tw_real_table[41] = -8'sd54;
    assign tw_real_table[42] = -8'sd60;
    assign tw_real_table[43] = -8'sd65;
    assign tw_real_table[44] = -8'sd71;
    assign tw_real_table[45] = -8'sd76;
    assign tw_real_table[46] = -8'sd81;
    assign tw_real_table[47] = -8'sd85;
    assign tw_real_table[48] = -8'sd90;
    assign tw_real_table[49] = -8'sd94;
    assign tw_real_table[50] = -8'sd98;
    assign tw_real_table[51] = -8'sd102;
    assign tw_real_table[52] = -8'sd106;
    assign tw_real_table[53] = -8'sd109;
    assign tw_real_table[54] = -8'sd112;
    assign tw_real_table[55] = -8'sd115;
    assign tw_real_table[56] = -8'sd117;
    assign tw_real_table[57] = -8'sd120;
    assign tw_real_table[58] = -8'sd122;
    assign tw_real_table[59] = -8'sd123;
    assign tw_real_table[60] = -8'sd125;
    assign tw_real_table[61] = -8'sd126;
    assign tw_real_table[62] = -8'sd126;
    assign tw_real_table[63] = -8'sd127;

    assign tw_imag_table[0] = 8'sd0;
    assign tw_imag_table[1] = -8'sd6;
    assign tw_imag_table[2] = -8'sd12;
    assign tw_imag_table[3] = -8'sd19;
    assign tw_imag_table[4] = -8'sd25;
    assign tw_imag_table[5] = -8'sd31;
    assign tw_imag_table[6] = -8'sd37;
    assign tw_imag_table[7] = -8'sd43;
    assign tw_imag_table[8] = -8'sd49;
    assign tw_imag_table[9] = -8'sd54;
    assign tw_imag_table[10] = -8'sd60;
    assign tw_imag_table[11] = -8'sd65;
    assign tw_imag_table[12] = -8'sd71;
    assign tw_imag_table[13] = -8'sd76;
    assign tw_imag_table[14] = -8'sd81;
    assign tw_imag_table[15] = -8'sd85;
    assign tw_imag_table[16] = -8'sd90;
    assign tw_imag_table[17] = -8'sd94;
    assign tw_imag_table[18] = -8'sd98;
    assign tw_imag_table[19] = -8'sd102;
    assign tw_imag_table[20] = -8'sd106;
    assign tw_imag_table[21] = -8'sd109;
    assign tw_imag_table[22] = -8'sd112;
    assign tw_imag_table[23] = -8'sd115;
    assign tw_imag_table[24] = -8'sd117;
    assign tw_imag_table[25] = -8'sd120;
    assign tw_imag_table[26] = -8'sd122;
    assign tw_imag_table[27] = -8'sd123;
    assign tw_imag_table[28] = -8'sd125;
    assign tw_imag_table[29] = -8'sd126;
    assign tw_imag_table[30] = -8'sd126;
    assign tw_imag_table[31] = -8'sd127;
    assign tw_imag_table[32] = -8'sd127;
    assign tw_imag_table[33] = -8'sd127;
    assign tw_imag_table[34] = -8'sd126;
    assign tw_imag_table[35] = -8'sd126;
    assign tw_imag_table[36] = -8'sd125;
    assign tw_imag_table[37] = -8'sd123;
    assign tw_imag_table[38] = -8'sd122;
    assign tw_imag_table[39] = -8'sd120;
    assign tw_imag_table[40] = -8'sd117;
    assign tw_imag_table[41] = -8'sd115;
    assign tw_imag_table[42] = -8'sd112;
    assign tw_imag_table[43] = -8'sd109;
    assign tw_imag_table[44] = -8'sd106;
    assign tw_imag_table[45] = -8'sd102;
    assign tw_imag_table[46] = -8'sd98;
    assign tw_imag_table[47] = -8'sd94;
    assign tw_imag_table[48] = -8'sd90;
    assign tw_imag_table[49] = -8'sd85;
    assign tw_imag_table[50] = -8'sd81;
    assign tw_imag_table[51] = -8'sd76;
    assign tw_imag_table[52] = -8'sd71;
    assign tw_imag_table[53] = -8'sd65;
    assign tw_imag_table[54] = -8'sd60;
    assign tw_imag_table[55] = -8'sd54;
    assign tw_imag_table[56] = -8'sd49;
    assign tw_imag_table[57] = -8'sd43;
    assign tw_imag_table[58] = -8'sd37;
    assign tw_imag_table[59] = -8'sd31;
    assign tw_imag_table[60] = -8'sd25;
    assign tw_imag_table[61] = -8'sd19;
    assign tw_imag_table[62] = -8'sd12;
    assign tw_imag_table[63] = -8'sd6;

    function automatic int bit_reverse7(input int value);
        int i;
        begin
            bit_reverse7 = 0;
            for (i = 0; i < STAGES; i = i + 1) begin
                bit_reverse7 = (bit_reverse7 << 1) | ((value >> i) & 1);
            end
        end
    endfunction

    function automatic data_t bit_to_sample(input logic bit_value);
        begin
            bit_to_sample = bit_value ? 1'sd0 : -1'sd1;
        end
    endfunction

    genvar input_idx;
    generate
        for (input_idx = 0; input_idx < FFT_N; input_idx = input_idx + 1) begin : input_unpack
            localparam int BR_IDX = bit_reverse7(input_idx);

            always_ff @(posedge clk) begin
                // FFT consumes bit-reversed input and produces natural-order output
                stage_real[0][BR_IDX] <= bit_to_sample(in_real[input_idx]);
                stage_imag[0][BR_IDX] <= bit_to_sample(in_imag[input_idx]);
            end
        end
    endgenerate

    genvar stage_idx;
    generate
        for (stage_idx = 0; stage_idx < STAGES; stage_idx = stage_idx + 1) begin : fft_stage
            localparam int FFT_LEN = 2 ** (stage_idx + 1);
            localparam int HALF_LEN = FFT_LEN / 2;
            localparam int GROUPS = FFT_N / FFT_LEN;
            localparam int TW_STEP = FFT_N / FFT_LEN;

            genvar group_idx;
            for (group_idx = 0; group_idx < GROUPS; group_idx = group_idx + 1) begin : group
                genvar pair_idx;
                for (pair_idx = 0; pair_idx < HALF_LEN; pair_idx = pair_idx + 1) begin : pair
                    localparam int EVEN_IDX = group_idx * FFT_LEN + pair_idx;
                    localparam int ODD_IDX = EVEN_IDX + HALF_LEN;
                    localparam logic [5:0] TW_IDX = pair_idx * TW_STEP;

                    wire data_t u_real = stage_real[stage_idx][EVEN_IDX];
                    wire data_t u_imag = stage_imag[stage_idx][EVEN_IDX];
                    wire data_t odd_real = stage_real[stage_idx][ODD_IDX];
                    wire data_t odd_imag = stage_imag[stage_idx][ODD_IDX];
                    wire tw_t tw_real = tw_real_table[TW_IDX];
                    wire tw_t tw_imag = tw_imag_table[TW_IDX];
                    wire tw_re_pos = (tw_real > 0);
                    wire tw_im_pos = (tw_imag > 0);
                    wire tw_im_neg = (tw_imag < 0);
                    wire tw_im_lt_tw_re = (tw_imag < tw_real);
                    wire tw_sum_pos = (($signed({tw_real[TW_W-1], tw_real}) + $signed({tw_imag[TW_W-1], tw_imag})) > 0);

                    Butterfly #(
                        .DATA_W(DATA_W),
                        .TW_W(TW_W)
                    ) butterfly_inst (
                        .clk(clk),
                        .u_real(u_real),
                        .u_imag(u_imag),
                        .odd_real(odd_real),
                        .odd_imag(odd_imag),
                        .tw_re_pos(tw_re_pos),
                        .tw_im_pos(tw_im_pos),
                        .tw_im_neg(tw_im_neg),
                        .tw_im_lt_tw_re(tw_im_lt_tw_re),
                        .tw_sum_pos(tw_sum_pos),
                        .even_real(stage_real[stage_idx + 1][EVEN_IDX]),
                        .even_imag(stage_imag[stage_idx + 1][EVEN_IDX]),
                        .odd_out_real(stage_real[stage_idx + 1][ODD_IDX]),
                        .odd_out_imag(stage_imag[stage_idx + 1][ODD_IDX])
                    );
                end
            end
        end
    endgenerate

    genvar output_idx;
    generate
        for (output_idx = 0; output_idx < FFT_N; output_idx = output_idx + 1) begin : output_pack
            always_ff @(posedge clk) begin
                // Packed bits
                out_real[output_idx] <= stage_real[STAGES][output_idx][DATA_W-1];
                out_imag[output_idx] <= stage_imag[STAGES][output_idx][DATA_W-1];
            end
        end
    endgenerate

    always_ff @(posedge clk) begin
        // Input register + 7 FFT layers + output register
        valid_pipe <= {valid_pipe[PIPE_LATENCY-1:0], en};
    end

    assign valid = valid_pipe[PIPE_LATENCY];

endmodule
