`timescale 1ns / 1ps

module Round_tb;
    // Inputs
    reg clk;
    reg [31:0] A1, B1, C1, D1;
    reg [31:0] A2, B2, C2, D2;
    reg [31:0] A3, B3, C3, D3;
    reg [31:0] A4, B4, C4, D4;
    
    // Outputs
    wire [31:0] A1_out, B1_out, C1_out, D1_out;
    wire [31:0] A2_out, B2_out, C2_out, D2_out;
    wire [31:0] A3_out, B3_out, C3_out, D3_out;
    wire [31:0] A4_out, B4_out, C4_out, D4_out;
    
    // Instantiate the ChaCha_round module
    Round uut (
        .A1(A1), .B1(B1), .C1(C1), .D1(D1),
        .A2(A2), .B2(B2), .C2(C2), .D2(D2),
        .A3(A3), .B3(B3), .C3(C3), .D3(D3),
        .A4(A4), .B4(B4), .C4(C4), .D4(D4),
        .A1_out(A1_out), .B1_out(B1_out), .C1_out(C1_out), .D1_out(D1_out),
        .A2_out(A2_out), .B2_out(B2_out), .C2_out(C2_out), .D2_out(D2_out),
        .A3_out(A3_out), .B3_out(B3_out), .C3_out(C3_out), .D3_out(D3_out),
        .A4_out(A4_out), .B4_out(B4_out), .C4_out(C4_out), .D4_out(D4_out),
        .clk(clk)
    );
    
    // Clock generation
    always #5 clk = ~clk; // Toggle clock every 5 ns
    
    // Test sequence
    initial begin
        // Initialize inputs
        clk = 0;
        A1 = 32'h11111111; B1 = 32'h22222222; C1 = 32'h33333333; D1 = 32'h44444444;
        A2 = 32'h55555555; B2 = 32'h66666666; C2 = 32'h77777777; D2 = 32'h88888888;
        A3 = 32'h99999999; B3 = 32'haaaaaaaa; C3 = 32'hbbbbbbbb; D3 = 32'hcccccccc;
        A4 = 32'hdddddddd; B4 = 32'heeeeeeee; C4 = 32'hffffffff; D4 = 32'h00000000;
        
        // Display results
        $display("A1 = %h, B1 = %h, C1 = %h, D1 = %h", A1, B1, C1, D1);
        $display("A2 = %h, B2 = %h, C2 = %h, D2 = %h", A2, B2, C2, D2);
        $display("A3 = %h, B3 = %h, C3 = %h, D3 = %h", A3, B3, C3, D3);
        $display("A4 = %h, B4 = %h, C4 = %h, D4 = %h", A4, B4, C4, D4);
        
        // Finish simulation
        #200 
        $display("ChaCha Round Completed");
        $display("A1_out = %h, B1_out = %h, C1_out = %h, D1_out = %h", A1_out, B1_out, C1_out, D1_out);
        $display("A2_out = %h, B2_out = %h, C2_out = %h, D2_out = %h", A2_out, B2_out, C2_out, D2_out);
        $display("A3_out = %h, B3_out = %h, C3_out = %h, D3_out = %h", A3_out, B3_out, C3_out, D3_out);
        $display("A4_out = %h, B4_out = %h, C4_out = %h, D4_out = %h", A4_out, B4_out, C4_out, D4_out);
        $finish;
    end
endmodule
