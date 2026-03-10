`timescale 1ns/1ps
module post_syn_testbench;

  // clock & reset
  reg clk;
  reg reset;

  // DUT I/O
  reg  [7:0]  a, b, c;
  reg         s;
  wire [15:0] d;

  // TB I/O
  reg [7:0] a_n, b_n, c_n;
  reg       s_n;
  reg [7:0] sum8;
  reg [15:0] answer_n;

  // verify
  integer i, cyc, errors;
  reg [15:0] answer_mem [0:201];  // 兩級管線 → 需要存放 (索引+2) 的期望值

  // 例化（不用 dut 當名稱）
  hw2_pipe pipe (
    .clk(clk), .reset(reset),
    .a(a), .b(b), .c(c), .s(s),
    .d(d)
  );

/////////////////Post_sim 使用，Pre_sim 請註解/////////////

initial begin
  $dumpvars();
  $dumpfile("/MasterClass/M143010071_HDL/HW2/pipelined/post_sim/pipelined.vcd");
  $sdf_annotate("/MasterClass/M143010071_HDL/HW2/pipelined/gate_level/Delay/clock_gating_syn.sdf", pipe );
end

 //clockgating pipe ( .clk(clk), .reset(reset), .a(a), .b(b), .c(c), .s(s), .d(d));


  // clock
  initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;  // 100MHz
  end

  // main
  initial begin
    errors = 0;
    cyc    = 0;
    a = 0; b = 0; c = 0; s = 0;

    // 非同步 reset（高有效）
    reset = 1'b1;
    repeat (3) @(posedge clk);
    reset = 1'b0;

    // 200 筆：前 100 筆 c=0；後 100 筆 c!=0
    for (i = 0; i < 200; i = i + 1) begin

      // 產生下一筆輸入
      a_n = $random;
      b_n = $random;
      s_n = $random & 1'b1;

      if (i < 100) begin
        c_n = 8'd0;
      end else begin
        c_n = $random;
        while (c_n == 8'd0) c_n = $random;
      end

      // 在 posedge 取樣前，於 negedge 穩定輸入
      @(negedge clk);
      a <= a_n; b <= b_n; c <= c_n; s <= s_n;

      // 在該次取樣後，計算答案並放到 +2 拍的位置
      @(posedge clk);
      sum8     = s_n ? (a_n + b_n) : (a_n - b_n);
      answer_n = sum8 * c_n;
      answer_mem[cyc + 2] = answer_n;

      // 從第 2 拍開始進行比對（兩級管線）
      if (cyc >= 2) begin
        if (d !== answer_mem[cyc]) begin
          errors = errors + 1;
          $display("error , test=%0d s=%0d a=%0d b=%0d c=%0d d=%0d answer=%0d",
                   i-1, s, a, b, c, d, answer_mem[cyc]);
        end else begin
          $display("correct , test=%0d  a=%0d b=%0d c=%0d s=%0d d=%0d answer=%0d",
                   i-1, a, b, c, s, d ,answer_mem[cyc] );
        end
      end
      cyc = cyc + 1;
    end

    // flush 兩拍，把最後兩筆輸出比對完
    repeat (2) begin
      @(posedge clk);
      if (d !== answer_mem[cyc]) begin
        errors = errors + 1;
        $display("error , flush cyc=%0d d=%0d answer=%0d",
                 cyc-1, d, answer_mem[cyc]);
      end else begin
        $display("correct , flush cyc=%0d | d=%0d", cyc-1, d);
      end
      cyc = cyc + 1;
    end

    $display("Pipelined TB done. errors = %0d", errors);
    $finish;
  end

endmodule
