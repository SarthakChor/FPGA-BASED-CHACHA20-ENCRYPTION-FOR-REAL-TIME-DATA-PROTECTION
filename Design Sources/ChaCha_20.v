//Generate the Cipher Text at 245 rising edge of clk

`timescale 1ns / 1ps
module ChaCha_20(Cipher_text,Plain_text,clk);
input clk;
input [511:0]Plain_text;
output reg [511:0]Cipher_text;

wire Done;
wire [511:0]stream;

Keystream K1(clk,stream,Done);

always @(posedge clk)begin
    if(Done)Cipher_text = stream ^ Plain_text;
end

endmodule
