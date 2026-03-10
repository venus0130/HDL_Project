`timescale 1ns/10ps
`define CYCLE 50.0
`define DATA_NUM 10

module testbench();

////////////////////////////宣告////////////////////////////

  reg CLK = 0;
  reg RST = 0;
  integer i;
  reg signed [31:0] input_a, input_b;
  reg signed [32:0] answer;          


  wire [31:0] s_struct, s_dataf, s_behav;
  wire        co_struct, co_dataf, co_behav;

  wire signed [32:0] y_struct_se  = { co_struct, s_struct};
  wire signed [32:0] y_dataf_se   = { co_dataf, s_dataf };
  wire signed [32:0] y_behav_se   = { co_behav, s_behav };

  wire [31:0] s_struct_r, s_dataf_r, s_behav_r;
  wire        co_struct_r, co_dataf_r, co_behav_r;

  wire signed [32:0] y_struct_r_se = {co_struct_r, s_struct_r};
  wire signed [32:0] y_dataf_r_se  = {co_dataf_r, s_dataf_r };
  wire signed [32:0] y_behav_r_se  = {co_behav_r, s_behav_r };

////////////////////////////呼叫////////////////////////////

  adder_structure u_struct (
    .s(s_struct), .co(co_struct),
    .a(input_a), .b(input_b), .ci(1'b0)
  );

  adder_dataflow  u_dataf (
    .s(s_dataf), .co(co_dataf),
    .a(input_a), .b(input_b), .ci(1'b0)
  );

  adder_behavior  u_behav (    
    .s(s_behav), .co(co_behav),       
    .a(input_a), .b(input_b), .ci(1'b0)
  );

  adder_structure_reg u_struct_r (
    .s(s_struct_r), .co(co_struct_r),
    .a(input_a), .b(input_b), .ci(1'b0), .clk(CLK)
  );

  adder_dataflow_reg  u_dataf_r (     
    .s(s_dataf_r), .co(co_dataf_r),
    .a(input_a), .b(input_b), .ci(1'b0), .clk(CLK)
  );

  adder_behavior_reg  u_behav_r (     
    .s(s_behav_r), .co(co_behav_r),
    .a(input_a), .b(input_b), .ci(1'b0), .clk(CLK)
  );

/////////////////Post_sim 使用，Pre_sim 請註解/////////////

initial begin
  $sdf_annotate("/MasterClass/M143010071_HDL/HW1/gate_level/adder_structure/Delay/dc_out_file/adder_structure.sdf", u_struct      );
  $sdf_annotate("/MasterClass/M143010071_HDL/HW1/gate_level/adder_structure_reg/Delay/dc_out_file/adder_structure_reg.sdf", u_struct_r);
  $sdf_annotate("/MasterClass/M143010071_HDL/HW1/gate_level/adder_dataflow/Delay/dc_out_file/adder_dataflow.sdf", u_dataf);
  $sdf_annotate("/MasterClass/M143010071_HDL/HW1/gate_level/adder_dataflow_reg/Delay/dc_out_file/adder_dataflow_reg.sdf", u_dataf_r );
  $sdf_annotate("/MasterClass/M143010071_HDL/HW1/gate_level/adder_behavior/Delay/dc_out_file/adder_behavior.sdf", u_behav );
  $sdf_annotate("/MasterClass/M143010071_HDL/HW1/gate_level/adder_behavior_reg/Delay/dc_out_file/adder_behavior_reg.sdf", u_behav_r);
end


/////////////////////////設定clock訊號//////////////////////

always begin #(`CYCLE/2.0) CLK = ~CLK; end

initial begin


  CLK = 0;
  RST = 1;
  #(`CYCLE*2.0);
  RST = 0;
  for (i = 0; i < `DATA_NUM; i = i + 1) begin // 開始跑測資
      
    input_a = $random % 2**31;     
    input_b = $random % 2**31;

    answer = $signed(input_a) + $signed(input_b);
    #(`CYCLE);   
        

    $display("---- Test %0d ----", i+1);

    begin

      if (answer != y_struct_se || answer != y_dataf_se ||         // if have error
          answer != y_behav_se || answer != y_struct_r_se || 
          answer != y_dataf_r_se || answer != y_behav_r_se ) begin
            //$display("a=  #%b\n", input_a);
            //$display("b=  #%b\n", input_b);

            $display("a=  #%d\n", input_a);
            $display("b=  #%d\n", input_b);
            $display("answer =  #%d\n", answer);   
      
            $display("structure = #%d\n", y_struct_se);
            $display("dataflow = #%d\n", y_dataf_se);
            $display("behavior = #%d\n", y_behav_se);
            $display("structure_reg = #%d\n", y_struct_r_se);
            $display("dataflow_reg= #%d\n", y_dataf_r_se);
            $display("behavior_reg = #%d\n", y_behav_r_se);

            //$display("Output error at test #%d\n", i+1);
      end

      else begin
        $display("All testdata correct!");
      end

    end

    //$display("\n");

  //@(negedge CLK);
  end

$finish;

end  

endmodule
