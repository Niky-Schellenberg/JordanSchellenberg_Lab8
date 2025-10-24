module mux(
    input [1:0] Sel,
    input [3:0]A, [3:0]B, [3:0]C, [3:0]D,
    input enable,
    output [3:0]Y
);

assign Y = (((Sel == 'b00) && enable) ? A :
            ((Sel == 'b01) && enable) ? B :
            ((Sel == 'b10) && enable) ? C :
            ((Sel == 'b11) && enable) ? D : 'b0000);

endmodule

