module add_sub_2 (input [7:0] a, b, input s, output [15:0] d);assign d = s ? a+b : a-b; // one adder, one subtractor, one 2-to-1 multiplexer
endmodule