module adder_dataflow(s, co, a, b, ci);
    parameter width = 32;
    output [width-1:0] s;
    output co;
    // output ovf; 
    input signed [width-1:0] a, b;
    input signed ci;

    assign {co, s} = a + b + ci;
endmodule
