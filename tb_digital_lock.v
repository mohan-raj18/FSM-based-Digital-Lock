`timescale 1ns / 1ps

module tb_digital_lock;

    reg clk, rst, in;
    wire unlock;

    digital_lock uut (
        .clk(clk),
        .rst(rst),
        .in(in),
        .unlock(unlock)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("lock.vcd");
        $dumpvars(0, tb_digital_lock);

        clk = 0;
        rst = 1; in = 0;
        #10 rst = 0;

        // Correct sequence: 1 0 1 1
        in = 1; #10;
        in = 0; #10;
        in = 1; #10;
        in = 1; #10;

        // Wait and finish
        #20;
        $finish;
    end

endmodule
