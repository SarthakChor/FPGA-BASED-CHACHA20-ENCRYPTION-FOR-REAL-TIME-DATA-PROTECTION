`timescale 1ns / 1ps
module ROTL(
input clk,
input [31:0] data,
input [1:0] shift,
output reg [31:0] op_data
    );
        
always @(posedge clk) begin
    case(shift)
    4'b11: op_data = {data[15:0],data[31:16]}; //16 bit shift
    4'b10: op_data = {data[19:0],data[31:20]}; //12 bit shift
    4'b01: op_data = {data[23:0],data[31:24]}; //8 bit shift
    4'b00: op_data = {data[24:0],data[31:25]}; //7 bit shift
    endcase
end
endmodule
