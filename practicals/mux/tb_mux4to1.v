
`timescale 1ns/1ps

module tb_mux4to1;

reg [3:0] i;
reg [1:0] sel;
wire y;

mux4to1 uut (
    .i(i),
    .sel(sel),
    .y(y)
);

integer j;

initial begin
    $dumpfile("mux4to1.vcd");
    $dumpvars(0, tb_mux4to1);

    i = 4'b1010;

    $display("Input  Select  Output");

    for (j = 0; j < 4; j = j + 1) begin
        sel = j;
        #10;
        $display("%b     %b      %b", i, sel, y);
    end

    $finish;
end

endmodule
