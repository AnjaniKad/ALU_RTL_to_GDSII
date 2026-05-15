module arith_block(a,b,s3,s2,f,z,c,v,agtb,altb,aeqb);
input [7:0] a,b;
input s3,s2;
output [7:0] f;
output z,c,v,agtb,altb,aeqb;

wire [7:0] bbar,m1out,sum1,sum;
wire [7:1] cp;

assign bbar = ~b;
mux m1(b,bbar,s3,m1out);
assign sum1 = m1out+s3;

ha h1(sum[0],cp[1],a[0],sum1[0]);
fa f1(sum[1],cp[2],a[1],sum1[1],cp[1]);
fa f2(sum[2],cp[3],a[2],sum1[2],cp[2]);
fa f3(sum[3],cp[4],a[3],sum1[3],cp[3]);
fa f4(sum[4],cp[5],a[4],sum1[4],cp[4]);
fa f5(sum[5],cp[6],a[5],sum1[5],cp[5]);
fa f6(sum[6],cp[7],a[6],sum1[6],cp[6]);
fa f7(sum[7],c,a[7],sum1[7],cp[7]);

assign z= ~(|sum);
assign v = c^cp[7];

mux m2(sum,sum1,s2,f);

comparator_block cb(a,b,aeqb,altb,agtb);

endmodule




 
