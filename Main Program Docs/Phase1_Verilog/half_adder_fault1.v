module half_adder_fault1 (
    input A,
    input B,
    output Sum,
    output Carry
);
    assign Sum   = 1'b0;   // FAULT: stuck at 0
    assign Carry = A & B;
endmodule
