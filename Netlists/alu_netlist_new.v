/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP4
// Date      : Sat Feb 21 15:22:52 2026
/////////////////////////////////////////////////////////////

`timescale 1ns/1ps
module ha ( s, c, a, b );
  input a, b;
  output s, c;
  wire   n1;

  OA21X1_HVT U1 ( .A1(a), .A2(b), .A3(n1), .Y(s) );
  NAND2X2_LVT U2 ( .A1(a), .A2(b), .Y(n1) );
  IBUFFX2_LVT U3 ( .A(n1), .Y(c) );
endmodule


module fa_6 ( s, cout, a, b, cin );
  input a, b, cin;
  output s, cout;


  FADDX1_LVT U1 ( .A(b), .B(a), .CI(cin), .CO(cout), .S(s) );
endmodule


module comparator_block ( A, B, aeqb, altb, agtb );
  input [7:0] A;
  input [7:0] B;
  output aeqb, altb, agtb;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52;

  INVX1_HVT U1 ( .A(n39), .Y(n2) );
  INVX0_HVT U2 ( .A(A[7]), .Y(n20) );
  INVX0_HVT U3 ( .A(A[6]), .Y(n9) );
  INVX0_HVT U4 ( .A(A[3]), .Y(n13) );
  INVX0_HVT U5 ( .A(B[0]), .Y(n33) );
  AOI221X1_HVT U6 ( .A1(n41), .A2(n38), .A3(n41), .A4(n14), .A5(n42), .Y(n15)
         );
  INVX0_HVT U7 ( .A(n32), .Y(n6) );
  AO21X1_HVT U8 ( .A1(n41), .A2(n40), .A3(n1), .Y(n44) );
  NAND2X0_HVT U9 ( .A1(n2), .A2(n3), .Y(n1) );
  INVX0_HVT U10 ( .A(n42), .Y(n3) );
  AND2X1_HVT U11 ( .A1(n4), .A2(n5), .Y(n14) );
  AND2X1_HVT U12 ( .A1(n35), .A2(n37), .Y(n4) );
  NAND2X0_HVT U13 ( .A1(n34), .A2(n6), .Y(n5) );
  AND2X1_HVT U14 ( .A1(n7), .A2(n8), .Y(n17) );
  AND2X1_HVT U15 ( .A1(n43), .A2(n45), .Y(n7) );
  NAND2X0_HVT U16 ( .A1(n2), .A2(n15), .Y(n8) );
  NAND2X0_HVT U17 ( .A1(B[6]), .A2(n9), .Y(n26) );
  INVX0_HVT U18 ( .A(n26), .Y(n23) );
  OR2X1_HVT U19 ( .A1(n20), .A2(B[7]), .Y(n51) );
  OR2X1_HVT U20 ( .A1(n9), .A2(B[6]), .Y(n49) );
  AND2X1_HVT U21 ( .A1(n49), .A2(n51), .Y(n19) );
  INVX0_HVT U22 ( .A(B[4]), .Y(n10) );
  NAND2X0_HVT U23 ( .A1(A[4]), .A2(n10), .Y(n45) );
  NOR2X0_HVT U24 ( .A1(n10), .A2(A[4]), .Y(n39) );
  OR2X1_HVT U25 ( .A1(n13), .A2(B[3]), .Y(n41) );
  INVX0_HVT U26 ( .A(B[2]), .Y(n12) );
  NOR2X0_HVT U27 ( .A1(n12), .A2(A[2]), .Y(n38) );
  INVX0_HVT U28 ( .A(B[1]), .Y(n11) );
  OR2X1_HVT U29 ( .A1(n11), .A2(A[1]), .Y(n34) );
  NOR2X0_HVT U30 ( .A1(A[0]), .A2(n33), .Y(n32) );
  NAND2X0_HVT U31 ( .A1(A[1]), .A2(n11), .Y(n37) );
  NAND2X0_HVT U32 ( .A1(A[2]), .A2(n12), .Y(n35) );
  AND2X1_HVT U33 ( .A1(B[3]), .A2(n13), .Y(n42) );
  INVX0_HVT U34 ( .A(B[5]), .Y(n16) );
  NAND2X0_HVT U35 ( .A1(A[5]), .A2(n16), .Y(n43) );
  NOR2X0_HVT U36 ( .A1(n16), .A2(A[5]), .Y(n46) );
  OR2X1_HVT U37 ( .A1(n17), .A2(n46), .Y(n18) );
  AND2X1_HVT U38 ( .A1(n19), .A2(n18), .Y(n21) );
  NAND2X0_HVT U39 ( .A1(B[7]), .A2(n20), .Y(n25) );
  INVX0_HVT U40 ( .A(n25), .Y(n50) );
  OR2X1_HVT U41 ( .A1(n21), .A2(n50), .Y(n22) );
  AO21X1_HVT U42 ( .A1(n23), .A2(n51), .A3(n22), .Y(altb) );
  NAND3X0_HVT U43 ( .A1(n35), .A2(n37), .A3(n34), .Y(n31) );
  NAND2X0_HVT U44 ( .A1(A[0]), .A2(n33), .Y(n24) );
  NAND4X0_HVT U45 ( .A1(n43), .A2(n45), .A3(n41), .A4(n24), .Y(n30) );
  NAND2X0_HVT U46 ( .A1(n26), .A2(n25), .Y(n47) );
  INVX0_HVT U47 ( .A(n47), .Y(n28) );
  NOR4X0_HVT U48 ( .A1(n46), .A2(n39), .A3(n42), .A4(n38), .Y(n27) );
  NAND4X0_HVT U49 ( .A1(n28), .A2(n27), .A3(n51), .A4(n49), .Y(n29) );
  NOR4X0_HVT U50 ( .A1(n32), .A2(n31), .A3(n30), .A4(n29), .Y(aeqb) );
  NAND3X0_HVT U51 ( .A1(A[0]), .A2(n34), .A3(n33), .Y(n36) );
  OA221X1_HVT U52 ( .A1(n38), .A2(n37), .A3(n38), .A4(n36), .A5(n35), .Y(n40)
         );
  OA221X1_HVT U53 ( .A1(n46), .A2(n45), .A3(n46), .A4(n44), .A5(n43), .Y(n48)
         );
  OA22X1_HVT U54 ( .A1(n50), .A2(n49), .A3(n48), .A4(n47), .Y(n52) );
  NAND2X0_HVT U55 ( .A1(n52), .A2(n51), .Y(agtb) );
endmodule


module mux_0 ( i0, i1, s, y );
  input [7:0] i0;
  input [7:0] i1;
  output [7:0] y;
  input s;
  wire   n1, n2, n3, n4;

  INVX1_RVT U1 ( .A(s), .Y(n3) );
  INVX0_HVT U2 ( .A(n3), .Y(n4) );
  INVX0_HVT U3 ( .A(i1[7]), .Y(n2) );
  INVX0_HVT U4 ( .A(i0[7]), .Y(n1) );
  OAI22X1_HVT U5 ( .A1(n3), .A2(n2), .A3(n4), .A4(n1), .Y(y[7]) );
  AO22X1_HVT U6 ( .A1(s), .A2(i1[0]), .A3(n3), .A4(i0[0]), .Y(y[0]) );
  AO22X1_HVT U7 ( .A1(n4), .A2(i1[1]), .A3(n3), .A4(i0[1]), .Y(y[1]) );
  AO22X1_HVT U8 ( .A1(s), .A2(i1[2]), .A3(n3), .A4(i0[2]), .Y(y[2]) );
  AO22X1_HVT U9 ( .A1(s), .A2(i1[3]), .A3(n3), .A4(i0[3]), .Y(y[3]) );
  AO22X1_HVT U10 ( .A1(s), .A2(i1[4]), .A3(n3), .A4(i0[4]), .Y(y[4]) );
  AO22X1_HVT U11 ( .A1(n4), .A2(i1[5]), .A3(n3), .A4(i0[5]), .Y(y[5]) );
  AO22X1_HVT U12 ( .A1(n4), .A2(i1[6]), .A3(n3), .A4(i0[6]), .Y(y[6]) );
endmodule


module mux_1 ( i0, i1, s, y );
  input [7:0] i0;
  input [7:0] i1;
  output [7:0] y;
  input s;
  wire   n1, n2, n3, n4;

  IBUFFX2_HVT U1 ( .A(s), .Y(n2) );
  NBUFFX2_LVT U2 ( .A(n2), .Y(n1) );
  HADDX1_LVT U3 ( .A0(i1[0]), .B0(n1), .SO(y[0]) );
  HADDX2_LVT U4 ( .A0(i1[1]), .B0(n1), .SO(y[1]) );
  NBUFFX2_HVT U5 ( .A(n2), .Y(n3) );
  HADDX1_HVT U6 ( .A0(i1[2]), .B0(n3), .SO(y[2]) );
  NBUFFX2_HVT U7 ( .A(n2), .Y(n4) );
  HADDX1_HVT U8 ( .A0(i1[3]), .B0(n4), .SO(y[3]) );
  HADDX1_HVT U9 ( .A0(i1[4]), .B0(n3), .SO(y[4]) );
  HADDX1_HVT U10 ( .A0(i1[5]), .B0(n4), .SO(y[5]) );
  HADDX1_HVT U11 ( .A0(i1[6]), .B0(n3), .SO(y[6]) );
  HADDX1_HVT U12 ( .A0(i1[7]), .B0(n4), .SO(y[7]) );
endmodule


module fa_0 ( s, cout, a, b, cin );
  input a, b, cin;
  output s, cout;


  FADDX2_LVT U1 ( .A(b), .B(a), .CI(cin), .CO(cout), .S(s) );
endmodule


module fa_1 ( s, cout, a, b, cin );
  input a, b, cin;
  output s, cout;


  FADDX2_LVT U1 ( .A(b), .B(a), .CI(cin), .CO(cout), .S(s) );
endmodule


module fa_2 ( s, cout, a, b, cin );
  input a, b, cin;
  output s, cout;


  FADDX1_LVT U1 ( .A(b), .B(a), .CI(cin), .CO(cout), .S(s) );
endmodule


module fa_3 ( s, cout, a, b, cin );
  input a, b, cin;
  output s, cout;


  FADDX1_LVT U1 ( .A(b), .B(a), .CI(cin), .CO(cout), .S(s) );
endmodule


module fa_4 ( s, cout, a, b, cin );
  input a, b, cin;
  output s, cout;


  FADDX1_LVT U1 ( .A(b), .B(a), .CI(cin), .CO(cout), .S(s) );
endmodule


module fa_5 ( s, cout, a, b, cin );
  input a, b, cin;
  output s, cout;


  FADDX1_LVT U1 ( .A(b), .B(a), .CI(cin), .CO(cout), .S(s) );
endmodule


module arith_block ( a, b, s3, s2, f, z, c, v, agtb, altb, aeqb );
  input [7:0] a;
  input [7:0] b;
  output [7:0] f;
  input s3, s2;
  output z, c, v, agtb, altb, aeqb;
  wire   n17, n18, n19, n20, n21, n22, n23, n24, n1, n2, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n14, n15, n16, n25, n26, net1213, net1214,
         net1215, net1216, net1217, net1218, net1219, net1220;
  wire   [7:0] m1out;
  wire   [7:0] sum1;
  wire   [7:0] sum;
  wire   [6:1] cp;

  mux_1 m1 ( .i0({net1213, net1214, net1215, net1216, net1217, net1218, 
        net1219, net1220}), .i1({n17, n18, n19, n20, n21, n22, n23, n24}), .s(
        s3), .y(m1out) );
  ha h1 ( .s(sum[0]), .c(cp[1]), .a(a[0]), .b(sum1[0]) );
  fa_6 f1 ( .s(sum[1]), .cout(cp[2]), .a(a[1]), .b(sum1[1]), .cin(cp[1]) );
  fa_5 f2 ( .s(sum[2]), .cout(cp[3]), .a(a[2]), .b(sum1[2]), .cin(cp[2]) );
  fa_4 f3 ( .s(sum[3]), .cout(cp[4]), .a(a[3]), .b(sum1[3]), .cin(cp[3]) );
  fa_3 f4 ( .s(sum[4]), .cout(cp[5]), .a(a[4]), .b(sum1[4]), .cin(cp[4]) );
  fa_2 f5 ( .s(sum[5]), .cout(cp[6]), .a(a[5]), .b(sum1[5]), .cin(cp[5]) );
  fa_1 f6 ( .s(sum[6]), .cout(n1), .a(a[6]), .b(sum1[6]), .cin(cp[6]) );
  fa_0 f7 ( .s(sum[7]), .cout(c), .a(a[7]), .b(sum1[7]), .cin(n1) );
  mux_0 m2 ( .i0(sum), .i1(sum1), .s(s2), .y(f) );
  comparator_block cb ( .A(a), .B(b), .aeqb(aeqb), .altb(altb), .agtb(agtb) );
  OA21X1_LVT U1 ( .A1(n10), .A2(n11), .A3(n9), .Y(sum1[0]) );
  XOR2X2_LVT U2 ( .A1(n1), .A2(c), .Y(v) );
  AND2X1_LVT U3 ( .A1(n6), .A2(n5), .Y(z) );
  NOR4X0_LVT U4 ( .A1(sum[7]), .A2(sum[6]), .A3(sum[5]), .A4(sum[4]), .Y(n5)
         );
  OA21X1_HVT U5 ( .A1(n14), .A2(m1out[2]), .A3(n13), .Y(sum1[2]) );
  NAND3X0_RVT U6 ( .A1(n10), .A2(n11), .A3(m1out[1]), .Y(n12) );
  NAND4X0_LVT U7 ( .A1(n10), .A2(m1out[0]), .A3(m1out[1]), .A4(m1out[2]), .Y(
        n13) );
  INVX0_HVT U8 ( .A(b[3]), .Y(n21) );
  IBUFFX2_LVT U9 ( .A(b[0]), .Y(n24) );
  INVX0_HVT U10 ( .A(b[6]), .Y(n18) );
  INVX0_HVT U11 ( .A(b[7]), .Y(n17) );
  OA21X2_LVT U12 ( .A1(n26), .A2(m1out[6]), .A3(n25), .Y(sum1[6]) );
  OA21X1_HVT U13 ( .A1(n4), .A2(m1out[5]), .A3(n7), .Y(sum1[5]) );
  OA21X1_HVT U14 ( .A1(n2), .A2(m1out[4]), .A3(n3), .Y(sum1[4]) );
  OA21X1_HVT U15 ( .A1(n16), .A2(m1out[3]), .A3(n15), .Y(sum1[3]) );
  OA221X1_HVT U16 ( .A1(m1out[1]), .A2(n11), .A3(m1out[1]), .A4(n10), .A5(n12), 
        .Y(sum1[1]) );
  NBUFFX4_LVT U17 ( .A(m1out[0]), .Y(n11) );
  IBUFFX2_RVT U18 ( .A(b[1]), .Y(n23) );
  NBUFFX2_HVT U27 ( .A(s3), .Y(n10) );
  INVX0_HVT U28 ( .A(n13), .Y(n16) );
  NAND2X0_RVT U29 ( .A1(n16), .A2(m1out[3]), .Y(n15) );
  IBUFFX2_LVT U30 ( .A(n15), .Y(n2) );
  NAND2X0_RVT U31 ( .A1(m1out[4]), .A2(n2), .Y(n3) );
  INVX0_RVT U32 ( .A(n3), .Y(n4) );
  NAND2X0_RVT U33 ( .A1(m1out[5]), .A2(n4), .Y(n7) );
  INVX0_HVT U34 ( .A(b[2]), .Y(n22) );
  INVX0_HVT U35 ( .A(b[4]), .Y(n20) );
  INVX0_HVT U36 ( .A(b[5]), .Y(n19) );
  NOR4X0_HVT U37 ( .A1(sum[3]), .A2(sum[2]), .A3(sum[1]), .A4(sum[0]), .Y(n6)
         );
  INVX0_RVT U38 ( .A(n7), .Y(n26) );
  NAND2X0_RVT U39 ( .A1(m1out[6]), .A2(n26), .Y(n25) );
  INVX0_HVT U40 ( .A(n25), .Y(n8) );
  HADDX1_HVT U41 ( .A0(n8), .B0(m1out[7]), .SO(sum1[7]) );
  NAND2X0_RVT U42 ( .A1(n10), .A2(n11), .Y(n9) );
  INVX0_HVT U43 ( .A(n12), .Y(n14) );
endmodule


module logic_block ( A, B, s3, s2, out );
  input [7:0] A;
  input [7:0] B;
  output [7:0] out;
  input s3, s2;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57;

  INVX1_HVT U1 ( .A(n2), .Y(n47) );
  NAND3X0_HVT U2 ( .A1(n55), .A2(B[3]), .A3(n32), .Y(n33) );
  NAND3X0_HVT U3 ( .A1(n55), .A2(B[6]), .A3(n13), .Y(n14) );
  NAND3X0_HVT U4 ( .A1(n55), .A2(B[4]), .A3(n25), .Y(n26) );
  NAND3X0_HVT U5 ( .A1(n55), .A2(B[5]), .A3(n19), .Y(n20) );
  NAND3X0_HVT U6 ( .A1(n55), .A2(B[7]), .A3(n7), .Y(n8) );
  NAND3X0_HVT U7 ( .A1(n55), .A2(B[2]), .A3(n54), .Y(n56) );
  NAND3X0_HVT U8 ( .A1(n55), .A2(B[1]), .A3(n38), .Y(n39) );
  NAND3X0_HVT U9 ( .A1(n55), .A2(B[0]), .A3(n44), .Y(n45) );
  OR2X1_HVT U10 ( .A1(n25), .A2(n51), .Y(n23) );
  INVX0_HVT U11 ( .A(s2), .Y(n2) );
  OR2X1_HVT U12 ( .A1(n47), .A2(A[7]), .Y(n7) );
  INVX0_HVT U13 ( .A(n2), .Y(n49) );
  INVX0_HVT U14 ( .A(s3), .Y(n29) );
  INVX0_HVT U15 ( .A(n29), .Y(n48) );
  AO21X1_HVT U16 ( .A1(n49), .A2(A[7]), .A3(n48), .Y(n3) );
  NAND2X0_HVT U17 ( .A1(n7), .A2(n3), .Y(n5) );
  NBUFFX2_HVT U18 ( .A(n29), .Y(n6) );
  NBUFFX2_HVT U19 ( .A(n6), .Y(n51) );
  OR2X1_HVT U20 ( .A1(n7), .A2(n51), .Y(n4) );
  MUX21X1_HVT U21 ( .A1(n5), .A2(n4), .S0(B[7]), .Y(n9) );
  NBUFFX2_HVT U22 ( .A(n6), .Y(n55) );
  NAND2X0_HVT U23 ( .A1(n9), .A2(n8), .Y(out[7]) );
  OR2X1_HVT U24 ( .A1(n47), .A2(A[6]), .Y(n13) );
  AO21X1_HVT U25 ( .A1(n49), .A2(A[6]), .A3(n48), .Y(n10) );
  NAND2X0_HVT U26 ( .A1(n13), .A2(n10), .Y(n12) );
  OR2X1_HVT U27 ( .A1(n13), .A2(n51), .Y(n11) );
  MUX21X1_HVT U28 ( .A1(n12), .A2(n11), .S0(B[6]), .Y(n15) );
  NAND2X0_HVT U29 ( .A1(n15), .A2(n14), .Y(out[6]) );
  OR2X1_HVT U30 ( .A1(n47), .A2(A[5]), .Y(n19) );
  AO21X1_HVT U31 ( .A1(n49), .A2(A[5]), .A3(n48), .Y(n16) );
  NAND2X0_HVT U32 ( .A1(n19), .A2(n16), .Y(n18) );
  OR2X1_HVT U33 ( .A1(n19), .A2(n51), .Y(n17) );
  MUX21X1_HVT U34 ( .A1(n18), .A2(n17), .S0(B[5]), .Y(n21) );
  NAND2X0_HVT U35 ( .A1(n21), .A2(n20), .Y(out[5]) );
  OR2X1_HVT U36 ( .A1(n47), .A2(A[4]), .Y(n25) );
  AO21X1_HVT U37 ( .A1(n49), .A2(A[4]), .A3(n48), .Y(n22) );
  NAND2X0_HVT U38 ( .A1(n25), .A2(n22), .Y(n24) );
  MUX21X1_HVT U39 ( .A1(n24), .A2(n23), .S0(B[4]), .Y(n27) );
  NAND2X0_HVT U40 ( .A1(n27), .A2(n26), .Y(out[4]) );
  OR2X1_HVT U41 ( .A1(n47), .A2(A[3]), .Y(n32) );
  AO21X1_HVT U42 ( .A1(n49), .A2(A[3]), .A3(n48), .Y(n28) );
  NAND2X0_HVT U43 ( .A1(n32), .A2(n28), .Y(n31) );
  OR2X1_HVT U44 ( .A1(n32), .A2(n29), .Y(n30) );
  MUX21X1_HVT U45 ( .A1(n31), .A2(n30), .S0(B[3]), .Y(n34) );
  NAND2X0_HVT U46 ( .A1(n34), .A2(n33), .Y(out[3]) );
  OR2X1_HVT U47 ( .A1(n47), .A2(A[1]), .Y(n38) );
  AO21X1_HVT U48 ( .A1(n49), .A2(A[1]), .A3(n48), .Y(n35) );
  NAND2X0_HVT U49 ( .A1(n38), .A2(n35), .Y(n37) );
  OR2X1_HVT U50 ( .A1(n38), .A2(n51), .Y(n36) );
  MUX21X1_HVT U51 ( .A1(n37), .A2(n36), .S0(B[1]), .Y(n40) );
  NAND2X0_HVT U52 ( .A1(n40), .A2(n39), .Y(out[1]) );
  OR2X1_HVT U53 ( .A1(n47), .A2(A[0]), .Y(n44) );
  AO21X1_HVT U54 ( .A1(A[0]), .A2(n49), .A3(n48), .Y(n41) );
  NAND2X0_HVT U55 ( .A1(n44), .A2(n41), .Y(n43) );
  OR2X1_HVT U56 ( .A1(n44), .A2(n51), .Y(n42) );
  MUX21X1_HVT U57 ( .A1(n43), .A2(n42), .S0(B[0]), .Y(n46) );
  NAND2X0_HVT U58 ( .A1(n46), .A2(n45), .Y(out[0]) );
  OR2X1_HVT U59 ( .A1(n47), .A2(A[2]), .Y(n54) );
  AO21X1_HVT U60 ( .A1(n49), .A2(A[2]), .A3(n48), .Y(n50) );
  NAND2X0_HVT U61 ( .A1(n54), .A2(n50), .Y(n53) );
  OR2X1_HVT U62 ( .A1(n54), .A2(n51), .Y(n52) );
  MUX21X1_HVT U63 ( .A1(n53), .A2(n52), .S0(B[2]), .Y(n57) );
  NAND2X0_HVT U64 ( .A1(n57), .A2(n56), .Y(out[2]) );
endmodule


module mux_3 ( i0, i1, s, y );
  input [7:0] i0;
  input [7:0] i1;
  output [7:0] y;
  input s;
  wire   n1, n2;

  INVX0_HVT U1 ( .A(s), .Y(n2) );
  NBUFFX2_HVT U2 ( .A(n2), .Y(n1) );
  AO22X1_HVT U3 ( .A1(s), .A2(i1[0]), .A3(n1), .A4(i0[0]), .Y(y[0]) );
  AO22X1_HVT U4 ( .A1(s), .A2(i1[1]), .A3(n1), .A4(i0[1]), .Y(y[1]) );
  AO22X1_HVT U5 ( .A1(s), .A2(i1[2]), .A3(n1), .A4(i0[2]), .Y(y[2]) );
  AO22X1_HVT U6 ( .A1(s), .A2(i1[3]), .A3(n1), .A4(i0[3]), .Y(y[3]) );
  AO22X1_HVT U7 ( .A1(s), .A2(i1[4]), .A3(n1), .A4(i0[4]), .Y(y[4]) );
  AO22X1_HVT U8 ( .A1(s), .A2(i1[5]), .A3(n1), .A4(i0[5]), .Y(y[5]) );
  AO22X1_HVT U9 ( .A1(s), .A2(i1[6]), .A3(n1), .A4(i0[6]), .Y(y[6]) );
  AO22X1_HVT U10 ( .A1(s), .A2(i1[7]), .A3(n2), .A4(i0[7]), .Y(y[7]) );
endmodule


module mux_2 ( i0, i1, s, y );
  input [7:0] i0;
  input [7:0] i1;
  output [7:0] y;
  input s;
  wire   n1, n2;

  INVX0_HVT U1 ( .A(s), .Y(n1) );
  NBUFFX2_HVT U2 ( .A(n1), .Y(n2) );
  AO22X1_HVT U3 ( .A1(s), .A2(i1[0]), .A3(i0[0]), .A4(n2), .Y(y[0]) );
  AO22X1_HVT U4 ( .A1(s), .A2(i1[1]), .A3(n2), .A4(i0[1]), .Y(y[1]) );
  AO22X1_HVT U5 ( .A1(s), .A2(i1[2]), .A3(n2), .A4(i0[2]), .Y(y[2]) );
  AO22X1_HVT U6 ( .A1(s), .A2(i1[3]), .A3(i0[3]), .A4(n2), .Y(y[3]) );
  AO22X1_HVT U7 ( .A1(s), .A2(i1[4]), .A3(i0[4]), .A4(n2), .Y(y[4]) );
  AO22X1_HVT U8 ( .A1(s), .A2(i1[5]), .A3(n2), .A4(i0[5]), .Y(y[5]) );
  AO22X1_HVT U9 ( .A1(s), .A2(i1[6]), .A3(n1), .A4(i0[6]), .Y(y[6]) );
  AO22X1_HVT U10 ( .A1(s), .A2(i1[7]), .A3(i0[7]), .A4(n2), .Y(y[7]) );
endmodule


module shifter_block ( clk, rst, in, s3, s2, sh );
  input [7:0] in;
  output [7:0] sh;
  input clk, rst, s3, s2;
  wire   N12, N13, N14, N15, N16, N17, N18, N19, n3, n4, n5, n6, n7;

  DFFARX1_HVT sh_reg_3_ ( .D(N15), .CLK(clk), .RSTB(n3), .Q(sh[3]) );
  DFFARX1_HVT sh_reg_2_ ( .D(N14), .CLK(clk), .RSTB(n4), .Q(sh[2]) );
  DFFARX1_HVT sh_reg_0_ ( .D(N12), .CLK(clk), .RSTB(n4), .Q(sh[0]) );
  DFFARX1_HVT sh_reg_4_ ( .D(N16), .CLK(clk), .RSTB(n3), .Q(sh[4]) );
  DFFARX1_HVT sh_reg_5_ ( .D(N17), .CLK(clk), .RSTB(n4), .Q(sh[5]) );
  DFFARX1_HVT sh_reg_6_ ( .D(N18), .CLK(clk), .RSTB(n3), .Q(sh[6]) );
  DFFARX1_HVT sh_reg_1_ ( .D(N13), .CLK(clk), .RSTB(n3), .Q(sh[1]) );
  DFFARX1_HVT sh_reg_7_ ( .D(N19), .CLK(clk), .RSTB(n4), .Q(sh[7]) );
  INVX1_HVT U3 ( .A(s3), .Y(n5) );
  INVX0_HVT U4 ( .A(rst), .Y(n3) );
  INVX0_HVT U5 ( .A(rst), .Y(n4) );
  INVX0_HVT U6 ( .A(s2), .Y(n6) );
  NBUFFX2_HVT U7 ( .A(s3), .Y(n7) );
  OA222X1_HVT U8 ( .A1(n5), .A2(in[7]), .A3(n5), .A4(n6), .A5(in[1]), .A6(n7), 
        .Y(N12) );
  AO22X1_HVT U9 ( .A1(n7), .A2(in[0]), .A3(n5), .A4(in[2]), .Y(N13) );
  AO22X1_HVT U10 ( .A1(n7), .A2(in[1]), .A3(n5), .A4(in[3]), .Y(N14) );
  AO22X1_HVT U11 ( .A1(n7), .A2(in[2]), .A3(n5), .A4(in[4]), .Y(N15) );
  AO22X1_HVT U12 ( .A1(n7), .A2(in[3]), .A3(n5), .A4(in[5]), .Y(N16) );
  AO22X1_HVT U13 ( .A1(n7), .A2(in[4]), .A3(n5), .A4(in[6]), .Y(N17) );
  AO22X1_HVT U14 ( .A1(n7), .A2(in[5]), .A3(n5), .A4(in[7]), .Y(N18) );
  OA222X1_HVT U15 ( .A1(n7), .A2(in[0]), .A3(n7), .A4(n6), .A5(in[6]), .A6(n5), 
        .Y(N19) );
endmodule


module reg_block ( clk, rst, in, out );
  input [7:0] in;
  output [7:0] out;
  input clk, rst;
  wire   n1, n2, n3, n4, n6, n7, n8;

  DFFARX1_HVT out_reg_6_ ( .D(in[6]), .CLK(clk), .RSTB(n7), .Q(out[6]) );
  DFFARX1_HVT out_reg_5_ ( .D(in[5]), .CLK(clk), .RSTB(n6), .Q(out[5]) );
  DFFARX1_HVT out_reg_2_ ( .D(in[2]), .CLK(clk), .RSTB(n3), .Q(out[2]) );
  DFFARX1_HVT out_reg_1_ ( .D(in[1]), .CLK(clk), .RSTB(n2), .Q(out[1]) );
  DFFARX1_HVT out_reg_7_ ( .D(in[7]), .CLK(clk), .RSTB(n8), .Q(out[7]) );
  DFFARX1_HVT out_reg_3_ ( .D(in[3]), .CLK(clk), .RSTB(n4), .Q(out[3]) );
  DFFARX1_HVT out_reg_4_ ( .D(in[4]), .CLK(clk), .RSTB(n2), .Q(out[4]) );
  DFFARX1_HVT out_reg_0_ ( .D(in[0]), .CLK(clk), .RSTB(n1), .Q(out[0]) );
  INVX0_HVT U8 ( .A(rst), .Y(n6) );
  INVX0_HVT U5 ( .A(rst), .Y(n3) );
  INVX0_HVT U4 ( .A(rst), .Y(n2) );
  INVX0_HVT U9 ( .A(rst), .Y(n7) );
  INVX0_HVT U6 ( .A(rst), .Y(n4) );
  INVX0_HVT U3 ( .A(rst), .Y(n1) );
  INVX0_HVT U10 ( .A(rst), .Y(n8) );
endmodule


module alu ( f, z, c, v, agtb, altb, aeqb, a, b, s, clk, rst );
  output [7:0] f;
  input [7:0] a;
  input [7:0] b;
  input [3:0] s;
  input clk, rst;
  output z, c, v, agtb, altb, aeqb;
  wire   n1, n2, n3, n4, n5, net_PTECO_DRC_NET1, net_PTECO_DRC_NET2,
         net_PTECO_DRC_NET3, net_PTECO_DRC_NET4, net_PTECO_DRC_NET5,
         net_PTECO_DRC_NET6, net_PTECO_DRC_NET7, net_PTECO_DRC_NET8;
  wire   [7:0] a_out;
  wire   [7:0] l_out;
  wire   [7:0] s_out;
  wire   [7:0] c1_out;
  wire   [7:0] c2_out;

  arith_block ab ( .a({net_PTECO_DRC_NET8, net_PTECO_DRC_NET4, 
        net_PTECO_DRC_NET2, net_PTECO_DRC_NET1, net_PTECO_DRC_NET7, a[2:0]}), 
        .b(b), .s3(s[3]), .s2(n5), .f(a_out), .z(z), .c(c), .v(v), .agtb(agtb), 
        .altb(altb), .aeqb(aeqb) );
  logic_block lb ( .A({net_PTECO_DRC_NET8, net_PTECO_DRC_NET4, 
        net_PTECO_DRC_NET2, net_PTECO_DRC_NET1, net_PTECO_DRC_NET7, n1, n3, n4}), .B(b), .s3(n2), .s2(s[2]), .out(l_out) );
  shifter_block sb ( .clk(clk), .rst(net_PTECO_DRC_NET3), .in({
        net_PTECO_DRC_NET8, net_PTECO_DRC_NET4, net_PTECO_DRC_NET2, 
        net_PTECO_DRC_NET1, net_PTECO_DRC_NET7, n1, n3, n4}), .s3(n2), .s2(n5), 
        .sh(s_out) );
  mux_3 mc1 ( .i0(l_out), .i1(s_out), .s(net_PTECO_DRC_NET5), .y(c1_out) );
  mux_2 mc2 ( .i0(a_out), .i1(c1_out), .s(net_PTECO_DRC_NET6), .y(c2_out) );
  reg_block rb ( .clk(clk), .rst(net_PTECO_DRC_NET3), .in(c2_out), .out(f) );
  NBUFFX2_HVT U1 ( .A(a[2]), .Y(n1) );
  NBUFFX2_HVT U2 ( .A(s[3]), .Y(n2) );
  NBUFFX2_HVT U3 ( .A(a[1]), .Y(n3) );
  NBUFFX2_HVT U4 ( .A(s[2]), .Y(n5) );
  NBUFFX2_HVT U5 ( .A(a[0]), .Y(n4) );
  NBUFFX2_LVT U_PTECO_DRC_BUF1 ( .A(a[4]), .Y(net_PTECO_DRC_NET1) );
  NBUFFX2_LVT U_PTECO_DRC_BUF2 ( .A(a[5]), .Y(net_PTECO_DRC_NET2) );
  NBUFFX2_LVT U_PTECO_DRC_BUF3 ( .A(rst), .Y(net_PTECO_DRC_NET3) );
  NBUFFX2_LVT U_PTECO_DRC_BUF4 ( .A(a[6]), .Y(net_PTECO_DRC_NET4) );
  NBUFFX2_LVT U_PTECO_DRC_BUF5 ( .A(s[1]), .Y(net_PTECO_DRC_NET5) );
  NBUFFX2_LVT U_PTECO_DRC_BUF6 ( .A(s[0]), .Y(net_PTECO_DRC_NET6) );
  NBUFFX2_LVT U_PTECO_DRC_BUF7 ( .A(a[3]), .Y(net_PTECO_DRC_NET7) );
  NBUFFX2_LVT U_PTECO_DRC_BUF8 ( .A(a[7]), .Y(net_PTECO_DRC_NET8) );
endmodule

