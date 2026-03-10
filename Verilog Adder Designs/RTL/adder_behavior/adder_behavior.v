module adder_behavior(s, co, a, b, ci);
    parameter width = 32;
    output reg [width-1:0] s;
    output reg co;
    input signed [width-1:0] a, b;
    // output reg ovf;
    input signed ci;

    always @(*) begin

        {co, s} = a + b + ci;

    end
endmodule
