// IC Compiler II Version V-2023.12-SP4 Verilog Writer
// Generated on 4/4/2026 at 10:19:56
// Library Name: lib_vac_26
// Block Name: route_done
// User Label: 
// Write Command: write_verilog alu_routed_netlist.v
module reg_block ( clk , rst , in , out ) ;
input  clk ;
input  rst ;
input  [7:0] in ;
output [7:0] out ;

DFFARX1_HVT out_reg_6_ ( .D ( ZINV_4_10 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[6] ) ) ;
DFFARX1_HVT out_reg_5_ ( .D ( HFSNET_6 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[5] ) ) ;
DFFARX1_HVT out_reg_2_ ( .D ( HFSNET_3 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[2] ) ) ;
DFFARX1_HVT out_reg_1_ ( .D ( ZINV_4_2 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[1] ) ) ;
DFFARX1_RVT out_reg_7_ ( .D ( ZINV_4_11 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[7] ) ) ;
DFFARX1_HVT out_reg_3_ ( .D ( HFSNET_4 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[3] ) ) ;
DFFARX1_HVT out_reg_4_ ( .D ( HFSNET_5 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[4] ) ) ;
DFFARX1_HVT out_reg_0_ ( .D ( HFSNET_1 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( out[0] ) ) ;
INVX0_HVT ZINV_4_inst_607 ( .A ( in[1] ) , .Y ( ZINV_4_2 ) ) ;
INVX0_LVT ZINV_4_inst_621 ( .A ( in[6] ) , .Y ( ZINV_4_10 ) ) ;
INVX0_HVT ZINV_4_inst_1049 ( .A ( in[7] ) , .Y ( ZINV_4_11 ) ) ;
INVX0_LVT ctmTdsLR_1_1051 ( .A ( in[0] ) , .Y ( HFSNET_1 ) ) ;
INVX0_LVT HFSINV_4_89 ( .A ( in[2] ) , .Y ( HFSNET_3 ) ) ;
INVX1_HVT HFSINV_4_91 ( .A ( in[3] ) , .Y ( HFSNET_4 ) ) ;
INVX0_RVT HFSINV_4_93 ( .A ( in[4] ) , .Y ( HFSNET_5 ) ) ;
INVX0_RVT HFSINV_4_95 ( .A ( in[5] ) , .Y ( HFSNET_6 ) ) ;
endmodule


module mux_2 ( i0 , i1 , s , y ) ;
input  [7:0] i0 ;
input  [7:0] i1 ;
input  s ;
output [7:0] y ;

INVX2_RVT HFSINV_678_165 ( .A ( s ) , .Y ( HFSNET_15 ) ) ;
NBUFFX2_RVT HFSBUF_649_166 ( .A ( s ) , .Y ( HFSNET_16 ) ) ;
INVX0_HVT ctmTdsLR_1_1064 ( .A ( HFSNET_16 ) , .Y ( tmp_net0 ) ) ;
INVX0_HVT ctmTdsLR_1_1072 ( .A ( HFSNET_16 ) , .Y ( tmp_net5 ) ) ;
INVX0_HVT ctmTdsLR_1_1120 ( .A ( HFSNET_16 ) , .Y ( tmp_net19 ) ) ;
AOI22X1_RVT U8 ( .A1 ( HFSNET_16 ) , .A2 ( i1[5] ) , .A3 ( HFSNET_15 ) , 
    .A4 ( HFSNET_1 ) , .Y ( y[5] ) ) ;
INVX0_HVT ctmTdsLR_1_1067 ( .A ( HFSNET_16 ) , .Y ( tmp_net2 ) ) ;
INVX0_HVT ctmTdsLR_1_1138 ( .A ( HFSNET_16 ) , .Y ( tmp_net27 ) ) ;
INVX0_HVT ctmTdsLR_2_1139 ( .A ( HFSNET_15 ) , .Y ( tmp_net28 ) ) ;
INVX0_HVT ctmTdsLR_2_1073 ( .A ( HFSNET_15 ) , .Y ( tmp_net6 ) ) ;
INVX0_HVT HFSINV_4_20 ( .A ( i0[5] ) , .Y ( HFSNET_1 ) ) ;
INVX0_HVT ctmTdsLR_1_1134 ( .A ( HFSNET_16 ) , .Y ( tmp_net25 ) ) ;
INVX0_HVT ctmTdsLR_2_1121 ( .A ( HFSNET_15 ) , .Y ( tmp_net20 ) ) ;
OA22X1_LVT ctmTdsLR_3_1122 ( .A1 ( tmp_net19 ) , .A2 ( i1[6] ) , 
    .A3 ( tmp_net20 ) , .A4 ( i0[6] ) , .Y ( y[6] ) ) ;
AOI22X1_RVT ctmTdsLR_1_1047 ( .A1 ( ZINV_4_2 ) , .A2 ( HFSNET_16 ) , 
    .A3 ( i0[7] ) , .A4 ( HFSNET_15 ) , .Y ( y[7] ) ) ;
OA22X1_LVT ctmTdsLR_3_1074 ( .A1 ( tmp_net5 ) , .A2 ( i1[4] ) , 
    .A3 ( tmp_net6 ) , .A4 ( i0[4] ) , .Y ( y[4] ) ) ;
INVX0_HVT ctmTdsLR_2_1068 ( .A ( HFSNET_15 ) , .Y ( tmp_net3 ) ) ;
INVX0_HVT ctmTdsLR_2_1135 ( .A ( HFSNET_15 ) , .Y ( tmp_net26 ) ) ;
OA22X1_RVT ctmTdsLR_3_1140 ( .A1 ( tmp_net27 ) , .A2 ( i1[1] ) , 
    .A3 ( tmp_net28 ) , .A4 ( i0[1] ) , .Y ( y[1] ) ) ;
OA22X1_LVT ctmTdsLR_3_1136 ( .A1 ( tmp_net25 ) , .A2 ( i1[0] ) , 
    .A3 ( tmp_net26 ) , .A4 ( i0[0] ) , .Y ( y[0] ) ) ;
INVX0_HVT ctmTdsLR_2_1065 ( .A ( HFSNET_15 ) , .Y ( tmp_net1 ) ) ;
INVX0_HVT ZINV_4_inst_606 ( .A ( i1[7] ) , .Y ( ZINV_4_2 ) ) ;
OA22X1_RVT ctmTdsLR_3_1066 ( .A1 ( tmp_net0 ) , .A2 ( i1[2] ) , 
    .A3 ( tmp_net1 ) , .A4 ( i0[2] ) , .Y ( y[2] ) ) ;
OA22X1_RVT ctmTdsLR_3_1069 ( .A1 ( tmp_net2 ) , .A2 ( i1[3] ) , 
    .A3 ( tmp_net3 ) , .A4 ( i0[3] ) , .Y ( y[3] ) ) ;
endmodule


module mux_3 ( i0 , i1 , s , y ) ;
input  [7:0] i0 ;
input  [7:0] i1 ;
input  s ;
output [7:0] y ;

IBUFFX2_RVT HFSINV_326_167 ( .A ( s ) , .Y ( HFSNET_8 ) ) ;
NBUFFX2_RVT copt_gre_mt_inst_2013 ( .A ( i1[7] ) , .Y ( copt_gre_net_32 ) ) ;
AO22X1_LVT ctmTdsLR_1_1062 ( .A1 ( ropt_net_70 ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[5] ) , .A4 ( HFSNET_8 ) , .Y ( y[5] ) ) ;
AOI22X1_LVT ctmTdsLR_1_1061 ( .A1 ( i1[1] ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[1] ) , .A4 ( HFSNET_8 ) , .Y ( y[1] ) ) ;
AOI22X1_RVT ctmTdsLR_1_1053 ( .A1 ( copt_gre_net_32 ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[7] ) , .A4 ( HFSNET_8 ) , .Y ( y[7] ) ) ;
AOI22X1_LVT ctmTdsLR_1_1050 ( .A1 ( ropt_net_71 ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[3] ) , .A4 ( HFSNET_8 ) , .Y ( y[3] ) ) ;
AOI22X1_LVT ctmTdsLR_1_1060 ( .A1 ( copt_gre_net_62 ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[2] ) , .A4 ( HFSNET_8 ) , .Y ( y[2] ) ) ;
NBUFFX2_RVT HFSBUF_391_169 ( .A ( s ) , .Y ( HFSNET_10 ) ) ;
AOI22X1_LVT ctmTdsLR_1_1058 ( .A1 ( ropt_net_68 ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[6] ) , .A4 ( HFSNET_8 ) , .Y ( y[6] ) ) ;
NBUFFX2_LVT copt_gre_mt_inst_2024 ( .A ( i1[4] ) , .Y ( copt_gre_net_43 ) ) ;
NBUFFX2_LVT copt_gre_mt_inst_2038 ( .A ( i1[2] ) , .Y ( copt_gre_net_62 ) ) ;
NBUFFX2_RVT ropt_mt_inst_2044 ( .A ( i1[6] ) , .Y ( ropt_net_68 ) ) ;
NBUFFX2_RVT ropt_mt_inst_2045 ( .A ( i1[0] ) , .Y ( ropt_net_69 ) ) ;
AOI22X1_LVT ctmTdsLR_1_1055 ( .A1 ( ropt_net_69 ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[0] ) , .A4 ( HFSNET_8 ) , .Y ( y[0] ) ) ;
AOI22X1_RVT ctmTdsLR_1_1048 ( .A1 ( copt_gre_net_43 ) , .A2 ( HFSNET_10 ) , 
    .A3 ( i0[4] ) , .A4 ( HFSNET_8 ) , .Y ( y[4] ) ) ;
NBUFFX2_LVT ropt_mt_inst_2046 ( .A ( i1[5] ) , .Y ( ropt_net_70 ) ) ;
NBUFFX2_LVT ropt_mt_inst_2047 ( .A ( i1[3] ) , .Y ( ropt_net_71 ) ) ;
endmodule


module shifter_block ( clk , rst , in , s3 , s2 , sh , HFSNET_8 ) ;
input  clk ;
input  rst ;
input  [7:0] in ;
input  s3 ;
input  s2 ;
output [7:0] sh ;
input  HFSNET_8 ;

DFFARX1_HVT sh_reg_3_ ( .D ( HFSNET_1 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[3] ) ) ;
DFFARX1_HVT sh_reg_2_ ( .D ( ZINV_4_10 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[2] ) ) ;
DFFARX1_HVT sh_reg_0_ ( .D ( HFSNET_6 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[0] ) ) ;
DFFARX1_HVT sh_reg_4_ ( .D ( HFSNET_2 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[4] ) ) ;
DFFARX1_HVT sh_reg_5_ ( .D ( HFSNET_3 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[5] ) ) ;
DFFARX1_HVT sh_reg_6_ ( .D ( ZINV_4_11 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[6] ) ) ;
DFFARX1_HVT sh_reg_1_ ( .D ( HFSNET_7 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[1] ) ) ;
DFFARX1_HVT sh_reg_7_ ( .D ( N19 ) , .CLK ( clk ) , .RSTB ( rst ) , 
    .Q ( sh[7] ) ) ;
AO22X1_RVT ctmTdsLR_1_1090 ( .A1 ( HFSNET_8 ) , .A2 ( in[0] ) , .A3 ( s3 ) , 
    .A4 ( in[2] ) , .Y ( HFSNET_7 ) ) ;
AO22X1_RVT ctmTdsLR_1_1091 ( .A1 ( HFSNET_8 ) , .A2 ( in[2] ) , .A3 ( s3 ) , 
    .A4 ( in[4] ) , .Y ( HFSNET_1 ) ) ;
AO22X1_RVT ctmTdsLR_1_1092 ( .A1 ( HFSNET_8 ) , .A2 ( in[3] ) , .A3 ( s3 ) , 
    .A4 ( in[5] ) , .Y ( HFSNET_2 ) ) ;
AO22X1_RVT ctmTdsLR_1_1093 ( .A1 ( HFSNET_8 ) , .A2 ( in[4] ) , .A3 ( s3 ) , 
    .A4 ( in[6] ) , .Y ( HFSNET_3 ) ) ;
AO22X1_RVT ctmTdsLR_1_1094 ( .A1 ( HFSNET_8 ) , .A2 ( in[1] ) , .A3 ( s3 ) , 
    .A4 ( in[3] ) , .Y ( ZINV_4_10 ) ) ;
AO22X1_RVT ctmTdsLR_1_1095 ( .A1 ( HFSNET_8 ) , .A2 ( in[5] ) , .A3 ( s3 ) , 
    .A4 ( in[7] ) , .Y ( ZINV_4_11 ) ) ;
OA222X1_RVT U15 ( .A1 ( HFSNET_8 ) , .A2 ( in[0] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( s2 ) , .A5 ( in[6] ) , .A6 ( s3 ) , .Y ( N19 ) ) ;
OA222X1_RVT ctmTdsLR_1_1096 ( .A1 ( s3 ) , .A2 ( in[7] ) , .A3 ( s3 ) , 
    .A4 ( s2 ) , .A5 ( in[1] ) , .A6 ( HFSNET_8 ) , .Y ( HFSNET_6 ) ) ;
endmodule


module logic_block ( A , B , s3 , s2 , out , HFSNET_25 ) ;
input  [7:0] A ;
input  [7:0] B ;
input  s3 ;
input  s2 ;
output [7:0] out ;
input  HFSNET_25 ;

NBUFFX2_RVT HFSBUF_590_175 ( .A ( s2 ) , .Y ( HFSNET_24 ) ) ;
NAND3X0_RVT U2 ( .A1 ( s3 ) , .A2 ( B[3] ) , .A3 ( n32 ) , .Y ( n33 ) ) ;
NAND3X0_RVT U3 ( .A1 ( s3 ) , .A2 ( B[6] ) , .A3 ( n13 ) , .Y ( n14 ) ) ;
NAND3X0_RVT U4 ( .A1 ( s3 ) , .A2 ( B[4] ) , .A3 ( n25 ) , .Y ( n26 ) ) ;
NAND3X0_RVT U5 ( .A1 ( s3 ) , .A2 ( ZBUF_94_11 ) , .A3 ( n19 ) , .Y ( n20 ) ) ;
NAND3X0_RVT U6 ( .A1 ( s3 ) , .A2 ( B[7] ) , .A3 ( n7 ) , .Y ( n8 ) ) ;
NAND3X0_RVT U7 ( .A1 ( s3 ) , .A2 ( HFSNET_21 ) , .A3 ( n54 ) , .Y ( n56 ) ) ;
OA221X1_RVT ctmTdsLR_1_2011 ( .A1 ( HFSNET_25 ) , .A2 ( A[1] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n38 ) , .Y ( tmp_net21 ) ) ;
NAND3X0_RVT U9 ( .A1 ( s3 ) , .A2 ( HFSNET_23 ) , .A3 ( n44 ) , .Y ( n45 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1083 ( .A1 ( HFSNET_25 ) , .A2 ( A[7] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n7 ) , .Y ( n5 ) ) ;
OR2X1_RVT U12 ( .A1 ( HFSNET_24 ) , .A2 ( A[7] ) , .Y ( n7 ) ) ;
INVX0_HVT ctmTdsLR_1_1099 ( .A ( B[7] ) , .Y ( tmp_net8 ) ) ;
AO222X1_RVT ctmTdsLR_2_1100 ( .A1 ( B[7] ) , .A2 ( n7 ) , .A3 ( B[7] ) , 
    .A4 ( s3 ) , .A5 ( tmp_net8 ) , .A6 ( n5 ) , .Y ( n9 ) ) ;
INVX0_HVT ctmTdsLR_1_1101 ( .A ( B[6] ) , .Y ( tmp_net9 ) ) ;
AO222X1_RVT ctmTdsLR_2_1102 ( .A1 ( B[6] ) , .A2 ( n13 ) , .A3 ( B[6] ) , 
    .A4 ( s3 ) , .A5 ( tmp_net9 ) , .A6 ( n12 ) , .Y ( n15 ) ) ;
INVX0_HVT ctmTdsLR_1_1103 ( .A ( ZBUF_94_11 ) , .Y ( tmp_net10 ) ) ;
AO222X1_RVT ctmTdsLR_2_1104 ( .A1 ( ZBUF_94_11 ) , .A2 ( n19 ) , 
    .A3 ( ZBUF_94_11 ) , .A4 ( s3 ) , .A5 ( tmp_net10 ) , .A6 ( n18 ) , 
    .Y ( n21 ) ) ;
INVX0_HVT ctmTdsLR_2_1124 ( .A ( n38 ) , .Y ( tmp_net22 ) ) ;
MUX41X1_RVT ctmTdsLR_3_1125 ( .A1 ( tmp_net21 ) , .A3 ( tmp_net21 ) , 
    .A2 ( tmp_net22 ) , .A4 ( n38 ) , .S0 ( s3 ) , .S1 ( HFSNET_20 ) , 
    .Y ( out[1] ) ) ;
INVX0_HVT ctmTdsLR_1_1105 ( .A ( B[4] ) , .Y ( tmp_net11 ) ) ;
NAND2X0_RVT U23 ( .A1 ( n9 ) , .A2 ( n8 ) , .Y ( out[7] ) ) ;
OR2X2_HVT U24 ( .A1 ( HFSNET_24 ) , .A2 ( A[6] ) , .Y ( n13 ) ) ;
AO222X1_RVT ctmTdsLR_2_1106 ( .A1 ( B[4] ) , .A2 ( n25 ) , .A3 ( B[4] ) , 
    .A4 ( s3 ) , .A5 ( tmp_net11 ) , .A6 ( n24 ) , .Y ( n27 ) ) ;
INVX0_HVT ctmTdsLR_1_1107 ( .A ( B[3] ) , .Y ( tmp_net12 ) ) ;
NBUFFX2_HVT ZBUF_94_inst_1142 ( .A ( B[5] ) , .Y ( ZBUF_94_11 ) ) ;
NAND2X0_RVT U29 ( .A1 ( n15 ) , .A2 ( n14 ) , .Y ( out[6] ) ) ;
OR2X1_RVT U30 ( .A1 ( HFSNET_24 ) , .A2 ( A[5] ) , .Y ( n19 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1084 ( .A1 ( HFSNET_25 ) , .A2 ( A[6] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n13 ) , .Y ( n12 ) ) ;
AO222X1_RVT ctmTdsLR_2_1108 ( .A1 ( B[3] ) , .A2 ( n32 ) , .A3 ( B[3] ) , 
    .A4 ( s3 ) , .A5 ( tmp_net12 ) , .A6 ( n31 ) , .Y ( n34 ) ) ;
NAND2X0_RVT U35 ( .A1 ( n21 ) , .A2 ( n20 ) , .Y ( out[5] ) ) ;
OR2X1_RVT U36 ( .A1 ( HFSNET_24 ) , .A2 ( A[4] ) , .Y ( n25 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1085 ( .A1 ( HFSNET_25 ) , .A2 ( A[5] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n19 ) , .Y ( n18 ) ) ;
NAND2X0_RVT U40 ( .A1 ( n27 ) , .A2 ( n26 ) , .Y ( out[4] ) ) ;
OR2X1_RVT U41 ( .A1 ( HFSNET_24 ) , .A2 ( A[3] ) , .Y ( n32 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1086 ( .A1 ( HFSNET_25 ) , .A2 ( A[4] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n25 ) , .Y ( n24 ) ) ;
NAND2X0_RVT U46 ( .A1 ( n34 ) , .A2 ( n33 ) , .Y ( out[3] ) ) ;
OR2X1_RVT U47 ( .A1 ( HFSNET_24 ) , .A2 ( A[1] ) , .Y ( n38 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1087 ( .A1 ( HFSNET_25 ) , .A2 ( A[3] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n32 ) , .Y ( n31 ) ) ;
OR2X1_RVT U53 ( .A1 ( HFSNET_24 ) , .A2 ( A[0] ) , .Y ( n44 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1088 ( .A1 ( HFSNET_25 ) , .A2 ( A[0] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n44 ) , .Y ( n43 ) ) ;
INVX0_HVT ctmTdsLR_1_1111 ( .A ( HFSNET_23 ) , .Y ( tmp_net14 ) ) ;
NAND2X0_RVT U58 ( .A1 ( n46 ) , .A2 ( n45 ) , .Y ( out[0] ) ) ;
OR2X1_HVT U59 ( .A1 ( HFSNET_24 ) , .A2 ( A[2] ) , .Y ( n54 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1089 ( .A1 ( HFSNET_25 ) , .A2 ( A[2] ) , 
    .A3 ( HFSNET_25 ) , .A4 ( HFSNET_24 ) , .A5 ( n54 ) , .Y ( n53 ) ) ;
AO222X1_RVT ctmTdsLR_2_1112 ( .A1 ( HFSNET_23 ) , .A2 ( n44 ) , 
    .A3 ( HFSNET_23 ) , .A4 ( s3 ) , .A5 ( tmp_net14 ) , .A6 ( n43 ) , 
    .Y ( n46 ) ) ;
NAND2X0_RVT U64 ( .A1 ( n57 ) , .A2 ( n56 ) , .Y ( out[2] ) ) ;
INVX0_HVT ctmTdsLR_1_1113 ( .A ( HFSNET_21 ) , .Y ( tmp_net15 ) ) ;
AO222X1_RVT ctmTdsLR_2_1114 ( .A1 ( HFSNET_21 ) , .A2 ( n54 ) , 
    .A3 ( HFSNET_21 ) , .A4 ( s3 ) , .A5 ( tmp_net15 ) , .A6 ( n53 ) , 
    .Y ( n57 ) ) ;
NBUFFX2_RVT HFSBUF_205_155 ( .A ( B[1] ) , .Y ( HFSNET_20 ) ) ;
NBUFFX2_RVT HFSBUF_188_157 ( .A ( B[2] ) , .Y ( HFSNET_21 ) ) ;
NBUFFX2_RVT HFSBUF_251_161 ( .A ( B[0] ) , .Y ( HFSNET_23 ) ) ;
endmodule


module comparator_block ( A , B , aeqb , altb , agtb , HFSNET_26 ) ;
input  [7:0] A ;
input  [7:0] B ;
output aeqb ;
output altb ;
output agtb ;
input  HFSNET_26 ;

INVX0_HVT U2 ( .A ( A[7] ) , .Y ( n20 ) ) ;
INVX0_HVT U3 ( .A ( A[6] ) , .Y ( n9 ) ) ;
INVX1_LVT U4 ( .A ( A[3] ) , .Y ( n13 ) ) ;
OAI221X1_RVT ctmTdsLR_1_1137 ( .A1 ( HFSNET_22 ) , .A2 ( n49 ) , .A3 ( n47 ) , 
    .A4 ( n48 ) , .A5 ( n51 ) , .Y ( agtb ) ) ;
AOI221X1_RVT U6 ( .A1 ( n41 ) , .A2 ( n38 ) , .A3 ( n41 ) , .A4 ( n14 ) , 
    .A5 ( n42 ) , .Y ( n15 ) ) ;
AO221X1_RVT ctmTdsLR_1_1063 ( .A1 ( n21 ) , .A2 ( n21 ) , .A3 ( n51 ) , 
    .A4 ( HFSNET_10 ) , .A5 ( HFSNET_22 ) , .Y ( altb ) ) ;
AO221X1_RVT ctmTdsLR_1_1128 ( .A1 ( n42 ) , .A2 ( n42 ) , .A3 ( n41 ) , 
    .A4 ( HFSNET_6 ) , .A5 ( n39 ) , .Y ( HFSNET_8 ) ) ;
OA221X1_RVT ctmTdsLR_1_1131 ( .A1 ( n51 ) , .A2 ( n51 ) , .A3 ( n46 ) , 
    .A4 ( n45 ) , .A5 ( n43 ) , .Y ( tmp_net24 ) ) ;
INVX0_HVT gre_a_INV_14_inst_2035 ( .A ( n39 ) , .Y ( gre_a_INV_14_0 ) ) ;
OA221X1_RVT ctmTdsLR_2_1132 ( .A1 ( n49 ) , .A2 ( n49 ) , .A3 ( n46 ) , 
    .A4 ( n8 ) , .A5 ( tmp_net24 ) , .Y ( n21 ) ) ;
NAND2X0_RVT U16 ( .A1 ( n15 ) , .A2 ( gre_a_INV_14_0 ) , .Y ( n8 ) ) ;
NAND2X0_RVT U17 ( .A1 ( B[6] ) , .A2 ( n9 ) , .Y ( n26 ) ) ;
IBUFFX2_RVT HFSINV_11_131 ( .A ( n26 ) , .Y ( HFSNET_10 ) ) ;
OR2X1_RVT U19 ( .A1 ( n20 ) , .A2 ( B[7] ) , .Y ( n51 ) ) ;
OR2X1_RVT U20 ( .A1 ( n9 ) , .A2 ( B[6] ) , .Y ( n49 ) ) ;
INVX0_HVT ctmTdsLR_1_1070 ( .A ( A[1] ) , .Y ( tmp_net4 ) ) ;
NAND2X0_RVT U23 ( .A1 ( A[4] ) , .A2 ( B[4] ) , .Y ( n45 ) ) ;
NOR2X0_RVT U24 ( .A1 ( B[4] ) , .A2 ( A[4] ) , .Y ( n39 ) ) ;
OR2X2_HVT U25 ( .A1 ( n13 ) , .A2 ( B[3] ) , .Y ( n41 ) ) ;
NAND2X0_RVT ctmTdsLR_2_1071 ( .A1 ( HFSNET_26 ) , .A2 ( tmp_net4 ) , 
    .Y ( n34 ) ) ;
NOR2X0_RVT U27 ( .A1 ( B[2] ) , .A2 ( A[2] ) , .Y ( n38 ) ) ;
INVX0_HVT ctmTdsLR_1_1097 ( .A ( n34 ) , .Y ( tmp_net7 ) ) ;
OA221X1_RVT ctmTdsLR_2_1098 ( .A1 ( n35 ) , .A2 ( n35 ) , .A3 ( tmp_net7 ) , 
    .A4 ( n32 ) , .A5 ( n37 ) , .Y ( n14 ) ) ;
NOR2X0_RVT U30 ( .A1 ( A[0] ) , .A2 ( B[0] ) , .Y ( n32 ) ) ;
NAND2X0_RVT U31 ( .A1 ( A[1] ) , .A2 ( B[1] ) , .Y ( n37 ) ) ;
NAND2X0_RVT U32 ( .A1 ( A[2] ) , .A2 ( B[2] ) , .Y ( n35 ) ) ;
AND2X1_RVT U33 ( .A1 ( B[3] ) , .A2 ( n13 ) , .Y ( n42 ) ) ;
INVX1_HVT U34 ( .A ( B[5] ) , .Y ( n16 ) ) ;
NAND2X0_RVT U35 ( .A1 ( A[5] ) , .A2 ( n16 ) , .Y ( n43 ) ) ;
NOR2X0_RVT U36 ( .A1 ( n16 ) , .A2 ( A[5] ) , .Y ( n46 ) ) ;
NAND2X0_RVT U39 ( .A1 ( B[7] ) , .A2 ( n20 ) , .Y ( n25 ) ) ;
INVX1_HVT HFSINV_104_143 ( .A ( n25 ) , .Y ( HFSNET_22 ) ) ;
NAND3X0_RVT ctmTdsLR_1_1115 ( .A1 ( n34 ) , .A2 ( A[0] ) , .A3 ( B[0] ) , 
    .Y ( tmp_net16 ) ) ;
OA221X1_RVT ctmTdsLR_2_1116 ( .A1 ( n38 ) , .A2 ( tmp_net16 ) , .A3 ( n38 ) , 
    .A4 ( n37 ) , .A5 ( n35 ) , .Y ( HFSNET_6 ) ) ;
NAND3X0_RVT U43 ( .A1 ( n34 ) , .A2 ( n35 ) , .A3 ( n37 ) , .Y ( n31_CDR1 ) ) ;
NAND2X0_RVT U44 ( .A1 ( A[0] ) , .A2 ( B[0] ) , .Y ( n24 ) ) ;
NAND4X0_RVT U45 ( .A1 ( n45 ) , .A2 ( n43 ) , .A3 ( n24 ) , .A4 ( n41 ) , 
    .Y ( n30_CDR1 ) ) ;
NAND2X0_RVT U46 ( .A1 ( n26 ) , .A2 ( n25 ) , .Y ( n47 ) ) ;
IBUFFX2_RVT HFSINV_77_133 ( .A ( n47 ) , .Y ( HFSNET_12 ) ) ;
NOR4X1_RVT U48 ( .A1 ( n46 ) , .A2 ( n39 ) , .A3 ( n42 ) , .A4 ( n38 ) , 
    .Y ( n27 ) ) ;
NAND4X0_RVT U49 ( .A1 ( HFSNET_12 ) , .A2 ( n27 ) , .A3 ( n49 ) , 
    .A4 ( n51 ) , .Y ( n29_CDR1 ) ) ;
NOR4X1_RVT U50 ( .A1 ( n32 ) , .A2 ( n31_CDR1 ) , .A3 ( n30_CDR1 ) , 
    .A4 ( n29_CDR1 ) , .Y ( aeqb ) ) ;
OA221X1_RVT U53 ( .A1 ( n46 ) , .A2 ( n45 ) , .A3 ( n46 ) , .A4 ( HFSNET_8 ) , 
    .A5 ( n43 ) , .Y ( n48 ) ) ;
endmodule


module mux_0 ( i0 , i1 , s , y , HFSNET_1 ) ;
input  [7:0] i0 ;
input  [7:0] i1 ;
input  s ;
output [7:0] y ;
input  HFSNET_1 ;

NBUFFX2_RVT HFSBUF_1219_174 ( .A ( HFSNET_1 ) , .Y ( HFSNET_2 ) ) ;
INVX0_HVT ctmTdsLR_1_1117 ( .A ( s ) , .Y ( tmp_net17 ) ) ;
AOI22X1_RVT U7 ( .A1 ( HFSNET_2 ) , .A2 ( i1[1] ) , .A3 ( s ) , 
    .A4 ( i0[1] ) , .Y ( y[1] ) ) ;
AOI22X1_RVT U8 ( .A1 ( HFSNET_2 ) , .A2 ( i1[2] ) , .A3 ( s ) , 
    .A4 ( i0[2] ) , .Y ( y[2] ) ) ;
AOI22X1_RVT U9 ( .A1 ( HFSNET_2 ) , .A2 ( i1[3] ) , .A3 ( s ) , 
    .A4 ( i0[3] ) , .Y ( y[3] ) ) ;
INVX0_HVT ctmTdsLR_2_1118 ( .A ( HFSNET_2 ) , .Y ( tmp_net18 ) ) ;
AOI22X1_RVT U11 ( .A1 ( HFSNET_2 ) , .A2 ( i1[5] ) , .A3 ( s ) , 
    .A4 ( i0[5] ) , .Y ( y[5] ) ) ;
AOI22X1_RVT U12 ( .A1 ( HFSNET_2 ) , .A2 ( i1[6] ) , .A3 ( s ) , 
    .A4 ( i0[6] ) , .Y ( y[6] ) ) ;
AOI22X1_RVT U6 ( .A1 ( HFSNET_2 ) , .A2 ( i1[0] ) , .A3 ( s ) , 
    .A4 ( i0[0] ) , .Y ( y[0] ) ) ;
AOI22X1_RVT U10 ( .A1 ( HFSNET_2 ) , .A2 ( i1[4] ) , .A3 ( s ) , 
    .A4 ( i0[4] ) , .Y ( y[4] ) ) ;
AO22X1_RVT ctmTdsLR_3_1119 ( .A1 ( i1[7] ) , .A2 ( tmp_net17 ) , 
    .A3 ( i0[7] ) , .A4 ( tmp_net18 ) , .Y ( y[7] ) ) ;
endmodule


module fa_0 ( s , cout , a , b , cin ) ;
output s ;
output cout ;
input  a ;
input  b ;
input  cin ;

FADDX1_LVT U1 ( .A ( b ) , .B ( a ) , .CI ( cin ) , .CO ( cout ) , .S ( s ) ) ;
endmodule


module fa_1 ( s , cout , a , b , cin ) ;
output s ;
output cout ;
input  a ;
input  b ;
input  cin ;

FADDX1_RVT U1 ( .A ( b ) , .B ( a ) , .CI ( cin ) , .CO ( cout ) , .S ( s ) ) ;
endmodule


module fa_2 ( s , cout , a , b , cin ) ;
output s ;
output cout ;
input  a ;
input  b ;
input  cin ;

FADDX1_LVT U1 ( .A ( b ) , .B ( a ) , .CI ( cin ) , .CO ( cout ) , .S ( s ) ) ;
endmodule


module fa_3 ( s , cout , a , b , cin ) ;
output s ;
output cout ;
input  a ;
input  b ;
input  cin ;

FADDX1_LVT U1 ( .A ( b ) , .B ( a ) , .CI ( cin ) , .CO ( cout ) , .S ( s ) ) ;
endmodule


module fa_4 ( s , cout , a , b , cin ) ;
output s ;
output cout ;
input  a ;
input  b ;
input  cin ;

FADDX1_LVT U1 ( .A ( b ) , .B ( a ) , .CI ( cin ) , .CO ( cout ) , .S ( s ) ) ;
endmodule


module fa_5 ( s , cout , a , b , cin ) ;
output s ;
output cout ;
input  a ;
input  b ;
input  cin ;

FADDX1_LVT U1 ( .A ( b ) , .B ( a ) , .CI ( cin ) , .CO ( cout ) , .S ( s ) ) ;
endmodule


module fa_6 ( s , cout , a , b , cin ) ;
output s ;
output cout ;
input  a ;
input  b ;
input  cin ;

FADDX1_LVT U1 ( .A ( b ) , .B ( a ) , .CI ( cin ) , .CO ( cout ) , .S ( s ) ) ;
endmodule


module ha ( s , c , a , b ) ;
output s ;
output c ;
input  a ;
input  b ;

OA21X1_RVT U1 ( .A1 ( a ) , .A2 ( b ) , .A3 ( n1 ) , .Y ( s ) ) ;
NAND2X0_RVT U2 ( .A1 ( a ) , .A2 ( b ) , .Y ( n1 ) ) ;
INVX0_LVT U3 ( .A ( n1 ) , .Y ( c ) ) ;
endmodule


module mux_1 ( i0 , i1 , s , y ) ;
input  [7:0] i0 ;
input  [7:0] i1 ;
input  s ;
output [7:0] y ;

HADDX1_LVT U3 ( .A0 ( i1[0] ) , .B0 ( s ) , .SO ( y[0] ) ) ;
HADDX1_LVT U4 ( .A0 ( i1[1] ) , .B0 ( s ) , .SO ( y[1] ) ) ;
HADDX1_RVT U6 ( .A0 ( i1[2] ) , .B0 ( s ) , .SO ( y[2] ) ) ;
HADDX1_RVT U8 ( .A0 ( HFSNET_0 ) , .B0 ( s ) , .SO ( y[3] ) ) ;
HADDX1_RVT U9 ( .A0 ( i1[4] ) , .B0 ( s ) , .SO ( y[4] ) ) ;
HADDX1_RVT U10 ( .A0 ( i1[5] ) , .B0 ( s ) , .SO ( y[5] ) ) ;
HADDX1_RVT U11 ( .A0 ( HFSNET_1 ) , .B0 ( s ) , .SO ( y[6] ) ) ;
HADDX1_RVT U12 ( .A0 ( HFSNET_2 ) , .B0 ( s ) , .SO ( y[7] ) ) ;
INVX0_RVT HFSINV_255_147 ( .A ( i1[3] ) , .Y ( HFSNET_0 ) ) ;
INVX0_RVT HFSINV_255_149 ( .A ( i1[6] ) , .Y ( HFSNET_1 ) ) ;
INVX0_RVT HFSINV_239_151 ( .A ( i1[7] ) , .Y ( HFSNET_2 ) ) ;
endmodule


module arith_block ( a , b , s3 , s2 , f , z , c , v , agtb , altb , aeqb , 
    HFSNET_9 , HFSNET_10 , HFSNET_11 , HFSNET_16 , HFSNET_17 ) ;
input  [7:0] a ;
input  [7:0] b ;
input  s3 ;
input  s2 ;
output [7:0] f ;
output z ;
output c ;
output v ;
output agtb ;
output altb ;
output aeqb ;
input  HFSNET_9 ;
input  HFSNET_10 ;
input  HFSNET_11 ;
input  HFSNET_16 ;
input  HFSNET_17 ;

wire [7:0] m1out ;
wire [7:0] sum1 ;
wire [7:0] sum ;
wire [6:1] cp ;

mux_1 m1 (
    .i1 ( { HFSNET_11 , HFSNET_10 , n19 , HFSNET_14 , HFSNET_9 , HFSNET_13 , 
        HFSNET_12 , HFSNET_15 } ) ,
    .s ( s3 ) , .y ( m1out ) ) ;
ha h1 ( .s ( sum[0] ) , .c ( cp[1] ) , .a ( a[0] ) , .b ( sum1[0] ) ) ;
fa_6 f1 ( .s ( sum[1] ) , .cout ( cp[2] ) , .a ( a[1] ) , .b ( sum1[1] ) , 
    .cin ( cp[1] ) ) ;
fa_5 f2 ( .s ( sum[2] ) , .cout ( cp[3] ) , .a ( a[2] ) , .b ( sum1[2] ) , 
    .cin ( cp[2] ) ) ;
fa_4 f3 ( .s ( sum[3] ) , .cout ( cp[4] ) , .a ( a[3] ) , .b ( sum1[3] ) , 
    .cin ( cp[3] ) ) ;
fa_3 f4 ( .s ( sum[4] ) , .cout ( cp[5] ) , .a ( a[4] ) , .b ( sum1[4] ) , 
    .cin ( cp[4] ) ) ;
fa_2 f5 ( .s ( sum[5] ) , .cout ( cp[6] ) , .a ( a[5] ) , .b ( sum1[5] ) , 
    .cin ( cp[5] ) ) ;
fa_1 f6 ( .s ( sum[6] ) , .cout ( n1 ) , .a ( a[6] ) , .b ( sum1[6] ) , 
    .cin ( cp[6] ) ) ;
fa_0 f7 ( .s ( sum[7] ) , .cout ( c ) , .a ( a[7] ) , .b ( sum1[7] ) , 
    .cin ( n1 ) ) ;
mux_0 m2 ( .i0 ( sum ) , .i1 ( sum1 ) , .s ( s2 ) , .y ( f ) , 
    .HFSNET_1 ( HFSNET_16 ) ) ;
comparator_block cb ( .A ( a ) ,
    .B ( { b[7] , b[6] , b[5] , HFSNET_14 , b[3] , HFSNET_13 , HFSNET_12 , 
        HFSNET_15 } ) ,
    .aeqb ( aeqb ) , .altb ( altb ) , .agtb ( agtb ) , .HFSNET_26 ( b[1] ) ) ;
OA21X1_LVT U1 ( .A1 ( HFSNET_17 ) , .A2 ( m1out[0] ) , .A3 ( n9 ) , 
    .Y ( sum1[0] ) ) ;
XOR2X1_RVT U2 ( .A1 ( n1 ) , .A2 ( c ) , .Y ( v ) ) ;
AND2X1_RVT U3 ( .A1 ( n6_CDR1 ) , .A2 ( n5_CDR1 ) , .Y ( z ) ) ;
NOR4X1_RVT U4 ( .A1 ( sum[5] ) , .A2 ( sum[4] ) , .A3 ( sum[6] ) , 
    .A4 ( sum[7] ) , .Y ( n5_CDR1 ) ) ;
OA21X1_RVT U5 ( .A1 ( n14 ) , .A2 ( m1out[2] ) , .A3 ( n13 ) , 
    .Y ( sum1[2] ) ) ;
NAND3X0_LVT U6 ( .A1 ( HFSNET_17 ) , .A2 ( m1out[0] ) , .A3 ( m1out[1] ) , 
    .Y ( n12 ) ) ;
NAND4X0_LVT U7 ( .A1 ( HFSNET_17 ) , .A2 ( m1out[0] ) , .A3 ( m1out[1] ) , 
    .A4 ( m1out[2] ) , .Y ( n13 ) ) ;
INVX1_RVT HFSINV_106_153 ( .A ( b[1] ) , .Y ( HFSNET_12 ) ) ;
INVX1_RVT HFSINV_295_160 ( .A ( b[0] ) , .Y ( HFSNET_15 ) ) ;
INVX2_RVT HFSINV_227_156 ( .A ( b[2] ) , .Y ( HFSNET_13 ) ) ;
INVX0_RVT HFSINV_253_158 ( .A ( b[4] ) , .Y ( HFSNET_14 ) ) ;
OA21X1_RVT U12 ( .A1 ( n26 ) , .A2 ( m1out[6] ) , .A3 ( n25 ) , 
    .Y ( sum1[6] ) ) ;
OA21X1_RVT U13 ( .A1 ( n4 ) , .A2 ( m1out[5] ) , .A3 ( n7 ) , .Y ( sum1[5] ) ) ;
OA21X1_RVT U14 ( .A1 ( n2 ) , .A2 ( m1out[4] ) , .A3 ( n3 ) , .Y ( sum1[4] ) ) ;
OA21X1_RVT U15 ( .A1 ( n16 ) , .A2 ( m1out[3] ) , .A3 ( n15 ) , 
    .Y ( sum1[3] ) ) ;
OA221X1_LVT U16 ( .A1 ( m1out[1] ) , .A2 ( m1out[0] ) , .A3 ( m1out[1] ) , 
    .A4 ( HFSNET_17 ) , .A5 ( n12 ) , .Y ( sum1[1] ) ) ;
INVX1_LVT U28 ( .A ( n13 ) , .Y ( n16 ) ) ;
NAND2X0_LVT U29 ( .A1 ( n16 ) , .A2 ( m1out[3] ) , .Y ( n15 ) ) ;
INVX1_LVT U30 ( .A ( n15 ) , .Y ( n2 ) ) ;
NAND2X0_LVT U31 ( .A1 ( m1out[4] ) , .A2 ( n2 ) , .Y ( n3 ) ) ;
INVX0_LVT U32 ( .A ( n3 ) , .Y ( n4 ) ) ;
NAND2X0_RVT U33 ( .A1 ( m1out[5] ) , .A2 ( n4 ) , .Y ( n7 ) ) ;
INVX0_RVT U36 ( .A ( b[5] ) , .Y ( n19 ) ) ;
NOR4X1_RVT U37 ( .A1 ( sum[2] ) , .A2 ( sum[0] ) , .A3 ( sum[1] ) , 
    .A4 ( sum[3] ) , .Y ( n6_CDR1 ) ) ;
INVX0_LVT U38 ( .A ( n7 ) , .Y ( n26 ) ) ;
NAND2X0_RVT U39 ( .A1 ( m1out[6] ) , .A2 ( n26 ) , .Y ( n25 ) ) ;
INVX0_LVT U40 ( .A ( n25 ) , .Y ( n8 ) ) ;
HADDX1_RVT U41 ( .A0 ( n8 ) , .B0 ( m1out[7] ) , .SO ( sum1[7] ) ) ;
NAND2X0_LVT U42 ( .A1 ( HFSNET_17 ) , .A2 ( m1out[0] ) , .Y ( n9 ) ) ;
INVX0_RVT U43 ( .A ( n12 ) , .Y ( n14 ) ) ;
endmodule


module alu ( f , z , c , v , agtb , altb , aeqb , a , b , s , clk , rst ) ;
output [7:0] f ;
output z ;
output c ;
output v ;
output agtb ;
output altb ;
output aeqb ;
input  [7:0] a ;
input  [7:0] b ;
input  [3:0] s ;
input  clk ;
input  rst ;

wire [7:0] a_out ;
wire [7:0] l_out ;
wire [7:0] s_out ;
wire [7:0] c1_out ;
wire [7:0] c2_out ;

arith_block ab (
    .a ( { net_PTECO_DRC_NET8 , net_PTECO_DRC_NET4 , net_PTECO_DRC_NET2 , 
        net_PTECO_DRC_NET1 , net_PTECO_DRC_NET7 , HFSNET_15 , HFSNET_14 , 
        HFSNET_16 } ) ,
    .b ( { HFSNET_13 , HFSNET_12 , b[5] , b[4] , HFSNET_11 , b[2] , b[1] , 
        b[0] } ) ,
    .s3 ( HFSNET_21 ) , .s2 ( HFSNET_19 ) , .f ( a_out ) , .z ( z ) , 
    .c ( c ) , .v ( v ) , .agtb ( agtb ) , .altb ( altb ) , .aeqb ( aeqb ) , 
    .HFSNET_9 ( b[3] ) , .HFSNET_10 ( b[6] ) , .HFSNET_11 ( b[7] ) , 
    .HFSNET_16 ( s[2] ) , .HFSNET_17 ( HFSNET_23 ) ) ;
logic_block lb (
    .A ( { net_PTECO_DRC_NET8 , net_PTECO_DRC_NET4 , net_PTECO_DRC_NET2 , 
        net_PTECO_DRC_NET1 , net_PTECO_DRC_NET7 , HFSNET_15 , HFSNET_14 , 
        HFSNET_16 } ) ,
    .B ( { HFSNET_13 , HFSNET_12 , b[5] , b[4] , HFSNET_11 , b[2] , b[1] , 
        b[0] } ) ,
    .s3 ( HFSNET_21 ) , .s2 ( s[2] ) , .out ( l_out ) , 
    .HFSNET_25 ( HFSNET_23 ) ) ;
shifter_block sb ( .clk ( ctosc_dly_trglat_2 ) , .rst ( copt_net_31 ) ,
    .in ( { net_PTECO_DRC_NET8 , net_PTECO_DRC_NET4 , net_PTECO_DRC_NET2 , 
        net_PTECO_DRC_NET1 , net_PTECO_DRC_NET7 , HFSNET_15 , HFSNET_14 , 
        HFSNET_16 } ) ,
    .s3 ( HFSNET_21 ) , .s2 ( HFSNET_19 ) , .sh ( s_out ) , 
    .HFSNET_8 ( HFSNET_23 ) ) ;
mux_3 mc1 ( .i0 ( l_out ) , .i1 ( s_out ) , .s ( s[1] ) , .y ( c1_out ) ) ;
mux_2 mc2 ( .i0 ( a_out ) , .i1 ( c1_out ) , .s ( s[0] ) , .y ( c2_out ) ) ;
reg_block rb ( .clk ( ctosc_dly_trglat_2 ) , .rst ( copt_net_31 ) , 
    .in ( c2_out ) ,
    .out ( { aps_rename_1_ , aps_rename_2_ , aps_rename_3_ , aps_rename_4_ , 
        aps_rename_5_ , aps_rename_6_ , aps_rename_7_ , aps_rename_8_ } ) ) ;
NBUFFX2_RVT HFSBUF_185_163 ( .A ( a[2] ) , .Y ( HFSNET_15 ) ) ;
NBUFFX8_RVT HFSBUF_2617_176 ( .A ( HFSNET_22 ) , .Y ( HFSNET_21 ) ) ;
NBUFFX2_RVT HFSBUF_193_162 ( .A ( a[1] ) , .Y ( HFSNET_14 ) ) ;
IBUFFX2_RVT HFSINV_892_172 ( .A ( s[2] ) , .Y ( HFSNET_19 ) ) ;
NBUFFX2_RVT HFSBUF_237_164 ( .A ( a[0] ) , .Y ( HFSNET_16 ) ) ;
NBUFFX2_RVT U_PTECO_DRC_BUF1 ( .A ( a[4] ) , .Y ( net_PTECO_DRC_NET1 ) ) ;
NBUFFX2_RVT U_PTECO_DRC_BUF2 ( .A ( a[5] ) , .Y ( net_PTECO_DRC_NET2 ) ) ;
NBUFFX2_RVT copt_gre_mt_inst_2039 ( .A ( ropt_net_72 ) , 
    .Y ( copt_gre_net_63 ) ) ;
NBUFFX2_RVT U_PTECO_DRC_BUF4 ( .A ( a[6] ) , .Y ( net_PTECO_DRC_NET4 ) ) ;
INVX1_HVT HFSINV_734_171 ( .A ( rst ) , .Y ( HFSNET_18 ) ) ;
NBUFFX4_HVT copt_h_inst_2012 ( .A ( HFSNET_18 ) , .Y ( copt_net_31 ) ) ;
NBUFFX2_RVT U_PTECO_DRC_BUF7 ( .A ( a[3] ) , .Y ( net_PTECO_DRC_NET7 ) ) ;
NBUFFX2_RVT U_PTECO_DRC_BUF8 ( .A ( a[7] ) , .Y ( net_PTECO_DRC_NET8 ) ) ;
NBUFFX4_RVT ctosc_dly_trglat_inst_2000 ( .A ( clk ) , 
    .Y ( ctosc_dly_trglat_1 ) ) ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!0 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!1 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!2 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT1 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT2 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT3 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT4 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT5 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT6 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT7 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT8 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT9 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT10 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT11 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT12 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT13 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT14 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT15 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT16 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT17 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT18 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT19 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT20 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT21 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT22 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT23 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT24 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT25 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT26 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT27 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT28 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT29 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT30 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT31 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT32 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT33 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT34 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT35 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT36 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT37 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT38 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT39 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT40 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT41 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT42 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT43 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT44 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT45 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT46 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT47 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT48 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT49 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT50 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT51 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT52 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT53 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT54 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT55 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT56 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT57 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT58 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT59 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT60 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT61 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT62 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT63 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT64 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT65 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT66 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT67 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT68 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT69 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT70 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT71 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT72 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT73 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT74 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT75 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT76 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT77 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT78 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT79 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT80 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT81 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT82 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT83 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT84 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT85 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT86 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT87 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT88 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT89 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT90 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT91 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT92 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT93 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT94 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT95 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT96 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT97 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT98 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT99 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT100 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT101 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT102 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT103 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT104 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT105 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT106 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT107 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT108 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT109 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT110 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT111 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT112 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT113 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT114 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT115 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT116 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT117 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT118 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT119 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT120 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT121 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT122 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT123 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT124 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT125 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT126 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT127 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT128 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT129 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT130 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT131 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT132 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT133 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT134 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT135 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT136 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT137 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT138 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT139 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT140 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT141 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT142 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT143 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT144 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT145 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT146 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT147 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT148 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT149 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT150 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT151 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT152 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT153 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT154 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT155 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT156 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT157 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT158 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT159 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT160 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT161 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT162 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT163 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT164 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT165 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT166 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT167 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT168 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT169 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT170 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT171 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT172 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT173 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT174 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT176 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT177 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT178 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT179 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT180 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT181 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT182 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT183 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT184 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT185 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT186 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT187 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT188 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT189 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT190 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT191 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT192 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT193 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT194 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT195 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT196 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT199 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT200 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT201 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT202 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT203 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT204 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT205 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT206 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT207 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT208 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT209 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT210 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT211 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT212 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT213 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT214 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT215 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT216 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT217 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT218 () ;
SHFILL3_RVT boundarycellendcapSHFILL3_RVT219 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!3 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!4 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!5 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!6 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!7 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!8 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!9 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!10 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!11 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!12 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!13 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!14 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!15 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!16 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!17 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!18 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!19 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!20 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!21 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!22 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!23 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!24 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!25 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!26 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!27 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!28 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!29 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!30 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!31 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!32 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!33 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!34 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!35 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!36 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!37 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!38 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!39 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!40 () ;
SHFILL3_RVT \tapfiller!SHFILL3_RVT!41 () ;
NBUFFX4_RVT ctosc_dly_trglat_inst_2001 ( .A ( ctosc_dly_trglat_3 ) , 
    .Y ( ctosc_dly_trglat_2 ) ) ;
NBUFFX8_RVT ctosc_dly_trglat_inst_2002 ( .A ( ctosc_dly_trglat_1 ) , 
    .Y ( ctosc_dly_trglat_3 ) ) ;
NBUFFX2_RVT HFSBUF_4_101 ( .A ( aps_rename_6_ ) , .Y ( f[2] ) ) ;
NBUFFX2_RVT HFSBUF_4_102 ( .A ( aps_rename_5_ ) , .Y ( f[3] ) ) ;
NBUFFX2_RVT ropt_mt_inst_2048 ( .A ( aps_rename_1_ ) , .Y ( ropt_net_72 ) ) ;
NBUFFX2_RVT ropt_mt_inst_2049 ( .A ( aps_rename_7_ ) , .Y ( f[1] ) ) ;
NBUFFX2_RVT HFSBUF_213_148 ( .A ( b[3] ) , .Y ( HFSNET_11 ) ) ;
NBUFFX2_RVT HFSBUF_220_150 ( .A ( b[6] ) , .Y ( HFSNET_12 ) ) ;
NBUFFX2_RVT HFSBUF_201_152 ( .A ( b[7] ) , .Y ( HFSNET_13 ) ) ;
INVX1_LVT HFSINV_2855_177 ( .A ( s[3] ) , .Y ( HFSNET_22 ) ) ;
NBUFFX4_HVT HFSBUF_2825_178 ( .A ( s[3] ) , .Y ( HFSNET_23 ) ) ;
NBUFFX2_RVT copt_gre_mt_inst_2020 ( .A ( aps_rename_4_ ) , .Y ( f[4] ) ) ;
NBUFFX2_HVT copt_gre_mt_inst_2022 ( .A ( copt_gre_net_63 ) , 
    .Y ( ropt_net_78 ) ) ;
NBUFFX2_HVT ropt_mt_inst_2051 ( .A ( aps_rename_3_ ) , .Y ( f[5] ) ) ;
NBUFFX2_HVT ropt_mt_inst_2052 ( .A ( aps_rename_8_ ) , .Y ( f[0] ) ) ;
NBUFFX2_RVT ropt_mt_inst_2053 ( .A ( aps_rename_2_ ) , .Y ( f[6] ) ) ;
NBUFFX2_HVT ropt_h_inst_2054 ( .A ( ropt_net_78 ) , .Y ( f[7] ) ) ;
endmodule


