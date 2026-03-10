#!/bin/tcsh
vcs -full64 \
    -sverilog +systemverilogext+.v \
    +timescale+1ns/1ps \
    -debug_access+all \
    /MasterClass/M143010071_HDL/HW3/pre_sim/tb_thumb.v \
    /MasterClass/M143010071_HDL/HW3/rtl/thumb.v \
    +access+r +vcs+fsdbon +fsdb+mda +fsdbfile+pre_sim.fsdb \
    -R