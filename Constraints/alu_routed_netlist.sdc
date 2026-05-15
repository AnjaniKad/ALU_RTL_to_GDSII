################################################################################
#
# Design name:  route_done
#
# Created by icc2 write_sdc on Sat Apr  4 10:20:47 2026
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: func
# Corner: slow
# Scenario: func_slow

# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 70; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 71; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 72; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 73; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 74
create_clock -name clock -period 4 -waveform {0 2} [get_ports {clk}]
set_propagated_clock [get_clocks {clock}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 70
group_path -default -to [get_clocks {clock}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 80
group_path -name CLOCK -to [get_clocks {clock}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 89
group_path -name COMBO -from [get_ports {a[7] a[6] a[5] a[4] a[3] a[2] a[1] \
    a[0] b[7] b[6] b[5] b[4] b[3] b[2] b[1] b[0] s[3] s[2] s[1] s[0] clk rst}] \
    -to [get_ports {f[7] f[6] f[5] f[4] f[3] f[2] f[1] f[0] z c v agtb altb aeqb}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 95; \
#   /home/userdata/23bec0276/vac_26/mcmm.tcl, line 60
group_path -name INPUTS -through [get_ports {a[7] a[6] a[5] a[4] a[3] a[2] a[1] \
    a[0] b[7] b[6] b[5] b[4] b[3] b[2] b[1] b[0] s[3] s[2] s[1] s[0] clk rst}]
group_path -name INPUTS -from [get_ports {a[7] a[6] a[5] a[4] a[3] a[2] a[1] \
    a[0] b[7] b[6] b[5] b[4] b[3] b[2] b[1] b[0] s[3] s[2] s[1] s[0] clk rst}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 99; \
#   /home/userdata/23bec0276/vac_26/mcmm.tcl, line 62
group_path -name OUTPUTS -to [get_ports {f[7] f[6] f[5] f[4] f[3] f[2] f[1] \
    f[0] z c v agtb altb aeqb}]
# /home/userdata/23bec0276/vac_26/mcmm.tcl, line 64
group_path -name REG2REG -from [get_cells {sb/sh_reg_3_ sb/sh_reg_2_ \
    sb/sh_reg_0_ sb/sh_reg_4_ sb/sh_reg_5_ sb/sh_reg_6_ sb/sh_reg_1_ \
    sb/sh_reg_7_ rb/out_reg_6_ rb/out_reg_5_ rb/out_reg_2_ rb/out_reg_1_ \
    rb/out_reg_7_ rb/out_reg_3_ rb/out_reg_4_ rb/out_reg_0_}] -to [get_cells \
    {sb/sh_reg_3_ sb/sh_reg_2_ sb/sh_reg_0_ sb/sh_reg_4_ sb/sh_reg_5_ \
    sb/sh_reg_6_ sb/sh_reg_1_ sb/sh_reg_7_ rb/out_reg_6_ rb/out_reg_5_ \
    rb/out_reg_2_ rb/out_reg_1_ rb/out_reg_7_ rb/out_reg_3_ rb/out_reg_4_ \
    rb/out_reg_0_}]
set_load -pin_load 3.9993 [get_ports {f[7]}]
set_load -pin_load 3.9993 [get_ports {f[6]}]
set_load -pin_load 3.9993 [get_ports {f[5]}]
set_load -pin_load 3.9993 [get_ports {f[4]}]
set_load -pin_load 3.9993 [get_ports {f[3]}]
set_load -pin_load 3.9993 [get_ports {f[2]}]
set_load -pin_load 3.9993 [get_ports {f[1]}]
set_load -pin_load 3.9993 [get_ports {f[0]}]
set_load -pin_load 3.9993 [get_ports {z}]
set_load -pin_load 3.9993 [get_ports {c}]
set_load -pin_load 3.9993 [get_ports {v}]
set_load -pin_load 3.9993 [get_ports {agtb}]
set_load -pin_load 3.9993 [get_ports {altb}]
set_load -pin_load 3.9993 [get_ports {aeqb}]
# Warning: Libcell power domain derates are skipped!

set_clock_latency -source -min 0.1 [get_clocks {clock}]
set_clock_latency -source -max 0.2 [get_clocks {clock}]
# Set latency for io paths.
# -origin user
set_clock_latency -min 0.143751 [get_clocks {clock}]
# -origin user
set_clock_latency -max 0.150055 [get_clocks {clock}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_clock_uncertainty 0.15 [get_clocks {clock}]
set_clock_transition 0.1 [get_clocks {clock}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 15
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[7]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 17
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[6]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 19
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[5]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 21
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[4]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 23
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[3]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 25
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[2]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 27
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[1]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 29
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {a[0]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 31
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[7]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 33
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[6]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 35
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[5]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 37
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[4]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 39
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[3]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 41
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[2]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 43
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[1]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 45
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {b[0]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 47
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {s[3]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 49
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {s[2]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 51
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {s[1]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 53
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {s[0]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 55
set_driving_cell -lib_cell NBUFFX2_HVT -pin Y -library saed32hvt_ss0p75v125c \
    [get_ports {rst}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 142; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 143
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[7]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[7]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 144; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 145
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[6]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[6]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 146; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 147
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[5]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[5]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 148; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 149
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[4]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[4]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 150; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 151
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[3]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[3]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 152; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 153
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[2]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[2]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 154; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 155
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[1]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[1]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 156; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 157
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {f[0]}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {f[0]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 158; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 159
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {z}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {z}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 160; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 161
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {c}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {c}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 162; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 163
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {v}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {v}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 164; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 165
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {agtb}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {agtb}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 166; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 167
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {altb}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {altb}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 168; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 169
set_output_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {aeqb}]
set_output_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {aeqb}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 100; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 101
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[7]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[7]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 102; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 103
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[6]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[6]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 104; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 105
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[5]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[5]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 106; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 107
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[4]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[4]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 108; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 109
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[3]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[3]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 110; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 111
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[2]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[2]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 112; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 113
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[1]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[1]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 114; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 115
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {a[0]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {a[0]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 116; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 117
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[7]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[7]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 118; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 119
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[6]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[6]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 120; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 121
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[5]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[5]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 122; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 123
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[4]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[4]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 124; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 125
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[3]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[3]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 126; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 127
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[2]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[2]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 128; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 129
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[1]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[1]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 130; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 131
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {b[0]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {b[0]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 132; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 133
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {s[3]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {s[3]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 134; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 135
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {s[2]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {s[2]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 136; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 137
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {s[1]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {s[1]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 138; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 139
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {s[0]}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {s[0]}]
# /home/userdata/23bec0276/vac_26/alu_new.sdc, line 140; \
#   /home/userdata/23bec0276/vac_26/alu_new.sdc, line 141
set_input_delay -clock [get_clocks {clock}] -min 0.2 [get_ports {rst}]
set_input_delay -clock [get_clocks {clock}] -max 0.8 [get_ports {rst}]
set_max_transition 0.4 [current_design]
set_max_capacitance 100 [current_design]
