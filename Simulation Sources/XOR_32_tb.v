`timescale 1ns / 1ps
module XOR_32_tb();
reg clk;
reg [31:0] A,B;
wire [31:0] Y;

XOR_32 dut(
.clk(clk),
.A(A),
.B(B),
.Y(Y)
);

always #2 clk = ~clk;
initial begin
clk = 1'b0;
A = 32'b00011111010111100000111101011010;
B = 32'b01011110110111101101010100101010;
#10 $finish;
end
endmodule
