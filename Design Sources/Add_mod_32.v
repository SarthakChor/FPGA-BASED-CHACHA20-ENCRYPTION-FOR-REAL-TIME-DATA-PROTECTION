`timescale 1ns / 1ps
module Add_mod_32(
input [31:0]A,B,
input clk, 
output reg [31:0]Sum
    );
    
reg [31:0]P,G;
reg [31:0]C;
integer i;
always @(posedge clk)begin
for(i=0;i<32;i=i+1)begin
    //propagation of carry
    P[i] = A[i]^B[i];
    //generation of carry
    G[i] = A[i]&B[i];
    //Carry computation
    if(i==0) C[i] = G[i]|P[i]&1'b0;
    else C[i] = G[i]|P[i]&C[i-1];
    //Sum computation
    if(i==0) Sum[i] = P[i]^1'b0;
    else Sum[i] = P[i]^C[i-1];
end
end   
endmodule
