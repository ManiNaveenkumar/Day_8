module addsub (
    input [3:0]a,
    input [3:0]b,
    input cin,
    output [3:0] sum,
    output carry
);
 wire [2:0]c;
 wire [3:0]d;
 assign d=b^{4{cin}};
temp t1(a[0],d[0],cin,sum[0],c[0]);
temp t2(a[1],d[1],c[0],sum[1],c[1]);
temp t3(a[2],d[2],c[1],sum[2],c[2]);
temp t4(a[3],d[3],c[2],sum[3],carry);
endmodule

module temp (
   input a,b,c,output sum,carry 
);
assign sum = a ^ b ^ c;
assign carry=a&b|b&c|c&a;    
endmodule