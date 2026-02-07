`timescale 1ns/100ps

module half_adder_fault2_tb;
    reg A, B;
    wire Sum, Carry;

    half_adder uut (
        .A(A),
        .B(B),
        .Sum(Sum),
        .Carry(Carry)
    );

    initial begin
        $display("A,B,Sum,Carry,Label");
        A=0; B=0; #10; $display("%0d,%0d,%0d,%0d,0",A,B,Sum,Carry);
        A=0; B=1; #10; $display("%0d,%0d,%0d,%0d,0",A,B,Sum,Carry);
        A=1; B=0; #10; $display("%0d,%0d,%0d,%0d,0",A,B,Sum,Carry);
        A=1; B=1; #10; $display("%0d,%0d,%0d,%0d,0",A,B,Sum,Carry);
        $finish;
    end
endmodule
