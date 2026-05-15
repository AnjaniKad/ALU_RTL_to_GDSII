
set DESIGN_REF_PATH "./ref/DBs"

#set SEARCH_PATH "./"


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

read_db -tech "$TARGET_LIBRARY_FILES"


read_verilog -r {alu.v arith_block.v comparator_block.v ha.v fa.v mux.v logic_block.v shifter_block.v reg_block.v}


set_top alu
read_verilog -i alu_netlist_new.v

set_top alu

match

verify

report_designs > ./alu_design_report.rpt

report_matched_points > ./alu_design_matched_point.rpt

report_unmatched_points > ./alu_design_unmatched_point.rpt

report_unverified_points > ./alu_design_unverified_point.rpt

start_gui



