`timescale 1ns/1ps
module post_syn_testbench;

  reg  [7:0]  a, b, c;
  reg         s;
  wire [15:0] d;
  reg  [15:0] answer;

  integer i, errors;

  hw2_nonpipe nonpipe (
    .a(a), .b(b), .c(c), .s(s), .d(d)
  );


initial begin
  $dumpvars();
  $dumpfile("/MasterClass/M143010071_HDL/HW2/non_pipelined/post_sim/nonpipelined.vcd");
  $sdf_annotate("/MasterClass/M143010071_HDL/HW2/non_pipelined/gate_level/Delay/clock_gating_syn.sdf", nonpipe );
end

  initial begin
    errors = 0;
    $display("==== Non-pipelined TB start ====");

    for (i = 0; i < 200; i = i + 1) begin
      a = $random;
      b = $random;
      s = $random & 1'b1;

      if (i < 100) begin
        c = 8'd0;
      end else begin
        c = $random;
        while (c == 8'd0) c = $random;
      end

      // 等待組合安定
      #1;
      begin : calc
        reg[7:0] sum;
        sum  = s ? (a + b) : (a - b);
        answer = sum * c;
      end

      if (d !== answer) begin
        errors = errors + 1;
        $display("error , test%0d : a=%0d b=%0d c=%0d s=%0d d=%0d answer=%0d ",
                 i, a, b, c, s, d, answer);
      end else begin
        $display("correct , test=%0d : a=%0d b=%0d c=%0d s=%0d d=%0d answer=%0d",
                 i, a, b, c, s, d, answer);
      end
    end

    $display("Non-pipelined TB done. errors = %0d ", errors);
    $finish;
  end

endmodule
