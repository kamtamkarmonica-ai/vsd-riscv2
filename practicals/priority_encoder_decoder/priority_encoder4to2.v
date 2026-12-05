
module priority_encoder4to2 (
    input wire [3:0] d,
    output reg [1:0] y,
    output wire valid
);

assign valid = |d;

always @(*) begin
    if (d[3])
        y = 2'b11;
    else if (d[2])
        y = 2'b10;
    else if (d[1])
        y = 2'b01;
    else
        y = 2'b00;
end

endmodule
