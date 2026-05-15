`timescale 1ns/1ps
module tb_alu;
wire [7:0] f;
wire z,c,v,agtb,altb,aeqb;
reg [7:0] a,b;
reg [3:0]s;
reg clk,rst;


alu m1(f,z,c,v,agtb,altb,aeqb,a,b,s,clk,rst);
initial begin
    // Monitor values
  $fsdbDumpvars();
  a = 8'b0; b = 8'b0; rst=1'b1;
    $monitor("Time=%0t a=%h b=%h S=%b f=%h z=%b c=%b v=%b agtb=%b altb=%b aeqb=%b z=%b",
              $time, a, b, s, f, z, c, v, agtb, altb, aeqb,z);

    
    #03;rst=1'b0;
    a = 8'h15; b = 8'h10; s = 3'b000; clk=1'b0; #10;

    
    a = 8'h20; b = 8'h05; s = 3'b001; #10;

    
    a = 8'hAA; b = 8'h55; s = 3'b010; #10;

    
    a = 8'hAA; b = 8'h55; s = 3'b011; #10;

    
    a = 8'hAA; b = 8'h55; s = 3'b100; #10;

    
    a = 8'h0F; b = 8'h00; s = 3'b101; #10;

    
    a = 8'h08; b = 8'h00; s = 3'b110; #10;

    
    a = 8'h08; b = 8'h10; s = 3'b111; #10;
  
    $finish;
end
always
begin
clk=~clk;
#1.5;
end

endmodule

