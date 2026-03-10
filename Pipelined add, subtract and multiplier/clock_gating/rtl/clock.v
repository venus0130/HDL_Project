// 每階分開：Stage1(加/減+gclk)、Stage2(乘法+輸出)
module hw2_clock_gating(
  input clk, input reset,
  input [7:0] a,b,c, input s,
  output [15:0] d
);
  wire [7:0] sum1_q, c1_q;
  stage1_addsub_cg u_s1(.clk(clk),.reset(reset),.a(a),.b(b),.c(c),.s(s),
                        .sum_q(sum1_q),.c_q(c1_q));
  stage2_mul_out   u_s2(.clk(clk),.reset(reset),.c(c),
                        .sum_q(sum1_q),.c_q(c1_q),.d(d));
endmodule

// Stage1：加/減 + gclk（Method 2）
module stage1_addsub_cg(
  input clk, input reset,
  input [7:0] a,b,c, input s,
  output reg [7:0] sum_q, output reg [7:0] c_q
);
  wire [7:0] sum_d = s ? (a+b) : (a-b);
  wire gclk = clk & (c!=8'd0);
  always @(posedge gclk or posedge reset)
    if (reset) begin sum_q<=0; c_q<=0; end
    else begin sum_q<=sum_d; c_q<=c; end
endmodule

// Stage2：乘法 + 輸出（原 clk），c==0 的下一拍輸出 0
module stage2_mul_out(
  input clk, input reset,
  input [7:0] sum_q, input [7:0] c_q, input [7:0] c,
  output reg [15:0] d
);
  reg cz;
  always @(posedge clk or posedge reset)
    if (reset) begin cz<=0; d<=0; end
    else begin
      cz <= (c==0);
      d  <= cz ? 16'd0 : (sum_q * c_q);
    end
endmodule
