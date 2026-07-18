`timescale 1ns / 1ps
module Keystram_tb();
reg clk;
wire Done;
wire[511:0]stream;

Keystream dut (clk,stream,Done);

always #0.5 clk = ~clk;

initial begin
    $monitor("Time = %t | Output = %h",$time,stream);
    clk = 0;
    #500 $stop;
    end
endmodule
