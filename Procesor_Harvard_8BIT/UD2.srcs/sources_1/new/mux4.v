module mux4(
    input [1:0] sel,
    input dIn0, dIn1, dIn2, dIn3,
    output reg dOut
    );
    
    always @(sel, dIn0, dIn1, dIn2, dIn3 )
     case(sel)
        2'b00: dOut = dIn0;
        2'b01: dOut = dIn1;
        2'b10: dOut = dIn2;
        2'b11: dOut = dIn3;
        default : dOut = 2'b0;
        endcase 
endmodule
