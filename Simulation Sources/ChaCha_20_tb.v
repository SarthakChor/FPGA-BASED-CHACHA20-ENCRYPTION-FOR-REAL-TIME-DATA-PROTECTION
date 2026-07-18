`timescale 1ns / 1ps
module ChaCha_20_tb();
reg clk;
reg [511:0]Plain_text;
wire [511:0]Cipher_text;

ChaCha_20 dut (Cipher_text,Plain_text,clk);

always #0.5 clk = ~clk;
initial begin
    $monitor("Time = %t | Plain_Text = %h | Cipher_text = %h",$time,Plain_text,Cipher_text);
    clk = 0;
    Plain_text = 512'h00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009715;

end 
endmodule
