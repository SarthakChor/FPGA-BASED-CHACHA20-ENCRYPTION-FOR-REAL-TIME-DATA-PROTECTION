//Generate complete output at 12th rising edge

`timescale 1ns / 1ps
module Quarter_round(A_out,B_out,C_out,D_out,A_in,B_in,C_in,D_in,clk);
input [31:0]A_in,B_in,C_in,D_in;
input clk;
output [31:0]A_out,B_out,C_out,D_out;

wire [31:0]A,B,C,D,E,F,G,H;
reg [3:0] Count;

Add_mod_32 Add1 (A_in,B_in,clk,A);
XOR_32 X1 (clk,A,D_in,B);
ROTL R1 (clk,B,2'b11,C);
 
Add_mod_32 Add2 (C_in,C,clk,D);
XOR_32 X2 (clk,D,B_in,E);
ROTL R2 (clk,E,2'b10,F);

Add_mod_32 Add3 (A,F,clk,A_out);
XOR_32 X3 (clk,A_out,C,G);
ROTL R3 (clk,G,2'b01,D_out);

Add_mod_32 Add4 (D,D_out,clk,C_out);
XOR_32 X4 (clk,F,C_out,H);
ROTL R4 (clk,H,2'b00,B_out);

endmodule
