module half_adder_fault4 (
    input A,
    input B,
    output Sum,
    output Carry
);
assign Sum = A ^ B;
assign Carry = 1'b1;

endmodule
