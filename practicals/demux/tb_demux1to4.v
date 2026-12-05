
`timescale 1ns/1ps

module tb_demux1to4;

reg d;
reg [1:0] sel;
wire [3:0] y;

demux1to4 uut (
    .d(d),
    .sel(sel),
    .y(y)
);

integer j;

initial begin
    $dumpfile("demux1to4.vcd");
    $dumpvars(0, tb_demux1to4);

    $display("D  Select  Y[3:0]");

    d = 1'b1;

    for (j = 0; j < 4; j = j + 1) begin
        sel = j;
        #10;
        $display("%b    %b     %b", d, sel, y);
    end

    d = 1'b0;
    sel = 2'b00;
    #10;
    $display("%b    %b     %b", d, sel, y);

    $finish;
end

endmodule
