module adder_dataflow_reg(s, co, a, b, ci, clk);
    parameter width = 32;
    output reg [width-1:0] s;
    output reg co;
    input signed [width-1:0] a, b;
    input signed ci, clk;

    wire [width:0] sum_temp;

    assign sum_temp = a + b + ci;

    // 用暫存器鎖存加法結果
    always @(posedge clk) begin
        s  <= sum_temp[width-1:0];
        co <= sum_temp[width];
    end
endmodule
