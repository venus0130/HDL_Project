set company "VLSILAB"
set designer "OWEN"
#######################################################################
## Logical Library Settings
#######################################################################
set search_path      "/cad/CBDK/ADFP/Executable_Package/Collaterals/IP/stdcell/N16ADFP_StdCell/CCS/  $search_path"
set target_library   "N16ADFP_StdCellss0p72vm40c_ccs.db N16ADFP_StdCellff0p88v125c_ccs.db"
set link_library     "* $target_library"
set symbol_library   "generic.sdb"
set sh_source_uses_search_path true

######################################################################
# power analysis
######################################################################
# source saifmap.ptpx.tcl
# report_name_mapping
set power_enable_analysis true
set power_analysis_mode averaged
set power_report_leakage_breakdowns true

read_verilog /MasterClass/M143010071_HDL/HW3/gate_level/between/thumb.v
current_design thumb
link

read_sdc /MasterClass/M143010071_HDL/HW3/gate_level/between/thumb.sdc
read_sdf /MasterClass/M143010071_HDL/HW3/gate_level/between/thumb.sdf

check_timing
update_timing

read_vcd -strip_path tb_thumb/UUT /MasterClass/M143010071_HDL/HW3/post_sim/post-sim.vcd

check_power
update_power
report_power -hierarchy > thumb.rpt

#quit
exit
