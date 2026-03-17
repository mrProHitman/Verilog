`timescale 1ns/1ps

module tb_four_bit_adder;

  reg  [3:0] A;
  reg  [3:0] B;
  reg        C0;
  wire [3:0] Sum;
  wire       C4;

  // Instantiate DUT
  four_bit_adder dut (
    .A(A),
    .B(B),
    .C0(C0),
    .Sum(Sum),
    .C4(C4)
  );

  // GTKWave dump
  initial begin
    $dumpfile("four_bit_adder.vcd");
    $dumpvars(0, tb_four_bit_adder);
  end

  // Apply test vectors
  initial begin
    $display(" Time |   A    B   Cin ||  Sum  Cout");
    $display("-----------------------------------");

    A = 4'b0000; B = 4'b0000; C0 = 0; #10;
    A = 4'b0001; B = 4'b0010; C0 = 0; #10;
    A = 4'b0011; B = 4'b0101; C0 = 0; #10;
    A = 4'b0111; B = 4'b0001; C0 = 1; #10;
    A = 4'b1111; B = 4'b0001; C0 = 0; #10;
    A = 4'b1010; B = 4'b0101; C0 = 1; #10;

    $finish;
  end

  // Monitor results
  initial begin
    $monitor("%4t | %b  %b   %b  ||  %b    %b",
             $time, A, B, C0, Sum, C4);
  end

endmodule
