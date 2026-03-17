module mux(out, in1, in2, s);
input in1, in2, s;
output out;
wire s1, s2, s3;
not(s3, s);
and(s1, s3, in1);
and(s2, s, in2);
or(out, s1, s2);
endmodule

