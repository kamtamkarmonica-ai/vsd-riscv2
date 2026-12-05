
`timescale 1ns/1ps

module tb_jk_flipflop;

reg clk;
reg rst;
reg j, k;
wire q;

jk_flipflop uut (
    .clk(clk),
    .rst(rst),
    .j(j),
    .k(k),
    .q(q)
);

// Clock generation: 10 ns period
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("jk_flipflop.vcd");
    $dumpvars(0, tb_jk_flipflop);

    $monitor("Time=%0t clk=%b rst=%b J=%b K=%b Q=%b",
             $time, clk, rst, j, k, q);

    rst = 1;
    j = 0;
    k = 0;

    @(negedge clk);
    rst = 0;

    // Hold
    j = 0; k = 0;
    @(negedge clk);

    // Set
    j = 1; k = 0;
    @(negedge clk);

    // Reset
    j = 0; k = 1;
    @(negedge clk);

    // Set again
    j = 1; k = 0;
    @(negedge clk);

    // Toggle
    j = 1; k = 1;
    @(negedge clk);

    // Toggle again
    j = 1; k = 1;
    @(negedge clk);

    $finish;
end

endmodule
