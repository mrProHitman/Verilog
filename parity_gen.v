module parity(z, x, clk);
input x, clk;
output reg z ;
reg[1:0] state;
parameter s0 = 2'b00, s1 = 2'b01, s2 = 2'b10, s3 = 2'b11;
always @ (posedge clk)
begin
// To output 1 if sequence 101 is detected
case (state)
s0 : state <= x ? s1 : s0;
s1 : state <= x ? s1 : s2;
s2 : state <= x ? s3 : s0;
s3 : state <= x ? s1 : s2;
default : state <= s0;
endcase
z <= (state == s3);
end
endmodule