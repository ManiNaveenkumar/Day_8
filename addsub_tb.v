module addsub_tb;
reg [3:0]a,b;
reg cin;
wire [3:0]sum;
wire carry;
addsub haha(.a(a),.b(b),.cin(cin),.sum(sum),.carry(carry));
initial begin
    $dumpfile("addsub.vcd");
    $dumpvars(0,addsub_tb);
     a = 4'b0000;
    b = 4'b0000;
    cin = 1'b0;
    #10;  
    a=4'b1010;b=4'b1010;cin=1'b1;#10;
    a=4'b1010;b=4'b1110;cin=1'b0;#10;
    a=4'b0110;b=4'b1010;cin=1'b1;#10;
    a=4'b1111;b=4'b1010;cin=1'b0;#10;
 $finish;
end


endmodule