set_svf "alu.svf"

## Point to the new 32nm SAED libs
set DESIGN_REF_PATH "./ref/DBs"

set SEARCH_PATH "./"

set LINK_LIBRARY_FILES   "* \
${DESIGN_REF_PATH}/saed32hvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/saed32hvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p95vn40c.db "

set TARGET_LIBRARY_FILES    " \
${DESIGN_REF_PATH}/saed32hvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/saed32hvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/saed32hvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/saed32lvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/saed32rvt_ss0p95vn40c.db "

######################################################################
# Logical Library Settings
######################################################################
set_app_var search_path "$SEARCH_PATH"
set_app_var target_library "$TARGET_LIBRARY_FILES"
set_app_var link_library " $LINK_LIBRARY_FILES "

read_verilog alu.v
read_verilog comparator_block.v  
read_verilog ha.v 
read_verilog mux.v 
read_verilog shifter_block.v
read_verilog arith_block.v
read_verilog fa.v 
read_verilog logic_block.v
read_verilog reg_block.v

current_design alu

#set_operating_conditions tt0p8v125c
set_operating_conditions -min ff1p16vn40c -max ss0p75v125c

link

## Generating intermediate technology independet (GTECH) design ###########
write_file -format verilog -output ./alu_gtech.vs

# check design quality
check_design

source ./constraints.sdc



set auto_wire_load_selection false
set_wire_load_model -name "8000"
set_wire_load_mode top

check_timing

set_leakage_optimization true
set_dynamic_optimization true

#read_saif -input ./alu.saif -instance alu_top/final

#compile_ultra -no_autoungroup
compile_ultra -no_autoungroup -gate_clock

report_area
report_power
report_timing
report_timing -delay_type min
report_constraint -verbose
report_qor
#report_clock_gating


change_names -rule verilog -hier
write -hierarchy -format verilog -output ./alu_netlist.v
write_sdc ./alu.sdc

#Reporting reg2reg timing path 
#set_false_path -to [all_outputs]
#set_false_path -from [all_inputs]
#Above command will disable timing paths from input ports and to output ports and report_timing will give reg2reg path
#report_timing


#Reporting more than one timing paths and setup slack less than 0
#report_timing -max_paths 10 -slack_lesser_than 0
#report_timing -max_paths 10 -delay_type min -slack_lesser_than 0

#set_fix_hold [all_clocks]

#to optimize the paths
#compile_ultra -incremental


