/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : V-2023.12-SP4
// Date      : Sun Mar  8 15:48:51 2026
/////////////////////////////////////////////////////////////


module alu ( f, z, c, v, agtb, altb, aeqb, a, b, s, clk, rst );
  output [7:0] f;
  input [7:0] a;
  input [7:0] b;
  input [3:0] s;
  input clk, rst;
  output z, c, v, agtb, altb, aeqb;

  wire   [7:0] a_out;
  wire   [7:0] l_out;
  wire   [7:0] s_out;
  wire   [7:0] c1_out;
  wire   [7:0] c2_out;

  arith_block ab ( .a(a), .b(b), .s3(s[3]), .s2(s[2]), .f(a_out), .z(z), .c(c), 
        .v(v), .agtb(agtb), .altb(altb), .aeqb(aeqb) );
  logic_block lb ( .A(a), .B(b), .s3(s[3]), .s2(s[2]), .out(l_out) );
  shifter_block sb ( .clk(clk), .rst(rst), .in(a), .s3(s[3]), .s2(s[2]), .sh(
        s_out) );
  mux mc1 ( .i0(l_out), .i1(s_out), .s(s[1]), .y(c1_out) );
  mux mc2 ( .i0(a_out), .i1(c1_out), .s(s[0]), .y(c2_out) );
  reg_block rb ( .clk(clk), .rst(rst), .in(c2_out), .out(f) );
endmodule

