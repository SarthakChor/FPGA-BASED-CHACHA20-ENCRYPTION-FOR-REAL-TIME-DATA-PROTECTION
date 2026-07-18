`timescale 1ns / 1ps
module ROTL_tb();
reg clk;
reg [31:0] data;
reg [1:0] shift;
wire [31:0] op_data;

ROTL dut (
.clk(clk),
.data(data),
.shift(shift),
.op_data(op_data)
);

always #2 clk = ~clk;
initial begin
    clk = 1'b0;
    data = 32'b10100000111011110001000110100101;
    shift = 4'b11;
    #10 shift = 4'b10;
    #10 shift = 4'b01;
    #10 shift = 4'b00;
    #10 $finish;
end
endmodule
