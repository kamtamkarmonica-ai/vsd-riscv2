
`timescale 1ns/1ps

module tb_d_flipflop;

reg clk;
reg rst;
reg d;
wire q;

d_flipflop uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("d_flipflop.vcd");
    $dumpvars(0, tb_d_flipflop);

    $monitor("Time=%0t clk=%b rst=%b d=%b q=%b",
             $time, clk, rst, d, q);

    rst = 1;
    d = 0;
    #12;

    rst = 0;
    d = 1;
    #10;

    d = 0;
    #10;

    d = 1;
    #10;

    rst = 1;
    #10;

    rst = 0;
    d = 0;
    #10;

    $finish;
end

endmodule
