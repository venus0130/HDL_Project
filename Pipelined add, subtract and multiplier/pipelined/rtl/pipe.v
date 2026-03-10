//===========================================================
// 6) Two-stage Pipelined Design（依原程式碼行為不變）
// Stage1: conditional add/sub
// Stage2: multiply
// 非同步 reset（active-high）
//===========================================================

module hw2_pipe (
    input         clk,
    input         reset,    // 非同步 reset，高有效
    input  [7:0]  a,
    input  [7:0]  b,
    input  [7:0]  c,
    input         s,        // 1: a+b；0: a-b
    output [15:0] d
);
    // 分階訊號
    wire [7:0]  sum_s1;     // Stage1 輸出（加/減結果）
    wire [7:0]  c_s1;       // Stage1 對齊後的 c
    wire [15:0] d_s2;       // Stage2 輸出

    // Stage1：加/減 + 該級暫存器
    stage1_addsub u_s1 (
        .clk   (clk),
        .reset (reset),
        .a     (a),
        .b     (b),
        .c     (c),
        .s     (s),
        .sum_q (sum_s1),
        .c_q   (c_s1)
    );

    // Stage2：乘法 + 輸出暫存器
    stage2_mul u_s2 (
        .clk   (clk),
        .reset (reset),
        .sum_d (sum_s1),
        .c_d   (c_s1),
        .d_q   (d_s2)
    );

    assign d = d_s2;
endmodule

// ----------------------------------------------------------
// Stage1：加/減邏輯 + 階間暫存器（非同步 reset，高有效）
// ----------------------------------------------------------
module stage1_addsub (
    input         clk,
    input         reset,
    input  [7:0]  a,
    input  [7:0]  b,
    input  [7:0]  c,
    input         s,
    output reg [7:0] sum_q,
    output reg [7:0] c_q
);
    wire [7:0] sum_d = s ? (a + b) : (a - b);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            sum_q <= 8'd0;
            c_q   <= 8'd0;
        end else begin
            sum_q <= sum_d;
            c_q   <= c;
        end
    end
endmodule

// ----------------------------------------------------------
// Stage2：乘法器 + 輸出暫存器（非同步 reset，高有效）
// ----------------------------------------------------------
module stage2_mul (
    input         clk,
    input         reset,
    input  [7:0]  sum_d,
    input  [7:0]  c_d,
    output reg [15:0] d_q
);
    wire [15:0] mult = sum_d * c_d; // 8x8 -> 16-bit

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            d_q <= 16'd0;
        end else begin
            d_q <= mult;
        end
    end
endmodule
