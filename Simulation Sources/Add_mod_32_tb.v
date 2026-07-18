`timescale 1ns / 1ps
module Add_mod_32_tb();
reg [7:0]B,A;
reg clk;
wire [7:0]Sum;

Add_mod_32 dut(
.A(A),
.B(B),
.clk(clk),
.Sum(Sum)
);

always #2 clk= ~clk;
initial begin
clk = 1'b0;
A=8'hAA;
B=8'h99;
#4 A=8'hAF;
#4 B=8'hF1;
#4 A=8'hFF;
#4 B=8'h00;
#4 $finish;
end
endmodule
