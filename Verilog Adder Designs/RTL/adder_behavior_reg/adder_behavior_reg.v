module adder_behavior_reg(s, co, a, b, ci, clk);
    parameter width = 32;
    output reg [width-1:0] s;
    output reg co;
    input signed [width-1:0] a, b;
    input signed ci, clk;

    // 用 always + posedge clk 實現「有暫存器」的加法器
    always @(posedge clk) begin
        {co, s} <= a + b + ci;
    end
endmodule
