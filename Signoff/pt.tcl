
set DESIGN_REF_PATH "./ref/DBs"

set SEARCH_PATH "./"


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


set_app_var search_path "$SEARCH_PATH"
set_app_var target_library "$TARGET_LIBRARY_FILES"
set_app_var link_library " $LINK_LIBRARY_FILES "

read_verilog ./alu_netlist.v
current_design alu
link

source ./alu.sdc
check_timing

update_timing -full



report_timing
report_timing -delay_type min
report_analysis_coverage

report_timing -from [all_inputs] -max_paths 20 -to [all_registers -data_pins]  > reports/timing.rpt
report_timing -from [all_register -clock_pins] -max_paths 20 -to [all_registers -data_pins] > reports/su.timing.rpt
report_timing -from [all_register -clock_pins] -max_paths 20 -to [all_registers -data_pins] -delay_type min > reports/hold.timing.rpt
report_timing -from [all_registers -clock_pins] -max_paths 20 -to [all_outputs] >> reports/timing.rpt
report_timing -from [all_inputs] -to [all_outputs] -max_paths 20 >> reports/timing.rpt
report_timing -from [all_registers -clock_pins] -to [all_registers -data_pins] -delay_type max  >> reports/timing.rpt
report_timing -from [all_registers -clock_pins] -to [all_registers -data_pins] -delay_type min  >> reports/timing.rpt


report_timing -transition_time -capacitance -nets -input_pins -from [all_registers -clock_pins] -to [all_registers -data_pins]  > reports/timing.tran.cap.rpt

