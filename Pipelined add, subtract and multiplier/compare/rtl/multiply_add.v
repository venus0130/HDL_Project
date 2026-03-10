module multiply_add (input [7:0] a, b, c, output [15:0] d);
assign d=a*c+b*c; // two 8x8 multipliers ; one 16-bit adder
endmodule

