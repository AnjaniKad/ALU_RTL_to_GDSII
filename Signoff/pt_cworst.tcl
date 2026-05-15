set std_cell_delay_corner "ff0p95v125c"
#set macro_cell_delay_corner "ff1p16v125c"

#provide path for routed netlist
#this should be dumped from the icc2 session and used as input here.
set input_verilog "./alu_routed_netlist.v "

#provide path for sdc
set input_sdc "./alu_routed_netlist.sdc"

#provide path for spef
set input_spef "./starrc/alu.cworst.spef"

set my_design "alu"

set DESIGN_REF_PATH "./ref"

set search_path      "  ./ \ 
        ${DESIGN_REF_PATH} "


set link_path   "* \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p95vn40c.db "

set target_library " \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff1p16v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ff1p16vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32hvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32rvt_ss0p95vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p75v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p75vn40c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p95v125c.db \
${DESIGN_REF_PATH}/DBs/saed32lvt_ss0p95vn40c.db "

catch {sh mkdir db rpts}

read_verilog "${input_verilog}"
#read_verilog "./${input_verilog}"
#set link_create_black_boxes false
current_design $my_design
link_design $my_design
read_sdc "${input_sdc}"
#read_sdc "./${input_sdc}"
read_parasitics "${input_spef}" -keep_capacitive_coupling -format SPEF
#read_parasitics "./${input_spef}" -keep_capacitive_coupling -format SPEF
update_timing -full
save_session ./db/${my_design}_w.session


