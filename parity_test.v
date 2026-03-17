`timescale 1ns/100ps

module tb_parity;

    reg clk;
    reg x;
    wire z;

    // Instantiate DUT
    parity uut (
        .clk(clk),
        .x(x),
        .z(z)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Apply input sequence
    initial begin
        x = 0;

        #10 x = 1;   // 1
        #10 x = 0;   // 10
        #10 x = 1;   // 101 → z should go HIGH

        #10 x = 1;   // overlapping test
        #10 x = 0;
        #10 x = 1;   // another 101

        #20 $stop;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | clk=%b | x=%b | z=%b",
                  $time, clk, x, z);
    end

endmodule
