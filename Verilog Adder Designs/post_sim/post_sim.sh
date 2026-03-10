#!/bin/tcsh

vcs -R -error=noMPD -debug_access+all \
/MasterClass/M143010071_HDL/HW1/post_sim/testbench.v\
/MasterClass/M143010071_HDL/HW1/gate_level/adder_behavior/Delay/dc_out_file/adder_behavior.v\
/MasterClass/M143010071_HDL/HW1/gate_level/adder_behavior_reg/Delay/dc_out_file/adder_behavior_reg.v \
/MasterClass/M143010071_HDL/HW1/gate_level/adder_dataflow/Delay/dc_out_file/adder_dataflow.v \
/MasterClass/M143010071_HDL/HW1/gate_level/adder_dataflow_reg/Delay/dc_out_file/adder_dataflow_reg.v \
/MasterClass/M143010071_HDL/HW1/gate_level/adder_structure/Delay/dc_out_file/adder_structure.v \
/MasterClass/M143010071_HDL/HW1/gate_level/adder_structure_reg/Delay/dc_out_file/adder_structure_reg.v\
/cad/CBDK/ADFP/Executable_Package/Collaterals/IP/stdcell/N16ADFP_StdCell/VERILOG/N16ADFP_StdCell.v \
+full64 \
+access+r +vcs+fsdbon +fsdb+mda +fsdbfile+post-sim.fsdb +neg_tchk


