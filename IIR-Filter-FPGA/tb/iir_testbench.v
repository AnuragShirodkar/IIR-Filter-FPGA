`timescale 1ns/1ps

module iir_testbench;

reg clk;
reg reset;
reg signed [15:0] x_in;

wire signed [15:0] y_out;

iir_cascade uut(
    .clk(clk),
    .reset(reset),
    .x_in(x_in),
    .y_out(y_out)
);

always #5 clk = ~clk;

initial
begin

clk = 0;
reset = 1;
x_in = 0;

#20
reset = 0;

#10 x_in = 1000;
#10 x_in = 2000;
#10 x_in = -1500;
#10 x_in = 500;
#10 x_in = 0;

#200
$finish;

end

endmodule