// ============================================================
// Cascaded IIR Filter (Two Biquads)
// ============================================================

module iir_cascade(
    input clk,
    input reset,

    input signed [15:0] x_in,
    output signed [15:0] y_out
);

    wire signed [15:0] stage1_out;

    biquad_iir biquad_stage1(
        .clk(clk),
        .reset(reset),
        .x_in(x_in),
        .y_out(stage1_out)
    );

    biquad_iir biquad_stage2(
        .clk(clk),
        .reset(reset),
        .x_in(stage1_out),
        .y_out(y_out)
    );

endmodule