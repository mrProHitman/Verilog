module sipo(output q, clk, clr, d);
output reg [3:0] q;
input clk, clr, d;
always @(posedge clk)
if (clr == 0)
q = 4'b0000;
else
begin
temp = q>>1;
q = [d, temp[2:0]];
end
endmodule