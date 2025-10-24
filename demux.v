module demux(
    input [3:0]In,
    input [1:0]Sel,
    input enable,
    output [3:0]Y1,
    output [3:0]Y2,
    output [3:0]Y3,
    output [3:0]Y4
);

    assign Y1 = (((Sel == 'b00) && enable) ? In : 'b0000);
    assign Y2 = (((Sel == 'b01) && enable) ? In : 'b0000);
    assign Y3 = (((Sel == 'b10) && enable) ? In : 'b0000);
    assign Y4 = (((Sel == 'b11) && enable) ? In : 'b0000);

endmodule

