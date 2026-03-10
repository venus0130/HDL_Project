module add_sub_1 (input [7:0] a, b, input s, output [15:0] d);
wire [7:0] tmp;
assign tmp = s ? b : -b; // one 2-to-1 multiplexer for possible negation of b
assign d = a + tmp; // an adder
endmodule
