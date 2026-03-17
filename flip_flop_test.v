`timescale 1ns/1ps

module tb_flip_flop;

  reg d;
  reg clk;
  reg pre;
  reg clr;
  wire q;
  wire qbar;

  // Instantiate DUT
  flip_flop dut (
    .d(d),
    .clk(clk),
    .pre(pre),
    .clr(clr),
    .q(q),
    .qbar(qbar)
  );

  // Clock generation (10 ns period)
  always #5 clk = ~clk;

  // Dump waveforms for GTKWave
  initial begin
    $dumpfile("flip_flop.vcd");
    $dumpvars(0, tb_flip_flop);
  end

  // Apply stimulus
  initial begin
    // Initial values
    clk = 0;
    d   = 0;
    pre = 0;
    clr = 0;

    $display("time clk d pre clr | q qbar");
    $display("----------------------------");
    $monitor("%4t  %b   %b  %b   %b  | %b   %b",
              $time, clk, d, pre, clr, q, qbar);

    // Apply asynchronous clear
    #3  clr = 1;
    #5  clr = 0;

    // Apply asynchronous preset
    #7  pre = 1;
    #5  pre = 0;

    // Normal D operation
    #10 d = 1;
    #10 d = 0;
    #10 d = 1;

    // Try preset during clock running
    #7  pre = 1;
    #5  pre = 0;

    // Try clear during clock running
    #7  clr = 1;
    #5  clr = 0;

    #20 $finish;
  end

endmodule