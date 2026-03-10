module multiply_add_common_factor (input [7:0] a, b, c, output [15:0] d);
assign d=(a+b)*c; // one 8-bit adder; one 8x8 multiplier;
endmodule