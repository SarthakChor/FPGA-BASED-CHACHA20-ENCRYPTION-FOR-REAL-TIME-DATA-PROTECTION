//Generate complete output at 12th rising edge

`timescale 1ns / 1ps
module Round(A1,B1,C1,D1,
                    A2,B2,C2,D2,
                    A3,B3,C3,D3,
                    A4,B4,C4,D4,
                    A1_out,B1_out,C1_out,D1_out,
                    A2_out,B2_out,C2_out,D2_out,
                    A3_out,B3_out,C3_out,D3_out,
                    A4_out,B4_out,C4_out,D4_out,clk
);

input clk;
input [31:0] A1,B1,C1,D1;
input [31:0] A2,B2,C2,D2;
input [31:0] A3,B3,C3,D3;
input [31:0] A4,B4,C4,D4;

output [31:0] A1_out,B1_out,C1_out,D1_out;
output [31:0] A2_out,B2_out,C2_out,D2_out;
output [31:0] A3_out,B3_out,C3_out,D3_out;
output [31:0] A4_out,B4_out,C4_out,D4_out;

Quarter_round R1(A1_out,B1_out,C1_out,D1_out,A1,B1,C1,D1,clk);
Quarter_round R2(A2_out,B2_out,C2_out,D2_out,A2,B2,C2,D2,clk);
Quarter_round R3(A3_out,B3_out,C3_out,D3_out,A3,B3,C3,D3,clk);
Quarter_round R4(A4_out,B4_out,C4_out,D4_out,A4,B4,C4,D4,clk);

endmodule
