`timescale 1ns/1ps

module counter_tb;

    reg clk;
    reg clr;
    reg count;
    wire [3:0] value;

    // Instantiate the counter
    counter uut (
        .value(value),
        .count(count),
        .clr(clr),
        .clk(clk)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial begin
        // Initial values
        clk   = 0;
        clr   = 1;   // assert clear initially
        count = 1;   // ALWAYS enabled

        // Hold reset for a short time
        #10;
        clr = 0;     // deassert clear

        // Let the counter run
        #200;

        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time=%0t | clr=%b count=%b value=%b",
                  $time, clr, count, value);
    end

endmodule
