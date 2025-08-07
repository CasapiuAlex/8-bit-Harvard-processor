module MUXADDR(
    input [7:0] di0, di1, di2, di3,
    input[1:0] sel,
    output reg [7:0] dOut
    );
    always @(sel, di0, di1, di2, di3)
        case(sel)
            2'b00: dOut = di0;
            2'b01: dOut = di1;
            2'b10: dOut = di2;
            2'b11: dOut = di3;
            default: dOut = 8'b0;
        endcase
endmodule
