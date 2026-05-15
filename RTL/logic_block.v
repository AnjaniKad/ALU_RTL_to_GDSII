module logic_block(A,B,s3,s2,out);
input [7:0] A,B;
input s3,s2;
output [7:0] out;
reg [7:0] out;
always @ (A or B or s2 or s3)
begin
case({s3,s2})
 2'b00 : out = A & B;
 2'b01 : out = A | B;
 2'b10 : out = A ^ B;
 2'b11 : out = ~B; 
endcase
end
endmodule

