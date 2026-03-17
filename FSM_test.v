`timescale 1ns/100ps

module tb_finite_state_machine;

    reg clk;
    wire [2:0] light;

    // Instantiate DUT
    finite_state_machine uut (
        .clk(clk),
        .light(light)
    );

    // Clock generation (10 ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test stimulus
    initial begin
        // Force initial state
        uut.state = uut.s0;
        #20;

        uut.state = uut.s1;
        #20;

        uut.state = uut.s2;
        #20;

        uut.state = 2'b11; // invalid state → default
        #20;

        $stop;
    end

    // Monitor output
    initial begin
        $monitor("Time=%0t | state=%b | light=%b",
                 $time, uut.state, light);
    end

endmodule
