module half_adder(s, c, a, b);
input a, b;
output s, c;
xor(s, a, b);
and(c, a, b);
endmodule
module full_adder(s, cout, a, b, cin);
input a, b, cin;
output s, cout;
wire S1, D1, D2;
half_adder HA1(S1, D1, a, b), HA2(s, D2, S1, cin);
or(cout, D2, D1);
endmodule
module four_bit_adder(Sum, C4, A, B, C0);
input [3:0] A, B;
input C0;
output [3:0] Sum;
output C4;
wire C1, C2, C3;
full_adder F0(Sum[0], C1, A[0], B[0], C0);
full_adder F1(Sum[1], C2, A[1], B[1], C1);
full_adder F2(Sum[2], C3, A[2], B[2], C2);
full_adder F3(Sum[3], C4, A[3], B[3], C3);
endmodule