module mux8b(
    input [2:0] sel,
    input[7:0] di0, di1, di2, di3, di4, di5, di6, di7,
    output reg [7:0] dOut
    );
    
    always @(sel, di0, di1, di2, di3, di4, di5, di6, di7 )
     case(sel)
        3'b000: dOut = di0;
        3'b001: dOut = di1;
        3'b010: dOut = di2;
        3'b011: dOut = di3;
        3'b100: dOut = di4;
        3'b101: dOut = di5;
        3'b110: dOut = di6;
        3'b111: dOut = di7;
        default : dOut = 8'b0;
        endcase 
endmodule 

