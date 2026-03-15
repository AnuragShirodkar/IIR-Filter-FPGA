// ============================================================
// Biquad IIR Filter
// Difference Equation:
// y[n] = b0*x[n] + b1*x[n-1] + b2*x[n-2]
//        - a1*y[n-1] - a2*y[n-2]
// ============================================================

module biquad_iir #(
    parameter DATA_WIDTH = 16,
    parameter COEFF_WIDTH = 16
)(
    input clk,
    input reset,

    input signed [DATA_WIDTH-1:0] x_in,
    output reg signed [DATA_WIDTH-1:0] y_out
);

    // Filter coefficients (example values)
    parameter signed [COEFF_WIDTH-1:0] b0 = 16'sd16384;
    parameter signed [COEFF_WIDTH-1:0] b1 = 16'sd8192;
    parameter signed [COEFF_WIDTH-1:0] b2 = 16'sd4096;

    parameter signed [COEFF_WIDTH-1:0] a1 = -16'sd8192;
    parameter signed [COEFF_WIDTH-1:0] a2 = 16'sd2048;

    // Delay registers
    reg signed [DATA_WIDTH-1:0] x1, x2;
    reg signed [DATA_WIDTH-1:0] y1, y2;

    // Multiplication results
    wire signed [31:0] mult_b0;
    wire signed [31:0] mult_b1;
    wire signed [31:0] mult_b2;
    wire signed [31:0] mult_a1;
    wire signed [31:0] mult_a2;

    assign mult_b0 = b0 * x_in;
    assign mult_b1 = b1 * x1;
    assign mult_b2 = b2 * x2;

    assign mult_a1 = a1 * y1;
    assign mult_a2 = a2 * y2;

    wire signed [31:0] y_calc;

    assign y_calc = mult_b0 + mult_b1 + mult_b2
                  - mult_a1 - mult_a2;

    always @(posedge clk or posedge reset)
    begin
        if(reset)
        begin
            x1 <= 0;
            x2 <= 0;
            y1 <= 0;
            y2 <= 0;
            y_out <= 0;
        end
        else
        begin
            y_out <= y_calc >>> 14;

            x2 <= x1;
            x1 <= x_in;

            y2 <= y1;
            y1 <= y_out;
        end
    end

endmodule