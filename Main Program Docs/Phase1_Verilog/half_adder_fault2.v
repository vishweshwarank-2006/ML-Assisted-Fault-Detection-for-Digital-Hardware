module half_adder_fault2 (
    input A,
    input B,
    output Sum,
    output Carry
);
assign Sum = 1'b1;
assign Carry = A & B;

endmodule
