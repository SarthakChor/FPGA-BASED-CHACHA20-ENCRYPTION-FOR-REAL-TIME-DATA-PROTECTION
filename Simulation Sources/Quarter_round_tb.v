`timescale 1ns / 1ps

module Quarter_round_tb;
    reg [31:0] A_in, B_in, C_in, D_in;
    reg clk;
    wire [31:0] A_out, B_out, C_out, D_out;

    // Instantiate the Unit Under Test (UUT)
    Quarter_round dut (
        .A_out(A_out),
        .B_out(B_out),
        .C_out(C_out),
        .D_out(D_out),
        .A_in(A_in),
        .B_in(B_in),
        .C_in(C_in),
        .D_in(D_in),
        .clk(clk)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Initialize Inputs
        clk = 0;
        //A_in = 32'h00000000; B_in = 32'h00000000;
        //C_in = 32'h00000000; D_in = 32'h00000000;

        // Apply test cases
        A_in = 32'h12345678; B_in = 32'h87654321; C_in = 32'habcdef01; D_in = 32'h01010101;
        //#10 A_in = 32'hFFFFFFFF; B_in = 32'h00000000; C_in = 32'hAAAA5555; D_in = 32'h5555AAAA;
        //#10 A_in = 32'h13579BDF; B_in = 32'h2468ACE0; C_in = 32'hDEADBEEF; D_in = 32'hCAFEBABE;
        //#10 A_in = 32'hA5A5A5A5; B_in = 32'h5A5A5A5A; C_in = 32'hFFFFFFFF; D_in = 32'h00000000;
        //#10 A_in = 32'h01020304; B_in = 32'h05060708; C_in = 32'h090A0B0C; D_in = 32'h0D0E0F10;

         // Stop the simulation
         // Stop the simulation
    end

    // Monitor values
    initial begin
        $monitor("Time = %0t | A_out = %h | B_out = %h | C_out = %h | D_out = %h", $time, A_out, B_out, C_out, D_out);
    end

endmodule
