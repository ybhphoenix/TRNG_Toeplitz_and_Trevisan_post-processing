// Modified Toeplitz extractor over GF(2). All ports use the rising edge of clk.
//
// Split in_data into h = in_data[1727:0] and t = in_data[2303:1728].
// For each output bit r, compute h[r] XOR parity(t AND seed[1727-r +: 576]).
// The 127-point transforms use GF(2^7) with polynomial z^7 + z + 1.
//
// After reset, send 36 seed words, least significant word first. The final
// word supplies 63 bits. Assert seed_valid to stop new frames. Hold each
// word and seed_valid until seed_ready is high at a rising edge. Deassert
// seed_valid after the last transfer. The seed_applied pulse marks the
// first cycle that can accept a frame with the new seed.
//
// A frame accepted at edge T produces out_valid just after edge T+23.
// Consecutive frames can enter every nine cycles. There is no output stall.
module Toeplitz (
    input  wire          clk,
    input  wire          rst,           // Synchronous. Discard pending frames and the seed.

    input  wire          in_valid,
    output wire          in_ready,
    input  wire [2303:0] in_data,
    output reg           out_valid,
    output reg  [1727:0] out_data,

    input  wire          seed_valid,
    output wire          seed_ready,
    input  wire [63:0]   seed_data,
    output reg           seed_loaded,   // All 35 coefficient windows are valid.
    output reg           seed_applied   // One cycle per complete seed.
);

    // Frame scheduling and bypass path
    // --------------------------------
    // Each frame has nine 64-bit tail blocks. The first and last pipelines
    // align the block boundaries with the accumulator and inverse transforms.
    reg [3:0]    step;
    reg [575:0]  tail;
    reg [1727:0] head, head_done, head_final;
    (* max_fanout = 96 *) reg [3:0]  first;
    (* max_fanout = 96 *) reg [14:0] last;
    reg [7:0] hi0, hi1, hi2;
    reg [4:0] drain;

    assign in_ready = seed_loaded && (step == 0) && !rst && !seed_valid;
    wire take = in_valid && in_ready;

    always @(posedge clk) begin
        if (rst) begin
            step  <= 0;
            first <= 0;
            last  <= 0;
            drain <= 0;
        end else begin
            if (take || step != 0)
                step <= (step == 8) ? 4'd0 : step + 1'b1;

            first <= {first[2:0], take};
            last  <= {last[13:0], step == 8};

            // Do not overwrite the coefficient tables while a frame is in flight.
            if (take)
                drain <= 23;
            else if (drain != 0)
                drain <= drain - 1'b1;
        end

        // Only move the wide identity term at frame boundaries.
        if (take)
            head <= in_data[1727:0];
        if (step == 8)
            head_done <= head;
        if (last[7])
            head_final <= head_done;

        if (take)
            tail <= in_data[2303:1728];
        else if (step != 0)
            tail <= {64'd0, tail[575:64]};

        // Lane k selects window k+27 when the block index exceeds k.
        // Delay this mask to match the registered forward transform.
        hi0 <= (8'h01 << step) - 1'b1;
        hi1 <= hi0;
        hi2 <= hi1;
    end

    // Seed loader
    // -----------
    // Adjacent words form a 127-bit window at seed offset 64*k.
    // Windows 0..26 use one lane each. Windows 27..34 share lanes 0..7.
    // The two addresses in a shared lane belong to the same seed.
    localparam IDLE  = 2'd0,
               EVAL  = 2'd1,
               FILL  = 2'd2,
               FLUSH = 2'd3;

    reg [1:0]   state;
    reg [5:0]   word_idx;
    reg [63:0]  prev_word;
    reg [126:0] window;
    reg [6:0]   count;
    reg [3:0]   slot;
    reg [4:0]   lane;
    reg         bank;

    assign seed_ready = !rst && (drain == 0) && state == IDLE;
    wire load  = seed_valid && seed_ready;
    wire start = load && word_idx != 0;
    wire [126:0] coeff;

    gf_seed_serial u_seed (
        .clk     (clk),
        .start   (start),
        .advance (state == EVAL),
        .bit_in  (window[0]),
        .y       (coeff)
    );

    always @(posedge clk) begin
        if (rst) begin
            word_idx     <= 0;
            state        <= IDLE;
            seed_loaded  <= 0;
            seed_applied <= 0;
            count        <= 0;
            slot         <= 0;
            bank         <= 0;
            lane         <= 0;
        end else begin
            seed_applied <= 0;
            case (state)
                IDLE: if (load) begin
                    seed_loaded <= 0;
                    prev_word   <= seed_data;
                    word_idx    <= (word_idx == 35) ? 0 : word_idx + 1'b1;

                    // The first word only primes prev_word.
                    if (word_idx != 0) begin
                        window <= {seed_data[62:0], prev_word};
                        count  <= 0;
                        lane   <= (word_idx > 27) ? word_idx - 6'd28 : word_idx - 6'd1;
                        bank   <= word_idx > 27;
                        state  <= EVAL;
                    end
                end

                EVAL: begin
                    // Consume one seed bit per cycle, low bit first.
                    window <= {1'b0, window[126:1]};
                    count  <= count + 1'b1;
                    if (count == 126) begin
                        state <= FILL;
                        slot  <= 0;
                    end
                end

                FILL: begin
                    // Generate both partial products for one address per cycle.
                    slot <= slot + 1'b1;
                    if (slot == 15)
                        state <= FLUSH;
                end

                FLUSH: begin
                    // The last registered write reaches RAM on this edge.
                    state <= IDLE;
                    if (word_idx == 0) begin
                        seed_loaded  <= 1;
                        seed_applied <= 1;
                    end
                end
            endcase
        end
    end

    // Forward transform and table generation
    // --------------------------------------
    // Bit 0 carries the binary DC term. The other bits hold 18 field elements.
    wire [126:0] spec;
    gf_forward u_fwd (
        .clk (clk),
        .x   (tail[63:0]),
        .y   (spec)
    );

    // For field coefficient c, store L[i] = c*i and H[j] = c*(j << 4).
    // The high table has eight entries. Each one is written twice with
    // the same value during the 16 cycles that fill the low table.
    wire [125:0] lo_val, hi_val;
    genvar j, k;
    generate
        for (j = 0; j < 18; j = j + 1) begin : precompute
            gf_mul7 low (
                .clk (clk),
                .a   (coeff[1 + 7*j +: 7]),
                .b   ({3'b0, slot}),
                .p   (lo_val[7*j +: 7])
            );

            gf_mul7 high (
                .clk (clk),
                .a   (coeff[1 + 7*j +: 7]),
                .b   ({slot[2:0], 4'b0}),
                .p   (hi_val[7*j +: 7])
            );
        end
    endgenerate

    // Register the address and write enable to match the multiplier stage.
    (* max_fanout = 16 *) reg [125:0] addr;
    (* max_fanout = 48 *) reg [7:0]   bank_rd;
    (* max_fanout = 48 *) reg [26:0]  write_en;
    reg [26:0] dc0;
    reg [7:0]  dc1;

    always @(posedge clk) begin
        addr    <= (state == FILL) ? {18{slot[2:0], slot}} : spec[126:1];
        bank_rd <= (state == FILL) ? {8{bank}} : hi2;

        if (rst || state != FILL)
            write_en <= 0;
        else
            write_en <= 27'b1 << lane;

        if (state == FILL) begin
            if (bank)
                dc1[lane[2:0]] <= coeff[0];
            else
                dc0[lane] <= coeff[0];
        end
    end

    // Parallel spectral products
    // --------------------------
    // Each of the 27 lanes needs one DC AND gate and 18 pairs of RAMs.
    // Addition in GF(2^7) is XOR. L[a[3:0]] XOR H[a[6:4]] gives c*a.
    wire [3428:0] selected;
    generate
        for (k = 0; k < 27; k = k + 1) begin : lanes
            wire sel;
            reg  dc;

            if (k < 8) begin : dual
                assign sel = bank_rd[k];
                always @(posedge clk)
                    dc <= spec[0] & (hi2[k] ? dc1[k] : dc0[k]);
            end else begin : single
                assign sel = 1'b0;
                always @(posedge clk)
                    dc <= spec[0] & dc0[k];
            end

            assign selected[127*k] = dc;
            for (j = 0; j < 18; j = j + 1) begin : orbit
                wire [6:0] lo, hi;

                gf_table low (
                    .clk (clk),
                    .we  (write_en[k]),
                    .a   ({sel, addr[7*j +: 4]}),
                    .d   (lo_val[7*j +: 7]),
                    .q   (lo)
                );

                gf_table high (
                    .clk (clk),
                    .we  (write_en[k]),
                    .a   ({sel, 1'b0, addr[7*j + 4 +: 3]}),
                    .d   (hi_val[7*j +: 7]),
                    .q   (hi)
                );

                assign selected[127*k + 1 + 7*j +: 7] = lo ^ hi;
            end
        end
    endgenerate

    // Frequency-domain accumulation and output assembly
    // ------------------------------------------------
    // Move partial sums by one lane per input block. Output block k uses
    // seed windows 26-k through 34-k. The final lane is (34-k) modulo 27.
    generate
        if (1) begin : late
            reg  [3428:0] acc;
            wire [3428:0] ordered;

            for (k = 0; k < 27; k = k + 1) begin : sum
                localparam integer PREV = (k + 26) % 27;
                localparam integer SRC  = (34 - k) % 27;

                always @(posedge clk)
                    acc[127*k +: 127] <= selected[127*k +: 127]
                                       ^ (first[3] ? 127'd0 : acc[127*PREV +: 127]);

                assign ordered[127*k +: 127] = acc[127*SRC +: 127];
            end

            // Three inverse transforms recover 192 bits per cycle.
            // Shift three spectra at a time while the next frame accumulates.
            (* shreg_extract = "no" *) reg [3428:0] snapshot;
            wire [191:0]  part;
            reg  [1535:0] assemble;

            for (k = 0; k < 3; k = k + 1) begin : restore
                gf_inverse inv (
                    .clk (clk),
                    .x   (snapshot[127*k +: 127]),
                    .y   (part[64*k +: 64])
                );
            end

            // Store the first eight groups. Use the ninth group directly.
            for (k = 0; k < 8; k = k + 1) begin : capture
                always @(posedge clk)
                    if (last[k+6])
                        assemble[192*k +: 192] <= part;
            end

            always @(posedge clk) begin
                snapshot <= last[4] ? ordered : {381'd0, snapshot[3428:381]};
                if (last[14])
                    out_data <= {part, assemble} ^ head_final;
                out_valid <= !rst && last[14];
            end
        end
    endgenerate
endmodule
