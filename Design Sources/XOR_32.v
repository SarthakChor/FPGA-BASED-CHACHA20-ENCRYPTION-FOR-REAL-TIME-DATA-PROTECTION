`timescale 1ns / 1ps
module XOR_32(
input clk,
input [31:0] A, B,
output reg [31:0] Y
    );
always @(posedge clk) Y = A^B; 
 
endmodule
