//===========================================================
// 3) Non-pipelined Add/Sub - Multiply
// d = (s ? a+b : a-b) * c
//===========================================================
module hw2_nonpipe (
    input  [7:0]  a,
    input  [7:0]  b,
    input  [7:0]  c,
    input         s,        // 1: a+b；0: a-b
    output [15:0] d
);
    // 可合成的純組合寫法（照說明允許用 ?: 或 always @(*)）
    wire [7:0] sum = s ? (a + b) : (a - b);
    assign d = sum * c;     // 8x8 -> 16-bit
endmodule
