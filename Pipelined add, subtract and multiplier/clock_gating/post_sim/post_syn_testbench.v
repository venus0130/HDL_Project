`timescale 1ns/1ps
module post_syn_testbench;
    reg clk=0, reset=1; reg [7:0] a,b,c; reg s; wire [15:0] d; integer i;
    hw2_clock_gating clkg(.clk(clk),.reset(reset),.a(a),.b(b),.c(c),.s(s),.d(d));
    always #5 clk = ~clk;

    initial begin
        $dumpvars();
        $dumpfile("/MasterClass/M143010071_HDL/HW2/clock_gating/post_sim/clkg.vcd");
        $sdf_annotate("/MasterClass/M143010071_HDL/HW2/clock_gating/gate_level/Delay/clock_gating_syn.sdf", clkg);
    end

    initial begin
        repeat(2) @(posedge clk); reset=0;
        for (i=0;i<200;i=i+1) begin
            @(negedge clk);
            a=$random; b=$random; s=$random;
            if (i[0]==0) c=0; 
            else begin 
                c=$random; 
                if(c==0) c=8'h1; 
            end
            @(posedge clk);
            @(posedge clk);
                $display("i=%0d a=%0d b=%0d c=%0d s=%0d -> d=%0d", i,a,b,c,s,d);
        end
        repeat(3) @(posedge clk); $finish;
    end
endmodule
