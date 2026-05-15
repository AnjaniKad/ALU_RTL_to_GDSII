module comparator_block(A,B,aeqb,altb,agtb);
input [7:0] A,B;
output aeqb,altb,agtb;

assign agtb = (A>B)?1'b1:1'b0; 
assign altb = (A<B)?1'b1:1'b0; 
assign aeqb = (A==B)?1'b1:1'b0; 
 
endmodule

