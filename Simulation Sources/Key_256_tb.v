`timescale 1ns / 1ps
module Key_256_tb();
reg clk,cap;
wire [255:0] key;

Key_256 dut(
.clk(clk),
.cap(cap),
.key(key)
);

initial begin
clk = 1'b0;
cap = 0;
#5 cap =1;
#6 cap = 0;
end

always #2 clk = ~clk;
endmodule
