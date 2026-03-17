`timescale 1ns/100ps

module tb_mux;

  reg in1, in2, s;
  wire out;

  // Instantiate DUT
  mux dut (
    .in1(in1),
    .in2(in2),
    .s(s),
    .out(out)
  );

  // GTKWave dump
  initial begin
    $dumpfile("mux.vcd");
    $dumpvars(0, tb_mux);
  end

  // Apply test vectors
  initial begin
    $display(" time | s in1 in2 | out");
    $display("------------------------");

    s = 0; in1 = 0; in2 = 0; #10;
    s = 0; in1 = 0; in2 = 1; #10;
    s = 0; in1 = 1; in2 = 0; #10;
    s = 0; in1 = 1; in2 = 1; #10;

    s = 1; in1 = 0; in2 = 0; #10;
    s = 1; in1 = 0; in2 = 1; #10;
    s = 1; in1 = 1; in2 = 0; #10;
    s = 1; in1 = 1; in2 = 1; #10;

    $finish;
  end

  // Monitor output
  initial begin
    $monitor("%4t | %b  %b   %b |  %b",
              $time, s, in1, in2, out);
  end

endmodule
