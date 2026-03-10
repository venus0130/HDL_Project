#!/bin/tcsh
vcs -R -debug_access+all \
/MasterClass/M143010071_HDL/HW2/pipelined/pre_sim/pre_syn_testbench.v\
/MasterClass/M143010071_HDL/HW2/pipelined/rtl/pipe.v\
+full64 \
+access+r +vcs+fsdbon +fsdb+mda +fsdbfile+pre_sim.fsdb