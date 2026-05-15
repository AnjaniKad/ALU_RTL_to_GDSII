###############################################################################
# Change list, formatted for dc_shell -tcl
#
# NOTE - Assumes dc_shell is already in incremental mode
#
#
# 
#
###############################################################################
current_instance
insert_buffer [get_ports {a[4]}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET1} -new_cell_names {U_PTECO_DRC_BUF1}
insert_buffer [get_ports {a[5]}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET2} -new_cell_names {U_PTECO_DRC_BUF2}
insert_buffer [get_ports {rst}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET3} -new_cell_names {U_PTECO_DRC_BUF3}
insert_buffer [get_ports {a[6]}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET4} -new_cell_names {U_PTECO_DRC_BUF4}
insert_buffer [get_ports {s[1]}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET5} -new_cell_names {U_PTECO_DRC_BUF5}
insert_buffer [get_ports {s[0]}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET6} -new_cell_names {U_PTECO_DRC_BUF6}
insert_buffer [get_ports {a[3]}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET7} -new_cell_names {U_PTECO_DRC_BUF7}
insert_buffer [get_ports {a[7]}] NBUFFX2_LVT -new_net_names {net_PTECO_DRC_NET8} -new_cell_names {U_PTECO_DRC_BUF8}
current_instance
current_instance {ab/m1}
size_cell {U1} {IBUFFX2_HVT}
current_instance
current_instance {ab}
size_cell {U9} {IBUFFX2_LVT}
size_cell {U18} {IBUFFX2_RVT}
size_cell {U2} {XOR2X2_LVT}
current_instance
current_instance {ab/m1}
size_cell {U3} {HADDX1_LVT}
size_cell {U2} {NBUFFX2_LVT}
current_instance
current_instance {ab}
size_cell {U17} {NBUFFX4_LVT}
current_instance
current_instance {ab/f6}
size_cell {U1} {FADDX2_LVT}
current_instance
current_instance {ab}
size_cell {U30} {IBUFFX2_LVT}
current_instance
current_instance {ab/f5}
size_cell {U1} {FADDX1_LVT}
current_instance
current_instance {ab/f3}
size_cell {U1} {FADDX1_LVT}
current_instance
current_instance {ab/f2}
size_cell {U1} {FADDX1_LVT}
current_instance
current_instance {ab/f4}
size_cell {U1} {FADDX1_LVT}
current_instance
current_instance {ab/f7}
size_cell {U1} {FADDX2_LVT}
current_instance
current_instance {ab/h1}
size_cell {U3} {IBUFFX2_LVT}
current_instance
current_instance {ab}
size_cell {U31} {NAND2X0_RVT}
size_cell {U12} {OA21X2_LVT}
size_cell {U33} {NAND2X0_RVT}
size_cell {U39} {NAND2X0_RVT}
size_cell {U4} {NOR4X0_LVT}
current_instance
current_instance {ab/f1}
size_cell {U1} {FADDX1_LVT}
current_instance
current_instance {ab}
size_cell {U1} {OA21X1_LVT}
size_cell {U42} {NAND2X0_RVT}
current_instance
current_instance {ab/m1}
size_cell {U4} {HADDX2_LVT}
current_instance
current_instance {ab}
size_cell {U7} {NAND4X0_LVT}
current_instance
current_instance {ab/h1}
size_cell {U2} {NAND2X2_LVT}
current_instance
current_instance {ab}
size_cell {U29} {NAND2X0_RVT}
size_cell {U32} {INVX0_RVT}
size_cell {U38} {INVX0_RVT}
current_instance
