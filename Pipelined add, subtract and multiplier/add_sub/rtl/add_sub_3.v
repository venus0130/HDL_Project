module add_sub_3 (input [7:0] a, b, input s, output reg [15:0] d);
always @ (a or b or s) // one adder, one subtractor, one 2-to-1 multiplexer
if (s == 1) d = a+b; 
else d=a-b;
endmodule