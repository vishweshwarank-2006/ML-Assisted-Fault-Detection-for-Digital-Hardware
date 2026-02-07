module half_adder_fault3 (
    input A,
    input B,
    output Sum,
    output Carry
);
assign Sum = A ^ B;
assign Carry = 1'b0;

endmodule
