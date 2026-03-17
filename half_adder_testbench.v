`timescale 1ns/1ps
module half_adder_test;
reg a;
reg b;
wire s;
wire c;
half_adder utt (
    .s(s),
    .c(c),
    .b(b),
    .a(a)
);

    initial begin
    a = 1'b0;
    b = 1'b0;
    #2 a=1'b0; b=1'b1;
    #2 a=1'b1; b=1'b1;
    #2 a=1'b1; b=1'b0;
    end
  initial
    $monitor("time=%0t s=%b c=%b b=%b a=%b",
             $time, s, c, b, a);

  initial #10 $finish;

  // 🔹 GTKWave dump
  initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0, half_adder_test);
    end
endmodule
