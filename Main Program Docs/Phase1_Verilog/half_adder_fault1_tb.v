`timescale 1ns / 100ps

module half_adder_fault1_tb;

    // Inputs
    reg A;
    reg B;

    // Outputs
    wire Sum;
    wire Carry;

    // Instantiate the Unit Under Test (UUT)
    half_adder_fault1 uut (
        .A(A), 
        .B(B), 
        .Sum(Sum), 
        .Carry(Carry)
    );

    initial begin
        // Display header for the simulation output
        $display("Time\t A\t B\t | Sum\t Carry");
        $display("---------------------------------------");

        // Test Case 1: 0 + 0
        A = 0; B = 0;
        #10;
        $display("%0t\t %b\t %b\t | %b\t %b", $time, A, B, Sum, Carry);

        // Test Case 2: 0 + 1 (Sum should be 1)
        A = 0; B = 1;
        #10;
        $display("%0t\t %b\t %b\t | %b\t %b (FAULT EXPECTED)", $time, A, B, Sum, Carry);

        // Test Case 3: 1 + 0 (Sum should be 1)
        A = 1; B = 0;
        #10;
        $display("%0t\t %b\t %b\t | %b\t %b (FAULT EXPECTED)", $time, A, B, Sum, Carry);

        // Test Case 4: 1 + 1 (Sum should be 0, Carry should be 1)
        A = 1; B = 1;
        #10;
        $display("%0t\t %b\t %b\t | %b\t %b", $time, A, B, Sum, Carry);

        #10;
        $finish;
    end
      
endmodule