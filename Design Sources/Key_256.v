`timescale 1ns / 1ps
module Key_256(
input clk,cap,
output reg [255:0] key 
    );
reg [7:0] count0 = 8'hA0;
reg [7:0] count1 = 8'h39;
reg [7:0] count2 = 8'h99;
reg [7:0] count3 = 8'hEC;
reg [255:0]temp;
  

always @(posedge clk) begin
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[255:224] = {count0, count1, count2, count3};
    
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[223:192] = {count0, count1, count2, count3};
    
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[191:160] = {count0, count1, count2, count3};
    
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[159:128] = {count0, count1, count2, count3};
    
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[127:96] = {count0, count1, count2, count3};
    
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[95:64] = {count0, count1, count2, count3};
    
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[63:32] = {count0, count1, count2, count3};
    
    count0 = {count0[5:2], count0[6], count0[7]^count0[0], count0[1],count0[4]};
    count1 = {count1[7]^count1[0], count1[5:2], count1[1], count1[6],count1[4]};
    count2 = {count2[6], count2[7]^count2[0], count2[1], count2[5:2],count2[4]};
    count3 = {count3[5:2], count3[7]^count3[0], count3[1], count3[6],count3[4]};
        
    temp[31:0] = {count0, count1, count2, count3};
   
end

always @(posedge cap)begin
    key = temp;
end
endmodule
