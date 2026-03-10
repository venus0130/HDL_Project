set Company 		"NSYSU2025HDL"
set Designer 		"Student"

# =========================================
# (1) 一開始就加這兩行：寫 netlist 要把所有階層寫進同一個 .v
# =========================================
set verilogout_higher_designs true
set verilogout_single_file   true
# 有些版本叫你 set verilogout_show_unresolved_refs true 也可以，但這兩行就夠

#設定ADFP(16nm)製程路徑
set search_path      "/cad/CBDK/ADFP/Executable_Package/Collaterals/IP/stdcell/N16ADFP_StdCell/CCS/  $search_path"
set target_library   "N16ADFP_StdCellss0p72vm40c_ccs.db N16ADFP_StdCellff0p88v125c_ccs.db"

set link_library     "* $target_library dw_foundation.sldb"
set symbol_library   "tsmc040.sdb generic.sdb"
set synthetic_library "dw_foundation.sldb"
set hdlin_translate_off_skip_text "TRUE"
set edifout_netlist_only "TRUE"
set verilogout_no_tri true
set hdlin_enable_presto_for_vhdl "TRUE"
set sh_enable_line_editing true
set sh_line_editing_mode emacs
history keep 100
alias h history

set Path_Top		"/MasterClass/M143010071_HDL/HW3/rtl/"
set Path_Syn		"/MasterClass/M143010071_HDL/HW3/gate_level/between/"
set Dump_file_name "thumb"
set Top				"thumb"
set Clk_pin			"clk"
set Clk_period		"1.039758"

# =========================================
# 這裡開始讀檔
# =========================================
set_app_var hdlin_sv_enable true

# 先把舊的資料砍掉，避免殘留舊版 design
remove_design -all

analyze -format sverilog {
/MasterClass/M143010071_HDL/HW3/rtl/thumb.v
}

# =========================================
# (2) 這段是關鍵：同一個 thumb.v 裡面其實有 4 個 module
#    我們要把它們都 elaborate 一次，DC 才會真的有這三個 design
#    順序照這樣放就好
# =========================================
elaborate IF_stage
elaborate ID_stage
elaborate EX_stage
elaborate WB_stage

# 最後再 elaborate top
elaborate $Top

current_design $Top
link


# 1. 先建一顆時脈
set clk_name SYSCLK
create_clock -name $clk_name -period $Clk_period [get_ports $Clk_pin]

# 2. 把 clk / reset_n 從輸入集合裡拿掉，剩下的才是「真的外部來的資料腳」
set in_ports  [remove_from_collection [all_inputs] [get_ports {$Clk_pin reset_n}]]

# 3. 給輸入一點延遲（作業寫 0.02 或 0.1 都行）
set_input_delay 0.02 -max -clock $clk_name $in_ports
set_input_delay 0.00 -min -clock $clk_name $in_ports

# 4. ★ 重點：給所有輸出一個延遲，這樣 FF→out 才會有 required time
set_output_delay 0.02 -max -clock $clk_name [all_outputs]
set_output_delay 0.00 -min -clock $clk_name [all_outputs]


# =========================================
# (3) compile 前禁止他自動 ungroup，不然階層會被吃掉
# =========================================
set compile_disable_auto_ungroup true
# 你原本的 compile 換成這行就好
compile

# 下面都是你原本的，我只留著
set bus_inference_style {%s[%d]}
set bus_naming_style {%s[%d]}
set hdlout_internal_busses true
change_names -hierarchy -rule verilog
define_name_rules name_rule -allowed "A-Z a-z 0-9 _" -max_length 255 -type cell
define_name_rules name_rule -allowed "A-Z a-z 0-9 _[]" -max_length 255 -type net
define_name_rules name_rule -map {{"\\*cell\\*""cell"}}
define_name_rules name_rule -case_insensitive
change_names -hierarchy -rules name_rule
remove_unconnected_ports -blast_buses [get_cells -hierarchical *]

report_timing -significant_digits 6 -sort_by group

report_timing -path full -delay max -significant_digits 6 -sort_by group > $Path_Syn/1.timing_report_${Dump_file_name}.txt
report_area -hier -nosplit > $Path_Syn/2.area_report_${Dump_file_name}.txt
report_power -analysis_effort low > $Path_Syn/3.power_report_${Dump_file_name}.txt

uplevel #0 { report_timing  -through { u_if/* } -path full -delay max -nworst 1 -max_paths 1 -significant_digits 2 -sort_by group } > $Path_Syn/timing_report_stage1.txt
uplevel #0 { report_timing  -through { u_id/* } -path full -delay max -nworst 1 -max_paths 1 -significant_digits 2 -sort_by group } > $Path_Syn/timing_report_stage2.txt
uplevel #0 { report_timing  -through { u_ex/* } -path full -delay max -nworst 1 -max_paths 1 -significant_digits 2 -sort_by group } > $Path_Syn/timing_report_stage3.txt
uplevel #0 { report_timing  -through { u_wb/* } -path full -delay max -nworst 1 -max_paths 1 -significant_digits 2 -sort_by group } > $Path_Syn/timing_report_stage4.txt

write -hierarchy -format ddc     -output $Path_Syn/${Dump_file_name}.ddc
write -hierarchy -format verilog -output $Path_Syn/${Dump_file_name}.v
write_sdf -version 2.1 -context verilog $Path_Syn/${Dump_file_name}.sdf
write_sdc $Path_Syn/${Dump_file_name}.sdc

exit
