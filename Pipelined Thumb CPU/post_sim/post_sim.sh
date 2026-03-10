#!/bin/tcsh

vcs -R -full64 -sverilog +systemverilogext+.v \
/MasterClass/M143010071_HDL/HW3/post_sim/tb_thumb.v\
/MasterClass/M143010071_HDL/HW3/gate_level/delay/thumb.v\
/cad/CBDK/ADFP/Executable_Package/Collaterals/IP/stdcell/N16ADFP_StdCell/VERILOG/N16ADFP_StdCell.v \
+full64 \
+access+r +vcs+fsdbon +fsdb+mda +fsdbfile+post-sim.fsdb +neg_tchk