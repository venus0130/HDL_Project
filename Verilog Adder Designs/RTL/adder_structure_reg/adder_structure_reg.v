// 1-bit D Flip-Flop
module D_FF(q, d, clk);
    output reg q;
    input d, clk;
    always @(posedge clk)
        q <= d;
endmodule

// 結構式加法器 + 暫存器
module adder_structure_reg(s, co, a, b, ci, clk);
    parameter width = 32;
    output [width-1:0] s;
    output co;
    input [width-1:0] a, b;
    input ci, clk;

    wire [width-1:0] sum_temp;
    wire carry_temp;

    // 先用組合邏輯計算
    adder_structure u_adder(.s(sum_temp), .co(carry_temp), .a(a), .b(b), .ci(ci));

    // 用 DFF 把輸出鎖存
    genvar i;
    generate
        for(i = 0; i < width; i = i + 1) begin : REG
            D_FF reg_s(.q(s[i]), .d(sum_temp[i]), .clk(clk));
        end
    endgenerate

    D_FF reg_co(.q(co), .d(carry_temp), .clk(clk));
endmodule
