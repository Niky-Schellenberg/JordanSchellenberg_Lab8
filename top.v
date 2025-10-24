module top(
    input [15:0] sw,
    input btnU, btnR, btnD, btnL, btnC,
    output [15:0] led
);

wire [3:0]ceo;
assign ceo = sw[3:0];
wire [3:0]us;
assign us = sw[7:4];
wire [3:0]fred;
assign fred = sw[11:8];
wire [3:0]jill;
assign jill = sw[15:12];

wire [1:0]muxSel;
assign muxSel = {btnU, btnL};
wire [1:0]demuxSel;
assign demuxSel = {btnR, btnD};

mux muxer(
    .Sel(muxSel),
    .A(ceo),
    .B(us),
    .C(fred),
    .D(jill),
    .enable(btnC)
);

demux demuxer(
    .In(muxer.Y),
    .Sel(demuxSel),
    .enable(btnC),
    .Y1(led[3:0]),
    .Y2(led[7:4]),
    .Y3(led[11:8]),
    .Y4(led[15:12])
);

endmodule