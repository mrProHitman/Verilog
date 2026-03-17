module jk(Q, j, k, clr, clk);
input j, k, clr, clk;
output reg Q;
always @(posedge clk or posedge clr) begin
    if (clr)
        Q <= 1'b0;
    else begin
        case ({j, k})
            2'b00: Q <= Q;     // hold
            2'b01: Q <= 1'b0;  // reset
            2'b10: Q <= 1'b1;  // set
            2'b11: Q <= ~Q;    // toggle
        endcase
    end
end
endmodule
module counter(value, count, clr, clk);
input clr, clk, count;
output [3:0] value;
wire [2:0] w;
and a0(w[0], value[0], count);
and a1(w[1], value[1], count);
and a2(w[2], value[2], count);
jk C0(value[0], count, count, clr, clk);
jk C1(value[1], w[0], w[0], clr, clk);
jk C2(value[2], w[1], w[1], clr, clk);
jk C3(value[3], w[2], w[2], clr, clk);
endmodule;