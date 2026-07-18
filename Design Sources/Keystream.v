//*******This module is generating the keystream at 244th the rising edge of the clk**********

`timescale 1ns / 1ps
module Keystream(clk,stream,Done);
input clk;
output reg Done;
output reg [511:0]stream;

//for Matrix Initialization purpose
wire [31:0]Ini_1_1;
wire [31:0]Ini_2_1;
wire [31:0]Ini_3_1;
wire [31:0]Ini_4_1;
wire [31:0]Ini_5_1;
wire [31:0]Ini_6_1;
wire [31:0]Ini_7_1;
wire [31:0]Ini_8_1;
wire [31:0]Ini_9_1;
wire [31:0]Ini_10_1;
wire [31:0]Ini_11_1;
wire [31:0]Ini_12_1;
wire [31:0]Ini_13_1;
wire [31:0]Ini_14_1;
wire [31:0]Ini_15_1;
wire [31:0]Ini_16_1;


wire [255:0] key1;
wire [95:0] key2;


///// Capture logic: as we cant keep key as same by using external factor on two different boards we are keeping one
///// one constant time when the capture is going high; here at 2nd rising edge of clk.
reg cap = 0;
reg num = 0;
always @(posedge clk)begin
    if(!cap)begin
        if(num==1) cap = 1'b1;
        else num = num+1;
    end 
end

//these modules will receive cap at 3rd rising edge 
Key_256 Rnd (clk,cap,key1);
Nonce_96 NC (clk,cap,key2);

//Initialization of Matrix
assign Ini_1_1=32'b01100101_01111000_01110000_01100001; 
assign Ini_2_1=32'b01101110_01100100_00100000_00110011; 
assign Ini_3_1=32'b00110011_00101101_01100010_01111001; 
assign Ini_4_1=32'b01110100_01100101_00100000_01101011;

assign Ini_5_1=key1[255:224]; 
assign Ini_6_1=key1[223:192]; 
assign Ini_7_1=key1[191:160]; 
assign Ini_8_1=key1[159:128];
assign Ini_9_1=key1[127:96]; 
assign Ini_10_1=key1[95:64]; 
assign Ini_11_1=key1[63:32]; 
assign Ini_12_1=key1[31:0];

assign Ini_13_1= 32'b00000000_00000000_00000000_00000001;        
assign Ini_14_1=key2[95:64]; 
assign Ini_15_1=key2[63:32]; 
assign Ini_16_1=key2[31:0];

wire [31:0]Ini_1_2,Ini_2_2,Ini_3_2,Ini_4_2,Ini_5_2,Ini_6_2,Ini_7_2,Ini_8_2;
wire [31:0]Ini_9_2,Ini_10_2,Ini_11_2,Ini_12_2,Ini_13_2,Ini_14_2,Ini_15_2,Ini_16_2;
//Odd Round, Columns as input
Round R1(Ini_1_1,Ini_5_1,Ini_9_1,Ini_13_1, 
                Ini_2_1,Ini_6_1,Ini_10_1,Ini_14_1,
                Ini_3_1,Ini_7_1,Ini_11_1,Ini_15_1,
                Ini_4_1,Ini_8_1,Ini_12_1,Ini_16_1,
                Ini_1_2,Ini_5_2,Ini_9_2,Ini_13_2,
                Ini_2_2,Ini_6_2,Ini_10_2,Ini_14_2,
                Ini_3_2,Ini_7_2,Ini_11_2,Ini_15_2,
                Ini_4_2,Ini_8_2,Ini_12_2,Ini_16_2,
                clk);
//..............Above module Generate output at 15th rising edge..............................
               
wire [31:0]Ini_1_3,Ini_2_3,Ini_3_3,Ini_4_3,Ini_5_3,Ini_6_3,Ini_7_3,Ini_8_3;
wire [31:0]Ini_9_3,Ini_10_3,Ini_11_3,Ini_12_3,Ini_13_3,Ini_14_3,Ini_15_3,Ini_16_3;                
//Even Round, diagonals as input
Round R2(Ini_1_2,Ini_6_2,Ini_11_2,Ini_16_2, 
                Ini_2_2,Ini_7_2,Ini_12_2,Ini_13_2,
                Ini_3_2,Ini_8_2,Ini_9_2,Ini_14_2,
                Ini_4_2,Ini_5_2,Ini_10_2,Ini_15_2,
                Ini_1_3,Ini_6_3,Ini_11_3,Ini_16_3,
                Ini_2_3,Ini_7_3,Ini_12_3,Ini_13_3,
                Ini_3_3,Ini_8_3,Ini_9_3,Ini_14_3,
                Ini_4_3,Ini_5_3,Ini_10_3,Ini_15_3,
                clk);
//..............Above module Generate output at 27th rising edge..............................                

wire [31:0]Ini_1_4,Ini_2_4,Ini_3_4,Ini_4_4,Ini_5_4,Ini_6_4,Ini_7_4,Ini_8_4;
wire [31:0]Ini_9_4,Ini_10_4,Ini_11_4,Ini_12_4,Ini_13_4,Ini_14_4,Ini_15_4,Ini_16_4;
//Odd Round, Columns as input
Round R3(Ini_1_3,Ini_5_3,Ini_9_3,Ini_13_3, 
                Ini_2_3,Ini_6_3,Ini_10_3,Ini_14_3,
                Ini_3_3,Ini_7_3,Ini_11_3,Ini_15_3,
                Ini_4_3,Ini_8_3,Ini_12_3,Ini_16_3,
                Ini_1_4,Ini_5_4,Ini_9_4,Ini_13_4,
                Ini_2_4,Ini_6_4,Ini_10_4,Ini_14_4,
                Ini_3_4,Ini_7_4,Ini_11_4,Ini_15_4,
                Ini_4_4,Ini_8_4,Ini_12_4,Ini_16_4,
                clk);
//..............Above module Generate output at 39th rising edge..............................
                
wire [31:0]Ini_1_5,Ini_2_5,Ini_3_5,Ini_4_5,Ini_5_5,Ini_6_5,Ini_7_5,Ini_8_5;
wire [31:0]Ini_9_5,Ini_10_5,Ini_11_5,Ini_12_5,Ini_13_5,Ini_14_5,Ini_15_5,Ini_16_5;   
//Even Round, diagonals as input
Round R4(Ini_1_4,Ini_6_4,Ini_11_4,Ini_16_4, 
                Ini_2_4,Ini_7_4,Ini_12_4,Ini_13_4,
                Ini_3_4,Ini_8_4,Ini_9_4,Ini_14_4,
                Ini_4_4,Ini_5_4,Ini_10_4,Ini_15_4,
                Ini_1_5,Ini_6_5,Ini_11_5,Ini_16_5,
                Ini_2_5,Ini_7_5,Ini_12_5,Ini_13_5,
                Ini_3_5,Ini_8_5,Ini_9_5,Ini_14_5,
                Ini_4_5,Ini_5_5,Ini_10_5,Ini_15_5,
                clk);
//..............Above module Generate output at 51th rising edge..............................
                                
wire [31:0]Ini_1_6,Ini_2_6,Ini_3_6,Ini_4_6,Ini_5_6,Ini_6_6,Ini_7_6,Ini_8_6;
wire [31:0]Ini_9_6,Ini_10_6,Ini_11_6,Ini_12_6,Ini_13_6,Ini_14_6,Ini_15_6,Ini_16_6;
//Odd Round, Columns as input
Round R5(Ini_1_5,Ini_5_5,Ini_9_5,Ini_13_5, 
                Ini_2_5,Ini_6_5,Ini_10_5,Ini_14_5,
                Ini_3_5,Ini_7_5,Ini_11_5,Ini_15_5,
                Ini_4_5,Ini_8_5,Ini_12_5,Ini_16_5,
                Ini_1_6,Ini_5_6,Ini_9_6,Ini_13_6,
                Ini_2_6,Ini_6_6,Ini_10_6,Ini_14_6,
                Ini_3_6,Ini_7_6,Ini_11_6,Ini_15_6,
                Ini_4_6,Ini_8_6,Ini_12_6,Ini_16_6,
                clk);
//..............Above module Generate output at 63th rising edge..............................

wire [31:0]Ini_1_7,Ini_2_7,Ini_3_7,Ini_4_7,Ini_5_7,Ini_6_7,Ini_7_7,Ini_8_7;
wire [31:0]Ini_9_7,Ini_10_7,Ini_11_7,Ini_12_7,Ini_13_7,Ini_14_7,Ini_15_7,Ini_16_7;                
//Even Round, diagonals as input
Round R6(Ini_1_6,Ini_6_6,Ini_11_6,Ini_16_6, 
                Ini_2_6,Ini_7_6,Ini_12_6,Ini_13_6,
                Ini_3_6,Ini_8_6,Ini_9_6,Ini_14_6,
                Ini_4_6,Ini_5_6,Ini_10_6,Ini_15_6,
                Ini_1_7,Ini_6_7,Ini_11_7,Ini_16_7,
                Ini_2_7,Ini_7_7,Ini_12_7,Ini_13_7,
                Ini_3_7,Ini_8_7,Ini_9_7,Ini_14_7,
                Ini_4_7,Ini_5_7,Ini_10_7,Ini_15_7,
                clk);
//..............Above module Generate output at 75th rising edge..............................

wire [31:0]Ini_1_8,Ini_2_8,Ini_3_8,Ini_4_8,Ini_5_8,Ini_6_8,Ini_7_8,Ini_8_8;
wire [31:0]Ini_9_8,Ini_10_8,Ini_11_8,Ini_12_8,Ini_13_8,Ini_14_8,Ini_15_8,Ini_16_8;
//Odd Round, Columns as input
Round R7(Ini_1_7,Ini_5_7,Ini_9_7,Ini_13_7, 
                Ini_2_7,Ini_6_7,Ini_10_7,Ini_14_7,
                Ini_3_7,Ini_7_7,Ini_11_7,Ini_15_7,
                Ini_4_7,Ini_8_7,Ini_12_7,Ini_16_7,
                Ini_1_8,Ini_5_8,Ini_9_8,Ini_13_8,
                Ini_2_8,Ini_6_8,Ini_10_8,Ini_14_8,
                Ini_3_8,Ini_7_8,Ini_11_8,Ini_15_8,
                Ini_4_8,Ini_8_8,Ini_12_8,Ini_16_8,
                clk);
//..............Above module Generate output at 87th rising edge..............................

wire [31:0]Ini_1_9,Ini_2_9,Ini_3_9,Ini_4_9,Ini_5_9,Ini_6_9,Ini_7_9,Ini_8_9;
wire [31:0]Ini_9_9,Ini_10_9,Ini_11_9,Ini_12_9,Ini_13_9,Ini_14_9,Ini_15_9,Ini_16_9;                
//Even Round, diagonals as input
Round R8(Ini_1_8,Ini_6_8,Ini_11_8,Ini_16_8, 
                Ini_2_8,Ini_7_8,Ini_12_8,Ini_13_8,
                Ini_3_8,Ini_8_8,Ini_9_8,Ini_14_8,
                Ini_4_8,Ini_5_8,Ini_10_8,Ini_15_8,
                Ini_1_9,Ini_6_9,Ini_11_9,Ini_16_9,
                Ini_2_9,Ini_7_9,Ini_12_9,Ini_13_9,
                Ini_3_9,Ini_8_9,Ini_9_9,Ini_14_9,
                Ini_4_9,Ini_5_9,Ini_10_9,Ini_15_9,
                clk);
//..............Above module Generate output at 99th rising edge..............................
               
wire [31:0]Ini_1_10,Ini_2_10,Ini_3_10,Ini_4_10,Ini_5_10,Ini_6_10,Ini_7_10,Ini_8_10;
wire [31:0]Ini_9_10,Ini_10_10,Ini_11_10,Ini_12_10,Ini_13_10,Ini_14_10,Ini_15_10,Ini_16_10;
//Odd Round, Columns as input
Round R9(Ini_1_9,Ini_5_9,Ini_9_9,Ini_13_9, 
                Ini_2_9,Ini_6_9,Ini_10_9,Ini_14_9,
                Ini_3_9,Ini_7_9,Ini_11_9,Ini_15_9,
                Ini_4_9,Ini_8_9,Ini_12_9,Ini_16_9,
                Ini_1_10,Ini_5_10,Ini_9_10,Ini_13_10,
                Ini_2_10,Ini_6_10,Ini_10_10,Ini_14_10,
                Ini_3_10,Ini_7_10,Ini_11_10,Ini_15_10,
                Ini_4_10,Ini_8_10,Ini_12_10,Ini_16_10,
                clk);
//..............Above module Generate output at 111th rising edge..............................                

wire [31:0]Ini_1_11,Ini_2_11,Ini_3_11,Ini_4_11,Ini_5_11,Ini_6_11,Ini_7_11,Ini_8_11;
wire [31:0]Ini_9_11,Ini_10_11,Ini_11_11,Ini_12_11,Ini_13_11,Ini_14_11,Ini_15_11,Ini_16_11;                
//Even Round, diagonals as input
Round R10(Ini_1_10,Ini_6_10,Ini_11_10,Ini_16_10, 
                 Ini_2_10,Ini_7_10,Ini_12_10,Ini_13_10,
                 Ini_3_10,Ini_8_10,Ini_9_10,Ini_14_10,
                 Ini_4_10,Ini_5_10,Ini_10_10,Ini_15_10,
                 Ini_1_11,Ini_6_11,Ini_11_11,Ini_16_11,
                 Ini_2_11,Ini_7_11,Ini_12_11,Ini_13_11,
                 Ini_3_11,Ini_8_11,Ini_9_11,Ini_14_11,
                 Ini_4_11,Ini_5_11,Ini_10_11,Ini_15_11,
                 clk);
//..............Above module Generate output at 123th rising edge..............................
 
wire [31:0]Ini_1_12,Ini_2_12,Ini_3_12,Ini_4_12,Ini_5_12,Ini_6_12,Ini_7_12,Ini_8_12;
wire [31:0]Ini_9_12,Ini_10_12,Ini_11_12,Ini_12_12,Ini_13_12,Ini_14_12,Ini_15_12,Ini_16_12;
//Odd Round, Columns as input
Round R11(Ini_1_11,Ini_5_11,Ini_9_11,Ini_13_11, 
                 Ini_2_11,Ini_6_11,Ini_10_11,Ini_14_11,
                 Ini_3_11,Ini_7_11,Ini_11_11,Ini_15_11,
                 Ini_4_11,Ini_8_11,Ini_12_11,Ini_16_11,
                 Ini_1_12,Ini_5_12,Ini_9_12,Ini_13_12,
                 Ini_2_12,Ini_6_12,Ini_10_12,Ini_14_12,
                 Ini_3_12,Ini_7_12,Ini_11_12,Ini_15_12,
                 Ini_4_12,Ini_8_12,Ini_12_12,Ini_16_12,
                 clk);
//..............Above module Generate output at 135th rising edge..............................
               
wire [31:0]Ini_1_13,Ini_2_13,Ini_3_13,Ini_4_13,Ini_5_13,Ini_6_13,Ini_7_13,Ini_8_13;
wire [31:0]Ini_9_13,Ini_10_13,Ini_11_13,Ini_12_13,Ini_13_13,Ini_14_13,Ini_15_13,Ini_16_13;                
//Even Round, diagonals as input
Round R12(Ini_1_12,Ini_6_12,Ini_11_12,Ini_16_12, 
                 Ini_2_12,Ini_7_12,Ini_12_12,Ini_13_12,
                 Ini_3_12,Ini_8_12,Ini_9_12,Ini_14_12,
                 Ini_4_12,Ini_5_12,Ini_10_12,Ini_15_12,
                 Ini_1_13,Ini_6_13,Ini_11_13,Ini_16_13,
                 Ini_2_13,Ini_7_13,Ini_12_13,Ini_13_13,
                 Ini_3_13,Ini_8_13,Ini_9_13,Ini_14_13,
                 Ini_4_13,Ini_5_13,Ini_10_13,Ini_15_13,
                 clk);
//..............Above module Generate output at 144th rising edge..............................

wire [31:0]Ini_1_14,Ini_2_14,Ini_3_14,Ini_4_14,Ini_5_14,Ini_6_14,Ini_7_14,Ini_8_14;
wire [31:0]Ini_9_14,Ini_10_14,Ini_11_14,Ini_12_14,Ini_13_14,Ini_14_14,Ini_15_14,Ini_16_14;
//Odd Round, Columns as input
Round R13(Ini_1_13,Ini_5_13,Ini_9_13,Ini_13_13,
                 Ini_2_13,Ini_6_13,Ini_10_13,Ini_14_13,
                 Ini_3_13,Ini_7_13,Ini_11_13,Ini_15_13,
                 Ini_4_13,Ini_8_13,Ini_12_13,Ini_16_13,
                 Ini_1_14,Ini_5_14,Ini_9_14,Ini_13_14,
                 Ini_2_14,Ini_6_14,Ini_10_14,Ini_14_14,
                 Ini_3_14,Ini_7_14,Ini_11_14,Ini_15_14,
                 Ini_4_14,Ini_8_14,Ini_12_14,Ini_16_14,
                 clk);
//..............Above module Generate output at 159th rising edge..............................
                
wire [31:0]Ini_1_15,Ini_2_15,Ini_3_15,Ini_4_15,Ini_5_15,Ini_6_15,Ini_7_15,Ini_8_15;
wire [31:0]Ini_9_15,Ini_10_15,Ini_11_15,Ini_12_15,Ini_13_15,Ini_14_15,Ini_15_15,Ini_16_15;   
//Even Round, diagonals as input
Round R14(Ini_1_14,Ini_6_14,Ini_11_14,Ini_16_14,
                 Ini_2_14,Ini_7_14,Ini_12_14,Ini_13_14,
                 Ini_3_14,Ini_8_14,Ini_9_14,Ini_14_14,
                 Ini_4_14,Ini_5_14,Ini_10_14,Ini_15_14,
                 Ini_1_15,Ini_6_15,Ini_11_15,Ini_16_15,
                 Ini_2_15,Ini_7_15,Ini_12_15,Ini_13_15,
                 Ini_3_15,Ini_8_15,Ini_9_15,Ini_14_15,
                 Ini_4_15,Ini_5_15,Ini_10_15,Ini_15_15,
                 clk);
//..............Above module Generate output at 171th rising edge..............................
                                
wire [31:0]Ini_1_16,Ini_2_16,Ini_3_16,Ini_4_16,Ini_5_16,Ini_6_16,Ini_7_16,Ini_8_16;
wire [31:0]Ini_9_16,Ini_10_16,Ini_11_16,Ini_12_16,Ini_13_16,Ini_14_16,Ini_15_16,Ini_16_16;
//Odd Round, Columns as input
Round R15(Ini_1_15,Ini_5_15,Ini_9_15,Ini_13_15, 
                 Ini_2_15,Ini_6_15,Ini_10_15,Ini_14_15,
                 Ini_3_15,Ini_7_15,Ini_11_15,Ini_15_15,
                 Ini_4_15,Ini_8_15,Ini_12_15,Ini_16_15,
                 Ini_1_16,Ini_5_16,Ini_9_16,Ini_13_16,
                 Ini_2_16,Ini_6_16,Ini_10_16,Ini_14_16,
                 Ini_3_16,Ini_7_16,Ini_11_16,Ini_15_16,
                 Ini_4_16,Ini_8_16,Ini_12_16,Ini_16_16,
                 clk);
//..............Above module Generate output at 183th rising edge..............................

wire [31:0]Ini_1_17,Ini_2_17,Ini_3_17,Ini_4_17,Ini_5_17,Ini_6_17,Ini_7_17,Ini_8_17;
wire [31:0]Ini_9_17,Ini_10_17,Ini_11_17,Ini_12_17,Ini_13_17,Ini_14_17,Ini_15_17,Ini_16_17;                
//Even Round, diagonals as input
Round R16(Ini_1_16,Ini_6_16,Ini_11_16,Ini_16_16, 
                 Ini_2_16,Ini_7_16,Ini_12_16,Ini_13_16,
                 Ini_3_16,Ini_8_16,Ini_9_16,Ini_14_16,
                 Ini_4_16,Ini_5_16,Ini_10_16,Ini_15_16,
                 Ini_1_17,Ini_6_17,Ini_11_17,Ini_16_17,
                 Ini_2_17,Ini_7_17,Ini_12_17,Ini_13_17,
                 Ini_3_17,Ini_8_17,Ini_9_17,Ini_14_17,
                 Ini_4_17,Ini_5_17,Ini_10_17,Ini_15_17,
                 clk);
//..............Above module Generate output at 195th rising edge..............................

wire [31:0]Ini_1_18,Ini_2_18,Ini_3_18,Ini_4_18,Ini_5_18,Ini_6_18,Ini_7_18,Ini_8_18;
wire [31:0]Ini_9_18,Ini_10_18,Ini_11_18,Ini_12_18,Ini_13_18,Ini_14_18,Ini_15_18,Ini_16_18;
//Odd Round, Columns as input
Round R17(Ini_1_17,Ini_5_17,Ini_9_17,Ini_13_17, 
                 Ini_2_17,Ini_6_17,Ini_10_17,Ini_14_17,
                 Ini_3_17,Ini_7_17,Ini_11_17,Ini_15_17,
                 Ini_4_17,Ini_8_17,Ini_12_17,Ini_16_17,
                 Ini_1_18,Ini_5_18,Ini_9_18,Ini_13_18,
                 Ini_2_18,Ini_6_18,Ini_10_18,Ini_14_18,
                 Ini_3_18,Ini_7_18,Ini_11_18,Ini_15_18,
                 Ini_4_18,Ini_8_18,Ini_12_18,Ini_16_18,
                 clk);
//..............Above module Generate output at 207th rising edge..............................

wire [31:0]Ini_1_19,Ini_2_19,Ini_3_19,Ini_4_19,Ini_5_19,Ini_6_19,Ini_7_19,Ini_8_19;
wire [31:0]Ini_9_19,Ini_10_19,Ini_11_19,Ini_12_19,Ini_13_19,Ini_14_19,Ini_15_19,Ini_16_19;                
//Even Round, diagonals as input
Round R18(Ini_1_18,Ini_6_18,Ini_11_18,Ini_16_18, 
                 Ini_2_18,Ini_7_18,Ini_12_18,Ini_13_18,
                 Ini_3_18,Ini_8_18,Ini_9_18,Ini_14_18,
                 Ini_4_18,Ini_5_18,Ini_10_18,Ini_15_18,
                 Ini_1_19,Ini_6_19,Ini_11_19,Ini_16_19,
                 Ini_2_19,Ini_7_19,Ini_12_19,Ini_13_19,
                 Ini_3_19,Ini_8_19,Ini_9_19,Ini_14_19,
                 Ini_4_19,Ini_5_19,Ini_10_19,Ini_15_19,
                 clk);
//..............Above module Generate output at 219th rising edge..............................
               
wire [31:0]Ini_1_20,Ini_2_20,Ini_3_20,Ini_4_20,Ini_5_20,Ini_6_20,Ini_7_20,Ini_8_20;
wire [31:0]Ini_9_20,Ini_10_20,Ini_11_20,Ini_12_20,Ini_13_20,Ini_14_20,Ini_15_20,Ini_16_20;
//Odd Round, Columns as input
Round R19(Ini_1_19,Ini_5_19,Ini_9_19,Ini_13_19, 
                 Ini_2_19,Ini_6_19,Ini_10_19,Ini_14_19,
                 Ini_3_19,Ini_7_19,Ini_11_19,Ini_15_19,
                 Ini_4_19,Ini_8_19,Ini_12_19,Ini_16_19,
                 Ini_1_20,Ini_5_20,Ini_9_20,Ini_13_20,
                 Ini_2_20,Ini_6_20,Ini_10_20,Ini_14_20,
                 Ini_3_20,Ini_7_20,Ini_11_20,Ini_15_20,
                 Ini_4_20,Ini_8_20,Ini_12_20,Ini_16_20,
                 clk);
//..............Above module Generate output at 231th rising edge..............................

wire [31:0]Ini_1_21,Ini_2_21,Ini_3_21,Ini_4_21,Ini_5_21,Ini_6_21,Ini_7_21,Ini_8_21;
wire [31:0]Ini_9_21,Ini_10_21,Ini_11_21,Ini_12_21,Ini_13_21,Ini_14_21,Ini_15_21,Ini_16_21;                
//Even Round, diagonals as input
Round R20(Ini_1_20,Ini_6_20,Ini_11_20,Ini_16_20, 
                 Ini_2_20,Ini_7_20,Ini_12_20,Ini_13_20,
                 Ini_3_20,Ini_8_20,Ini_9_20,Ini_14_20,
                 Ini_4_20,Ini_5_20,Ini_10_20,Ini_15_20,
                 Ini_1_21,Ini_6_21,Ini_11_21,Ini_16_21,
                 Ini_2_21,Ini_7_21,Ini_12_21,Ini_13_21,
                 Ini_3_21,Ini_8_21,Ini_9_21,Ini_14_21,
                 Ini_4_21,Ini_5_21,Ini_10_21,Ini_15_21,
                 clk);
//..............Above module Generate output at 243th rising edge..............................

wire [31:0]Ini_1_22,Ini_2_22,Ini_3_22,Ini_4_22,Ini_5_22,Ini_6_22,Ini_7_22,Ini_8_22;
wire [31:0]Ini_9_22,Ini_10_22,Ini_11_22,Ini_12_22,Ini_13_22,Ini_14_22,Ini_15_22,Ini_16_22; 
Add_mod_32 A1(Ini_1_21,Ini_1_1,clk,Ini_1_22); 
Add_mod_32 A2(Ini_2_21,Ini_2_1,clk,Ini_2_22);
Add_mod_32 A3(Ini_3_21,Ini_3_1,clk,Ini_3_22);
Add_mod_32 A4(Ini_4_21,Ini_4_1,clk,Ini_4_22);
Add_mod_32 A5(Ini_5_21,Ini_5_1,clk,Ini_5_22);
Add_mod_32 A6(Ini_6_21,Ini_6_1,clk,Ini_6_22);
Add_mod_32 A7(Ini_7_21,Ini_7_1,clk,Ini_7_22);
Add_mod_32 A8(Ini_8_21,Ini_8_1,clk,Ini_8_22);
Add_mod_32 A9(Ini_9_21,Ini_9_1,clk,Ini_9_22);
Add_mod_32 A10(Ini_10_21,Ini_10_1,clk,Ini_10_22);
Add_mod_32 A11(Ini_11_21,Ini_11_1,clk,Ini_11_22);
Add_mod_32 A12(Ini_12_21,Ini_12_1,clk,Ini_12_22);
Add_mod_32 A13(Ini_13_21,Ini_13_1,clk,Ini_13_22);
Add_mod_32 A14(Ini_14_21,Ini_14_1,clk,Ini_14_22);
Add_mod_32 A15(Ini_15_21,Ini_15_1,clk,Ini_15_22);
Add_mod_32 A16(Ini_16_21,Ini_16_1,clk,Ini_16_22);
//..............Above module Generate output at 244th rising edge..............................
               
always @(posedge clk)begin
    stream = {Ini_1_22,Ini_2_22,Ini_3_22,Ini_4_22,Ini_5_22,Ini_6_22,Ini_7_22,Ini_8_22,
              Ini_9_22,Ini_10_22,Ini_11_22,Ini_12_22,Ini_13_22,Ini_14_22,Ini_15_22,Ini_16_22};  
end

integer i=0;
always @(posedge clk) begin 
    if(i==243)begin
        Done = 1'b1;
        i =0;
    end
    else i = i+1;
end
endmodule
