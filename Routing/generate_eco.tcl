fix_eco_drc -type max_transition -verbose -methods size_cell
fix_eco_drc -type max_capacitance -verbose -methods size_cell
fix_eco_drc -type max_transition -verbose -buffer_list {NBUFFX2_LVT NBUFFX4_LVT NBUFFX8_LVT NBUFFX16_LVT}
fix_eco_drc -type max_capacitance -verbose -buffer_list {NBUFFX2_LVT NBUFFX4_LVT NBUFFX8_LVT NBUFFX16_LVT}
fix_eco_timing -type setup -slack_lesser_than 0 -methods size_cell
fix_eco_timing -type setup -slack_lesser_than 0 -buffer_list {NBUFFX2_LVT NBUFFX4_LVT NBUFFX8_LVT NBUFFX16_LVT}
fix_eco_timing -type hold -slack_lesser_than 0 -methods size_cell
fix_eco_timing -type hold -slack_lesser_than 0 -buffer_list {NBUFFX2_HVT NBUFFX4_HVT NBUFFX8_HVT NBUFFX16_HVT}

write_changes -format icc2tcl -output timing_eco.tcl

