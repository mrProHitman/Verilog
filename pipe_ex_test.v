`timescale 1ns/100ps

module tb_pipe_ex;

parameter N = 10;

reg  [N-1:0] A, B, C, D;
reg          clk;
wire [N-1:0] F;

/* DUT instantiation */
pipe_ex #(N) dut (
    .F(F),
    .A(A),
    .B(B),
    .C(C),
    .D(D),
    .clk(clk)
);

/* Clock: 10 ns period */
always #10 clk = ~clk;

initial begin
    /* GTKWave dump */
    $dumpfile("pipe_ex.vcd");   // VCD file name
    $dumpvars(0, tb_pipe_ex);   // Dump all signals

    /* Initial values */
    clk = 0;
    A = 0; B = 0; C = 0; D = 0;

    /* Apply inputs */
    #5 A = 10; B = 5;  C = 20; D = 2;
    #20 A = 7;  B = 3;  C = 15; D = 4;
    #20 A = 8;  B = 2;  C = 12; D = 3;
    #20 A = 5;  B = 1;  C = 9;  D = 2;

    /* Allow pipeline to flush */
    #50;

    $finish;
end

endmodule
