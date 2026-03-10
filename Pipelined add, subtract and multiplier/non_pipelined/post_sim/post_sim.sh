#!/bin/tcsh

vcs -R -error=noMPD -debug_access+all \
/MasterClass/M143010071_HDL/HW2/non_pipelined/post_sim/post_syn_testbench.v\
/MasterClass/M143010071_HDL/HW2/non_pipelined/gate_level/Delay/clock_gating_syn.v\
/cad/CBDK/ADFP/Executable_Package/Collaterals/IP/stdcell/N16ADFP_StdCell/VERILOG/N16ADFP_StdCell.v \
+full64 \
+access+r +vcs+fsdbon +fsdb+mda +fsdbfile+post-sim.fsdb +neg_tchk