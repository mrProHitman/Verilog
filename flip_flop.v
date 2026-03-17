module flip_flop(output reg q, qbar, input d, clk, pre, clr);
always @(posedge clk or pre or clr)
begin
if (clr==1'b1)
begin q<=1'b0; qbar<=1'b1; end
else if (pre == 1'b1)
begin q<=1'b1; qbar <= 1'b0; end
else
begin q <= d; qbar <= ~d; end
end
endmodule
