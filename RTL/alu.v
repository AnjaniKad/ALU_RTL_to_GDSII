`timescale 1ns/1ps
module alu (f,z,c,v,agtb,altb,aeqb,a,b,s,clk,rst);
output [7:0] f;
output z,c,v,agtb,altb,aeqb;
input [7:0] a,b;
input [3:0]s;
input clk,rst;

wire [7:0] a_out,l_out,s_out,c1_out,c2_out;

arith_block ab(a,b,s[3],s[2],a_out,z,c,v,agtb,altb,aeqb);
logic_block lb(a,b,s[3],s[2],l_out);
shifter_block sb(clk,rst,a,s[3],s[2],s_out);

mux mc1(l_out,s_out,s[1],c1_out);
mux mc2(a_out,c1_out,s[0],c2_out);

reg_block rb(clk,rst,c2_out,f);

endmodule

