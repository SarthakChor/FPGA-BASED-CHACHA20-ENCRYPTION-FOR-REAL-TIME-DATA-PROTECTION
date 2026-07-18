`timescale 1ns / 1ps
module Nonce_96_tb();
reg clk,cap;
wire [95:0] nonce;

Nonce_96 dut(
.clk(clk),
.cap(cap),
.nonce(nonce)
);

initial begin
clk = 1'b0;
cap = 0;
#5 cap =1;
#6 cap = 0;
end

always #2 clk = ~clk;
endmodule
